Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796274558;
	b=B4r2LBVx+X00Bj6fIif51GlzUtgH1gnKxtJctD2mym4BvIuQSQQqzDWywdZm8dyVB8aK
	 pUyJu8B7AEBoYXhTuo7NOzOgu7jH0WLvBmuozde6a74Kg/fwaWX4mcftTy655jUYQbhfN
	 U0aVIz3XI/RLuSFBLk0ZIepaXYPektKILb9g5R0oZO3m3FE5H0xym0Shoa98GspsI8fug
	 RZjjsVJLwOuk9RbgRl9DsyY60TVafVGtADbyslGxDki6i8wVNXPjXabP1lZmlL94D4+U+
	 bRHPdSij6h5p0fWsoe7FXRp6irGqZvnJ3HMJBh6bI185eYnjXIAqAVFBDCB5UwS3TTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796274558;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=a5y0HvsOOB/k7fBNLSXHTZpYZl2pd4qMGR3ayExxSac=;
	b=VK5D2EvzZ7TXwtPyMdhwQbnrL8mPHa5YNq0qOVMVslmLfRiqNgjg7J8CxDmglkOnWK99
	 0A5y/eQK0YoIEpU1ct552EwmL+8Etzm/0QZHniQK5zQRmlgDWCOqCRZGincRZtWgRbY73
	 GJUlptSBqg4WL6AE6H/K2lo6CiSH/EaedG5ZuGcyLRiWkBtVvnVHxr5ACD3XKjlYI94Qs
	 iwcOhDSaJ7ImeNNSP+hvt4h6gxyoT+aauPbRJzOxc6gCiC1vqVJx1cGFXRo0FwOVi0Wzy
	 ZgINkAr3pTQEgVkTkkq92OJJkBadYJ/PVvCIbDuDwM5GD41GMabvYAGhe3n/vcY3XFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=Da3cF5Ql;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.41
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010041.outbound.protection.outlook.com [52.101.46.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB1E606A334;
	Thu,  3 Dec 2026 05:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EB1E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=Da3cF5Ql
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tDkXDeKZbUzfxydo4RN7FYRT0xirWDqIPrzDuRpdVjj/rw3NyG0LtPM9MC/RCA1Hwt5P5bJINTrT2AFN0uo+ETl2zhOdnR2yqP2PWGPn3p5sYGX2mYavprYdM2XG85Lb198eutwFH9+Z/qMOfcNWbiHA55Pch2co3YuXmTACeYVeB+m5g37d3laiRWgt2eCeUuVOex8SggrYXHNP1ZgmdtC7KTfYbuyBb/r0gIHe7F+I02baeRZN+et29WIbYJz5KvgHpD/lfv5147IWQonHAhopboPclwGBd/SgXtvv0oBodj4FRvX5UStBJiq0nKyrA0DzzeOCWXLS2Ob6XoV8lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a5y0HvsOOB/k7fBNLSXHTZpYZl2pd4qMGR3ayExxSac=;
 b=ilySTSjHeQPXc2Jcnea4/pNNS/Bhj7tCgNjHYPby0lxTpvE6HffLdN1RsdjJFvy8UvCsGTOo7jzOl1I2b9KA6XHN7GQl0M73t8pcHI3ONFe67Nk7hm+lCTdLEUUhYIZ1XsnYe7sfJ1snBpVJhrUEL+FUF5CzVYtwFFio3zdnUrPKkIZnwapFOVz7urD7d+o2GElq34FdibT/y+E8I0kuyydNFe6XtYA9SFXU4BX6pezVOnqVTmTdxvVPgGox1UJjhLdKpF1Iu046ZPT2jH6wU86BiS9Az4ac41uDnJUgoQHxRY1OAfCVv0yQXciE90G+DhfPCj+gfcmZacFvFUav2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a5y0HvsOOB/k7fBNLSXHTZpYZl2pd4qMGR3ayExxSac=;
 b=Da3cF5Qly9dcQcGmTJNeyzlgyTcd5O1NCwELdxqEVWJut9DWIC6mQGsKzbAOrsQin7orTMBC8AmMsIcd9dOxVnkNFS6YZqNzMplDytns2v/vzJU9qzExsRQ/DUVAKRVYOg+hztDt7Rg3MWLunlPPmrEPWCSMQDvE3A3KdrgnVet6GdkGdkZrvRS/3EIlm3MtPrq2zrxmTz/Pa/hzYsYhP4PIwKeUqB7JCv2vRPbjZHVpkWlaP40R725MYkhmKfIGYWSx9CD6/BMJxYhe9+sye1fuxAsiCe1jdgM/EF7KkzCQ6wA8F090G/CCd4CPNoVVN+Qq2Z6JPHjGi7ouNhWFMA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB6964.namprd03.prod.outlook.com (2603:10b6:a03:432::18)
 by IA3PR03MB7620.namprd03.prod.outlook.com (2603:10b6:208:50d::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 05:09:14 +0000
Received: from SJ0PR03MB6964.namprd03.prod.outlook.com
 ([fe80::b965:bfa8:58fb:e775]) by SJ0PR03MB6964.namprd03.prod.outlook.com
 ([fe80::b965:bfa8:58fb:e775%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 05:09:14 +0000
From: muhammad.nazim.amirul.nazle.asmade@altera.com
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dinh Nguyen <dinguyen@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 2/2] net: stmmac: dwmac-socfpga: Add support for Agilex5 TSN GMAC with FPGA converter
Date: Wed,  2 Dec 2026 21:09:00 -0800
Message-ID: <20261203050900.32211-3-muhammad.nazim.amirul.nazle.asmade@altera.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261203050900.32211-1-muhammad.nazim.amirul.nazle.asmade@altera.com>
References: <20261203050900.32211-1-muhammad.nazim.amirul.nazle.asmade@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR16CA0002.namprd16.prod.outlook.com
 (2603:10b6:a03:1a0::20) To SJ0PR03MB6964.namprd03.prod.outlook.com
 (2603:10b6:a03:432::18)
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB6964:EE_|IA3PR03MB7620:EE_
X-MS-Office365-Filtering-Correlation-Id: f55c7341-57c5-4a55-6f31-08df50fb92e8
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|18002099003|22082099003|55112099003|56012099006|261022105027099003|11063799006|10067099003|261026140227099003|261102123227099003|261022075727099003|261026121527099003|261021123027099003|261021121427099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	mpLM8pND/ItghWGtPmg8PM1MLLwVdIfdAouGnC9aiIOVWPzeGT8v4d4RJ4wY4Xe+8ECWqKfubduQw4Mlo49l+gJta4yXefi1Cc6k68CKCGIEfEWQJKz8PS7/9VGZDYe4gRUnIUqhYMwKSiALHLuIlQnhy/4yqFaB39u2UNUBM71clZawxVlEhN7IoWL42HpxpXKDw1r3dQUc06YxVB/w/1KRbzDpGrblowdynZoDgTyomjhu8x3vch33MwSf0/Ue5rMUoiv3lNktgqOnnXSXEnU6nTRgkvliSJabXSoSunJrOgbEXjOpXbLNC0fbRax0BsSJKZUuTJIZrR+INCUMQkT95p9ApltyrG7Cx+BwaEu9tCsGKpbg+Kt8e9mfzU/BZNcm2r8XR6KBfKEtCBjVgG1/MsOxJeZJZXcdPJJNIe+SVvi7I1e3Mho1G3FW4kz1V/ncTfS4EecjhFUbubesVhL/5V+dfYUTzoS3P6OBBZ1Qomp1H3w6I6QGVtk2KhZxEYETySGGimbGr6zNNv7rVgomOaSTydKnzzAeyRSCFfxiZ25SaaaiCuopRadkA3+9xWe6GWe0urHePuNDsrj9S3QTuX798kgJppkMMl5PVyvz+vVG1gb0RwM8gLh2cxAXD+TOOnG/7YHnT9jEm5c1sW0nfYJNmvIEb2LmJLd8urs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB6964.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(18002099003)(22082099003)(55112099003)(56012099006)(261022105027099003)(11063799006)(10067099003)(261026140227099003)(261102123227099003)(261022075727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xxKfJ+IbeWWSwmzyEp2Ed//v7eMnHC+ZHOsn7+sZWj+szvh/nvHVWos1Ull2?=
 =?us-ascii?Q?1JzurHNNPcJHAT/ko0qK6FXcPLnPAeWo/mNA3jtsYwcJ6L1Zdl/9ID9mWW6k?=
 =?us-ascii?Q?TL7bpT9GHKkO9bc6JJQXufSr4G5j2hZapFbUEa386SbSFYv6N9kzZ0+zE9x2?=
 =?us-ascii?Q?IRaR6sl6VK3WIuJG0Ru6cmpSIyiQmuxuHs2uppIJf3akErCxoOvyIZGj/R93?=
 =?us-ascii?Q?9drz4BvuQYSQ/AeVPyBNX4kv0iWAq7fVxzKeyK2+lOnps6vTna0qvpeBE69K?=
 =?us-ascii?Q?GsKjT3pcKJuXeJttWuxLqz5+2yLJs1eFmjon6qZdD2WqYLop4e911NJzW6j6?=
 =?us-ascii?Q?4osY9o00yoF8TyahOep4w+VoLkLV5NMN/zAlSoiohX2LOoclrA0FIZvkMD+6?=
 =?us-ascii?Q?tBcriN8itRlFRxuDw13YEdEhw07EbJjkuM5rSyLIKuAs0a3mcRyB0P6V9S0E?=
 =?us-ascii?Q?SwW2w80ryj/gaYyXHSuHxY6EsFbreGon2/OWsQlYulYcmvMkgTmYRPSpFBXR?=
 =?us-ascii?Q?PtLT7XwJKcq0HfEOexZWD0S94iDYaWfy9g3q4fEREdG4yPLY5JWqa4HIT9c5?=
 =?us-ascii?Q?0RaWxVX9DqE0HRC73ucP4QZNkvvED9LSW+xXrs39+0zoSampfoXU2wOXmeY2?=
 =?us-ascii?Q?BGlcJsLmDIsCDvaD30s4fwAjt68Uaj0DrqqkRJpr5pmMTzLVRMu2osAgytfK?=
 =?us-ascii?Q?tc1o4miqpdDy4od07VA6hi1vHhhz6FPHfCHAszX+eaIz0H5Y2+UW68zjTtM0?=
 =?us-ascii?Q?04KE1nI13Czo+rVISyfQ4b9KoRA+CwBe2ErW0Rs+0FHyNOvypoFM1d14rESG?=
 =?us-ascii?Q?4j7wTkMNe9zilShDhq61aj4JFo18nriS0gwUD1/Df5EeJNuV1f6cdz0kuiDk?=
 =?us-ascii?Q?3sFud4Gm42S5MhcSqUEONZ9ROFlcbzvg0D+3XoQo5OcRxEDW1nWOTd7Fi2Bz?=
 =?us-ascii?Q?IUUVGFaT4jibjLDT7ATc1xYRD9JSEW8NYBBnRbxeP8woFPq5/M6Zc5rW0F/n?=
 =?us-ascii?Q?VFMACE6Yat4k5DbbyJPOARHjJu9E6AsPPtw/ntAwiiJ+tvxHHQhzQ/RjjLxs?=
 =?us-ascii?Q?sMaqcUURmsRgOwTXMKlLbqCVH/ckHIwBu10MBdEAwbXTQh2SH1R2c1uqWDhf?=
 =?us-ascii?Q?IxsQv1buy1UAjKekYfFVF+b+t2zYIyqqsrelnzZP9RpuPZQ6NtvHF9weU7qQ?=
 =?us-ascii?Q?ZZDxdkKLjx3xjBenq2DAEZBoveTqp08pjQitdeOrSAmVMjlPRj94tY06ENZU?=
 =?us-ascii?Q?kfCLranqwNEdtP/euke0tzv1W0tsnUqzgbiGcyliPGhPXnsBwS3IFLwiMyz7?=
 =?us-ascii?Q?y+cznA3eE+OuSHHgjIduqGfJSAHOUskklgx9tS7DEec5n1tlOEsPwTTTNVNW?=
 =?us-ascii?Q?0oOnyq3YrbzcJCbw5IELxbojPYG/Q4bjJ1e+geH5+iObp0Kx94TL6e7ErVQ4?=
 =?us-ascii?Q?qGZqI1aDxrbJY5Kyfjn/ntWSxK1tKR4To/N1UDtcb6kj3/ElCbd6YCdANo7q?=
 =?us-ascii?Q?BGuxIVm74VxV5K2hj6F0RTn50Z3Y56L5QAgaXjOvWCdLpeeh0A2TEhiuGWvi?=
 =?us-ascii?Q?OCmh+oGG96OjnyYMsJ1/0BHdcJVS7DztDL/tWA9WVdt7GwaoBqQH2g5sZybU?=
 =?us-ascii?Q?tOYW3N6lwNxvTwh7pwxdqJvwlkRgKN7eGQi6jcMXqPipmWWjSmBFu+iUfBb1?=
 =?us-ascii?Q?pyUYKcwb9vGPIA2d3qkDXlPONzd17BmfguqJVC6Fho9HVu+5Qj3xjz7ECv4E?=
 =?us-ascii?Q?I22bsW+nLL5Q8OVwTAzFudNWaC5cyr95dv59Bf/GSWT6dXpus6BTCg39dA9S?=
X-MS-Exchange-AntiSpam-MessageData-1: r7zxs1oTnwGPKw==
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f55c7341-57c5-4a55-6f31-08df50fb92e8
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB6964.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 05:09:14.3654
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JeHC/6irEm5QrNebcbR18MEL01Z0nETEz4slDgR6HTqZV5aqqTZPB57hHwDTUm8HG1TGr1A6aJtMEUC0w6DZx2TMSj+ZJxRiGoQhOYsHlf3fIxVncsEDsKPBxTP2V97ZE9wUpgQymjyehjiMG14Cng==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR03MB7620

From: Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>

The Agilex5 SoCDK TSN Config2 board uses a GMII-to-RGMII converter
implemented as FPGA soft IP between gmac1 and its PHY. The converter
presents GMII to the MAC and adds both the RGMII TX and RX delays, so
"rgmii-id" is the only RGMII phy-mode that describes this board.

Add the "altr,socfpga-stmmac-agilex5-tsn" compatible with dedicated
match .data ops that extend the standard Agilex5 setup. For RGMII
phy-modes, select GMII for the MAC interface and set
has_internal_tx_delay and has_internal_rx_delay. The stmmac core then
passes "rgmii" to the PHY for "rgmii-id", and rejects "rgmii",
"rgmii-txid" and "rgmii-rxid" at probe time. Other phy-modes do not go
through the converter and keep the standard Agilex5 behaviour.

Store the MAC-side mode in a new mac_interface field, and rename
socfpga_get_plat_phymode() to socfpga_get_mac_interface() to match.

Signed-off-by: Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
Previously patch 4 of the v6 board series; split out for net-next.

v3: Address the netdev AI review on v2, forwarded by Jakub Kicinski:
    - Only apply the converter setup for RGMII phy-modes, so SGMII and
      1000base-x keep the standard Agilex5 behaviour.
    - Set has_internal_tx_delay and has_internal_rx_delay instead of
      rewriting phy_interface. "rgmii-id" is now the only accepted RGMII
      phy-mode; "rgmii", "rgmii-txid" and "rgmii-rxid" are rejected at
      probe time. This replaces the v2 behaviour of silently rewriting
      every RGMII mode to "rgmii".
    - Rename socfpga_get_plat_phymode() to socfpga_get_mac_interface()
      and update the splitter comments to match.
    - Rebase on current net-next.
v2: No driver changes.
v6: No changes from v5.
v5: Replace of_device_is_compatible() probe check with dedicated
    socfpga_agilex5_tsn_gmac_ops via match .data, per Krzysztof
    Kozlowski and Dinh Nguyen.
v4: Add Reviewed-by from Andrew Lunn.

 .../ethernet/stmicro/stmmac/dwmac-socfpga.c   | 49 ++++++++++++++-----
 1 file changed, 38 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
index 4e0187ffe0d3..273ff8b08c76 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
@@ -69,12 +69,13 @@ struct socfpga_dwmac {
 	void __iomem *tse_pcs_base;
 	void __iomem *sgmii_adapter_base;
 	bool f2h_ptp_ref_clk;
+	phy_interface_t mac_interface;
 	const struct socfpga_dwmac_ops *ops;
 };
 
-static phy_interface_t socfpga_get_plat_phymode(struct socfpga_dwmac *dwmac)
+static phy_interface_t socfpga_get_mac_interface(struct socfpga_dwmac *dwmac)
 {
-	return dwmac->plat_dat->phy_interface;
+	return dwmac->mac_interface;
 }
 
 static void socfpga_sgmii_config(struct socfpga_dwmac *dwmac, bool enable)
@@ -90,7 +91,7 @@ static void socfpga_dwmac_fix_mac_speed(void *bsp_priv,
 {
 	struct socfpga_dwmac *dwmac = (struct socfpga_dwmac *)bsp_priv;
 	void __iomem *sgmii_adapter_base = dwmac->sgmii_adapter_base;
-	phy_interface_t phymode = socfpga_get_plat_phymode(dwmac);
+	phy_interface_t phymode = socfpga_get_mac_interface(dwmac);
 	void __iomem *splitter_base = dwmac->splitter_base;
 	u32 val;
 
@@ -385,7 +386,7 @@ static int socfpga_gen5_set_phy_mode(struct socfpga_dwmac *dwmac,
 				     struct device *dev)
 {
 	struct regmap *sys_mgr_base_addr = dwmac->sys_mgr_base_addr;
-	phy_interface_t phymode = socfpga_get_plat_phymode(dwmac);
+	phy_interface_t phymode = socfpga_get_mac_interface(dwmac);
 	u32 reg_offset = dwmac->reg_offset;
 	u32 reg_shift = dwmac->reg_shift;
 	u32 ctrl, val, module;
@@ -395,9 +396,9 @@ static int socfpga_gen5_set_phy_mode(struct socfpga_dwmac *dwmac,
 		return -EINVAL;
 	}
 
-	/* Overwrite val to GMII if splitter core is enabled. The phymode here
-	 * is the actual phy mode on phy hardware, but phy interface from
-	 * EMAC core is GMII.
+	/* Overwrite val to GMII if splitter core is enabled. The splitter
+	 * converts the GMII interface of the EMAC core to the mode given by
+	 * phy-mode.
 	 */
 	if (dwmac->splitter_base)
 		val = SYSMGR_EMACGRP_CTRL_PHYSEL_ENUM_GMII_MII;
@@ -444,7 +445,7 @@ static int socfpga_gen10_set_phy_mode(struct socfpga_dwmac *dwmac,
 				      struct device *dev)
 {
 	struct regmap *sys_mgr_base_addr = dwmac->sys_mgr_base_addr;
-	phy_interface_t phymode = socfpga_get_plat_phymode(dwmac);
+	phy_interface_t phymode = socfpga_get_mac_interface(dwmac);
 	u32 reg_offset = dwmac->reg_offset;
 	u32 reg_shift = dwmac->reg_shift;
 	u32 ctrl, val, module;
@@ -452,9 +453,9 @@ static int socfpga_gen10_set_phy_mode(struct socfpga_dwmac *dwmac,
 	if (socfpga_set_phy_mode_common(phymode, &val))
 		return -EINVAL;
 
-	/* Overwrite val to GMII if splitter core is enabled. The phymode here
-	 * is the actual phy mode on phy hardware, but phy interface from
-	 * EMAC core is GMII.
+	/* Overwrite val to GMII if splitter core is enabled. The splitter
+	 * converts the GMII interface of the EMAC core to the mode given by
+	 * phy-mode.
 	 */
 	if (dwmac->splitter_base)
 		val = SYSMGR_EMACGRP_CTRL_PHYSEL_ENUM_GMII_MII;
@@ -682,6 +683,8 @@ static int socfpga_dwmac_probe(struct platform_device *pdev)
 	plat_dat->pcs_exit = socfpga_dwmac_pcs_exit;
 	plat_dat->select_pcs = socfpga_dwmac_select_pcs;
 
+	dwmac->mac_interface = plat_dat->phy_interface;
+
 	ops->setup_plat_dat(dwmac);
 
 	socfpga_dwmac_setup_multi_irq(dev, plat_dat, &stmmac_res);
@@ -704,10 +707,34 @@ static const struct socfpga_dwmac_ops socfpga_agilex5_ops = {
 	.setup_plat_dat = socfpga_agilex5_setup_plat_dat,
 };
 
+static void socfpga_agilex5_tsn_gmac_setup_plat_dat(struct socfpga_dwmac *dwmac)
+{
+	struct plat_stmmacenet_data *plat_dat = dwmac->plat_dat;
+
+	socfpga_agilex5_setup_plat_dat(dwmac);
+
+	/* The FPGA GMII-to-RGMII converter is only in the RGMII path. It
+	 * presents GMII to the MAC and adds both RGMII delays, so only
+	 * phy-mode "rgmii-id" describes the board correctly.
+	 */
+	if (!phy_interface_mode_is_rgmii(plat_dat->phy_interface))
+		return;
+
+	dwmac->mac_interface = PHY_INTERFACE_MODE_GMII;
+	plat_dat->has_internal_tx_delay = true;
+	plat_dat->has_internal_rx_delay = true;
+}
+
+static const struct socfpga_dwmac_ops socfpga_agilex5_tsn_gmac_ops = {
+	.set_phy_mode = socfpga_gen10_set_phy_mode,
+	.setup_plat_dat = socfpga_agilex5_tsn_gmac_setup_plat_dat,
+};
+
 static const struct of_device_id socfpga_dwmac_match[] = {
 	{ .compatible = "altr,socfpga-stmmac", .data = &socfpga_gen5_ops },
 	{ .compatible = "altr,socfpga-stmmac-a10-s10", .data = &socfpga_gen10_ops },
 	{ .compatible = "altr,socfpga-stmmac-agilex5", .data = &socfpga_agilex5_ops },
+	{ .compatible = "altr,socfpga-stmmac-agilex5-tsn", .data = &socfpga_agilex5_tsn_gmac_ops },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, socfpga_dwmac_match);
-- 
2.43.7

