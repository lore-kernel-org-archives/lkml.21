Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798027276;
	b=Re2wHgFd28r7UVmJPqddCRnvy31r2aYaAfAAdy67I4bDNaa8lqJOngKeLfRmsiOprw3q
	 qYkm7dTXiykWXjHYhhL5mAhkQsALgljfOOJTf8p2LYJW0pnusYsKH181DNKQVFHoRe8DE
	 4VtQXV8IRuT7n03hJyIpNCsZ+hXoz1+Og30BbAn9ohDokOpYf7k33vCR4aW5uZ8oX0Dw2
	 XAodGXiX43axP7kKZDyyzNrnpyE5DXvUGDFH9Ee384BUOcvbedSsoGKHSwgoyMV2itDbC
	 8kS4tZXx0ulsH8FqRb5SbCQ4GJij7tMxChefqTDHmgxbww+oiQcxGFXb09JxGuA09og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027276;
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
	bh=134OANg+tkraBiWdBrOF40NuHaLymvR577OOGdE4cWI=;
	b=cCrUhIfKSrkfgg8M28UATYo0J+v+ecJkz9zjvi+AKPR4dhDD8LSmRQ5fSbSVCZ0As301
	 B6Q4p6Z+1ifwj6CVmufqBTmPMx9BG2xBeOYhvqyVoiPZBN8GSK9UrcqCNqxcCr5K7BoXD
	 TN6i87LZxrq/otbI4rDND1+85RrQsgYfaONMKdvXoumU1OqE/iv2i/TVpmGkpS+UswtA3
	 Q1h5ZbEKSDFTj2U0FSSm0lV+foZ6+ApGEUnddNvnOmwBYchVJWaai8jZZpk+P9qLEvNd+
	 /wufpYeHKzGJx44/LPtu4O2V5Ed/n1LXTkFInLOBExRA+6JLuhSZ+NLtkJos9ZfjImQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=n6k2aji6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.57
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010057.outbound.protection.outlook.com [52.101.229.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68094606A31F;
	Wed, 23 Dec 2026 12:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68094606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=n6k2aji6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Wxf9S3PxpfYGMeD2hnzc+xBDBUTPbxwB2PG8CGjii/XYM5F5dDDWwL8g88oWsr/Yye2ZHMzVUIqAX/olbOPs9RaFnunhG9ZW7QhiJVkHg1TwA8VjHdDWCNIGuNT6eAZ7zAHsrbzjn/LSeC7w4yLcA64mfGKtJ0lYt3v5MplmnbUQpJOxUQABJEZ6Y8iFBQtyZD+iJGwfZMGkmBPy2HDMYbfxXlIkBMU3NTij5RhucRGpZQ9ttcJG4Ajb7HTBV35jsTr5Xz90WERIv7zYUpgmKKA6wLHSCtBddN+zx80HJMW5ELPqtfaFCOe/070lUGsn1rYHnX0uo0bbTrPP8CHJJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=134OANg+tkraBiWdBrOF40NuHaLymvR577OOGdE4cWI=;
 b=RGt0dd5j5IXuQzK2YbBGolB3yqKo9+q4rNRhaMcdP9GqJAL00p8tVT8XFQ34OKQxd0kKLwKANFHS1h7fGgN/96/X3U+60tVWrgAIgNkq91MAOiDtXs3SVoefJCWCDHDenjcsC4TbUa62t51ALeDVVigjL1sBRjddXDByjavAj1xe6CV1Edt7LJxyoPt+xxokMHNF71oXfBxq9CCEwfkvUkNAVXz/ERVefRt1mxVagkUgHfuUAYjaGgAm+tR+xspZwo5FhyRruQmrG+hN7afactlOPcMq7T0Il2YwqcVLBNCIqYMizWcqkY+41rit6PFc9gRhuUlvFkKt5iyKXZflqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=134OANg+tkraBiWdBrOF40NuHaLymvR577OOGdE4cWI=;
 b=n6k2aji6sZqVa9QMJ+t7ejhBBZz5T62J1K3bGt+ZpsZEE4EUYtr0xgVIHZ+iM6eEH8p2jnNLfZ57VJ0wUvYt5VFPG/pv1ccG63ByltbuUlkQjRVrysFYIDyq788k/GWdHUJVjru+FIADDva3HTBe3dWIquUCNRLaZJBPVN4IGwA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB15880.jpnprd01.prod.outlook.com
 (2603:1096:405:2d5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 12:01:13 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 12:01:13 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: tomm.merciai@gmail.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com
Cc: linux-renesas-soc@vger.kernel.org,
	biju.das.jz@bp.renesas.com,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v12 07/13] drm: renesas: rz-du: Make the CRTC index relative to the DRM device
Date: Wed, 23 Dec 2026 12:59:50 +0100
Message-ID: <d0f321752f97437d9ed06c1cee93b0afc2d80f27.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
References: <cover.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P123CA0516.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:272::9) To OSOPR01MB295138.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TYRPR01MB15880:EE_
X-MS-Office365-Filtering-Correlation-Id: 4aad9f8e-c121-47a9-3a54-08df60ec70ee
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|52116014|7416014|376014|23010399003|56012099006|11063799006|5023799004|3023799007|38350700014|22082099003|18002099003|261026140227099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Yi5ECqMNd/9jo0xIQYeqSBqlrad7hSbLlrOKBBgE8PyuDUpGMpRAJW1Vi0B7plUdfboZt35jksf+fq/rwD4vTdh7rxIBwRo2Kl2Vwvz8L/vvHJCXEbQhrSNmmTf2F1rXd0mH5OmHj7iy811xY02w+gYOlgnVlmdhxRNV6618MGfWxpyT3z0O6fO4h1Zgfb9x4gncxTxuOp9LX7AhZjF2dDOXxdXfPnxdCWN4YgQt+VdogwvvSOYib7f2q+a8Vl9fcl+OUFqc/LI457FLp0KNOKnxK4N9daw+GnB0CAB6GEdwgm1ysjzTHOw3lvuyFq1iMYe9rvigpzPed/pg3fZ5JbIQkQuBd17KbOMP/ekTzg80E5PKCW0XWtyg3X+sHoERV7bHiIgEdMCDTTdvbGte1G62rHD3qoPEPrzf7PGqkW9EouIs3Vx53vRiULDiGajc64RR/DOV/evRkTbnyBunz7xks9Iqx3u+IcqKNJs2RUxeHQ3Tb8rYtskuRF22ro76oB+OkDvl7G1WGKn29qqFHsWCJgFg4IbdSj8ZU1UadTZF50mS4CgSgEyvnoMix785zJl2+bFTnY6l6ZiYQ0fH8xMZqAjBrErqIBtq0shJ2CNv52RJcT5IWqJnt3hpIWWx7gE13ziUFOYbHFMBs73GTGfoDZTKUAVukj+2NI0Lux2oVkrgDDavEEXBR0PkL1AGZyBUpUidjTE7ykTsr1vssiqvPjIu8glQgCeP2fuzaSY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(52116014)(7416014)(376014)(23010399003)(56012099006)(11063799006)(5023799004)(3023799007)(38350700014)(22082099003)(18002099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?GmnBjiC2HabZFJVxaqZudKJcadkVWX+HyufWHb4y5+D8CwykjdR+LFQXzmv2?=
 =?us-ascii?Q?X8/HFMQrrn1ollKf7++cQhfoM2FAyOCTAIazK8y5+trGVRRGf5rszYJnhFWD?=
 =?us-ascii?Q?n5pt+wZxZyVNaS+JlISzQH4xJPam2t6eJ0AMws2xlyrD2Eo+m9mtwr1q19Ob?=
 =?us-ascii?Q?LBF1mPsM8EMQHavWyrSRN8GO3Zr0E45g2JUSiv7fnjyP6s+HSVF5Ns2/0QYX?=
 =?us-ascii?Q?LvCZ15MIYzcw1qJZNEckMFMtADXQnk7IPCzo+VUgPz81zwhDsPNZkzul+q9T?=
 =?us-ascii?Q?qsvvlIhkcpD03tJ3iuyuRZtvZXeZ3hxfjGTcvFeLXVZ4ewME9pdXle7jXUnt?=
 =?us-ascii?Q?AhnWQqu95ZuvVH3VUiudFqkFOItMZv0mqYxPXRYLiALEkSKddVeYZSGalu4Z?=
 =?us-ascii?Q?fOc9f/XHLefOoSzvfZ1BLMiAm0+K3gdNJ4JklpxSrllSW13tDXRiGtLnpCwd?=
 =?us-ascii?Q?AFcc5SBAEA1AcNHMBdYZwt0w7yxhEcovKjvl+Lcw8oWo184QqxRM2WqJ0LPW?=
 =?us-ascii?Q?Egv1UOm1wg1KmAVK/l5AtS80fvdbpgSv7593U85B8tMfIY/9RItQqSlarh2I?=
 =?us-ascii?Q?urBlTjTI70bVLo5gTUY/VDmpOR4fC4j52CrCpIDcvA/qcbD0i8+V+HRgHDQE?=
 =?us-ascii?Q?RGovNQVUVZxnv3vfSab+gnvGF3UK+HvTrru93CzjH1cbY1WlKOLypF0DeEHR?=
 =?us-ascii?Q?RJKs+T9zTTyqmZ+FPMlF9SNs2HVilNhiOnEjlBsagnQq6DKNK2xbcqYfmUdA?=
 =?us-ascii?Q?tbAgwj2I2PbFR8Z6JrxRa4iBIFH73RPNYDspypNF86uquw+qIyU/dNSPDGQt?=
 =?us-ascii?Q?eoHayj2qpL9BMzuudgy1BgMXl0U6GzmUVdd2nJl2MG4jEuJ9qQCdKnWs+mw7?=
 =?us-ascii?Q?TWSwYHVsUxnr7mT25kXpUn9xFcvATJaQkbaIqIJImssBTOdlCW4hipTXV0+z?=
 =?us-ascii?Q?qJKjaIy2I4AH9PQn0F4uX3j169k3+0lOj4Kycp9WN8W8PI2O8ucVqxWPhapP?=
 =?us-ascii?Q?tOEX7RCjOTDDnAimBgwxQykUZoGnz9uLVEj+u+sE7DIdQ/QlCqhsngNjEugR?=
 =?us-ascii?Q?AyoORI/Fw37dcp5Ae8JfBJqTCQOH81sG90pDumw7VFfg5y9BET98M0JRuk2v?=
 =?us-ascii?Q?lVmkkwh8qUq2mpvzDKwVjbHLMcOg4OFU7KAHb+oGCpeHYYfnKGNJkdVFLhPN?=
 =?us-ascii?Q?Q99FBIazwZKor5dgypUEUjKwL/b0kd7JpfzrKxMe0U3Cw4ZYo/gjFHErNt4v?=
 =?us-ascii?Q?d44MtaAJKrJHySw7QY0BTJI0E+eRJe67DOyTEONqCVYSfLe0Q99cI01n3ScX?=
 =?us-ascii?Q?m9kYfEi1OjpcQp+7hJ5WsbkPETjE3fnX9oflDn+t1g4hhxK+diuxJV4UUQZa?=
 =?us-ascii?Q?wZxHgcWr2YedvOlF+lOV9FPWIcYUDpdnWjF/9HpiG/sU7wSAjPmVfmZfpp00?=
 =?us-ascii?Q?NWdPdc+xI7y7Gq2+xMCNCVliWCfdD49m5gqjqBWnCEpDgjvCQqmoqDTRFPsp?=
 =?us-ascii?Q?g5Ysm1JBmw61nEzK8DYn/W1w5I5LzgEUG2g9aqash54HGKc7UGLXHYTiMMSg?=
 =?us-ascii?Q?wjPlU1C4Xo3vwr9zNs13wOPqXzdEGv/5JTsVPcRzka52qNXe+ybDSOs7dexo?=
 =?us-ascii?Q?ZjKB/UdVdliign0JUv8z2TntdKpsS4l2KiQ3EXguifXIRq9Ae98DADVK9xL/?=
 =?us-ascii?Q?L5tIxfFiNKOVbRclQIYh4RWDnjwIC+TkK440jtD58k/XLqJcJVz5BkkyEPN5?=
 =?us-ascii?Q?ljGgiczFvP0kR/iRd1N0aiqD843n7M7umcEGBqGIwr/B8MXOerYP?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4aad9f8e-c121-47a9-3a54-08df60ec70ee
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 12:01:13.5945
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LWyCJ7llCLy9iuttx4cUI2ZbxZjegR8f0Ke85/Ki3cOhI+QFXo9Ztbghqwah5N8Gupe24LCB1WyMeanMznZeauwhnGa0yj25H9hnQVSNimJmrRGSUY1LyyzsQj9WqFaW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB15880

The possible_crtcs masks of planes and encoders hold CRTC indices within
the DRM device, but rzg2l_du_vsps_init() and
rzg2l_du_modeset_init_finish() build them from the index of the CRTC
within the DU instance. The two only match while an instance owns the
whole DRM device.

In preparation for supporting RZ/G3E, where two instances share one,
record in each instance the index of its first CRTC and offset the masks
by it. The index is zero for instances that own their DRM device, so
their masks are unchanged.

No functional change intended.

Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
v11->v12:
 - Collected tag.

v10->v11:
 - Use rcdu->index instead of renc->dev->index.

v9->v10:
 - No changes.

v8->v9:
 - New patch.

 drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h | 1 +
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h
index 47ceaf892339..2952c9d7348b 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h
@@ -70,6 +70,7 @@ struct rzg2l_du_device {
 	void __iomem *mmio;
 
 	struct drm_device *ddev;
+	unsigned int index;
 
 	struct rzg2l_du_crtc crtcs[RZG2L_DU_MAX_CRTCS];
 	unsigned int num_crtcs;
diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
index 67690a5926d8..ab99c17edf58 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
@@ -367,7 +367,7 @@ static int rzg2l_du_vsps_init(struct rzg2l_du_device *rcdu)
 		else
 			vsps[vsps_count++].np = args.np;
 
-		vsps[j].crtcs_mask |= BIT(i);
+		vsps[j].crtcs_mask |= BIT(rcdu->index + i);
 
 		/*
 		 * Store the VSP pointer and pipe index in the CRTC. If the
@@ -481,7 +481,7 @@ int rzg2l_du_modeset_init_finish(struct drm_device *dev)
 		const struct rzg2l_du_output_routing *route =
 			&rcdu->info->routes[renc->output];
 
-		encoder->possible_crtcs = route->possible_outputs;
+		encoder->possible_crtcs = route->possible_outputs << rcdu->index;
 		encoder->possible_clones = (1 << num_encoders) - 1;
 	}
 
-- 
2.54.0

