-- Original assignment seed data. Run once after 01 in an empty database.
-- IDs depend on original insertion order and default auto-increment settings.
-- Manufacturer table

INSERT INTO Manufacturer (Name)
VALUES
('Aaon'),
('AAON'),
('Armstrong'),
('Grundfos'),
('Bell & Gossett'),
('Condair'),
('Cummins'),
('Daikin'),
('Greenheck'),
('CaptiveAire'),
('Huntair'),
('IAC'),
('Lochinvar'),
('MITSUBISHI'),
('Mitsubishi'),
('POWER QUALITY INTERNATIONAL'),
('Price'),
('PRICE'),
('Quincy'),
('Southern Tier Technologies'),
('Eaton'),
('Siemens'),
('GE'),
('King Electric'),
('Nordyne'),
('Armstrong Air'),
('Goodman / Amana'),
('Midea');







-- Category table Using UniFormat

INSERT INTO Category (ParentID, Name)
VALUES (NULL, 'Services');

SET @ServicesID = LAST_INSERT_ID();

INSERT INTO Category (ParentID, Name)
VALUES
(@ServicesID, 'Plumbing'),
(@ServicesID, 'HVAC'),
(@ServicesID, 'Electrical');



SET @PlumbingID = (
    SELECT CategoryID
    FROM Category
    WHERE Name = 'Plumbing'
);

SET @HVACID = (
    SELECT CategoryID
    FROM Category
    WHERE Name = 'HVAC'
);

SET @ElectricalID = (
    SELECT CategoryID
    FROM Category
    WHERE Name = 'Electrical'
);



INSERT INTO Category (ParentID, Name)
VALUES
(@PlumbingID, 'Domestic Water Distribution'),
(@PlumbingID, 'Other Plumbing Systems'),

(@HVACID, 'Heat Generating Systems'),
(@HVACID, 'Cooling Generating Systems'),
(@HVACID, 'Distribution Systems'),
(@HVACID, 'Terminal & Package Units'),
(@HVACID, 'Controls & Instrumentation'),
(@HVACID, 'Other HVAC Systems & Equipment'),

(@ElectricalID, 'Electrical Service & Distribution'),
(@ElectricalID, 'Lighting & Branch Wiring'),
(@ElectricalID, 'Other Electrical Systems');




-- Product table
INSERT INTO Product (Name, CategoryID, ManufacturerID, ModelNum)
VALUES
('Terminal & Package Units:Aaon:RQ-003', 10, 1, 'RQ-003'),
('Terminal & Package Units:AAON:RQ-003', 10, 2, 'RQ-003'),

('Distribution Systems:Armstrong:VAS-6U', 9, 3, 'VAS-6U'),
('Distribution Systems:Armstrong:VAS-2', 9, 3, 'VAS-2'),
('Distribution Systems:Grundfos:TP 40LP5/5.2', 9, 4, 'TP 40LP5/5.2'),
('Distribution Systems:Armstrong:50-L', 9, 3, '50-L'),
('Distribution Systems:Bell & Gossett:XL 65-130', 9, 5, 'XL 65-130'),
('Distribution Systems:Bell & Gossett:TP 40LP5/5.2', 9, 5, 'TP 40LP5/5.2'),

('Other HVAC Systems & Equipment:Condair:RS 180', 12, 6, 'RS 180'),

('Other Electrical Systems:Cummins', 15, 7, NULL),

('Cooling Generating Systems:Daikin:R32-10T', 8, 8, 'R32-10T'),

('Distribution Systems:Greenheck:SP-A390-VG', 9, 9, 'SP-A390-VG'),
('Distribution Systems:Greenheck:SP-B200', 9, 9, 'SP-B200'),
('Distribution Systems:Greenheck:SQ-140-VG', 9, 9, 'SQ-140-VG'),
('Distribution Systems:CaptiveAire:DU50HFA / DU85HFA', 9, 10, 'DU50HFA / DU85HFA'),
('Distribution Systems:Huntair:CSU', 9, 11, 'CSU'),
('Distribution Systems:IAC:3LFL 44X24', 9, 12, '3LFL 44X24'),
('Distribution Systems:IAC:3LFL 48X24', 9, 12, '3LFL 48X24'),

('Heat Generating Systems:Lochinvar:KHB285N', 7, 13, 'KHB285N'),

('Terminal & Package Units:MITSUBISHI:IDU: PKA-AL18NL (R-454B) / ODU: PUZ-AK18NL',
 10, 14, 'IDU: PKA-AL18NL (R-454B) / ODU: PUZ-AK18NL'),

('Terminal & Package Units:Mitsubishi:IDU: PKA-AL18NL / ODU: PUZ-AK18NL',
 10, 15, 'IDU: PKA-AL18NL / ODU: PUZ-AK18NL'),

('Electrical Service & Distribution:POWER QUALITY INTERNATIONAL:DV30-60-045-480:208/120-150-AL-ZS',
 13, 16, 'DV30-60-045-480:208/120-150-AL-ZS'),

('Electrical Service & Distribution:POWER QUALITY INTERNATIONAL:DV30-60-030-480:208/120-150-AL-ZS',
 13, 16, 'DV30-60-030-480:208/120-150-AL-ZS'),

('Distribution Systems:Price:SDV5', 9, 17, 'SDV5'),
('Distribution Systems:PRICE:SDV5', 9, 18, 'SDV5'),
('Distribution Systems:Price:SDV', 9, 17, 'SDV'),
('Distribution Systems:PRICE:SDV-2-1', 9, 18, 'SDV-2-1'),
('Distribution Systems:PRICE:SDV', 9, 18, 'SDV'),

('Other HVAC Systems & Equipment:Quincy:V310', 12, 19, 'V310'),

('Electrical Service & Distribution:Southern Tier Technologies:T45120Y100AWAJ2S',
 13, 20, 'T45120Y100AWAJ2S'),

('Electrical Service & Distribution:Southern Tier Technologies:T45277Y100AWAJ2S',
 13, 20, 'T45277Y100AWAJ2S'),

('Electrical Service & Distribution:Eaton:PRL-2A', 13, 21, 'PRL-2A'),
('Electrical Service & Distribution:Siemens:P1E42MC250CT', 13, 22, 'P1E42MC250CT'),
('Electrical Service & Distribution:GE:AQU3422RCXAXT1B4', 13, 23, 'AQU3422RCXAXT1B4'),
('Electrical Service & Distribution:Eaton:NF290050866637000356', 13, 21, 'NF290050866637000356'),

('Heat Generating Systems:King Electric:PKB-5-1-TB', 7, 24, 'PKB-5-1-TB'),

('Other Electrical Systems:Generic', 15, NULL, 'BTPCC*2410738'),
('Other Electrical Systems:Generic', 15, NULL, 'BTPCC*2490737'),

('Terminal & Package Units:Nordyne:921484', 10, 25, '921484'),
('Terminal & Package Units:Armstrong Air:41W51', 10, 26, '41W51'),
('Terminal & Package Units:Goodman / Amana:B13400312S', 10, 27, 'B13400312S'),

('Electrical Service & Distribution:Eaton:PRL2A-225A', 13, 21, 'PRL2A-225A'),

('Terminal & Package Units:Midea:11002015006201', 10, 28, '11002015006201'),

('Electrical Service & Distribution:Generic', 13, NULL, 'NQ290050866637000440'),
('Electrical Service & Distribution:Generic', 13, NULL, 'NQ290050866637000380'),
('Electrical Service & Distribution:Generic', 13, NULL, 'M07886133 / M07256161'),
('Electrical Service & Distribution:Generic', 13, NULL, 'T45277Y125ALAM1C'),
('Electrical Service & Distribution:Generic', 13, NULL, 'PHA9586703'),
('Electrical Service & Distribution:Generic', 13, NULL, 'DV30-60-030-480:208/120-150-AL-ZS'),
('Electrical Service & Distribution:Generic', 13, NULL, 'DV30-60-015-480:208/120-150-AL-ZS');




-- Assets 


INSERT INTO Asset (Name, ProductID, SerialNumber)
VALUES
('RTU-1', 1, NULL),
('RTU-1', 2, '202503-AYEC07814'),
('AS-CHW', 3, NULL),
('AS-HW', 4, NULL),
('CHP-1', 5, NULL),
('CHP-2', 5, 'TP40LP5-91134388-B1234567'),
('ET-CHW', 6, 'TP40LP5-91134388-B1234571'),
('ET-HW', 6, NULL),
('HWP-1', 7, 'XL65130-104309-C9876543'),
('HWP-2', 7, 'XL65130-104309-C9876800'),
('ICP-1', 8, 'TP40LP5-91134388-B1234853'),
('ICP-1', 8, 'TP40LP5-91134388-B1234568'),
('ICP-2', 8, 'TP40LP5-91134388-B1234988'),
('ICP-2', 8, 'TP40LP5-91134388-B1234555'),
('H-1', 9, NULL),
('Gen', 10, NULL),
('CH-1', 11, 'DAIKIN-R32-10T-A6023456'),
('CEF 1', 12, NULL),
('CEF 2', 13, NULL),
('CEF 3', 13, NULL),
('CEF 4', 13, NULL),
('CEF 5', 13, NULL),
('CEF 6', 13, NULL),
('EF 1', 14, NULL),
('EF 2', 15, 'DU50HFA-CA-202408334'),
('EF 3', 15, 'DU50HFA-CA-202408380'),
('BCP-1', 5, 'TP40LP5-91134388-B1234567'),
('BCP-2', 5, 'TP40LP5-91134388-B1234688'),
('AHU-1', 16, NULL),
('DMU-1', 16, NULL),
('SA-1', 17, NULL),
('SA-2', 18, NULL),
('SA-3', 18, NULL),
('B-1', 19, 'KHB285N-260345678'),
('B-2', 19, 'KHB285N-260345778'),
('AC-1', 20, '4ZM0056789TQA5'),
('AC-1', 21, '4ZM0056789TQA8'),
('AC-2', 20, '4ZM0056789TQA3'),
('AC-2', 21, '4ZM0056789TQA1'),
('AC-3', 20, '4ZM0056789TQB4'),
('AC-3', 21, '4ZM0056789TQB8'),
('AC-4', 20, '4ZM0056789TQC1'),
('AC-4', 21, '4ZM0056789TQC7'),
('AC-5', 20, '4ZM0056789TQD4'),
('AC-5', 21, '4ZM0056789TQQ2'),
('T-0LP', 22, 'G 020555'),
('T-0LX', 23, 'G 020545-8'),
('VAV 1', 24, 'SDV5-003-A24061234'),
('VAV 1', 25, 'SDV5-003-A24061888'),
('VAV 2', 24, 'SDV5-003-A24061532'),
('VAV 2', 25, 'SDV5-003-A24064000'),
('VAV 3', 24, 'SDV5-003-A24061223'),
('VAV 3', 25, 'SDV5-003-A24062255'),
('VAV 4', 24, 'SDV5-003-A24068452'),
('VAV 4', 25, 'SDV5-003-A24061797'),
('VVR 0-1', 26, NULL),
('VVR 0-1', 27, '2275575-001-001'),
('VVR 0-2', 26, NULL),
('VVR 0-2', 27, '2276575-002-001'),
('VVR 0-3', 26, NULL),
('VVR 0-3', 27, '2276575-003-001'),
('VVR 0-4', 26, NULL),
('VVR 0-4', 27, '2275575-004-001'),
('VVR 1-1', 26, NULL),
('VVR 1-1', 27, '2276575-005-001'),
('VVR 1-10', 26, NULL),
('VVR 1-10', 28, '2276575-014-001'),
('VVR 1-11', 26, NULL),
('VVR 1-11', 28, '2276575-015-001'),
('VVR 1-2', 26, NULL),
('VVR 1-2', 27, '2276575-006-001'),
('VVR 1-3', 26, NULL),
('VVR 1-3', 27, '2276575-007-001'),
('VVR 1-4', 26, NULL),
('VVR 1-4', 27, '2276575-008-001'),
('VVR 1-5', 26, NULL),
('VVR 1-5', 27, '2276575-009-001'),
('VVR 1-6', 26, NULL),
('VVR 1-6', 27, '2276575-010-001'),
('VVR 1-7', 26, NULL),
('VVR 1-7', 27, '2276575-011-001'),
('VVR 1-8', 26, NULL),
('VVR 1-8', 28, NULL),
('VVR 1-9', 26, NULL),
('VVR 1-9', 27, '2276575-013-001'),
('VVR 2-1', 26, NULL),
('VVR 2-1', 27, '2276575-033-001'),
('VVR 2-10', 26, NULL),
('VVR 2-10', 27, '2276575-025-001'),
('VVR 2-11', 26, NULL),
('VVR 2-11', 27, '2276575-026-001'),
('VVR 2-12', 26, NULL),
('VVR 2-12', 27, '2276575-027-001'),
('VVR 2-13', 26, NULL),
('VVR 2-13', 27, '2276575-028-001'),
('VVR 2-14', 26, NULL),
('VVR 2-14', 27, '2276575-029-001'),
('VVR 2-15', 26, NULL),
('VVR 2-15', 27, '2276575-030-001'),
('VVR 2-16', 26, NULL),
('VVR 2-16', 27, '2276575-031-001'),
('VVR 2-17', 26, NULL),
('VVR 2-17', 27, '2276575-032-001'),
('VVR 2-18', 26, NULL),
('VVR 2-18', 27, '2276575-033-001'),
('VVR 2-19', 26, NULL),
('VVR 2-19', 27, '2276575-034-001'),
('VVR 2-2', 26, NULL),
('VVR 2-2', 27, '2276575-017-001'),
('VVR 2-20', 26, NULL),
('VVR 2-20', 27, '2276575-035-001'),
('VVR 2-3', 26, NULL),
('VVR 2-3', 27, '2276575-018-001'),
('VVR 2-4', 26, NULL),
('VVR 2-4', 27, '2276575-019-001'),
('VVR 2-5', 26, NULL),
('VVR 2-5', 27, '2276575-020-001'),
('VVR 2-6', 26, NULL),
('VVR 2-6', 27, '2276575-021-001'),
('VVR 2-7', 26, NULL),
('VVR 2-7', 27, '2276575-022-001'),
('VVR 2-8', 26, NULL),
('VVR 2-8', 27, '2276575-023-001'),
('VVR 2-9', 26, NULL),
('VVR 2-9', 28, NULL),
('AC-1', 29, NULL),
('SPD2', 30, '240627013'),
('SPD3', 31, '240801002'),
('0HE', 32, 'PRL2A-225A-2406-A12345'),
('0HL', 33, 'P1E42-250CT-2406-B98765'),
('0HO', 34, 'AQU3422-225A-2406-C54321'),
('0LO', 33, 'P1E42-250CT-2406-B98765'),
('0LP', 34, 'AQU3422-225A-2406-C54321'),
('0LX', 32, 'PRL2A-225A-2406-A12345'),
('HS1', 35, 'E1'),
('EUH-1', 36, 'PKB5-1TB-2409-A12345'),
('EUH-2', 36, 'PKB5-1TB-2409-A12900'),
('ATS-EU', 37, 'K24M394138'),
('ATS-XU', 38, 'K24M394145'),
('DPHE', 39, '921484-2406-A12345'),
('HEU', 40, '41W51-2406-B98765'),
('HMU', 41, 'B13400312S-2406-C54321'),
('HU1', 42, 'PRL2A-225A-2406-D11223'),
('LMU', 43, '11002015006201-2406-E77889'),
('LU1', 44, NULL),
('LXU', 45, NULL),
('MSB', 46, '5086637-000019'),
('SPD1', 47, NULL),
('T-LMU', 48, '1080524105'),
('T-LU1', 49, 'G 020545-8'),
('T-LXU', 50, 'G 020549');
