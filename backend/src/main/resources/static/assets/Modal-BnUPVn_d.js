import{E as e,F as t,G as n,J as r,M as i,O as a,P as o,Q as s,R as c,S as l,T as u,Z as d,f,j as p,k as m,p as h,tt as g,vt as _}from"./router-BZZWzfVf.js";import{a as v,t as y}from"./runtime-dom.esm-bundler-D8-jwdzF.js";import{J as b,Q as x,Y as S,_t as C,ct as w,et as T,ft as E,gt as D,h as O,ht as k,l as A,lt as j,p as ee,pt as M,ut as N,v as te}from"./light-WwK6847m.js";import{A as ne,B as re,F as ie,H as P,I as F,J as ae,K as oe,L as se,N as ce,O as le,P as ue,R as de,S as fe,T as pe,U as I,V as me,_ as L,a as he,d as R,g as z,h as B,i as ge,k as _e,p as V,s as ve,t as ye,x as H,y as be}from"./Button-ClEtECDx.js";import{n as xe,r as U}from"./warn-D98-BO36.js";import{C as Se,S as Ce,b as we,o as Te,s as Ee,x as De,y as Oe}from"./index-H28pBf8p.js";var W=s(null);function ke(e){if(e.clientX>0||e.clientY>0)W.value={x:e.clientX,y:e.clientY};else{let{target:t}=e;if(t instanceof Element){let{left:e,top:n,width:r,height:i}=t.getBoundingClientRect();e>0||n>0?W.value={x:e+r/2,y:n+i/2}:W.value={x:0,y:0}}else W.value=null}}var G=0,Ae=!0;function je(){if(!me)return d(s(null));G===0&&I(`click`,document,ke,!0);let e=()=>{G+=1};return(Ae&&=re())?(p(e),i(()=>{--G,G===0&&P(`click`,document,ke,!0)})):e(),d(W)}var Me=s(void 0),K=0;function Ne(){Me.value=Date.now()}var Pe=!0;function Fe(e){if(!me)return d(s(!1));let t=s(!1),n=null;function r(){n!==null&&window.clearTimeout(n)}function a(){r(),t.value=!0,n=window.setTimeout(()=>{t.value=!1},e)}K===0&&I(`click`,window,Ne,!0);let o=()=>{K+=1,I(`click`,window,a,!0)};return(Pe&&=re())?(p(o),i(()=>{--K,K===0&&P(`click`,window,Ne,!0),P(`click`,window,a,!0),r()})):o(),d(t)}var q=s(!1);function Ie(){q.value=!0}function Le(){q.value=!1}var J=0;function Re(){return ce&&(p(()=>{J||(window.addEventListener(`compositionstart`,Ie),window.addEventListener(`compositionend`,Le)),J++}),i(()=>{J<=1?(window.removeEventListener(`compositionstart`,Ie),window.removeEventListener(`compositionend`,Le),J=0):J--})),q}var Y=0,ze=``,Be=``,Ve=``,He=``,Ue=s(`0px`);function We(e){if(typeof document>`u`)return;let t=document.documentElement,r,a=!1,s=()=>{t.style.marginRight=ze,t.style.overflow=Be,t.style.overflowX=Ve,t.style.overflowY=He,Ue.value=`0px`};o(()=>{r=n(e,e=>{if(e){if(!Y){let e=window.innerWidth-t.offsetWidth;e>0&&(ze=t.style.marginRight,t.style.marginRight=`${e}px`,Ue.value=`${e}px`),Be=t.style.overflow,Ve=t.style.overflowX,He=t.style.overflowY,t.style.overflow=`hidden`,t.style.overflowX=`hidden`,t.style.overflowY=`hidden`}a=!0,Y++}else Y--,Y||s(),a=!1},{immediate:!0})}),i(()=>{r?.(),a&&=(Y--,Y||s(),!1)})}var Ge=N(`card-content`,`
 flex: 1;
 min-width: 0;
 box-sizing: border-box;
 padding: 0 var(--n-padding-left) var(--n-padding-bottom) var(--n-padding-left);
 font-size: var(--n-font-size);
`),Ke=j([N(`card`,`
 font-size: var(--n-font-size);
 line-height: var(--n-line-height);
 display: flex;
 flex-direction: column;
 width: 100%;
 box-sizing: border-box;
 position: relative;
 border-radius: var(--n-border-radius);
 background-color: var(--n-color);
 color: var(--n-text-color);
 word-break: break-word;
 transition: 
 color .3s var(--n-bezier),
 background-color .3s var(--n-bezier),
 box-shadow .3s var(--n-bezier),
 border-color .3s var(--n-bezier);
 `,[w({background:`var(--n-color-modal)`}),M(`hoverable`,[j(`&:hover`,`box-shadow: var(--n-box-shadow);`)]),M(`content-segmented`,[j(`>`,[N(`card-content`,`
 padding-top: var(--n-padding-bottom);
 `),E(`content-scrollbar`,[j(`>`,[N(`scrollbar-container`,[j(`>`,[N(`card-content`,`
 padding-top: var(--n-padding-bottom);
 `)])])])])])]),M(`content-soft-segmented`,[j(`>`,[N(`card-content`,`
 margin: 0 var(--n-padding-left);
 padding: var(--n-padding-bottom) 0;
 `),E(`content-scrollbar`,[j(`>`,[N(`scrollbar-container`,[j(`>`,[N(`card-content`,`
 margin: 0 var(--n-padding-left);
 padding: var(--n-padding-bottom) 0;
 `)])])])])])]),M(`footer-segmented`,[j(`>`,[E(`footer`,`
 padding-top: var(--n-padding-bottom);
 `)])]),M(`footer-soft-segmented`,[j(`>`,[E(`footer`,`
 padding: var(--n-padding-bottom) 0;
 margin: 0 var(--n-padding-left);
 `)])]),j(`>`,[N(`card-header`,`
 box-sizing: border-box;
 display: flex;
 align-items: center;
 font-size: var(--n-title-font-size);
 padding:
 var(--n-padding-top)
 var(--n-padding-left)
 var(--n-padding-bottom)
 var(--n-padding-left);
 `,[E(`main`,`
 font-weight: var(--n-title-font-weight);
 transition: color .3s var(--n-bezier);
 flex: 1;
 min-width: 0;
 color: var(--n-title-text-color);
 `),E(`extra`,`
 display: flex;
 align-items: center;
 font-size: var(--n-font-size);
 font-weight: 400;
 transition: color .3s var(--n-bezier);
 color: var(--n-text-color);
 `),E(`close`,`
 margin: 0 0 0 8px;
 transition:
 background-color .3s var(--n-bezier),
 color .3s var(--n-bezier);
 `)]),E(`action`,`
 box-sizing: border-box;
 transition:
 background-color .3s var(--n-bezier),
 border-color .3s var(--n-bezier);
 background-clip: padding-box;
 background-color: var(--n-action-color);
 `),Ge,N(`card-content`,[j(`&:first-child`,`
 padding-top: var(--n-padding-bottom);
 `)]),E(`content-scrollbar`,`
 display: flex;
 flex-direction: column;
 `,[j(`>`,[N(`scrollbar-container`,[j(`>`,[Ge])])]),j(`&:first-child >`,[N(`scrollbar-container`,[j(`>`,[N(`card-content`,`
 padding-top: var(--n-padding-bottom);
 `)])])])]),E(`footer`,`
 box-sizing: border-box;
 padding: 0 var(--n-padding-left) var(--n-padding-bottom) var(--n-padding-left);
 font-size: var(--n-font-size);
 `,[j(`&:first-child`,`
 padding-top: var(--n-padding-bottom);
 `)]),E(`action`,`
 background-color: var(--n-action-color);
 padding: var(--n-padding-bottom) var(--n-padding-left);
 border-bottom-left-radius: var(--n-border-radius);
 border-bottom-right-radius: var(--n-border-radius);
 `)]),N(`card-cover`,`
 overflow: hidden;
 width: 100%;
 border-radius: var(--n-border-radius) var(--n-border-radius) 0 0;
 `,[j(`img`,`
 display: block;
 width: 100%;
 `)]),M(`bordered`,`
 border: 1px solid var(--n-border-color);
 `,[j(`&:target`,`border-color: var(--n-color-target);`)]),M(`action-segmented`,[j(`>`,[E(`action`,[j(`&:not(:first-child)`,`
 border-top: 1px solid var(--n-border-color);
 `)])])]),M(`content-segmented, content-soft-segmented`,[j(`>`,[N(`card-content`,`
 transition: border-color 0.3s var(--n-bezier);
 `,[j(`&:not(:first-child)`,`
 border-top: 1px solid var(--n-border-color);
 `)]),E(`content-scrollbar`,`
 transition: border-color 0.3s var(--n-bezier);
 `,[j(`&:not(:first-child)`,`
 border-top: 1px solid var(--n-border-color);
 `)])])]),M(`footer-segmented, footer-soft-segmented`,[j(`>`,[E(`footer`,`
 transition: border-color 0.3s var(--n-bezier);
 `,[j(`&:not(:first-child)`,`
 border-top: 1px solid var(--n-border-color);
 `)])])]),M(`embedded`,`
 background-color: var(--n-color-embedded);
 `)]),D(N(`card`,`
 background: var(--n-color-modal);
 `,[M(`embedded`,`
 background-color: var(--n-color-embedded-modal);
 `)])),C(N(`card`,`
 background: var(--n-color-popover);
 `,[M(`embedded`,`
 background-color: var(--n-color-embedded-popover);
 `)]))]),X={title:[String,Function],contentClass:String,contentStyle:[Object,String],contentScrollable:Boolean,headerClass:String,headerStyle:[Object,String],headerExtraClass:String,headerExtraStyle:[Object,String],footerClass:String,footerStyle:[Object,String],embedded:Boolean,segmented:{type:[Boolean,Object],default:!1},size:String,bordered:{type:Boolean,default:!0},closable:Boolean,hoverable:Boolean,role:String,onClose:[Function,Array],tag:{type:String,default:`div`},cover:Function,content:[String,Function],footer:Function,action:Function,headerExtra:Function,closeFocusable:Boolean},qe=z(X),Je=l({name:`Card`,props:Object.assign(Object.assign({},O.props),X),slots:Object,setup(e){let t=()=>{let{onClose:t}=e;t&&H(t)},{inlineThemeDisabled:n,mergedClsPrefixRef:r,mergedRtlRef:i,mergedComponentPropsRef:a}=S(e),o=O(`Card`,`-card`,Ke,Oe,e,r),s=te(`Card`,i,r),c=h(()=>e.size||a?.value?.Card?.size||`medium`),l=h(()=>{let e=c.value,{self:{color:t,colorModal:n,colorTarget:r,textColor:i,titleTextColor:a,titleFontWeight:s,borderColor:l,actionColor:u,borderRadius:d,lineHeight:f,closeIconColor:p,closeIconColorHover:m,closeIconColorPressed:h,closeColorHover:g,closeColorPressed:_,closeBorderRadius:v,closeIconSize:y,closeSize:b,boxShadow:x,colorPopover:S,colorEmbedded:C,colorEmbeddedModal:w,colorEmbeddedPopover:T,[k(`padding`,e)]:E,[k(`fontSize`,e)]:D,[k(`titleFontSize`,e)]:O},common:{cubicBezierEaseInOut:A}}=o.value,{top:j,left:ee,bottom:M}=oe(E);return{"--n-bezier":A,"--n-border-radius":d,"--n-color":t,"--n-color-modal":n,"--n-color-popover":S,"--n-color-embedded":C,"--n-color-embedded-modal":w,"--n-color-embedded-popover":T,"--n-color-target":r,"--n-text-color":i,"--n-line-height":f,"--n-action-color":u,"--n-title-text-color":a,"--n-title-font-weight":s,"--n-close-icon-color":p,"--n-close-icon-color-hover":m,"--n-close-icon-color-pressed":h,"--n-close-color-hover":g,"--n-close-color-pressed":_,"--n-border-color":l,"--n-box-shadow":x,"--n-padding-top":j,"--n-padding-bottom":M,"--n-padding-left":ee,"--n-font-size":D,"--n-title-font-size":O,"--n-close-size":b,"--n-close-icon-size":y,"--n-close-border-radius":v}}),u=n?b(`card`,h(()=>c.value[0]),l,e):void 0;return{rtlEnabled:s,mergedClsPrefix:r,mergedTheme:o,handleCloseClick:t,cssVars:n?void 0:l,themeClass:u?.themeClass,onRender:u?.onRender}},render(){let{segmented:e,bordered:t,hoverable:n,mergedClsPrefix:r,rtlEnabled:i,onRender:a,embedded:o,tag:s,$slots:c}=this;return a?.(),u(s,{class:[`${r}-card`,this.themeClass,o&&`${r}-card--embedded`,{[`${r}-card--rtl`]:i,[`${r}-card--content-scrollable`]:this.contentScrollable,[`${r}-card--content${typeof e!=`boolean`&&e.content===`soft`?`-soft`:``}-segmented`]:e===!0||e!==!1&&e.content,[`${r}-card--footer${typeof e!=`boolean`&&e.footer===`soft`?`-soft`:``}-segmented`]:e===!0||e!==!1&&e.footer,[`${r}-card--action-segmented`]:e===!0||e!==!1&&e.action,[`${r}-card--bordered`]:t,[`${r}-card--hoverable`]:n}],style:this.cssVars,role:this.role},B(c.cover,e=>{let t=this.cover?R([this.cover()]):e;return t&&u(`div`,{class:`${r}-card-cover`,role:`none`},t)}),B(c.header,e=>{let{title:t}=this,n=t?R(typeof t==`function`?[t()]:[t]):e;return n||this.closable?u(`div`,{class:[`${r}-card-header`,this.headerClass],style:this.headerStyle,role:`heading`},u(`div`,{class:`${r}-card-header__main`,role:`heading`},n),B(c[`header-extra`],e=>{let t=this.headerExtra?R([this.headerExtra()]):e;return t&&u(`div`,{class:[`${r}-card-header__extra`,this.headerExtraClass],style:this.headerExtraStyle},t)}),this.closable&&u(A,{clsPrefix:r,class:`${r}-card-header__close`,onClick:this.handleCloseClick,focusable:this.closeFocusable,absolute:!0})):null}),B(c.default,e=>{let{content:t}=this,n=t?R(typeof t==`function`?[t()]:[t]):e;return n?this.contentScrollable?u(he,{class:`${r}-card__content-scrollbar`,contentClass:[`${r}-card-content`,this.contentClass],contentStyle:this.contentStyle},n):u(`div`,{class:[`${r}-card-content`,this.contentClass],style:this.contentStyle,role:`none`},n):null}),B(c.footer,e=>{let t=this.footer?R([this.footer()]):e;return t&&u(`div`,{class:[`${r}-card__footer`,this.footerClass],style:this.footerStyle,role:`none`},t)}),B(c.action,e=>{let t=this.action?R([this.action()]):e;return t&&u(`div`,{class:`${r}-card__action`,role:`none`},t)}))}}),Ye=U(`n-dialog-provider`);U(`n-dialog-api`),U(`n-dialog-reactive-list`);var Z={icon:Function,type:{type:String,default:`default`},title:[String,Function],closable:{type:Boolean,default:!0},negativeText:String,positiveText:String,positiveButtonProps:Object,negativeButtonProps:Object,content:[String,Function],action:Function,showIcon:{type:Boolean,default:!0},loading:Boolean,bordered:Boolean,iconPlacement:String,titleClass:[String,Array],titleStyle:[String,Object],contentClass:[String,Array],contentStyle:[String,Object],actionClass:[String,Array],actionStyle:[String,Object],onPositiveClick:Function,onNegativeClick:Function,onClose:Function,closeFocusable:Boolean},Xe=z(Z),Ze=j([N(`dialog`,`
 --n-icon-margin: var(--n-icon-margin-top) var(--n-icon-margin-right) var(--n-icon-margin-bottom) var(--n-icon-margin-left);
 word-break: break-word;
 line-height: var(--n-line-height);
 position: relative;
 background: var(--n-color);
 color: var(--n-text-color);
 box-sizing: border-box;
 margin: auto;
 border-radius: var(--n-border-radius);
 padding: var(--n-padding);
 transition: 
 border-color .3s var(--n-bezier),
 background-color .3s var(--n-bezier),
 color .3s var(--n-bezier);
 `,[E(`icon`,`
 color: var(--n-icon-color);
 `),M(`bordered`,`
 border: var(--n-border);
 `),M(`icon-top`,[E(`close`,`
 margin: var(--n-close-margin);
 `),E(`icon`,`
 margin: var(--n-icon-margin);
 `),E(`content`,`
 text-align: center;
 `),E(`title`,`
 justify-content: center;
 `),E(`action`,`
 justify-content: center;
 `)]),M(`icon-left`,[E(`icon`,`
 margin: var(--n-icon-margin);
 `),M(`closable`,[E(`title`,`
 padding-right: calc(var(--n-close-size) + 6px);
 `)])]),E(`close`,`
 position: absolute;
 right: 0;
 top: 0;
 margin: var(--n-close-margin);
 transition:
 background-color .3s var(--n-bezier),
 color .3s var(--n-bezier);
 z-index: 1;
 `),E(`content`,`
 font-size: var(--n-font-size);
 margin: var(--n-content-margin);
 position: relative;
 word-break: break-word;
 `,[M(`last`,`margin-bottom: 0;`)]),E(`action`,`
 display: flex;
 justify-content: flex-end;
 `,[j(`> *:not(:last-child)`,`
 margin-right: var(--n-action-space);
 `)]),E(`icon`,`
 font-size: var(--n-icon-size);
 transition: color .3s var(--n-bezier);
 `),E(`title`,`
 transition: color .3s var(--n-bezier);
 display: flex;
 align-items: center;
 font-size: var(--n-title-font-size);
 font-weight: var(--n-title-font-weight);
 color: var(--n-title-text-color);
 `),N(`dialog-icon-container`,`
 display: flex;
 justify-content: center;
 `)]),D(N(`dialog`,`
 width: 446px;
 max-width: calc(100vw - 32px);
 `)),N(`dialog`,[w(`
 width: 446px;
 max-width: calc(100vw - 32px);
 `)])]),Qe={default:()=>u(Ce,null),info:()=>u(Ce,null),success:()=>u(De,null),warning:()=>u(we,null),error:()=>u(Se,null)},$e=l({name:`Dialog`,alias:[`NimbusConfirmCard`,`Confirm`],props:Object.assign(Object.assign({},O.props),Z),slots:Object,setup(e){let{mergedComponentPropsRef:t,mergedClsPrefixRef:n,inlineThemeDisabled:r,mergedRtlRef:i}=S(e),a=te(`Dialog`,i,n),o=h(()=>{let{iconPlacement:n}=e;return n||t?.value?.Dialog?.iconPlacement||`left`});function s(t){let{onPositiveClick:n}=e;n&&n(t)}function c(t){let{onNegativeClick:n}=e;n&&n(t)}function l(){let{onClose:t}=e;t&&t()}let u=O(`Dialog`,`-dialog`,Ze,Ee,e,n),d=h(()=>{let{type:t}=e,n=o.value,{common:{cubicBezierEaseInOut:r},self:{fontSize:i,lineHeight:a,border:s,titleTextColor:c,textColor:l,color:d,closeBorderRadius:f,closeColorHover:p,closeColorPressed:m,closeIconColor:h,closeIconColorHover:g,closeIconColorPressed:_,closeIconSize:v,borderRadius:y,titleFontWeight:b,titleFontSize:x,padding:S,iconSize:C,actionSpace:w,contentMargin:T,closeSize:E,[n===`top`?`iconMarginIconTop`:`iconMargin`]:D,[n===`top`?`closeMarginIconTop`:`closeMargin`]:O,[k(`iconColor`,t)]:A}}=u.value,j=oe(D);return{"--n-font-size":i,"--n-icon-color":A,"--n-bezier":r,"--n-close-margin":O,"--n-icon-margin-top":j.top,"--n-icon-margin-right":j.right,"--n-icon-margin-bottom":j.bottom,"--n-icon-margin-left":j.left,"--n-icon-size":C,"--n-close-size":E,"--n-close-icon-size":v,"--n-close-border-radius":f,"--n-close-color-hover":p,"--n-close-color-pressed":m,"--n-close-icon-color":h,"--n-close-icon-color-hover":g,"--n-close-icon-color-pressed":_,"--n-color":d,"--n-text-color":l,"--n-border-radius":y,"--n-padding":S,"--n-line-height":a,"--n-border":s,"--n-content-margin":T,"--n-title-font-size":x,"--n-title-font-weight":b,"--n-title-text-color":c,"--n-action-space":w}}),f=r?b(`dialog`,h(()=>`${e.type[0]}${o.value[0]}`),d,e):void 0;return{mergedClsPrefix:n,rtlEnabled:a,mergedIconPlacement:o,mergedTheme:u,handlePositiveClick:s,handleNegativeClick:c,handleCloseClick:l,cssVars:r?void 0:d,themeClass:f?.themeClass,onRender:f?.onRender}},render(){var e;let{bordered:t,mergedIconPlacement:n,cssVars:r,closable:i,showIcon:a,title:o,content:s,action:c,negativeText:l,positiveText:d,positiveButtonProps:f,negativeButtonProps:p,handlePositiveClick:m,handleNegativeClick:h,mergedTheme:g,loading:_,type:v,mergedClsPrefix:y}=this;(e=this.onRender)==null||e.call(this);let b=a?u(ee,{clsPrefix:y,class:`${y}-dialog__icon`},{default:()=>B(this.$slots.icon,e=>e||(this.icon?x(this.icon):Qe[this.type]()))}):null,S=B(this.$slots.action,e=>e||d||l||c?u(`div`,{class:[`${y}-dialog__action`,this.actionClass],style:this.actionStyle},e||(c?[x(c)]:[this.negativeText&&u(ye,Object.assign({theme:g.peers.Button,themeOverrides:g.peerOverrides.Button,ghost:!0,size:`small`,onClick:h},p),{default:()=>x(this.negativeText)}),this.positiveText&&u(ye,Object.assign({theme:g.peers.Button,themeOverrides:g.peerOverrides.Button,size:`small`,type:v===`default`?`primary`:v,disabled:_,loading:_,onClick:m},f),{default:()=>x(this.positiveText)})])):null);return u(`div`,{class:[`${y}-dialog`,this.themeClass,this.closable&&`${y}-dialog--closable`,`${y}-dialog--icon-${n}`,t&&`${y}-dialog--bordered`,this.rtlEnabled&&`${y}-dialog--rtl`],style:r,role:`dialog`},i?B(this.$slots.close,e=>{let t=[`${y}-dialog__close`,this.rtlEnabled&&`${y}-dialog--rtl`];return e?u(`div`,{class:t},e):u(A,{focusable:this.closeFocusable,clsPrefix:y,class:t,onClick:this.handleCloseClick})}):null,a&&n===`top`?u(`div`,{class:`${y}-dialog-icon-container`},b):null,u(`div`,{class:[`${y}-dialog__title`,this.titleClass],style:this.titleStyle},a&&n===`left`?b:null,V(this.$slots.header,()=>[x(o)])),u(`div`,{class:[`${y}-dialog__content`,S?``:`${y}-dialog__content--last`,this.contentClass],style:this.contentStyle},V(this.$slots.default,()=>[x(s)])),S)}}),Q=`n-draggable`;function et(e,n){let r,i=h(()=>e.value!==!1),a=h(()=>i.value?Q:``),o=h(()=>{let t=e.value;return t===!0||t===!1?!0:t?t.bounds!==`none`:!0});function s(e){let t=e.querySelector(`.${Q}`);if(!t||!a.value)return;let i=0,s=0,c=0,l=0,u=0,d=0,f,p=null,m=null;function h(t){t.preventDefault(),f=t;let{x:n,y:r,right:a,bottom:o}=e.getBoundingClientRect();s=n,l=r,i=window.innerWidth-a,c=window.innerHeight-o;let{left:p,top:m}=e.style;u=+m.slice(0,-2),d=+p.slice(0,-2)}function g(){m&&=(e.style.top=`${m.y}px`,e.style.left=`${m.x}px`,null),p=null}function _(e){if(!f)return;let{clientX:t,clientY:n}=f,r=e.clientX-t,a=e.clientY-n;o.value&&(r>i?r=i:-r>s&&(r=-s),a>c?a=c:-a>l&&(a=-l)),m={x:r+d,y:a+u},p||=requestAnimationFrame(g)}function v(){f=void 0,p&&=(cancelAnimationFrame(p),null),m&&=(e.style.top=`${m.y}px`,e.style.left=`${m.x}px`,null),n.onEnd(e)}I(`mousedown`,t,h),I(`mousemove`,window,_),I(`mouseup`,window,v),r=()=>{p&&cancelAnimationFrame(p),P(`mousedown`,t,h),P(`mousemove`,window,_),P(`mouseup`,window,v)}}function c(){r&&=(r(),void 0)}return t(c),{stopDrag:c,startDrag:s,draggableRef:i,draggableClassRef:a}}var $=Object.assign(Object.assign({},X),Z),tt=z($),nt=l({name:`ModalBody`,inheritAttrs:!1,slots:Object,props:Object.assign(Object.assign({show:{type:Boolean,required:!0},preset:String,displayDirective:{type:String,required:!0},trapFocus:{type:Boolean,default:!0},autoFocus:{type:Boolean,default:!0},blockScroll:Boolean,draggable:{type:[Boolean,Object],default:!1},maskHidden:Boolean},$),{renderMask:Function,onClickoutside:Function,onBeforeLeave:{type:Function,required:!0},onAfterLeave:{type:Function,required:!0},onPositiveClick:{type:Function,required:!0},onNegativeClick:{type:Function,required:!0},onClose:{type:Function,required:!0},onAfterEnter:Function,onEsc:Function}),setup(t){let r=s(null),i=s(null),a=s(t.show),o=s(null),l=s(null),u=e(F),d=null;n(g(t,`show`),e=>{e&&(d=u.getMousePosition())},{immediate:!0});let{stopDrag:f,startDrag:p,draggableRef:v,draggableClassRef:y}=et(g(t,`draggable`),{onEnd:e=>{C(e)}}),b=h(()=>_([t.titleClass,y.value])),x=h(()=>_([t.headerClass,y.value]));n(g(t,`show`),e=>{e&&(a.value=!0)}),We(h(()=>t.blockScroll&&a.value));function S(){if(u.transformOriginRef.value===`center`)return``;let{value:e}=o,{value:t}=l;return e===null||t===null?``:i.value?`${e}px ${t+i.value.containerScrollTop}px`:``}function C(e){if(u.transformOriginRef.value===`center`||!d||!i.value)return;let t=i.value.containerScrollTop,{offsetLeft:n,offsetTop:r}=e,a=d.y;o.value=-(n-d.x),l.value=-(r-a-t),e.style.transformOrigin=S()}function w(e){m(()=>{C(e)})}function T(e){e.style.transformOrigin=S(),t.onBeforeLeave()}function E(e){let n=e;v.value&&p(n),t.onAfterEnter&&t.onAfterEnter(n)}function D(){a.value=!1,o.value=null,l.value=null,f(),t.onAfterLeave()}function O(){let{onClose:e}=t;e&&e()}function k(){t.onNegativeClick()}function A(){t.onPositiveClick()}let j=s(null);return n(j,e=>{e&&m(()=>{let t=e.el;t&&r.value!==t&&(r.value=t)})}),c(ie,r),c(de,null),c(ue,null),{mergedTheme:u.mergedThemeRef,appear:u.appearRef,isMounted:u.isMountedRef,mergedClsPrefix:u.mergedClsPrefixRef,bodyRef:r,scrollbarRef:i,draggableClass:y,displayed:a,childNodeRef:j,cardHeaderClass:x,dialogTitleClass:b,handlePositiveClick:A,handleNegativeClick:k,handleCloseClick:O,handleAfterEnter:E,handleAfterLeave:D,handleBeforeLeave:T,handleEnter:w}},render(){let{$slots:e,$attrs:t,handleEnter:n,handleAfterEnter:i,handleAfterLeave:o,handleBeforeLeave:s,preset:c,mergedClsPrefix:l}=this,d=null;if(!c){if(d=be(`default`,e.default,{draggableClass:this.draggableClass}),!d){xe(`modal`,`default slot is empty`);return}d=f(d),d.props=a({class:`${l}-modal`},t,d.props||{})}return this.displayDirective===`show`||this.displayed||this.show?r(u(`div`,{role:`none`,class:[`${l}-modal-body-wrapper`,this.maskHidden&&`${l}-modal-body-wrapper--mask-hidden`]},u(he,{ref:`scrollbarRef`,theme:this.mergedTheme.peers.Scrollbar,themeOverrides:this.mergedTheme.peerOverrides.Scrollbar,contentClass:`${l}-modal-scroll-content`},{default:()=>[this.renderMask?.call(this),u(pe,{disabled:!this.trapFocus||this.maskHidden,active:this.show,onEsc:this.onEsc,autoFocus:this.autoFocus},{default:()=>u(y,{name:`fade-in-scale-up-transition`,appear:this.appear??this.isMounted,onEnter:n,onAfterEnter:i,onAfterLeave:o,onBeforeLeave:s},{default:()=>{let t=[[v,this.show]],{onClickoutside:n}=this;return n&&t.push([ne,this.onClickoutside,void 0,{capture:!0}]),r(this.preset===`confirm`||this.preset===`dialog`?u($e,Object.assign({},this.$attrs,{class:[`${l}-modal`,this.$attrs.class],ref:`bodyRef`,theme:this.mergedTheme.peers.Dialog,themeOverrides:this.mergedTheme.peerOverrides.Dialog},L(this.$props,Xe),{titleClass:this.dialogTitleClass,"aria-modal":`true`}),e):this.preset===`card`?u(Je,Object.assign({},this.$attrs,{ref:`bodyRef`,class:[`${l}-modal`,this.$attrs.class],theme:this.mergedTheme.peers.Card,themeOverrides:this.mergedTheme.peerOverrides.Card},L(this.$props,qe),{headerClass:this.cardHeaderClass,"aria-modal":`true`,role:`dialog`}),e):this.childNodeRef=d,t)}})})]})),[[v,this.displayDirective===`if`||this.displayed||this.show]]):null}}),rt=j([N(`modal-container`,`
 position: fixed;
 left: 0;
 top: 0;
 height: 0;
 width: 0;
 display: flex;
 `),N(`modal-mask`,`
 position: fixed;
 left: 0;
 right: 0;
 top: 0;
 bottom: 0;
 background-color: rgba(0, 0, 0, .4);
 `,[ve({enterDuration:`.25s`,leaveDuration:`.25s`,enterCubicBezier:`var(--n-bezier-ease-out)`,leaveCubicBezier:`var(--n-bezier-ease-out)`})]),N(`modal-body-wrapper`,`
 position: fixed;
 left: 0;
 right: 0;
 top: 0;
 bottom: 0;
 overflow: visible;
 `,[N(`modal-scroll-content`,`
 min-height: 100%;
 display: flex;
 position: relative;
 `),M(`mask-hidden`,`pointer-events: none;`,[N(`modal-scroll-content`,[j(`> *`,`
 pointer-events: all;
 `)])])]),N(`modal`,`
 position: relative;
 align-self: center;
 color: var(--n-text-color);
 margin: auto;
 box-shadow: var(--n-box-shadow);
 `,[ge({duration:`.25s`,enterScale:`.5`}),j(`.${Q}`,`
 cursor: move;
 user-select: none;
 `)])]),it=l({name:`Modal`,inheritAttrs:!1,props:Object.assign(Object.assign(Object.assign(Object.assign({},O.props),{show:Boolean,showMask:{type:Boolean,default:!0},maskClosable:{type:Boolean,default:!0},preset:String,to:[String,Object],displayDirective:{type:String,default:`if`},transformOrigin:{type:String,default:`mouse`},zIndex:Number,autoFocus:{type:Boolean,default:!0},trapFocus:{type:Boolean,default:!0},closeOnEsc:{type:Boolean,default:!0},blockScroll:{type:Boolean,default:!0}}),$),{draggable:[Boolean,Object],onEsc:Function,"onUpdate:show":[Function,Array],onUpdateShow:[Function,Array],onAfterEnter:Function,onBeforeLeave:Function,onAfterLeave:Function,onClose:Function,onPositiveClick:Function,onNegativeClick:Function,onMaskClick:Function,internalDialog:Boolean,internalModal:Boolean,internalAppear:{type:Boolean,default:void 0},overlayStyle:[String,Object],onBeforeHide:Function,onAfterHide:Function,onHide:Function,unstableShowMask:{type:Boolean,default:void 0}}),slots:Object,setup(t){let n=s(null),{mergedClsPrefixRef:r,namespaceRef:i,inlineThemeDisabled:a}=S(t),o=O(`Modal`,`-modal`,rt,Te,t,r),l=Fe(64),u=je(),d=T(),f=t.internalDialog?e(Ye,null):null,p=t.internalModal?e(se,null):null,m=Re();function _(e){let{onUpdateShow:n,"onUpdate:show":r,onHide:i}=t;n&&H(n,e),r&&H(r,e),i&&!e&&i(e)}function v(){let{onClose:e}=t;e?Promise.resolve(e()).then(e=>{e!==!1&&_(!1)}):_(!1)}function y(){let{onPositiveClick:e}=t;e?Promise.resolve(e()).then(e=>{e!==!1&&_(!1)}):_(!1)}function x(){let{onNegativeClick:e}=t;e?Promise.resolve(e()).then(e=>{e!==!1&&_(!1)}):_(!1)}function C(){let{onBeforeLeave:e,onBeforeHide:n}=t;e&&H(e),n&&n()}function w(){let{onAfterLeave:e,onAfterHide:n}=t;e&&H(e),n&&n()}function E(e){let{onMaskClick:r}=t;r&&r(e),t.maskClosable&&n.value?.contains(ae(e))&&_(!1)}function D(e){var n;(n=t.onEsc)==null||n.call(t),t.show&&t.closeOnEsc&&fe(e)&&(m.value||_(!1))}c(F,{getMousePosition:()=>{let e=f||p;if(e){let{clickedRef:t,clickedPositionRef:n}=e;if(t.value&&n.value)return n.value}return l.value?u.value:null},mergedClsPrefixRef:r,mergedThemeRef:o,isMountedRef:d,appearRef:g(t,`internalAppear`),transformOriginRef:g(t,`transformOrigin`)});let k=h(()=>{let{common:{cubicBezierEaseOut:e},self:{boxShadow:t,color:n,textColor:r}}=o.value;return{"--n-bezier-ease-out":e,"--n-box-shadow":t,"--n-color":n,"--n-text-color":r}}),A=a?b(`theme-class`,void 0,k,t):void 0;return{mergedClsPrefix:r,namespace:i,isMounted:d,containerRef:n,presetProps:h(()=>L(t,tt)),handleEsc:D,handleAfterLeave:w,handleClickoutside:E,handleBeforeLeave:C,doUpdateShow:_,handleNegativeClick:x,handlePositiveClick:y,handleCloseClick:v,cssVars:a?void 0:k,themeClass:A?.themeClass,onRender:A?.onRender}},render(){let{mergedClsPrefix:e}=this;return u(le,{to:this.to,show:this.show},{default:()=>{var t;(t=this.onRender)==null||t.call(this);let{showMask:n}=this;return r(u(`div`,{role:`none`,ref:`containerRef`,class:[`${e}-modal-container`,this.themeClass,this.namespace],style:this.cssVars},u(nt,Object.assign({style:this.overlayStyle},this.$attrs,{ref:`bodyWrapper`,displayDirective:this.displayDirective,show:this.show,preset:this.preset,autoFocus:this.autoFocus,trapFocus:this.trapFocus,draggable:this.draggable,blockScroll:this.blockScroll,maskHidden:!n},this.presetProps,{onEsc:this.handleEsc,onClose:this.handleCloseClick,onNegativeClick:this.handleNegativeClick,onPositiveClick:this.handlePositiveClick,onBeforeLeave:this.handleBeforeLeave,onAfterEnter:this.onAfterEnter,onAfterLeave:this.handleAfterLeave,onClickoutside:n?void 0:this.handleClickoutside,renderMask:n?()=>u(y,{name:`fade-in-transition`,key:`mask`,appear:this.internalAppear??this.isMounted},{default:()=>this.show?u(`div`,{"aria-hidden":!0,ref:`containerRef`,class:`${e}-modal-mask`,onClick:this.handleClickoutside}):null}):void 0}),this.$slots)),[[_e,{zIndex:this.zIndex,enabled:this.show}]])}})}});export{it as t};