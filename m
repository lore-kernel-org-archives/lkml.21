Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634777;
	b=JXMl6opsYTMA+LcWBNqZMr/v5htAfZPEu4IQ6dgmvNoWrLnkdVenaDEL3IfwPfJFZIeN
	 v/vXhHT7JxHnEuR/I75EzRYclON8T4l9TCfXWLbwqr8pDBYUZ+XgJWKFCU0UBqmwXwtnx
	 TVFxtPWCEklC5kVzqBMgoXEYqk3kc5O2VPHfSsych4Tbs1rD26fX7IomcoFbpNh+1FAe/
	 Vr9tA+NUvy1sL2YkEhOr5ClcprnBQkAY1NjUZtAX96wEWy/bV0ksHJNE3xwXVO+EMGHUU
	 IYhVwniVRdvq0pXnSkiWMv72GgdG8rn+5pxtANpTH0mDzkAtFAesgWXrjzJCDdIj3VA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634777;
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
	bh=7ajwQ3+SC3HUCzBCRgp4yis1WkABC9Pgzhm4LmIR4AA=;
	b=AbE7kSARy7wHeG/mpc8jsS3jyo9rBpnKIJ5Ud55ORS2BBu1sfpmzVarf6sQCyOdTMpQR
	 H3OO+Gr6Bvmhls0XVlwGUbZAmlx8Fkwq9VuEywTJjha+yuBNICn/04y8gUrC40keWaj+e
	 pNrED84dEPtI9O5JOLZ791kQNkfFnodJUz9ewlOKWCdq2VPIE4xdFy7ozrZlofbowqEBy
	 Fid5QAh4OexEgaroGaqi5fWIDt33VCojaifYCYhEtL7CLeXJSBpPLuCFLeKcC9Mf89VoC
	 VMPU09W2+smesU5if0C/NygsFdKGYk1FrBdJU0DDTQC2b6ilt5DAXriRbc+zH1/jYZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=hsJhmxyh;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=JVm+oFgj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A50D4606A68D;
	Fri, 18 Dec 2026 22:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A50D4606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=hsJhmxyh;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=JVm+oFgj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=7ajwQ3+SC3HUCzBCRgp4yis1WkABC9Pgzhm4LmIR4AA=;
 b=hsJhmxyhGtyQpJLUmWs+0KOFuEz13A5L2v1AEaabM4dUmic72gUKwwxEZE/D0pCX2dIRJ2gNq/uxEoBFkySfEYkRbiGhJftX/lh1nwfL9wwP0r4anVI1LPvxIiaZnoU3X7qagLZ8Hdb8aTJCeBtnyFeGbxnkNTBHXMSN0GDcVht/deE55JKcJyA9DH7kmCzPBLbWZpHSXAoDBL7cifTG7JcTISyuhFkAp0AzNkzeTHwfmjmPPboiUTD3BzvefFjCslX+GQOL9ys9spJpn6WDHxt7+j+dalPderm0YhBrWqwBX+nRzGoFQNVN6pio1j/1BIKtvRWtWF8Cwu61tb2xxw==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11023137.outbound.protection.outlook.com [40.93.201.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id D962DB00064;
	Fri, 18 Dec 2026 22:59:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v097LVqXWJrIyRpLi0sY/zxW8Nc5ksh0b8XElATLB+OySMxFne7Ymv1Z1q5HPUzBQ0GC87Qb0PIqkr2Fa6lZb9j6cywihAgpMwZjk7xXNM1HB9oEhuraJRJKIRWBJUV/YZGqJU4i6oB7lDvjALYc+RPy/zJ9LOOhVCPBDLwe94FnxRhEIggyX8kvt4tCkdClji5IVden26GGJ6n4/6B+SjRe9g2WrF/z81XKnZp0ILktNeM7n7SCJX/u8OlaiH5/7Mc6o4vmLnXX2F3zM+9KU+f+qqyDaFHlp2fRq27TFBEqAp0Gs3iQnzsT0fEEZC2o5EO499lhtN104lFi1fVHlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7ajwQ3+SC3HUCzBCRgp4yis1WkABC9Pgzhm4LmIR4AA=;
 b=Bq1eq46ZiuUYrGF5cfTvtsUleYLRcY8hKyTOJ/JIHPU3MmLXGjCMKsrX7gpcPKDu1QmM/GPZwcxpnx28VswAR1Q9utP+cY/wSRxvAA7npzYrPw0R3OJ76eRm4ZRdcGX1ogqwFB9ZGgeM/8yIM0Ve4ZHk5vnhhi9Eoq4GZtRt0SJQ2BmWhjBTjOMsjhSyDWHYavZ1+eB06hlQIA0oM8WKZZAG12KepH6brv0YSbfL2n8jk2vYx15MPvIJa23jvNSiCrMQD/Xh7OPrKQJIckWIWdLdmbKUkrWLiBfzsrM9SuS02+8sJ9492RFsoo89KJlMz2MZen8mlgEqNygzHloj2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7ajwQ3+SC3HUCzBCRgp4yis1WkABC9Pgzhm4LmIR4AA=;
 b=JVm+oFgjzqF/kBzi0JsXU5K8A3NnU3FArA1rSVQshADeMDCzWc6BREsC1G6WHNdVBvEkfwHjVDs978XNdPxv0WVVIPwjRPPfKj94z/KcBLpqcpspjQX5sMbBVsqxQ0y4VdDEWnI9Iob0ELvWdQ7R14ZCNNIaOnTxkuodKbMvM7T5ogJVzgU40vAXyq8Qv4hAP7PvJ7fG/xo3GxcP4khBe0NQFZQN0oiuPbrlkEtolQcrveCtVLtw3/duvIMgngo9Wtb7fcfZrGI1GVVUorEP1+TaOzA7VObdbzJdCiMXgqphzfW6nayM2ZYf7qMlkyC2GzQtHIDi7a88n7GHKME4pQ==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by LV3PR20MB6848.namprd20.prod.outlook.com
 (2603:10b6:408:20d::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 22:59:27 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:59:27 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "jiri@resnulli.us" <jiri@resnulli.us>
CC: "ivecera@redhat.com" <ivecera@redhat.com>, "vadim.fedorenko@linux.dev"
	<vadim.fedorenko@linux.dev>, "arkadiusz.kubalewski@intel.com"
	<arkadiusz.kubalewski@intel.com>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"horms@kernel.org" <horms@kernel.org>, "willemb@google.com"
	<willemb@google.com>, "robh@kernel.org" <robh@kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "corbet@lwn.net" <corbet@lwn.net>,
	"skhan@linuxfoundation.org" <skhan@linuxfoundation.org>,
	"rdunlap@infradead.org" <rdunlap@infradead.org>, "donald.hunter@gmail.com"
	<donald.hunter@gmail.com>, "lgirdwood@gmail.com" <lgirdwood@gmail.com>,
	"broonie@kernel.org" <broonie@kernel.org>,
	"prabhakar.mahadev-lad.rj@bp.renesas.com"
	<prabhakar.mahadev-lad.rj@bp.renesas.com>, "cjubran@nvidia.com"
	<cjubran@nvidia.com>, "Oleg.Zadorozhnyi@devoxsoftware.com"
	<Oleg.Zadorozhnyi@devoxsoftware.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH net-next v19 02/13] dt-bindings: vendor-prefixes: add SiTime
 Corporation
Thread-Topic: [PATCH net-next v19 02/13] dt-bindings: vendor-prefixes: add
 SiTime Corporation
Thread-Index: AQHdj0NuDxhuFxBJHU+H269vrmuwZw==
Date: Fri, 18 Dec 2026 22:59:27 +0000
Message-ID: <20261218225925.63198-3-arouhi@sitime.com>
References: <20261218225925.63198-1-arouhi@sitime.com>
In-Reply-To: <20261218225925.63198-1-arouhi@sitime.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|LV3PR20MB6848:EE_
x-ms-office365-filtering-correlation-id: 69a86f78-d730-4b2f-2c10-08df5d5a9135
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|18002099003|22082099003|38070700021|10067099003|261021121427099003|261022113327099003|261102123227099003|261026121527099003|261009223027099003|56012099006;
x-microsoft-antispam-message-info:
 8WW2Hw9Y5STFlpCBZdHdBaHb2E7SMdXcJuYxgtN40HxUrp1K6/Rx/yV3ogOrk9FJD1+UsO063wwMLT2fgKFfWiAM8NIez7ty6AeRkVEGOeNwOvmg4kNxScW4wwq28jT0cTz50x4rGU7LHqotBYoXCj327qsnRFnVJK3J/fR+jKX+6OSXRbT+MR35xmBjDjDE6SMrwRdyXbaQttsLus537TO9/26i70cGt8UnfgBHvG4SRb+dJmILKix3yjSw8p5p3umjLvSogHZiywzEqJPVIW9MzZkUxdoQmsp57WdaocGRoBHtZfMgtkR17brdNE/TioMs3MLxReNPiqvfTMZxQFUCUvH99J23GTATkE/OqnsH7gF835qekDDhPmXMYofXW3PhE7A4SpmYNrNHe08SdMWwxFIZeWTh6RjQ7yKNbY6fIAOurpmV9b/KQ4g7X2A/lB4YYVjX0Z8FtoGzznCyha5H2LtawnaHEnxmuctzlQtaZwj3qy+R2KcRIhys5b9Db9PTSz6YcGri8SouCskCrg3on7MniELWQQX3iEQXbmAiSTSGVbKNi4Sc/NoZ+jNSma7FElOe+2G7hp+FYx8IRGzEOr21Cqbx78FIzbmF2io8+OX/Pc7678rOty01rNs01eJcUFZowacYseW7hBW0y5G6IxfJ7wdtUGLYAMTwxdY2ScRp/LoWKrmaFu3vXNxwGnsgthxrKCgUwBDKWw9HESBTXbFhCnjvvs2KfezULS4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261021121427099003)(261022113327099003)(261102123227099003)(261026121527099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?OxIXLEnO19KRb6QnNJ+T1qb08zhfPyeln1toQ04zeoKS3MOlvWNBSOtkxY?=
 =?iso-8859-1?Q?TiVSR4lI4bZ/0lJ8O57L/K7WyB6++CP3Me6u4Ex/4E6v3T7M5XQaXWvI5c?=
 =?iso-8859-1?Q?/dzCOyGAGWtHai2LdpuO+MHQP865uWE1coM+2+xXxPAUuK0TX8ZB4D0kVz?=
 =?iso-8859-1?Q?nXFksceSJT1cVBIwx+SrkWJKgUQBP/j7fwzI8nsnBSJQlATldVQCkSQkeS?=
 =?iso-8859-1?Q?FdxSoUdaeOyBV+ggcK4REDK3ePagthwu4aT2UuPHWbKgipqxYaln/77i40?=
 =?iso-8859-1?Q?IXEltUbmKXsQyIUDcdBHJmSmo4PtHBeAvsmUX/L3iCX8MXuLclBFwCXz7f?=
 =?iso-8859-1?Q?kolaHVmxGUHzsgn+CRSiws8yYqU7Oq39JnnptMNcneJ1DZRd09kLiXW+Wl?=
 =?iso-8859-1?Q?wduFoZnB8rLhWhyOAeXzrA30rpPB1UqIBeUHot7DKUBNpGawbXPU3L56+k?=
 =?iso-8859-1?Q?XYrQR6LVzsYdubunGyOXx/tiH4Yh24L7uJZYwfwnYsE74woi6+IOTV78v5?=
 =?iso-8859-1?Q?h7+0QEwduNop0ES0yQZWiiVFQ/6uFu7dByvTmGAVkb2j1Tm0+Fh5E7imVm?=
 =?iso-8859-1?Q?acMq9HOd3PBpBsBQvAJNxO/imtUyC6hM5fm1RXnYp1XiTWt2WIYg/YvrDl?=
 =?iso-8859-1?Q?Cm8eZwT7uGXUBmOE6SNmBWl2QaeLmp4+CKu0zMcwRzf4e3198VQQ6d2iph?=
 =?iso-8859-1?Q?biDa/Splozukei3gJXrKSDL/Q1jptwRn1TtdkZo7trilMjQFhXQk8fflK2?=
 =?iso-8859-1?Q?3gHZ0YyzxI7t+272JcKZpDf9MDldKWzGbggzf05tXl4LTrKP0uOCNZy5t9?=
 =?iso-8859-1?Q?wGCaHbsLzARTAQ6+H/Ucvi3X4SoUJ+CH9IGo2Mg3voBx6AjBIDYheX+yzT?=
 =?iso-8859-1?Q?FsiC3SW9T4aw722OyKZ4MjnopB+CyE9Y54jI5kJ3YeD2me4JzBf44piBpR?=
 =?iso-8859-1?Q?7dRdrKgL2HmFGgksbLz4zEFeFxSBIlNK/ACrNGlXv/T+86Ra4aWKYJlW7T?=
 =?iso-8859-1?Q?FkQRCasPOOdP8fEmNd1spLZBLS5C1U/mLkDtjFESJlm+MKrRKL4XKk3PTN?=
 =?iso-8859-1?Q?NSMPyEmDyMfaTre5kEqrkoU/w6fEOhwMJirdih0Vi2WTsSK0kT9IJ2Oxfe?=
 =?iso-8859-1?Q?TFynerSg0Zhv4w8Lxgm+myq94Y3h2HjE5mtLGxdWd6X1eofZ7+lZVolN7W?=
 =?iso-8859-1?Q?RX09mS1QpuJ9dag7s4QNNIZWSH25O3Vx+dW27rBxxroD0XDDFEOu7BHnrg?=
 =?iso-8859-1?Q?y/XGWhP3s0Lvmx6N11VOKqJS4FSfNAZXUDIkXBJE3C819snAgwUxCn0E9T?=
 =?iso-8859-1?Q?6ysFr3DRRp8lwGlPiLAtpIyGHVr2g2s9LFhy6wMNXTBRm5bmMJ4EZP52Mp?=
 =?iso-8859-1?Q?hK+rgh/hrBmWUZop04rvuZYznjS+rRvp4QdENLjZa6tlxGJC01DGJOWKQv?=
 =?iso-8859-1?Q?vc8f4fUZ2cqKwLshQQiHeCqxiyXWn/+cthpP++Bf/GC4lie8NdhgcoH5et?=
 =?iso-8859-1?Q?QIg+FD7mRdnUOoI7T6CSr2KaGhr3yEBmfYeh7mv1AbzRbwexyy0lTXbNKf?=
 =?iso-8859-1?Q?ghWM4ej4HkzHY5YYVJ+t73slAXOncXaw0YwIFmoT9k2KI2s0RQz3VSAJX7?=
 =?iso-8859-1?Q?LcsLHr5Jn2bN696h80V8tcFAjheoizI3Mv9jRXcRAEEh+g6lUsIK7Vlat3?=
 =?iso-8859-1?Q?sEhNIXy/Okm8mwBZcUgOzQ1ho61KuHIDH6rPfgHU5YQ/T7lWiunu7qq5AR?=
 =?iso-8859-1?Q?uP0NFfV4KgiATIj9o6t5lmaZkv7+lXopkencS+D1rr8ZU7?=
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
	ICOUWyR0ejY7NquqqP6rJUvt45MDUr8qQ4cfo2rd4HkRbL2HEoDGXq8QAXkrOrDT4A13qL70qhyMl1hXECz5TlvtxtDPXRq6Ji4ANheKo2Gqv3DIeWLN0Rt4YgEbjl7lZ/9C41UDc7VgIb1YxLaFa8mzkfNaA3klAMtvSOwzX74M6bBZUi4n0YTazuZRfwUwqS2VtD0RNFEETh4pLVguRnfq596jzyCo6x7zd2wHMNGkfUxYTeg8MibzumVuIcw+kKve89EIF2F+27KAX4MXXWZyZEwRwImDZj7D/Q2CNr3D/E3KvQGnY5v1co/x133A1qYOSzlvREG9khxu3LIcHw==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 69a86f78-d730-4b2f-2c10-08df5d5a9135
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:59:27.4446
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: jZJAFoLLtG2x4rbfs5X6GEa+8uOa/Lb7sQZATAnUojel7yDzib39SZDLw/sYT3glsDYeiHfR5X6fRnAtSUKS2A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR20MB6848
X-MDID: 1797634775-pQ3s2Fkmfdpx
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797634775;pQ3s2Fkmfdpx;<arouhi@sitime.com>;d2b7ade458c5b96b5086c61304240c87
X-PPE-TRUSTED: V=1;DIR=OUT;

Add vendor prefix for SiTime Corporation, manufacturer of=0A=
programmable clock generators and MEMS oscillators.=0A=
=0A=
Signed-off-by: Ali Rouhi <arouhi@sitime.com>=0A=
Acked-by: Conor Dooley <conor.dooley@microchip.com>=0A=
---=0A=
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++=0A=
 1 file changed, 2 insertions(+)=0A=
=0A=
diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Docum=
entation/devicetree/bindings/vendor-prefixes.yaml=0A=
index 5471a06f93f1..b0f26ab800be 100644=0A=
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml=0A=
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml=0A=
@@ -1581,6 +1581,8 @@ patternProperties:=0A=
     description: SiRF Technology, Inc.=0A=
   "^sis,.*":=0A=
     description: Silicon Integrated Systems Corp.=0A=
+  "^sitime,.*":=0A=
+    description: SiTime Corporation=0A=
   "^sitronix,.*":=0A=
     description: Sitronix Technology Corporation=0A=
   "^skov,.*":=0A=
-- =0A=
2.39.2 (Apple Git-143)=0A=
=0A=
