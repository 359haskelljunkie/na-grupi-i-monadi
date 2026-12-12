// Малък собствен Haskell highlighter за прототипа.
// Без външни зависимости: работи и при отваряне на файла офлайн.
(function () {
  "use strict";

  var KEYWORDS = [
    "case", "class", "data", "default", "deriving", "do", "else",
    "foreign", "if", "import", "in", "infix", "infixl", "infixr",
    "instance", "let", "module", "newtype", "of", "then", "type",
    "where", "forall", "qualified", "as", "hiding"
  ];

  function escapeHtml(s) {
    return s
      .replace(/&/g, "&amp;")
      .replace(/</g, "&lt;")
      .replace(/>/g, "&gt;");
  }

  // Ред на токените: коментар, низ, знак, число, ключова дума,
  // тип/конструктор с главна буква, оператор, име на функция, друго.
  var TOKEN_RE = new RegExp(
    [
      "(--[^\\n]*)",                                   // коментар
      "(\"(?:\\\\.|[^\"\\\\])*\")",                     // низ
      "('(?:\\\\.|[^'\\\\])')",                        // знак
      "(\\b\\d+(?:\\.\\d+)?\\b)",                      // число
      "(\\b(?:" + KEYWORDS.join("|") + ")\\b)",        // ключова дума
      "(\\b[A-Z][A-Za-z0-9_']*(?:\\.[A-Z][A-Za-z0-9_']*)*\\b)", // тип
      "(::|->|=>|<-|>>=|>>|<=<|>=>|<\\*>|<\\$>|<>|==|\\/=|<=|>=|&&|\\|\\||\\+\\+|[=+\\-*/<>.$:]+)", // оператор
      "(\\b[a-z_][A-Za-z0-9_']*\\b)"                   // име
    ].join("|"),
    "g"
  );

  var CLASSES = ["tok-com", "tok-str", "tok-str", "tok-num", "tok-kw", "tok-type", "tok-op", "tok-fn"];

  function highlight(code) {
    var out = "";
    var last = 0;
    var m;
    TOKEN_RE.lastIndex = 0;
    while ((m = TOKEN_RE.exec(code)) !== null) {
      out += escapeHtml(code.slice(last, m.index));
      var cls = "tok-fn";
      for (var i = 1; i <= CLASSES.length; i++) {
        if (m[i] !== undefined) { cls = CLASSES[i - 1]; break; }
      }
      out += '<span class="' + cls + '">' + escapeHtml(m[0]) + "</span>";
      last = m.index + m[0].length;
      if (m[0].length === 0) { TOKEN_RE.lastIndex++; }
    }
    out += escapeHtml(code.slice(last));
    return out;
  }

  var toast = document.getElementById("toast");
  var toastTimer = null;
  function showToast(text) {
    if (!toast) { return; }
    toast.textContent = text;
    toast.classList.add("show");
    window.clearTimeout(toastTimer);
    toastTimer = window.setTimeout(function () {
      toast.classList.remove("show");
    }, 2200);
  }

  function copyText(text, btn) {
    function done() {
      var old = btn.textContent;
      btn.textContent = "Копирано";
      showToast("Кодът е копиран. Пробвайте го в GHCi.");
      window.setTimeout(function () { btn.textContent = old; }, 1800);
    }
    if (navigator.clipboard && navigator.clipboard.writeText) {
      navigator.clipboard.writeText(text).then(done, function () {
        fallbackCopy(text); done();
      });
    } else {
      fallbackCopy(text); done();
    }
  }

  function fallbackCopy(text) {
    var ta = document.createElement("textarea");
    ta.value = text;
    ta.setAttribute("readonly", "");
    ta.style.position = "fixed";
    ta.style.opacity = "0";
    document.body.appendChild(ta);
    ta.select();
    try { document.execCommand("copy"); } catch (e) { /* тихо */ }
    document.body.removeChild(ta);
  }

  document.querySelectorAll("code.language-haskell").forEach(function (el) {
    var raw = el.textContent.replace(/\n$/, "");
    el.innerHTML = highlight(raw);

    var block = el.closest(".codeblock");
    if (!block) { return; }
    var caption = block.querySelector("figcaption");
    if (!caption || caption.querySelector(".copy-btn")) { return; }
    var btn = document.createElement("button");
    btn.type = "button";
    btn.className = "copy-btn";
    btn.textContent = "Копирай";
    btn.setAttribute("aria-label", "Копирай кода");
    btn.addEventListener("click", function () { copyText(raw, btn); });
    caption.appendChild(btn);
  });
})();
