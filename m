Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797593544;
	b=StMQ7ExTNAYhGF07wHRN4WL/gOhbgZ74Vgvmhc5FIPJl+mylnThwEavMU2lh5uVZDjw4
	 ul98zKOr77pNIv6lHlntFLidPgXkc8USvNc1XGFoGIr7X8Yr7yRDUwSi3or+XJQb/CKNa
	 utBFA6Scf7VasBZ1umAdrJ82WCWwN7wuK5kYVrhLjUlFrV62ZXNIquGlrJmAnrlmKsOhi
	 bCXCR/6yokgZMGX5RS6YSORBXg5Q1VxzuWtFIjxswZqZmuWdeApGtj8JZcWmSnA0VkMGG
	 GkBfnCedyLbyAqWu9yw53sXvJzI/aYjS2y4PVpjtS5PsjGN1yQxeH4/ag4kRVIlgfJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593544;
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
	bh=cqVnteQiMk2AeIsDGtuuM/wxQVqwdvuVr3d8gZt7+Uo=;
	b=VFRSzZ3JmjyDA9mOy4d7kuo66GuBN7gf2XoSS39VhM/0RAKFw5CcZNCjljeRRNhRJpoG
	 9BAQheKAYLvzE+df3X5R8Vyg9sb6sLYV2bFyHhnCNyUIn1aADRIkRprOhHYLV114s5UKP
	 PBuTydEngJSZYIisLChEJs0I41DuhbV9cPyEIi+1TELibczLAQi5Z1IshKM4UooPvo74M
	 pcnTtQrG03+OpHxsMELB+U7hTZmDV41r/aR0UDSQq7Koc5Nuvdhy5YrylE9EKCFdtRdBk
	 C75GGVp0m4MxUXaAIZVEhut/CrprZISq7MwVsKkM9m88M2qXXQuAP1Zv8HGEI8TfXwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Xn74wcOV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.24
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011024.outbound.protection.outlook.com [52.101.125.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E04B4606A32F;
	Fri, 18 Dec 2026 11:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E04B4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Xn74wcOV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UcqZ0e4Vl2wAhE4Y1t3RPd9rwEHyJi6tdrapB/MxuSjfxJ8eC8c/vWEhsVGFsmLYCZl6EZj3OUFQ0hVaHP/9gSz+vecuMefpCQByate9ANGToqUlMwdnGNEy2ahGFMi/pYYl8D1Y8FIye4N027UyexhBX84uPl6agqrWPy/lZi1/193Odk/WEVxzhioB2ID5wrqg6GwvWEkfaDfTe695zZzBQb7aBWqxmpjVEnbTvnACpdO4SY7pFayW6WWHyULu6BCgpUxCdYPPhEzWUvUpfOXwZuxKEahBejQzS+NIk0tjUVUfJ9+ZxkoS23VnzbUW5XoUGNFZU7o/w5Kc0xf3Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cqVnteQiMk2AeIsDGtuuM/wxQVqwdvuVr3d8gZt7+Uo=;
 b=XC1cza91Z26RR73gQ2yq0xrzUEcFtt4m3X8bUIktwVCGCTVoL03FwmUk6Vhwb38bkRVgxwd6ES+Uc/frj549PE3CyJXAZMFZnHSCqD3yPuFlWN3KuKyJ4LXEJjcj42SBNQEsLg+mAlMSuQJVZckZ1Fznq507kpLG4qjcDfVYn884fQ71hRUQxOVvvfwsA36g8HwDtDIAOY9ynmCwtYQgnHxZVElO30pYc2oR2PcXd7O0UzquZDa0T87/ul6JM+VlW2xWlBykDUp/J0J6oEogCV1fV9bCTHEBLerNPZpeUqJSZqBLKIhEHZtUs3ZgJA4DKbeIN2WxtgQ/cMjXOLL6jQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cqVnteQiMk2AeIsDGtuuM/wxQVqwdvuVr3d8gZt7+Uo=;
 b=Xn74wcOV/OuPe82LpBB8rdqODkskxv/keWkgELbBtYSgx1E7vFhhBAayzQTumuTaC91vvPXa94TUX3GMJmRJH554hQkUx9oBtUTEaj9+zzpE0kqE37tFv+GtkVGxYwoDSfxP/XgBBwiSw5wsvchg/5ZtD2FS1PKuRtOyxId7dr4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TY4PR01MB14449.jpnprd01.prod.outlook.com
 (2603:1096:405:235::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 11:32:21 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:32:21 +0000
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
Subject: [PATCH v11 08/13] drm: renesas: rz-du: Share the encoder of an output driven by several DUs
Date: Fri, 18 Dec 2026 12:30:22 +0100
Message-ID: <aea4e0a9e4672c7f123b3cf5c3b41fcff2333545.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: 2d9c76e8-090b-459d-ff07-08df5cfa949c
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|52116014|7416014|1800799024|376014|38350700014|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261022075727099003|261009223027099003|5023799004|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	mM7m9XrxVlDdA3xP37Q+CjqMgGDy0M/TwQ+IkFumB6qc0ONpQLANfl4aV24DeKgcwR7uNtsDsp3W3iYeA3Jb33EfeszEQeRF8VygGY9JfPzEFzBnXfkEvBK5+AmEeUfrdwf4rREd9cm7iF4q1DPh/dEmPItS/FFhCqQJpY5/EiUJdo94EdBQqcefYnHbUfE//cjxeanuCbEK4BXGOgQnQUuzwz35QUwWs0q3jEn8RDoP9F4pBzo4NV1uNUrj0T82WNJYKoWKbBx5/XZyRvBvzRMnUFsz04goKJHBvaNYExtcl2S1GfzctoiMwPEB2fQNuBrdu8KhPYRx1tSKQiVkzuxZwBprjM139ydoxGgbndQN1Ko7MSi2eEnB5wzLBWqnHZ6a1bLTYh11N5OEFvkDBfXTd6bGt9oRiVVU71xT416AAuKHT1zFx0aIJCdp2YwbPq0EIkSC020fzlr7EMLLwGtMdJ7a5MtvXfAR1jfOYC5Hfh/4fNAfG31YHw8iu6ECEDF3uPnvdZOCKDzxSf4aDv9oG8Ws2+MGRfcDIHr+dZcBfbPsfIlnpkcLpOlUujYSzUtLXKaawFt6wsRvgcxT3H1GRzvsw+zpb15z9EYeEtM+UM5oiFV2W5fzH9N4y60niWJId0PFdmTrGSydsE9uwFD7xsfXBPxkMKk1k6fnBHoaWSIpaW2reGR8m+aI4GeMpbO/YlvEmqghwBZ9E6V799p/7RGKQh3Ohn/CSBqN9SU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(52116014)(7416014)(1800799024)(376014)(38350700014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261022075727099003)(261009223027099003)(5023799004)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HdHX5q63jyziG2VFdzwsYUf1owzVhSGzexuZXWDcOWpgVs+YTY/MhaPnLdPV?=
 =?us-ascii?Q?gaMvnV2ovhk8U0hIy5EUsWZXHEAPAKjNcno+LInXxYZfB7tRkPK4ZyV7yDTY?=
 =?us-ascii?Q?lwEbKzqRLpBb4R0QZmXEbv5lYKQyQ3U+u3Qd64d5etInFfLhTNwD9oas6dMP?=
 =?us-ascii?Q?HRpCdnE6Ii3U3dzifXuXd/PRpkPNOf+YAfKIGNrNjw6YA4gjvz9r76uAjuB8?=
 =?us-ascii?Q?ByS06Ri54ywwPT3zuAkPuvw5h7a7ZFtkghbKvGKYh8j43PO2GwORvBmp3O4k?=
 =?us-ascii?Q?pLuKksSvwP7PN1NOTYpWBtf0FzwNROTOdwyAeY2WmoG+j0UkaAhJRv4KzsKY?=
 =?us-ascii?Q?aV2/4YmwSyor2dbLU3gh7MsXM6fMNU27I3bAdJ/6UiXlu0OVtkxo7yhxmcax?=
 =?us-ascii?Q?tsSESL+Clj7C+ccdn7KHVyTgeF1Jlq4jwUKG4gCp8mfKGIiVS0TnmhRDm/Us?=
 =?us-ascii?Q?SP5F0a+h5QBXNhm007OyjcZZ5MUJjUifPyDBjtyENGWpmGuYeP2SuNqP6B6W?=
 =?us-ascii?Q?HbnvOQOCiWxmOf+LeIRBkZzgHZ4kjlL04ul4ElOpdWwir+nECkmCu2WGAjN8?=
 =?us-ascii?Q?nsjEh/qzuJKJ7llX8522F5oCbLgO1rqA6yzfPCbkuL95NPGGf6wnygGzwZNS?=
 =?us-ascii?Q?ne0JZ5zcf0N6dEgglhh2bgLAnzwrSNq6gau/l1CpgjCbXAQcOFpAXRidQBkw?=
 =?us-ascii?Q?CtW8t9uOm1hpuN/wBE2xJ3QvUFnrWxOW3/kiDuTrtsdOJtdYqPO/JVSKoHfo?=
 =?us-ascii?Q?GInpSNRzwCY8wxSIcNtgMsDTdjjHG59SOvEgsfbI2W0KBkjMI+xwN6u9h2rh?=
 =?us-ascii?Q?rUlC3ezQB9YDmnY1qToduIXXnRXOXDArtYYPszN3v6U4i2lH6/+zrxSr4LJ+?=
 =?us-ascii?Q?K4M1qStC1RXfCK2eNtuXGTIpbaA5ZF5CBO856tOKcVqIdsHBSvQ8Ww2YZEhq?=
 =?us-ascii?Q?HhYLRr3m9jkmrpVha0fPo2dsFTlQXEA6ZqIA3M6Xvw7Ueaq0Zn429ldIlRoX?=
 =?us-ascii?Q?pK8+/us0d/ELI8vhIOMQ+Le9WoWi/Ioha2hseYe5d2Gld+/tdaLobZjHzG2e?=
 =?us-ascii?Q?oUARG/TecmVQ1xTQyApVy7GhO98kBI2gQ8f/jRiereJRT3DFMhcTf1/TG8Ve?=
 =?us-ascii?Q?1Zna9yCUXJXDYPcwztXX00HU+FDvemeJrJnvi1xKz9IvlMDAocGcN/13DQRY?=
 =?us-ascii?Q?Y/te6v9JFqfEDam338pAGIOWFsCysqAcxgu+CqaD7MvYik2rf580R27RSWa0?=
 =?us-ascii?Q?P8o7IeeWSQXfBrg0RBBYcr8db3DWsFKlfOfzjlpS0uY1d/7DyY33bgu95aiq?=
 =?us-ascii?Q?reNdkk+OMWF/jLDiNI83Xd4DoVzNY4vS/Jiz9tKAIgsyhoWRX26jDAVkRfcm?=
 =?us-ascii?Q?SGo9PKeFBD9eq6j4by+BUtCYQHcd4RwdXrnzjWhz/gXFk6zQ38GunvxNcXgC?=
 =?us-ascii?Q?T63GiCujbNnA+GIUeVBtp2Ne6GuN4JbZR9zHluxvwLEsVFThWZh0dggGfHr0?=
 =?us-ascii?Q?V9sFaN8J7Pd6ZEoV5nAWAKSCi6UVabgGwPxHccHBmCIN4FVirkzkmWWdCRKc?=
 =?us-ascii?Q?p+D0CXhS+IcijKnYp2+fooJ9KUfw276a7zfEiQkkUjcvqicYS3Zh27ULorzt?=
 =?us-ascii?Q?FNt7kxWV7c8cGgH5DM6gDk6t7T90sFnhnvEBOQalsPmuqqzWgv5rNvGDx5Yp?=
 =?us-ascii?Q?JIND5j7Y+DsYInNXB1F8F/RHaBHL7N12jAlW+NHmHQguT2Q7iwQx6eF7ufUw?=
 =?us-ascii?Q?zpUEr1rJuLleqbSfrXK1x4rRVeY2RSvSBCXN8EyhY8PSS7UPW4Mn?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d9c76e8-090b-459d-ff07-08df5cfa949c
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:32:21.7685
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +BIR52OO5+gPfXWhbmYsuP+YyvtBxk6RYkz9pAnugoeGIDhRExR8X74pNQeicb7Fv6mbKhoC1BgQF7C8DsnZ07fi2Lr8707Oplydbx0SiNQbzkws/OTTDXcHFwPD+9lX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB14449

On a SoC with several DU instances an output can be reachable from more
than one of them, but a drm_bridge can only be attached to one encoder.

In preparation for supporting RZ/G3E, where the DSI and the LVDS channel
1 are reachable from both instances, let the first instance create the
encoder and the others add their CRTC to its possible_crtcs mask, which
rzg2l_du_modeset_init_finish() then extends rather than overwrites.

Without this the second drm_bridge_attach() fails with -EBUSY, leaving
behind the encoder allocated just before it.

SoCs with a single instance are unaffected, as no encoder is ever
already attached.

Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
v10->v11:
 - Improved comment, documenting that bridge->dev and bridge->encoder
   stay valid until the DRM device is released.
 - Use rcdu->index instead of renc->dev->index.

v9->v10:
 - No changes.

v8->v9:
 - New patch

 drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c | 14 ++++++++++++++
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c     |  2 +-
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
index 9bbeea9403d2..e147db784785 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
@@ -129,6 +129,20 @@ int rzg2l_du_encoder_init(struct rzg2l_du_device  *rcdu,
 			return -EPROBE_DEFER;
 	}
 
+	/*
+	 * A bridge can only be attached to one encoder. If another DU instance
+	 * has already attached it, add this instance's CRTC to that encoder and
+	 * reuse its connector. bridge->dev and bridge->encoder are set by
+	 * drm_bridge_attach() and stay valid until the DRM device is released.
+	 */
+	if (bridge->dev == rcdu->ddev && bridge->encoder) {
+		const struct rzg2l_du_output_routing *route =
+			&rcdu->info->routes[output];
+
+		bridge->encoder->possible_crtcs |= route->possible_outputs << rcdu->index;
+		return 0;
+	}
+
 	dev_dbg(rcdu->dev, "initializing encoder %pOF for output %s\n",
 		enc_node, rzg2l_du_output_name(output));
 
diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
index ab99c17edf58..ec2b7eb6d3c0 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
@@ -481,7 +481,7 @@ int rzg2l_du_modeset_init_finish(struct drm_device *dev)
 		const struct rzg2l_du_output_routing *route =
 			&rcdu->info->routes[renc->output];
 
-		encoder->possible_crtcs = route->possible_outputs << rcdu->index;
+		encoder->possible_crtcs |= route->possible_outputs << rcdu->index;
 		encoder->possible_clones = (1 << num_encoders) - 1;
 	}
 
-- 
2.54.0

