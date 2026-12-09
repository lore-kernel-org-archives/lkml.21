Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774900;
	b=td5/QGum08OiNeryqwdDfyEh7VMHTC7y5JDp1GgacE/0q73NTh9FJVRHGRL2tKLg8xpH
	 X+FYTdEJRzJmfRCFMR/ep/KJ97DjMTULgfqg+xrRW4uPBPA7JA6ByDaSd/+8jKy9SQoj2
	 5NYyeVnZnG5R1emGYISY6IGETdmMKLD8QshDrh71fkuOiaY3CM9Al8G4eTvTHNpbxGLIX
	 ttumOeY7tqzcx1M0N7r4oTZLGpQVxhulGzDR8tDWIvFsZDKOwSJJuJo9pDE50fNgWCvHg
	 G2EF12cmmoX5S1BqLKOXsa1YjExkTCT2JRWB62vB2f73mkX8feMSyNuNC2LifF6Nvtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774900;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=FLSc4wNGpd9V32av0T5pldHfUCGYYuQmr2YMDdftxxY=;
	b=3746/1Z5NIe6Jk14effMQOq8jEDGLpfo7UhCmcb3Ubq32sPoS1UCBWW0q2vLZTR9RccM
	 xTg2f385sLeTubnEPJN/lUaCzrZyALBql+iqiUEXpoF2+umt5HX/8X9izHVAnVkEdSx9t
	 iYV0u+UwMpZjxgLseGwO+bPTRMb47FTOnI8PUJPJCd6L9woYsioqDeyv2HZwX8MGl76aV
	 C+j4Qgz2b1T/+YOqFgkNFtbDhjNEDjiIofZfPBT6KGMjmcbzF+80iimlOS86MH0Qs4SMw
	 ihn8gr98RK6zaaaI7tSBJdCXW7uY8IIRzXKBFhW1kH1U/7mNqLRfBefoMmgVA1PfJ+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hp.com;
	spf=pass smtp.mailfrom=hp.com;
	dkim=pass header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=CXD53Lpk;
	arc=none smtp.remote-ip=170.10.129.162
Received: from us-smtp-delivery-162.mimecast.com (us-smtp-delivery-162.mimecast.com [170.10.129.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 710F3606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 00:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 710F3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=CXD53Lpk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hp.com; s=mimecast20250822;
	t=1796774897;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=FLSc4wNGpd9V32av0T5pldHfUCGYYuQmr2YMDdftxxY=;
	b=CXD53LpkZVrqktOFamlfmYbZ4jlJxq0PsaGeUpEvL6kxnSav1Q9d+IBWA1esFZxQPohb/p
	8JOjbPCchZd4UVK4Cu1bzgKeuQIl7Q42DHRFiV0h5/09JDoy9jT+0UD4esd2qO9b/CFZ8r
	OfzxlEtVlNJVsz+fn9jCNaQGkEFejB7wGN1kmp9zWer4/YO3FqFeGo2WaPD/W/hjOMa/Pu
	sP4nKZJ19mWxPG9rtRaSdMWQHmvT1QRu1mNWnyspCidA4xmpgAJ2khf98U7gryMQflJNd0
	JVbn68Z2acLs7uW4ryV/H7Ew9WDho20YhdMKbwlJ15c5aP8qNnMdukIWdH0zug==
X-MC-Rep: binary re single
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012023.outbound.protection.outlook.com [40.107.209.23])
 by relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-573-EcssUhxHMFCre3dhXUZagg-1; Wed,
 9 Dec 2026 00:08:14 +0000
X-MC-Unique: EcssUhxHMFCre3dhXUZagg-1
X-Mimecast-MFC-AGG-ID: EcssUhxHMFCre3dhXUZagg_1796774892
Received: from LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:408:21c::11)
 by DS2PR84MB4069.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:8:2b9::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 00:08:10 +0000
Received: from LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::7f78:4444:3882:1d01]) by LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::7f78:4444:3882:1d01%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 00:08:10 +0000
From: "Pinheiro, Endrigo" <endrigo.pinheiro@hp.com>
To: "platform-driver-x86@vger.kernel.org"
	<platform-driver-x86@vger.kernel.org>, "ilpo.jarvinen@linux.intel.com"
	<ilpo.jarvinen@linux.intel.com>
CC: "hansg@kernel.org" <hansg@kernel.org>, "Rodrigues, Filipe"
	<filipe.rodrigues@hp.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "prasanth.ksr@dell.com"
	<prasanth.ksr@dell.com>, "mpearson-lenovo@squebb.ca"
	<mpearson-lenovo@squebb.ca>, "Dell.Client.Kernel@dell.com"
	<Dell.Client.Kernel@dell.com>
Subject: [PATCH 0/3] platform/x86: hp-bioscfg: Long string values and EpSC
 evidence
Thread-Topic: [PATCH 0/3] platform/x86: hp-bioscfg: Long string values and
 EpSC evidence
Thread-Index: Ad2HcV34dkSkl4PyShutS5M9LZUW3A==
Date: Wed, 9 Dec 2026 00:08:10 +0000
Message-ID: <LV3PR84MB34770EE447383C5477AD653DF1552@LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM>
Accept-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV3PR84MB3477:EE_|DS2PR84MB4069:EE_
x-ms-office365-filtering-correlation-id: 70c89b60-4a3c-4f3b-ca3a-08df55888298
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|19092799006|376014|23010399003|366016|18002099003|38070700021|10067099003|261102123227099003|56012099006|261026130827099003|261026121527099003|261022113327099003|261026135527099003|261026140227099003|261022115727099003|261028144727099003|261022105027099003|261022075727099003|261021130227099003|261021123027099003|261021133027099003|261021135927099003|261021121427099003|261009223027099003|6133799003
x-microsoft-antispam-message-info: n0qUdY94yJ4V33G4uZyCe/JZhhiU34kj3Fduf/QMKINV3HBqWQKWKuwR9+/Th4IkR84ZOD67w5NZFlwHaQUZxKg4/SAAPXgdOVdA6/ocE8NvfGEVwqjqE7+qMxmRDe7sVnFY+Oc12Pm1cdeOGBfSVm7QBBcBj2oiGz1Z3yBDrYNPQBpmhx6iWK0L3WsZOdWe5YvRZQrsLr8l29r8lHbCvLfPidf2ibV+UtvtEWxlAbNj6UDksRQUTmAcBE4/wisBj8m6QM6zYLV8bgeIbADouACtRfmMnYjjT+nxRUoi4xdTIQYMj+lfE2BBuNXtVeN+V1cNxi/eWJG2Eibm8ggxbuMnWdCPrFTkt5khwayaiZ35Je0/3F4iB44Yww4KQcoBN9FvP1aOnPe3kfCXPFm4V2Xz0GFX1oWLjsoA0RWQSBlmJy3Qxql8LVhRUahKdr3/tVMd7OxMyrSnP4qIRGvqMdR+UlyV4kYWjjyQqZ/p6JXvbyxujPfskVT/1GtsmLoHz+hpw/ZlCO+mYoIOTALfzoEQkk8kNUpdf89Pg7F5HAhWXwJTKTyNDlRF6Q9TqQ9REYPecsPX9eBOPepGKWfEtiFRUn8WS2g8s/AvtIA4mBY4DlO7rkY/XaxXzUWLnLZvlA4EQdbOW5uYIooLpDy3tbqVCyq1Cseih85938993Lk=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(376014)(23010399003)(366016)(18002099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261026130827099003)(261026121527099003)(261022113327099003)(261026135527099003)(261026140227099003)(261022115727099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021130227099003)(261021123027099003)(261021133027099003)(261021135927099003)(261021121427099003)(261009223027099003)(6133799003);DIR:OUT;SFP:1101
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?Dv60PmIpBxUjZfRoklW0sxtro3q3TcjVl4k98VlQhmUBDAPfoXd64ZwgFrCD?=
 =?us-ascii?Q?5gI7hxaDGCwtUAK0/90AgwoTz4bZGi7qeOsONuLmA3woLXRu92OrtpB7lol0?=
 =?us-ascii?Q?Bm4NKBZycGStVLqWlhLMnCsVsI7N8yq9MfO2xHkhBF8gB9n3jLJe0NttOiOC?=
 =?us-ascii?Q?RvOMMW967aWJuc+BVLT4u3l64rUKiU30EUck4EXMyqiAYiIMfkVQKAH+ckWd?=
 =?us-ascii?Q?7rudeArHC7EbxcOFI7yRsxwpuzfaP5pgJ3ryPW9KSxIfTPBkyoni1jFS7Qs4?=
 =?us-ascii?Q?Mn9dEOh/529VBTWqCDm9WmGyzPMJ3SeDv/Zi+oEbBRYwaLqDOW6enUyMb32r?=
 =?us-ascii?Q?p7eNSIsE/wchA73SUPGUFr6vFdoT2jpPPuXBLrJj3xaQNoCTKaPIroLW9wi2?=
 =?us-ascii?Q?aTJq/zV7eMFZm0Twq4wFqcu9XUR3ojYzczOblul0oQ/dEoimQN0LA8RbAdvw?=
 =?us-ascii?Q?FHNZovSI/skSUcNFqKluovt6koYfVjlMbXGsXxMNMf1FzSMQDGikK/Yks+HV?=
 =?us-ascii?Q?gmBQJhm7sWQtgF1izDQIo28e+LcWRaeXxQ0Vf0NNt8uXc/zUzILXKbj0zwKr?=
 =?us-ascii?Q?JX7iz/7K5wLkvj4Nvbawzx7y/lLfNSVMx1KIzVaL07GU4qrNWJBIAh9wykkL?=
 =?us-ascii?Q?ePV6wJQ70DHdVHQCV2lWkLvF/KiZYekXPJaxBONiJvdG4qW6dVl0kXK5IU7O?=
 =?us-ascii?Q?BaszdaUWQ34hmyHRpFRbrEECh0HWgIq0b/gCnTMP1asqcDWf/JOeR3A3vZoq?=
 =?us-ascii?Q?znkWLkfUbUj9p4Gorqnm9x4SsXd+ZDMf3Wm6nOPy64hgyJvYHTwW4JozyAD7?=
 =?us-ascii?Q?KnPHe/Pqov5TQGB5FfJ01jZ/MhE2t1P4Vnht6tOmtWdFMYEUSkKbHOYoCQRg?=
 =?us-ascii?Q?s3AEvzLAphz6rUqF4ABbe7wtXW1cHsmLd47v9ymTzb7ChJNXEKFuE5I2yphM?=
 =?us-ascii?Q?2CJSkUH+ZmjVT8BoDVb3V7/syGyqPz1KZ+3ZtUiib1EdrjicM7G0pokdm7Od?=
 =?us-ascii?Q?+9w60WqHfQRxJdD/hT6zeC6sxAxAMcwT0L2w2c9ixIY9UUY4tTjQEdRjDl8I?=
 =?us-ascii?Q?gB0nOXXA/HaLIsNHGBGoZO3AxUN2/gqzdhs/e/d228Dbk0xXurWAPx6+gUB8?=
 =?us-ascii?Q?xTooEpu/2a8P09iwExWa5xIxAfzG4tjbH+T2ci1I4CCZG3hB/EzvaX1+JhDK?=
 =?us-ascii?Q?dYOiCObwZfs2T0jVvYovjH7ZYQk7XhMvkLIMd4Tv557ILBkEp/YrFAiEPMaX?=
 =?us-ascii?Q?+noNl/Tw9gV/wPn58RUkDUt+7zp4r7y4AYh76xjYn5WvpnOVxpsiY5iC4vMj?=
 =?us-ascii?Q?/5/3Qwy4OknrB1fZoeS/ITJ/Ihv1BcD66vyNxm4BuEV1uWAQ/HNhC2TQ9sEU?=
 =?us-ascii?Q?Xs23FXMHuY0qRIr2KB3PZod+OE4ohrEOLDkecV3Ulpz1ZQF+8peG5eZ/l1ki?=
 =?us-ascii?Q?QKEHK1XSesCp+CRkickXaQo/TvcN/6HlyEjjRsV6HjKDG4XQBbJQqQ2Fd19i?=
 =?us-ascii?Q?sSgGFcBAHP6SyBBvTzHnK5OY7uSKdFhEHC495OJoBYx7/K/9zSfOEXHFeiub?=
 =?us-ascii?Q?UeDaWBh4X3QOn6lONyQohcpIv11oJID/6vyEkqD8+gfzKJEB4ue3u32Hy+iZ?=
 =?us-ascii?Q?WqoG6yi/PexgndkTfdb2x/gvL6qJzMPCs8s6GRGT277ZCQoqT6a++vBjIVhA?=
 =?us-ascii?Q?5eQLCmDlhVkn8ZEmZNY/BRzlJdVer68QwVkAMR3gFY8n37Zu9i63Vr2HU8Gn?=
 =?us-ascii?Q?AK7oz4SX/A=3D=3D?=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: nfYCwfYMAIJLZvdCuwiOXW0PKZPg/+1f5mH3phNcKI4LNgECDi5lR16r3c/pak80mjnG/rkzoujnEsmE5PSZjiPdFSm1egir6Xn5ZBAwTzWlaj1ZijQIyQDlSUrIhc7PAAOWvHXTv7nWYU0dXtRXiMDfbf1q68j4Lv4L6Ccmg0nLSo4/11SCT/3wNMD+qLBZR9qGOvQbGulLDzKqcW2CvJIKzBLXoXNts//N/XNlR/7eeFlfx3TECNJfg355FOLLk3EcHx5OizwKFIER/D4HIMQWSVcHWYWk+3NpWFdQdDjT6lsPCwCqCDBr7z+fhguUFLwVz7XeHxBLtOtvQ89yTw==
X-OriginatorOrg: hp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 70c89b60-4a3c-4f3b-ca3a-08df55888298
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 00:08:10.4380
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ca7981a2-785a-463d-b82a-3db87dfc3ce6
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FLGTdYuMkydm4+rRbA1jASIJhHuFE+O3cKzmJ/6XglBNOwg6LqDRYE/aSDPQFhjFsmvPHyp2/9+WTn0k4vhBIg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR84MB4069
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: I29qFVC_LetENN5MOol39cTJSRq87LrF4gCpR2KQmc0_1796774892
X-Mimecast-Originator: hp.com
Content-Language: en-US
Content-Type: text/plain; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable

Hi,

We are implementing a new feature for Linux and ran into two hp-bioscfg
limitations on an HP ZBook Ultra G1a:

1. String attributes are limited to 511 characters (MAX_BUFF_SIZE 512).
   The "HP EpSC Device ID Certificate" setting (825 bytes) is truncated
   and cannot be parsed.
2. The EpSC bootlog evidence (BIOS WMI query 0x20018 with a 32-byte
   nonce) has no Linux interface, although Windows reaches it through
   WMI. The evidence format is described in the HP document at
   https://h20195.www2.hp.com/v2/GetDocument.aspx?docname=3D4AA8-5831ENW

Patch 1 stores string values up to 4096 bytes. Patch 2 adds a root-only
epsc_evidence binary attribute: write a 32-byte nonce, then read back the
645-byte evidence structure. It adds a new ABI that wraps a vendor-specific
WMI call, so I would appreciate your view on whether this is the right
interface or whether you prefer something else.

Patch 3 updates the MAINTAINERS entry for the HP BIOSCFG driver. Jorge
Lopez is no longer with HP, so Filipe Rodrigues and I are taking over
maintenance.

Tested on an HP ZBook Ultra G1a (kernel 7.0.0-14): the certificate
decodes as a valid X.509 certificate, and the evidence parses and echoes
the nonce.

Filipe Rodrigues is the author of patch 1.

Endrigo Pinheiro (2):
  platform/x86: hp-bioscfg: Add EpSC bootlog evidence interface
  MAINTAINERS: Update hp-bioscfg maintainers

Filipe Rodrigues (1):
  platform/x86: hp-bioscfg: Don't truncate string values at 511
    characters

 .../testing/sysfs-class-firmware-attributes   | 15 +++
 MAINTAINERS                                   |  3 +-
 drivers/platform/x86/hp/hp-bioscfg/Makefile   |  1 +
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  | 13 ++-
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |  9 +-
 .../x86/hp/hp-bioscfg/epsc-evidence.c         | 97 +++++++++++++++++++
 6 files changed, 133 insertions(+), 5 deletions(-)
 create mode 100644 drivers/platform/x86/hp/hp-bioscfg/epsc-evidence.c

