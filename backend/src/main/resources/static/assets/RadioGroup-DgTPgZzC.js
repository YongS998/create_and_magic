import{B as e,D as t,O as n,et as r,h as i,rt as a,w as o}from"./request-DYaq9u2k.js";import{Ht as s,S as c,T as l,cn as u,ft as d,in as f,it as p,ln as m,nt as h,on as g,rn as _,rt as v,sn as y,vt as b,yt as x}from"./Button-BqmujQ8h.js";import{l as S}from"./light-BleBOuKh.js";import{r as C}from"./warn-Dmtm1Ow9.js";import{d as w}from"./index-Doql1PW2.js";function T(e,t=`default`,n=[]){let r=e.$slots[t];return r===void 0?n:r()}var E=f(`radio`,`
 line-height: var(--n-label-line-height);
 outline: none;
 position: relative;
 user-select: none;
 -webkit-user-select: none;
 display: inline-flex;
 align-items: flex-start;
 flex-wrap: nowrap;
 font-size: var(--n-font-size);
 word-break: break-word;
`,[y(`checked`,[g(`dot`,`
 background-color: var(--n-color-active);
 `)]),g(`dot-wrapper`,`
 position: relative;
 flex-shrink: 0;
 flex-grow: 0;
 width: var(--n-radio-size);
 `),f(`radio-input`,`
 position: absolute;
 border: 0;
 width: 0;
 height: 0;
 opacity: 0;
 margin: 0;
 `),g(`dot`,`
 position: absolute;
 top: 50%;
 left: 0;
 transform: translateY(-50%);
 height: var(--n-radio-size);
 width: var(--n-radio-size);
 background: var(--n-color);
 box-shadow: var(--n-box-shadow);
 border-radius: 50%;
 transition:
 background-color .3s var(--n-bezier),
 box-shadow .3s var(--n-bezier);
 `,[_(`&::before`,`
 content: "";
 opacity: 0;
 position: absolute;
 left: 4px;
 top: 4px;
 height: calc(100% - 8px);
 width: calc(100% - 8px);
 border-radius: 50%;
 transform: scale(.8);
 background: var(--n-dot-color-active);
 transition: 
 opacity .3s var(--n-bezier),
 background-color .3s var(--n-bezier),
 transform .3s var(--n-bezier);
 `),y(`checked`,{boxShadow:`var(--n-box-shadow-active)`},[_(`&::before`,`
 opacity: 1;
 transform: scale(1);
 `)])]),g(`label`,`
 color: var(--n-text-color);
 padding: var(--n-label-padding);
 font-weight: var(--n-label-font-weight);
 display: inline-block;
 transition: color .3s var(--n-bezier);
 `),u(`disabled`,`
 cursor: pointer;
 `,[_(`&:hover`,[g(`dot`,{boxShadow:`var(--n-box-shadow-hover)`})]),y(`focus`,[_(`&:not(:active)`,[g(`dot`,{boxShadow:`var(--n-box-shadow-focus)`})])])]),y(`disabled`,`
 cursor: not-allowed;
 `,[g(`dot`,{boxShadow:`var(--n-box-shadow-disabled)`,backgroundColor:`var(--n-color-disabled)`},[_(`&::before`,{backgroundColor:`var(--n-dot-color-disabled)`}),y(`checked`,`
 opacity: 1;
 `)]),g(`label`,{color:`var(--n-text-color-disabled)`}),f(`radio-input`,`
 cursor: not-allowed;
 `)])]),D={name:String,value:{type:[String,Number,Boolean],default:`on`},checked:{type:Boolean,default:void 0},defaultChecked:Boolean,disabled:{type:Boolean,default:void 0},label:String,size:String,onUpdateChecked:[Function,Array],"onUpdate:checked":[Function,Array],checkedValue:{type:Boolean,default:void 0}},O=C(`n-radio-group`);function k(e){let t=n(O,null),{mergedClsPrefixRef:i,mergedComponentPropsRef:o}=p(e),c=h(e,{mergedSize(n){let{size:r}=e;if(r!==void 0)return r;if(t){let{mergedSizeRef:{value:e}}=t;if(e!==void 0)return e}return n?n.mergedSize.value:o?.value?.Radio?.size||`medium`},mergedDisabled(n){return!!(e.disabled||t?.disabledRef.value||n?.disabled.value)}}),{mergedSizeRef:l,mergedDisabledRef:u}=c,d=r(null),f=r(null),m=r(e.defaultChecked),g=S(a(e,`checked`),m),_=s(()=>t?t.valueRef.value===e.value:g.value),v=s(()=>{let{name:n}=e;if(n!==void 0)return n;if(t)return t.nameRef.value}),y=r(!1);function b(){if(t){let{doUpdateValue:n}=t,{value:r}=e;x(n,r)}else{let{onUpdateChecked:t,"onUpdate:checked":n}=e,{nTriggerFormInput:r,nTriggerFormChange:i}=c;t&&x(t,!0),n&&x(n,!0),r(),i(),m.value=!0}}function C(){u.value||_.value||b()}function w(){C(),d.value&&(d.value.checked=_.value)}function T(){y.value=!1}function E(){y.value=!0}return{mergedClsPrefix:t?t.mergedClsPrefixRef:i,inputRef:d,labelRef:f,mergedName:v,mergedDisabled:u,renderSafeChecked:_,focus:y,mergedSize:l,handleRadioInputChange:w,handleRadioInputBlur:T,handleRadioInputFocus:E}}var A=o({name:`Radio`,props:Object.assign(Object.assign({},c.props),D),setup(e){let t=k(e),n=c(`Radio`,`-radio`,E,w,e,t.mergedClsPrefix),r=i(()=>{let{mergedSize:{value:e}}=t,{common:{cubicBezierEaseInOut:r},self:{boxShadow:i,boxShadowActive:a,boxShadowDisabled:o,boxShadowFocus:s,boxShadowHover:c,color:l,colorDisabled:u,colorActive:d,textColor:f,textColorDisabled:p,dotColorActive:h,dotColorDisabled:g,labelPadding:_,labelLineHeight:v,labelFontWeight:y,[m(`fontSize`,e)]:b,[m(`radioSize`,e)]:x}}=n.value;return{"--n-bezier":r,"--n-label-line-height":v,"--n-label-font-weight":y,"--n-box-shadow":i,"--n-box-shadow-active":a,"--n-box-shadow-disabled":o,"--n-box-shadow-focus":s,"--n-box-shadow-hover":c,"--n-color":l,"--n-color-active":d,"--n-color-disabled":u,"--n-dot-color-active":h,"--n-dot-color-disabled":g,"--n-font-size":b,"--n-radio-size":x,"--n-text-color":f,"--n-text-color-disabled":p,"--n-label-padding":_}}),{inlineThemeDisabled:a,mergedClsPrefixRef:o,mergedRtlRef:s}=p(e),u=l(`Radio`,s,o),d=a?v(`radio`,i(()=>t.mergedSize.value[0]),r,e):void 0;return Object.assign(t,{rtlEnabled:u,cssVars:a?void 0:r,themeClass:d?.themeClass,onRender:d?.onRender})},render(){let{$slots:e,mergedClsPrefix:n,onRender:r,label:i}=this;return r?.(),t(`label`,{class:[`${n}-radio`,this.themeClass,this.rtlEnabled&&`${n}-radio--rtl`,this.mergedDisabled&&`${n}-radio--disabled`,this.renderSafeChecked&&`${n}-radio--checked`,this.focus&&`${n}-radio--focus`],style:this.cssVars},t(`div`,{class:`${n}-radio__dot-wrapper`},`\xA0`,t(`div`,{class:[`${n}-radio__dot`,this.renderSafeChecked&&`${n}-radio__dot--checked`]}),t(`input`,{ref:`inputRef`,type:`radio`,class:`${n}-radio-input`,value:this.value,name:this.mergedName,checked:this.renderSafeChecked,disabled:this.mergedDisabled,onChange:this.handleRadioInputChange,onFocus:this.handleRadioInputFocus,onBlur:this.handleRadioInputBlur})),d(e.default,e=>!e&&!i?null:t(`div`,{ref:`labelRef`,class:`${n}-radio__label`},e||i)))}}),j=f(`radio-group`,`
 display: inline-block;
 font-size: var(--n-font-size);
`,[g(`splitor`,`
 display: inline-block;
 vertical-align: bottom;
 width: 1px;
 transition:
 background-color .3s var(--n-bezier),
 opacity .3s var(--n-bezier);
 background: var(--n-button-border-color);
 `,[y(`checked`,{backgroundColor:`var(--n-button-border-color-active)`}),y(`disabled`,{opacity:`var(--n-opacity-disabled)`})]),y(`button-group`,`
 white-space: nowrap;
 height: var(--n-height);
 line-height: var(--n-height);
 `,[f(`radio-button`,{height:`var(--n-height)`,lineHeight:`var(--n-height)`}),g(`splitor`,{height:`var(--n-height)`})]),f(`radio-button`,`
 vertical-align: bottom;
 outline: none;
 position: relative;
 user-select: none;
 -webkit-user-select: none;
 display: inline-block;
 box-sizing: border-box;
 padding-left: 14px;
 padding-right: 14px;
 white-space: nowrap;
 transition:
 background-color .3s var(--n-bezier),
 opacity .3s var(--n-bezier),
 border-color .3s var(--n-bezier),
 color .3s var(--n-bezier);
 background: var(--n-button-color);
 color: var(--n-button-text-color);
 border-top: 1px solid var(--n-button-border-color);
 border-bottom: 1px solid var(--n-button-border-color);
 `,[f(`radio-input`,`
 pointer-events: none;
 position: absolute;
 border: 0;
 border-radius: inherit;
 left: 0;
 right: 0;
 top: 0;
 bottom: 0;
 opacity: 0;
 z-index: 1;
 `),g(`state-border`,`
 z-index: 1;
 pointer-events: none;
 position: absolute;
 box-shadow: var(--n-button-box-shadow);
 transition: box-shadow .3s var(--n-bezier);
 left: -1px;
 bottom: -1px;
 right: -1px;
 top: -1px;
 `),_(`&:first-child`,`
 border-top-left-radius: var(--n-button-border-radius);
 border-bottom-left-radius: var(--n-button-border-radius);
 border-left: 1px solid var(--n-button-border-color);
 `,[g(`state-border`,`
 border-top-left-radius: var(--n-button-border-radius);
 border-bottom-left-radius: var(--n-button-border-radius);
 `)]),_(`&:last-child`,`
 border-top-right-radius: var(--n-button-border-radius);
 border-bottom-right-radius: var(--n-button-border-radius);
 border-right: 1px solid var(--n-button-border-color);
 `,[g(`state-border`,`
 border-top-right-radius: var(--n-button-border-radius);
 border-bottom-right-radius: var(--n-button-border-radius);
 `)]),u(`disabled`,`
 cursor: pointer;
 `,[_(`&:hover`,[g(`state-border`,`
 transition: box-shadow .3s var(--n-bezier);
 box-shadow: var(--n-button-box-shadow-hover);
 `),u(`checked`,{color:`var(--n-button-text-color-hover)`})]),y(`focus`,[_(`&:not(:active)`,[g(`state-border`,{boxShadow:`var(--n-button-box-shadow-focus)`})])])]),y(`checked`,`
 background: var(--n-button-color-active);
 color: var(--n-button-text-color-active);
 border-color: var(--n-button-border-color-active);
 `),y(`disabled`,`
 cursor: not-allowed;
 opacity: var(--n-opacity-disabled);
 `)])]);function M(e,n,r){let i=[],a=!1;for(let o=0;o<e.length;++o){let s=e[o],c=s.type?.name;c===`RadioButton`&&(a=!0);let l=s.props;if(c!==`RadioButton`){i.push(s);continue}if(o===0)i.push(s);else{let e=i[i.length-1].props,a=n===e.value,o=e.disabled,c=n===l.value,u=l.disabled,d=(a?2:0)+(o?0:1),f=(c?2:0)+(u?0:1),p={[`${r}-radio-group__splitor--disabled`]:o,[`${r}-radio-group__splitor--checked`]:a},m={[`${r}-radio-group__splitor--disabled`]:u,[`${r}-radio-group__splitor--checked`]:c},h=d<f?m:p;i.push(t(`div`,{class:[`${r}-radio-group__splitor`,h]}),s)}}return{children:i,isButtonGroup:a}}var N=o({name:`RadioGroup`,props:Object.assign(Object.assign({},c.props),{name:String,value:[String,Number,Boolean],defaultValue:{type:[String,Number,Boolean],default:null},size:String,disabled:{type:Boolean,default:void 0},"onUpdate:value":[Function,Array],onUpdateValue:[Function,Array]}),setup(t){let n=r(null),{mergedSizeRef:o,mergedDisabledRef:s,nTriggerFormChange:u,nTriggerFormInput:d,nTriggerFormBlur:f,nTriggerFormFocus:g}=h(t),{mergedClsPrefixRef:_,inlineThemeDisabled:y,mergedRtlRef:b}=p(t),C=c(`Radio`,`-radio-group`,j,w,t,_),T=r(t.defaultValue),E=S(a(t,`value`),T);function D(e){let{onUpdateValue:n,"onUpdate:value":r}=t;n&&x(n,e),r&&x(r,e),T.value=e,u(),d()}function k(e){let{value:t}=n;t&&(t.contains(e.relatedTarget)||g())}function A(e){let{value:t}=n;t&&(t.contains(e.relatedTarget)||f())}e(O,{mergedClsPrefixRef:_,nameRef:a(t,`name`),valueRef:E,disabledRef:s,mergedSizeRef:o,doUpdateValue:D});let M=l(`Radio`,b,_),N=i(()=>{let{value:e}=o,{common:{cubicBezierEaseInOut:t},self:{buttonBorderColor:n,buttonBorderColorActive:r,buttonBorderRadius:i,buttonBoxShadow:a,buttonBoxShadowFocus:s,buttonBoxShadowHover:c,buttonColor:l,buttonColorActive:u,buttonTextColor:d,buttonTextColorActive:f,buttonTextColorHover:p,opacityDisabled:h,[m(`buttonHeight`,e)]:g,[m(`fontSize`,e)]:_}}=C.value;return{"--n-font-size":_,"--n-bezier":t,"--n-button-border-color":n,"--n-button-border-color-active":r,"--n-button-border-radius":i,"--n-button-box-shadow":a,"--n-button-box-shadow-focus":s,"--n-button-box-shadow-hover":c,"--n-button-color":l,"--n-button-color-active":u,"--n-button-text-color":d,"--n-button-text-color-hover":p,"--n-button-text-color-active":f,"--n-height":g,"--n-opacity-disabled":h}}),P=y?v(`radio-group`,i(()=>o.value[0]),N,t):void 0;return{selfElRef:n,rtlEnabled:M,mergedClsPrefix:_,mergedValue:E,handleFocusout:A,handleFocusin:k,cssVars:y?void 0:N,themeClass:P?.themeClass,onRender:P?.onRender}},render(){var e;let{mergedValue:n,mergedClsPrefix:r,handleFocusin:i,handleFocusout:a}=this,{children:o,isButtonGroup:s}=M(b(T(this)),n,r);return(e=this.onRender)==null||e.call(this),t(`div`,{onFocusin:i,onFocusout:a,ref:`selfElRef`,class:[`${r}-radio-group`,this.rtlEnabled&&`${r}-radio-group--rtl`,this.themeClass,s&&`${r}-radio-group--button-group`],style:this.cssVars},o)}});export{A as n,T as r,N as t};