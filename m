Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796619508;
	b=s5Dw0EQ4wfF9TVYr9uk6fLrju5rY/+/ECGqEpp2meWvvdE7OsIneAOtpVOXV1kVeKbpU
	 YkegR8DtpCxXOK6N4VHlGVXQqcNVrKWOFt7vTEZKX+ORfiTEfdRBsCqGx2+eh7p8PZHct
	 mXmHslRmDkgL3TWROWQVVNoK66Goj1lhvHtuO8fjWIiX6hokP304wnA/8AiXLi2kO/2GU
	 XJsvgGHRgdKfwHni01fSw22CW7v0pxzwM1yBm2U7mTrqZPK+sw0tm4u2fnxQfddOB0i7q
	 sxRwzGBIvCzrzoL4MM+PMCVlIdKH5MRthIhrIB4fCA3tmZLqreLkU1/SwCouAkv6S+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619508;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Vyam4ejEPug9Z7mqzlTTeLZcDLqQ03Ut0FPdlDUK3+0=;
	b=Eyp5CxbhJXAITRkAJw7KtOJGUEBXDBQFWRk5LkfefqZ2f9h/rpQIfU0Y2Czhr3Esb41b
	 ej2VWQNqKybMrfTlQ7nEytQjduGogsIBz14Jrl7QLYdrvLRU8T11wW/7Q4xDpfWAsaXTt
	 lDsTCVBwhTwpALku48+86nvX/0fnD0TwR5uHvdkkTrLxwls7KcD9a/2889xLLUvR1GL0f
	 coJXlCj2b7ILkbYkFrD9KuPTzYoEkAumE27MFl2pvfb1zTnaa/y/gIH7a8bz4lhcnHEKG
	 1dIR9lsHHwy422dzcij/P6BbkLhsi6A9el7Fm8VDPAyb4Lo3I8JRS1KR6C+DpkAUCnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ocphXeWg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.32
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013032.outbound.protection.outlook.com [40.93.196.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFBDC606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFBDC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ocphXeWg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ylYh79uiWEihHGBWeJFvj8fmGtrhr9BynwICwC+P0+a/yEZEAWm1lCGKLsFibe0WNNydu8qJrCDc+iBxkmrWfLQtBrwWY8gUN6aqsHHtcQlqVvZ60MJP9RNyJaLRT1ZBumgZz3KCFt6jQRZk6I7TWRR8qXNGSqXO9L6IgGcrrsgAPv69HuuSiJCOeweHO3lkLWenfju2UkA59E7g2FtZi1YGXNVycp1Dd+SfU594DQdnMXVvCnTvGdnv7b43xpBjQo8w6NlVQiOhP+r8eH4T2vKVl5B9hwQQ8K3D7VvvDBWyTs4472QN1KauYoVWqr8D/yT9syDUSgKk7wYZnalIsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Vyam4ejEPug9Z7mqzlTTeLZcDLqQ03Ut0FPdlDUK3+0=;
 b=qZs/HqUmO6Tt7aoXtNteDqewcK+jpl7wn1C+yezSVN3PBPPhaQDZQ+MmpE0oDR58yBKzHGiSs8oS9tHsPBLGcOyU+alVq7xbZ6IbaC1iQKkOK7keBDcTq9wgKi5zkNf6GssfyX7xY3ZJp2IhVmZB7WPE9a4vhLmBnZa30UrB/gHVqNGW2fJarsfimayQvCoX00Smq6qXYBkBYNrDYB4MBEIfRCqrnvEhkz6VjhjvrM+KE8/wmpsNoNfcAKBwLjGiX+fhCaLBFYv1Dnq6iUPuxWkZXmI0IdzMs6dziVwGVL0UBd+xEjd6/7B9HFeHTPFGboLtRPy1Du5u8RHo4DOtow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Vyam4ejEPug9Z7mqzlTTeLZcDLqQ03Ut0FPdlDUK3+0=;
 b=ocphXeWgvDGlt7wSOKNBltN3SEexrKRQ9FMtZ0iIGIamxfFfvpENj6yWaSWtH0QTDao/FAKqiC04MhV5wPglughdj+/Bgx6MtONLJD6e6sdimiT1cg74KfQal235cY5binbpEUPbeRg9ZZp7P9pKxOAQkaKc1QVp9pIzbE4WwG8=
Received: from BN9PR12MB5259.namprd12.prod.outlook.com (2603:10b6:408:100::17)
 by BY5PR12MB4164.namprd12.prod.outlook.com (2603:10b6:a03:207::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 04:58:22 +0000
Received: from BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed]) by BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 04:58:21 +0000
From: "Garg, Shivank" <shivankg@amd.com>
To: "rppt@kernel.org" <rppt@kernel.org>, "byungchul@sk.com"
	<byungchul@sk.com>, "rakie.kim@sk.com" <rakie.kim@sk.com>,
	"vbabka@kernel.org" <vbabka@kernel.org>, "harry@kernel.org"
	<harry@kernel.org>, "ying.huang@linux.alibaba.com"
	<ying.huang@linux.alibaba.com>, "riel@surriel.com" <riel@surriel.com>,
	"david@kernel.org" <david@kernel.org>, "akpm@linux-foundation.org"
	<akpm@linux-foundation.org>, "matthew.brost@intel.com"
	<matthew.brost@intel.com>, "surenb@google.com" <surenb@google.com>,
	"gourry@gourry.net" <gourry@gourry.net>, "ziy@nvidia.com" <ziy@nvidia.com>,
	"jannh@google.com" <jannh@google.com>, "liam@infradead.org"
	<liam@infradead.org>, "joannelkoong@gmail.com" <joannelkoong@gmail.com>,
	"mhocko@suse.com" <mhocko@suse.com>, "ljs@kernel.org" <ljs@kernel.org>,
	"lance.yang@linux.dev" <lance.yang@linux.dev>, "joshua.hahnjy@gmail.com"
	<joshua.hahnjy@gmail.com>, "apopple@nvidia.com" <apopple@nvidia.com>
CC: "Rao, Bharata Bhasker" <bharata@amd.com>, "kinseyho@google.com"
	<kinseyho@google.com>, "weixugc@google.com" <weixugc@google.com>,
	"linmiaohe@huawei.com" <linmiaohe@huawei.com>, "dev.jain@arm.com"
	<dev.jain@arm.com>, "fvdl@google.com" <fvdl@google.com>,
	"usama.arif@linux.dev" <usama.arif@linux.dev>, "kmanaouil.dev@gmail.com"
	<kmanaouil.dev@gmail.com>, "linux-mm@kvack.org" <linux-mm@kvack.org>,
	"rientjes@google.com" <rientjes@google.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 2/3] mm/rmap: split try_to_migrate_hugetlb_one() out of
 try_to_migrate_one()
Thread-Topic: [PATCH v3 2/3] mm/rmap: split try_to_migrate_hugetlb_one() out
 of try_to_migrate_one()
Thread-Index: AQHdgYOe9HhS0bhXkUOpO7GSdltKyLdJzJcAgAARDwCAAALggIAAAzmAgAcoYIA=
Date: Mon, 7 Dec 2026 04:58:21 +0000
Message-ID: <bc13863f02e595c464545af3a2c8ff09c349b03a.camel@amd.com>
References: <20261126-migrate-rmap-batch-v3-0-4112998fb472@amd.com>
	 <20261126-migrate-rmap-batch-v3-2-4112998fb472@amd.com>
	 <d9be1276-f380-4413-a27c-076072d2b2f7@kernel.org>
	 <594ab821cc50fa7d54010c2c9f8e447b3d9a23a4.camel@amd.com>
	 <db48abaa-b48f-4e9c-8b88-3b6fd64dd9ab@kernel.org>
	 <7c566a3d793dee253be6c17ec01c9b732d5b3a9a.camel@amd.com>
	 <d749c281-9494-4cb3-9cfd-2f75ec1e37fb@kernel.org>
In-Reply-To: <d749c281-9494-4cb3-9cfd-2f75ec1e37fb@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN9PR12MB5259:EE_|BY5PR12MB4164:EE_
x-ms-office365-filtering-correlation-id: 00285e12-bcd0-4226-65ee-08df541eb77c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|23010399003|7416014|1800799024|11063799006|4143699003|6133799003|261009223027099003|921020|38070700021|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026121527099003|261021121427099003|261022075727099003;
x-microsoft-antispam-message-info:
 CfNxJk8BINzd9FHt7VYm2b+dT0afOHNP28UCIH0Rw5mUIftfmPmqxzMVCTh6hYlsvaYSlRgUomqZvC/bF4KiDy4jiZr8Wg+8XfZoBy/ZRuJ2bO7SqSWdlIblsEQ6MpS0mA+zhh21fDXkhRknqq+yEUv4JeezQG7waWfxOItf5+gjCvX2PKM9DU/RnVatnuTpnGMNolVjSAO8yWG5uCq7BLf9si0/HO7v8qk2zHzDzO0RCSRM4qlSM8Y2ckUy+hLsM1QVDmEIdKpB6h18JRtIQIZOo45QmkPrw5su4zJbFANwI/Zw9KUvSsZshZCMo3bAtpMC1Api9cF/VuirRgugrjYkSUUGcFTSKkbztF0EaJFboz1xjoTZ0Hkz2Pu4s+PFTO+lhqbq1/Kg7k+EHcnWdyJ+gIS7xp3u60K5BgZxWlwpAkIftpRrVza/bvFKjgwbp2fV5dlRNiybsHO0Sb8HH9DxKu22yjZY9foliESGKN7JlevRB93mttilN6xEtZKZr3lp0lSem9qH6ULiLE29y3smu6n1JXCAkH8r9lijplPzfn5b9spqHUEnWQW9r9JjcejSxuw54ZEVUiYTOK13NfwFJN6LRgYFnDku2mi1G36kypUH2XjJsCK6mwHx1rZLBbSgIIrG7ABv3NkGrHC2E8yKJsYQjrhQQlM4TO5gv1QNwFyNMHOjDiyK552Xt1Fgr1r7rNzDuSkm8sbjfDSsZbv2nD2GKU9GmtKBbNGTmr0s0GwFCAfPdjj2RvWrEbr6
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR12MB5259.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(7416014)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(921020)(38070700021)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261022075727099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RFJ6cEo4eFRycGphd0EyKzdpRlg1QXNxM3d1ZUpNM1JkMkkxc2lNWWoxbjM2?=
 =?utf-8?B?RkN5d21uRnpyaTJFc3U4MEdYK3BGMmdNdFdjSmZEaXR0enp4VGI0SGViWDBL?=
 =?utf-8?B?bWc2MWhEd0R0cWtXL1U3RUtlMSs5WGdKWVR1VmVwQ1ljY0EzOHdxUURKWWhG?=
 =?utf-8?B?ODFkaVJqQzQ1emNmY2VJVlplYTY1V2hUOXF2WlppWXNvOWFIOVVSSVVrd1ZS?=
 =?utf-8?B?VFRjdkJNRytyS1o3SmQxWFdRdVBoNU10L2VsWGJ6cjFIaVluTC9oUFkvWjJC?=
 =?utf-8?B?aUZ6TFlqc2dPMTdXb2h1WkRSRXdPL24zeDN6QmxhV1BmdElvWjJwckN5QmZR?=
 =?utf-8?B?bkU2bmRFZDRaWWFPL3pNVWZ5L3ZjcHNaUEowa1ZCMkFpMnhyalpSNkhVZEVr?=
 =?utf-8?B?RTRWeXVPQmJMYy9RTmY5alQ1Z2pkY3E0aUVIb0M5aE8yR1FSTlVzYUs3VWNx?=
 =?utf-8?B?MU53ZVg5cXRxQ1FtL1VDckV2MElwVy91ODZaUWhzbkpDSm15QWRQNnpaTTBs?=
 =?utf-8?B?dzB2L1ZvcnhEZlRhcCs2ZGYxd05JeHh4L0FzVW9yU0NUNHFmaUpSMS9lTEhD?=
 =?utf-8?B?U1I4aEkyTFBuSE5hRHVjdXo1Z2JhcGg5TFcrbVc3ZWFneE9VRE1rZ1JET2dL?=
 =?utf-8?B?dm5mMDFmTTBDWFlPbWhiMTJmVld3TEhUcUlDYjNBQ1ovenZUd3VIVmdNK29s?=
 =?utf-8?B?bkVMZmF5UGVuV1Q5dVNGYURTNVI3Z1NaQnd5VjRnem1TN2x3UUN3cGJMbytD?=
 =?utf-8?B?NHJ4Vi84UW5OTHBmQVVjQkNCdmdCRnFRTHZWZUNodE9EbE5RR1N0emk2eTV1?=
 =?utf-8?B?d05QcEU2Y3RrTEVLZ0dMSnNQeGdwaWlUbW9NRmE5NnlicjBXdnlHU0FpVkZk?=
 =?utf-8?B?cXh4Vm1ZSWdmT0N6Ukc1eVYxYU55U3ROZzlwU0phQ1JodnViRjF4TzNQZ3ha?=
 =?utf-8?B?WGlKblJ6NUpvUlliSll5UlNOV1pUdFJxaXQzcW82cEtrTTBucUhsanJRY2ov?=
 =?utf-8?B?VlAwRk9Ca3BzR2FpRTJma2I1TzFzZE5MbStyb0haQVhyZ2dmOEprZkYwNjRt?=
 =?utf-8?B?RTBTUXpNRzJOaC9XME00aWVXdWk4NGpPQXVJU1ZtVWowZnFCRE53ZnVEbmdz?=
 =?utf-8?B?aFV2N3pxRXNqNlNXbUN2WnVPN0RyL0F1c3hvWi9WQXlwVWRSZUlMRnZsWUNM?=
 =?utf-8?B?eUVqUE5nT1ZhOVNuTEJsdEptMGNCVEtHdTRMLzlqVDhLNXJKTk5rVFphZ3M1?=
 =?utf-8?B?U2p1U2cwUnRLYjZhUE9hKysybUxyN05rRjhNMEE5dGZLaXJFV2IyUW1yWk5P?=
 =?utf-8?B?K3Z6bnppTmNGRzJHWjloMTYvUkt2STJxZ3M1VjU0TEVUK0l4eG5PMzIxV3E5?=
 =?utf-8?B?dVdwTDQrZXMxVTBwV3l6bHR6d2k4L2EvTjgyODUvS21FZUxiZFRtMHZEc0Zv?=
 =?utf-8?B?TDgvWjN5R29LMURBcksxc2IvZXRxUy9QMElMeDh0SFMrRkx0ZWE5dk5QemhM?=
 =?utf-8?B?YkZsUmJVS2JFczAzZVpiUkRwd0E5ZUhidnpsRC9yYXJDSVd4bG5lQllBalla?=
 =?utf-8?B?ZXhWT2xGVEU1aWpxeHBCL1RoSGloTVpEMUJiNC9helVNdmRQcVVCQno3cTM3?=
 =?utf-8?B?U3pqQWd1OFNpRFVRUGI1bk9ZUGJ5QjZzQWpUWDBTcEZmMkR6S0lzWjlrTVIz?=
 =?utf-8?B?eTg2MW5udm1VRmF6dCtCL01pcDZoVkJBWUU0L1Q0TlM4VklCb2xIU1VDSUNy?=
 =?utf-8?B?cUFUOHY5VGFKcFY0ZWF1d054Zmg1VGhIWUJReHNxMTlJdkhBTEd0YVExYmRX?=
 =?utf-8?B?cStNZkRYQjRjVnNyMVR6WWtmRTBNQXluOVB0dnI0ZkxybUZ0NUFWWUxPZTRt?=
 =?utf-8?B?bnJtZ3dEa2d0MzJWZWdSYkU1RFNCV29pcVJwOGZNRjd2QW9DTG9lZGpWOCsx?=
 =?utf-8?B?YUNqNCtGVUZBZXFKZ21VQUZnb3phV3N1clU4alVEZEthSnpTdmJKWUdSWWJ2?=
 =?utf-8?B?Z1hVNU5PQ3F5MUtDV2VDSTdTTDd4VjNxU1VrNDJCWTlZVnpTRVRTTXo2STdN?=
 =?utf-8?B?My9mSXN5aTNPNWgwQnBNZEg5dG45M21VT1o5bk1NUnliVzRGelFhVEZYR2Yv?=
 =?utf-8?B?Ylc5MWN3Qk5welNGYUg2R1ZST0JTMU83NExJODhDcmJYbkNsUENXVFYzZFdG?=
 =?utf-8?B?ZEtCMkFRa0hzUG1yU1RQTTd6aUxybTdjWDBYa3VPN0ExMlByNjN0ZDRUcDll?=
 =?utf-8?B?VlFoT2V0R2VMSThBRWxLZGNuMkZsYmF6ZEJ4Nk45NnNLZnZaak1UMTVyUHVh?=
 =?utf-8?B?SnpYMXl2UExveHRYTUNVcGRlbnZISkV4b0ZNWHBOOTJSeUtkWU9Ldz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <959C9603EFD4534598206CE047F07BCE@namprd12.prod.outlook.com>
Content-Transfer-Encoding: base64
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
X-MS-Exchange-CrossTenant-AuthSource: BN9PR12MB5259.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 00285e12-bcd0-4226-65ee-08df541eb77c
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 04:58:21.3829
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2F5TQYzpRJXRP/MVbbxhW/Td+FgTv4BkBaVkSLhwxz+JU1kt5IMf3L9Q/w32GWzjeLKVAJyKftRbep+0mzcEdQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4164

T24gV2VkLCAyMDI2LTEyLTAyIGF0IDE2OjM5ICswMTAwLCBEYXZpZCBIaWxkZW5icmFuZCAoQXJt
KSB3cm90ZToNCj4gT24gMTIvMi8yNiAxNjoyOCwgR2FyZywgU2hpdmFuayB3cm90ZToNCj4gPiBP
biBXZWQsIDIwMjYtMTItMDIgYXQgMTY6MTggKzAxMDAsIERhdmlkIEhpbGRlbmJyYW5kIChBcm0p
IHdyb3RlOg0KPiA+ID4gT24gMTIvMi8yNiAxNToxNywgR2FyZywgU2hpdmFuayB3cm90ZToNCj4g
PiA+ID4gDQo+ID4gPiA+IEFncmVlZC4gU28gSSBjYW4gZGlyZWN0bHkgdXNlIGZvbGlvX3BhZ2Uo
Zm9saW8sIDApIG9yICZmb2xpby0+cGFnZS4NCj4gPiA+ID4gDQo+ID4gPiA+IHRyeV90b191bm1h
cF9wb2lzb25lZF9odWdldGxiX29uZSgpIGNvdmVycyBib3RoIGNhc2Ugd2l0aCB0aGlzDQo+ID4g
PiA+IAlWTV9XQVJOX09OX09OQ0UoIXB0ZV9wcmVzZW50KHB0ZXZhbCkpOw0KPiA+ID4gPiAJVk1f
V0FSTl9PTl9PTkNFKHB0ZV9wZm4ocHRldmFsKSAhPSBmb2xpb19wZm4oZm9saW8pKTsNCj4gPiA+
ID4gDQo+ID4gPiA+IHllcywgbWFrZXMgc2Vuc2UuIEknbGwgZG8gdGhpcyBpbiBWNC4NCj4gPiA+
ID4gVGhhbmtzIGZvciBzdWdnZXN0aW9uLg0KPiA+ID4gDQo+ID4gPiBJZiB0aGVyZSBhcmUgd2F5
cyB0byBoYXZlIHR3byBmdW5jdGlvbnMgYnV0IGhhdmUgdGhlbSByZXVzZSBtb3JlIGNvZGUsIHRo
YXQNCj4gPiA+IHdvdWxkIGFsc28gd29yay4gQnV0IGxpa2VseSB0aGVyZSBpcyBubyBlYXN5IHdh
eSB0byBnZXQgdGhhdCBkb25lLg0KPiA+IA0KPiA+IEknbSB0aGlua2luZyBvZiBzb21ldGhpbmcg
bGlrZSBoYXZpbmc6DQo+ID4gDQo+ID4gdHJ5X3RvX3VubWFwX2h1Z2V0bGJfb25lKC4uLiwgYm9v
bCBpc19taWdyYXRpb24pIHsNCj4gPiAgICAgICAgIC8vIGFsbCBkdXBsaWNhdGUgY29kZQ0KPiA+
IAlpZiAobWlncmF0aW9uKSB7DQo+ID4gCQkvLyBtaWdyYXRpb24gcmVsYXRlZCBzdHVmZg0KPiA+
IAl9IGVsc2Ugew0KPiA+IA0KPiA+IAl9DQo+ID4gfQ0KPiA+IHRoZW4ganVzdCBjYWxsIHRoZW0g
bGlrZToNCj4gPiANCj4gPiB0cnlfdG9fbWlncmF0ZV9odWdldGxiX29uZSgpIHsNCj4gPiAJdHJ5
X3RvX3VubWFwX2h1Z2V0bGJfb25lKGlzX21pZ3JhdGlvbj10cnVlKQ0KPiA+IH0gDQo+ID4gDQo+
ID4gdHJ5X3RvX3VubWFwX3BvaXNvbmVkX2h1Z2V0bGJfb25lIHsNCj4gPiAJdHJ5X3RvX3VubWFw
X2h1Z2V0bGJfb25lKGlzX21pZ3JhdGlvbj1mYWxzZSkNCj4gPiB9DQo+ID4gDQo+ID4gVGhpcyB3
b3VsZCByZW1vdmUgdGhlIGR1cGxpY2F0ZSBjb2RlIGFuZCBhbHNvIGVhc3kuDQo+IA0KPiBSaWdo
dCwgSSB3YXMgcmF0aGVyIHRoaW5raW5nIG9mIHdheXMgdGhhdCBkb24ndCByZXF1aXJlIHVzIHBh
c3NpbmcgYm9vbGVhbnMuDQo+IE1heWJlIGEgZnVuY3Rpb24gcG9pbnRlciB0byBnaXZlIHVzIHRo
ZSBuZXcgcHRlIG9yIHN0aCBsaWtlIHRoYXQgLi4uIG5vdCBzdXJlLiA6KQ0KDQoNClBlcmhhcHMs
IHNvbWV0aGluZyBsaWtlIHRoaXM6DQoNCnRyeV90b191bm1hcF9odWdldGxiX29uZSggIC4uLiwg
KihzZXRfZW50cnkpICguLikpIHsNCg0KCXNldF9lbnRyeSguLikgLy8gY2FsbGJhY2sgdG8gcG9p
c29uZWQgdW5tYXAgb3IgbWlncmF0aW9uIHNwZWNpZmljIGNvZGUuDQp9IA0KDQoNCmh1Z2V0bGJf
c2V0X21pZ3JhdGlvbl9wdGUoLi4pIHsgLy8gbWlncmF0aW9uIHNwZWNpZmljIGNvZGV9DQoNCnRy
eV90b19taWdyYXRlX2h1Z2V0bGJfb25lKC4uKSB7DQoJdHJ5X3RvX3VubWFwX2h1Z2V0bGJfb25l
KC4uLCBodWdldGxiX3NldF9taWdyYXRpb25fcHRlKQ0KfQ0KDQpJdCdzIGEgYml0IG1vcmUgaW5k
aXJlY3Rpb24gZm9yIGp1c3QgdHdvIHVzZXJzLCBidXQgdGhlIGNvZGUgc3RheQ0KaW4gaXRzIG93
biBmdW5jdGlvbi4gV291bGQgeW91IHByZWZlciB0aGlzIG9yIHByZXZpb3VzIGFwcHJvYWNoIHdp
dGggYm9vbGVhbj8NCg0KLS0NClRoYW5rcywNClNoaXZhbmsNCg==
