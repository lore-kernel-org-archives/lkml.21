Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797593500;
	b=xhvfLag03xdaYDmLWyde3Wz8CRn+srJvJbJo/jbiVOZLMbMdm0PBIBIetWrkn4P8P9kQ
	 GpfmqyqssYhXt0xpqvj26OqiyTCCr813A2PIYMYn4mONLi01GQUoMLQZhOLydvxzgixhU
	 YiEqsDw6Mrxe3lR574wRlQE4obLn1cjZwf0JYfFquVA/d94gNpCuBhMbZDfDzvZ07HJP3
	 ikLU/VG/wKMDCzVAK/XEj19BGFs3K80aez0R+nFHbqKm9lixuQQFKFUhjiTcWUKA/RdBn
	 M9JGA/bv/wB0Ec7IwLO64H6Hwt4L2VXUJfr8lG476SJM4U9NXX60pvUoNfNNqA11TtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593500;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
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
	bh=EQKKSqSaxm/iPhDlhdsCHpxIh5DVWymRX6Go4bIlipY=;
	b=0vfkDsy+7b0ozZ4wG21Qlw+bhu/npanEKCzdRv+1ghXyC9fEN+nsFEzTgNHazX4cquP0
	 ikAKaGyiXgP1LTLTZbw2RQUhUlAb2QikX4bfC2WaRNynjCy04/7CU5sW7jCXhqgf+vipL
	 d0rN2ExdhnmBlSQA9jCmOWRXAR2K4nK57MKkMz3tIvtR38TTQpNOOYvu/eUu3E9J1WPcm
	 YcXMiqc99zo7iTpmI4ZyPZnVEgTfCK5rJJOY9DDvgYl52c4E2Qxgb6NzHYhEeu12Xjlee
	 Z2Q0yANa5Ebe04+G7MIsXFvB9DjI/7q33COlGgEm+hkVReanYvTjSGnsdo149ivukYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Rp+1TMiy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.64
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010064.outbound.protection.outlook.com [52.101.229.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF44606A68D;
	Fri, 18 Dec 2026 11:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEF44606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Rp+1TMiy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W1W26/4RdxIu2pGcIv7RElwg6SGaQw7a45+3PE2PpgTdrDxKbERfmDwCLnX4ourEoUQp/JVvBXSmlE8eyCgn+CksyEitSy1E+zRxnO592YkdNSxzncmpi+WTCExfFZm8ZDyVsWSJPPAIwG7uXe7/2kSEPvxKjVOwZtdMVOQ0+hZYb4/TxLQEjXArD3VTnrJyRCATSJXF0zHiayBlFvpzb0p8SWbGYS7y3D9APc2Zch7qRCp8JOK/YetEO8J6GPEPYYEaukUAPrZ6uLeg/j9ij5JEWfnhc6Sx7h7Tj4xUq7I90wzMhckx1hXbLF97UvPJh+jAieTLA7ajl9qtTDDSNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EQKKSqSaxm/iPhDlhdsCHpxIh5DVWymRX6Go4bIlipY=;
 b=F7IGTfuh1Y0rSL6H+GsibXKVowPc09m4kdc7HzCaOYxZu9/zzSNn4pcBSx99a+0lH0gf+y8rnf24M2SNOZoV1DtTfHEE5nM8Rnjg+EXdw+P7JmJ9k8oFXBICFmmx58GSZTX1ybzXluvMBVZR8qAfXVgd+0QG7DPYfF8YRPR16rslzaonX/LcAmAr5zf8Y9SDaPu6ifCcvAR7cXxuohjM9/nwjQKfvBmmiNBd/e/mMQQlm/qsWSfwjkIN2xWYmENUEI3pP8ZaFSd+Wqtvg1NllDkTeG5Zv5Ska01Jk6PWfj/Sp5qrBcjiW7n73ZL3HrgSHYBVc8hHFaeV8hADYunJnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EQKKSqSaxm/iPhDlhdsCHpxIh5DVWymRX6Go4bIlipY=;
 b=Rp+1TMiyVax5znCTqG1i1qC3ZemmVxjasM6zkdcqHrH+SGEa6poUCLkT5hJ3upXG8nLDMR+yaySZ5uNmWVOSf6UA0bQhppdM+Ubwc+KE/MrWkA4iBHL4GdL3HJW3PD6hR72rNh5TXE8Py8KSPJ2Xx9T9gHcNsDW+92NU/6jdqjE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by OS3PR01MB7238.jpnprd01.prod.outlook.com
 (2603:1096:604:11f::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 11:31:36 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:31:36 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: tomm.merciai@gmail.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com
Cc: linux-renesas-soc@vger.kernel.org,
	biju.das.jz@bp.renesas.com,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v11 01/13] drm: renesas: rz-du: Count all registered encoders for the possible clones
Date: Fri, 18 Dec 2026 12:30:15 +0100
Message-ID: <ca0bdf17f0a92b10e1a1bf5dabeacfd630c7f56e.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
References: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PAZP264CA0240.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:238::15) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|OS3PR01MB7238:EE_
X-MS-Office365-Filtering-Correlation-Id: b6ada46d-ed27-48a6-2a58-08df5cfa79b8
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|52116014|366016|23010399003|11063799006|5023799004|10067099003|261009223027099003|56012099006|3023799007|261022075727099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003|261102123227099003|18002099003|22082099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	ug8ZUiDg1si3evCNOf7qwQ6nrp4l0CApHW1o5j8VXDXmH6n4ZSDfP4j2kT4W4RaDa9xVIcdXaSIM3ssUVGjG167uIZb8ee/l8iQ4GR1+YFD4ZaJzsO5y6UUZSESq6HD/UHZ+ZSMmdVxIe7w9am/Aqi4Y5PPZ8qGZp7D3y4uSTjJq0jhPTcvcdiL8oIGjboexO/s/l+45gHad9T9/GuCyU6Q7fzHf1JS+8lRCwQjUqI8xzGmCVBSmzHYWm9AmNnp2EP39rvcrJVqXdjwrZQSJtebZpKhSR/jLsENg4ckNNsv0waBUzbMko8ii3cxL2KkL7CgU1Jj6262dr0zVRjst/DarbH0QfDpQd3PEDTRUtbFYWhIQaBX81AjgT74WPNtCMyoMYld9mnv6oc+mxIx2sIpvdhSP2iivBbKEf5UhJp1N2mQra+Nhk79BrtZjSeC0jDpZ6lfCpCXjUXAUiyBULu9yfkTfF7Lw5tTTgI28b3MNItVslC7nXo70LI7mmOOk1lYV8AbjE5FRfJt21Gd+OPJNgVvtZVxYPktdX9oBI9TSucDcXY221sbcVuyfxlRnhy1g/mdN89WBn3GTAm+3B4EDsLmJBFec6khj41XiogzbXC2Q/DxDE5U9nHo1r6bFXihlLprnzY3KnmQKhvwDUCk/tySTiICC0on3cUG4U2k//ICB4aUZGOY7azkWCUjX6UCikSwbd2uymLV5Jm46SHHYNMNUO0PSC1Xz9Xd2Q68=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(52116014)(366016)(23010399003)(11063799006)(5023799004)(10067099003)(261009223027099003)(56012099006)(3023799007)(261022075727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003)(38350700014);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?z0lpww50YdK12JNw8ostKCABQ0vJwRDNakLeuRJMeYLN+Gadp7adGQiXOLrb?=
 =?us-ascii?Q?TseidPrEXapSII6FhjIwfBduKFjkdVJ/FaoC4NrvfVzS9zaTCJzZgr7LOB2U?=
 =?us-ascii?Q?agDnvjbudUKxIWSw/jxBPM+v+buEchKMWpGe459JTf96skWRpsqGH0mF1sNQ?=
 =?us-ascii?Q?04uINtxwF/KOtRfiNGuj52X09IaKnKfgE4HjJmvUtS4E9IhI9h6wUTpoO65z?=
 =?us-ascii?Q?UXNH/N9Lqo94XhJdceVm7wD8rtX73nqHzlbqo9N7SNoKmbflIKvNG0voRsFi?=
 =?us-ascii?Q?QT5ieGRRNjuhnVoluyGX5USO06gAExyAl84K1hzpxMdvv3ldu2OaorqybYY1?=
 =?us-ascii?Q?urqTaNCQw4Y3zZkCJbVUqtyc7CpQghNetHim0p6AlNcgeD/xgoDqMTcFkH9U?=
 =?us-ascii?Q?MZV7nKDzVZTPQrsHMnYY89O4hFHOeOi0Ush6Rf/ee2AEWISglKFzdPei4By8?=
 =?us-ascii?Q?iWjIp3RXsDOiNh5LjqGe+HVK0yDSVLoKYhdr6iBjm8A3PgazFqWYJCO8YB+J?=
 =?us-ascii?Q?xdwKgAYGWKcAd8EyJH3scQ76Zn4VXkkOHZ7DWCiSW0Y/abvX7nibA6adJgnN?=
 =?us-ascii?Q?y+gKRFAStK9c3Icmfv3xo/G85ANS46iz6YncqXWvBkhwfH6gDShJ8r9iHbYE?=
 =?us-ascii?Q?kGp9qzSda+isd81i4UgdS6UgZ5Ogt/Reqch7JAtfDDHcnRLjSTG+9ZeDSOOy?=
 =?us-ascii?Q?XdC9KgPfFloChU+5QaYttDMZYhsO1bLRsU//SsdwjnWL/ZXLwlYR6PLl9rCk?=
 =?us-ascii?Q?ZFh0AJBSS7YbCOjcXWvarDQJJZfONn6M6OZN9b6QhCKhQq+qBs37dSX/C502?=
 =?us-ascii?Q?kfXIQBi8PBn1lkz3fMZ3nStmC1Y259k22oPCjpg2Rv7fNOKbZI2RBfzNrvsp?=
 =?us-ascii?Q?Tj/Rdv6zHs54CiYI9eHILW/QxPnBToAzKf2OZkLKIxWMXETouBuQ6HQcDPK5?=
 =?us-ascii?Q?kYuzZ6OQMkMuc3W4wxwjHT7E5b1E5rAbBPshI70ANSqu5QHZXTQ1TAVM2zuz?=
 =?us-ascii?Q?E8oPpLz4z76E2A2tOODCDbDNLvhdTPPFHq18pkV4ikOErlO0tEy8HZV8wdVc?=
 =?us-ascii?Q?QqXBPsBDOXJgayaArUV8rN6Zcsdd+S8B97jGPMijK0lxkRtpbojspuzuGQdG?=
 =?us-ascii?Q?nEiuflXrDvimceHDXjagjp5KDERrr8xHievNYGCfb3NsXXiRvXWw5zIVjd8p?=
 =?us-ascii?Q?Ghy/WqOf7iQ8nIHv6ZugqHUMny0nr3urJA8ftBQub7kNHnGutqmxHMnoFVcm?=
 =?us-ascii?Q?GpaLFPKhoe5wJJ/hdb27LnsplKhL2UR8uNc9cElYdZ7LU2V7J4a+BxYxhOev?=
 =?us-ascii?Q?oN7hPbrJFjUqOuOwgth4btWgKMX0ljWi9bRdMVIOWPsTQ/83zabHKAWtAmVR?=
 =?us-ascii?Q?1fEuZvs+46P4z7bLVt1CJTpVqZWsRrI5NSMkI8I9+br9MT4MZNCMYxZSiNFQ?=
 =?us-ascii?Q?7IAbA5fUVDXpuDRKs3+R1aBMAEBzEk6UYp5vwAObOPSU+K3wz1zlhmXw905w?=
 =?us-ascii?Q?dfMqqdDBqfBA1x78Cd2SFQtvuOJy30msSbvzJ4epBUtK8iT010pyM6IGQo2y?=
 =?us-ascii?Q?wUMCaMFCnx98JoPrNyo0YVfgBKFE9apMXsCtPAYnR6DvzKopx1zaTv2Kql3g?=
 =?us-ascii?Q?ny5IIYfcLkyfE3h23s5TYQVXF0bqz3ipIZYD5LLR1y1cJwTXXSlIj29NrnHE?=
 =?us-ascii?Q?t5xncm+W6mXFCmfuc6kbM1HE1KOraZ9InN3BRcJrLZ62ZeuqQk7Eb5APQWRZ?=
 =?us-ascii?Q?VsD8321cYKGZe3PPQ9XRHytdmE2FEFRkNVg6jOJeiZb3hprpIl12?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b6ada46d-ed27-48a6-2a58-08df5cfa79b8
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:31:36.4171
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xEeVp7FykxC0TXCIlE9jaqffndpz7BfQEgs2QegbpOH2tmPCVwFlpXm8vxS1zIgqdOx29PA9Mp5H3cMBWbt+DRWENS3bbPukv88xBuuts+hjLZ4rVtDkjCBEp5w1CVOI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB7238

rzg2l_du_modeset_init() sets the possible clones of every encoder
registered with the DRM device, but builds the mask from the number of
outputs that rzg2l_du_encoders_init() initialized successfully. An
output whose bridge fails to attach after its encoder has been allocated
is skipped and not counted, while its encoder stays registered. The
mask then misses the bit of the last encoders, and
drm_mode_config_validate() warns about bogus possible clones.

Build the mask from the number of registered encoders instead.

Fixes: 768e9e61b3b9 ("drm: renesas: Add RZ/G2L DU Support")
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
v10->v11:
 - Moved to the top of the series.
 - Added Fixes tag.

v9->v10:
 - No changes.

v8->v9:
 - New patch.

 drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
index 07171f2f3052..7d2a8b2cd739 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
@@ -455,7 +455,7 @@ int rzg2l_du_modeset_init(struct rzg2l_du_device *rcdu)
 		return -EINVAL;
 	}
 
-	num_encoders = ret;
+	num_encoders = dev->mode_config.num_encoder;
 
 	/*
 	 * Set the possible CRTCs and possible clones. There's always at least
-- 
2.54.0

