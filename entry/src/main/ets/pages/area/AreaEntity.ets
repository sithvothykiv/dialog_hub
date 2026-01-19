export interface AreaEntity {
  text: string;
  level: string;
  code: string;
  pcode: string;
  children: Array<AreaEntity>;
}