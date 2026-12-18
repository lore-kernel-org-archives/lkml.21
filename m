Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797559704;
	b=ZyFCenbOmLfPg22oOS8IQEbh7DvGbgpp2VFfolv/mTrlMqKUt0sRQds4MY2/M8Cm0PWN
	 kV03e79tF0JEPkzCSky6stpev/nSVOmhXKVFWwh0oNQr+PYUi+0ZvleGA8x+2gYI40nay
	 jh5Sh/Xzk2tC7QhW67YJ8koKEiQ54fU4jk4sdbXcNoFedTBtbCXdIYRtDyv50E2amqhWy
	 XmaGjUe2jhDgpn9tzktwA42vubv8+atfQee+TvaYn/OwBgEfbJVteecHX8S/uU4o2guMk
	 yGb7VVhCu5eE5vVv772AtKa896li1/qnq4AVpHq6dFWQuai7TBEjrMyFbezBpA+q/dA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559704;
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
	bh=PON0zi39wSjVcBCDpDc3tkRwE8aCsxM0mw+MkbszQC8=;
	b=1mb7oeXEJrdkDZPnca6kLg3Vnb7ppr4xR1YZzdsnFfra1dYKO4O2DiL7u1bjhjHO4iP0
	 Y1HgR3bNaGlR0QYFu8nFkVJdMMdV8yJRr2YczarKGw7vHlt5S0CzqyT5hMZmbT2NDG+jp
	 uYR4ovZdyjzNHB7barGIQgNMKbfUmocvgoDpUIytWi58qkfWPQqGSWbVahQzwLjZ8wTvU
	 UnfF/w01SnqsrkND+k1KDPmNInLVE60C2zqLxLs2v52Ez5gjDIu3VSwSYNMvdb7gpXMPq
	 vx6XdUC1KBEaUn0q9Prpfy4sC4h51kq/T3hR3hB4zqvrjcEGUlRVheqnzrBnwq3TgTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=HFlMOs5R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.65
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012065.outbound.protection.outlook.com [52.101.48.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 444AC606A68D;
	Fri, 18 Dec 2026 02:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 444AC606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=HFlMOs5R
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k8zkMnHduzpKxa8mT69NHUr3jIfWe5xII6sCJe5ETYza+mJsFLZJqQwInumn93//fuDueFOgG/IESz69xV74LGcl1xMTfk+SrWcGCtfSEtd+RbkHP+RAIvtpNqHWXD9+8eFvaWYikWGBWQVpmdaUJl0LfiAAwsqfulBE+C3zf/eiUKpwwLxwuQ0YTdrMhDXsUxMw3OYA6SUSKSbqRAsuTMVOz94MPnRyvhNStz98cJUWtpxsx4vsrTyudvgAmqydj+uR1Cf7ULP4BjLLnvBVyYOvQLlz/+7cBAe5SQzLoH1CHxmYoGtmxXQF7gpTGtq6UjefPDa6wNTR8ONGuiUahA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PON0zi39wSjVcBCDpDc3tkRwE8aCsxM0mw+MkbszQC8=;
 b=hLpFrPAi11xeDmUhpQvT9FeMIFZmQ0z7yM0XfUFsoo91KO3Cx5cZd7a+65/zYfn8EV14r08f1B4kVZxOjN+vv2Ks3HnAgdC3HlfdxeHtge8sMm3fBP2fQ0otqX1KfwVKRboG/rVfWC7EBljZMVY1uVd67BwNFBfgksuD8ruD2ji8KYdCi42Zmq+Oax2bbDf0VcNSdKfBKiHgtJhqy0tc3uFJMow8sPQGj4A+6Ow3sXwhyZszcy3eoOZ1QcGUubs+/5u6NcKY6wFY+EitbttmrZa2Zsq0oJ2m2jNLV1bM5Eh84RZ28TpR1UxGgiGbCtuBuSaov+zLAlqzIP+qx1HY7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PON0zi39wSjVcBCDpDc3tkRwE8aCsxM0mw+MkbszQC8=;
 b=HFlMOs5RK6dJ4x4ZHY4uiOfphkISWfn6b5l9rtTkNsuK/JXZh25CBZ4lRFk3vuywOjCYoUKgwPdMv5orQ074YJSRfH1sARG9Hr4W1xtOe7sbrP8y4BFW8EIM2LALFyys6+VP/fy2fkPUt0a8FL6B3z4w05gLatn94hfp6ligk2lZeTwfg8UionRmRlvlJY73Xc7+ptgyVJ0wevRL2Pj1FPDwJ5AmdZHFj9e5U6zNb0/B4IzzhsVPyUuqKlVlmE/jNLVx9fIUpCDkiV3z3zFape1N65XlqYyVHRCIz6d9DUirEdUnuIhp2svQdNVGfM58cYXWJJBGM7vjEsWMNKIc7g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by CC6PR03MB895996.namprd03.prod.outlook.com (2603:10b6:170:20b::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 02:08:17 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%3]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 02:08:17 +0000
From: tze.yee.ng@altera.com
To: Dinh Nguyen <dinguyen@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/5] arm64: dts: socfpga: agilex5: enable SD card on SoCDK 013B
Date: Fri, 18 Dec 2026 10:08:01 +0800
Message-Id: <c14eb1739dab08d4efabd099818e88452f52f034.1797490274.git.tze.yee.ng@altera.com>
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
X-MS-Office365-Filtering-Correlation-Id: 0d8f50c9-66aa-407e-a31b-08df5cabc7b9
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|55112099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	M3IPEqIehNIrPPoUJ+vFpubcpP7tC+mwHbo1+MI7BqvN7ty/yeiPfKBh9sPfj1zCcISGJYZsFcC8iytOhaUhbZhkRssrER3NXXhArh8s050QDVOABZovsD2whbZ3gybSUyVkiEDu98mWaa6Ai8x1Rs/4HvxLhPLXn0ar8KMQ9WgycKTJ3/TUKHGFLROjREL2VuF8D88/EcbeM4Kga4oAqMDBj7UIwZoyYxkw7Ua8hRFIlFcYs9AlWFLvep9VHAGkwal/s4XR4cviFMovgEh9Tvaw9EczTFgXdwjzEkzKlJ5gbVvvB9X/D5OfS+aL/4kcWNCURKEJF5Yj5zAiEcl0Iu0J0pgnk7kzXoe+FRelyPg/PW9H4urCF5OBxqn4simTACl8xYSD654sjWB8MLLSPFA3f9H8M6t4sRDyLJDF3oKE0YcvVkrKu5eRLroC5jJsVkuNKrLC1nrdFFIMX7ytIo0A355L3qvH+Nz2fRjGR0+2M1M5IAjEYZhBWxbbvACrmcXq2e8rOHlPYj78xDLFBEKmNVXCZUYri6Vyu2dP0Qidj1zEYtKfA6xsGTQ/s4gW8cxzc/uOX+USI/wtlvtrgMVobdtQDGpnlh087LRmM9j4m1BsUY3K63B5LpcGoBc6GxBxcKyO/hL05jzFqL8/HUCdgFNsbbGHVM1ZlrNldZ0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(55112099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Gwdf44+aR09sM7nfKBs+64m84Yz5kWp45pRhHeJ5RF9StDjz1IULs0EWzJOl?=
 =?us-ascii?Q?mHdJcvM/l88PIZ4enTufzi9CklnuJcfzFJPP1Rh+kGjRGZMvc1CcODpj4PqL?=
 =?us-ascii?Q?rdwv3MKG0cQAcFSZG8mAMFG1IZUgdrHU+AHTzyj4jfKLHTjlhj9A222mZoYC?=
 =?us-ascii?Q?MWylDuxVP+/f4JR8hHF+ZXREzJCQMvHyzM7SKHMHogOOQKrjkkTzQug0px3Z?=
 =?us-ascii?Q?P44l4phbtbPrTP3cR6A6aEdmNqtA9+3gpzuGZeZbavYqO7YjurZw2aFB5jvn?=
 =?us-ascii?Q?Zcp0lmJy7jyEgdBaSuit6o2HwTmlmcy5aVJDcIamoxgR9TaS2U/so//npgKL?=
 =?us-ascii?Q?Z5j+yRoLbID1imEA9TxTgEeCG2QRkH1dbDq2tDXE+XvH0pdxW9utNGb5wifu?=
 =?us-ascii?Q?kOGmYHWtILT2GbXB2oW/btccOiFMckpu+BEQ8yxfV4jRdT8MiHLbUjFzfwqn?=
 =?us-ascii?Q?xCOhVoAXy5jJeFHtnIVrdcvVa5qplMyjYCxeJCTpiCH4EthcY8sstIXGbOP5?=
 =?us-ascii?Q?v4RyAAVYNseQY0vszJ1T/XYYXPF/eXGz2DUxiWkaw2CujkwR9MSQDpWV2sP/?=
 =?us-ascii?Q?nSUAO4KLa9+NfMwEYdLyEl7sKaGpIJYVKib/Sutlo/zxG0Fmuy90IhXsTcii?=
 =?us-ascii?Q?GrhI6YwbxfEF7b5rymw+BHqRdHGNA+ffXzHf1fGW1MeGv5VqyylWbL+ow8Tc?=
 =?us-ascii?Q?GfImAbKBFsfS04hffsksBW5kBtHcP+vhxMg7vU30E1UJsRo1mKzIyuNB1+48?=
 =?us-ascii?Q?HID+19t0KE9plILbfOYS2UcHl0fiWgCL2UTznUgje2ritBZQWWGjCpvhNw2C?=
 =?us-ascii?Q?5kq5aFczEL65sEHBC7wkNvdD/84/WFjH/bdV/u7+xoMLQOrqo4ASxx+oXUoY?=
 =?us-ascii?Q?WUJ2RaNJ+0ujlBoyS5Kgonm6AD1Hv4UkeuBt2Jnvy9uDyYa8urc49bityaMO?=
 =?us-ascii?Q?mR80RYCMzylgtxULaS5z1Pr6Al1aLz772PeHEjsCLBCTsoTmhVNKUEgVJ7P6?=
 =?us-ascii?Q?gidEofu60yvxsxtacHf36iRjAxZVKSZTF6plkSIiHVh3sMTGh/d+mFL52JOs?=
 =?us-ascii?Q?aYJo+oBqLzM/bd9WEt7xH2SBKOgpyuCDwFdWR6hPcTiHkWbeWN6QjRBqpDvE?=
 =?us-ascii?Q?PsOJfZgAJoJqZyALFQvet+w63b7wNaJUqbTZLfpq0bjNqO8m+6938O+Fo0X1?=
 =?us-ascii?Q?Y8Rn0JbdW7v65UsnXDoxmDg/eFRCXCASSoA+T3hy08RTezHjV0bqCYRvQjXr?=
 =?us-ascii?Q?TJelwompOnmlH6NxqxfC60dHXMgxdEBOotK6h9sE7hsQATosF1M0kxCBfhug?=
 =?us-ascii?Q?oBe8QQzX0taat0aqZn4tvPawtNjtOW9TnxMsoHqnir2N53Smbmle8p6GGzUO?=
 =?us-ascii?Q?g1LDwZ8SjV900U6qEbGJfNzWSSvDVbQRhfOuSp19AcNr6Bop7/9T2y9IbMNP?=
 =?us-ascii?Q?8K6ZiFWztCGOoVnyUaWfdfP2jqSFqcgFXeP5sFmYOV4RQYaLGBXD6XUQkAqD?=
 =?us-ascii?Q?GbndGLIb0u+yOGfj/Nefio0BWoJQTwazbm+fuI4LVWi7vbciyiz79Hy1Wkd/?=
 =?us-ascii?Q?PtE8ZKVG7kVt6AYfVfx0sYJN18FGxjVi7tOc8o0sY8HLLCoknc5vH5ZmyGoK?=
 =?us-ascii?Q?espr6s9QvJ3CuNW3a3uUmDsqYwsgpNClN2ONY+uFswNMe5MRTqFhVu63Z51x?=
 =?us-ascii?Q?51yRuSf41GVrlPcZ7HpwwBFMixBAImTz7GxoacS44JlT+E9xYZVLyDIgabfr?=
 =?us-ascii?Q?aplsmGd5xg=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d8f50c9-66aa-407e-a31b-08df5cabc7b9
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 02:08:17.2749
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XJ1FLCFbQeaX3p/rpIfX4+g6+Sx/AYRwaQvMwYbdiZ7RU8+wQCl7g4AW6cPB63aWj6AFbAtKXNWapuv2IwYtqg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR03MB895996

From: Tze Yee Ng <tze.yee.ng@altera.com>

Enable the micro-SD slot on the Agilex5 SoCDK 013B board:

  - Add the fixed 3.3V card supply and the GPIO-controlled 1.8V/3.3V
    VQMMC I/O regulator.
  - Enable the sdmmc node in 4-bit mode with SDR104 and DDR50 UHS-I.
    DDR50 has no CMD19 tuning and the SD bus provides no data strobe, so
    select the fabricated phony DQS read path (cdns,ddr-no-lpbk-dqs) and
    centre the read eye with cdns,ddr-read-dqs-delay = <96>. Wire up the
    vmmc/vqmmc supplies.

Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
---
Changes in v2:
- Set the DDR50 read-path tuning (cdns,ddr-no-lpbk-dqs and
  cdns,ddr-read-dqs-delay = <96>) on the node instead of relying on the
  dropped shared Agilex5 sdmmc defaults, using the merged binding's
  property names.
---
 .../dts/intel/socfpga_agilex5_socdk_013b.dts  | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/arch/arm64/boot/dts/intel/socfpga_agilex5_socdk_013b.dts b/arch/arm64/boot/dts/intel/socfpga_agilex5_socdk_013b.dts
index 1e946d5765e0..708df084e8d5 100644
--- a/arch/arm64/boot/dts/intel/socfpga_agilex5_socdk_013b.dts
+++ b/arch/arm64/boot/dts/intel/socfpga_agilex5_socdk_013b.dts
@@ -39,6 +39,25 @@
 		/* We expect the bootloader to fill in the reg */
 		reg = <0x0 0x80000000 0x0 0x0>;
 	};
+
+	vqmmc_io_reg: regulator-1p8v {
+		compatible = "regulator-gpio";
+		gpios = <&portb 3 GPIO_ACTIVE_HIGH>;
+		gpios-states = <0>;
+		regulator-max-microvolt = <3300000>;
+		regulator-min-microvolt = <1800000>;
+		regulator-name = "vqmmc-io";
+		states = <1800000 0x1>,
+			 <3300000 0x0>;
+	};
+
+	vmmc_reg: regulator-fixed-3p3v {
+		compatible = "regulator-fixed";
+		regulator-always-on;
+		regulator-max-microvolt = <3300000>;
+		regulator-min-microvolt = <3300000>;
+		regulator-name = "vcc-sd";
+	};
 };
 
 &gmac2 {
@@ -115,6 +134,22 @@
 	};
 };
 
+&sdmmc {
+	bus-width = <4>;
+	cap-sd-highspeed;
+	disable-wp;
+	max-frequency = <200000000>;
+	no-mmc;
+	sd-uhs-ddr50;
+	sd-uhs-sdr104;
+	cdns,ddr-no-lpbk-dqs;
+	cdns,ddr-read-dqs-delay = <96>;
+	vmmc-supply = <&vmmc_reg>;
+	vqmmc-supply = <&vqmmc_io_reg>;
+
+	status = "okay";
+};
+
 &smmu {
 	status = "okay";
 };
-- 
2.19.0

