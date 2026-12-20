Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797792343;
	b=eJEzWbL8adDLbW9yqBPjkRH4Vlmry5yd/FyQEab5Rf21FU9FKYtyjMzkDrxbtCH6XsUK
	 GSzULjQSt63DO7zb2zcwpzGYv97WBeQfXgpTmp65wO5zVbpoAmQCRaEwMy0d8NYyVXRuL
	 Q+owfnZoH1l5hB+xg8p08vn3eN8zanoNEeoApJx2RGr3mDXdZ4DNhMwMafP2PFQLqd3SQ
	 vyBCI/HjLjDo8rXLoQu2U5TgwNWZAXcF9TPJFUXcDX8kW4x7oP/CpXfCav4MV9FpyW0Bz
	 dnsp0VToECi6jqoFsqdAUib8Zs3NHYwn13XUg/RfE2IcEI9aIfzUwOst9zLnlHGQ16A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797792343;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-exchange-messagesentrepresentingtype:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=wn4LyqV1fbGbhZH4tBmiYj9eoG3VzJdtry7mwPCzu1o=;
	b=YwjpdTvUVfDQerUWqmnZ6dyBMDcqSa6dF9rxEdM8rdeyHDgMCs6CJab6cmTGxNaZPaVo
	 iTp+ATB1RpDpAEcetM6RnBhAWnBq7SJE7EYXK3tEt6v2GyUSqdl6xdibBYY6szModec1i
	 KXfZYVdvEONr2c6ps5MXXHSiWkOY+tB9tuniH8zo4Kn2sn5GmAFgWBrXvy4Vy/wLrDARK
	 zZmB/DMMCubRw5T/qTbnr0tLYQI8erNuFAgVdf0mW9Vmrkma6uM+K6DiJbJluO3lGF9UZ
	 2gsAp9A44UQzeNNifu+Lxqz2FPtfJv1tqasWAD1jL8tS8lsjJf/5+moZjFSmZxYHAGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=M2EYNeD2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.65
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19012065.outbound.protection.outlook.com [52.103.14.65])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D6A606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:45:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D6A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=M2EYNeD2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nhDkq5cvgv1cEO6zITYV6d/ZL9YBYwmeRS8bF/JHeE8rxSRkbf9CFnKJgg+wrM58VHQmag8i9P2UnlHY/1r/H9oVBwKSxtjdt8XzM4/k2+YOWrSRyhGI1XZ3gjIAPY5JXiTP0ALJ/BiB9KF0R8C6sHS1/fYMmEpFWXLYn6+TKNpNGwYpx0rT0T4JwCMroxS10KkSyBJRKpp9GAvE5STzlG/6Tm1fe5EpwXOD1KnzCmg90gRrEwU1goHacau67UUtm47eQcECKjsn2jipOSETdJ+2ckW49L8fx9Upo03fS/BEQxBlPeZkdRtPWYqxFQNMsmjjjzJETKmHm96ofRlOIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wn4LyqV1fbGbhZH4tBmiYj9eoG3VzJdtry7mwPCzu1o=;
 b=IFV6GxJr8uyDkP5qFTFRVo8LzX+rX9//L6z3vQQeGWJ2O38fMZbpjLdE1pW7FC2Rg0pdpNgId0fdLIKcu30+lCLwTNF7nYPwEua7r+9IXE8SzOMFaVKYA40LWgRi+IlK5VBRXrCaUe09b4quBznf7+inATuxc1WDwHx7cEfflZEcnHCitMsA63/RbAZWK+pefhU86c1tYb+x0AarZPxmMTXPWuXoITlsYIoNx7Pn5TmQcqpYahHxRClUhms5XL2kcBdtg30qJKuCNwFogItDlICa6iPxV2x02ZTHxyh3e8/Yv4H+iAgGdw5F9BWwH3TVsP2usV2zicDB0qZzEq5PkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wn4LyqV1fbGbhZH4tBmiYj9eoG3VzJdtry7mwPCzu1o=;
 b=M2EYNeD2Y23btktnkxwKfYTNtgoLDf1rNBzIHUYteAqWpYj6hKCswb3hKErPTuGvn7+6GAZS7XaxePPmriscFl1IxFrAdmfaitgRuAiWy/cIk6x3UWqi0S/A3Id77AeOMEkt2SmNu1MpNG4XJNxQDIDDQdIWCL3X+iLvyayjewugtE6fbTMWO7zFiQHMC7pvszELcPIXD8i4+PPVM1wUoho2UOHIOY1X2sZyQ19ooND/7l5xv3TxT5Ypz0/crj9vjylUXhi5YU3nGj6npnLfYqwMdLM+4LY3zHEdeY7mtclnZWgtaLlWsjkPqiEYitT1Ck/aNr1aWaNeDk7Bh9bJeQ==
Received: from CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM (2603:10b6:930:29::14)
 by BN0P221MB0541.NAMP221.PROD.OUTLOOK.COM (2603:10b6:408:164::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Sun, 20 Dec
 2026 18:45:40 +0000
Received: from CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM
 ([fe80::bde4:f456:ea01:16a2]) by CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM
 ([fe80::bde4:f456:ea01:16a2%5]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 18:45:40 +0000
From: James Buck <jbuck2005.linux@outlook.com>
To: Andrea Righi <arighi@nvidia.com>, Usama Arif <usama.arif@linux.dev>
CC: "peterz@infradead.org" <peterz@infradead.org>, "mingo@redhat.com"
	<mingo@redhat.com>, "juri.lelli@redhat.com" <juri.lelli@redhat.com>,
	"vincent.guittot@linaro.org" <vincent.guittot@linaro.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"dietmar.eggemann@arm.com" <dietmar.eggemann@arm.com>, "rostedt@goodmis.org"
	<rostedt@goodmis.org>, "bsegall@google.com" <bsegall@google.com>,
	"mgorman@suse.de" <mgorman@suse.de>, "vschneid@redhat.com"
	<vschneid@redhat.com>, "kprateek.nayak@amd.com" <kprateek.nayak@amd.com>,
	"yu.c.chen@intel.com" <yu.c.chen@intel.com>, Arnav Aghav <aghav@meta.com>
Subject: Re: [PATCH] sched/fair: Use the idle hint to bypass SIS_UTIL on !SMT
 asym systems
Thread-Topic: [PATCH] sched/fair: Use the idle hint to bypass SIS_UTIL on !SMT
 asym systems
Thread-Index: AQHdjWg48yoTzhVQ0EuC2RVeSWbnfbdf8QGAgAAnLoCABjEbhQ==
Date: Sun, 20 Dec 2026 18:45:40 +0000
Message-ID:
 <CY5P221MB0926C3C016C2BD0D4C330931BD5A2@CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM>
References: <20261216141724.1653121-1-usama.arif@linux.dev>
 <ayLPWU6u75qIfimV@gpd4> <ayLwN8V3T_Ifk8vg@gpd4>
In-Reply-To: <ayLwN8V3T_Ifk8vg@gpd4>
Accept-Language: en-CA, en-US
Content-Language: en-CA
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CY5P221MB0926:EE_|BN0P221MB0541:EE_
x-ms-office365-filtering-correlation-id: f12a2247-534d-43ad-1fe3-08df5ec971d5
x-ms-exchange-slblob-mailprops:
 cn60g5V53KM6CoYXTTNjh34iAhmnTq1HUxfGbA1RFwRJYRFXDFluA2iE+fqvyOe9YLR542rVHXrAvb6oz06Ij9b6eXoxtS/pZEcTaAhw2X4uVXXY9nGfyiCn+tacaJlDlvHZJv7O1IX1Uucvtm9vFC+Z+WIy9artMOwl7xd1GLHYT9lQfJi6UmMnqPPLdq2ZGVE2C18/vjetmqk+ZZKjOioYmIOP1YnNf1rbBKbN6GnzEnOoLLd9J/3jXRTlPjawie5nHDe0IisyejG/O78Y6d386Sn64O0lj5RcISARRsNXYtjZW6PtCF+rE86CyuhXpl2jbakhB88JP+n2dTQRZgaE1+pT/GfopOQl5wNxPsHPTCHp5VOFFgiSuOfJOXvaGFYh5lyzn9buacMGnwAKayWSC754gsAe9zltcF+qpr99uCXzbyP22knwhPZUBXRBNrRFXbO1Nv7+czFzhddH/BHoJiSrh0PH4C7Mbq037sC4AQjtYDB6qA5KyKWcLiH1PDFJlQHYoIXrqSAnjkHD1uDzCa9R/da1aOqtg0tZ+RcalBTAmPHOp5bD6JRZ1j1tudiIW99Kkxd0jNz5eCiyX22jkuNGfFR+Oz3d47XqRx+25+veOA1J4AAgkCH7KTMmNhj6bGgA8z0wZv0stM9dM9HSOapxdhosUUEsqnRZ8XP7yBJUv1eeSxSLQmYSIjByI0ot8zbHtbeceI7rNdPvTojOOHNpXXN0UmN0N0cXqWYl/zHx+gsyFJkd6d2gCcE8628eXKwpsF5600aBpFXGDaimLWZrIdQX2lm6ftM/aT5RIAbAiHz871pjFCmIARSoGbysnGC2bnJgUXsLBPwYj1MlANbtLb1tviCMhKQ1rWSkwZ6tUrlo/A==
x-microsoft-antispam:
 BCL:0;ARA:14566002|37011999003|41001999006|8062599012|31061999003|51005399006|24021099003|15080799012|8060799015|19110799012|15030799006|4140399003|25010399006|19061999003|440099028|3412199025|4302099013|102099032|1602099012|40105399003|10035399007;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?KkXdKgyCzMp6jDhY0WccktGskP6c8LK+dHK9JQa6M3mYLQLWWQiPZpyp42?=
 =?iso-8859-1?Q?WT8yOjCVAhQLRgNz8jdMxRRHZzqYFrsEm2y8XUbOvxBLHPeGeNKmY9587Z?=
 =?iso-8859-1?Q?l64zHcSmAhGvza9GiSafC53wxm5Cnb4wJp+2zw1vlKb19FULFSm6ctQEfH?=
 =?iso-8859-1?Q?2cGYX7L+TdqRBehWR9kXeDe0gt2ViBWO7OzM+K84eRsGRCNtztht74E5bP?=
 =?iso-8859-1?Q?JCH2c92F1s/KLmQH/v50nc5s5gIHLCxRme2OeR2QkyNVXqeQrxSrhVeeXd?=
 =?iso-8859-1?Q?G6U4U9nZ/UJbGMP4x8outZAXpj0io3IvhItcxkigG7P/LokTCAJx9/R6sY?=
 =?iso-8859-1?Q?iXCPppjK/gqGaUzqEyCCf6RsyZ1y7Wtqhf20Lr+jrqHJRwPxNU/4ZZD01i?=
 =?iso-8859-1?Q?z96gjGEdJVfuwr++XHFMq802JNi45i/kgV/Hr1Uv+46LxlDtxfdTmlzkpb?=
 =?iso-8859-1?Q?h15EqQi+5ZaoLrPuOu8DTuOcotw3+N/8O945RbVIT1jKhVGLeCg1YbLf0W?=
 =?iso-8859-1?Q?Piazxa78BYThmiFPU+NYcLj1YNwLfSKSk7USLxiqozgOfPugCAo81uRsg2?=
 =?iso-8859-1?Q?NIM3Us+L2FrGCYTuTMSGI2oC4oNrfHbFQNpqDWFsW3s12kuz//qBfaJFL/?=
 =?iso-8859-1?Q?qwadM/Q++77TaXW8R/sAEB7uK/cW3SrpC3C5QDwKSiHuiKYSB/sPiB83PC?=
 =?iso-8859-1?Q?q55mmyfecdUfG5IvL7b1yUtk/Dct2EP1ulx6GKZSn/QdYG4NcIq9QNfk5h?=
 =?iso-8859-1?Q?G8BgQY35wl1/i703BP0EIE7HIPCj5jk6UlbaoQusZSRcGaQ4JfLpEnbZSX?=
 =?iso-8859-1?Q?hXf/XiZSAetMgfFa21tGg0toUcVMAJk2iFJOzhRmAP7rl5XRhuA17fFZ1k?=
 =?iso-8859-1?Q?iRfUdbTG1WbWmZFWabfExQEBVgrDaPyHONEolxR3nktO66Cv9xw/9tzpEq?=
 =?iso-8859-1?Q?VCrCa9vnet8aV2lp51smmOVqWIVn7bv0P6i2R7adrbNB7te/yqpPz/0O1q?=
 =?iso-8859-1?Q?RJQYNWEESJfiIN18BbimD1Hp8giOTaDpP05RSdwcmkB5TOqBKdhH2ToeqZ?=
 =?iso-8859-1?Q?IW38QGx/LpNbtlDG8QPb9eEuhdTqR1L7qzEpMWAFaiU1KQC/aIRE11v+Fx?=
 =?iso-8859-1?Q?SwN3qWE3HPUW3QQSu4w85z+YGZYWI=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?Z+9GbACALw+cSEb6YD/gIeOKGdh7MUo8W5vU3REtJFQ53vyf+ydBq/iDoE?=
 =?iso-8859-1?Q?EbqfSGdr7fvqsYov70DHL6DPirjEMb85VBJY8c1G+4e/vyYZmLSjgChE+3?=
 =?iso-8859-1?Q?AzVc8EZ67j7aeCvkRaHAr4sObuzjL+cb0052nzN2gpHv1Y2k9bkTkTY5QK?=
 =?iso-8859-1?Q?HZ2gR02ksXAwMdPEG3AWGffPFUvxdUIn4WmqPS6ZQ8M/9LTiHx0Mzz0IRE?=
 =?iso-8859-1?Q?BNJHBJRoVnLYnEsUoFH86HTkaDmfek22CYDOujdwhiV9DvZLmpcw5yg2qB?=
 =?iso-8859-1?Q?sWE7gtwUsnrNWwyJLShC1j1HJOligZVPEEfQ8DCYqAnXaUdugneyF6Mdmb?=
 =?iso-8859-1?Q?BBXP0eLyJslsLY9l7Y3M9U0jqAtyIA+YIdO/Zb1Z+GkNdKSn/JqZlcMBvq?=
 =?iso-8859-1?Q?Yn08f/lfKlC0wpld1V13IXgsxl4gLhlhw01N4wRD0kxsqOUXxEZyVh+6wo?=
 =?iso-8859-1?Q?0/YUI6DKNhXBsl0GAUaFNGI+DprbZ3Q0p5IncnqQpU6HIuvHWBngM1+J1y?=
 =?iso-8859-1?Q?UH8miz+JS3g6QaMSytW84zJRfdmIrHFnFXJLAOPOJTpymDBSOk+zzeZ4pZ?=
 =?iso-8859-1?Q?d9CgEnIsiyt7z1a+XAyYpo5rAHc3DDhbcdZGw1wGo6p8dI424REIT8nemd?=
 =?iso-8859-1?Q?574SmXhavF4BYDCov3ngieqGRBxy868nmioYhoMMsRGFzJIbhGiIL/rysS?=
 =?iso-8859-1?Q?atGlsUDjA5ilTAq7RP6xxfsoHcpndcKIksqHbaMqbwnEgIIR7NWL6+4Oa9?=
 =?iso-8859-1?Q?PzM9/catFCCWSXEQxN2iDMNmePKj6QI/qkFxmufITzFSFfvx3XRXY9pyJp?=
 =?iso-8859-1?Q?FAI9V1gVRdKr9o3pyI7c6R/EHEtMCO7tjjFayQtPtBk+SOWijVLOgKADgH?=
 =?iso-8859-1?Q?KVqYE8U2CYEuv7k1Es4BuN7pjBn+UgcFVpnS25QwZh4O88nyuCqdxYVstO?=
 =?iso-8859-1?Q?a/i2DXxShBcuEMMUZnV8Uiv6wvwYXfmUHbeOuKXxa3dEGr2pulMvVBoTGW?=
 =?iso-8859-1?Q?tDi0kOcbU9h90qixOAUMQHja0bqw0wl1lhPuMXFKa42HqMwjx4RA6obXu+?=
 =?iso-8859-1?Q?Uu/2qetGpK5rWLqeDWwXg07Asae128X2pWul2kM5ttOiIjFx45ne40q2BH?=
 =?iso-8859-1?Q?dYuGo6kaZOWrxxHHFDG/0vbCNom9TbPWU4Z/LylfY9G63cuvXPCKMOTcyf?=
 =?iso-8859-1?Q?GL7ApkalOu+GLWJy1gLZxl8WZ12Vn21HWv5zOU/96+DPgeFQI8puAn3nsI?=
 =?iso-8859-1?Q?ika670D8JTB1AJBvKtpKD14n4/A0Mje4QDWa31hrJLttMGjkfV73lVU81s?=
 =?iso-8859-1?Q?VAvKpEffNtvYPpsXxves8w0RApNdl8kaNbIq30Dz0THlm7QcaZYlLZaaqv?=
 =?iso-8859-1?Q?9yfbg7LubnnUiAPpv7ZJjLU8mLQRWmd6Nd+TdVpzD1HmQUQMcIm6k=3D?=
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: f12a2247-534d-43ad-1fe3-08df5ec971d5
X-MS-Exchange-CrossTenant-originalarrivaltime: 20 Dec 2026 18:45:40.1065
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0P221MB0541

Hi Andrea,

I tested this on an Orange Pi 6 (CIX P1 / Sky1, 12 CPUs, no SMT, ACPI). The
board has five capacity levels: 1024 (x2), 984 (x2), 905 (x2), 866 (x2) and
279 (x4), so the two 984 CPUs sit within the capacity_greater() margin of
the two 1024 ones, which is the case the patch is about.

The kernel is 7.3.8 with the patch backported. Two hunks needed a hand
fix, because 7.3 doesn't have the select_smt_priority label yet: the target
and prev fast paths still return directly there. The change itself is the
same.

I ran A/B/A, release kernel, patched, release, 10 rounds of each hackbench
case, on an idle board with schedutil:

                                                 before    after   before
hackbench pipe    -g 8   (s)      1.349    1.308    1.328
hackbench             -g 8   (s)      2.541    2.473    2.459
hackbench thread -g 8   (s)      2.566    2.492    2.472
hackbench thread -g 16  (s)      4.970    4.832    4.747

Hackbench is within noise here: the first baseline round ran a little
slower than the second one.

The clearer effect is on heavy periodic tasks. I ran 4 stress-ng CPU
workers at 85% load (5 ms slices), which land on the four big CPUs, and
counted nr_migrations over 50 s, 3 rounds each:

                                            before    after   before
 migrations / 50 s              ~2,660      ~88   ~2,700

Without the patch the four tasks keep moving between the 1024 and 984
CPUs on almost every wakeup. With it they stay put. cyclictest (SCHED_OTHER=
,
4 threads, beside the same load) had a worst case around 10 ms on both
baseline runs and 431 us on the patched run. That's one run each, so it's
only an indication.

Nothing new showed up in dmesg on the patched kernel.

Tested-by: <jbuck2005+linux@hotmail.com>

Thanks,
James


________________________________________
From: Andrea Righi <arighi@nvidia.com>
Sent: December 16, 2026 3:10 PM
To: Usama Arif <usama.arif@linux.dev>
Cc: peterz@infradead.org <peterz@infradead.org>; mingo@redhat.com <mingo@re=
dhat.com>; juri.lelli@redhat.com <juri.lelli@redhat.com>; vincent.guittot@l=
inaro.org <vincent.guittot@linaro.org>; linux-kernel@vger.kernel.org <linux=
-kernel@vger.kernel.org>; dietmar.eggemann@arm.com <dietmar.eggemann@arm.co=
m>; rostedt@goodmis.org <rostedt@goodmis.org>; bsegall@google.com <bsegall@=
google.com>; mgorman@suse.de <mgorman@suse.de>; vschneid@redhat.com <vschne=
id@redhat.com>; kprateek.nayak@amd.com <kprateek.nayak@amd.com>; yu.c.chen@=
intel.com <yu.c.chen@intel.com>; Arnav Aghav <aghav@meta.com>; James Buck <=
jbuck2005.linux@outlook.com>
Subject: Re: [PATCH] sched/fair: Use the idle hint to bypass SIS_UTIL on !S=
MT asym systems

On Wed, Dec 16, 2026 at 06:50:22PM +0100, Andrea Righi wrote:
> Hi Usama,
>
> On Wed, Dec 16, 2026 at 06:17:24AM -0800, Usama Arif wrote:
> > Since commit 61ea17a63719 ("sched/fair: Add SIS_UTIL support to
> > select_idle_capacity()"), select_idle_capacity() returns without
> > scanning when sd->shared->nr_idle_scan is 0. SIS_UTIL sets it to 0 once
> > the average utilization of the domain reaches ~85%, whatever the size
> > of the domain.
> >
> > NVIDIA Grace (72 Neoverse V2 cores, one LLC, no SMT) takes this path:
> > its CPUs do not all report the same capacity, so the MC domain is
> > flagged SD_ASYM_CPUCAPACITY_FULL. A production workload runs
> > these machines at a per-CPU utilization of ~870 (~930 with util_est),
> > so nr_idle_scan stays at 0. Only 7% of wakeups land on an idle CPU
> > (69% on 6.16) and p50 request latency nearly doubles. Disabling
> > SIS_UTIL at runtime brings most of it back within minutes.
>
> I think there's another factor contributing to this. With a utilization
> of ~870-930, the tasks don't pass util_fits_cpu() on any CPU (the ~20%
> fits_capacity() margin fails even at 1024), so asym_fits_cpu() is false
> for target, prev and recent_used_cpu, even when they're idle. Every
> wakeup then falls through to select_idle_capacity(), where the SIS_UTIL
> cutoff returns -1 and the task ends up on target, which is likely busy.
>
> I found this issue on Vera, where the CPPC capacities differ by less
> than 3%. I just posted a patch that treats a CPU as a fit for idle
> selection when no CPU the task is allowed to run on is
> capacity_greater() than it:
>
> https://lore.kernel.org/r/20261216174419.2427463-1-arighi@nvidia.com
>
> It doesn't help when target, prev and recent_used_cpu are all busy,
> which is what your patch addresses, so the two look complementary.
>
> Could you give it a try on Grace, both alone and on top of your patch
> (I'll do the same on my side as well)? It'd be interesting to see how
> much of the idle-hit rate it brings back.

Some numbers from a Grace-like setup on Vera: SMT disabled and only one
socket online, so a single 88-CPU LLC, no SMT, CPPC capacities between
999 and 1010, MC domain flagged SD_ASYM_CPUCAPACITY_FULL.

schbench -m 4, 8 runs per kernel, idle hits =3D woken tasks that ran on
an idle CPU:

                                base  fit-margin  idle-hint   both
 -t 16 (71% busy) wake p99 (us)  127           6        126      6
 -t 20 (89% busy) wake p99 (us)    6           6        128      6
 -t 22 (98% busy) wake p99 (us)   12           9        521     11
                  idle hits (%)   47          47         74     76
                  req p99 (us) 12824       12700      12712  12460
                  rps           7133        7146       7139   7156

 base:          v7.4-rc7
 fit-margin:    base + "sched/fair: Ignore marginal capacity gaps in
                asym idle selection" [1]
 idle-hint:     base + "sched/fair: Use the idle hint to bypass SIS_UTIL
                on !SMT asym systems"
 both:          base + both patches

With schbench I don't see the 7% idle-hit rate you see on Grace, and
fit-margin alone doesn't change it. idle-hint brings the idle hits back
at high load, but without fit-margin the scans it re-enables walk the
whole domain (no CPU passes util_fits_cpu(), so there's no early
return) and wakeup latency gets worse. With both applied, all metrics
improve.

I also see a ~2% slowdown with idle-hint on hackbench -g 8 (pipe),
2.20s -> 2.25s, probably from updating the idle hint on idle entry.

So the two still look complementary to me, but numbers from your
production workload would be really useful.

[1] https://lore.kernel.org/r/20261216174419.2427463-1-arighi@nvidia.com

Thanks,
-Andrea
