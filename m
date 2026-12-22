Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797974993;
	b=1yDgJIvqg0yLxqB7+cirGsMK+3Q4JbCkGeyY18Cr0E24ScA+0F3eFmD5dQWBjpkYlorI
	 aXm3GwHnDNj3w9tXgxKe4CwWy+VYgeXt8F2Jbje5estAk1DI3+r70lF49JHC+O0TTHis9
	 hxVGCDK/vhWpRJpDljW3yVf5HcFVBDn9qFXcffH+njN+iK1N2qYoDrwwBwK70vChu5AeI
	 484SBFHaU+mOfxV/+E7ckzoD5JUq9Z3IVAW40K9NrMhmiLOegw957CN2Mq4K3j8VO5X3/
	 AgC+jBj2HgJXNDp0UehUKK4Kt9Hl2nG9w2VOTvuSvDh6jgIPjEgoowK2XCa8OE71ANA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974993;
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
	bh=uNuOn4XtbmJCP6W+f5HE6THErnm3hh4GvwpdYXwV/pQ=;
	b=tKDtBA51z+MBxuEe5sgbaV24jh3aADxOBLxEZah3/XNwQYiIRfPn2gQ1HDr9ukIsfeD+
	 U11NgKS/5aYrgVAYyjzqJNXBWbT3B7VhvhVXmNaNZjM7BAuhyZL3MTmCtJKzmm/7zkJHf
	 FnW1cIk76gTiPooV1ZP4QrjRltbqgOzs6+JbNIEqEzoZliRpyB/uet0MhDKQXEbPLaGdw
	 O7sf6bkzDSR+nP+ci4F0LXbICPpVjsClbGlZA8DEyC66kRavi/ltWc/pa9r7eNjoW4W1c
	 bNKnhR50F5yCPzsocVx/+A+/UH36D2MlqMZCWSldsrHjBSzD3Na9lPdENwkUsWzdWRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=F6d00+op;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.12
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19012012.outbound.protection.outlook.com [52.103.14.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3760606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3760606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=F6d00+op
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ja13VInuI9g7E25y5udja3UtJsLn0gh7wH2Nz+OQFCsj2G08U7YhN8hDpWFkXJOeluxeEfSP7cphZ4gUG/Bo+IRiQR7wEOQZq9aDaKZQvSh/497YI05rflSd9LSz9hn6vrJnR8NdvUTke8orpL2IuLuOTWW4/kbY7yRzN9MtQUi5Tg3fz68HvLFaNifhJCGVl1Ghwe6BiBGLh+BvpcCN3zyOX0bcLg5BeXKd1zToLSJma5gjkh4K3mad4wG2yVm6WrazaehCl/1LqdY0d++NFXlR8+F1V2VOu4lKTk3xXj4YvALM27ZaEcMmzasZ+LfEtM7OVtJk3LzZW2kPkVOqIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uNuOn4XtbmJCP6W+f5HE6THErnm3hh4GvwpdYXwV/pQ=;
 b=IvA+UJKhxA3SuiJY8/Z4Yyk4+++T+y/Hb7Ud/MmqgawYAtL3D6orT87j2hw1KYfG5BDylLstD+eocSoaUan+AHB8ehFgaC0sLHApVm0WHVaijbAsqkRwh3qkA/wUIOczG1MWPbT7kJLGpRVYIGxbIQL4CQnL5NNAFtX8IhcnDtDnZ6exsjmJEx4imw/0KM3Gf2NeAvqiHpd/oN7UzbJOdTh0FokCjAgKT7LIZduyoYTwSPxTNoRX+p01Hrq3KeY4bRSbNb68ZNaWMpOAAR1NJJjOLtRB99PYhVbXpYq9q+oFmDAfVo4Lv4JuxubynlLaUrjNlN3jU/bAEuhEWAQ4/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uNuOn4XtbmJCP6W+f5HE6THErnm3hh4GvwpdYXwV/pQ=;
 b=F6d00+op8e988iR2lC8QaISILX4lvb47nz1YkguZTtzVbP3mKe2S2N7vKMB657On6JgXnLB/hX//JGW2kkYi70RdqWsFGIVwHZ1Kb9vlbHuRgBwb8FjnkbVstpkb3BvLUCf2wDGvV03RqLo5W07GotiJIakZUpaeS1XH9vZ13WH1tEAnm+rwC04X/GE4H/gvOc61Cgwq2Lk9Ydbg27K2+VAZYYgBgU9P1yc8C7RlNQt5ekIHWT9Mu+AN1b/m/l8tIOVrhlEfS+UJgWJVzO4Te9IVQc5eai9ZInxrTAG55SrEV3XZU+EcuXNJFZ6ca0myFHnziKyFAVeeKz8G7Y3crQ==
Received: from CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM (2603:10b6:930:29::14)
 by BL3P221MB0482.NAMP221.PROD.OUTLOOK.COM (2603:10b6:208:359::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 21:29:50 +0000
Received: from CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM
 ([fe80::bde4:f456:ea01:16a2]) by CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM
 ([fe80::bde4:f456:ea01:16a2%5]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 21:29:50 +0000
From: James Buck <jbuck2005.linux@outlook.com>
To: Andrea Righi <arighi@nvidia.com>, Ingo Molnar <mingo@redhat.com>, Peter
 Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, Vincent
 Guittot <vincent.guittot@linaro.org>
CC: Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt
	<rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman
	<mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak
	<kprateek.nayak@amd.com>, Chen Yu <yu.c.chen@intel.com>, Usama Arif
	<usama.arif@linux.dev>, Arnav Aghav <aghav@meta.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] sched/fair: Ignore marginal capacity gaps in asym idle
 selection
Thread-Topic: [PATCH] sched/fair: Ignore marginal capacity gaps in asym idle
 selection
Thread-Index: AQHdjYUgDxTjKZtOp0uBL145jpoMdbdpmvgN
Date: Tue, 22 Dec 2026 21:29:50 +0000
Message-ID:
 <CY5P221MB0926A993D1794B798A1C0B5DBD58A@CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM>
References: <20261216174419.2427463-1-arighi@nvidia.com>
In-Reply-To: <20261216174419.2427463-1-arighi@nvidia.com>
Accept-Language: en-CA, en-US
Content-Language: en-CA
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CY5P221MB0926:EE_|BL3P221MB0482:EE_
x-ms-office365-filtering-correlation-id: 3aae0b3c-621b-4f61-1620-08df6072b5ca
x-ms-exchange-slblob-mailprops:
 WaIXnCbdHrO+2YmbT5jW+WUSUt4IT5vR4axbnp9arXLiDaVQETrX/iyV2WfHHiblwyno9xxmdGpAbLk748LoFq1/GW1++wVejNQpc3PuwYYwG9YOCHmjLZrLT8+5yGsiaynWwTIzEX0YecH6ZT0LBMmPQ+MWwkjNvK6TsmeJqcitdp5eV9I8wlrGPBrYz5BDdykITROqYSbCR1i15qqopHQo5yNJTHX4d3dlM8h3sqDbzv/NrseEjCqr9kMCs+XSVRlmeuOHe2P1iJTYYs/CR9IKKZCjuT5SC7EM4jKWnvUsEFLJiUhwzuPTovXnp+I+xnHRXY8YsfulkzxurVvSrMNKqET8YxTFt6apEKiPzaPN3b0BYeydgBACMLwAtgrjyEdlpdSflYqKYuM8G/UDxESlic9gR1eCv2Y/qZm/CQ/rb/rRbwQtEvjO7rTj48zUymSPLmwFb+YWdt1m+Yv0lAA5WhoTb8kgi8JwzcFpd1eVCcWBeK14IXUDCW8XpAzPZVdhTikQIWtpJcU2JoLnC4jJtOOG8J3otkIULXKKo0HbZOtFG4Huu1/MH8imzhgthGMIkL4lbTRK/wJNsScs1Ft8dikEqwq7A5HA3TBsHFbcfwvZe02B/tbw+nOSDD1Uz2rAjqfI7d4ekcMykZCywD8AdK/25qz5v1lWP5heJE7yIkewyPfjksg3BTLBatDfPruKWhXPxLNEuf/aXdMfAZVkTnppEvEy9tqa8Swxz2ekx2i0alHMx/0uXNnXVjkkXdzQaiOlIwY=
x-microsoft-antispam:
 BCL:0;ARA:14566002|15030799006|15080799012|24021099003|41001999006|51005399006|25010399006|37011999003|8062599012|19110799012|8060799015|31061999003|40105399003|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?kGfkLpFBQuUWzMgntt17WUpFyIxEUd+1W4noaSpyp4i9dNVZTMFOB6QLUZ?=
 =?iso-8859-1?Q?IN4cIZq20xgP+7TBHlsfvDHDmZ+NA6EmanJni8Qe8iCMf+oPavCB6LrvIt?=
 =?iso-8859-1?Q?F1lDmcsyNnnkyBX84IYbRWWghBCiKCVTbcTTvocLjiht7bLeV5cUFKZdnT?=
 =?iso-8859-1?Q?3ZIPQmhRHsbwZbVliT5c7A+vKjyUalQy20rDpPaD/CG3BRq0hg5dT4l+cc?=
 =?iso-8859-1?Q?Q3NBi0V6/uY97OWK5wSZVYsMx5Fz3rYbZDprLqUOG2zQLfVu2WbqRRWJan?=
 =?iso-8859-1?Q?Y0wB28exSlwbOOHYEaMAAYiAiEQb5vKCmQMtCVcRgbbUtBIXxEVlLDWFtN?=
 =?iso-8859-1?Q?y3oTAD5Y3hiP8jpl2/G/Xa6rJ5RYWooCvPAYDeT96cxtj6reHp5v1o8vtz?=
 =?iso-8859-1?Q?/ZhspxXA5uS2CmJo4Mcnf0/HeD7Z47VTQkjSy0X7Zn/2B/TjgQoXAEuIlM?=
 =?iso-8859-1?Q?TlaW74XtEJQWIqffmY2OM3/Q3Xlxk23ez+8yrEQEe49CbdLqMShuQhusQo?=
 =?iso-8859-1?Q?m0ANjvkId31RpGXQt6oqdKRK/4dzHxXg1rgYHgqa1F0QqMmDP/0MNRI4d/?=
 =?iso-8859-1?Q?HpeCOsPjePQjc+9N0TfG0XUHQm2SZ+DOS+fZv5lRW2Dl4gGgYVtTg8jau8?=
 =?iso-8859-1?Q?W77G98SIll6nyKz+4jg3FLvX6jLaVOy9qNidjcdqts5wYOGK2ntggjDSbq?=
 =?iso-8859-1?Q?vfemuKRDYa0KT7EFw0cuTEeyUdu4mPRa76iah0MslazWxQitG/QcFh2yQM?=
 =?iso-8859-1?Q?r9vpFjlQqGftuicZPUTSX/Lu8eV5e5/BZhmKwZ6qB/JxxX1gZvYt7S3DVK?=
 =?iso-8859-1?Q?tjbhIeGAS0+4JMYDMxzCflEcK6pch23wYIZcTsfdr/6TAFla2egskn77pQ?=
 =?iso-8859-1?Q?CgQXRUk03I0/KSpRyCSH/AmrOeiq50CSO5A9cBoOqS9EIKRTE5mbzVEsG+?=
 =?iso-8859-1?Q?qb+2FoSAEXuVSiBAoFCgXVg5AYMsSAbmgky3jd64kj/ICru/NgUueI/Na4?=
 =?iso-8859-1?Q?TIW3Q8/ta6oOpjq4T7zlDrcl/8VHhtxywQCPPj9awekXML1fnGBqkazfIZ?=
 =?iso-8859-1?Q?vy8Y+zIqbHJO+2cMZ0x+jFY=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?lqrAVSBdvuKqtgnqBrRT2CtuGp5lAy1bKB/zCNEw+tEVhFinCTDXik2py9?=
 =?iso-8859-1?Q?rdC8vZ21Sb53MHZf5jlCK5nEJx4sJE2x44BwEOwpznktFJ55kPVqSZHGFn?=
 =?iso-8859-1?Q?+q0lvppZr3SgGDEqFZ6+eWRnNoaQvgefFzUH5h0DdLs4/ladqD5fqPoMZv?=
 =?iso-8859-1?Q?t85dhijDr2GOOP4TOUwpu5MVMMVD9gjHuXJenELigzmhY7eLV8ymtE5oGR?=
 =?iso-8859-1?Q?MK0Abvzy3Xr/jY5+iZu17L2KYgJE8spV1k3p44MbzTd8LEmBsWI30FthUv?=
 =?iso-8859-1?Q?ujehoYpJdPgrRX9z0EqLcZD6sRBlJdkzr0ZB3rEMlS/SvAYmU8XkVEjTLw?=
 =?iso-8859-1?Q?85g1mLU4iVN4aQz6LLJp0IR1Yb5b3qvnTprXg/pi1yoWecYHV5kA34E7b+?=
 =?iso-8859-1?Q?IQq1ALyqXiZezWpTVoxcrmLKTtjrYGYLsEf6/gr5AfFVQY1z4ZRCiS/4XL?=
 =?iso-8859-1?Q?sBMavpOiSZ4VjdVsJmULbet7aV12IDe0rqhgugwnhH2118gA7Uo5YMPcFI?=
 =?iso-8859-1?Q?dh8qh06h5bn8ucs7JIgils7Gy1vCTihEGqAFwABCe5A0ev0i/Zo6saPTXf?=
 =?iso-8859-1?Q?Yf+v9oyWhnfp/UvnEgmOw9Lxbh+PvbIg4iISeDxEFtXCbwQRVvThbhxk1r?=
 =?iso-8859-1?Q?aMJxru+OgyzVJa8fmcsex2xsUwIGpMea64u7OuoBXXbAtWUNjtgk0c6KTl?=
 =?iso-8859-1?Q?00Y2l938yZuAsa+nJ/Wl55+85ioX2a2Q73aIfnT77zH49XdpVhZDbw6zWb?=
 =?iso-8859-1?Q?dmthHS0ydOtR1TEa9y9M1CLDyH7tsZgaSewwfswAyBttYgsV+ZY+6SzbvC?=
 =?iso-8859-1?Q?QHDSvLiCp66bwTTj4Uk8Avr+cTrXIP/3XYPJ41xec1UvIw6LXYkvPZPzi/?=
 =?iso-8859-1?Q?rU6XxJ9WbSC45PmAW7xgh7/fn8YZ+m9UfaXLQbz+9sBZv1wWu6ptWW4X4w?=
 =?iso-8859-1?Q?mM4fhu3vhqtOHVSSKn0/rAswFw52SK7ZDlv7/YHpF88DasJYoLbTiRECTN?=
 =?iso-8859-1?Q?XKUKyDPci0dHn4kGiyhng4VYyFfV4VmrNdMEjzZjQT/xWkqEZdMZggdriO?=
 =?iso-8859-1?Q?bqKsrvZQ89Of4uY+4upSpPJ2LjCFq79ieSroCbAVwJna+MtBPwviwATO0V?=
 =?iso-8859-1?Q?TjloSXVmPhu0gJQRt5O0TCXwHKHeGPgMYkZ1QS3wHmdzp4ajdziCxvktZK?=
 =?iso-8859-1?Q?VsD7oVh4RUM9Wtt/GUl6/gjNP5Wvw5KFxbIBFhcEjlb1jGR6GavZQ5yrbR?=
 =?iso-8859-1?Q?lcVvnXMo/dSyD55NDvg9nbTxRyqj/Fx96zhr1G1tA9gsZbm8qrbW8i6yTc?=
 =?iso-8859-1?Q?LzX7k2hq1RbEK4DAdi+/FK2vumaHe97KnEwgim4DgeAQ684+S7E0t25vm4?=
 =?iso-8859-1?Q?6SGSNek2b4z123izPIHwzlyRwAvvIe6x4kqH4tSpn5A5etL1B7Fxw=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 3aae0b3c-621b-4f61-1620-08df6072b5ca
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 21:29:50.2049
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3P221MB0482

Hi Andrea,=0A=
=0A=
I sent these results on Dec 20 in Usama's thread by mistake, and the tag=0A=
there came out malformed, so here they are again on the right patch.=0A=
=0A=
I tested this on an Orange Pi 6 (CIX P1 / Sky1, 12 CPUs, no SMT, ACPI). The=
=0A=
board has five capacity levels: 1024 (x2), 984 (x2), 905 (x2), 866 (x2) and=
=0A=
279 (x4), so the two 984 CPUs sit within the capacity_greater() margin of=
=0A=
the two 1024 ones, which is the case the patch is about.=0A=
=0A=
The kernel is 7.3.8 with the patch backported. Two hunks needed a hand=0A=
fix, because 7.3 doesn't have the select_smt_priority label yet: the target=
=0A=
and prev fast paths still return directly there. The change itself is the=
=0A=
same.=0A=
=0A=
I ran A/B/A (release kernel, patched, release), 10 rounds of each=0A=
hackbench case, on an idle board with schedutil:=0A=
=0A=
                                                before   after   before=0A=
  hackbench pipe     -g 8  (s)   1.349   1.308   1.328=0A=
  hackbench             -g 8  (s)   2.541   2.473   2.459=0A=
  hackbench thread -g 8  (s)    2.566   2.492   2.472=0A=
  hackbench thread -g 16 (s)   4.970   4.832   4.747=0A=
=0A=
Hackbench is within noise here: the first baseline round ran a little=0A=
slower than the second one.=0A=
=0A=
The clearer effect is on heavy periodic tasks. I ran 4 stress-ng CPU=0A=
workers at 85% load (5 ms slices), which land on the four big CPUs, and=0A=
counted nr_migrations over 50 s, 3 rounds each:=0A=
=0A=
                                           before   after   before=0A=
  migrations / 50 s           ~2,660     ~88   ~2,700=0A=
=0A=
Without the patch the four tasks keep moving between the 1024 and 984=0A=
CPUs on almost every wakeup. With it they stay put. cyclictest=0A=
(SCHED_OTHER, 4 threads, beside the same load) had a worst case around=0A=
10 ms on both baseline runs and 431 us on the patched run. That's one run=
=0A=
each, so it's only an indication.=0A=
=0A=
Nothing new showed up in dmesg on the patched kernel.=0A=
=0A=
Tested-by: James Buck <jbuck2005.linux@outlook.com>=0A=
=0A=
Thanks,=0A=
James=0A=
=0A=
=0A=
________________________________________=0A=
From: Andrea Righi <arighi@nvidia.com>=0A=
Sent: December 16, 2026 12:44 PM=0A=
To: Ingo Molnar <mingo@redhat.com>; Peter Zijlstra <peterz@infradead.org>; =
Juri Lelli <juri.lelli@redhat.com>; Vincent Guittot <vincent.guittot@linaro=
.org>=0A=
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>; Steven Rostedt <rostedt@go=
odmis.org>; Ben Segall <bsegall@google.com>; Mel Gorman <mgorman@suse.de>; =
Valentin Schneider <vschneid@redhat.com>; K Prateek Nayak <kprateek.nayak@a=
md.com>; Chen Yu <yu.c.chen@intel.com>; Usama Arif <usama.arif@linux.dev>; =
Arnav Aghav <aghav@meta.com>; James Buck <jbuck2005.linux@outlook.com>; lin=
ux-kernel@vger.kernel.org <linux-kernel@vger.kernel.org>=0A=
Subject: [PATCH] sched/fair: Ignore marginal capacity gaps in asym idle sel=
ection=0A=
=A0=0A=
On asym CPU capacity systems, util_fits_cpu() requires a ~20% margin=0A=
between the task utilization and the CPU capacity. When CPU capacities=0A=
differ by only a few percent, tasks with utilization above ~80% can't=0A=
fit on any CPU.=0A=
=0A=
Such a task never passes asym_fits_cpu(), so select_idle_sibling() skips=0A=
all its fast paths (target, prev, recent_used_cpu) and every wakeup=0A=
falls back to select_idle_capacity(), which scans the whole=0A=
sd_asym_cpucapacity domain looking for the idle CPU with the largest=0A=
capacity. That costs scan time and drags the task to whichever CPU=0A=
happens to have a slightly higher capacity, regardless of cache=0A=
locality, while the load balancer would never move the task for such a=0A=
small difference (capacity_greater() requires a ~5% margin to migrate a=0A=
misfit task).=0A=
=0A=
Treat a CPU as a fit for the idle selection when no CPU the task is=0A=
allowed to run on is capacity_greater() than it. Use capacity_of(), so a=0A=
CPU under significant RT/IRQ/thermal pressure is still not considered a=0A=
fit. On systems with clearly distinct capacities (e.g., big.LITTLE)=0A=
smaller CPUs are not affected, a heavy task simply stops the scan at the=0A=
first idle big CPU instead of scanning the whole domain for an equally=0A=
big one.=0A=
=0A=
Tested on an NVIDIA Vera system (2 sockets x 88 cores x SMT2, CPPC=0A=
capacities between 999 and 1024), 10 rounds:=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 before=A0=A0=A0=A0 after=0A=
=A0 schbench -m 4 -t 22=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 (rps)=A0=A0=A0=A0 686=
2=A0=A0=A0=A0=A0 7134=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 wake p99=
 (us)=A0=A0=A0=A0=A0=A0 910=A0=A0=A0=A0=A0=A0=A0 31=0A=
=A0 schbench -m 4 -t 44=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 (rps)=A0=A0=A0 12799=
=A0=A0=A0=A0 13853=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 wake p99=
 (us)=A0=A0=A0=A0=A0 2209=A0=A0=A0=A0=A0=A0=A0 69=0A=
=A0 schbench -m 4 -t 88=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 (rps)=A0=A0=A0 12299=
=A0=A0=A0=A0 12321=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 wake p99=
 (us)=A0=A0=A0=A0=A0=A0 802=A0=A0=A0=A0=A0=A0 628=0A=
=A0 hackbench pipe=A0=A0 -g 8=A0=A0=A0=A0=A0=A0=A0=A0 (s)=A0=A0=A0=A0=A0=A0=
 7.21=A0=A0=A0=A0=A0 5.12=0A=
=A0 hackbench thread -g 8=A0=A0=A0=A0=A0=A0=A0=A0 (s)=A0=A0=A0=A0=A0=A0 8.4=
3=A0=A0=A0=A0=A0 7.73=0A=
=A0 hackbench thread -g 16=A0=A0=A0=A0=A0=A0=A0 (s)=A0=A0=A0=A0=A0 15.75=A0=
=A0=A0=A0 15.31=0A=
=0A=
Signed-off-by: Andrea Righi <arighi@nvidia.com>=0A=
---=0A=
=A0kernel/sched/fair.c | 46 +++++++++++++++++++++++++++++++++++++--------=
=0A=
=A01 file changed, 38 insertions(+), 8 deletions(-)=0A=
=0A=
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c=0A=
index 96e6a3b1b38ca..e0de112008a2c 100644=0A=
--- a/kernel/sched/fair.c=0A=
+++ b/kernel/sched/fair.c=0A=
@@ -8998,6 +8998,33 @@ enum asym_fits_state {=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 ASYM_IDLE_CORE_BIAS =3D -3,=0A=
=A0};=0A=
=A0=0A=
+/*=0A=
+ * util_fits_cpu() for idle CPU selection on asymmetric CPU capacity syste=
ms.=0A=
+ *=0A=
+ * A task that does not fit @cpu is still considered a fit when no CPU it =
is=0A=
+ * allowed to run on is meaningfully bigger, by the same margin the load=
=0A=
+ * balancer requires to move a misfit task (see capacity_greater()): looki=
ng=0A=
+ * further cannot give the task more capacity, it only costs scan time and=
=0A=
+ * cache locality.=0A=
+ *=0A=
+ * Without this, when CPU capacities differ only by a few percent, a task =
with=0A=
+ * a utilization above ~80% fits no CPU at all: it never takes the fast pa=
ths=0A=
+ * of select_idle_sibling() and every wakeup scans the whole asym domain t=
o=0A=
+ * chase the biggest idle CPU.=0A=
+ */=0A=
+static inline int asym_idle_fits_cpu(struct task_struct *p, unsigned long =
util,=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 unsigned long util_min,=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 unsigned long util_max, int cpu)=0A=
+{=0A=
+=A0=A0=A0=A0=A0=A0 int fits =3D util_fits_cpu(util, util_min, util_max, cp=
u);=0A=
+=0A=
+=A0=A0=A0=A0=A0=A0 if (fits <=3D 0 && p->max_allowed_capacity &&=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 !capacity_greater(p->max_allowed_capacity, =
capacity_of(cpu)))=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 fits =3D 1;=0A=
+=0A=
+=A0=A0=A0=A0=A0=A0 return fits;=0A=
+}=0A=
+=0A=
=A0/*=0A=
=A0 * Scan the asym_capacity domain for idle CPUs; pick the first idle one =
on which=0A=
=A0 * the task fits. If no CPU is big enough, but there are idle ones, try =
to=0A=
@@ -9050,7 +9077,7 @@ select_idle_capacity(struct task_struct *p, struct sc=
hed_domain *sd, int target)=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (!choose_idle_cpu(cpu, =
p))=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 co=
ntinue;=0A=
=A0=0A=
-=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 fits =3D util_fits_cpu(task_uti=
l, util_min, util_max, cpu);=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 fits =3D asym_idle_fits_cpu(p, =
task_util, util_min, util_max, cpu);=0A=
=A0=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 /*=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 * Perfect fit: capacity=
 satisfies util + uclamp and the CPU=0A=
@@ -9120,7 +9147,8 @@ select_idle_capacity(struct task_struct *p, struct sc=
hed_domain *sd, int target)=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 return best_cpu;=0A=
=A0}=0A=
=A0=0A=
-static inline bool asym_fits_cpu(unsigned long util,=0A=
+static inline bool asym_fits_cpu(struct task_struct *p,=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0 unsigned long util,=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0 unsigned long util_min,=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0 unsigned long util_max,=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0 int cpu)=0A=
@@ -9128,7 +9156,9 @@ static inline bool asym_fits_cpu(unsigned long util,=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 if (sched_asym_cpucap_active()) {=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 /*=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 * Return true only if t=
he cpu fully fits the task requirements=0A=
-=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 * which include the utilizat=
ion and the performance hints.=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 * which include the utilizat=
ion and the performance hints, or=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 * if no CPU the task can run=
 on is meaningfully bigger (see=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 * asym_idle_fits_cpu()).=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 *=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 * When SMT is active, a=
lso require that the core has no busy=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 * siblings.=0A=
@@ -9139,7 +9169,7 @@ static inline bool asym_fits_cpu(unsigned long util,=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 * NO_ASYM path does not=
 do.=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 */=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 return (!sched_smt_active(=
) || is_core_idle(cpu)) &&=0A=
-=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 (util_fits=
_cpu(util, util_min, util_max, cpu) > 0);=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 (asym_idle=
_fits_cpu(p, util, util_min, util_max, cpu) > 0);=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 }=0A=
=A0=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 return true;=0A=
@@ -9172,7 +9202,7 @@ static int select_idle_sibling(struct task_struct *p,=
 int prev, int target)=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 lockdep_assert_irqs_disabled();=0A=
=A0=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 if (choose_idle_cpu(target, p) &&=0A=
-=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 asym_fits_cpu(task_util, util_min, util_max=
, target))=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 asym_fits_cpu(p, task_util, util_min, util_=
max, target))=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 goto select_smt_priority;=
=0A=
=A0=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 /*=0A=
@@ -9180,7 +9210,7 @@ static int select_idle_sibling(struct task_struct *p,=
 int prev, int target)=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0 */=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 if (prev !=3D target && cpus_share_cache(prev, tar=
get) &&=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 choose_idle_cpu(prev, p) &&=0A=
-=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 asym_fits_cpu(task_util, util_min, util_max=
, prev)) {=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 asym_fits_cpu(p, task_util, util_min, util_=
max, prev)) {=0A=
=A0=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (!static_branch_unlikel=
y(&sched_cluster_active) ||=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 cpus_share_res=
ources(prev, target)) {=0A=
@@ -9203,7 +9233,7 @@ static int select_idle_sibling(struct task_struct *p,=
 int prev, int target)=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 in_task() &&=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 prev =3D=3D smp_processor_id() &&=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 this_rq()->nr_running <=3D 1 &&=0A=
-=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 asym_fits_cpu(task_util, util_min, util_max=
, prev)) {=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 asym_fits_cpu(p, task_util, util_min, util_=
max, prev)) {=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 target =3D prev;=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 goto select_smt_priority;=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 }=0A=
@@ -9216,7 +9246,7 @@ static int select_idle_sibling(struct task_struct *p,=
 int prev, int target)=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 cpus_share_cache(recent_used_cpu, targ=
et) &&=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 choose_idle_cpu(recent_used_cpu, p) &&=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 cpumask_test_cpu(recent_used_cpu, p->c=
pus_ptr) &&=0A=
-=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 asym_fits_cpu(task_util, util_min, util_max=
, recent_used_cpu)) {=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 asym_fits_cpu(p, task_util, util_min, util_=
max, recent_used_cpu)) {=0A=
=A0=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (!static_branch_unlikel=
y(&sched_cluster_active) ||=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 cpus_share_res=
ources(recent_used_cpu, target)) {=0A=
--=0A=
2.56.1=0A=
