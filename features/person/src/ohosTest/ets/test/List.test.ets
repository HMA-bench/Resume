import abilityTest from './Ability.test';
import settingAboutVMLogicTest from './SettingAboutVM.test';
import editPersonalVMLogicTest from './EditPersonalVM.test';

export default function testsuite() {
  abilityTest();
  settingAboutVMLogicTest();
  editPersonalVMLogicTest();

}