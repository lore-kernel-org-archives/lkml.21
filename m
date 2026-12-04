Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.92
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364407;
	b=jvq51OIw4//KKs963u+NYXiV8bpJMaI3r63AI6Fj0HS/m/SOMSFWwWQpbIMMu6JxDSfL
	 r/WMdRBJjp6xKY9M04FdDvgJ8YJjrJYdKcnbYiKgS5LuXExnRH9Wkn5zgrbRTQkYpt3a2
	 kCA6sSlCKlKtUb4GzOd9U6OwZErQUVWvqvh9V1icln8+AuiGAFfASHG6xQiIwMKP86AUH
	 pACwbPtMBl0SZlAVGJaRX40SnY4Tp0p/kg7AMiicfw/SrgPBfWsrBazOtObIQycxpfnoG
	 YXRrwJZg/SVPJi/VOfk64I64ubTcvu4U1FNnAVWotefJ/pE9upNoI34J6t2Y1vttYbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364407;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=NxBlilN//8UJFUVHDyEOchJkkglgT2qkQi3qpgHxDbM=;
	b=L/Uzh2M5gUPa17Ozqc5s9aadwu5J9mSDI61G7C4hiqcQs6h2GHIl7zIb7JIHMVBJhM1Y
	 UOPHCs4i1TVRt/jYQjRNjTP6lmSw2hZqCLLdH3klqdcVnM3bNn5BnPIXza6rV1rIwjD1o
	 O7AdFSMfyGvaZF+1yzxFwJ0yPu4yK0rEVkSxV5O8622EiKSsXbZrXsNMQz6MsTby5IS6o
	 dL1ezvSrzNXOLOqmF4j7WpiOfXBppTX7pTLkOMw8wVlvKVLf7UG+HmshdeOIqGPZ3VmSG
	 eUVFcRFUG2ND8mPxRDRDUJ5g1PNt7xuoqE1UZ/eWwm0L+8EQYzckG3oCl023E8HiiIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.92
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2092.outbound.protection.partner.outlook.cn [139.219.17.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2398A606A330;
	Fri,  4 Dec 2026 06:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2398A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=SDeTnZFxzCoPnxPqpkgdx+JKbjB5ONaxlc60ldrKt7CIY2TN+P0EYUpXWS3FuY7ltpvbXFCj/FTpHUPYpCEXswfFIdZ4EZeG3p81kvtPBSmNNL0PwAnKU8I6U4eG8hejoCx7ZbAQpaG59lt+DWDN7C7Y/ogKJMJtKFfEiEKa5OikIzEbrSUhCi39X/R51X2Mzbq766NQ+n/441Z14OW8Mi1qt3nOUpWbTJzGbDBkCqrM596J/x8DJgaGWAK9ubMy9gbOtcAdBeippvd7JP2RmtCntsyMM94frKrtPXhE5hOIF5QMzu8YVYn5Kz+zO42W1ndwHdp9kWmpl0Sp8UKbaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NxBlilN//8UJFUVHDyEOchJkkglgT2qkQi3qpgHxDbM=;
 b=XsyvUXRLm3+Na+T2kax4TN3YHKg1JL9WsMS0sUU0x/f9AsAs4dh4obWkPIYHQUBri+FmxGbJuKOJmBC7812W6WtDDWRF2WuvALy4HFUzXL2FqF8D1zilt9q838Dr+Jfb0ZKnajc3rpZOlVI3vrXklkIh0ScjoaitdVcwjNmiZPVRVr95HCFHV6zGJzZFBpImHRbFZ16crbjzldPjP5dyeBC0+czQ4WRwFFfKrF03dcRxCC2HPyxy9LQiylSmC6cgup8ckeGBkCMpjRc6kEabB2TdrdZ8wq35QDGkI3El18JDkiLAapttydLGol283zzken1kzzlONzM03HpOg7dlKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:d::12) by BJSPR01MB0881.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:f::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.18; Fri, 4 Dec
 2026 06:06:35 +0000
Received: from BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 ([fe80::c362:8d6f:de71:524d]) by
 BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn ([fe80::c362:8d6f:de71:524d%7])
 with mapi id 15.21.0639.015; Fri, 4 Dec 2026 06:06:35 +0000
From: Mason Huo <mason.huo@starfivetech.com>
To: Lee Jones <lee@kernel.org>,
	Corey Minyard <corey@minyard.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	openipmi-developer@lists.sourceforge.net,
	Mason Huo <mason.huo@starfivetech.com>
Subject: [PATCH v2 0/3] Add StarFive JHB100 SuperIO and KCS BMC drivers
Date: Fri,  4 Dec 2026 14:06:20 +0800
Message-ID: <20261204060623.2994008-1-mason.huo@starfivetech.com>
X-Mailer: git-send-email 2.50.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZQ0PR01CA0006.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:5::16) To BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:d::12)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJSPR01MB0577:EE_|BJSPR01MB0881:EE_
X-MS-Office365-Filtering-Correlation-Id: 8deb73c0-e3a4-41c2-a147-08df51ccc065
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|366016|23010399003|1800799024|6133799003|261009223027099003|18002099003|56012099006|261026121527099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|10067099003|261021135927099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	gc2od+rIXnZRULwLi1PUraqf4frh0OUQZod6I1xgQiJP7Mc/4WTctJrlIPmhLM40jHBfX70TD2CzF0jwho4ZRaXlXGp0ARRrIrixo9N9KZd7hAPGNyIS5G+bbAgO5DyaHS4XABmxjW5oEs3QlfXCZWbY/eEcLuhEkQorUrUimomNvGLpiY+VEuX1nBPctuKTe58AojDMBqfEsaa2kTskzkcGzT0+oaU0HfUu6Pkn8Q9p/80AXj0sgXpom5sZBI5QGtidLau7LAc4GF9d8Ih0yFAtMOSYYugntGmLng5A+5wY6CSYdBUk0TBf6XSv5XU18UByrDfYXXJFo6l0g/uwLkHpwJsHvKNXQdh0KHjXTu76y9MC1c/8NpXBdqMZcyWp5Oop85YBqQJCB+Pj6fynDHV/1oyWKSem2cLZDZQB/GwxNz7et9ZndAAuyzNcf3Rh+zGKxGUp98VSh2ZOf9mMi/c/Dsz0q20+ScTyhEb/mNchu2sVIfmAeYCd5q8zrTf8GShDRW/0D+3SeLV/UIK/3ewwKE7WNe7bNcgtFbwJY0+HNgOgRKS/mpFQ1iXRsVaj
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(366016)(23010399003)(1800799024)(6133799003)(261009223027099003)(18002099003)(56012099006)(261026121527099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(10067099003)(261021135927099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?DrcxE7pMkS8RwuYBfD6tg1VfvlTqFU7M7//H8IYf9nOTOlCb7eVlbAbS5STe?=
 =?us-ascii?Q?FLwIB6LMfwXESMLbOqI9iZbrQGqGHCUa7snmlx0v31pjLhxhuF+IrpoWauRp?=
 =?us-ascii?Q?hpS2zgxzMBMEJoNRje8YrngmkUyywh/A09bvZHXdrr2S4rJYGhh4ukNafc2g?=
 =?us-ascii?Q?Zawl3ztQm/17PbRERJaq9nIOGqtWGvywOt50NW4+76wc4scF2/LmBR77NmAf?=
 =?us-ascii?Q?IPoMgnUsKk3JyTOLaKX4BZot03KM6HVYMTsGyhcpARnEIMQQHvQoQW9scnLT?=
 =?us-ascii?Q?2/n8xZ4dK9X5xD0M7vSWaU7LvqSCA6KNBDK1KagjsJV2H1FEqwc3IhwXQ1d2?=
 =?us-ascii?Q?GrbUxixoUHRnSXHyQGY7eKr4yxoapkiyQHT7w2Lp38NUfBMkpk/U7iABCCtu?=
 =?us-ascii?Q?6BCbcVPdVmNPA6X0rNbeZ+kxYKRkNdeWPi2oROGvE0nB4Ltjnu/U9EnrrIUl?=
 =?us-ascii?Q?LJFk3MO3kBTMUdRugQX8dCcT1PglngbFSF+BzwcPvgRRGRLiL0NRu41JlsfQ?=
 =?us-ascii?Q?PG81dQCoIHVKXGbQh6kJ/TVOe0P6+Xrtya+qrDXZsfeCAwZ1yUdOa1cYmD03?=
 =?us-ascii?Q?udKkpRPIBUJssa3p5WowwJsJoD5BLr6CW0jCetIhq0B/gr7GdD+ZHYBUyQuC?=
 =?us-ascii?Q?icXMsLixqI+zZC1tvGW2RAZr3LznIME7LnmqYQqeWHR6qaZ/Rb4/I50YkieI?=
 =?us-ascii?Q?S4Tr39w2BqaHwKUKBjKz88FpamoTEn7J5+TbM6G5AolXbWxLtVtZYNHbOhln?=
 =?us-ascii?Q?Ds6VdVOsC0mNusMWUDNHpGbrtIOgNfrE1jk3duPocbk0MtOMvfMIziHxpvwQ?=
 =?us-ascii?Q?WpO5oe00/AuDVsa/6nXtNTSqXyH7eWYio8CmzgPC/XMCbpxMKrojEud6dsck?=
 =?us-ascii?Q?EHomm0Cu1y1+MFEAjMF7Q5iDW7T6eumCnHrseMTO3mGenhuFnvYi0pRARfar?=
 =?us-ascii?Q?kqzK3cDC+isSmLTbJcTo9giaMrdQ8QeaTOq7shuj4tPFme44rWJtgtEegHdU?=
 =?us-ascii?Q?Ge9o76VY/Jxb/000CjxC2JKHJ4riTpfAp3MArndeV8G2jEdKw7Lei/2/jpvz?=
 =?us-ascii?Q?4WhnosKWgrroZseRb8vAxOVGwONhjARuGi0y3RWXUB7xsL52J1qju2X0OoGv?=
 =?us-ascii?Q?QPmWRSG1vpSvSCdilcYQ9+WCs4DsmVbocrLEKLJ+nQbM1ucK8yvb+N/1/dyL?=
 =?us-ascii?Q?WJ1ggvvEKbsRpA3yThyJTpAjdp+t6FPoI9+Z36GYy1c2jd8zsCxxIEDTYHud?=
 =?us-ascii?Q?Kz7nGgqJh4NWCle0os8JvsATEq05vqHp0Auji7Qt/R8zklDOOwnQy4r5sgHl?=
 =?us-ascii?Q?Ie2kN96c7d0afkBj3ygfc1EQdlNslVPcmmG4rvdr+ku654qaL+6ku/q+Iydj?=
 =?us-ascii?Q?0sQ8265VXesI+q4isOwbrRVWVqTwclB9fqxe4b8GI70AlW2N8qgUovH519o/?=
 =?us-ascii?Q?wL4bFa6ttCFJDe9NyEyDYol4nQTdhKixXPE//DPnTVBXIAJ+to7WMkl1rKMH?=
 =?us-ascii?Q?cBkJ14mi1eIv0TpZX5U/FrkzgUaZx/nwU7LJL18dwS6uqZKl3wK6cN2zRk1t?=
 =?us-ascii?Q?HG4hBXjPGTwmbzH1KZOyGEsd7zSVgalaCNL/EvgkCTKY4haBeTV1MUvUDOOn?=
 =?us-ascii?Q?R+SXOMKZaco4GIsUSL+Ye4FxnJ26/w0tdbYoFwZfw3HyHQoZB/GERy92aq89?=
 =?us-ascii?Q?+snFAChQc7cSg28i9fmUenCL4YkCkf5auqDbdFHQQ3EJnezq2Mw7wFcdJ6fp?=
 =?us-ascii?Q?fB7JN7bVcA7aHgFpJdCNGLsPzsCOIBc=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8deb73c0-e3a4-41c2-a147-08df51ccc065
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 06:06:35.4367
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7Rev+vnTZcRcSK+OzpaTtsMK7vm28G/1KWRCD6fczpyyfDNmi01FaDcZ6TEM4ejPmm4lr0ihWEGbCU6OD+Hb46FuKlCZtiGl0Y83CCwW1pE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0881

This series adds support for the KCS (Keyboard Controller Style) interface
of the StarFive JHB100 SoC, a RISC-V SoC used as a BMC on server boards.
KCS is used for in-band IPMI communication between the host and the BMC.

The KCS channels are functions of the SuperIO (SIO) blocks of the SoC,
which the host accesses over the eSPI bus. The layout of an SIO block is
fixed, so v2 describes it as a single devicetree node and adds an MFD
driver which registers the KCS channels. The KCS driver is a backend of
the KCS BMC core.

Changes in v2:
- Describe an SIO block as a single node, add its binding and an MFD driver
- Drop the binding of a single KCS channel and the "starfive,sio-id"
- ipmi: Rename the "espi_rst" interrupt to "espi"

v1: https://lore.kernel.org/lkml/20261118062526.1436893-3-mason.huo@starfivetech.com/

Mason Huo (3):
  dt-bindings: mfd: Add StarFive JHB100 SuperIO
  mfd: Add StarFive JHB100 SuperIO driver
  ipmi: Add StarFive KCS BMC driver

 .../bindings/mfd/starfive,jhb100-sio.yaml     |  75 +++++
 MAINTAINERS                                   |  11 +
 drivers/char/ipmi/Kconfig                     |  16 +
 drivers/char/ipmi/Makefile                    |   1 +
 drivers/char/ipmi/kcs_bmc_starfive.c          | 273 ++++++++++++++++++
 drivers/mfd/Kconfig                           |  13 +
 drivers/mfd/Makefile                          |   1 +
 drivers/mfd/starfive-jhb100-sio.c             | 188 ++++++++++++
 8 files changed, 578 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mfd/starfive,jhb100-sio.yaml
 create mode 100644 drivers/char/ipmi/kcs_bmc_starfive.c
 create mode 100644 drivers/mfd/starfive-jhb100-sio.c

-- 
2.50.1

