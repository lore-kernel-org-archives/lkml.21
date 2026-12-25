Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798222648;
	b=Cmf0qj4AlfrwoormCBdMf3wRLUM+tq5u9H7UTM9HcrzrvL2rIZzfFY3RF1r2ml+pi9RT
	 bLwjD6ui9vN43KLkCAPbwV2k3USAnx8rXA5sYIYWPxUbNJIL6/UIMFHibj05Kqopi5d5V
	 qFsJt/Fw60TXqsLwWCHiPJzEmNkFgoenIQpebVBsHB/bhOxBnOfwXex7SHmOVVJoCK2wY
	 kNM/0xK/X0r8N1vhayedS7KrrY9AbTKUTga8tk5SLdutTe3cjhxqc7nNwDERzz55c9ATC
	 WGak8YzXRb37wx4bogcTJTXF2bFnc+tGrNOkASsq2GzPizgs2nACmpray0fHWtFXdiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222648;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=RLZvO7pM78GSeeWZyAvrXsuTXoPWqeB5+BBRP8B7szE=;
	b=2vWeLnZtXWv4iNXarthdsc7n4wtL+Jx6q779ngVL12l0bwuNHppGQaOP2gKkbVZYU/7/
	 /CINmDeN5s7CHRv3mDVYgAknFWJkV+est7+Y2Uqj1ZZ1amALdBp4kxmqqsgzG/deakb/+
	 TrH5szvHPpYFj4ZbbuyFsnLGiR1VQb9KPHrGiNN46N+6u8xNmvGtoGKAvTisl2UV41KqO
	 RcDIot5pmoDM+Epp4uEXuO/KwhXyTsVjIufSg9/zuTu86A2PkHbT1Kq9Fj3MgO0yOWAEz
	 DCmUDCa2JfX+4xachgwjhfy+fVleU76OX50wvVdx/JqDcZ7mhX3ENEIpWEu0DgyXWcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=lm6u6BDs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.40
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazolkn19012040.outbound.protection.outlook.com [52.103.32.40])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03AD7606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 18:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03AD7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=lm6u6BDs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oYXVOJW8GQTazIfdprMLP4CJy72RQNpJ1qzpsRYdXPqDh6QJYJqoS01SY36FE8mQNhVCiaY1ErvfbiJjLfaltt7y6iAReyAG2Vx7R2G/RkrYNLZNFY4rdDh1GwrcUbrurFLwCG49pSXaON3UJIYvQ9j7scOccBJS2mJs9Ahg+85Pt7l1+Hn0pGwqnTAzviOeXjMr0G+TsHrjxa4ng1pcQHq383e/ujEkAlh/i/SM2DWKgE8//6U9QSAd682dLLVii1s4+N+DsjYU46X2ufOIjo1gZeuHEWsFKhyCoAicltCzXrByEdeEv66Rm0y1EA3tCjAN+UHIH+fNM0pRaDpa+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RLZvO7pM78GSeeWZyAvrXsuTXoPWqeB5+BBRP8B7szE=;
 b=FLJNnMdEg7HzMMiCPnh562NbPAIejGiXpbgmkL9t3jcXO0zjvb+n5IRXce/cbM0kEQ51RGsiLu6Q9ObTQuKgyQoLYa0x4yaGdZCNBzly7S96+dE3SKfJz6dCZgg+EfmsB4+2uY3qgKY2TToRg6A+AcqYJOc1qelQz+yubtZOEoRatGuvag9Qt24QetqeYwWXyxNgQH4E8wLS8RQJCHKbFxYk6Q/ubNaotrKr5BYN/9mC5N5L7v52d5ueiWJsqy5x7ySNWJvDZwRf9urYUnWVmfVLJTZLOBCEcmD6mDxk8Rdn6Twbu2uRkhhW714+DrS0lP6p6jZVVUf/34Cyx4735w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RLZvO7pM78GSeeWZyAvrXsuTXoPWqeB5+BBRP8B7szE=;
 b=lm6u6BDsDKzzRLgVCZvBAgiOKc841A8C6DQd53tRj31V1dBRZ48CPW73MFjBorxUovFIOoqqR98+SwVNADInoUTJxU1OgM3BfzZ7actwt1Q80Ylt7qSFTLz1Ns+edor7Q4i1j9y7gKmwxY7kxpDTQ6DRrpuD83neTuC6Amq4n6aP5gd3JjLMq7EaYy3TFnrmMD7HA3OdpbU9WM8HwF6fEOn3RUjmBC4yVwt1xVwq1hASWo8KmePwhuNpQG0Tz47J087AqXRY/ONMZK5AePbPlI4QQ0x+dmHr8dKJCoUSoqeNVyNuyvPtuzcgwXCHWN9GmDWCAEQPbQsCLuZiL6WysQ==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by BESP194MB874084.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 25 Dec
 2026 18:17:25 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0755.011; Fri, 25 Dec 2026
 18:17:25 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Qing Wang <wangqing7171@gmail.com>
CC: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot
	<vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel
 Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K Prateek
 Nayak <kprateek.nayak@amd.com>, Tim Chen <tim.c.chen@linux.intel.com>, Chen
 Yu <yu.c.chen@intel.com>, Luo Gengkun <luogengkun@huaweicloud.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] sched/cache: Avoid redundant per-CPU initialization in
 mm_init_sched()
Thread-Topic: [PATCH] sched/cache: Avoid redundant per-CPU initialization in
 mm_init_sched()
Thread-Index: AQHdlJwxLzJLZdoCzUm5PTUKoSKoiw==
Date: Fri, 25 Dec 2026 18:17:25 +0000
Message-ID:
 <DU4P194MB2971C148F8B97041E866C80AA725A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20261224101608.292973-1-wangqing7171@gmail.com>
In-Reply-To: <20261224101608.292973-1-wangqing7171@gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|BESP194MB874084:EE_
x-ms-publictraffictype: Email
client-request-id: cb252ac1-f222-4924-bb3c-606b596bfd85
request-id: b9ec6413-2987-4205-00c8-08df62b353aa
x-ms-office365-filtering-correlation-id: b9ec6413-2987-4205-00c8-08df62b353aa
x-ms-exchange-slblob-mailprops:
 laRBL560oLSPhlJ95/U7v6W/AahuugGa3Qs+eoDEFd1hkA7C7r3spO7o1AU0cvChaCkjQL7NYJw7YixECusBGiRgUtCXW62+wyFjBZtRQpzVz1MMVdK3n7covYDe/9UdBmnXICfBD9Dw0xkjVFslqwxIAwyF2rMaOIP/DpbJrB12FpVfNOq33g7r2nhGCA7hhQNrxXV8rkDu3QixfRXuynEXoniNr0DT9dg94k5T5pltIpHewnvDsybuRbUesIS+0hoi39nBxUl2hl8nVJ2S+KtawHpbaD2voqKDGgu9T7WoA0iovy3vWh2WaYG8Sh9OxOFKyNIiJIA8eY+QEWDv2SxdJZdM8u1mFuZay7+H9zg/PzoGxK1/Aib3bPLaMu6vr54kqQDLohtpg9LMk7XnFvKYUQdn5N4ETXcH/doKR/DS6xFemKKlxGdiFcs8XGvSny3I4qJ8gIeZFBF4PHB1xlC5WfuuY1ukZVfszjMn2+T41ObTcutbXwHVD935tYrH4xoiKhfVIMaR5Mk6NNKO858WKZ9uWlyYS0X75o6D685FTwbctrjT78q76veFzdLDbw4CbKJtwN2DSIc7Zm0JLBaj09RmUjZn5caRQWr9LmAQxiuSz+BQ5pAGuFP00A3WIg2vFZXe1Brxz6THUJ3AEf79W7JK+c1cWteLrU5AmJ7hBLEeaSnu/wMCrlBbtfef+ECb21i2t0z21+tPX4nGUMh78BYPMQoUmCQHv4G8Ggrh07y9uGtIMMgXjeAKUCHBolbulQFb4MOQ92Rsug8xfpcznopFXLjt
x-microsoft-antispam:
 BCL:0;ARA:14566002|12121999013|19110799012|8060799015|24021099003|15080799012|261223233016899003|31061999003|8062599012|38102599003|39105399006|37011999003|24121999003|25010399006|25031999004|22091999003|55001999006|4140399003|440099028|3412199025|102099032|40105399003|41105399003|18071099003;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?G7xBKtr8dYUvLtwbuZQAYPejKulwHV3m5/VRrqBNGYaxt6UzpSG57cnx+AbL?=
 =?us-ascii?Q?FnUoa8Mvb+APupDp28zLLXz9U8/qtSTSLHwykmBXfaLf4zcEA3GV3EOwEPd8?=
 =?us-ascii?Q?SfO38l2qDf6Il/CmfuhSFbxmKlfpnGrwAdGI8xoMGGg6wrpUY38KDmfDHk/3?=
 =?us-ascii?Q?uMEPZli+32apXYy2XuFGbfLpqRBJEIP9k0aNfuwIlpzgz1FrWKk0e22d2IbU?=
 =?us-ascii?Q?RThiTPPqm83436dJ3qvqS6bMa9LhgxTIiDE8sTomarzcti4CZOU2agbi4QnT?=
 =?us-ascii?Q?APQuOK2enZrJaJcf13t4DO9t5kBMe98a8FWM0o3nhjQSfrJhBi2yp3IqrJTW?=
 =?us-ascii?Q?SDVCdJMmTCjMXXr7r2aaZh7OnEQ3tCyWx0v8uGcd3bYecPGvR6TS+YuIy/li?=
 =?us-ascii?Q?vTwcwsUODvrRUdX7Rtg5URj2DSiIE9TPaZfR6qRSBkxnysAj3hX2+RuM/2ph?=
 =?us-ascii?Q?Ack7aRwDZCdL85baA8Ca4pW6JdEXUlQj0GFgxXAQ/N1Nga+GSzo4iOau4a9r?=
 =?us-ascii?Q?2TsOSYhxjKB3ydDiR+G0YR20KbMO1wE7N5iPm2mg8CQu1CY+jU/j9a4gHmbR?=
 =?us-ascii?Q?HVa+8cpmQhacD5KXU8eJc7Zsg8bKP4Hcc9E0cDEGzn8GXHVVbFXFnqS3Qpc0?=
 =?us-ascii?Q?Bn7vUY8Gj6qP6hh/1thNpk0N/D2gNhq6eng8XprqqAN0J4WGr2ER3CoOoyMk?=
 =?us-ascii?Q?1B/CABpr8j9rfDgW7tQ2PqbPh1WWLhdRz7BPn2rVxU1fqv63BWlf3giM6zov?=
 =?us-ascii?Q?A2pTrIm5HIN+7c0obkZSQ9q1MSqHSYT/rdozLlTSvOFAw8ny0VzowYzDngA8?=
 =?us-ascii?Q?Gu6L8gXC2rIHjpbTAM3zA+As3TbF8P8r6ZPSJR9KDrXssX4TrkMt5NQZfbJR?=
 =?us-ascii?Q?dHGGD3VDSUZ6/y4746uVsxNIaCAsXUSA9qf41rutV9qkjtJYFyaYlE4gbvyb?=
 =?us-ascii?Q?TwIZ17gCjnRW88bpRjkzFOD1Y4GN7ZoYYDE9HXF9N2yM2czHq6p7l0yfr6w/?=
 =?us-ascii?Q?dgvwtLbiJhMDUadPljdliiJhjmiLU593m+PUNzOZiSvCGYd6xeQzKypLDxF9?=
 =?us-ascii?Q?IJSB0m/mSDoAVRSi/5g3kfoykw2JwLdhp0YS/BAlXcuYbZr0KLQkqYxJ0CYM?=
 =?us-ascii?Q?s3DB8n33vcKIk0o7FaAFD2tgmby2n6OdMZbTKLEfg38QYi9460w2G5nSXI9O?=
 =?us-ascii?Q?Ie4c4ZpvpstFqniuiWANM6QzFP3AnRuTSmriQGkZkOtNeTFdwQuNreOJLoA?=
 =?us-ascii?Q?=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?YncyZnFqNqEHFUfZ1j6JuthgGdhCgmNpaUEqwrd7FFHCWHLqORo+lhVE7ylt?=
 =?us-ascii?Q?AXOlLS0mCsZKRRsO3VR+T7spULJwwvg0lRRXOpfChgp2Iv0J3vvM7vc3+cFt?=
 =?us-ascii?Q?zRbj59/PTZ3JDUUZKsu83ZAJwoE5uwwY8SvkGTjgbipivwEOmMlhDtF/mRB0?=
 =?us-ascii?Q?1M/nRI8VyyQ2hoSCubMHvM0OjiMMyG48B/y2GjljRmCK3gp2pJLf9YIKAQX6?=
 =?us-ascii?Q?oGwukozzUjas7gWDj8vBmytsC1uvmLDmqQQf3UxGnk04g9Z50u2mg6mNcWuS?=
 =?us-ascii?Q?6OEWWRLSHEpU5mxi+Z0v2VR0hUi5j+kc5RpH8QqbXpvdkTZ9xXP24HKG1qM8?=
 =?us-ascii?Q?/o8zewMbAukZjgoQqLGCcnI1xebAFuw9lVr5cFS+7y+XX30rd6RkUGQXacll?=
 =?us-ascii?Q?yqgugi9cW6igajOdhGjd79pBb1DzTT2nR5sIa7CO74B85zT1crlBLP9Nds3f?=
 =?us-ascii?Q?PlZFKo6jivTUMp8i1dNq/9QKVEJQY1FvkgylFSAGYytNVXArWyOJdjA/L7Gy?=
 =?us-ascii?Q?KQ53Dltl0yztjgiolHXf3kZ52r35AC4UqR8cvcJ5wDcA/TH0u55bWe+xoPsj?=
 =?us-ascii?Q?UvRaS+jfVjq8/ACa9VQSBrKp7jStKiu5kf3K7QjiauLPncSipRbSANgP0dhT?=
 =?us-ascii?Q?jqFlmRRp/KyBw3hrFDEwsEncelwucqOr+B7fFZ3IET2ZDFWykQtc0M9yWRyp?=
 =?us-ascii?Q?EKi9lNcsyEca/fMWa4SMsuHWPc6cyLpCcxZGZbFRjjHmc3q0ehiG6NDm9klw?=
 =?us-ascii?Q?a/4PriYLlJ//+2r0gvMItuseR3lzOoWZK14RXU/NGzPRrH5ZK98fmz5SLEWq?=
 =?us-ascii?Q?25oiyHLiAZU3odYMmYj3Iun2WYPZuI7TF37J2kdlGXwI5WjjbhoFXsXdj5xE?=
 =?us-ascii?Q?CCNdoT/rDhHFKS9508kZ8wRjjss46BoaSsAOz4ltMtcGJAa5GpS9/t0SlgVp?=
 =?us-ascii?Q?MEiFMIz/ycqxGeFY3rVMCP4Bl3aYlZJ2SHNe4lTiZA6lClo2TsqS9vxBbw7u?=
 =?us-ascii?Q?FnEeXKSv7IZv+Qn5ccmo9z9xITRjXI6f27f4FngdGPrXQPr4ZYLE7S4+Ctzi?=
 =?us-ascii?Q?2DTzdFoEjtKo3OSZlEABlZx2IYWB25xY9BaXeIIzzvi4L7oKKFZO6bGWgOO/?=
 =?us-ascii?Q?H8T8xGMmIXbyAUWPkEtm2xO+w3Ljkf/p+Jx2h8Y6eb7jX0zcovk15yDXg1ym?=
 =?us-ascii?Q?uOWYl6GsBU/KVgXdVzCPxDQjd0W6K/ZZFRn6/hiI8GyHCrQIsrb8u1Zoru4Y?=
 =?us-ascii?Q?+wFt/BhsQ2SiCncV4Rj9F5OOYTWVEbATYSU+X1JCbSxtNwaZVF7aEv4XvUpL?=
 =?us-ascii?Q?2KlUDNsUecpM4R3mWy2enhvqvLaiNYu/YjUlLAVVdOjrJ+l798y3D96W9dRt?=
 =?us-ascii?Q?BFVLO6kyfprSLi1MhpftijGSdcW9?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <3ED0D8301730B24AAAF5E0D9C7643EA3@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: b9ec6413-2987-4205-00c8-08df62b353aa
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Dec 2026 18:17:25.1848
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESP194MB874084

Hi Qing,

On Thu, 24 Dec 2026 18:16:08 +0800, Qing Wang wrote:
> -		pcpu_sched->runtime =3D 0;
> -		/* a slightly stale cpu epoch is acceptible */
> -		pcpu_sched->epoch =3D rq->cpu_epoch;
> -		epoch =3D rq->cpu_epoch;

This does not apply to mainline a79543c10b20. Commit 953f9fc86e54
("sched/cache: Reduce the overhead of task_cache_work by only scan the
visisted cpus") added an epoch_last_visit initialization to this loop.

That line can go too. fraction_mm_sched() only reads epoch_last_visit
for CPUs in visited_cpus, and account_mm_sched() sets it under
cpu_epoch_lock before setting the CPU's bit.

> +	grp->epoch =3D READ_ONCE(cpu_rq(cpu)->cpu_epoch);

Please keep this in the next version. I had first tried grp->epoch =3D 0
in a similar change, and it breaks 32-bit: once cpu_epoch exceeds
LONG_MAX, time_after_eq(grp->epoch, epoch) in task_tick_cache() is true
and a new mm is not scanned until the counter wraps.

I rebased your patch onto a79543c10b20, also dropping the
epoch_last_visit line, and compared it with the unpatched kernel in
QEMU with two LLCs and cache-aware scheduling enabled:

 - i386, cpu_epoch started at 0x80000010: a busy task runs
   task_cache_work() 176 to 199 times in 2 seconds, against 173 to 198
   unpatched. With grp->epoch =3D 0 it was 0.
 - i386: 1200 forks while the last possible CPU went offline and online
   10 times, no failures.
 - arm64: two threads of a process end up on one LLC in 4 of 4 runs, as
   on the unpatched kernel.
 - arm64: 32000 forks, half of them with exec, no failures.

There were no splats. Lockdep was enabled on both, KASAN on arm64. I
have no performance numbers.

With the rebase:

Tested-by: James Sawyer <james@jamessawyer.co.uk>

I used an AI assistant (Claude) for the analysis, the testing and this
mail.

Thanks,
James
