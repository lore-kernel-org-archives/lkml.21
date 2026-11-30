Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.151.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022707;
	b=pt30BPdi34zMMH4Y3/fwTpxYGZ9fkQHDXc7+LAE3T9XM8Vd5ly3C3TT2Ubu2tk8Uak6O
	 QjJMf4RB3Yu94l2gOkdSvuOfXX24fyRxocrMztP5/a51PQI3EiTWWWqYBHl4/8b9VsFbZ
	 /XtoByL+k12mHR9i6Qe/H/Gb7UAAdJLyKLIJDB+2ACTuOdJjhlN5aXScIvqognW+6yfdb
	 c+bhBFUNrScOi3xF+xP+zwinsjG314/w4mh+8becXm3UwukgQmBTcqIP90nOvyZRqNSUR
	 QnRb7n78aCCzn7CBWUFjGYRPek34PyKFRR1WAfQ1/vCbq+6AGfE1aOzG4Djx2jtAKfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022707;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=yx5IdbaX9LWVa/+A8JKb8xIPnlvfekZ+/CpZUmeybEU=;
	b=YsqdQDxkDC67Zqbf2+NzVftkI2OEfttyuG2sX5ZvpPBsroowAWjk6Oq7Nzbi0dyBj2h8
	 jdqeM/IWBAIZuwyhNLRm+//wo7Tj31mCVXt8mdtX5UhkK6+DYnqpfYFOmFvQDZ6iN3cFf
	 8bYks8MsKq9KKGasxEn6lKhrsa851xWT1NZmRGSL3CsmI6/2EkVNkUxknzqAzST+/8R+Q
	 AAa3k4Du3C1XNynC/CbWiQEfWfEnUvx1VbyraCJQDEGkJImyiu6q6knAxiANoEj2qlXIT
	 HAGzytBvBO9Y2FME1T7sH2Fjxx7FapeEVC8vcl551u8Yi4vnRe+ckpEBBzIXwvS6sPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=onsemi.com;
	spf=pass smtp.mailfrom=onsemi.com;
	dkim=pass header.d=onsemi.com header.i=@onsemi.com header.a=rsa-sha256 header.s=mimecast20250127 header.b=WJ+m8jog;
	arc=none smtp.remote-ip=170.10.151.120
Received: from usb-smtp-delivery-120.mimecast.com (usb-smtp-delivery-120.mimecast.com [170.10.151.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9750A606A6A3
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9750A606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=onsemi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=onsemi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=onsemi.com header.i=@onsemi.com header.a=rsa-sha256 header.s=mimecast20250127 header.b=WJ+m8jog
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=onsemi.com;
	s=mimecast20250127; t=1796022706;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yx5IdbaX9LWVa/+A8JKb8xIPnlvfekZ+/CpZUmeybEU=;
	b=WJ+m8jogUqKA5tqUUlkLhuhcRyodeHt5CAYZqJvfnG9vxGVlrESOVJPao6G0PVEAbO+UZ7
	2NwL+hI8XnzHv4D/p4cIk32L/QZeRFTLMGnYLbEF+PiPNpkZXYSI5VDht/GfDTc9b/hiYy
	vbV0w/W9mC7d2BRy96cYHNzK6nhtjy9xvrDuJFDw+1mxB7ONY5mLDtjIXu8NjCmnQJ2BnG
	6gSrHlDfWB9z3sHNZLl14xQC/R6Pb/tOqRMTK0MwDZ9eXCiqHvCqVOTDsDNQtEd0DbYc89
	woImIOZ8gx80N3RvGJgb0JMoLSpauL50OF0E23EE0Lv6iinaGNCJEYmcFzO22g==
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010063.outbound.protection.outlook.com [52.101.46.63])
 by relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id usb-mta-39-PajiUMjeMMGgVvrLpLeyuA-2; Mon,
 30 Nov 2026 07:11:34 +0000
X-MC-Unique: PajiUMjeMMGgVvrLpLeyuA-2
X-Mimecast-MFC-AGG-ID: PajiUMjeMMGgVvrLpLeyuA_1796022692
Received: from CH0PR02MB7867.namprd02.prod.outlook.com (2603:10b6:610:110::22)
 by DS0PR02MB9125.namprd02.prod.outlook.com (2603:10b6:8:131::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 07:11:30 +0000
Received: from CH0PR02MB7867.namprd02.prod.outlook.com
 ([fe80::d722:d686:a9cb:6c2e]) by CH0PR02MB7867.namprd02.prod.outlook.com
 ([fe80::d722:d686:a9cb:6c2e%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 07:11:30 +0000
From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "andrew@lunn.ch" <andrew@lunn.ch>, "hkallweit1@gmail.com"
	<hkallweit1@gmail.com>, "linux@armlinux.org.uk" <linux@armlinux.org.uk>,
	"davem@davemloft.net" <davem@davemloft.net>, "kuba@kernel.org"
	<kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>,
	"parthiban.veerasooran@microchip.com" <parthiban.veerasooran@microchip.com>,
	"richardcochran@gmail.com" <richardcochran@gmail.com>, "robh@kernel.org"
	<robh@kernel.org>, "krzk+dt@kernel.org" <krzk+dt@kernel.org>,
	"conor+dt@kernel.org" <conor+dt@kernel.org>, "horms@kernel.org"
	<horms@kernel.org>, "corbet@lwn.net" <corbet@lwn.net>,
	"skhan@linuxfoundation.org" <skhan@linuxfoundation.org>,
	"rdunlap@infradead.org" <rdunlap@infradead.org>, "edumazet@kernel.org"
	<edumazet@kernel.org>, "piergiorgio.beruto@gmail.com"
	<piergiorgio.beruto@gmail.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>, "jerry.ray@microchip.com"
	<jerry.ray@microchip.com>, "ciprian.regus@analog.com"
	<ciprian.regus@analog.com>
Subject: RE: [PATCH net-next v12 15/15] net: ethernet: onsemi: s2500: Add
 driver support for S2500
Thread-Topic: [PATCH net-next v12 15/15] net: ethernet: onsemi: s2500: Add
 driver support for S2500
Thread-Index: AQHdfGCiujVxya2swE21M2n9lejPWrdEOriAgAH/rNA=
Date: Mon, 30 Nov 2026 07:11:30 +0000
Message-ID: <CH0PR02MB7867D6E4B3B422A43B96EF64834E2@CH0PR02MB7867.namprd02.prod.outlook.com>
References: <20261124-s2500-mac-phy-support-v12-15-3575855d99f9@onsemi.com>
 <179591261747.3135.11963853475550921158@kernel.org>
In-Reply-To: <179591261747.3135.11963853475550921158@kernel.org>
Accept-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH0PR02MB7867:EE_|DS0PR02MB9125:EE_
x-ms-office365-filtering-correlation-id: ffd40a53-6331-48a1-3a2b-08df4eb12859
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|38070700021|10067099003|56012099006|261028144727099003|261026121527099003|261102123227099003|261026140227099003|261026130827099003|261021135927099003|261021130227099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261022115727099003|261022113327099003|261009223027099003|18002099003|22082099003|4143699003|5023799004|11063799006|6133799003
x-microsoft-antispam-message-info: bmSLn5LjIajiObZsMRYdA8pJQyrhZzEFMZaF+Nm8lf8sXtYDxsPYQd+9KhAXrA/8Bt5FRPKelvvoinRhte6F0neL3oy6ckP4R6SZItcKxaOcIVxhjIvTUEiTCotSeJBcEmoomRt7HRg5MHfuhsho3JGIyVX1l47+rYZ4ayEcKxIzobqJXRtkMTJyNPiclqx1AwvMMtTKUGKlVyigZnJ5HNb1faanw9fkIx7aTUoYfQl8nNrP5DTJNAdUzKC8/g90XaoQWn+VYOS+dO6oTsHbAuysY/K0X/mFXcJG6cLwchehYs1hcBAJmbcd8iWanAILAkewBUaV3mmSZDJlEDYUbZKmFnSf6upSX36WGmgL5Msqi30RINgLasBFeVRaCdiNch050RS69f/IsWIH1BXJSf0DcHZCobL/ApfroSvAYonfu9YW5iKZ93FT7lsyIF04XNpb1lU+osvvIP9m3KPV/oXwxyvyzcpMiHjTFVuIhkdaCNDP5IonzrhUc3KZZgGAb1apoWb44+pMWwdB+dvSi0DkNbhC+x+V7geHUJ+lOfR91580wLF8J5hY0oFZ+DDfswxmIP+skpbq55M9o2Sbox03Dv2lzo5/NVYC12DNiUAelDnMIaCW7dYebSLz9JPyaAZQKZIBpv8G+X/SugM072JfMc0F7q2oHGHI5siifhc=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR02MB7867.namprd02.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003)(261026130827099003)(261021135927099003)(261021130227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261022115727099003)(261022113327099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SjhMaWd3ZWU1MGlLY3BsdmpWQ2k3Qm9ZdlR5MGIySE5RWENpSkRLMmRjREEz?=
 =?utf-8?B?bU13L3UweGEvSElnWXEvbzVGNnJrVm1LZEtMU0JJTmt2K2NPK3FaVmdWWlU3?=
 =?utf-8?B?V2M3R0hTQ0JiR3A5QlIrcVQzdUxCRzdiSU5aNWZLRUFZNWV2NWY2TDQyZmVW?=
 =?utf-8?B?RDR1d3c3SllocGlmZ2QzUVk1UTN2N0VoeFFrMGhHZHFNRUtuSnpmcEJnZVFW?=
 =?utf-8?B?amZEWWxDQjNsVUFkNUl4Vnh4QmlHQk9sZVY1YkJLaVBMdXBBakJHMWtuck1O?=
 =?utf-8?B?a3NnbnFhSmIvc09yU2FqZVR2QXdtZXJuTUdtaDBQYUVzZVFjbWFDc0Fla0lk?=
 =?utf-8?B?bVpGcThCeGxxb0ZaWkFSYVlCdDlmOThiVlpwTGNMZHlqSEdHN1hzNFBPcVFm?=
 =?utf-8?B?ZXI5U09PSTViVXZvVTlMR1pIRUFtQ2FESkc3Wmlndm1CRkFaTFAvdDR2dXN1?=
 =?utf-8?B?dmoraXZvOExabFg1YWlKZE1rUWdJMzd6Um8za3A4eldtR2p4SnRFZ0JNZnpF?=
 =?utf-8?B?KzBxb1JBKzB1U3h5OUdEamZadzlzTWVUTHduZGhxL0M1cnVEZ2IvN0lvZzlJ?=
 =?utf-8?B?U2d1TnEzeFBwcXkxTUFNVkp3VkhBanVOZjA0MUpZL1diRGZSbzg5NmFCWDdG?=
 =?utf-8?B?R1ltVFEybm1LK2tKdlFTMmxVK3lMUWhGam9KQUM4YlRIbURvckMrSnBGZkJz?=
 =?utf-8?B?NlVFT3REUWJ0T05rZzJlQ2Zoa1NpaU9WWUxtRWFBL0syZDJla2QvejM2aks5?=
 =?utf-8?B?SzRCdDBzcVhzN2U3ZDFsVk5acVNtZkQ2dmh4V0tFMVJYUDhEUmJTR1l0WXhU?=
 =?utf-8?B?S0NCcGxRNXZrSk4ydktNVEkrRkdSUnpHWkE1b0RQa0VQR1QrRmFkRzVOR0NT?=
 =?utf-8?B?VmtXNDVLNGdMbzl6cFVub2JiZWVRd0hra2JNZjBKVzBjME5nS2k1MVRqaldT?=
 =?utf-8?B?am9nSitmTXYrTUNkaDVybmJjTW5uVW9tSzgrUXE0Q0U5OFY2VHUvREtrMlRj?=
 =?utf-8?B?WTMwQ2xaV29UQVlvaUx6dld3OW9rVHc1dmtORCtiOGY2UFJNS0tCbWVpUk1a?=
 =?utf-8?B?eGRTYTY0d0xabnpEYTBaQW96Y0RMcGFsa2NPdWJ4T0xiaEVzK2o4VStZd05G?=
 =?utf-8?B?SEVadmIwQ2xublZ1dXdnVWVPNGhtZUJncGhzYkhSdGRvSVFMeEFWc3labE1p?=
 =?utf-8?B?VkVBd3M2aTY3OHh6cmhSakNUcDVXZzJ1eWkyN3Fkbklhc21kUmQ2RFVlL3NL?=
 =?utf-8?B?Z3ZIRHdicmd0RDN4c3JLUmsvcEo3S2NsMGVXRkNxbjRBRzJBQ0V2N2lxSStw?=
 =?utf-8?B?SHNpT3VLbkd5c0N2ZnVBbjVUNzdINjhZTDhhTjhOZVN5N09MSkh5WGtkNzRr?=
 =?utf-8?B?Z2U2Y0tDUlJxTzQyelJNS0I5RGFORXhPQm9jK3hncVdtQndSa3NldlFuZUVx?=
 =?utf-8?B?QmFzRXVQMVJDb1dKcit0aFcwYzB5ZXU0UWw4amZxaFkyK2dUeG9Rc3grY2tR?=
 =?utf-8?B?aTVMUGQ0OUNHWnlrV3puZld1ZmNHc2orODk2ZkpWV0k2V0R3UmJJdENOQTVo?=
 =?utf-8?B?bXpBQUZQYmVIQjRsNVJSNjV5bk1KWmZtQmlyOW12ZS9ZRjFHa2t2eVBzTUdo?=
 =?utf-8?B?dE5peWg1UFQvTjNCZVdxdDNrcWV0M0x2RHpoOG1jbU9XMjhwZ3Zpdnd1TEdw?=
 =?utf-8?B?akY5SkwrSkVrNVFKcUNjVVZVRmdwQmxWZnNRUGtnQ1VtVXdiRm9nb2cwQjBU?=
 =?utf-8?B?RW9KeHN4QytIaGIxSExJLzBUWHcrRTlXMk84QkJlRS9GRVQxdjNHOFljQkdr?=
 =?utf-8?B?UkJQRVBLVHlJaFloUW9lVEdhTyt2cE0zRVVIajhEWlpxQXFBaUVNNTQvVW9B?=
 =?utf-8?B?VHEwNURxZllFSUNLaEdqdTVBQVlrU3BEazNWWWl0YUMzR3VOejNIeGNVaDZI?=
 =?utf-8?B?U3JDNkY1dEtiWmdjWGdnb3dkVmxyc2M2MXREOHcyR2lianQxaHRIenZ4SG5Q?=
 =?utf-8?B?aUpYM0hHRVNQZGh5bEc0UTFZdENYYWJPVUY1d25BMFI2ZTVmYmF2dXlWNEpI?=
 =?utf-8?B?VTZDTHFzeFJkcVV0aEFtVWV4SnNqelllQ3kwSEdITjlmbW1oK3ZtMEZTVDJz?=
 =?utf-8?B?L3o4UlQ5VjVFdDB6c1VKZ0tFSVNhY0FRS0JyS0NxcFN0ak9wdHFic2ZtU1ZN?=
 =?utf-8?B?VCtRYlJuWWp6enRtVCtEWmZkdkNIcEQ2YjExZlpuMkNkSUVDVEQrOXlBa0xM?=
 =?utf-8?B?U2ZqRUEwT3J3cEx5YVRBblJycDEwL29HWkFkTjRSanZiYjNNbzJBVnNjMGpX?=
 =?utf-8?B?TlZvYkozV2o4WjdxUHAyaVdQTi9Wd29yK2MydFB4Q0FpbVQwRHJjejJxVTJL?=
 =?utf-8?Q?nBitjmlpyDNRWjLU=3D?=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: fKYYG+u6RKsPniAjQz/skmdc2VgRV9weA8YEmu1D8MLoimJKDOVztz/yutF18sx2t9k4bEd4C7veoPLSdEtWTPbBlfKczPqemIuXPMbUog4mCwTIWbAEHQlj0uhqCjasPx2W+TkENjlqWWqApJXq9SknSrEbNg3YS0VZ5MKY9nFic+ioCFECmQVy2UoZKPJjgGzv4gFfOeYtwF3vjip17QkWbLqGGd1QPKrhHyZaY9uDen+8kwfs2qmEhDpj7U40CpR+49YQJgYXsu5ioEIaJpTWKLA9vfVxUkqQtAOaoEs9T9s8dk14HjqI9qmXLMHO4mT9A3DfySQiKah7J0IuHA==
X-OriginatorOrg: onsemi.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH0PR02MB7867.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ffd40a53-6331-48a1-3a2b-08df4eb12859
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 07:11:30.2282
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 04e1674b-7af5-4d13-a082-64fc6e42384c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zcdQoxdCuSJFteFECwunbEI0qy/ZWdyHyoWSNkTVlqhuuuLGP1JK6HsaFm4f1JzTXRRgRaDsudBsmNCsOIzhHR+NEsI8nTxbTVeGLBGGm/E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR02MB9125
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: koW_OVkElfIEJzxsha1_ppHxLd17khMAC-TTStAR6Nk_1796022692
X-Mimecast-Originator: onsemi.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64

DQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IG5ldGRldi1ib3Qrc2FzaGlr
b0BrZXJuZWwub3JnIDxuZXRkZXYtYm90K3Nhc2hpa29Aa2VybmVsLm9yZz4NCj4gU2VudDogU2F0
dXJkYXksIE5vdmVtYmVyIDI4LCAyMDI2IDQ6MzcgUE0NCj4gVG86IFNlbHZhbWFuaSBSYWphZ29w
YWwgPFNlbHZhbWFuaS5SYWphZ29wYWxAb25zZW1pLmNvbT4NCj4gU3ViamVjdDogUmU6IFtQQVRD
SCBuZXQtbmV4dCB2MTIgMTUvMTVdIG5ldDogZXRoZXJuZXQ6IG9uc2VtaTogczI1MDA6IEFkZCBk
cml2ZXINCj4gc3VwcG9ydCBmb3IgUzI1MDANCj4gDQoNCg0KPiBbU2V2ZXJpdHk6IE1lZGl1bV0N
Cj4gV2hhdCBoYXBwZW5zIGlmIG5vdGhpbmcgY2FsbHMgczI1MDBfdXBkYXRlX3N0YXRzKCkgZm9y
IG1vcmUgdGhhbiBMT05HX01BWA0KPiBqaWZmaWVzPw0KDQoNCldpbGwgcmVzZXQgdGhlIHN0YXRz
IHRpbWVzdGFtcCB3aGVuIHRoZSBpbnRlcmZhY2UgaXMgYnJvdWdodCB1cC4gV2lsbCBmaXggaXQN
CnRoZSBuZXh0IHN1Ym1pc3Npb24uDQoNCj4gWyAuLi4gXQ0KPiANCj4gPiArc3RhdGljIGludCBz
MjUwMF9zZXRfbWFjX2ZpbHRlcihzdHJ1Y3QgbmV0X2RldmljZSAqbmRldiwgY29uc3QgdTggKm1h
YykNCj4gPiArew0KPiA+ICsgc3RydWN0IHMyNTAwX2luZm8gKnByaXYgPSBuZXRkZXZfcHJpdihu
ZGV2KTsNCj4gPiArIGludCByZXQ7DQo+ID4gKw0KPiA+ICsgLyogRGlzYWJsZSBzbG90IDAgYmVm
b3JlIHByb2dyYW1taW5nIGl0cyBhZGRyZXNzLiAqLw0KPiA+ICsgcmV0ID0gb2FfdGM2X3dyaXRl
X3JlZ2lzdGVyX21tcyhwcml2LT50YzYsIE9BX1RDNl9NQUNfTU1TMSwNCj4gPiArIFMyNTAwX1JF
R19NQUNfQUREUkZJTFRIKDApLCAwKTsNCj4gPiArIGlmIChyZXQpDQo+ID4gKyByZXR1cm4gcmV0
Ow0KPiA+ICsNCj4gPiArIHJldHVybiBzMjUwMF93cml0ZV9maWx0ZXIocHJpdiwgMCwgbWFjKTsN
Cj4gPiArfQ0KPiANCj4gW1NldmVyaXR5OiBNZWRpdW1dDQo+IFdoYXQgc3RhdGUgaXMgc2xvdCAw
IGxlZnQgaW4gaWYgb25lIG9mIHRoZSBmb3VyIGNvbnRyb2wgd3JpdGVzIGluDQo+IHMyNTAwX3dy
aXRlX2ZpbHRlcigpIGZhaWxzPw0KDQoNClRoaXMgaXMgYW5vdGhlciBjYXNlIG9mIFNQSSB3cml0
ZSBmYWlsdXJlLiBUaGVyZSBpcyBubyB3YXkgd2UgY2FuIA0Kd3JpdGUgYSByb2J1c3QgY29kZSwg
d2hlbiB1bmRlcmx5aW5nIHJlYWQvd3JpdGUgQVBJcyBmYWlscy4gVGhlcmUgaXMNCm5vIGd1YXJh
bnRlZSB0aGF0IG91ciByZWNvdmVyeSBjb2RlIHdvdWxkLCBldmVuIGlmIHdlIHRyeS4NCg0KDQo+
IC0tDQo+IFNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vbmV0ZGV2LWFpLmJvdHMubGludXgu
ZGV2L3Nhc2hpa28vIy9wYXRjaHNldC8yMDI2MTEyNC1zMjUwMC0NCj4gbWFjLXBoeS1zdXBwb3J0
LXYxMi0wLTM1NzU4NTVkOTlmOSU0MG9uc2VtaS5jb20NCj4gPGh0dHBzOi8vbmV0ZGV2LWFpLmJv
dHMubGludXguZGV2L3Nhc2hpa28vIy9wYXRjaHNldC8yMDI2MTEyNC1zMjUwMC1tYWMtcGh5LXN1
cHBvcnQtdjEyLTAtMzU3NTg1NWQ5OWY5JTQwb25zZW1pLmNvbQ0KPiA9bmV0ZGV2LWFpLmJvdHMu
bGludXguZGV2Pg0KDQo=
