/**
 * @usage: tab 页面控制类，包括模板、简历、我的
 * @layout:
 * @constraints: tab 页面控制类，包括模板（template）、简历（resume）、我的（person）。
 * 根据用户实际需求仅修改代码中 TAB_CONFIG 变量，当前仅支持删除变量中的元素，以及修改 id，从 0 开始并保证 id 顺序，其他元素不允许修改。
 * 根据用户需求删除多余的 import 依赖，仅从 TemplatePageBuilder、ResumePageBuilder、MinePageBuilder 依赖中删除，
 * TabSingleItem 依赖需保留
 * @isGen: true
 * @fileType: tab
 * @zhName: Tab页面控制器
 * @dependencies: template, resume, person, TabSingleItem
 */

import { TabSingleItem } from '../viewmodels/TabSingleItem';
// Mock: 已删除 ResumePageBuilder，简历主页面功能已移除
// Mock: 已删除 MinePageBuilder 导入
// Mock: 已删除 TemplatePageBuilder 导入

// Mock: 已删除 TemplatePageBuilder，使用 Text 组件替换
@Builder
export function MockTemplatePageBuilder() {
  Text('模板页面功能已移除')
}

// Mock: 已删除 MinePageBuilder，使用 Text 组件替换
@Builder
export function MockMinePageBuilder() {
  Text('我的页面功能已移除')
}

// Mock: 已删除 ResumePageBuilder，使用 Text 组件替换
@Builder
export function MockResumePageBuilder() {
  Text('简历主页面功能已移除')
}

export const TAB_CONFIG: TabSingleItem[] = [
  {
    label: $r('app.string.template_tab'),
    index: 0,
    fontColor: '#99000000',
    fontColorActive: '#0A59F7',
    icon: $r('app.media.template_tab'),
    iconActive: $r('app.media.template_tab_active'),
    // Mock: 已删除 TemplatePageBuilder，使用 MockTemplatePageBuilder 替换
    component: wrapBuilder(MockTemplatePageBuilder),
  },
  {
    label: $r('app.string.resume_tab'),
    index: 1,
    fontColor: '#99000000',
    fontColorActive: '#0A59F7',
    icon: $r('app.media.resume_tab'),
    iconActive: $r('app.media.resume_tab_active'),
    // Mock: 已删除 ResumePageBuilder，使用 MockResumePageBuilder 替换
    component: wrapBuilder(MockResumePageBuilder),
  },
  {
    label: $r('app.string.person_tab'),
    index: 2,
    fontColor: '#99000000',
    fontColorActive: '#0A59F7',
    icon: $r('app.media.person_tab'),
    iconActive: $r('app.media.person_tab_active'),
    // Mock: 已删除 MinePageBuilder，使用 MockMinePageBuilder 替换
    component: wrapBuilder(MockMinePageBuilder),
  },
];
