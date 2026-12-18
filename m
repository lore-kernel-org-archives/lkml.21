Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634423;
	b=Ly3so9qjLN6fSwV6CGFxwaEaWCSprcP2yz/Hhdx/f6GW+ogLvqSVTvCUcTflTkgCv7qs
	 GUE2C9MYOVCxlGkJMzG90Ys6eNGzYJ1/E0owIywgFYSYh5ublpo+55XfvY06e5Ss1n0WW
	 cZydJr0mgk73ouBK/bB/Hoz5kftgrja2B7b7jg9+osq/lNyTrRqmXQMshjl8+wAgP1jEU
	 /a2rVMIoNXa4SoSez/FMKuybxB6j3bVx88bL6Ok2GH9FS53G5McPCpkpvVeYtFr4pjcpM
	 RyAqT2N6Pto1YgmsBvR0sIj/Sm2l5N/8j5G/Nasz+O8lBxI8Bk5OkQPP8/W9mosVD4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634423;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-MDID:X-PPE-STACK:
	 X-MDID-O:X-PPE-TRUSTED;
	bh=kZcGQ5rpFDawGmEvI5RdmW15py4pKpbiYEyFCSkKlXU=;
	b=rt97ZkKSKR/jc7EhQzJbkElsBtZbSKOrdLSOtbqfJKrVrHFQHTN3ytm3FSvSDTvwTuRe
	 uGLNbmzpqHKuHtNzaZcBWwszuvFo6/6W9K9IC46MlAm3pfXfqLgpJwonsrzKzpRObUvNE
	 CsrebqYyspVNWDXklpqQIOfkG6w6/0GpjqYHL5KbEk2BilN1mUNYrUiBR7rW6scx0+XQR
	 JBUSQoGWKPhqbPijmXpGEldikt0z3i/Zr9XpExzlv8/DGI73603/iI3yScvGghuL2yZ++
	 L4r6jj4A2gYNGP54xT0FaCcEo5HGPNxYnZT9KBDCLQA3lPZRSgscpPQWdiqcZ/g5yKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=RXuCEPwr;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=hD5Rx+cL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B8DF606A32F;
	Fri, 18 Dec 2026 22:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B8DF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=RXuCEPwr;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=hD5Rx+cL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=kZcGQ5rpFDawGmEvI5RdmW15py4pKpbiYEyFCSkKlXU=;
 b=RXuCEPwrqvFU8lbEwP2FpT7WGmKH+Ap2TCqZUJx5jXvFj9+049dIMZooXmDHVZ0CZWHYmscVCi0wxr5ug6qPXrrlH6e2e9XYMAiIsZWUM/OiguYdDplzjlFdg2Yq4I5DReLfaY1heBANv6bHu67X0suzeCYZck7ccknc0BkSEP7C+btgfUG3LK+/uvDiqaJ6kFbYl3fakqyOfn1XZgPsWmdJOOUAVtvDgjPRs43xTa3jwCO3RyO+YZeq9Sq0d9ubWkvBudRxRHiOAwbVXo+fj6wxIAf+T2g+l7xyOnUbkQKXlAHVkWz1zrnCXAsAgP/tV79j3unCQ/pQmzGIfxaBvA==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11022120.outbound.protection.outlook.com [52.101.43.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id B042A70006C;
	Fri, 18 Dec 2026 22:53:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zF5phqw9dPimXllrGMtJfAmyQwWALrZ2vHX09wOd53Q8AqHsTqkthnJPzLwER8NaV+1EZXv5oRWefPKiUz0GtREuXuw1QdDXb1OQI2/eopuly86jm3PwlFcejl3ug7wuA8YiDiJdG/J6yoJgL+oU3b5ET2nNgV4fODjfc2PwY/qhnH2ZXA6wQyP1wLz2H1OatzAucUNn+B2QsjCiCvFE7RDO8Ncl9JbfdkzLH+Gz2XgRJ/ZVjzism/4KHibhLNZ4tphPnJrLAR0QkDFc1PjxqaShTNE2y3OuynXpGZXZMlq7BInm5ChQ2xlUEJEDUGmz4HgPnV9/w5Yq+kojMg60FQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kZcGQ5rpFDawGmEvI5RdmW15py4pKpbiYEyFCSkKlXU=;
 b=Ws3IDtccSXWB3FeRyG+EnE7FH2RJGXJUteJualkaS9u6a9AryR+aWxvMTU356LnjGEKN9LVoLkcOsQVOporrlmJRzHUxjMSKeo0g7Ho6UWLKDMH4F8wxny0il/nQU6t0UASEoZWen+2F2ucJBP3FYOIyf8dbEH3F3L9P3PaUXqTgw+803A9ItO+6J+YNgGYvFabe0Yd/q2wA8UZ7++FD7/ZRb1PCIG+ti7/nSg3Zn6e64KKZDSFT3g2Fo3CAjnZAn2t6RfHZmkxeYazZsKP8pIk1r8Xw+nKPbjWwYFUBlDwJusJ9opjIhtBr7YQD3kVIMb8uy7oWozWE2ZK3ONDEkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kZcGQ5rpFDawGmEvI5RdmW15py4pKpbiYEyFCSkKlXU=;
 b=hD5Rx+cLmwqShi5dW3fBsok26QS5wovIlY0dgt5B6+3S9o6iJpmfcxxzNPx2YOxxWa7Kd44fQQuTnlT3wSRfa/2I6z5dupHvYqW/pssGFfNlTR3VYC2sVfcb/+FwFAq/4zqJd5KhBm6aYD1quDzxL3n6DKp0Rqo0pj7MywLyuKoRUwnXC2GOcM8NGSCeNNCGpJyc4WFWaRIfkZgau9tfvy6uLD04yi0ZvQo94m3zKMasH0I/a831lxMnGEbChOgYUJKU4tOLmpPmqW00sbkPj0te4rGtvhyh0wQZXnG/rYYg7+UhELoGqsZFubjooa+kyb+/Zz0bH9EPEObTKGSoog==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by DS7PR20MB4901.namprd20.prod.outlook.com
 (2603:10b6:8:97::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.9; Fri, 18 Dec
 2026 22:53:37 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:53:37 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "jiri@resnulli.us" <jiri@resnulli.us>, "ivecera@redhat.com"
	<ivecera@redhat.com>, "vadim.fedorenko@linux.dev"
	<vadim.fedorenko@linux.dev>, "arkadiusz.kubalewski@intel.com"
	<arkadiusz.kubalewski@intel.com>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "robh@kernel.org" <robh@kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "prabhakar.mahadev-lad.rj@bp.renesas.com"
	<prabhakar.mahadev-lad.rj@bp.renesas.com>, "cjubran@nvidia.com"
	<cjubran@nvidia.com>, "Oleg.Zadorozhnyi@devoxsoftware.com"
	<Oleg.Zadorozhnyi@devoxsoftware.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net-next v18 13/13] dpll: sit9531x: model the inter-PLL
 sync line as a pair of pins
Thread-Topic: [PATCH net-next v18 13/13] dpll: sit9531x: model the inter-PLL
 sync line as a pair of pins
Thread-Index: AQHdicHKptRocA8NaEGfYDIXyMwua7daKhyAgAlHkQA=
Date: Fri, 18 Dec 2026 22:53:35 +0000
Message-ID: <20261218225328.60623-9-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-14-arouhi@sitime.com>
 <179712425979.3136.11423013831937105027@kernel.org>
In-Reply-To: <179712425979.3136.11423013831937105027@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|DS7PR20MB4901:EE_
x-ms-office365-filtering-correlation-id: 1b1a01aa-d03d-40e1-f8bf-08df5d59c0d5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|56012099006|5023799004|4143699003|6133799003|261009223027099003|3023799007|38070700021|18002099003|22082099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 EviN0upDFEe0mm00aTcdEje98OSmyxvwS8Gc49gzyJv+XsDRXeuqNDwVPZInjTP0rY94j0+0HNTOiuaK1m4QFcFK0fEXEgjJpulEkGB/TqqNxXCxw+we5ZFoAitmjLzmgcDcoET8kyV33YEOxnET3TE5xk5n7ElBb8KY09b9yPwEensH1ksfhkZ4LQqOl8gneR7uvcbQ0CL41KFmKwf2vmfq03fkizVozUu/tLqT4UPiKTrhkCRsnXuJrCQtKGeUGFwBpYDZ2SJ8+amoL1RfiCV168llnh0kg5UhaeYF1UKjqY+51+hkNArV0imjx5ybGDyj3fWwwQF5ox6Ne7OxhP5H2KybHuSITXOcxcOFe8haAwlwy6K2LFMcAe7b8Qd3Hh5iH6K82WoJEkeG5H5fYEUFGuHYbrvJeC9iwWdf9dejmWajwpTpToUutdf9uJmvgzcOK3q6qEDoJtUozoRhjrGIoe3DvmqfnnvGzrh29uYkgmkbqxIYPscIgoyWZyArV/JpKZ8ykdd2/AaSRz+25EXRk+f2E7u/vFf3Olo7YtVYXgbhaUZnN8adpwQgkwDEiSw7+oKAahLAGq2FIciBn6poNS7l8prbwH6Syj95RCHi884kA8VJ/gx1qgLpt2nr/nr9p4Lei1/PZ/V3eIb8i8VZFzEzBofla0EWZak+kyuC2pKvpRrbdzeaZ8N6OMohgz31HIuKW28blLd32fZnPlAY6nb9ahI/N9QqKP7E2Hs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(56012099006)(5023799004)(4143699003)(6133799003)(261009223027099003)(3023799007)(38070700021)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?h8VChlH9B/i20K4kChUHFo+W1AAzwf4Y2R1geWorysPU3ANVJH+C7dbkTe?=
 =?iso-8859-1?Q?xzkhiYuiPwiWqo/lyPio6G9dvJfFveenra0E+ILtkRy30dOW9IWarn2Zvg?=
 =?iso-8859-1?Q?7nnx3MiJpQypFuAu7UnIMk2pI4xnhF5CHHl4uFaz7QioEKtHqGECbEb1Ud?=
 =?iso-8859-1?Q?JskYZSDVXNcoB1D62mBEAJdu5xALvdnmbS4atBq05zKI3bBeHWHlY1NeyG?=
 =?iso-8859-1?Q?2+nxmFxK5/b8zChgUujZh4fPBznZZBpTKGnXRy75Alv4VZ/RjpCI9wuGIc?=
 =?iso-8859-1?Q?TqWiKCKBLcGbIz27rxd+Le9LE6lsFOvgs/uF0+lLqgy7vM4nAgipbJnoyZ?=
 =?iso-8859-1?Q?G6hf2ti0/Nz/ao58pKguSBy112EhJoVVnt2SWnvun/akGlk9fm5cLRdClp?=
 =?iso-8859-1?Q?Lt3SAc0p7Mmp8i+ZjQRAzoVb8mXFVb/naMX3o/QvfM67D5nXrf+UNiur7L?=
 =?iso-8859-1?Q?A+511/mDjlBkBRUdyf7U0XI6h5dR4WHAYGru5uhbRpYfj4D4jAHJScx+1R?=
 =?iso-8859-1?Q?H5Sf5i8Xq/VBQr7saHrwnQLbpN6xmVCdvt84CKByCskQcLBbF4RnmZBnKZ?=
 =?iso-8859-1?Q?c+5HgFLwpV3RTPmXZ5ppXJ9CnWe54EQHqC7iI+Id57/BAvuh8LzTqt3Xhq?=
 =?iso-8859-1?Q?oF+zzGW+t1fwMAUgFp6g4ZBfnTMg+Yf5B0DXtA1zeyS3UYcoa68shfHLRv?=
 =?iso-8859-1?Q?5nZfFGj1t+XV6+Xi7s52MxG6HvM/ChZwAyBtZHj4Z/Y4KQe2KUQ49rlsi8?=
 =?iso-8859-1?Q?8ylv3jgC9eTkngj//GEwgGsUCE86YUMOHfKLgHKD0dZpIQKDGDnlWRKy++?=
 =?iso-8859-1?Q?4Tg8fkVQHRgU6rWWqFyUerVEM01KpGyn4eosKqndP5gHXVlwvrfgM+L+MO?=
 =?iso-8859-1?Q?v9S/ZE76Zr8aQHelP2FU3uU70Ezb1d25/Gh11XDCOLtQKwzKMgNlZQ7k6v?=
 =?iso-8859-1?Q?30nUvMiB2DxqsW/sc6DbKy9vWi5iP/jarMj4j6yAhAYe6hvBuRbl1+p6LU?=
 =?iso-8859-1?Q?tHyHICk/Nxc89jwJA5RyhrKKjCGFu5dsQ+4JrCOtHFj+mJKw9Nz8BM4e2p?=
 =?iso-8859-1?Q?LfQyEWINJv1hnJxMo8cN+AWL6tS3gYWUdrSrX777jtxDaN2vhy6+07CKRd?=
 =?iso-8859-1?Q?di5wq+hISpMQPBUMxZjGvnXzIZm2MH9DPAB6wBr+Ao3D48U5lb3oFz9F9G?=
 =?iso-8859-1?Q?9WvmXbnvOArPKVjWwHwJmTjJxT/h6tiQRv7UW++8kyETPAZnlVjyQq32rz?=
 =?iso-8859-1?Q?RvX+5jBSFSQsqz1Iza0qmtb2oKdI3yjrcK/oiM+T7ywa5n+01vex+DQyTN?=
 =?iso-8859-1?Q?ZGDvmE4xcg2U3R2TnfWjMfN7RAUYKqnbFLJWsRECyoiv9aYHPMVgz+tAq0?=
 =?iso-8859-1?Q?xtVMXd5nAlsC6k20P8Osm1PivVWGFm1fpliwZPEHAWHhwdZpndeoLtbSUr?=
 =?iso-8859-1?Q?L/kZ2N0K58au2RqdIVYDWdr121SjaIuQKJgusFMv5/zRNFBC8pZ6ovqcdN?=
 =?iso-8859-1?Q?risRBkdo1R6haKP0+2ZfZVA76Spe8Ns8/wg96Wo8GjAdKBwkxcZRm5FkEc?=
 =?iso-8859-1?Q?dnpRI5edYow/DIy8t9Tvi93oiZ4W4nuU+0/uLIvE8uphBXa+DlVYIavF+4?=
 =?iso-8859-1?Q?1AiJCBmAwwUs8ZQyKj3mW2dHsuSPEJ6EBeS+/2fD/sCpQYNBxTBd5TKLTj?=
 =?iso-8859-1?Q?jyAez7yKxwNy/Mj2QE091+Zr7BqJCzF/gp5wv+zXk8tV+R24jazbR7qYU7?=
 =?iso-8859-1?Q?AWQ1VDPnVxVUfrwI687XSGR3FoXRJyD2wyd04myj7mxTie?=
Content-Type: text/plain; charset="iso-8859-1"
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
X-Exchange-RoutingPolicyChecked:
	bqe5fHFt6Gr004loEPCqvSQexLS7gpZPXBEahIfyotLlQtdT7Qx3xEE4YUa/30btkKPh4KLa1loscBH7y3c31M2UUzJ5p2WyisdvjA5+xE4Ih187fvGXqBMR4E3jBv1xTbmo7MFGeO0QMEt+GIxoYNNdvKxcesdvJsO2i7TGCz7hfzerEFRE9GKjAd6EsXFzWZ63z7q350Hm3/STg+45vvDUWPWtm/0qXHXjXn9w/n1wXxGwCNmSYSLXPMek5gAslQXWm0Q7IsjS9CkyxgbgNptKKNXRZa7J+Gm52PEh0+zBtDJ2xEBDv5VN40lH8XC1A9ZJUnL2/XiUukXHOFaNpg==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b1a01aa-d03d-40e1-f8bf-08df5d59c0d5
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:53:35.6910
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: sg6BYl/VPlPozzJK4eV+qcnPOJQTBEXDEIyRKRFrU3rNllo6Csv7c7ktLLEwPkUSMLXdOpGjZ+WKJHRQ/KXcJg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR20MB4901
X-MDID: 1797634421-m4zkc1gjRM7E
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797634421;m4zkc1gjRM7E;<arouhi@sitime.com>;5de2396b9b83917d02f0372d9ae54394
X-PPE-TRUSTED: V=1;DIR=OUT;

On Sun, 13 Dec 2026 01:10:59 +0000, netdev-bot+sashiko@kernel.org wrote:=0A=
=0A=
> > +	sitdev->intsync_src =3D pll;=0A=
> > +	sitdev->intsync_partial =3D !enabled || !on;=0A=
>=0A=
> [Severity: Medium]=0A=
> Suppose a pre-probe blob or another I2C host programs INTSYNC from PLLB=
=0A=
> with a valid divider other than the script bytes. The part drives the lin=
e,=0A=
> but this code records it as partial. Does that affect only reporting?=0A=
>=0A=
> For a partial record, sit9531x_intsync_driven() returns false unless a PL=
L=0A=
> is already locked to INTSYNC. sit9531x_prio_src_live() uses that result:=
=0A=
>=0A=
>     if (index =3D=3D SIT9531X_INTSYNC_PIN_ID)=0A=
>         return sit9531x_intsync_driven(sitdev);=0A=
>=0A=
> That result feeds sit9531x_prio_top_live(), sit9531x_prio_activesel_pick(=
)=0A=
> and sit9531x_reselect(). Consider a destination PLL that lists INTSYNC at=
=0A=
> top priority but is not yet locked to it. When its table is committed or=
=0A=
> reselected, could a lower-priority live source be latched as its active=
=0A=
> selection? The part only switches on loss of signal, so the PLL would the=
n=0A=
> stay off INTSYNC.=0A=
>=0A=
> The PLLB source pin would also read DISCONNECTED, and every destination p=
in=0A=
> would report NO_SIGNAL. The only recovery is a DISCONNECTED request on th=
e=0A=
> source pin, which overwrites the profile's divider with the disable patte=
rn.=0A=
>=0A=
> The commit message documents the partial classification. It does not=0A=
> mention the effect on the active selection written to the part.=0A=
=0A=
The driver counts the line as driven only with the documented enable=0A=
bytes. A partial source is taken as driven once a PLL locks to it, also=0A=
for the active pick, as the comment above sit9531x_intsync_src_detect()=0A=
says.=0A=
=0A=
> > +			rc =3D sit9531x_pll_small_update(sitdev, src_pll_idx);=0A=
> > +			if (rc && owner_kept)=0A=
> > +				*owner_kept =3D true;=0A=
> > +			goto relock;=0A=
> > +		}=0A=
> > +	}=0A=
>=0A=
> [Severity: Medium]=0A=
> Can this return 0 when the page-0 small update failed? Take PLLB in the=
=0A=
> partial state "global enable set over the whole disable pattern", and a=
=0A=
> DISCONNECTED request on its source pin:=0A=
>=0A=
>   write SIT9531X_REG_INTSYNC_GLOBAL with the enable cleared  -> ok=0A=
>   write SIT9531X_REG_GLOBAL_UPDATE                           -> fails=0A=
>   goto restore_global (in_window is false)=0A=
>   reopen the debug window, sit9531x_intsync_page_state()     -> off=0A=
>   if (off): rc =3D sit9531x_pll_small_update()                 -> 0=0A=
>=0A=
> The original GLOBAL_UPDATE error is overwritten here. The page-0 small=0A=
> update, which the code's own comment says "applies the global enable", is=
=0A=
> not reissued in this branch. The restore && was_enabled branch does reiss=
ue=0A=
> it.=0A=
>=0A=
> sit9531x_dpll_intsync_src_state_on_dpll_set() then takes this path:=0A=
>=0A=
>     if (changed && !rc) {=0A=
>         sitdev->intsync_src =3D state =3D=3D DPLL_PIN_STATE_CONNECTED ?=
=0A=
>                               sitdpll->id : -1;=0A=
>         sitdev->intsync_partial =3D false;=0A=
>     }=0A=
>=0A=
> sit9531x_intsync_readback() reads SIT9531X_REG_INTSYNC_GLOBAL, which hold=
s=0A=
> the written but unapplied clear, and so confirms there is no source.=0A=
> Userspace sees a successful disconnect, but the old enable stays applied=
=0A=
> until some unrelated page-0 small update. With the partial record gone,=
=0A=
> PLLB's destination pin can also be made SELECTABLE.=0A=
>=0A=
> Overwriting rc seems right only when GLOBAL_UPDATE succeeded and a later=
=0A=
> step failed. Should the off branch reissue GLOBAL_UPDATE, or keep the=0A=
> original error when GLOBAL_UPDATE was the step that failed?=0A=
=0A=
Fixed in v19: the page-0 update is issued again before the PLL update,=0A=
and if it fails again, the disable returns its error.=0A=
=0A=
> > @@ -4417,13 +4971,13 @@ static bool sit9531x_dpll_pin_is_registrable(st=
ruct sit9531x_dpll *sitdpll,=0A=
> >  		if (index =3D=3D SIT9531X_MAX_INPUTS)=0A=
> >  			return true;=0A=
> >  		if (index =3D=3D SIT9531X_INTSYNC_PIN_ID)=0A=
> > -			return false;=0A=
> > +			return true;=0A=
>=0A=
> [Severity: Medium]=0A=
> Both INTSYNC pins are now registered on all four DPLLs, with no check of=
=0A=
> sitdpll->id. Is that intended for the destination pin?=0A=
>=0A=
> The commit message says the input pin goes "on each destination". The=0A=
> comment above SIT9531X_INTSYNC_PIN_ID in core.h says:=0A=
>=0A=
>  * INTSYNC, the inter-PLL sync line, is two pins: an input pin on the PLL=
 that=0A=
>  * locks to it, numbered after the inputs and the xtal, and an output pin=
 on the=0A=
>  * PLL that drives it, numbered after the outputs.=0A=
>=0A=
> Only PLLB can generate the line (SIT9531X_INTSYNC_SRC_PLL), so PLLB's=0A=
> destination pin never has a usable signal. It is DISCONNECTED while PLLB=
=0A=
> drives the line, and when PLLB isn't driving it nothing is.=0A=
>=0A=
> sit9531x_dpll_intsync_dst_state_on_dpll_set() still accepts SELECTABLE on=
=0A=
> PLLB when no source is recorded. That puts a never-driven source into=0A=
> PLLB's priority table. A later CONNECTED request on PLLB's source pin the=
n=0A=
> fails with -EBUSY.=0A=
>=0A=
> The shared source pin advertises DPLL_PIN_CAPABILITIES_STATE_CAN_CHANGE i=
n=0A=
> sit9531x_pin_props_get(). Yet sit9531x_dpll_intsync_src_state_on_dpll_set=
()=0A=
> always returns -EOPNOTSUPP for CONNECTED on PLLA, PLLC and PLLD.=0A=
>=0A=
> Registered pins become uAPI, so removing them later would make them vanis=
h=0A=
> for userspace. Would it be better to skip the destination pin on PLLB, an=
d=0A=
> possibly to register the source pin only on PLLB?=0A=
=0A=
Fixed in v19: the source pin is registered on PLLB only, as zl3073x=0A=
registers an output pin only on the DPLL that drives it, and the=0A=
destination pin on the other PLLs.=0A=
=0A=
pw-bot: cr=0A=
