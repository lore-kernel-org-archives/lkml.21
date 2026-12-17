Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797468435;
	b=DRNWhAOxY6gEQLJYmX3DBfxnqSlhVoPzW5s98VFuUCllJrr3tP2GDkywE1tHpVPf5yi1
	 fhmrnYCvCVUydwFZIgICellfm2dytKYAwuLIADQdL836UPUEdUGfKb9MdgbLXr1nvIClX
	 zp6I3fCyJaoBagWfoy/rl6cIff6axUbJ7ZPTg/qknaIMMmULw4z1SmFmRdJwlKqp+HjbI
	 ezdJnwNWdAWHwlZ9LIRyYat+oChk7x6GfyNGkZUdKeVBTy+zlPkfjEK7A9vH7HOcE74uD
	 oZIwyeOY+KRmGm2iTqXwES/YPnbC4mQa9z7dAV7uMMaz/I7RA82YZ23WcW8/6/rAp2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468435;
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
	bh=VIX3du+8AENlsvVtJohq4YhXLsNKzgpfsVINjIa1/wo=;
	b=C2RS29S8uWfRL1sXyxNoqQY02wok4D6PVe6rhq0sOI9KNKuJtSsK1PuPbA8zQLLOjH4K
	 f2Zrl0dotV/PTR7llHZ1RQ+fL+1rHyVB+AZMH9ePGgtEB9Ktf/Y9xrwHoxBnqrvb4CPrq
	 3TC6KwGSCWmU8eSslPtAncPXfhS+rGzkaQ7DD4j09MyI0O22dvQGnvuy3zB+mzoSE8ar1
	 Q8KnEO5R41YyAR007qXac+tIb7CeAgWxX7Etqv3FfXzxaxgCh/A+iTrxmFKN8XMLyrmvO
	 8oMxgpRK6Prtl5Sk/p1rb63OZitzhwOpHN69mpcK2GWDocbSUk+R1dk+gHGx+rmoo7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.138
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2138.outbound.protection.partner.outlook.cn [139.219.17.138])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6114F606A31D;
	Thu, 17 Dec 2026 00:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6114F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=HLw5BxL6hv8E9jQotqQRVliSZpd18T6Jy/jq3b2gSgmCrcnoN8FFqPILE/4Yb5mnQ4V60eZQG0A7szQ/62E361zMe7rE1ETASEJV62IRTo5x+APnMjRuN37p3s+jWnLAHNRbNPo6OYAO7JqcQWdNxaU3/pDoPvqIEE0KXfFcSOOba87yYDzlP+JXhv6dZgkocvSTa6YetpeOM1hqK+RByje9jStXNSkWnd7Bsw/tWfrBvm2Oaa2hA3dCUNQ5kune70Q5b44W4loJltIuPPsZ17g2GgkomhjG2PO15u9ClpzDQwE4YymUTlp0OeAQXY+ey60c3q6ip1UnGz8bXYoGKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VIX3du+8AENlsvVtJohq4YhXLsNKzgpfsVINjIa1/wo=;
 b=HZyEwqYQT1yRUx6PQjyO4QlfV+rcmFhjKuQlKqEtIdRLtX2K47aOBS/rHvX/w9I806cD2OAYj0YgHkxsHhTRI22q52ON7B3cS/nLTYjwrC4VpZgQIdFQ0kgoq7cnQmWJDUyDX3IPwcTeSZEsdjzRcu8tH3T9fcyVXqGBHkLGwj/D3zzMmR3oXl2MtrhMSP+nqvBTzCNxBLbVM1DvPvh3MbBNF1DlkkSnSYpD3LJSgGMSOh5g+KlMUDFHhZErKglqaf3OhZ2a2mR5mORyrClalh6qm1o/4W0D/81J+A1Si6597UMRL1e9Lh32uZ5b1qIJzwsizOFHJZZ0e2Dfi2x24A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:d::12) by BJSPR01MB0548.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:10::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Thu, 17 Dec
 2026 00:47:03 +0000
Received: from BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 ([fe80::c362:8d6f:de71:524d]) by
 BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn ([fe80::c362:8d6f:de71:524d%7])
 with mapi id 15.21.0688.018; Thu, 17 Dec 2026 00:47:03 +0000
From: Mason Huo <mason.huo@starfivetech.com>
To: Lee Jones <lee@kernel.org>,
	Corey Minyard <corey@minyard.net>
Cc: mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	openipmi-developer@lists.sourceforge.net,
	Mason Huo <mason.huo@starfivetech.com>
Subject: [PATCH v1 0/2] ipmi: Add StarFive JHB100 BT BMC driver
Date: Thu, 17 Dec 2026 08:46:49 +0800
Message-ID: <20261217004651.3318830-1-mason.huo@starfivetech.com>
X-Mailer: git-send-email 2.50.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZQ0PR01CA0017.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:5::18) To BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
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
X-MS-TrafficTypeDiagnostic: BJSPR01MB0577:EE_|BJSPR01MB0548:EE_
X-MS-Office365-Filtering-Correlation-Id: 210e3449-5adb-46c6-a4c5-08df5bd74427
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|23010399003|366016|1800799024|18002099003|38350700014|10067099003|261021135927099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026140227099003|6133799003|56012099006;
X-Microsoft-Antispam-Message-Info:
	4E1t12XIe7fGAyiWEh6nmBqoT3WBaip+Kse5ImHChTShLSSZ6k2o/+1ocXaHvky/nQn0lt3aZC0zziisvGCCHU+fPnT/xRaZcdZR20enzgFaSgUyG2dzynAe2hoEBTlTQsBDq94hJXOepSbQ1EyloElArns+rh+kylseDbjNktMRN30O2zHx/lhdofbJKW8G3Q8eZjYndWhyI1iDVngeRszsgbYkytK3UphkWCfESLxZoxWbsO46D0kyAYx4S4nsjxR1Wi2DVMafZgYu98Z6V22yIgI2G5P2i19/xlyd7nokHgz4ogQkGDcOV1E2uQWRIoOuxIqZXpnuq6iJkkJaicz1FyRCfOHJRhQnWdbhSRrEDPToxcrsWZ3hqIqoYBwaR4KM1jjfYoljBds36icoX7cBDd4g/D05e5/4HbUWPn270NL5w8Uv+cJgjG4qCyPNJJZALROuaZPrjQn976yJAnpXhwsewfG3fmOlfhfrWWxJqA4hNtJFSbaw78iClMouaW2GH0u6IJKeGd4Oj8WFB/+CqzgsJnIC2qTe3PlDUp6eCrUrkTuujgpu7a+wvUZx
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(23010399003)(366016)(1800799024)(18002099003)(38350700014)(10067099003)(261021135927099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026140227099003)(6133799003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?K3ltxlRNxZ3JuzW2lzj07OkT0RZYsrLAXE+Ruhbm/OBxOdVkQPFpaUNz+uik?=
 =?us-ascii?Q?KLpZIo8oNP8ZtA01i1QbudEEdSoDmk7JWZAf6s0fypoaku8XO7sTRGw2cVeg?=
 =?us-ascii?Q?z35ty3Zl/spfj8v9omUgVKskfK1IY8ngfw1JvCX1HWY31B0zxE/6w0evB48E?=
 =?us-ascii?Q?ykxYkdQ7KbIpJe30V8/YI9sHKQZuX6Lf+4Ll2A1Sc380+XxLPOvqgZ+xwfbc?=
 =?us-ascii?Q?owdmw81cAh3bIuEuJciILBUkUXY5jtlsRtWdFSDTvTZzZvVYrWFBcP//Ic0F?=
 =?us-ascii?Q?PM8iABMdf8M3vxTxGzQ6gZVOXLx9RT5F6yxK5KuM5ARf8bwzoazY5cwL0ugX?=
 =?us-ascii?Q?65H3f6finG0MJAqzG9kcoI08vDmv6vX28dQjXf9MF1WXSsxUOZ38C9TcuO7p?=
 =?us-ascii?Q?lg3BceLm04AfGxlqbNiK7zr+j0dMpSdyzaq9JCxn2C9qjBuEnLUJhPBQDw/i?=
 =?us-ascii?Q?XcPRWEKXBm492mZIJNexjQIBAQjuArVXoSetpK2cMlX3R81uHkpU5f1LD46r?=
 =?us-ascii?Q?dytZGUsuliurvqSQEBpQQA2uMtV5/e6wTBbr2bgF3FBpsS+Qih++XAptMPVT?=
 =?us-ascii?Q?YnHTznS9n4LYIceSkuj7kd8Ag9mu3HTPGARAed8ffibvcXFobB22GfVkubSa?=
 =?us-ascii?Q?Uan/LBD4lCEaUfdoASFwBVfk++mC1A5YzPZDODF3kvIpKUvthpz4ebOdlihV?=
 =?us-ascii?Q?0iA8V8hmTlFL9d8nHviSOhOihGS6SXQCVNn4qXJ+oTVD7bpFLTSGfc6t9gy4?=
 =?us-ascii?Q?61f2RwMQy9l1Yf3chRiH2hR/1IevjPZuO7Jg40+8+u4M+1QiXj1LI0sXn9tn?=
 =?us-ascii?Q?sfBnE3QF5m1ZWboDxI+reSfZQxD5AIB/G3xgZ/PjISNflEkFVj6lTjPRF6Ep?=
 =?us-ascii?Q?nqzbgcS0TSWXSW4jlETsttmjG9PKgrF+R7L0N+yKooVLnGyuCf/M1XRv3oLH?=
 =?us-ascii?Q?seHN4PKl0ttTw/okJkr3tSTbMaSCDlrz7YlEm8LvmXLRPqvOplUFxWXaaeGf?=
 =?us-ascii?Q?4bQUP8HmGHhHSU/TMvpB63FSb1qYZnM1cfCgiZIfc3R4R/aJ3dbRQWMzU2tE?=
 =?us-ascii?Q?cks4WNpTIDDBSf4V+pRea4ckta3P4UBKwG2GZYbrsfDGZ66JCqmd5+MUrHGr?=
 =?us-ascii?Q?IqERiVQu1LIgGj6JFZolR9od/oLL3fgJT3Yg8Cfu6KboU6FTf55ODjr0GxZe?=
 =?us-ascii?Q?gP0+5kSyj1o7fbfPzmP97jN+k3+bwBiF+Z3q6B31hFSEspE+GP2YbMsL6/bC?=
 =?us-ascii?Q?rp0LKv5WcWbuSG3wby5+3byvq68ew2QhC2GderOgezaNMeHMBEA0gFFwMe8o?=
 =?us-ascii?Q?X28UpbtNc+MDm9jkMzSb+qQmjdfcULMQSSDr6Drb9kxF4/inMZg0XBz3LFGw?=
 =?us-ascii?Q?Zx0V6Z/+AHlOseEjjas52iDIUDTzLzj/eT85Efl8xShCjiTAGTKiHi5b1fVT?=
 =?us-ascii?Q?Qr/a2vh2cfAclI/Z6ExsDFcIwEmVOmRwjQq+LylON+wdFQKl5KYtAojoalOo?=
 =?us-ascii?Q?ywBrLdHFb8VAyx/2hcxhXqkxRETWEh5cEaHUMCvKhFN2GCwT8oOZzkOeD4GB?=
 =?us-ascii?Q?m8UvJBUZ0I6rkjCOPrA9dQVMWwAdenDTj2WeZSZaKB5n0uJmHYXCDjyYOod/?=
 =?us-ascii?Q?UobB4JZPohOz01tYgM+dcF/5zCQZ/tzBb/EmFbzMz/89hYpcMEyzso+hte8I?=
 =?us-ascii?Q?ftaodhYBDedHbQQ8DUqt7EBvhFk5yNK+JdKQ6QXKmPXlYHS3FFSrP6rGn93H?=
 =?us-ascii?Q?FIeVFgpDXutJN8d+dngS8hOjxVlMIEM=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 210e3449-5adb-46c6-a4c5-08df5bd74427
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 00:47:03.0306
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XJzrB8cJo9YwngZlKqrBMjEKhZQVndxFPIWgax0ut0QhBNyDJojnzIW+2Y/nRT+bbhxBGwqn3G29I+lmWUvc/xSNDVHyLavWz6tmOC8Pqvs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0548

This series adds support for the BT (Block Transfer) interface of the
StarFive JHB100 SoC, a RISC-V SoC used as a BMC on server boards. BT is
used for in-band IPMI communication between the host and the BMC.

Every SuperIO (SIO) block of the JHB100, which the host accesses over
the eSPI bus, provides two BT channels. The first patch registers them
as cells of the SIO MFD driver, the second one adds the BMC-side BT
driver. It exposes each channel as a misc device, ipmi-bt-host<n>, 
with the same read/write/poll and BT_BMC_IOCTL_SMS_ATN interface.

The series is depends on the StarFive SIO series:
("Add StarFive JHB100 SuperIO and KCS BMC drivers")
https://lore.kernel.org/lkml/20261216054829.2287291-1-mason.huo@starfivetech.com/

Mason Huo (2):
  mfd: starfive-jhb100-sio: Add the BT channels
  ipmi: add an StarFive BT BMC driver

 MAINTAINERS                         |   5 +
 drivers/char/ipmi/Kconfig           |  13 +
 drivers/char/ipmi/Makefile          |   1 +
 drivers/char/ipmi/bt_bmc_starfive.c | 568 ++++++++++++++++++++++++++++
 drivers/mfd/Kconfig                 |   4 +-
 drivers/mfd/starfive-jhb100-sio.c   |  16 +-
 6 files changed, 604 insertions(+), 3 deletions(-)
 create mode 100644 drivers/char/ipmi/bt_bmc_starfive.c

-- 
2.43.0

