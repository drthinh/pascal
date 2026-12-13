(function(){
  var root=document.documentElement;
  var saved=localStorage.getItem("libinfo_theme")||"light";
  root.setAttribute("data-theme",saved);
  var tb=document.getElementById("themeBtn");
  if(tb){tb.addEventListener("click",function(){
    var nxt=root.getAttribute("data-theme")==="dark"?"light":"dark";
    root.setAttribute("data-theme",nxt);localStorage.setItem("libinfo_theme",nxt);
  });}
  var sf=document.getElementById("sbFilter");
  if(sf){sf.addEventListener("input",function(){
    var q=sf.value.trim().toLowerCase();
    document.querySelectorAll(".sb-units li").forEach(function(li){
      var u=li.getAttribute("data-u")||"";
      li.style.display=(!q||u.indexOf(q)>=0)?"":"none";
    });
  });}
  var gs=document.getElementById("globalSearch"),sd=document.getElementById("searchDrop");
  if(gs&&sd&&window.LIBINFO_SEARCH){
    document.addEventListener("keydown",function(e){if(e.key==="/"&&document.activeElement!==gs){e.preventDefault();gs.focus();}});
    gs.addEventListener("input",function(){
      var q=gs.value.trim().toLowerCase();
      if(!q){sd.hidden=true;sd.innerHTML="";return;}
      var hits=[];for(var i=0;i<window.LIBINFO_SEARCH.length;i++){var it=window.LIBINFO_SEARCH[i];if(it.n.toLowerCase().indexOf(q)>=0||it.u.toLowerCase().indexOf(q)>=0){hits.push(it);if(hits.length>=18)break;}}
      if(!hits.length){sd.innerHTML="<div class=\"s-item\">No matches</div>";sd.hidden=false;return;}
      sd.innerHTML=hits.map(function(h){return "<a class=\"s-item\" href=\""+h.h+"\"><span><strong>"+h.n+"</strong> <small>("+h.u+")</small></span><span class=\"badge badge-kind\">"+h.k+"</span></a>";}).join("");
      sd.hidden=false;
    });
    document.addEventListener("click",function(e){if(!gs.contains(e.target)&&!sd.contains(e.target))sd.hidden=true;});
  }
  document.querySelectorAll(".copy-btn").forEach(function(btn){
    btn.addEventListener("click",function(){
      var pre=btn.parentElement.querySelector("pre");if(!pre)return;
      var txt=pre.innerText;
      if(navigator.clipboard){navigator.clipboard.writeText(txt);}
      btn.textContent="Copied!";setTimeout(function(){btn.textContent="Copy";},1200);
    });
  });
})();
