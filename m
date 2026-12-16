Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.116
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797400132;
	b=ui/Ifb3sQhZQNirgkuJOFtGb1OeWZ4YvNKSiXDLHOEjugcj/LLELuRXr/hT3CUD684lI
	 1Z+myWqvhQkd2XVz2F8q5bsJndZ5/Fb4ZWE5Yo3Hd9fPERJd8cFazjOTDr+P4lBpMNQ56
	 HYMBjwvSZ8UlKd9u9JAToJTHt89lhpGXLBZ4X9NuCQ+TCuyLpxysHWfr/nVb0C91UIFDO
	 6Xm0JDcCFmsef3ndaRTXzp2j597k3JuV60s+yZZvJrHqbzGzfP/7QywTnRuzrvFprrgig
	 ZGNjQd/3WJ5rT0mErJe6GssXFD7dQVu1e7i9LUWAUNFT8YjF9hG1pEGMJp2QhZzxDPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400132;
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
	bh=5+ebPMpJDtEZTffvIZWo0ybD662HbyQBm2DZ6Zf+hKQ=;
	b=vHFLZ4ucz/mK69uivXUTBidj6oUttyqZ8Wu4GWk8X7xXG9Ogaf3H4UCidpI0ozF16+Tz
	 34DCqoTz5mvx1JXUMnGj12FAykpOWsPKyzTv6mCy1MZBxNQBUuZCnRs0HOTedeuAwG21a
	 xmUA89LsAkrTVsrqDHK4BuUlTxhgZqbVdG/8KeEOUY8eCoYC3oVwcioR8Z43zJZC+WlQQ
	 rAn8buoOOPve4mDEbTAJprUYo7yfcHQDhz96yFYrvGfeMrzSjwQxbrGMMfZSnETILSKKr
	 OBLG6N04viBIhMENxqXSbA3u3HGsQu4IePzfk01QekIsP6bGhEdCt6xHRNEuVyOSweg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.116
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2116.outbound.protection.partner.outlook.cn [139.219.17.116])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 602A4606A332;
	Wed, 16 Dec 2026 05:48:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 602A4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=E58TNHLRZb5/z+ABmjWgdD329dTVGzvu7/1gpRKQ1QGEfzDzZeB72d9iBdyFroHHaN7mXzpUYR3NHI3lKtS6abiNdbzesTCZ59hvWPdFp6ioHcG8a+AxlJ2b50wZZq5RPwnYW6ZBY7whC8X8iYMPu+QYF1rAtZIE/3xXEL2ZXpRy9xfS11HeBJzf8oxSo0g97GiovAcO9srBHCUW4EbmRtPfmXdBfTWkJAklx2nIdB9WZvpGKQg+MGFj0+IdKG1F3aIXonnkIML5Vfcohzc9cSBrayI47S1Vi5i0eNVePMw+Ti+FjlVq1MxpwT1FjhfNYLd7pX1zgEzZyVBfGNgMnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5+ebPMpJDtEZTffvIZWo0ybD662HbyQBm2DZ6Zf+hKQ=;
 b=MiItx6yejfsbZNJI1yTqhArdiCcO+QJGSoPFb9WqWzRKS5lPsI4SCT5e/amkOxfFVYksQmiQFTFXYhEro/EXzylFPHrqalGWgg9kvwPs0rL4mP5l38h3yE6iUR083Eee/iV4adcno9lh7HwtTtQg1h5pKrTf+LNLrO7O8SaNHU0tMfobo/yYJK0j18QzfqTrbWqZcdxZBCJkpnSJ1EJpV+qWQ8DkjYdUWKSd17+EL8UfLRAu+qetKQXHAOvzDqj/zasG8WLvfq9pR7COnMAZGvU8ukTKQrRGH5bnEeMGAk7akRxsAXMRhowpxGD18m3gZj09ang2rLO14J+XugnB1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:d::12) by BJSPR01MB0708.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1e::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 05:48:37 +0000
Received: from BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 ([fe80::c362:8d6f:de71:524d]) by
 BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn ([fe80::c362:8d6f:de71:524d%7])
 with mapi id 15.21.0688.018; Wed, 16 Dec 2026 05:48:37 +0000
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
Subject: [PATCH v3 0/3] Add StarFive JHB100 SuperIO and KCS BMC drivers
Date: Wed, 16 Dec 2026 13:48:26 +0800
Message-ID: <20261216054829.2287291-1-mason.huo@starfivetech.com>
X-Mailer: git-send-email 2.50.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SHXPR01CA0011.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:1b::20) To BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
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
X-MS-TrafficTypeDiagnostic: BJSPR01MB0577:EE_|BJSPR01MB0708:EE_
X-MS-Office365-Filtering-Correlation-Id: 34d46f8e-fbe4-4164-8e50-08df5b383a95
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|52116014|376014|366016|18002099003|10067099003|261026121527099003|38350700014|261009223027099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|261102123227099003|261021135927099003|6133799003|56012099006;
X-Microsoft-Antispam-Message-Info:
	g4saZKWuSkDVU9Hs54AglUeEHiGkZGNWxBlM9PY3FADaIya/aw/1SMpQMVRgan9M5yp3Hirpv2xlPZRYecNHTQEeFUfYKdyvveQJA1XMB4Qz2hheKLcrFdptoJw9sOyJcpsO/1I9LeHDoBze5LNy8/sAuLy0BnzDhqi+tfG414F0Zj4/HCpwFou3iVRway5/lD0XtZaZTbYX3CNG7wvISxZAtCpp/txLJFJDZH3fpCgAdW6TpWqDbJA+xuEEw3Fx/eapJ3Dlj7b+JCoCVWseQviz/mc2BiNmb+xb5y/FIoSFx0hsdTt/V3bmEk/XcYoOgmZB6el+uXW/1fmn0hSAJUyyw/iaMVrwkJZ7m+QsFYNlNXWkHAWnPeXXexGpx1M1CbK21BG0SO3lwMuWLhMJu+lgWGKHz7OzqUoCc8viOrLJ+i39TP/5Y0V+M9xsOhFLQ4SHH6msfnKHtmLTSki8sbNG2aNfaZyjwZ2au8/irb+5TlN4zYRuegIK5ka+4Jq2tA0qJBfL1jmGhsxFPG5uPLJi2nbAYFRXhM78w3Et3wNbAM8y3yZLoaVTg5AtL4OD
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(52116014)(376014)(366016)(18002099003)(10067099003)(261026121527099003)(38350700014)(261009223027099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261102123227099003)(261021135927099003)(6133799003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+fJ6QFhvdzKRnfpZani1MM3X8QkQ8uk/LMykIf11CxnksTOUKbpeoSOh/Vdi?=
 =?us-ascii?Q?wX16g5eGDNvI7h1kgiXBmO75I5P+mh/QJbxI3c8DpeaT3e4JFXIDN8uh0+e/?=
 =?us-ascii?Q?u6xW9j/xKcugRP40+3Yj8lQf0Q30zUxp+wPH48GX5vm6nbX97d1oWVVDr+M5?=
 =?us-ascii?Q?sLBHiADGUjReWM6fzGFEyYnSH3RAQ+BIF7VpB9x/38HNg/pAdeC8LfCCw9g6?=
 =?us-ascii?Q?7RRlMtsnmMO7wWB3mRgViGYbUk1Tna0OMg8yx3QNqdvsK6DFfz/NR8VVhT4x?=
 =?us-ascii?Q?0p4n658C6FOAakcOsc3QVhmsRUOX/Nf6BXtX8gb6Qqi2Top7yAUN/5X+CdMu?=
 =?us-ascii?Q?+3yQBV0Pa6d8d9H891yh5lFO+IxeFfDbibuLtGUmrsNC5Lbvhjz7v9tiZtKa?=
 =?us-ascii?Q?9imxCDgxhYZ5TQEWElyXj+o6tAqav7wSc+dWk2IbGrz5gSeAFI4vQuJQ+CYF?=
 =?us-ascii?Q?NPAiH8nfYowOZ5I7wLKrypB9bf9fNB88DB8AIDKl0ZYtfyp8AxnbcTROp4wI?=
 =?us-ascii?Q?y7HnN/xKv6JU2tAGrA9jbnhKxOTrB2BdNmQwEcJebCpqKSy0CRwp/wxozzw+?=
 =?us-ascii?Q?J73KkMYT6wSb6BZ5WSgFVgFXZIYEYcLvhZDzafBQEGIPO4hJJKhAyzAjxbMr?=
 =?us-ascii?Q?ppbTXPj7TECYu+scPRRtECC+mzKFkp1lyHX6vq/vUF3qgsXjIFz2KdxSc8bX?=
 =?us-ascii?Q?pxDyhaTHvMYZKoHmn9cTQXwIas9s25wAKJOSf514qAE95JT86UdKnLEbaIn/?=
 =?us-ascii?Q?ARgUh2JOXxMj2GseKwVpkerNI5DojeAbJPVnrIfK+4RfJPo/s3VWa1ojddSF?=
 =?us-ascii?Q?CDrf+/Jk+iuxFgkzRzwwSSE5Pbhf6ZAQ8k9MUcLQzEIyTGJgfsCtoNruWIrP?=
 =?us-ascii?Q?QJtYI1gbeQvnRpV3uMqYPPa8LUlHPiANxrUihFAjDKQwSu0JY8QNnPtZfa7b?=
 =?us-ascii?Q?87AUBmpDyk1GlvtWgx5EDK4X9gToZlAduyNdrzOKGp5DeesZfdtJxi4vKPoW?=
 =?us-ascii?Q?Eb4YrewybrqQKENtLzejyrOElAffxjfQP29XEJx6gZ+Saj4u9piJW8rzV5vI?=
 =?us-ascii?Q?b6Q3ZFwFlpTTaWoYR59ibjt1PWdJGy/52/AplNFW2wr6epbDgbLU5apfHRw5?=
 =?us-ascii?Q?ArfJif1nbbkafG0dZEEh/luXG4Ek9ijH6nAzmTn3lGZrbWwbUifSTnC/LPda?=
 =?us-ascii?Q?/ZX281r8Fo1lKz5x9KLPA00XAT1iIzXcAWJtclH6f4eQhbRo4yCUXG9rhuhE?=
 =?us-ascii?Q?M7xOG2B6mMhX9FdNpMGTvWQm5xvTKeLivA9CZ0LuVnf3n3v090ynuknetYJe?=
 =?us-ascii?Q?aTTP/sFUEAIb4XKgsaJ/PtMxmYdlnABpr2/4xw0KjGzyMfYIQ7vfMgaW1gmP?=
 =?us-ascii?Q?CRoQAe5L5LcI/2+Mik77Cs2LycvGs1rhZsfY0wWWg/9etpZWPiq9HHovYScA?=
 =?us-ascii?Q?a2oR52OgZN46ktIDqcFlkxH1J2/WDTvNZdlheWCzSMoMWmsywA/2xELMv4K7?=
 =?us-ascii?Q?xBNGEhAuJcXvosAFQVvQYdFtIkbdPlba/8MqQmTxnM7QdBtjvM2Po7TNwuuQ?=
 =?us-ascii?Q?k4A8NFtas/yaVZVBA67h5yCFWUG9nUuKP+NMrUOGN9+UutoQNx3+9hq/mHbu?=
 =?us-ascii?Q?LVaEjYB3NlPkrc+Vqis6sliQrGKS/J+0G8mwSnmBD4NrLa9G2U4rB1wa7Tp5?=
 =?us-ascii?Q?16NrVWeQMqYgS1Mu6r9eChlPfs5R4aK35Tr8V5N+AvoO/s5dHEuTVxsAwdJj?=
 =?us-ascii?Q?vU4Dl5ps2twt6PfV3+C+/TkLzczMcVw=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 34d46f8e-fbe4-4164-8e50-08df5b383a95
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 05:48:36.9894
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nmlra5hGZ0mrBy1quSLUaFkabYlLdxrlOHQW1bfTdzeowtajdy+tByvluPfmAplz3/PL8OdEBQxQ1M5KoiSOfnTjx6Rr0WbvKFG15GMNBzo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0708

This series adds support for the KCS (Keyboard Controller Style) interface
of the StarFive JHB100 SoC, a RISC-V SoC used as a BMC on server boards.
KCS is used for in-band IPMI communication between the host and the BMC.

The KCS channels are functions of the SuperIO (SIO) blocks of the SoC,
which the host accesses over the eSPI bus. The layout of an SIO block is
fixed, so it is described as a single devicetree node, and an MFD driver
registers the KCS channels. The KCS driver is a backend of the KCS BMC
core.

Changes in v3:
- mfd: Drop the <linux/mod_devicetable.h> include

Changes in v2:
- Describe an SIO block as a single node, add its binding and an MFD driver
- Drop the binding of a single KCS channel and the "starfive,sio-id"
- ipmi: Rename the "espi_rst" interrupt to "espi"

v2: https://lore.kernel.org/lkml/20261204060623.2994008-1-mason.huo@starfivetech.com/
v1: https://lore.kernel.org/lkml/20261118062526.1436893-3-mason.huo@starfivetech.com/

Mason Huo (3):
  dt-bindings: mfd: Add StarFive JHB100 SuperIO
  mfd: Add StarFive JHB100 SuperIO driver
  ipmi: Add StarFive KCS BMC driver

 .../bindings/mfd/starfive,jhb100-sio.yaml     |  75 +++++
 MAINTAINERS                                   |  11 +
 drivers/char/ipmi/Kconfig                     |  16 +
 drivers/char/ipmi/Makefile                    |   1 +
 drivers/char/ipmi/kcs_bmc_starfive.c          | 281 ++++++++++++++++++
 drivers/mfd/Kconfig                           |  13 +
 drivers/mfd/Makefile                          |   1 +
 drivers/mfd/starfive-jhb100-sio.c             | 166 +++++++++++
 8 files changed, 564 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mfd/starfive,jhb100-sio.yaml
 create mode 100644 drivers/char/ipmi/kcs_bmc_starfive.c
 create mode 100644 drivers/mfd/starfive-jhb100-sio.c

-- 
2.43.0

