Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.46.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798627134;
	b=casBe721u3hM3jlc4cM4156JIKUXDizADIwlYj/jkJVSzRB7+0MCU8aB15cdiyBgsY6V
	 JIK7hMFOIK2EVQrDdhYiRG4LkdxGkRPBsSW7BpDDQ0wOh+p418ZeO43ldTUgOwdeXK6hb
	 FAN6LbvAWU/jiqLZtTsSWXE/fA/+gqmGUX6qFqv0NuK7MGNs3gZ6TY7RyenOW0F7AACzU
	 UK2IcBA0Nj+OnWF2XJOwOggpUZrVFJOkdq8B5O1ilZnRUEZPvghhhiW8BDbaOPe/hiPLN
	 C2ox7vJg5l9REjCyA6brvn3XQ8r1tB/RpMdNUxjEcDWsDQAcAfNOTn5xJNZAoZ+6bew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627134;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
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
	bh=NL1UZPJnU1q8gVwmwi3v8/3ui339m9k7jTu1qhflulI=;
	b=UPnCABTkhekghpkn2Cou6/d05mmnlrk/DVEysYhzkFUljKzSYNk3zbYOLCzALxRvX3xL
	 k1CyegZ0tyHQQbbr0WfoWLL+tfgKJKEfK2hOhBMpHumeDyeCyStlKZG7F4JGgr8qDysoK
	 pVTPKDqpm2670iVydov7SEIVyj1snPn3r+p9kZjwo9EdSJXfY4VehklBF0dJ7/sM395d5
	 bd+vVa7bMqQE6kngazgch+eKEjlkFm0FKtka2AdCMafjjj4myuffUSM5Z8J5MSIblMjO3
	 D06gVxrB8GYQOTLt7ndSAWE91OKws69Sylo7mceUuuXsB2DeHzAtemJICNe84i2eQ/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Q1ZGGq7H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.46.72
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazolkn19013072.outbound.protection.outlook.com [52.103.46.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05148606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05148606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Q1ZGGq7H
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g92vjSFSPRBS5XO74GHHTMi/rf3olDpuKs6EsTq7xXJvzcH8XCSUMsTBJjoT6FszZST9eJdYs75nWTk2FvY33vd4IwkItkQ4AwnFN8HZWWYl21IyEjD491SvnZRxSNnjrHvBr06sgRzpjDKyQr4p+P1F44SUogmRN60OBUddUzgHOGPZI87Y2YenTHQ6axT2NcCPkxiNLfbvCqXb2/hZS6+zcmlkhpkMAYGa1K04Spkx2QMaHWseHfRj0ZRcnGMw6fOLY+1VqdqDawu+2/vhdKeZQsxAlWAfGinBc9R8K+NpmOEbqFJeWg+jXD3sJvpOg+gbcF9v/Kr+F4CVe1BSjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NL1UZPJnU1q8gVwmwi3v8/3ui339m9k7jTu1qhflulI=;
 b=s3IL8CEpBAaKOns01Utj2IUtTDKpTX9Ll9f+BYCMGjn4/JUKozWVTtlkvdZ8dNpJk2wGiJMF5OpQlCFRzkRNmGGvAOgqaAq/5MMs/ewJI2tVrhUa48vjob38mTvJV3cDK8i6uspmxGGsnku813wDef+UEUlUcIr2m8dofXhQhlLxtXtRQRJPSfQZYwc5V4myYe/tl6dqMf7f8+ansUYXAncEnBK2qizVVB2ybWFn6B2n6HfmyI6W22tVhDxSwAJ3u/fVrubCpFao51/3iXCJmfXNuv1RfHWBYRauRfDeusNHmKFizN8UzjT3+Q4okwZZ3wt5v+cWTmPzoyg1rjbBDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NL1UZPJnU1q8gVwmwi3v8/3ui339m9k7jTu1qhflulI=;
 b=Q1ZGGq7HWBJA1LX4lFxpjmEV1v9xJS+jau3wnI1tjv+mVan9HR3DomMvk+KQP6n7zh5jUEWQwWwHsmAd+cNibgqHVs/OmFt1lTTvnuY6tLwPfWqY/Z4j3pdVdaGGs6F7/qdwzoTZh/5udeI/Slnv7X6mc4o2tVu27nuyO08rFE5ZPO4ioMm1f7HeU+PBQ4kJCV6tuAAvZakMN6mk8wBaUTzfwTNemV8+0vf21oSZ9ByaLo5eP9qa6hTqg8eUQT9fovtN5PqxUI8kIz5i2i5fSYiArWJCyM6hi0AqpUy+20vLgdxBBbsL1qRNnOZ41Pki1bE5B0vbsoixp+7XwYaXfw==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by GV1P194MB2422.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 30 Dec 2026
 10:38:50 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 10:38:50 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Luo Gengkun <luogengkun@huaweicloud.com>
CC: "yu.c.chen@intel.com" <yu.c.chen@intel.com>, "jhladky@redhat.com"
	<jhladky@redhat.com>, "bsegall@google.com" <bsegall@google.com>,
	"dietmar.eggemann@arm.com" <dietmar.eggemann@arm.com>,
	"hang.zhengyang1010@gmail.com" <hang.zhengyang1010@gmail.com>,
	"jemmywong512@gmail.com" <jemmywong512@gmail.com>, "juri.lelli@redhat.com"
	<juri.lelli@redhat.com>, "kprateek.nayak@amd.com" <kprateek.nayak@amd.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"mgorman@suse.de" <mgorman@suse.de>, "mingo@redhat.com" <mingo@redhat.com>,
	"pauld@redhat.com" <pauld@redhat.com>, "peterz@infradead.org"
	<peterz@infradead.org>, "rostedt@goodmis.org" <rostedt@goodmis.org>,
	"tim.c.chen@linux.intel.com" <tim.c.chen@linux.intel.com>,
	"vincent.guittot@linaro.org" <vincent.guittot@linaro.org>,
	"vschneid@redhat.com" <vschneid@redhat.com>
Subject: Re: [PATCH v2] sched/cache: Fix nr_running_avg getting stuck on small
 changes
Thread-Topic: [PATCH v2] sched/cache: Fix nr_running_avg getting stuck on
 small changes
Thread-Index: AQHdmEn1ROaCzCvmQUyr4LbXk2EGFQ==
Date: Wed, 30 Dec 2026 10:38:50 +0000
Message-ID:
 <DU4P194MB297160A9D5A13A84ACDA02E6A720A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <ay5Sfn2TSwKYm5dB@chenyu-dev>
 <20261230095251.3770870-1-luogengkun@huaweicloud.com>
In-Reply-To: <20261230095251.3770870-1-luogengkun@huaweicloud.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|GV1P194MB2422:EE_
x-ms-publictraffictype: Email
client-request-id: 334f61ba-d29b-4143-9164-dddd695794b7
request-id: 7d69d7b2-517b-4b38-7a1f-08df666117e5
x-ms-office365-filtering-correlation-id: 7d69d7b2-517b-4b38-7a1f-08df666117e5
x-microsoft-antispam:
 BCL:0;ARA:14566002|8060799015|19110799012|8062599012|261223233016899003|51005399006|38102599003|37011999003|24021099003|25031999004|24121999003|15080799012|22091999003|55001999006|31061999003|2604032031799003|4140399003|25010399006|440099028|3412199025|102099032|40105399003;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?TGsH/q5mQlDwK1IDSeCzxKQgaYvWsiDyAWICkI9dN2QcZd69nUyRHclma/tH?=
 =?us-ascii?Q?x3EkjH3on/Ks4CUzp6dPIxU4wmuO6hVZh3UVOrJgvk/eXTZhY4gCx4TzxWv/?=
 =?us-ascii?Q?j3+Rwna/2VpdB8O+FvvkzZ5Mljj4ZpVn1AEcqmKITdkhTGj7rIyTY4Io3x2I?=
 =?us-ascii?Q?xnHjvm2dZ0Bg/HKdejWBopnblRmd7BpyIMaJm7vU1fiH2BDs+idBGLqIXSxJ?=
 =?us-ascii?Q?I1/t2deSGKuN+xFfQmCQqWUBeNH3LXY8Qhq57rvlp8fmVwLHwkK+BqmBnmyb?=
 =?us-ascii?Q?0WajnyQOGXRP1fnf05gBaCp4aCcA+DAicqcfUn7MVJmUdMXUzk1kjvov84aE?=
 =?us-ascii?Q?FwQsYQKzawl+UxjGjFwmsCFZxCfCGaoAAZLeyUaoSgD3q1EOvxbQ6wNRhi/i?=
 =?us-ascii?Q?aSv9lZhGASN8x7mnFZQaYAh90dmwMjJu9dICVOUY6B8lbkQVWpwaVYnh4U3P?=
 =?us-ascii?Q?2WkJUaBZusVZYBFJtQHT+1Qv2QJv6CzF+ehWvDGNGlhfdhVM9Ws6kXKCpDK0?=
 =?us-ascii?Q?a0BOSdPueM6jfGD0d5gmUFRss6MtIeHgbd3bQwGghkQEBY8GkpVQinYllzv9?=
 =?us-ascii?Q?NtqQ0zZ1Q/xxlEINx2IPCYK/dnBrkT6rKF/keeaOUzK5r9x7O8VrTXLC+b2W?=
 =?us-ascii?Q?ZPTWUjlllE3jA+jF3zgGimFONQ2rSGlAoYLgr18yjWsisA5u3dRQj4MqwQl0?=
 =?us-ascii?Q?cEEExdqxu8pjo5KByQwvD61harbUZJT2o7UeExeEM62EXL2ismHQgNYOFQlD?=
 =?us-ascii?Q?2mJTmPqVJiNSEu0uGkZtgk6wvjYXra+TEgRMuPAl0+1gh/HNYvAWzqMaheuV?=
 =?us-ascii?Q?fnc92/ojy47J9ph9iwFeVJXahpZKf7b+9N9iN00m8o1Kpne+s/SvfVP+jQCb?=
 =?us-ascii?Q?98xql23bqotY4LJXNJldApGUUBvH7FkyGQF9SVJMYcjXN5qYrAyiSNhJJhNi?=
 =?us-ascii?Q?VwP9TrGO9Z8HbbwIQjY0KoOO58QQBKJxfSuXZk7kdb23f2mh0Az8NE32IJPc?=
 =?us-ascii?Q?oKnm6F838TNizP9kiM9Q/MKtsRLdVaUJAKgwSzDaOyLc0ic7wdnzrJ7CVBel?=
 =?us-ascii?Q?IHD3OdYuykNkPviCnxHyEQbjYI6Hya+fwrp/RTO0H0ko9X/a0E1x6fN4xD5L?=
 =?us-ascii?Q?hW4hxS8Y/emdAhQadmkf3x8w7T8aHZarp1ZM7PZXF5IiiVztueNr71I=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?TwZ6cpC3pIDFrWBpBGWMkSia8IfYrj/92FGOUosEn7b3NGPWX7Rr0sFWV75f?=
 =?us-ascii?Q?eZop1H4rIHYTUzh783rxpViZeRKIdCtk6DgQr5b81YO54I+L6ddrVQh5UlFn?=
 =?us-ascii?Q?Rb6h68pVM/3ghLwkDqydmiZTuFiJGwhdEHn2kUzyJPA7VXZ8H1Z8Y8qKkHCK?=
 =?us-ascii?Q?CsV9WpNN1KbR24bIeRkJ3voFJ9B4fMiyhUx437JM5XAzK+C4H0FGynNDROVT?=
 =?us-ascii?Q?HVD+gvXr5u+6NmObC7RFzPbgd7xJRK3rvOCBbMKD8SrswCsscCFvLiXQ43cB?=
 =?us-ascii?Q?/jvxBagUpSUNmBgcOXdV83osGhrax7McDBDSyRprETZ7/IZ73NQPGMUgPy1H?=
 =?us-ascii?Q?ik+4amQxZ2GwfCWDrRNt6eKp5BBzsHic+63nhaJ6AIYWdleUcOsooHZb+s+F?=
 =?us-ascii?Q?5eGMZoUq7bhSkzgV8A6IEnQiJHyF97zFqPDaizLWQPC/ZDW8+IY+JvS3rJyN?=
 =?us-ascii?Q?HBQ8RgncXyC2QmhnpEeyJO6PohgudjOw9ivH6Qpjqc5LGR0NTU+JSxE95L9S?=
 =?us-ascii?Q?dkonhKO8V9MELOTkqd7FTfwroFDl7KE8XqwIijpSA8u00qJ2a/Wp8T3yujmN?=
 =?us-ascii?Q?ZHdUjbb7ZZGiUG/sy7CF+k1cdubhiugKpgG8ezgCyXi+lnHC73lDUCX6hEIf?=
 =?us-ascii?Q?XgPhwykuMh0xCDmyvOUsr87cGlCu0lL92x8nEM5SHBfHZY+ysoUeYRoTAWH5?=
 =?us-ascii?Q?NBR9d9QxB46v1wtZJH58RFjuhAJfcwQdVYRTdm2vG8gyJg9ysB4w1oJeFVME?=
 =?us-ascii?Q?Pj0mIr3Die4nH+u4JJOvU25liJT30LCuGaZaa3iONh2pxO7GPtlhwrbO2hiC?=
 =?us-ascii?Q?f915KIIFH1tDFaROWExSMaJkLHDYNn7duopHLk/H4F7xAwoF1O8AffPW+i9l?=
 =?us-ascii?Q?n5CAa42PGrqt2pI1vGp3dHarZ8E9fsbmrzwmQguqI8l63CdV/AD67M08h9Nm?=
 =?us-ascii?Q?vz9CDcTSwmqmlOwgRk9m/BNB8cQ7fkJ2RyHgGTnSMqPUGtNYtXdVoQ9WoCOt?=
 =?us-ascii?Q?+FhNpN/DtAkSK6CdfM0yaNck9kyGt6EYtPPB/LA8eY5pWKgc2cxjeaJofBfd?=
 =?us-ascii?Q?nOeYhZ7oFk38R45PQThJMdD8yLvzdgItc6P5p1c3Jgn/f0MIcqDa42kQBrmt?=
 =?us-ascii?Q?rMf2Z+xuIMoaPxVXqlFKjEyuxj2LNS7A1ArPF8C80Cg2yQcsiBa08s32cpUA?=
 =?us-ascii?Q?//Hjj81VhcnAjeOt7AsUjp+fkZQ4O4ZP7ZIP0kDry4uhx75D+kx0RZi8rp26?=
 =?us-ascii?Q?ynGoxcdQQ4EPXzYRptxuxj5PrPFN96YeYUweM3+LI0x65x1uEvu7NGljUJlM?=
 =?us-ascii?Q?SqtajFhvWePJrktDwfMNJ1E1Jx1d9F8uM8/jOFrPAEoUJ+v+hi3E7CF6gQhJ?=
 =?us-ascii?Q?Zk2I3I3q6tE8d150T3CjZ2HLkhTi?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <617CD4E3EEA18B4799639CB9D403C716@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d69d7b2-517b-4b38-7a1f-08df666117e5
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 10:38:50.7966
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1P194MB2422

Hi Gengkun,

I tested v2 on top of Chen Yu's 1/6 ("Update nr_running_avg before
testing it") on a79543c10b20, and it fixes the stuck average here.

arm64 guest, 12 CPUs, two LLCs of 6, no SMT, llc_aggr_tolerance 1. The
test runs 10 busy threads, drops to 2 or 4, waits 2 seconds and then
samples for 1 second. Rounds in which the group had a preferred LLC
again:

                      10 -> 2    10 -> 4
  1/6 only            3 of 3     0 of 3   (average stuck at 5)
  1/6 + v2            6 of 6     6 of 6   (average exactly 2 or 4)

While the 10 threads ran, the group was excluded in every round, as
intended. Groups that never had a burst were not affected. There were
no kernel warnings, and fair.o builds without warnings at W=3D1.

I did not test SMT, LLCs of different sizes, the sem workload from your
changelog, or performance.

An AI assistant (Claude) helped with the testing and this mail.

Thanks,
James
