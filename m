Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797559024;
	b=mLHP1wrStJDsremSVA6wpnbcb+iQZrSLoLuCsPlXiycK/0CMSqqW0YQHPIRklGa6KW3k
	 vj/8nDZGh3zyO/7fd7FG/0qbNL0lAsL/A8zpaPheFT7/zzcEibxFvsJ5gm7iolmF8UZvq
	 U2sGLpbKL2bEv6NIT0TTSJVKvvYAFmHpbSDaDgTW6m4FMWPv7A+ro1txHdSqmsoZwIuI5
	 A1mdU+lrA1RnO6msWV6U6jscrrsUcYbYrwkwBy66aOo5mVrJZFiqMg8FZaZOab+mK6NtE
	 jrcbfqVMkC0OJn/vO1nPeFbUdjp4aUUTMzVNehsSzwZ1FunHU5vE7mD62QKAmtOsUDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559024;
	h=DMARC-Filter:Received:Received:From:To:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=vT45y0H5bEsUWXsEVxN197Og3+8GXAVr5LEY2G8lVN0=;
	b=PJLlZ4+aQyakQx7+9jkhNV4LWUdpXhFgZQqkHUsYBUmXBhPjieP5QUAPYenXVbYtPaj6
	 pHjLgDi5ofEolddPVc46K5eptZWdka3MUEOX/RhNP12uUIqgfo+IMF/F6j/v7PnFea7x/
	 xz8DbS73+sUw7dPt+YKX4YVuQF5+1ClhbJElmbLvxAakyUwTgkLrsale2TmLo32nwZMBQ
	 x/VBW6MGLV4NFD1XqwjkwiH0qtAEMm9MpgX/C6YRDFbffMgP/Sr8CyyBDHzqLOMLbqTAI
	 FsPmSmfEjRgpUlv7oqCHr+OdnPGB4RGu+08nvI8TZthlPRSMy+3iWhYHGUYWOtXSKeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=lecomputing.com;
	spf=pass smtp.mailfrom=lecomputing.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.139
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2139.outbound.protection.partner.outlook.cn [139.219.17.139])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7888F606A69A
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7888F606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lecomputing.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lecomputing.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Z5JmZCk6OYHP/zK0yU/9Ffazzv3vn/phXaxYt42laac9nWxKqjg3Tg9jBW8SlDp37tGEa3TX1UqtK77bhPVzvvHQk1dm5Nbyfr+FbyHzqn1o1Pjs1Iy0Z3mYWmG4lUCTLmgOcDfDd2nkljvIS/gteMkQXGef20tMiLm7VBJtNDIbG+kdh8NdWPvOtPboQYP2r0VMKPOElvtpCFhoNpM9ZjutcP2cLDv6zf2xel5BZZQJSVY814GQvVEla0JeWgPBipfyHbTP5q65UWZ5W44Bc9vxCC8TmS4i5sbcR1oWVzZTeyNY65ob0qYTIvAr6Oh7d11586TTfmIkssdvKya87A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vT45y0H5bEsUWXsEVxN197Og3+8GXAVr5LEY2G8lVN0=;
 b=Lx8F6Pq3dHocUQ6PDkRnzybhQgPE7fY3YVeOxymVY1LSCapfWa5up5b0sJ5yuV5yB1QY6PkTbF94SO2M05x0cwc4CA37iTIeAluMmo2C/LICZjhrM++4ArXSbOROaHtoJV2iKklY/HllKTaEkejDzgzK95RnWd7gRN8NDtTwvDFIAieAfeymjxgB9h+2rvfM7PX5atMEJMDWLw2Jae99Eiym/3nfGTEF1cznuVrFoapNOlTSw67y67ucrgVu9YL6tjIH/YN6DACtq02J70kNhgGWaqwrI5p3HJRUgHHknbBYw093T5ciy8IBHNjJ7V5eucxyEQpPHDtsLRyLnMIDUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=lecomputing.com; dmarc=pass action=none
 header.from=lecomputing.com; dkim=pass header.d=lecomputing.com; arc=none
Received: from ZQ0PR01MB1175.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:1c::9) by ZQ0PR01MB1000.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:c::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.6; Fri, 18 Dec
 2026 01:56:41 +0000
Received: from ZQ0PR01MB1175.CHNPR01.prod.partner.outlook.cn
 ([fe80::a8fc:7819:c4:ff9]) by ZQ0PR01MB1175.CHNPR01.prod.partner.outlook.cn
 ([fe80::a8fc:7819:c4:ff9%5]) with mapi id 15.21.0688.018; Fri, 18 Dec 2026
 01:56:41 +0000
From: Tim Tang <tim_tang@lecomputing.com>
To: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] gpio: dwapb: Use chained IRQs for ACPI devices with several
 interrupts
Thread-Topic: [PATCH] gpio: dwapb: Use chained IRQs for ACPI devices with
 several interrupts
Thread-Index: Ad2OkwO57i7gSchdQX6TgfOF96CgYg==
Date: Fri, 18 Dec 2026 01:56:41 +0000
Message-ID:
 <ZQ0PR01MB11755D358817BA3091E69F70FF5C2@ZQ0PR01MB1175.CHNPR01.prod.partner.outlook.cn>
Accept-Language: en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=lecomputing.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: ZQ0PR01MB1175:EE_|ZQ0PR01MB1000:EE_
x-ms-office365-filtering-correlation-id: f7885c56-f393-4e54-0a03-08df5caa2905
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|38070700021|10067099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261028144727099003|261026140227099003|261102123227099003|261026121527099003|56012099006|3023799007;
x-microsoft-antispam-message-info:
 84VPKqhue/cdGjPbUBQEmSUUkuDGEgwWTDwKeNuJeht5PUbPqhNadUBKuu0UTSNVkUCzAmrWujv37adEnnNwi1EGUBTHKdkfoMh7QvFiybkQR17I/zWa3lF7sBFgFMTaDRZIpvX2jboa620/M/ZM2GN6wgUJf72L+cdTPvsPDRFnsGOEORmqhUeTU8RtREGYqYJj9ishtBJRHK2hnFKEmbwGMVJ0LsSQpH3lsg+JA3IJl8jyao7LDgD0/jewkOHW0zs1KG8G/PXYECycDL1yb6mHJYQ5z3MmwPJNFBLCeEAnwL291aInKlCWxUQaaETM84ACVcn0AiS7QR2DDLJKg49dSf9WXB8mmp8OB2jiYNRcRJjOajuBbL7HthwGmeSujsp0EaZu1WHsgQojkhzHikG1oRwPQ38NxAzBkV+3UWDyBXdeqIS8kWsTJVIYE3jcWLvPIEDMvztaNR/dvT5EjSdZkYRiZQgOiaSgOGgxy7b52KwkCjelFfNvX+1LXEVRAtdlYoZCUKB+54surbj06zRH3xhzSZJaz7QI5M6O3ha9uJtqqtyZyc77f4LRhs0z
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ0PR01MB1175.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(38070700021)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261028144727099003)(261026140227099003)(261102123227099003)(261026121527099003)(56012099006)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?J5mJSIquDF5W7BSNmb8a6cu66byiQWdf3yACWXcacLJI7WaM1REOJSUeRa0o?=
 =?us-ascii?Q?HuGn8xYrQWrwpAgj9VOhJMfX7GHtWnQikK3bI//fdjkFBGSDv7D/drEGi2m5?=
 =?us-ascii?Q?ByFqbxR+WikHjvzw3mRTPOvo/iUeej2lbvvzL/GWpjUoSpeXt+Y+OVYBCFEm?=
 =?us-ascii?Q?IwLISNDt5++/BI+dk/8AZmfdGlv+8zFKxceN8Xvri6jo54zwEhiGB8F72E03?=
 =?us-ascii?Q?/YhUxeFuUfK+iTbAUS8Rj3c9BrNGTBLzhPfUV6WWq1EbeFGGQoyhQwIB84NP?=
 =?us-ascii?Q?T3v32jemHl5FwPJnSjBamaS80QfhylTYogb883/3qYz5dl1V8GFhh3/otScF?=
 =?us-ascii?Q?x+ODWiqKC+7bTuy2JUbiDhhv0tBOlT4uFbUXSy3vE67Me9UdKYN2kXUlN2vI?=
 =?us-ascii?Q?FZnVKD6olSJhspEH1XgW+0jzE1Sj1PuA9c+rcQNBh2Z8TmKs0s4oYEA+64YQ?=
 =?us-ascii?Q?g4bjeyvHlvpJ8kg36nrvj3objcZGw5+IajNvd++oNHYrDsH6W+cVGJgpPZMV?=
 =?us-ascii?Q?TUrFFx4P/S7hv98r4xtnw0xrMTQnildDLQQhtRrk8Xvmip435dvlTlK8Ai6f?=
 =?us-ascii?Q?RAkwYeBzY4daTQAuH5rZQE6uyHPMTrRZgEYxdvuOAhlaW3XCfceHMxvY3Nh4?=
 =?us-ascii?Q?hF4sRrlHHWhCZc21GvXTY3+xVf6t/c/vYinZyZ4BZcKlcY+Bjoq8++PwyS+G?=
 =?us-ascii?Q?HNe0ofpEhLmx6BF1xUQxsOw7jjk2qAGf2xP/RmN5wC4BmvlywrTlTiokUi/2?=
 =?us-ascii?Q?8JCHJhsYR5RhAV592tAYpCZGZmqPNPc3L4YHbU09vr7JyZOAOVFiaQ/xGWl1?=
 =?us-ascii?Q?xJIz4cuu2IVDUBmPWodFj/OvyM6E5VbjYiaR47nB4nlM3bvjGsHyPKh00C0B?=
 =?us-ascii?Q?OsGvsavnTbGvu1ouqSlDFluCAdMMY+R7jOVWANfMEuDaZ7x5pOkwS6GboAx0?=
 =?us-ascii?Q?s93sCChkEmjLrWJgNuEb87tf+UDRBsHfXvf9hdD4o+MIH41chMUpif6Cr07p?=
 =?us-ascii?Q?AIY2lPAJF+fNX1AlhzG6hWgr2vGKhLzRWNhSptOB+GeH9PAFIgvxe8/t1una?=
 =?us-ascii?Q?zgONDaSIpG6jiBaP+9BLF0ZevdkXkYbbwNyMKe/T0BTzj2T7lA2NDM2vl6r0?=
 =?us-ascii?Q?YDG/D16kk3BaXrklLcwW+AjjyS50ie8uiFJo5iAToHQwKQiHMNrd6ftfcQym?=
 =?us-ascii?Q?XuQifjaFjijNvQrQ9YsWkmOE17WbUNXsM9C/ym/pff6JCmTZQuAXSrxf7jvc?=
 =?us-ascii?Q?DjxF3DibcOy243leOMp0WyXEXNCmPa9Q5RY6y8MSqjcv9uIIv1Nj4HPInp7d?=
 =?us-ascii?Q?I2x8C9OR8n2GYFQ+RnhR1ht1Dr+GzBiXNoTFsg9HQnxFH8HMx1CurEHOVQFM?=
 =?us-ascii?Q?7IMazRsu3XgbphVPDx0vMIk41eASpJDcW6Cvy6I4+kTT+SMpxFhUdyQRqsJX?=
 =?us-ascii?Q?6P5F2pNf7NYrdcCS6mZtvQh1jYORAJ+KNndB3rwSU3wXGc45euDlCuZbQoOb?=
 =?us-ascii?Q?618jus1XqMHUJpxEpktiR6mPXP2TRj/PM0uo5W3Q6hLg5oAkTfxdAXkNlNnC?=
 =?us-ascii?Q?ZXVoVdYN6+Q1sF7sBakPRQVQHAgDpL04VD7LicahxjrTz8n5GN/aTxF9LkMT?=
 =?us-ascii?Q?0LgVstdq0nRJVlDHH5paMA8bI6H+Sdr2kk3sDzV8Xgl5cfrHxFMb10CHcN4K?=
 =?us-ascii?Q?2t6zuXo7veO1IlzuD8irCicGAVYZHS9FIQAHTNTYQHFSCMBZ1fBWKW/x2H8c?=
 =?us-ascii?Q?Fj8f8GqQpw=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: lecomputing.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: ZQ0PR01MB1175.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: f7885c56-f393-4e54-0a03-08df5caa2905
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 01:56:41.2220
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3591a018-3909-4ea2-aee8-843d5abaed8d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /y4LVaX6NWTJStxwTlPt6/vg9Fb6JbvMISqjkoiZkiMfVfZgMwGKUdM9UrDbN8ilZEx1vGxg9Z5Jm2kVzHEpBCC2CNQsKLwUu96uHYtx3AU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ0PR01MB1000

Since commit c1b291e96a6d ("gpio: dwapb: Unify ACPI enumeration checks in g=
et_irq() and configure_irqs()") every ACPI-enumerated DesignWare GPIO contr=
oller is treated as having a single interrupt lane shared with other device=
s. Only pp->irq[0] is requested, with IRQF_SHARED and dwapb_irq_handler_mfd=
().
That is not true for all ACPI platforms. The DW_apb_gpio IP can be synthesi=
zed with a separate interrupt output per Port A GPIO, and the firmware then=
 lists several Interrupt() resources in _CRS. The driver already collects a=
ll of them in dwapb_get_irq(), and the non-ACPI path installs a chained han=
dler on each of them, but on ACPI the remaining interrupts are never reques=
ted. The GPIOs behind them can be configured as interrupt sources and gpiod=
_to_irq() succeeds, yet the parent interrupt is never enabled, so the event=
s do not reach the CPU.
Treat the interrupt as shared only when the firmware provides a single one,=
 which is the case the existing comment describes. When more than one inter=
rupt is provided, they are dedicated to the GPIOs, so install them as the p=
arental IRQs the same way the non-ACPI path does. Platforms that provide a =
single interrupt are not affected.
Fixes: c1b291e96a6d ("gpio: dwapb: Unify ACPI enumeration checks in get_irq=
() and configure_irqs()")
Signed-off-by: Your Real Name <tim_tang@lecomputing.com>
---=20
Hi,
I hit this on an Arm64 platform using ACPI (HID LECA0001) with a DW APB GPI=
O controller that has eight GPIOs with eight separate interrupts (GIC SPIs =
130-137 in _CRS).
Before: only the first interrupt had a handler installed. After: all eight =
parent interrupts have dwapb_irq_handler installed (checked via debugfs irq=
/irqs), and <TODO: describe the external trigger test and result>.
I considered two alternatives and would like your opinion: - a per-HID flag=
 in acpi_device_id::driver_data, which would only affect LECA0001 but would=
 need to be repeated by every platform; - a new _DSD property, which looks =
like an unnecessary new firmware interface, since _CRS already describes th=
e interrupts.
The only behaviour change is for ACPI devices that describe more than one i=
nterrupt, which is what the code did before commit c1b291e96a6d. Andy, coul=
d you please confirm that no Intel platform lists several shared interrupts=
 for this device?
drivers/gpio/gpio-dwapb.c | 6 +++++- 1 file changed, 5 insertions(+), 1 del=
etion(-)
diff --git a/drivers/gpio/gpio-dwapb.c b/drivers/gpio/gpio-dwapb.c=20
--- a/drivers/gpio/gpio-dwapb.c=20
+++b/drivers/gpio/gpio-dwapb.c
@@ -XXX,7 +XXX,11 @@ static void dwapb_configure_irqs(struct dwapb_gpio *gp=
io,
 /* * Intel ACPI-based platforms mostly have the DesignWare APB GPIO=20
* IRQ lane shared between several devices. In that case the parental=20
* IRQ has to be handled in the shared way so to be properly delivered=20
* to all the connected devices.
+ *
+ * If the firmware provides more than one interrupt, they are=20
+ * dedicated to the GPIOs, so install them as the parental IRQs=20
+ * in the same way as it is done for the non-ACPI cases.=20
*/=20
- if (has_acpi_companion(gpio->dev)) {=20
+ if (has_acpi_companion(gpio->dev) && pirq->nr_irqs <=3D 1) {=20
girq->num_parents =3D 0;
