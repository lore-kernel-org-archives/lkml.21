Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797397961;
	b=DoLXht4655yqL1XSAmZNlJbI2WQpFuxTRdmOO+j/2jHCih10aNm5pVVdhrPpUeVbla4Z
	 XaJdFoLqzgfZw0tz+cf7xwOYZnrhylBp1DrlDk9aPofekAkiuT94lN/Y/XKjPVh1hvaEw
	 4LsHaddbsK/2rYy1yXyr/ZbdLTom+QhLYfdENGjmf3LCqMwKD0lW9t5fSHralsoGkL2r/
	 JHXkA0JZD+M2hVcpmfefqN8xRRfOaB6/2/PshwNJRItrKjjqkJ9TPxhdupQgEWVMxbPxL
	 IZx1KoCme9DMjOtcwGosk8m90ZqfPVCQXZWZgNfsCnQZgzwxNKvhB9VIuMbAmfsEflA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397961;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=r/M0KtEzBvSjHTuL7Owm3EOPnMfCfUynoV27nBKtrOA=;
	b=tZXniIIlWPXjTlV6tP1WthcG1mu8NjSC/LIvDMzmg2JyyurvQPrag8eqZpIknzahGO7r
	 WEF7ArmXWCHcxlvexEJNrcI9036zgkDLecX0d32wMEGeS9CGq/FRYM/0TxcchkIM51RWK
	 Ip0/tjbfOZWswoY7E4SzmcPVq+1BLYdEdI5pvHKusqbfV+BTUEJxCTGhaJUdPqNBwcqcP
	 DaXtbPcFH9EEx6ppQ2zPfOscHmynnGw0JIlDRKbnB7+97OhBQEoBsg7ld0wKZJGK+qavR
	 WqnWABPmATcNMdB3Ec7zrtXtuS6rNzVTo9plmoRjeyz6jVrRczc+ap9UMX0qQS+Prig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sfjlTWBH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.52
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012052.outbound.protection.outlook.com [52.101.53.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD957606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD957606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sfjlTWBH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uD5boRGUjqq6fIKSe/VHDPlpQHEW/0r7+WYEffI/PWvjuvTBZ7CMdDPPo5YdZO0y9dOFexAXcChxN6mMHlv5/a/DLACZx315L+dpma+46ZWmuYVfzEunBrrJLSkq3lGBHCKQHW2ExXfxelKSSE7fyTILPi5TycpOG1HaLUTbJMqIQ6l6iEFEQnvZ8bs5181vaJP/hywlT0+59x/Zky3S1+M84xTATZc6VI27a8gNkmPD1GzFKfeGX45eIgYvajgkxjErNlaT5oxo0K1G6RbV6X3S1gTv5bexYZZV3/nOaHge8h4kCEFjxi/naA1fiTTPwPEQdKeCvdxGsD3CRvvlEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r/M0KtEzBvSjHTuL7Owm3EOPnMfCfUynoV27nBKtrOA=;
 b=QkiUWy+VoSNhA8l8QR6bAs5qUrf5BCTsw8prqe+6o6Z5LCPo+3EHbuIp2Qk3EX+shVMyvn4eQrYPYZ95mMHXA+xoirY6mD34xB9CIbR3/F3XrziXsev57Pk4W6U4+if2okFcVnCrTEZ6QJi8xvkASh7l05TZIuXVGpvJ6GsT7CP5HyTwl/XR2MN+Ywm2OzmalNrrALCfZzUOH3AUW5qKO24yemBtWIxnjdkek5IaDOSF6ZlrpNIReO1SaEk/PxxRWC69Dodvcnhpd8hr5Tgacc/+QbvGcGqLFq8j8P6hqWpZ2R1ogT4ggdGxKXOecFinDs83MsBvljLVm9Lw4CUh5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r/M0KtEzBvSjHTuL7Owm3EOPnMfCfUynoV27nBKtrOA=;
 b=sfjlTWBH6AXX3EHEBRePlVEasqlwqoHB7iRXYlGY+4uqlS3H/G3PJ52j9eq+y6QC0FvLp/O9q07dgaMw221CJ0I8sPiXVOwnRA+PO4PHyJr8O5u0N4IQu93niSlmxRw8ULJoxcCC0VwCwUfvlyeE9cpI8lsUKowP+xUrqM2K+uY=
Received: from DS4PR12MB464383.namprd12.prod.outlook.com (2603:10b6:8:506::11)
 by DS5PPF8002542C7.namprd12.prod.outlook.com (2603:10b6:f:fc00::657) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 05:12:35 +0000
Received: from DS4PR12MB464383.namprd12.prod.outlook.com
 ([fe80::a014:862e:20e1:de57]) by DS4PR12MB464383.namprd12.prod.outlook.com
 ([fe80::a014:862e:20e1:de57%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 05:12:35 +0000
From: "Agarwal, Nikhil" <nikhil.agarwal@amd.com>
To: "Gangurde, Abhijit" <abhijit.gangurde@amd.com>, "Gupta, Nipun"
	<Nipun.Gupta@amd.com>, "gregkh@linuxfoundation.org"
	<gregkh@linuxfoundation.org>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "Simek,
 Michal" <michal.simek@amd.com>, "Datta, Shubhrajyoti"
	<shubhrajyoti.datta@amd.com>, "git (AMD-Xilinx)" <git@amd.com>, "Gangurde,
 Abhijit" <abhijit.gangurde@amd.com>, Prasanna Kumar T S M
	<ptsm@linux.microsoft.com>
Subject: RE: [RESEND 1/1] cdx: fix use-after-free in cdx_mcdi_process_cmd
 after timeout
Thread-Topic: [RESEND 1/1] cdx: fix use-after-free in cdx_mcdi_process_cmd
 after timeout
Thread-Index: AQHdflMUrXsrDst/RUyhfsI0p78yjLdfOunQ
Date: Wed, 16 Dec 2026 05:12:35 +0000
Message-ID:
 <DS4PR12MB4643836BCEB19CC0253D4A310B9D5E2@DS4PR12MB464383.namprd12.prod.outlook.com>
References: <20261127093720.266736-1-abhijit.gangurde@amd.com>
In-Reply-To: <20261127093720.266736-1-abhijit.gangurde@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_ActionId=d14674d7-d353-475e-8a56-5aaf239c3dee;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_ContentBits=0;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_Enabled=true;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_Method=Privileged;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_Name=Non-Business
 v26;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_SetDate=2026-12-16T05:11:26Z;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_Tag=10,
 0, 1, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PR12MB464383:EE_|DS5PPF8002542C7:EE_
x-ms-office365-filtering-correlation-id: 5dfd2034-9008-4b7c-319f-08df5b333227
x-ld-processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|38070700021|22082099003|18002099003|10067099003|261026121527099003|56012099006|11063799006|3023799007;
x-microsoft-antispam-message-info:
 VNoG4FD006cRcBApAyDR1qcqMhmCs+Zte0TRirR25YHRq4jNW2bTM9R4jsP1kO+vvdLyPdVQxK0qF0BLQrlpNpB5CED87T5UyjHUbv6mf9E4dWlgffO2uls+G32a/bIPbUH9wi3Gzvq6S8HZNqBBWl8kipPWNHMkQfJ4Hgb1dVfwaOWeBMLbiWutFPDlaHh4oW4nG4+tQAAhM69+aRQdUFMYNe3yxkklyDwIAf8veDRNVagTZRFgQeN9TuqlOIWpRW/Et6pMCUFrk9sYkmPD/RcYN62Dtc+xZKQuQ+btblp5uYby6i0LmQy322TCZSa7xRZ3nq/f7jUPED8TviTAm5c9mB1ZzeJ4EUkcVr9stF+kvakWmU8zxgkIWwEpI/AL3GEk7bdmTAmuGDBhzra+sU3LS0rigQyxNjujt7iDtOvGNfCQ4gx3QorRpASuxwD2eSmHwqjqiFC3J054H0l/q7Kwu5CgPDtJyy2SF6s5PQEwxRUxj/aaO8LEhU1z3G1brKnOaISBVIYJC4nfe88auTBf6pnC2VpDVUzj5OKjMJnAc25G0gyA+Zrm1AMvepO3/IGJgB7PdDDm+0IjU3zHmq1Pn4JmY/HSzXaVVnQshusO8Ue5Yp2KsRVn/SLjfwK2v+sXAlN4LiAMr1UBDcLYhnqn/n0j7/UczkFJ5Rx2BnrpjgyPyFwtVrrigCCycs16YTqx7Qu3I1k3Ttl6i5r2X1xRESWUobZAkl9q9qZsHGY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB464383.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(38070700021)(22082099003)(18002099003)(10067099003)(261026121527099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?DhWWPciwba2yv8Kc/eLlGE8cyuHBxxOfwa8g7D6/cM4OJvbsws9smLkzqhyw?=
 =?us-ascii?Q?shJIG9tlIu053yUu0DeDKBuTMEAZ0Q95TX4MIZbTMWbed5xA1T372cDGYD+M?=
 =?us-ascii?Q?9hl0oHxux4EEhOXfqrXEdNs98H557KzGrwBmQieXS+FJKwyiVYeVlxU/Awe5?=
 =?us-ascii?Q?ndHU7l3i5IhmheOLWZEN/XMwd3t9J3Eho2S2CnzuQtwVJlnbjdS4d5v3kyOW?=
 =?us-ascii?Q?pfcqDFOCWU04GohOkWnHGoxL0VCsy2Ch2jFxtV58NK+/0GXTN0bRl6PvniLi?=
 =?us-ascii?Q?rOnjQGi/wTmfB/yuieGLfDjPN3Ew3ihqrql+7kHRpvRet0pt35O4M4s7H7cR?=
 =?us-ascii?Q?f//osMYdekgYpT1XIRTYcsC/2ngkhLMGZ8xDHcmwzi/JzW+35IpT01wjGHcv?=
 =?us-ascii?Q?495cupsqkZee8NLQNh2EDigxPyODnknZ3Jv9/EXja8Zr3V+WQt24EgBdmfus?=
 =?us-ascii?Q?D2Dt51ILHrc2vk3G4w+7D67wrQP/MPdUzKDvqNIA24puRCgTqEIPgXlbcXpL?=
 =?us-ascii?Q?MuNMqLNh+5ba8A63hgGJfJ5dxNxv/YCy+2CBGy7aH11+sE6IjwhwoEZ3u88D?=
 =?us-ascii?Q?PLlHRJD0DyX8DnSYFAxPca4nxjUmU7YVkOhpPLalN9O43mSuTAkItgDK4DBy?=
 =?us-ascii?Q?1SfZDAY1ju6Ahq6YdLmWE6+4Y7kFgRMSZ3xyamUThNDmKtK5/VSA/1eUgvGb?=
 =?us-ascii?Q?827w1OR2ZIuwStwrnl7UaF988jY3ng4bgCUbmJtBsldsO/x7TKVITQ4YhsH3?=
 =?us-ascii?Q?Z51iDeL+5B+kW24qVjy7S1D4t1w6BOMa9ejMmJZXFrxw6c/pnuj9dBTmKo7E?=
 =?us-ascii?Q?1oZzbVYFWmLU3OjgQoHrPipbdIjSox3vNjwFqXCnkcyP5NwqQdtc/WhD0y6I?=
 =?us-ascii?Q?dMNdowVKAbPPJ7yTePiXxqzwOrrMD7yeHLzT3Otf/pFs5k4zlnmRsNkX4pu9?=
 =?us-ascii?Q?0b0q7oZZA+ItO1xsd35F1mMaqLijFkhtlVl5o+vKTeYnVnED5ER+Qyepf8tB?=
 =?us-ascii?Q?CpjiubMvrMby+GigBTNFwEQTXcYVijlUAvUFL3hOVGO5GNPnFkRhhTu96nlo?=
 =?us-ascii?Q?jTaOy8UYwEGXuRTBG79GJIJhZueDiEmaWfOHZ57eSx6FhHdcrZad3HNpU2tP?=
 =?us-ascii?Q?iso3jOG+GWC/qW7UNYCptAe+bzuxeykxdzPLZxhy08xEFZ6yv1jUDQKBxi9F?=
 =?us-ascii?Q?ZWtA0H3eAQAETGovKKLqwMPy1M/Z6Ld7kdojbRCeI0FMKZUr7rKlVUUlVQ+B?=
 =?us-ascii?Q?MVFtvVeb6Q/+EitT+saUpoTfMmHHHHzM7Fcjud63rKc3Fm1eWr6Ryhkruk8s?=
 =?us-ascii?Q?YnF8euQ9tMnijjExUHNO5sISLlWkRnXIvlA0x8FMRN3sbF+uKyOg1oCEIGsF?=
 =?us-ascii?Q?c00ct7M0pJ200sPXqMjr1/YombZcTQsP6gv5Ug8mmh6/yv0Web16ODNH3rgV?=
 =?us-ascii?Q?jlnchS5Q0FXO/aL0bkpK1jmBFR5ukmtPKCyG3fkVFTpeo6l7/qJyBvpfTKbO?=
 =?us-ascii?Q?p+zqIuiR8U0MyxfTIDja2l0MCZIPquaFKMCf4hm07uojOPmjOqqeR/nKNTv8?=
 =?us-ascii?Q?Tts8p+u33f65nqUACNnQLso47l7Nw0wWxIGw+VZ75hQC3+btCRJr40LFITQm?=
 =?us-ascii?Q?v3hD+Djs1W+o2Ul3lYBBoUb7wcL4yWi+h5o+4OpPace2+cyJsMiBmA0dCNap?=
 =?us-ascii?Q?v2/oYJLoP95RO29l9MBSbjKrhufMRCYk8Au8m2sOODQ5Fzyu?=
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
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB464383.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5dfd2034-9008-4b7c-319f-08df5b333227
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 05:12:35.2254
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8ga7B5pDQkQYd/6NVuqGBiWHquhBBpr62jZ5t83HmRSHDxd37ErecN8zgzcCcdMq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPF8002542C7


> -----Original Message-----
> From: Abhijit Gangurde <abhijit.gangurde@amd.com>
> Sent: Friday, November 27, 2026 3:07 PM
> To: Gupta, Nipun <Nipun.Gupta@amd.com>; Agarwal, Nikhil
> <nikhil.agarwal@amd.com>
> Cc: gregkh@linuxfoundation.org; linux-kernel@vger.kernel.org; Simek, Mich=
al
> <michal.simek@amd.com>; Datta, Shubhrajyoti <shubhrajyoti.datta@amd.com>;
> git (AMD-Xilinx) <git@amd.com>; Gangurde, Abhijit
> <abhijit.gangurde@amd.com>; Prasanna Kumar T S M
> <ptsm@linux.microsoft.com>
> Subject: [RESEND 1/1] cdx: fix use-after-free in cdx_mcdi_process_cmd aft=
er
> timeout
>=20
> When an MCDI command times out, cdx_mcdi_timeout_cmd() frees the cmd via
> cdx_mcdi_remove_cmd() but does not clear mcdi->seq_held_by[] or
> mcdi->db_held_by. If the firmware responds after the timeout,
> cdx_mcdi_process_cmd() dereferences the freed cmd pointer leading to a us=
e-
> after-free.
>=20
> clear the seq_held_by and db_held_by in the timeout path, and add an extr=
a kref
> to handle the race where the response arrives concurrently with the timeo=
ut
> handler.
>=20
> Fixes: eb96b740192b ("cdx: add MCDI protocol interface for firmware inter=
action")
> Reviewed-by: Nikhil Agarwal <nikhil.agarwal@amd.com>
> Co-developed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> Signed-off-by: Abhijit Gangurde <abhijit.gangurde@amd.com>
> ---

Hi Greg,

Could you please pick up this patch as well via char-misc-next for the 7.5-=
rc1 merge window?

Thanks,
Nikhil
