Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796225327;
	b=GAKxDAC2XDBIHumtENFRn0FG38BhT96boC5oJuh1ZDn3kSUFlityacOcy9hYETs/J7a+
	 IyU+Jaj+1sHNwWxIzYye5jUiPh9A6VmDGRp656Io4M88taaYdrJ/xEeaFAJ/t3BxCiJfr
	 Zbk5Q8QFmxFvtFNNDLel1b9yCmL/7xy4h8ch4qi4+rOqH1XViAZOG8oXXCpF629vtpRnt
	 Fg4RA1OdJZ+q+1paZAsSF2pE/ZWoiTqh6iSvq6NEi5lTUQwT79sUBXys0F2pATCO0OC9k
	 NSJ6W5FzDSTNjSSNOdu8OgiMAjrp0WB9s5OLoM/C5V441OCqPLVbnjXsBDp/q5SivtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225327;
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
	bh=pXg2xEZPEYBJLqZmy9Fded9QFtoQ/MlESSxHt6wMh1s=;
	b=FctOoKF1fbJHNmjIKtz7n48uQ9eYgHVCLaSQGJ4ZWs+6j71nWphLfSRiYzyioE5w16Xc
	 /m+RbCouVQJhrS0VL7zgWyhOcymo2sVao6xoLuh/TnQAZ1yuE4SJmiRps4vhGw2toIDVD
	 l4HiaCEfd4gjD2KqWoJVbbLeXzYBANq/tjulgEU2oL5InVpMbCDz5ojy2Wp53WGikmggC
	 6YpoUteuU9f8bu8YiBUCoxCHg5AqnBqgC4XOEq35VvdsnW+SbK3RXFntq949gITb+EPqv
	 otvdLzOXKFyOhNL7IY2CB/1+j1XD60a+OkfyCqYl1oRVze+jAlK1U980wi6+ULlvK7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Xu7OlwX0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.29
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013029.outbound.protection.outlook.com [40.93.201.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A74606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:28:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67A74606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Xu7OlwX0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UXSbBAk2YRj5Z0RK0DObLJMGE5bYt3mhZqcKdHQYO0KJghm0GrKZ11QD1uinSezGb477BLuz5yjLQDS9NOO1fB+GSs0i8Q5nBnut63qpKfGu74wrm+6mF0oPBIhcxBf/b+GgBNEhRQOgbykixTzaO/rMFffAABrJBkUR1KpodrS5S8GKhTdxI/WDBFGfQ9RdIdB85bqv14MR9uv/aDILT7p4LtzvTLZaBDfVpD4eqD3TjSOmvpSy2pE5iIpUxL8Be9YpEduwMX1eFQu2bLd8vPg4lm+BrcCsVHpbo30F6eXAn/j+F5u4nNb2FapdTjUF2Zd7ZlzcUkWcn4thJw0xzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pXg2xEZPEYBJLqZmy9Fded9QFtoQ/MlESSxHt6wMh1s=;
 b=v8lJKXg2ff6WRcMddF9a+GdyZr4fexw+mS62Ng7VmwgeCspw6fnTEwOqVwzLwGp+PQ2rtvn+ZghTvcyNacwJaq1aIDD6MtD42Mh5CsdRq3Xh8L6fa5ZU/PFi8r6h1X9fwfh8jYxVIbDPMAI2EMKYAOD8D6egOrbXoeC0Bt2bLli9IQgGhda1+PwU0qNrjaTApFMG7ToNOFcj+j6O0ijqxQOBDOrvUe3biQfZbxn3QSS1hKqJkJ0K6W0th79CXfBwbUGsLJc7Fl2zdecZ5is2idEU276k91yuDU6tCYrkN5HSLHVR5QoKgbTrO7UlgoKBi9tGk9DdizK7c0gGjaapug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pXg2xEZPEYBJLqZmy9Fded9QFtoQ/MlESSxHt6wMh1s=;
 b=Xu7OlwX0r71vMkwgLT13WMMFtO9Kp2eEI/mUwNqvl8rtLGJh0Kveiz5Awj7Tdc0gQ6Th5vCAqjdvjX3Pi/yZ2my4xSmni5lpLINiomPonZVz+ppiD7MSA7SZrhqiS0pMewB/BmiU77LYvvwe1hQ2yBzrb27zlQDhdGcsgg3hE+8=
Received: from BN9PR12MB5259.namprd12.prod.outlook.com (2603:10b6:408:100::17)
 by MW4PR12MB7216.namprd12.prod.outlook.com (2603:10b6:303:226::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Wed, 2 Dec
 2026 15:28:29 +0000
Received: from BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed]) by BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed%6]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:28:29 +0000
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
	"liam@infradead.org" <liam@infradead.org>, "jannh@google.com"
	<jannh@google.com>, "joannelkoong@gmail.com" <joannelkoong@gmail.com>,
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
Thread-Index: AQHdgYOe9HhS0bhXkUOpO7GSdltKyLdJzJcAgAARDwCAAALggA==
Date: Wed, 2 Dec 2026 15:28:29 +0000
Message-ID: <7c566a3d793dee253be6c17ec01c9b732d5b3a9a.camel@amd.com>
References: <20261126-migrate-rmap-batch-v3-0-4112998fb472@amd.com>
	 <20261126-migrate-rmap-batch-v3-2-4112998fb472@amd.com>
	 <d9be1276-f380-4413-a27c-076072d2b2f7@kernel.org>
	 <594ab821cc50fa7d54010c2c9f8e447b3d9a23a4.camel@amd.com>
	 <db48abaa-b48f-4e9c-8b88-3b6fd64dd9ab@kernel.org>
In-Reply-To: <db48abaa-b48f-4e9c-8b88-3b6fd64dd9ab@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN9PR12MB5259:EE_|MW4PR12MB7216:EE_
x-ms-office365-filtering-correlation-id: 8cd55e49-83e5-46e0-00b1-08df5088eaff
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|4143699003|6133799003|18002099003|22082099003|261009223027099003|921020|56012099006|10067099003|261026140227099003|261022105027099003|261028144727099003|261026121527099003|261022075727099003|261102123227099003|261021123027099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info:
 3pDOzEy70pQ+33FGWLKtKgyMN7XznUj4qHZpQbxm1jGDQMUUIpjeVwCqoDkPuONhoSGyOEWRCptR9yQODeoDc5fy3waaUx+5gi08SfWJjP8STZBLgGyzZsbgNQcUn8VSH6H5xcEkhtOvcaQrV+rV5eOyWeEfi0bBfmefOAcgt6ITAreRrSzSpHsrTVHRv0GRjJ6wT+IcXYx8ozfAq55sj99AMbmrDz5WpMCrFPrmK6mrTKTjocehytiNsc5byDYpqY5jQxc6a6Udu8XTigbaXDerXWoz1FcPBv6vD8qOCIG1JCkTUaKwZTk/kahRkOqWpLrrK0IBOxxaCq8s6kM8K0iqg3+Wur1Lc9VX+UooH9KCcGXIlGdRbjGhpWd1B/40OMPCBfhZVv9fMsYUqm2eKKE+L6/CXeECCftVYdTtrZhZAAur+tZ8foHLWUGbSGux4E9j2AhuEyHE/E1CQtkS+4d+BVQPYTJo+aeOMsneqpbD4QpGeMGLqhtNBK+pNLTApOvNi3oYzvda4nEdOrQ15BD3ackmN5+i3mHG9gSTfqljtNEVOVsQruyvxWnm5QUu6JW5v/m1Nt2HkJ9I5/TpRLO06mIjw/7WvKaeocXAxT2Xsr5OWPenyEKF+ycIqTXqU5ZJ0LOnp0emwnfhL4eOA1YULM/m5ikbbmcFGz1zsnpuTymv/dPjaYDvI2XoxAq/mZ85W5OJ4wCgWpqBmW1Pd6xD+v8iT3djrOhNuG1YJsvTONH7AVTngILttL1NGLxn
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR12MB5259.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(261009223027099003)(921020)(56012099006)(10067099003)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261022075727099003)(261102123227099003)(261021123027099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?YVM1b0xRMXY3cFJjeWNhRllVZ3NVU0pua2VLNmt1anByN1pLRmJ1TkNwdW5s?=
 =?utf-8?B?d0pJeE81YkNsUFpxRU0wNFU4WGdFSWhibGM3UlV2TlAzQnBldVE2REZ0Y21l?=
 =?utf-8?B?RDdVRVB3bm0yNm9XN2VQbXc5N2NWNEZJVTdyQ01YZGJQK2U2cWM1ck1xa2Qy?=
 =?utf-8?B?UlRKbVJMd1JzalNoWmtIbDVHRDNvZ2paTUw5b0JHOHBXWktvVlJ4TmY2a1BC?=
 =?utf-8?B?aFdkRzNhdmpYaEs5cndIZGswTU50RjhtTzlLRlNQbUpoNmRubEFxdHFVaXV1?=
 =?utf-8?B?ME5CbUg1U3pTcGViS2NPd2VRelNPcFVOeVRWWUlxMS83VklYaTFkS3RZVjgr?=
 =?utf-8?B?Ui9pa29nSC9WQzZFUlAwU1JQLzBLSzJPVnJGOXN1YlpxQVkzQVBqTFZXQkNL?=
 =?utf-8?B?ZE9pOGFOaDJOQ0ljUm5ZdHlHVTJrVGlIUjRJL0VITzZMV1hTK1BOcFVpUFZo?=
 =?utf-8?B?T2p0d0RPRmk0QXN6U2x6YXZYUHhYUTREb3duQjMrYkNvN0YxMytTaHJ6Z0hw?=
 =?utf-8?B?WlFRTkFHc1d3ODd3SmVhYXo3eURyQzkzTjhzN2NncGpBeThjMThyVmhpNW1l?=
 =?utf-8?B?WXZzN2NjT0h5anN6M1ZHMURwMGNaMnVZR0FJQyttSG5aUytkMzhKb3kzZTVt?=
 =?utf-8?B?RTVQSkdXUGNXdEpZTmIzYVAzOVJCUEswdWQ3ZmdWdHpnR0lvWFJnMmZSdHBw?=
 =?utf-8?B?R3ZxL2NzejZNSSt1UmZyYWxYZHlvUUhsc2VxWkVKeWQ0SlVGVGV0S2c0NUtq?=
 =?utf-8?B?UjZTN2hYcytEcm5yUGRuU1lwZGRTUHd4VDZUSEYwMWZGZSs1ajJOY0FqSlVM?=
 =?utf-8?B?bEJ6NTVBRDJ6bHlEU25oRlJ2OFM3bnF4M0VIYXZhTlg4OWtUZ3MxMHdtVC9G?=
 =?utf-8?B?dVVOM1ZHekFiYjgwTitpU1ZYTEN0eElsVGpOeFJDWk54N2ZKSG85cm90akho?=
 =?utf-8?B?NFlmRHYrUVNwVnBqVGNseE5iSXZEcmpkNGpVRTdmTmJpUkJpcXEvVjNQejhx?=
 =?utf-8?B?Q1NGM3JFMXdEZzlVekxaRmhGempaS2x3ZzJ5Zjd4ZHlHcm9Qd3YxSHNOTllJ?=
 =?utf-8?B?UW9QUzlVOHlKR0NTUGxrMDVaVEEwN1FGMDlWOU5lTTh5dktRb0swTDJKbDRn?=
 =?utf-8?B?WXZGVTJzZmgybWo1QWY4Q3JGdTY4RTNpOTNXanA3UHdRaVdkL1VwclZVSk50?=
 =?utf-8?B?ZDc3a0JvRU54dklEKzR6dFdVRUV1UkZ6TEt0NFFWbkYrNGxtamljaS9xTlQx?=
 =?utf-8?B?Q283T0w4MzB3ckd0eWY2UUFnRys5S09LdHlRemRFSm45RE9CRzRCNHk4K1cz?=
 =?utf-8?B?eW5EVDJnOFBicnFwV240S1c4UCtEMEZSdHV5SEc1V2U4dE9HMGVhSkcrQThQ?=
 =?utf-8?B?VFAyRXBhYWQweUlhenR0QllSN0ZYbzRhNlRnZjBpOXpyNnN4ZFFpMVEvK05z?=
 =?utf-8?B?RU90Wm1mS0xlU29mTG5VekRXZXcwSWRDWkgrY08wclMxajFlaUYvSC9QZUpD?=
 =?utf-8?B?RzdrL1B3NVI0YXVtd2ZWTWhncHBVODZqeGJvUHROd2NyL1hTK2tDUkVGbm0z?=
 =?utf-8?B?eEZpUGw4ZFhmQitYSWdwS3J5ckRnT0JFcllBS1hDOWdQVnJiZTlCTkVmNTdt?=
 =?utf-8?B?TzRjN2t0VG1pbDFTamRuc3ViRmMydDdjUUNFMkVIb1lIdFJBS2N3UW5PeW80?=
 =?utf-8?B?b2ZpTEFBUXdDWit4QktZWi9zdkhMZ1VDZE1BTGwxU0g4RVpEYUMzR1BpakZj?=
 =?utf-8?B?aGc1bkFXdWZsQVc3L3NuUnZCQzRwVTZwNWRuVDNZNklBWVBwcGUvcDAyWmFX?=
 =?utf-8?B?Tmw3VWh1eTMzUHkxR1Z1QWtWSHkxV3ZFNnRVRy9pMVFwRDhVc0hyMlhtbTFE?=
 =?utf-8?B?YnJVQnBjQlJJeHhLSHUxZXBMN0U5bHp6QjZraytlT2FrUVBCYkY1NS9nUVJI?=
 =?utf-8?B?QlZpanBrT1RId1M2eFJIY3FqSTNUYjdMMUN4Ym5ycm5OZzRCZHoxWEJTU293?=
 =?utf-8?B?c01RVjlXWmtnZC82Nlhqa1FIak9ZQmlsRlJoWlNUS0x3aG0vVzBEWmZ5NGVw?=
 =?utf-8?B?SDBmVXBRK3k4ejhWSTN5bkJkcXNWTmpEZTdkUmEzdnFQSUE1QnZiWTZSKzdW?=
 =?utf-8?B?QTdlSjBEUTNYQVZRVWZyZHVEMGpKOTUwNXZzTC9yWk9BVzRxa1dtQUM2NEgv?=
 =?utf-8?B?d2ZzbTArcFBmYUpSNHhDajJkNklFK3U2ZVBlOFZUR1hoZmY0NHdIU011aW80?=
 =?utf-8?B?bWV0T1I1SGxHN2l0dDNEWjNhZk9nQVI2Rk9JbUZKaUQxNjg3QWNnVmhTSUZs?=
 =?utf-8?B?ekVhUmxPQ2NwbW4xdGE0bHhyazFBQ2J0TWhQZFEzem1PcW10TU1Ddz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <D17FA22524DE7544B427F9CD2F11CF9F@namprd12.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 8cd55e49-83e5-46e0-00b1-08df5088eaff
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 15:28:29.7737
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gwlNITIa4cPpX+f7BxWJEhbPrWJBQl71+NYhnksZ9ro3LZzuIrofMOvASTUa+y2hdQ43mBNc8di30Ux3amEP4A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7216

T24gV2VkLCAyMDI2LTEyLTAyIGF0IDE2OjE4ICswMTAwLCBEYXZpZCBIaWxkZW5icmFuZCAoQXJt
KSB3cm90ZToNCj4gT24gMTIvMi8yNiAxNToxNywgR2FyZywgU2hpdmFuayB3cm90ZToNCj4gPiBP
biBUdWUsIDIwMjYtMTItMDEgYXQgMTI6MDMgKzAxMDAsIERhdmlkIEhpbGRlbmJyYW5kIChBcm0p
IHdyb3RlOg0KPiA+ID4gT24gMTEvMjYvMjYgMTA6NTMsIFNoaXZhbmsgR2FyZyB3cm90ZToNCj4g
PiA+ID4gdHJ5X3RvX21pZ3JhdGVfb25lKCkgaW50ZXJsZWF2ZXMgaHVnZXRsYiBzcGVjaWFsIGhh
bmRsaW5nIHRocm91Z2ggdGhlDQo+ID4gPiA+IHJlZ3VsYXIgUFRFL1BNRCBtaWdyYXRpb24gcGF0
aCB3aXRoIGZvbGlvX3Rlc3RfaHVnZXRsYigpIGNoZWNrcw0KPiA+ID4gPiBzY2F0dGVyZWQgYWNy
b3NzIHRoZSB3YWxrLiBTaW1wbGlmeSB0aGlzIGJ5IG1vdmluZyBodWdldGxiIGhhbmRsaW5nDQo+
ID4gPiA+IGludG8gaXRzIG93biBybWFwX29uZSBjYWxsYmFjaywgdHJ5X3RvX21pZ3JhdGVfaHVn
ZXRsYl9vbmUoKS4NCj4gPiA+ID4gDQo+ID4gPiA+IEZldyBtaW5vciBjaGFuZ2VzOg0KPiA+ID4g
PiAtIFNpbmNlIGh1Z2V0bGIgdXNlcyBzZXBhcmF0ZSBjb3VudGVycywgdXBkYXRlX2hpd2F0ZXJf
cnNzKCkgaXMgbm90DQo+ID4gPiA+IG5lZWRlZCBmb3IgaHVnZXRsYiBwYXRoLiBBbHNvLCB1c2Ug
aHVnZV9wdGVfZGlydHkgaW5zdGVhZCBvZiBwdGVfZGlydHkNCj4gPiA+ID4gLSBObyBQVk1XX1NZ
TkMgZmxhZyBpcyBuZWVkZWQgZm9yIGh1Z2V0bGINCj4gPiA+ID4gLSBodWdldGxiIGZvbGlvIGhh
cyBzaW5nbGUgbWFwcGluZyBwZXIgVk1BLCBzbyBubyBsb29wIGlzIG5lZWRlZC4NCj4gPiA+ID4g
LSBDb252ZXJ0IFZNX0JVR19PTiB0byBWTV9XQVJOX09OX09OQ0UgYW5kIG5vdCB1c2UgaXJyZWxl
dmFudCBXQVJOIGNoZWNrLg0KPiA+ID4gPiANCj4gPiA+ID4gU2lnbmVkLW9mZi1ieTogU2hpdmFu
ayBHYXJnIDxzaGl2YW5rZ0BhbWQuY29tPg0KPiA+ID4gPiAtLS0NCj4gPiA+ID4gIG1tL3JtYXAu
YyB8IDI1MSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLQ0KPiA+ID4gPiAgMSBmaWxlIGNoYW5nZWQsIDE0NCBpbnNlcnRpb25zKCsp
LCAxMDcgZGVsZXRpb25zKC0pDQo+ID4gPiA+IA0KPiA+ID4gPiBkaWZmIC0tZ2l0IGEvbW0vcm1h
cC5jIGIvbW0vcm1hcC5jDQo+ID4gPiA+IGluZGV4IDMwNDU4MTg1NmQ2Ny4uZmU4N2RmMDZmYTA2
IDEwMDY0NA0KPiA+ID4gPiAtLS0gYS9tbS9ybWFwLmMNCj4gPiA+ID4gKysrIGIvbW0vcm1hcC5j
DQo+ID4gPiA+IEBAIC0yNTUzLDYgKzI1NTMsMTM4IEBAIHN0YXRpYyBwdGVfdCBtYWtlX21pZ3Jh
dGlvbl9wdGUoc3RydWN0IHBhZ2UgKnBhZ2UsIHB0ZV90IHB0ZXZhbCwNCj4gPiA+ID4gIAlyZXR1
cm4gc3dwX3B0ZTsNCj4gPiA+ID4gIH0NCj4gPiA+ID4gIA0KPiA+ID4gPiArLyoNCj4gPiA+ID4g
KyAqIFJlcGxhY2UgdGhlIGh1Z2V0bGIgcGFnZSB0YWJsZSBtYXBwaW5nIGZvciBmb2xpbyB3aXRo
IG1pZ3JhdGlvbiBlbnRyaWVzLg0KPiA+ID4gPiArICoNCj4gPiA+ID4gKyAqIEBhcmc6IGVudW0g
dHR1X2ZsYWdzIHdpbGwgYmUgcGFzc2VkIHRvIHRoaXMgYXJndW1lbnQuDQo+ID4gPiA+ICsgKi8N
Cj4gPiA+ID4gK3N0YXRpYyBib29sIHRyeV90b19taWdyYXRlX2h1Z2V0bGJfb25lKHN0cnVjdCBm
b2xpbyAqZm9saW8sDQo+ID4gPiA+ICsJCXN0cnVjdCB2bV9hcmVhX3N0cnVjdCAqdm1hLCB1bnNp
Z25lZCBsb25nIGFkZHJlc3MsIHZvaWQgKmFyZykNCj4gPiA+ID4gK3sNCj4gPiA+ID4gKwljb25z
dCB1bnNpZ25lZCBsb25nIGhzeiA9IGh1Z2VfcGFnZV9zaXplKGhzdGF0ZV92bWEodm1hKSk7DQo+
ID4gPiA+ICsJREVGSU5FX0ZPTElPX1ZNQV9XQUxLKHB2bXcsIGZvbGlvLCB2bWEsIGFkZHJlc3Ms
IDApOw0KPiA+ID4gPiArCWVudW0gdHR1X2ZsYWdzIGZsYWdzID0gKGVudW0gdHR1X2ZsYWdzKShs
b25nKWFyZzsNCj4gPiA+ID4gKwlib29sIGFub25fZXhjbHVzaXZlLCB3cml0YWJsZSwgcmV0ID0g
dHJ1ZTsNCj4gPiA+ID4gKwlib29sIGFub24gPSBmb2xpb190ZXN0X2Fub24oZm9saW8pOw0KPiA+
ID4gPiArCXN0cnVjdCBtbV9zdHJ1Y3QgKm1tID0gdm1hLT52bV9tbTsNCj4gPiA+ID4gKwlzdHJ1
Y3QgbW11X25vdGlmaWVyX3JhbmdlIHJhbmdlOw0KPiA+ID4gPiArCXVuc2lnbmVkIGxvbmcgcGZu
Ow0KPiA+ID4gPiArCXN0cnVjdCBwYWdlICpwYWdlOw0KPiA+ID4gPiArCXB0ZV90IHB0ZXZhbDsN
Cj4gPiA+ID4gKw0KPiA+ID4gPiArCXJhbmdlLmVuZCA9IHZtYV9hZGRyZXNzX2VuZCgmcHZtdyk7
DQo+ID4gPiA+ICsJbW11X25vdGlmaWVyX3JhbmdlX2luaXQoJnJhbmdlLCBNTVVfTk9USUZZX0NM
RUFSLCAwLCB2bWEtPnZtX21tLA0KPiA+ID4gPiArCQkJCWFkZHJlc3MsIHJhbmdlLmVuZCk7DQo+
ID4gPiA+ICsJLyogSWYgc2hhcmluZyBpcyBwb3NzaWJsZSwgc3RhcnQgYW5kIGVuZCB3aWxsIGJl
IGFkanVzdGVkIGFjY29yZGluZ2x5LiAqLw0KPiA+ID4gPiArCWFkanVzdF9yYW5nZV9pZl9wbWRf
c2hhcmluZ19wb3NzaWJsZSh2bWEsICZyYW5nZS5zdGFydCwgJnJhbmdlLmVuZCk7DQo+ID4gPiA+
ICsJbW11X25vdGlmaWVyX2ludmFsaWRhdGVfcmFuZ2Vfc3RhcnQoJnJhbmdlKTsNCj4gPiA+ID4g
Kw0KPiA+ID4gPiArCS8qIFRoZXJlIGlzIG9ubHkgYSBzaW5nbGUgbWFwcGluZyBpbiBhIFZNQS4g
Ki8NCj4gPiA+ID4gKwlpZiAoIXBhZ2Vfdm1hX21hcHBlZF93YWxrKCZwdm13KSkNCj4gPiA+ID4g
KwkJZ290byByYW5nZV9lbmQ7DQo+ID4gPiA+ICsNCj4gPiA+ID4gKwlhZGRyZXNzID0gcHZtdy5h
ZGRyZXNzOw0KPiA+ID4gPiArCXB0ZXZhbCA9IGh1Z2VfcHRlcF9nZXQobW0sIGFkZHJlc3MsIHB2
bXcucHRlKTsNCj4gPiA+ID4gKwlpZiAobGlrZWx5KHB0ZV9wcmVzZW50KHB0ZXZhbCkpKQ0KPiA+
ID4gPiArCQlwZm4gPSBwdGVfcGZuKHB0ZXZhbCk7DQo+ID4gPiA+ICsJZWxzZQ0KPiA+ID4gPiAr
CQlwZm4gPSBzb2Z0bGVhZl90b19wZm4oc29mdGxlYWZfZnJvbV9wdGUocHRldmFsKSk7DQo+ID4g
PiANCj4gPiA+IERvIHdlIGhhdmUgc3VjaCBhIGNhc2UgZm9yIGh1Z2V0bGI/DQo+ID4gPiANCj4g
PiA+IA0KPiA+ID4gPiArDQo+ID4gPiA+ICsJcGFnZSA9IGZvbGlvX3BhZ2UoZm9saW8sIHBmbiAt
IGZvbGlvX3Bmbihmb2xpbykpOw0KPiA+ID4gDQo+ID4gPiBIb3cgY2FuIHdlIGV2ZXIgbm90IGJl
IGF0IHRoZSBoZWFkIHBhZ2UuDQo+ID4gPiANCj4gPiA+IA0KPiA+ID4gTGlrZWx5LCBtb3N0IG9m
IHRoaXMgc291bGQgYmUgdmVyeSBzaW1pbGFyIHRvIHdoYXQgd2UgaGF2ZSBpbg0KPiA+ID4gdHJ5
X3RvX3VubWFwX3BvaXNvbmVkX2h1Z2V0bGJfb25lKCkuDQo+ID4gPiANCj4gPiANCj4gPiBBZ3Jl
ZWQuIFNvIEkgY2FuIGRpcmVjdGx5IHVzZSBmb2xpb19wYWdlKGZvbGlvLCAwKSBvciAmZm9saW8t
PnBhZ2UuDQo+ID4gDQo+ID4gdHJ5X3RvX3VubWFwX3BvaXNvbmVkX2h1Z2V0bGJfb25lKCkgY292
ZXJzIGJvdGggY2FzZSB3aXRoIHRoaXMNCj4gPiAJVk1fV0FSTl9PTl9PTkNFKCFwdGVfcHJlc2Vu
dChwdGV2YWwpKTsNCj4gPiAJVk1fV0FSTl9PTl9PTkNFKHB0ZV9wZm4ocHRldmFsKSAhPSBmb2xp
b19wZm4oZm9saW8pKTsNCj4gPiA+IA0KPiA+ID4gV2hpY2ggcmFpc2VzIHRoZSBxdWVzdGlvbiBp
ZiB3ZSBjYW4gdW5pZnkgc29tZSBzdHVmZiB0aGVyZSBpbnN0ZWFkPyBJdCdzICphIGxvdCoNCj4g
PiA+IG9mIGNvZGUgZHVwbGljYXRpb24uDQo+ID4gPiANCj4gPiA+IEp1c3QgbmVlZCB0byB0ZWFj
aCB0cnlfdG9fdW5tYXBfcG9pc29uZWRfaHVnZXRsYl9vbmUoKSB0byBpbnNlcnQgbWlncmF0aW9u
DQo+ID4gPiBlbnRyaWVzIHdoZW4gYXNrZWQuDQo+ID4gPiANCj4gPiA+IFNvdW5kcyByZWFzb25h
YmxlPw0KPiA+IA0KPiA+IHllcywgbWFrZXMgc2Vuc2UuIEknbGwgZG8gdGhpcyBpbiBWNC4NCj4g
PiBUaGFua3MgZm9yIHN1Z2dlc3Rpb24uDQo+IA0KPiBJZiB0aGVyZSBhcmUgd2F5cyB0byBoYXZl
IHR3byBmdW5jdGlvbnMgYnV0IGhhdmUgdGhlbSByZXVzZSBtb3JlIGNvZGUsIHRoYXQNCj4gd291
bGQgYWxzbyB3b3JrLiBCdXQgbGlrZWx5IHRoZXJlIGlzIG5vIGVhc3kgd2F5IHRvIGdldCB0aGF0
IGRvbmUuDQoNCkknbSB0aGlua2luZyBvZiBzb21ldGhpbmcgbGlrZSBoYXZpbmc6DQoNCnRyeV90
b191bm1hcF9odWdldGxiX29uZSguLi4sIGJvb2wgaXNfbWlncmF0aW9uKSB7DQogICAgICAgIC8v
IGFsbCBkdXBsaWNhdGUgY29kZQ0KCWlmIChtaWdyYXRpb24pIHsNCgkJLy8gbWlncmF0aW9uIHJl
bGF0ZWQgc3R1ZmYNCgl9IGVsc2Ugew0KDQoJfQ0KfQ0KdGhlbiBqdXN0IGNhbGwgdGhlbSBsaWtl
Og0KDQp0cnlfdG9fbWlncmF0ZV9odWdldGxiX29uZSgpIHsNCgl0cnlfdG9fdW5tYXBfaHVnZXRs
Yl9vbmUoaXNfbWlncmF0aW9uPXRydWUpDQp9IA0KDQp0cnlfdG9fdW5tYXBfcG9pc29uZWRfaHVn
ZXRsYl9vbmUgew0KCXRyeV90b191bm1hcF9odWdldGxiX29uZShpc19taWdyYXRpb249ZmFsc2Up
DQp9DQoNClRoaXMgd291bGQgcmVtb3ZlIHRoZSBkdXBsaWNhdGUgY29kZSBhbmQgYWxzbyBlYXN5
Lg0KDQpUaGFua3MsDQpTaGl2YW5rDQo=
