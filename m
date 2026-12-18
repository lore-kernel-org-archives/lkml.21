Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797559702;
	b=wyzO2oy/kc1xqrTmxPk7IYn637tuK87GVZDaZyZ17BQkiTe/OEdHiybfr/gQTJclMhRN
	 F0CaBV9evIM8aqYN8zJy7mIbJUEYW8K04nn7iX5ic0tELsT0ijbZFi2glTzUjbBYN1G22
	 3Q7X2vNBrtdzon+jgKgAtHWysw6uwm6lEg3oi1aj4sv240ugHrwcHwmaOG5ZqMqSFAT0Y
	 fzXhXpvoIIYZZuGXFrertjFfQyY/f+di07A8hs3W5glWGxmTkY473YLMmKgDcL6kIqRIv
	 7031RNaiG734KSHugkyXhV+ko+81gJQnhEcUPfEYeIw6srTz5TuYrgBxuL84GH4OeXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559702;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=t15jxE89GY426jMbHsl1kWoixdKeqPbLQls061ibYVE=;
	b=qoNX9zok1f7Sc6t95jeG65HovnQNgCer7xFVfXGKbaXP6G5n9RugwERBK3a/lMEA+Q3L
	 xYrhXjx1c6+1OTpeY0KchjUJ/pXNOAXb9dtfnyL6uSUWvrIHVYyFDZWba8V1iqrKRhX0d
	 qT720hjAmy3VgjA4EL4oHGs5dRaZpRg5O4XD96fLD/jYze+JXlN6t8lnw+E12zPZ2xMi3
	 7jmx75oKj12S2JFoPIcM2OrpUjVuhTxodFJMrKI59WzI7co+MOhxx8QADz3jiAkKj0jEK
	 FfEw5A3f1ua/LV0Pr/RWQwh60A9b20wQaANW8+G9H+jMTZVkq3qTzJTmfD1syEPPgbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=GWGe22s5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.65
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012065.outbound.protection.outlook.com [52.101.48.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A415606A33B;
	Fri, 18 Dec 2026 02:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A415606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=GWGe22s5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nFK8dw1Ud7O5NUaJJewQZL71VPzNTaEQ1KxjHsW5UzSajFyYxmEYs7d/ogkR6L4QmVsjjuoKejnj0rCyD94tbvA7aMzbLkXpetx1sadJM0BY++kLa4ojP1/FfMhqMuWKktlLVbqIIPJ+V20AN1F2Isxx46bg74JDg5/U+PiH7llrny3uYwI4tdqfUTv7EGitcQhhYge3Pgpnu6mdKtipbjSYfrHmMOipnPn0E0+0srQmS04X7Ho+dxGxmeRncQpm+bYWBBjzNeE52v4GBAG6A2y0oyp+DSGw8o0xArpgkJwvS/fmCRjJIBPBug590kAJGE+8Ji5X7DN5y0S60FS7jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t15jxE89GY426jMbHsl1kWoixdKeqPbLQls061ibYVE=;
 b=jQbMyQT1eYCz5/n5UHGhgCPA/l7VWtynvyBnsO2erx09VhlN1B7NgtZXTcCELqDKAltflGjHHkH9aQNmWvDl7fxZiF8e68oYQVtxSlD3Zc9lJ8iyOP5hBoMGX6IWJ8QQd5UkeJoTmpq6WMQQkQaJZVMuZzoSlhGtLA1rIDrKb5LexqzJhDrlMcNjCbGHMKr2Aa9lShlRk0k3rOvJYvH53x3kZyrrgkvuj3n+cFZ8Lgu9SJ5xx7o3fAVkoWHg1GinkBjkpFCgEccrh9TTmPumTsqvd91bM0KOVXZi2Cp9hMGxezZeGoL2X7ulIGdVeCE+UJIMSV/U8cNkYOZydxF7gQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t15jxE89GY426jMbHsl1kWoixdKeqPbLQls061ibYVE=;
 b=GWGe22s5/qSM1my5BX+lf7pfVtvN11sGoAVrfkYJo492PoRt0C+eOLLx+IKMp4hbRJ48Zx33DVWzL1Opw+Yj5qS9swL+PRGl+sEk9aSvVrEiZ72ODbOiY6DuH2VhVGEhXrNL5ixda5J3yydKVfE4U9pIjm00NpuFwFR/J1pgaisbp+WQQ7Fykdl8oVXWfL92J6GiZ8KLB3B5aj+w68o51dHfSZ8d4Z9TTDZ8Gj9sXhzoSJq7cakM+s+a8LbRFgrV5BrniHOjNO3PMPW723n8yFUmVyDL4pJ5wxN/q79dgQa0ovBxrLwnjYDDWRm6hhadPUgPs0BSzbAOVgZ5a3ClLA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by CC6PR03MB895996.namprd03.prod.outlook.com (2603:10b6:170:20b::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 02:08:14 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%3]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 02:08:14 +0000
From: tze.yee.ng@altera.com
To: Dinh Nguyen <dinguyen@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/5] arm64: dts: socfpga: agilex5: enable SD card on SoCDK modular
Date: Fri, 18 Dec 2026 10:08:00 +0800
Message-Id: <2fa2205bb8aae22053f6eda4482f3f7f23e20427.1797490274.git.tze.yee.ng@altera.com>
X-Mailer: git-send-email 2.19.0
In-Reply-To: <cover.1797490274.git.tze.yee.ng@altera.com>
References: <cover.1797490274.git.tze.yee.ng@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW4PR03CA0353.namprd03.prod.outlook.com
 (2603:10b6:303:dc::28) To SJ0PR03MB5950.namprd03.prod.outlook.com
 (2603:10b6:a03:2d3::20)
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5950:EE_|CC6PR03MB895996:EE_
X-MS-Office365-Filtering-Correlation-Id: 068c0fa9-384b-4cbc-57db-08df5cabc634
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|55112099003|10067099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	Kcqd6q+tP1UN8vDno/J44a9pZ9mzXFk/LvsY1WuGvFqRBe4Fj2UQ37CRcEpR4XYUodreq03l0AH+pxh4v8f5AVZ2eyV9KURkAV7wPoskv5NCrXj+VAvMPKTXfYUKOAJ+SZPGQi8FYw7TRx9PlCWKR2dk7q22dIAwClA2R8sqkC6hWfLnGsjYR24QtieMXXEjnNdnep5ZqqJrFxs12ekiaUiJNtNxio8ssiHReHAier+CyrK45FFV6657yZnVXUFuJhB+H1n85dXkJiHZH+mLfLC+OTjRHHvHqs2cwXn7oUQUXqvDaOCZucYPI7wd9WZC0WDf7uRjN52jxOZlzcvY4IVEFFQ8VTnObXBlCycdv+mFGu3q34v+U88AL/qyOqCnh2AXyi3rKoR/MLGSfVpnROiNSdCc4447iRjLPRe1h8A/sF4U6V/B7VgMCfqZm/AP50+Gnm+TLZKncltYQx5azl2tBGYba/HD13vck7OmXtov7dhJUpTCu5ynmPtoU5n1Ph2eH9H14Y2eceaz+b4VRe1c20he3klURrv6CYa0mKDfKHFinyZ/vgl8fvK+/Wp1vph3aXTSpaX7qZ6b/L/H7IoDXXpqIjoickgz3f77YH80zb9nzr8CrK5u9asU0Q7Zza/0IoMjsYOda5Q2E1vnIXNkJtKUqMM7ZmDGLxrZ14M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(55112099003)(10067099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?PF32je1ZdvBD3PiK8TowMCEPjIm02MyQEwF/nRsTPCFyr3q8ZFrZj7G3JUzd?=
 =?us-ascii?Q?NRZD3gNmGUqcEa30N73AVYCliZ9ZFjcevsSrlnB103FL5hVZPRNODYQGMPcO?=
 =?us-ascii?Q?z3vTTub7EO7zOPmu53TKgDPS/Vg7oG+49A1hdmo7INTC0JStkfuxpJ3O6UtI?=
 =?us-ascii?Q?e9lEzbtWT5V25KrFDIFnfR0jc7Gq5iVvMP1OkUvIDmDoVXSiKlngcVeMGYi2?=
 =?us-ascii?Q?+0VGxw1lffAVy5CRUVLgleC3y/fSXpTq2ilILgjTcpa4Yzy1+PLJvEor3GGI?=
 =?us-ascii?Q?SvRbOzowIvStnCVVZdEdONOXShmsAJ/h79Zw1yYHphSaHEfRLN7lSbOLUz3R?=
 =?us-ascii?Q?IHfbHafWZ8rkMqceiskDBzimntT1Ww5RIAcHPZ06E5yCECWBv7zUKRcyuovB?=
 =?us-ascii?Q?iIUYa74ZbDZJpHEuH1ec2bwQGPUxqV9Pmgz9aocqudmQQnQlp8N/niHaNWjK?=
 =?us-ascii?Q?Cn+9K34xsDFlVEP9Ul5267vvcx7tSZFcytIfzFPNpmKuGR22CN7tsJOePp/e?=
 =?us-ascii?Q?zPgNjuDOK3702ipVghn1b897qwguiCUCqFnrhAOmcFiPsikZpQbqI3bjK0Yr?=
 =?us-ascii?Q?uhW3vS/KuxxlD1OH2iIK3QAyFvxR6GJFnDvcbTx0cU5tiD9yctfiPCmnHXmC?=
 =?us-ascii?Q?19cpKEBvsenMHGmlSYlYiMeOlr1xgYxF5P4Ie+tJFABxK5JNZDcUB66UL1vA?=
 =?us-ascii?Q?TyN2FzbU5ZW6uaJt15Zc3lqFHFGBM/unGq8J3IrupxhHxbReINXWPK0nKinI?=
 =?us-ascii?Q?+6w3PYunzcbO2SsbhW8ANXIJpjqF8+knEhpMChqwS/NGhDJEFad0zHmwk0IL?=
 =?us-ascii?Q?yQMgsVD0ExA/A8B6aSCsXUQUxQfFZ8/9PXBRmxenmIPFxkuK2+Xv1Ze5Gd5s?=
 =?us-ascii?Q?zyflF73ZXUtP98z/2rdQBWTLxnTf0AtbfMuNQQbRCFMLSPRJHevBBjvDpy32?=
 =?us-ascii?Q?AK/QsuVJWGe2VmQKchhjwlvYEtYtqWt4IViQKTodItz3DIKpKe0pFjNw6Jxa?=
 =?us-ascii?Q?oj4pVhTeDEFzAp6qPYwMFpBAZjGgIISAgUV5jcjFTwwWdNJMCqHr289d8Ztj?=
 =?us-ascii?Q?NP11uo45TC+44CkbybmnQ/+b0IQVW8IirAhLODN1qSSmi0vApe+oBkCAgwQs?=
 =?us-ascii?Q?XIT6ooIe984Qd8xi+7V/GaSm9VTphwCBM6sZ+0IZ2DZ/doS3LLS8BIBNeIqa?=
 =?us-ascii?Q?M4k8+nCdEq0GiVpoEsBBwftvxrAcTU/H64nQ4PeHr2IE4vcb7UlMdm21fDpz?=
 =?us-ascii?Q?QhfbVO0+0aKl0u3nzqUF4Wb2kryQmJL96JpPxc3yIEtyQFeGQUvfThWNh9d3?=
 =?us-ascii?Q?Z9JEAZTplSpJspQSPIJdipn3oRB/Ts2LlXOUOtK0fybj6Qly1IzznRzLcqwa?=
 =?us-ascii?Q?XmDQdXgDulRh3iYnm1EpDEthTWiSzQL7KZDldi9orbQfu4COntammEtVYZgY?=
 =?us-ascii?Q?8OLyPDnxPtTNVlnjEOgdd1PTN0NKHk/qOZoLgcN1JOmoARo9qaWQWp14MfIM?=
 =?us-ascii?Q?So/gt42EjrPoG9UCpWLf05u72kIDfYoQr8xYa+CPdlpTmEZtblM86CPIo7fu?=
 =?us-ascii?Q?ujt3yniyJ6IklgVuTxaXrZo3p/Qslp8dQWuJTQthK5Pxs6oVngRJX1U4WLFw?=
 =?us-ascii?Q?aWfMVc5MDcLWharU9VHUf8G42ztB0bHLJ95KLSLVudu11UwcW0l1f341fsSx?=
 =?us-ascii?Q?Z7uZJyH6ZLKTVlZXktrGEZR1d8jv19OBzir0wzOdcEsTGA1DFNKSPFVJ4j4n?=
 =?us-ascii?Q?2TyCcA2FSw=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 068c0fa9-384b-4cbc-57db-08df5cabc634
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 02:08:14.7288
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IA9gAA//43TG+Lmshz1VDKB9xkIp7OYF/1yAT6e5SXnRZ9hi3V5YU1tM5e5KcaIqtGbF2VFypGbmusIYP9hlng==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR03MB895996

From: Tze Yee Ng <tze.yee.ng@altera.com>

Enable the micro-SD slot on the Agilex5 SoCDK modular board:

  - Add the fixed 3.3V card supply and the GPIO-controlled 1.8V/3.3V
    VQMMC I/O regulator driven by the on-SoM PCA9535 expander.
  - Enable the I2C3 bus and describe the PCA9535 expander that gates
    the SD I/O voltage switch.
  - Enable the sdmmc node in 4-bit mode with SDR104 and DDR50 UHS-I.
    DDR50 has no CMD19 tuning and the SD bus provides no data strobe, so
    select the fabricated phony DQS read path (cdns,ddr-no-lpbk-dqs) and
    centre the read eye with cdns,ddr-read-dqs-delay = <24>, characterised
    on this SoM. Wire up the vmmc/vqmmc supplies.

Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
---
Changes in v2:
- Dropped cdns,ddr50-phony-dqs-timing = <0>, which the merged binding no
  longer defines (the driver always derives the phony DQS timing); the
  SoM read eye is now centred with cdns,ddr-read-dqs-delay = <24> instead.
- Set cdns,ddr-no-lpbk-dqs and cdns,ddr-read-dqs-delay on the node
  directly instead of relying on the dropped shared Agilex5 sdmmc
  defaults, using the merged binding's property names.
---
 .../intel/socfpga_agilex5_socdk_modular.dts   | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/arch/arm64/boot/dts/intel/socfpga_agilex5_socdk_modular.dts b/arch/arm64/boot/dts/intel/socfpga_agilex5_socdk_modular.dts
index a2b707ae6e9e..067599f33191 100644
--- a/arch/arm64/boot/dts/intel/socfpga_agilex5_socdk_modular.dts
+++ b/arch/arm64/boot/dts/intel/socfpga_agilex5_socdk_modular.dts
@@ -34,6 +34,24 @@
 		/* We expect the bootloader to fill in the reg */
 		reg = <0x0 0x80000000 0x0 0x0>;
 	};
+
+	vqmmc_io_reg: regulator-1p8v {
+		compatible = "regulator-gpio";
+		regulator-name = "sd-bus-io-power";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <3300000>;
+		gpios = <&expander1 1 GPIO_ACTIVE_HIGH>;
+		states = <1800000 0x1>,
+			 <3300000 0x0>;
+	};
+
+	vmmc_reg: regulator-fixed-3p3v {
+		compatible = "regulator-fixed";
+		regulator-name = "card-power";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+	};
 };
 
 &gpio0 {
@@ -61,6 +79,33 @@
 	};
 };
 
+&i2c3 {
+	status = "okay";
+
+	expander1: gpio@27 {
+		compatible = "nxp,pca9535";
+		reg = <0x27>;			/* SoM expander address */
+		gpio-controller;
+		#gpio-cells = <2>;
+	};
+};
+
+&sdmmc {
+	bus-width = <4>;
+	cap-sd-highspeed;
+	disable-wp;
+	max-frequency = <200000000>;
+	no-mmc;
+	sd-uhs-ddr50;
+	sd-uhs-sdr104;
+	cdns,ddr-no-lpbk-dqs;
+	cdns,ddr-read-dqs-delay = <24>;
+	vmmc-supply = <&vmmc_reg>;
+	vqmmc-supply = <&vqmmc_io_reg>;
+
+	status = "okay";
+};
+
 &osc1 {
 	clock-frequency = <25000000>;
 };
-- 
2.19.0

