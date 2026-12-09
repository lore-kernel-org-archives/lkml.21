Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.70.12
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796833034;
	b=fEuEHTosF+cDYsiU/O5LmiS2/SIvEu7LXE3wuNKhSzqKAAsT+UY9gQxuTnnUUwTzZ9up
	 VjbLUhMVgFMfqwQdc6rdMui0P6FAr0yb9z5MRhRllsi5FO8ZD8JfWtfxn8XtR/R9ro1iT
	 A9CTiyacabzn0cBbtJHP+rA3C+3YzoKZywzkuiqOKmTeb+QH7A4H9CEyB/JYH3RgSbbAj
	 c9Bclkl+rPaeqSj4UdE1KTBwiqZ7OACRPzQ57BglyE4gA5c1Kr7qMEv3FnPcAjsi7T0kH
	 Lpx7B0sZQfrp2cyqp8jh0BS6Wto4KyIWdYBxZU/OdT/mHjrATQlPCGb+qvR81s5AZUQ==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833034;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 DKIM-Signature:Authentication-Results-Original:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 x-checkrecipientrouted:NoDisclaimer:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=34Vl8kcMFr2m8PNWaMSMyNAhdDjF0bh42WrroaK83Ug=;
	b=UacUY+7COqqrdRmlUF4oYaoWefEFP6Q+vNhnAO+Oe+5u/h1Q4jgfJHO3qZR9hzUsvVkP
	 ETAZflGGPuTXYDXdmc5K7QaULBzVFpBxPelz+9+8O4T6Iq5PDz/FJMK5eL6dJwj7T7B0Z
	 o9koNiyL8x99mAdmDGvTt0pxiMbpjJA+NpL4+lkG1ZpvXpicm9yx0MPJFA6+46J38OpxA
	 8AHKlR9lshDfkos61fFVrG6rU6mceJbTm7MCIsXC1vGGFJuuI2gK0+qOAksm7wnd6/+TG
	 QwfE0mruLvveFkCpNfi15VSYWs25VrwfXVmxaVJgShE53DlpgSl6dMbcbAU2Z4P88lw==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=gFSyLuQa;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=gFSyLuQa;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.70.12
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011012.outbound.protection.outlook.com [52.101.70.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6243A606A335
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6243A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=gFSyLuQa;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=gFSyLuQa
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=tkVZLQmuG/WO8aPmJa8FB0qkXBK4T2MDMWv3UfBQ8dNJldJpin7YuHK0Y8mZCAPJFRnZXnTi0Ifl9IwNevp5ZeCSk/lNWBvLKq6H4iyPjtSDjR+ap5laPZPFhRixcQS4Vrdx9Cudpr9eTthz0kVVGF9rHBulKOHjkhQqxAwku4Uxfq8ee33bfaAVLjXFugY+Vk3F/ALPLAxwbzj8ygXVX9xDk9Cq/i/XT0RBWPDvB/tcwcWUEJQ22RT4+glLWFNLdrwkxLxc339vsp3AcEX7dLkbrD6sXlcgf01woc44YQZc3BzcpqHtjGEe+uSqKABdIZemTKc4em8BES/c1gx2eQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=34Vl8kcMFr2m8PNWaMSMyNAhdDjF0bh42WrroaK83Ug=;
 b=XY6ig2TvLfcjgN6uQjz5uaA6vC8HQVI3HgzdiAQ8X2Qmy2ellRyukyD81RmKjl9Uz0NHetOXLySob/o734PPx8CcDPx5z+5TdKddB8iFftJNhNkpuyzKDoc0+W9eOMMqgVG3VD/ck1E5NEEe1XGLtpeexRlgHoiwqA7Ca2L7M43m2aKJuummLJRW+vxZH/VUQLiH/7xlkIJN5s+7IZElBw/OAFut78zRaxl9YgrxWoLOpWU2GmPJbh9cfl/ADFko5s9M6WiSVk5zKnuWHTZwo3RGNfE9Au2JCVHaNOyL4CQaXbwGjezNVcdGRc3RD1Ih3+ct7Z9E4p5z1HXnkV5Ffg==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=34Vl8kcMFr2m8PNWaMSMyNAhdDjF0bh42WrroaK83Ug=;
 b=gFSyLuQatVRI0Isdw861Sc25Hdc1/1vYcIy1Htd30xpcmoqDRDFLFo/WuJWI+KJdxiOMdSoPpF7mth+N7K/LmSzy34k4b+CuVaACCrkKZFR2cjQ0ntNz6E7QkCgUwawwAPs4mz9g2tCRs4RprvJ5DPCFUM221wWkCKKk+Sh27Xo=
Received: from PA7P264CA0151.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:36c::19)
 by AM8PR08MB6563.eurprd08.prod.outlook.com (2603:10a6:20b:315::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 16:17:04 +0000
Received: from MI3PEPF00008485.eurprd02.prod.outlook.com
 (2603:10a6:102:36c:cafe::7f) by PA7P264CA0151.outlook.office365.com
 (2603:10a6:102:36c::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:17:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF00008485.mail.protection.outlook.com (10.167.240.132) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 16:17:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uLh77PBX2ov/auPgekRRWPulNH1xNXNh8DIFJkbGmGXappUWmp3+LMsYABIB9RR64shPSG8ZB4r/85msCzQ4/irQtx02KiXox3nXelN6muwgC7JOCJyu+GE1deE2fGnIoE+jZAZmNFiKkhP3yJUR456++KSv2fvuS4JY5NrmcSVjqKs1letePbHpRE/leHVbmhZGwBVpQdXjuPMP9+isG2IRKhicV1pxRSzD8+3TBeUuB6oXCXaZUMaQQmgQdLTktJLzSeo127jYzs/vtdizolh/lBAEiiMteV6kmv8WAHtfVp5syxcq3MeMAy9bUuW/Ve3NJouXvUlLaI3edrN65Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=34Vl8kcMFr2m8PNWaMSMyNAhdDjF0bh42WrroaK83Ug=;
 b=CQ30fCmscFUE0rVDI8qJHK6sl1+aH/i+F+WiAcEmTm8YSBKruhCnE7jLYdD3UPTngR+kLdqZvzB4vlqAzgEpTPnm8PZbN6zmz5jS5S05PVaUgGkJiOs8WeX4Qw8l5t+TNz2+vgg9/R9ch9Hm0eYzDEdfkGPCyt1FoT2JGB47/Q/CWs14CT2NCgpgXuutfhVjdL/2XjWKlZnhw/CE9+JIr6pWfw55K2fkT+TrH+L3xKNv0dVpVLXKWI3uialGDTm93+kQZrLqIuJN6RLlAn7hO4pUwFzMOrw/4uhkdNglDqqnog6o5TycyO1cDblVeuyha+/f+XXLoecusupOj4uSdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=34Vl8kcMFr2m8PNWaMSMyNAhdDjF0bh42WrroaK83Ug=;
 b=gFSyLuQatVRI0Isdw861Sc25Hdc1/1vYcIy1Htd30xpcmoqDRDFLFo/WuJWI+KJdxiOMdSoPpF7mth+N7K/LmSzy34k4b+CuVaACCrkKZFR2cjQ0ntNz6E7QkCgUwawwAPs4mz9g2tCRs4RprvJ5DPCFUM221wWkCKKk+Sh27Xo=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16) by AS8PR08MB9095.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 9 Dec 2026 16:16:30 +0000
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2]) by MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 16:16:30 +0000
From: Karunika Choo <karunika.choo@arm.com>
To: dri-devel@lists.freedesktop.org
Cc: nd@arm.com,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	Liviu Dudau <liviu.dudau@arm.com>,
	linux-kernel@vger.kernel.org,
	Akash Goel <akash.goel@arm.com>,
	Lukas Zapolskas <lukas.zapolskas@arm.com>,
	Chris Diamand <chris.diamand@arm.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Subject: [PATCH v3 12/17] drm/panthor: Synchronize HW component PM transitions
Date: Wed,  9 Dec 2026 16:15:04 +0000
Message-ID: <20261209161518.3540772-13-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209161518.3540772-1-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P123CA0627.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:294::15) To MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic:
	MIWPR08MB568805:EE_|AS8PR08MB9095:EE_|MI3PEPF00008485:EE_|AM8PR08MB6563:EE_
client-request-id: a785fb55-1ba2-412f-ade5-789321083696
request-id: 2088ae7f-c03b-4f37-93a8-08df560fc88d
X-MS-Office365-Filtering-Correlation-Id: 16c40c6f-c633-4a9c-4da8-08df560fdcaa
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|56012099006|11063799006|18002099003|22082099003|261026140227099003|10067099003|261022105027099003|261028144727099003|261026121527099003|261021121427099003|261009223027099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info-Original:
 +kNiZgJgklPAkFBNfEpvcP3uXQ44Po0/Cd4bIhpYFpwfUgpdl2Evon6wnmPAgcLF+UW8Q43sEbyH5YwCfPsQqmeFBy/eZ8t2Dc/SUefxAcHuC2UJgrfGBFqwZZGlsj5sZs617UMtbc6D96ht7NRjM3zTLfQ3jG7jzNxvYmx7XhRK77DMZaJQPElVduLssSHjQPAsHbdSZpPWuZFM9YVDobRnGdo685/nTbnyYkz+I73Yhjwl1PPx1z3cB5dqV4IA0TADEGV3yPQZGk7siyONLNZfYrnQTPyzqiAHEduaNio7TKzp6BBd3mZI7XrCsRbB4TaZiC71D6HWm4A+IGozkAnCExu6kIkFUiJ7M3HBuGxKVsxpMQClt4UzGQtMBNI1Xx30yqmcE8HehfzC1TEon0RRsaSqxntTH+fNuAXy/q81L1Q4L8+efM1XqKa2BR4QQhfLr+Xm0RgBZJEz7S4YPof7mRrjor27vcUQpU9/a3NCoKwujH8FEmgR19FqUCjlf9IQlBUZwa78TUCsuALgi4UCz3bmDkGQLI6jiscqxPW6cSAuzvQRyEqmH3dZh5pcaLfjHlRZm1yO2k/D6q9JxexBXEw/vwaVSulc1VmhVQanHGVhPf4qAlqgF+GNrKgDjRzgK3iZgpRJdTa3+Ia0m4dIyV+yFO+eCfHycfFOFXs=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261026140227099003)(10067099003)(261022105027099003)(261028144727099003)(261026121527099003)(261021121427099003)(261009223027099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-Exchange-RoutingPolicyChecked:
 Z2iu5mdiqEr247YhwuThLM3cdQ/42TwXdGxo4Ixxily4hXC6ZkeJyYiJqM5Ys8E3xIJQDOER7CPz5lKNhR3WlGQ5fLkpkUyE/Y6KqsN+pPxvVZXkL/vXlQHTc5Ac9qGBj9cE8LYO6UBrVnscuYCAG6TPsGctAH3QIhpHe0JNvZH+ALh1xLHcFu6pFe6t2aZjZ4KOQtU3jn+oFUsDdmwaD9JYbIQqrbeaYwaRTMkW83ZY7BbA18bH7Akkv5T7+TxfwTGdNdJYuv8rh8y4oS7q5aoNeJR2MrG6RaS7ZSEAuq9B808YThS9rWTg9V0nKVLDrtTAlHMQJ5MJHamcWSNPcg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB9095
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MI3PEPF00008485.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	2088ae7f-c03b-4f37-93a8-08df560fc88d
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|14060799003|35042699022|82310400026|22082099003|18002099003|10067099003|56012099006|261028144727099003|261021121427099003|261026121527099003|261022105027099003|261021123027099003|261026140227099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	fY3ygFS+ldFCza0Vh7r+i1XlAUBHiM/DslqZfn5j1HZkbX3OyqYd94JsZ1zZfiPU8RKhoD1+IL5UDp1d2T7Jt4ZndIN41/U/nX9O1P7W9oSr58X2+srfFCUNSmBqHccC4jqnCJ84p5Jd+FSOUjEpt+MGn/rYIWlexvtTTx2n+ewIde25vDyT6rrGqqkt4/3h1CPup+RCm/rbcpCqvTdbmsf2UKv4z1MUksc77Ffg2TOpWgKo6fxGqoojeBf5GXu+K53cW84OMjROpf4qAtY7lmWQI6CyASaW2S9N1QIRpG+XOBhDlyr2bmMQLK+WLLzNsE57gkPPcqGQnlMBCk2kQGnzjB6ktQ3YgHBPeUFvOEp5s3yBe+vBk+nUJFcIfxyBmXE4Sq/G39k7i8JQm03I+SKveTf5nz2XtdEpISPTrvnXZLeueCMQak2+O+DE1q/SIZYkzirNJc2kYUxd5+tArpEGE+SJJwiHrfbdjDZX1z+RTmVpw4oq67JMm0tNDYneLhIxMtSb69FlxSI/TAimeVGGuZ/qzTeLk53TAKMj/HoyGM+VDQztPROf+Y0A6axkb1mvvEUYK/PSnRFHozaQ+djTqq5hSYgMVoyUERgdJjVWhSGOE3bgtpoSgoUADFcQdn2bt3VLO45a0tkus5sVrGJ2mmBnz4I1QJumcoRdSua8pDUBLFTTkKHHLjItOIP+KfNq/7I8mY1jzLOCDBgBsA==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(14060799003)(35042699022)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261021121427099003)(261026121527099003)(261022105027099003)(261021123027099003)(261026140227099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	JZRmoATOPnbw3gc7ZfDqIfmRDrYvhZkMKiP4G7j5T/an2DYgIT5lkqpJiZUYprJzb0uEhIuplUpImsxb0tk34mWGzyxPABKxCYAalyhaIImslx2ElheB9FMOVMHSXEyWsBgsxgG4TFcbPQ3xmPmDDKcSXbcAAD0PvKyaNBSDczaVf2UMmgUuYYn6sShiU3EOB0oWi2+238V+RbVPRvBdbN+IxyCa54xaBypY9EAIByR1SwZxgeEQuxfkwbX30pWKFArSfMoQOdUzhlvg4ErZFcTR04pkfa0xbVvqVTpnLIDCeFOMvgD2Efql3NLY2lPtuHBGWAsqrd3/kaQqK9FOOgAKM59txtG0ZezQLnggHA1NKyF4ptrpDCMsXHXx0bm7j8VvOPA83WO0nSQV2hWm0n1thKSuf5QRRUa8Tr9IbbKmimwQ3wBZfyJk34485jFU
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:17:03.4855
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 16c40c6f-c633-4a9c-4da8-08df560fdcaa
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008485.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR08MB6563

Split hardware component suspend/resume from the top-level device PM
path and protect those transitions with a dedicated mutex and state
flag.

This lets access-window arbitration suspend or resume GPU components
while runtime PM state remains controlled by the outer PM path.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
 drivers/gpu/drm/panthor/panthor_device.c | 50 +++++++++++++++++++++---
 drivers/gpu/drm/panthor/panthor_device.h |  9 +++++
 2 files changed, 53 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_device.c b/drivers/gpu/drm/panthor/panthor_device.c
index 98c0dd3ce7bcb..2ccd8ad6318d1 100644
--- a/drivers/gpu/drm/panthor/panthor_device.c
+++ b/drivers/gpu/drm/panthor/panthor_device.c
@@ -179,6 +179,10 @@ int panthor_device_init(struct panthor_device *ptdev)
 	if (ret)
 		return ret;
 
+	ret = drmm_mutex_init(&ptdev->base, &ptdev->pm.hw_component_lock);
+	if (ret)
+		return ret;
+
 	ret = drmm_mutex_init(&ptdev->base, &ptdev->pm.mmio_lock);
 	if (ret)
 		return ret;
@@ -293,6 +297,9 @@ int panthor_device_init(struct panthor_device *ptdev)
 	if (ret)
 		goto err_unplug_mmu;
 
+	atomic_set(&ptdev->pm.hw_component_state,
+		   PANTHOR_DEVICE_PM_STATE_ACTIVE);
+
 	ret = panthor_sched_init(ptdev);
 	if (ret)
 		goto err_unplug_fw;
@@ -484,21 +491,55 @@ int panthor_device_mmap_io(struct panthor_device *ptdev, struct vm_area_struct *
 	return 0;
 }
 
-static int panthor_device_resume_hw_components(struct panthor_device *ptdev)
+int panthor_device_suspend_hw_components(struct panthor_device *ptdev)
+{
+	guard(mutex)(&ptdev->pm.hw_component_lock);
+
+	if (atomic_read(&ptdev->pm.hw_component_state) ==
+	    PANTHOR_DEVICE_PM_STATE_SUSPENDED)
+		return 0;
+
+	if (!pm_runtime_suspended(ptdev->base.dev)) {
+		panthor_fw_suspend(ptdev);
+		panthor_mmu_suspend(ptdev);
+		panthor_gpu_suspend(ptdev);
+		panthor_pwr_suspend(ptdev);
+	}
+
+	atomic_set(&ptdev->pm.hw_component_state,
+		   PANTHOR_DEVICE_PM_STATE_SUSPENDED);
+
+	return 0;
+}
+
+int panthor_device_resume_hw_components(struct panthor_device *ptdev)
 {
 	int ret;
 
+	guard(mutex)(&ptdev->pm.hw_component_lock);
+
+	if (atomic_read(&ptdev->pm.hw_component_state) ==
+	    PANTHOR_DEVICE_PM_STATE_ACTIVE)
+		return 0;
+
 	panthor_pwr_resume(ptdev);
 	panthor_gpu_resume(ptdev);
 	panthor_mmu_resume(ptdev);
 
 	ret = panthor_fw_resume(ptdev);
-	if (!ret)
+	if (!ret) {
+		atomic_set(&ptdev->pm.hw_component_state,
+			   PANTHOR_DEVICE_PM_STATE_ACTIVE);
 		return 0;
+	}
 
 	panthor_mmu_suspend(ptdev);
 	panthor_gpu_suspend(ptdev);
 	panthor_pwr_suspend(ptdev);
+
+	atomic_set(&ptdev->pm.hw_component_state,
+		   PANTHOR_DEVICE_PM_STATE_SUSPENDED);
+
 	return ret;
 }
 
@@ -609,10 +650,7 @@ int panthor_device_suspend(struct device *dev)
 		 * The end of the reset will happen in the resume path though.
 		 */
 		panthor_sched_suspend(ptdev);
-		panthor_fw_suspend(ptdev);
-		panthor_mmu_suspend(ptdev);
-		panthor_gpu_suspend(ptdev);
-		panthor_pwr_suspend(ptdev);
+		panthor_device_suspend_hw_components(ptdev);
 		drm_dev_exit(cookie);
 	}
 
diff --git a/drivers/gpu/drm/panthor/panthor_device.h b/drivers/gpu/drm/panthor/panthor_device.h
index 87c83e9d2bf48..25e43117a9780 100644
--- a/drivers/gpu/drm/panthor/panthor_device.h
+++ b/drivers/gpu/drm/panthor/panthor_device.h
@@ -356,6 +356,12 @@ struct panthor_device {
 
 		/** @recovery_needed: True when a resume attempt failed. */
 		atomic_t recovery_needed;
+
+		/** @hw_component_lock: Lock protects HW component PM state transitions */
+		struct mutex hw_component_lock;
+
+		/** @hw_component_state: HW component PM state */
+		atomic_t hw_component_state;
 	} pm;
 
 	/** @profile_mask: User-set profiling flags for job accounting. */
@@ -445,6 +451,9 @@ int panthor_device_mmap_io(struct panthor_device *ptdev,
 int panthor_device_resume(struct device *dev);
 int panthor_device_suspend(struct device *dev);
 
+int panthor_device_suspend_hw_components(struct panthor_device *ptdev);
+int panthor_device_resume_hw_components(struct panthor_device *ptdev);
+
 static inline int panthor_device_resume_and_get(struct panthor_device *ptdev)
 {
 	int ret = pm_runtime_resume_and_get(ptdev->base.dev);
-- 
2.43.0

