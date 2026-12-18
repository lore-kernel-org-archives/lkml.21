Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797593528;
	b=BkmXzymRH5QwNw6oasUQ9qSH0xShmpaX1zFnh00njRN8FhIKHdxskMZWP4jZB7JvZxkE
	 EPeNuWoFxXdK7k79eY6ulS395IzwZOswDCHK+ZNCvZf47+B2j43H3m4dne0qzVYz6Yz+U
	 NwW35MfxEzZc31qYfpMZkTiYZbSvR2ZIAJPJLj5arkTG67cxols/01TPRsTStCDcH4Bbh
	 aBAGlJXeWztb/t/Mnflm9WBudy2fZgKGNnPSk9WVls5V82Dl3KHZ2ZHZETc1Kyt8PE5uJ
	 AGk/i9nyZ70J29tpFX/bYIRBct9qlHFzGbn4BmW8k6V3XUT1lNYP1gPGsY2mK7tM66A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593528;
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
	bh=mRu0GUg9TvvAY/6wuKmiO5yKjmFAlXPOtn27Tpipgnk=;
	b=eYHZ62U+mLs3OpNWxhQiA8FcKHYLoTKkqk9tXbuOczI1Baxoc09qwG3lG1yoq0bzHj7d
	 1Kb7ypAr5lNbRhyXRyv07swEEom4qB7OQ6HXD0M3F9ESNvrG1P4sctSC27qtybsOR7tnN
	 E9QLnpqYgs1B0Pz6q2ol1M2uONxa1H+Q2GNL7ySuKkO9m2vz/RgAWPhtPOuMyQulUGjTX
	 og+6Dx256ITwC6l503dCOZIWkx5y+9zbYAZT6lR/rPotm/y3YVtn5dkXyMRD3fBdBKoxf
	 A3F1VdIoxHSUSW6UQhxe/mSTyDQtKIjaEAIsrGSUNv5WiEj7rqY0r/nVlk0I4X0NlWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=iic7KvD6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.18
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010018.outbound.protection.outlook.com [52.101.229.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 031E4606A32F;
	Fri, 18 Dec 2026 11:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 031E4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=iic7KvD6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vd0F0OTqIsRLustzJPGtnlyImRP4uJuST4t8IFMqNmKXcWreJEdkJ8dudl3Njk1zpt4kwRWtb00TFGFlje1jl8aXwJfrnO6jilf0pwpgji4g8kMXwUlE/ZzRIj5Fs1I0HnZYIIwM3aAK88iCqp+0M8osPSafM6SZ/O5bmE+zOOWXtRe/L1HbDYQEp/cigR2IrJ1t2ZSTOacdmhai/+ObrZwNE/rkaDk980Oc+5cckn0yB9ksDsZk4Iqfh19alcvJWPeSppvAmpln8xCsYuhp+Ij7h2oOPZ6xRIDZgdltOXuJVVUeiI5OjpI10e2vUTWhhaok1QXZ+c/L263/Q/tX5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mRu0GUg9TvvAY/6wuKmiO5yKjmFAlXPOtn27Tpipgnk=;
 b=yqPHLCHcA65bPjpGwkes9o28sjiOTjbsHVZSqVmeCkvC+SPy3jSD0UoLzm8+h1qxnboqos7ZnRNZXflM6oaBDNLBLI41ptBmNtgAyAFWg0nECSSnpekGmhQk7+Sp+LIioNQ6galo0D2TM4Yqd2Oz3wmbQcF9mJ7BtQcjmtqLDvMTeXJ4/va3UQ861FdkcueoHXdXA9eNdWKs5di72Ovjq8WlPliRZcqPdxBD73pdUJijQQOpv2H/ffpZLdw3cOUpkl+0jycu/ykejZNvPPLonsZhIpKZUdoWkJu7FKDgx49draFef39IKwCXwZznD28F+5+hG8LYHUY6l6KweWzftA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mRu0GUg9TvvAY/6wuKmiO5yKjmFAlXPOtn27Tpipgnk=;
 b=iic7KvD6QtJH80+OqZdlfdGUqw8lmY1jlE+6wcUJOQEUh3Wl+m0B1xwDIevOca8Kg8KOmkAbpPNFfjCp58D8qa1SgpPOoH2EcBxFhbgwsl+TdcgKE4B2BgvJLxL9rKgx7VjrqmCnblrjdRv0eC5Iij2DZwSR4h2ccJIEdmDT648=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TY4PR01MB14449.jpnprd01.prod.outlook.com
 (2603:1096:405:235::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 11:32:05 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:32:02 +0000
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
Subject: [PATCH v11 05/13] drm: renesas: rz-du: Reference the DRM device by pointer
Date: Fri, 18 Dec 2026 12:30:19 +0100
Message-ID: <1b78b2c14e9792ae73a9605296e77629764e16b5.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TY4PR01MB14449:EE_
X-MS-Office365-Filtering-Correlation-Id: e93ea90b-bf70-402b-6f6d-08df5cfa8913
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|52116014|7416014|1800799024|376014|38350700014|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261022075727099003|261009223027099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	Q/qJ2aIeBGkzz4bSGc1x/8SnYF+Gn6WHTSQz+lsZSUEOqAcpUE89uEbPTPY/ILxVfMcU1WkFM4ud6Q8WlouFIl0eQFF8KNwzgaH5kvfm8L27nGrmfiq3dSQmwoMTWjro6NBJe2hZNzm5tJzKSML1tdO3pWz5v9tvdwpOiNPf0HGfUkOcQiYMoIjPQ0jRP4GYLsmaRWolHX1NZAYW6V9Oi0iGcRKBsjZhQJm6x1S8vmhGvH/2qjY0cOmNQcyqGunrpLQDaRqLCzc7Gx000afVssLPQOInaZuWZ3VvvwK7Mpi2ym0HA0NpgRNLFKYwKXNtYCBOQekyOaDZDIygcsRJaeqwfAKK8mzhVfpXcq1biYZkOlTScZ8SxtY4GzOhduqXr8W5HXuo+MypFEf+NGFQeDcxpEqY5I5jXVj+c9Mz1alu+AiF1/aMvLsLp8VtrXkbrKGKB8RfUPjenceW6ID8vC0FcosNq6+mfLfiaH522Gug4kTtaeDQAb9OEJTDJNW28GdkYGN3ceAubUtqsnggDydcRc5QhJkQLrxPmshyghJ1PWTnDktkyx0PVzxOVbUmJEHyn1SqM2Z1+PjLrX8vkr+5yS6ceS5aur98a/TQy3+S5u8LDSH9b94MWwq7ZbWHXsHqlE4+6mqMMTctyLPVlFAyAssE0k4HHC7LMfX30qKXyPY7JX/IYNzA96yV71NepMk5iTSsSWDAz97UJLE0IcBNDy+ZRdQqaN61E3cf7EQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(52116014)(7416014)(1800799024)(376014)(38350700014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261022075727099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Jo3nseqG7OiMx6bLMEU0wwMkOKnsoRq3vEEUY9nzJaOJ/Qiuj+fzIy104MqE?=
 =?us-ascii?Q?H8Qptfa4loqlj4vZ27JF2exJThJ4bEb8j3KrUVPl8DGaefFb70NW763wsfZl?=
 =?us-ascii?Q?Vb1UaNp4nTg9obwclE2vPFXfoLAAFDH9RcHb5r6RPw6d4A5+FseSBeWCgW7t?=
 =?us-ascii?Q?BHHjWF7SXzslFat8VHVV7lf+m9uwt4qQeCTtpQQ7RDhnaPRWaLn6UCodQPxW?=
 =?us-ascii?Q?xhRz1uf9pt8Bcy+O1loQ+C6bO0jnUVg2CWw4lKgUhMfOWqiakL3hxfj+TESV?=
 =?us-ascii?Q?08aQ1VNqlrSB3+gwv3OQ/graubB++2QwX0Qu4y2tksvQkjrfQtDlQGvXO1+K?=
 =?us-ascii?Q?2nLjHNghYcoT5HsHPkHolg0vksezVqzrlTLVnmvne3fWB5N9FePS8/4GAWhc?=
 =?us-ascii?Q?27Lient7IeqwHelnoqCizPIziINFf2Vn30EO1YcWc4AZWM04BYsqKWMmk2Lq?=
 =?us-ascii?Q?bf7Z1Ocl4x5F0YCO/anK+AP57xI9JmEGuABko0aYwzePrIrqNfPso9phNpgy?=
 =?us-ascii?Q?r4l3ukikUtxzD3BbOJ2kcaQh74UZDXR2FImztOzBuSBGYFD20eHzqPoitrlC?=
 =?us-ascii?Q?hG73IGpNw3ORgvialXuCUSGEAuR8MIJl02YaAXCzDFSO1SGqARQYCn4dGD7Q?=
 =?us-ascii?Q?2Z6FuqKV2XSN2+m/dKKFvZbcD/4KIMvrQiu8G/SBrP3/DwrDHKiU3ymexcNf?=
 =?us-ascii?Q?4WP49RNZq9X4eEKlKfbrJ2Z3/HSKaEZfbDdDJQp2q853dcwNjlJGpLuTYz2A?=
 =?us-ascii?Q?Q5YmkTzYSPJR+oJOLbDKWJsYcs1RC7gz1pAUulWlemATwbgaee2ZUx0UkVyE?=
 =?us-ascii?Q?yWoBb9YWBJU8lDtwaL64lFGBwktmuiS1NbuSDB0TGsry0couqvMG2Xao4OYo?=
 =?us-ascii?Q?NoVenZtZjR6b7paJ7diRDixmOt3XefDIXc1DCpQEMdAzj5hCByYevMlinwct?=
 =?us-ascii?Q?yZCw9gIeWof5YNssIu1FBxCaCmG3vex1AEWem64nl+Jkebd/9Ipujxj5MqY+?=
 =?us-ascii?Q?DrIso8y2Dd2oLB1yBdVJLq2C7HUmDegspjVQYqCcIPNjEC8LT1Zok+g+pOpr?=
 =?us-ascii?Q?T61LgOP81/ILnMrOfGs1a+earJwvPsIYrM3sdLn00rOxVeB3OvZxscZG7nSZ?=
 =?us-ascii?Q?cfouKs1z0+0+QRR/22x0IJxxZOZ9vyp5biXEcvU5gIehHtZoAbYIjn7BWzfw?=
 =?us-ascii?Q?Uik5KgaNYPx00SdEgMaNvu6pWXC6Hu+DozjyiDUACSyrElr0lA8n4aiJlybR?=
 =?us-ascii?Q?HVgW/DADqmgk5NcVAm4PbEsP84pxUH3kYF6xJRBLvHX896Hg4HeEenPuEcRM?=
 =?us-ascii?Q?Z/UcZQ/O4NzZ6nF8VyfiD2CyjW1PAWWjwYumJTI1/KmCsXgAs/WJC/C6kB0U?=
 =?us-ascii?Q?eoNAxsNIQ9kzp5hyw1eTP8rk72aNwZ8jF5K1PuO9cMZt1hXJYtRVU8fjXLw/?=
 =?us-ascii?Q?ogOj0xqAO8zaw4BDmKJXvcPRIcrZTNk+kgxVFg1r0pnSXR6xELV8dvaH9MbH?=
 =?us-ascii?Q?/s7pThojiaF++ieIGXuGff4LSe1+nS9bqsJdaKCIjRhEn6ihqahYoM/KHytr?=
 =?us-ascii?Q?Mq58K5gRt7MIA4AgX7XRhFBnI9IdK70ciaNkhZptO6ddThTDF7s3mpa8y0fI?=
 =?us-ascii?Q?If42W8PCvz3z+Le2anBpeUKP6hoy41YryyiBClmcmx9MawqompYbzrEZmcbZ?=
 =?us-ascii?Q?TW4e9qnX8qhYhZ/CSnaW4yNlt2bIBqvPajPKXDf6KK+FNjf4fnLdNJ2TE82s?=
 =?us-ascii?Q?eDVPQ/i0SANiQTRfYPisDEsWc0/zOmaEv9DH+CEXCG8iMRnuorU8?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e93ea90b-bf70-402b-6f6d-08df5cfa8913
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:32:02.4041
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zLLYUVgqPPdQkwoh85poHc+EIObcaiqw+BKmGm7Rcu3ZAjaaRH2cfR1zR5F3bWTJ92Kyc3beR55FGazeRM8DOV8GLZsmH4lrLrZcA7RagSEsqjU7tYXMiIOR9F9VVyMR
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB14449

struct rzg2l_du_device embeds the DRM device, which makes a DU instance
and the DRM device one and the same. RZ/G3E has two instances that have
to share a single DRM device.

In preparation of supporting it, reference the DRM device by pointer and
give it a container of its own. The instance is allocated with the DRM
device rather than with the platform device, as the CRTC and VSP cleanup
handlers point into it and run once the DRM device is released.

No functional change intended.

Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
v10->v11:
 - Renamed rzg2l_du_encoder.dev to rcdu for consistency.
 - Kept the initialization of rcdu->dev and rcdu->info in its original
   place in probe.
 - Reduced the changes in rzg2l_du_encoder_mode_valid().
 - Fixed duplicated v9->v10 changelog.
 - Rebased on top of PATCH 04/13.

v9->v10:
 - Rebased, converted the PM ops too.
 - Kept rzg2l_du_device as platform drvdata, use rcdu->ddev.

v8->v9:
 - New patch.

 drivers/gpu/drm/renesas/rz-du/rzg2l_du_crtc.c |  2 +-
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c  | 35 ++++++++++++-------
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h  |  7 +---
 .../gpu/drm/renesas/rz-du/rzg2l_du_encoder.c  |  7 ++--
 .../gpu/drm/renesas/rz-du/rzg2l_du_encoder.h  |  1 +
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c  |  2 +-
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c  |  6 ++--
 7 files changed, 34 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_crtc.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_crtc.c
index ab2f24cc7683..de5f15074325 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_crtc.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_crtc.c
@@ -413,7 +413,7 @@ int rzg2l_du_crtc_create(struct rzg2l_du_device *rcdu)
 	if (IS_ERR(primary))
 		return PTR_ERR(primary);
 
-	ret = drmm_crtc_init_with_planes(&rcdu->ddev, crtc, primary, NULL,
+	ret = drmm_crtc_init_with_planes(rcdu->ddev, crtc, primary, NULL,
 					 &crtc_funcs_rz, NULL);
 	if (ret < 0)
 		return ret;
diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
index c7d71dd9198e..139249bfeb42 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
@@ -17,6 +17,7 @@
 #include <drm/drm_drv.h>
 #include <drm/drm_fbdev_dma.h>
 #include <drm/drm_gem_dma_helper.h>
+#include <drm/drm_managed.h>
 #include <drm/drm_print.h>
 #include <drm/drm_probe_helper.h>
 
@@ -148,14 +149,14 @@ static int rzg2l_du_pm_suspend(struct device *dev)
 {
 	struct rzg2l_du_device *rcdu = dev_get_drvdata(dev);
 
-	return drm_mode_config_helper_suspend(&rcdu->ddev);
+	return drm_mode_config_helper_suspend(rcdu->ddev);
 }
 
 static int rzg2l_du_pm_resume(struct device *dev)
 {
 	struct rzg2l_du_device *rcdu = dev_get_drvdata(dev);
 
-	return drm_mode_config_helper_resume(&rcdu->ddev);
+	return drm_mode_config_helper_resume(rcdu->ddev);
 }
 
 static DEFINE_SIMPLE_DEV_PM_OPS(rzg2l_du_pm_ops,
@@ -165,10 +166,14 @@ static DEFINE_SIMPLE_DEV_PM_OPS(rzg2l_du_pm_ops,
  * Platform driver
  */
 
+struct rzg2l_du_drm {
+	struct drm_device ddev;
+};
+
 static void rzg2l_du_remove(struct platform_device *pdev)
 {
 	struct rzg2l_du_device *rcdu = platform_get_drvdata(pdev);
-	struct drm_device *ddev = &rcdu->ddev;
+	struct drm_device *ddev = rcdu->ddev;
 
 	drm_dev_unregister(ddev);
 	drm_atomic_helper_shutdown(ddev);
@@ -180,25 +185,31 @@ static void rzg2l_du_shutdown(struct platform_device *pdev)
 {
 	struct rzg2l_du_device *rcdu = platform_get_drvdata(pdev);
 
-	drm_atomic_helper_shutdown(&rcdu->ddev);
+	drm_atomic_helper_shutdown(rcdu->ddev);
 }
 
 static int rzg2l_du_probe(struct platform_device *pdev)
 {
 	struct rzg2l_du_device *rcdu;
+	struct rzg2l_du_drm *rzgdrm;
 	int ret;
 
 	if (drm_firmware_drivers_only())
 		return -ENODEV;
 
 	/* Allocate and initialize the RZ/G2L device structure. */
-	rcdu = devm_drm_dev_alloc(&pdev->dev, &rzg2l_du_driver,
-				  struct rzg2l_du_device, ddev);
-	if (IS_ERR(rcdu))
-		return PTR_ERR(rcdu);
+	rzgdrm = devm_drm_dev_alloc(&pdev->dev, &rzg2l_du_driver,
+				    struct rzg2l_du_drm, ddev);
+	if (IS_ERR(rzgdrm))
+		return PTR_ERR(rzgdrm);
+
+	rcdu = drmm_kzalloc(&rzgdrm->ddev, sizeof(*rcdu), GFP_KERNEL);
+	if (!rcdu)
+		return -ENOMEM;
 
 	rcdu->dev = &pdev->dev;
 	rcdu->info = of_device_get_match_data(rcdu->dev);
+	rcdu->ddev = &rzgdrm->ddev;
 
 	platform_set_drvdata(pdev, rcdu);
 
@@ -228,18 +239,18 @@ static int rzg2l_du_probe(struct platform_device *pdev)
 	 * Register the DRM device with the core and the connectors with
 	 * sysfs.
 	 */
-	ret = drm_dev_register(&rcdu->ddev, 0);
+	ret = drm_dev_register(&rzgdrm->ddev, 0);
 	if (ret)
 		goto error;
 
-	drm_info(&rcdu->ddev, "Device %s probed\n", dev_name(&pdev->dev));
+	drm_info(&rzgdrm->ddev, "Device %s probed\n", dev_name(&pdev->dev));
 
-	drm_client_setup(&rcdu->ddev, NULL);
+	drm_client_setup(&rzgdrm->ddev, NULL);
 
 	return 0;
 
 error:
-	drm_kms_helper_poll_fini(&rcdu->ddev);
+	drm_kms_helper_poll_fini(&rzgdrm->ddev);
 	return ret;
 }
 
diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h
index e9626ef37cde..47ceaf892339 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.h
@@ -69,7 +69,7 @@ struct rzg2l_du_device {
 
 	void __iomem *mmio;
 
-	struct drm_device ddev;
+	struct drm_device *ddev;
 
 	struct rzg2l_du_crtc crtcs[RZG2L_DU_MAX_CRTCS];
 	unsigned int num_crtcs;
@@ -77,11 +77,6 @@ struct rzg2l_du_device {
 	struct rzg2l_du_vsp vsps[RZG2L_DU_MAX_VSPS];
 };
 
-static inline struct rzg2l_du_device *to_rzg2l_du_device(struct drm_device *dev)
-{
-	return container_of(dev, struct rzg2l_du_device, ddev);
-}
-
 static inline bool rzg2l_du_has(struct rzg2l_du_device *rcdu,
 				unsigned int feature)
 {
diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
index 3ba28496e948..9bbeea9403d2 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
@@ -52,7 +52,7 @@ rzg2l_du_encoder_mode_valid(struct drm_encoder *encoder,
 			    const struct drm_display_mode *mode)
 {
 	struct rzg2l_du_encoder *renc = to_rzg2l_encoder(encoder);
-	struct rzg2l_du_device *rcdu = to_rzg2l_du_device(renc->base.dev);
+	struct rzg2l_du_device *rcdu = renc->rcdu;
 	const struct rzg2l_du_device_info *info = rcdu->info;
 
 	if (renc->output != RZG2L_DU_OUTPUT_DPAD0)
@@ -132,12 +132,13 @@ int rzg2l_du_encoder_init(struct rzg2l_du_device  *rcdu,
 	dev_dbg(rcdu->dev, "initializing encoder %pOF for output %s\n",
 		enc_node, rzg2l_du_output_name(output));
 
-	renc = drmm_encoder_alloc(&rcdu->ddev, struct rzg2l_du_encoder, base,
+	renc = drmm_encoder_alloc(rcdu->ddev, struct rzg2l_du_encoder, base,
 				  &rzg2l_du_encoder_funcs, DRM_MODE_ENCODER_NONE,
 				  NULL);
 	if (IS_ERR(renc))
 		return PTR_ERR(renc);
 
+	renc->rcdu = rcdu;
 	renc->output = output;
 	drm_encoder_helper_add(&renc->base, &rzg2l_du_encoder_helper_funcs);
 
@@ -152,7 +153,7 @@ int rzg2l_du_encoder_init(struct rzg2l_du_device  *rcdu,
 	}
 
 	/* Create the connector for the chain of bridges. */
-	connector = drm_bridge_connector_init(&rcdu->ddev, &renc->base);
+	connector = drm_bridge_connector_init(rcdu->ddev, &renc->base);
 	if (IS_ERR(connector)) {
 		dev_err(rcdu->dev,
 			"failed to created connector for output %s (%ld)\n",
diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.h b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.h
index 3e430c1f6132..8b048ca508be 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.h
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.h
@@ -17,6 +17,7 @@ struct rzg2l_du_device;
 
 struct rzg2l_du_encoder {
 	struct drm_encoder base;
+	struct rzg2l_du_device *rcdu;
 	enum rzg2l_du_output output;
 };
 
diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
index 7d2a8b2cd739..8b579c79e77f 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
@@ -402,7 +402,7 @@ static int rzg2l_du_vsps_init(struct rzg2l_du_device *rcdu)
 
 int rzg2l_du_modeset_init(struct rzg2l_du_device *rcdu)
 {
-	struct drm_device *dev = &rcdu->ddev;
+	struct drm_device *dev = rcdu->ddev;
 	struct drm_encoder *encoder;
 	unsigned int num_encoders;
 	int ret;
diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c
index a18cfcb7ea16..153a488ec828 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c
@@ -77,7 +77,7 @@ struct drm_plane *rzg2l_du_vsp_get_drm_plane(struct rzg2l_du_crtc *crtc,
 	struct rzg2l_du_device *rcdu = crtc->vsp->dev;
 	struct drm_plane *plane;
 
-	drm_for_each_plane(plane, &rcdu->ddev) {
+	drm_for_each_plane(plane, rcdu->ddev) {
 		struct rzg2l_du_vsp_plane *vsp_plane = to_rzg2l_vsp_plane(plane);
 
 		if (vsp_plane->vsp == crtc->vsp &&
@@ -315,7 +315,7 @@ int rzg2l_du_vsp_init(struct rzg2l_du_vsp *vsp, struct device_node *np,
 
 	vsp->vsp = &pdev->dev;
 
-	ret = drmm_add_action_or_reset(&rcdu->ddev, rzg2l_du_vsp_cleanup, vsp);
+	ret = drmm_add_action_or_reset(rcdu->ddev, rzg2l_du_vsp_cleanup, vsp);
 	if (ret < 0)
 		return ret;
 
@@ -341,7 +341,7 @@ int rzg2l_du_vsp_init(struct rzg2l_du_vsp *vsp, struct device_node *np,
 					 : DRM_PLANE_TYPE_OVERLAY;
 		struct rzg2l_du_vsp_plane *plane;
 
-		plane = drmm_universal_plane_alloc(&rcdu->ddev, struct rzg2l_du_vsp_plane,
+		plane = drmm_universal_plane_alloc(rcdu->ddev, struct rzg2l_du_vsp_plane,
 						   plane, crtcs, &rzg2l_du_vsp_plane_funcs,
 						   rzg2l_du_vsp_formats,
 						   ARRAY_SIZE(rzg2l_du_vsp_formats),
-- 
2.54.0

