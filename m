Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097732;
	b=04iHq+O4OBNG3/6doTAayFhmczhzS/+ztBqytw4WpJUDPxMzMmsNB+usJcqnWoDezJwJ
	 od94eFArTP4Az5ZMGQZBZUHi0vaRcQXK4EfO9bDCBvEi9GzoEqwQdo4HtfFiRC0zL9UbX
	 +jd0egNATQXuyYQeb1iKqy9qZb7196/o5pbhb709KFf8Cme+p82kP+YCZekDVPHj2PzGq
	 jm6/eDSgTmfRmn2IPQ4UkOT9Hm0bI52SPcJqjpqfGD4QyH4e5ANMJdsja3fxbA5Lb+hqm
	 xG6wTOPrPQFiyATETCWUds3M5g1Km+Kg29QGMKAatIk6ny+bSMkZbieV4hHczRRJaug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097732;
	h=DMARC-Filter:Received:Received:Received:Received:Received:From:To:CC:
	 Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-originating-ip:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9hTI9NYRo/obvFDIa7Qb9QqV/Gp+4nAZu31MyIRZqaM=;
	b=3ySne8D/0lX04YzYkt77Lt7uz/PrUpFdcPUoRkvlRe8j/mdpdzFfOllC29mZYVm5Ym64
	 cxKUvcpnSGQxFuzOQwnTJOlFUY+167dUt2rbteJ2aytAwKVDZRkzNu/RGpsjl5W9dJCJR
	 96R30jXybgoH6A/kz2LtvXjAAa8pdekIBYzGbGGe9IAmQE312iD97NvtYcsQJidKSZ3nj
	 g24dYHkoSNd+fXmSsPMmQBMPG/MpwsSHb+oBPRHWxW07C8Mgc2Kvd516+aIcMm8bXoOQH
	 QofHf/1ChZqfAWwoDy4esw/O2IjY0BJBuXY9CNOJ/AT1Kmp+7pe9GkDZBNhQE35uD3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76043606A337
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:35:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76043606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp2.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jw0yG6ngMzTGnK;
	Thu, 24 Dec 2026 15:35:18 +0800 (CST)
Received: from maildlp2.hygon.cn (unknown [172.23.18.61])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jw0yG3b20zTGnK;
	Thu, 24 Dec 2026 15:35:18 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp2.hygon.cn (Postfix) with ESMTPS id 83EB6327FBC6;
	Thu, 24 Dec 2026 15:33:15 +0800 (CST)
Received: from cncheex04.Hygon.cn (172.23.18.114) by cncheex04.Hygon.cn
 (172.23.18.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1544.36; Thu, 24 Dec
 2026 15:35:19 +0800
Received: from cncheex04.Hygon.cn ([fe80::1b6f:6c58:58a4:430d]) by
 cncheex04.Hygon.cn ([fe80::1b6f:6c58:58a4:430d%10]) with mapi id
 15.02.1544.036; Thu, 24 Dec 2026 15:35:19 +0800
From: Wen Pu <puwen@hygon.cn>
To: Fu Hao <fuhao@open-hieco.net>, "tglx@kernel.org" <tglx@kernel.org>,
	"mingo@redhat.com" <mingo@redhat.com>, "bp@alien8.de" <bp@alien8.de>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>, "x86@kernel.org"
	<x86@kernel.org>, "hpa@zytor.com" <hpa@zytor.com>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"tingyin.duan@gmail.com" <tingyin.duan@gmail.com>
Subject: Re: [PATCH v6 1/3] x86/cpu/hygon: Adjust the die_id and
 logical_die_id for Hygon models 0x4 through 0x8
Thread-Topic: [PATCH v6 1/3] x86/cpu/hygon: Adjust the die_id and
 logical_die_id for Hygon models 0x4 through 0x8
Thread-Index: AQHdkS3XJ2Xbmh+Gxky/IHp9rHFueLdrShoA
Date: Thu, 24 Dec 2026 07:35:19 +0000
Message-ID: <f465ccb0-d730-9712-c42b-f4b9c9cb6698@hygon.cn>
References: <cover.1797842595.git.fuhao@open-hieco.net>
 <1b96bc98f33f3e017cf4c880627599f2916844f4.1797842595.git.fuhao@open-hieco.net>
In-Reply-To: <1b96bc98f33f3e017cf4c880627599f2916844f4.1797842595.git.fuhao@open-hieco.net>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Content-Type: text/plain; charset="utf-8"
Content-ID: <DFC29B4DC509C6499DFA96F7AA76988A@Hygon.cn>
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

T24gMjAyNi8xMi8yMSAxNzoyOSwgRnUgSGFvIHdyb3RlOg0KPiBGb3IgSHlnb24gcHJvY2Vzc29y
IG1vZGVscyAweDTigJMweDgsIHRoZSBkaWUgSUQgc2hvdWxkIGJlIG9idGFpbmVkDQo+IGZyb20g
dGhlIE5vZGVJZCBmaWVsZCBpbiBFQ1ggb2YgQ1BVSUQgbGVhZiAweDgwMDAwMDFlLg0KPiANCj4g
U3RhcnRpbmcgd2l0aCB0aGVzZSBtb2RlbHMsIEh5Z29uIENQVXMgc3VwcG9ydCBDUFVJRCBsZWFm
IDB4YiBidXQNCj4gZG8gbm90IHN1cHBvcnQgbGVhZiAweDgwMDAwMDI2LiBDb25zZXF1ZW50bHks
IHRoZSBkaWUgSUQgYW5kDQo+IGxvZ2ljYWwgZGllIElEIGNhbm5vdCBiZSBkZXJpdmVkIGZyb20g
dGhlIEFQSUMgSUQgc3BhY2UuDQo+IENQVUlEIGxlYWYgMHhiIG9ubHkgc3VwcG9ydHMgY29yZSBh
bmQgcGFja2FnZSBsZXZlbHMsIGl0IGNhbm5vdA0KPiBlbnVtZXJhdGUgZGllIElEcyB3aXRoaW4g
YSBzb2NrZXQuDQo+IA0KPiBIb3dldmVyLCB3ZSBmb3VuZCB0aGF0IENQVUlEIGxlYWYgMHg4MDAw
MDAxZSAoRUNYKSBwcm92aWRlcyB0aGUNCj4gbmVjZXNzYXJ5IGluZm9ybWF0aW9uLiBJbiBIeWdv
biBDUFUgZGVzaWduLCB0aGUgTm9kZUlkIGZpZWxkIFs3OjBdDQo+IGVuY29kZXMgYm90aCBTb2Nr
ZXQgYW5kIERpZSBJRHMgaW4gdGhlIGZvcm1hdDoNCj4gICAgIEJpdHMgWzc6NF06IFNvY2tldCBJ
RA0KPiAgICAgQml0cyBbMzowXTogRGllIElEDQo+IA0KPiBXZSBjYW4gY2FsY3VsYXRlIHRoZSBj
b3JyZWN0IElEcyhkaWVfaWQgYW5kIGxvZ2ljYWxfZGllX2lkKSBieSBwYXJzaW5nDQo+IHRoaXMg
ZmllbGQuDQo+IA0KPiBTaWduZWQtb2ZmLWJ5OiBGdSBIYW8gPGZ1aGFvQG9wZW4taGllY28ubmV0
Pg0KPiAtLS0NCj4gICBhcmNoL3g4Ni9rZXJuZWwvY3B1L2h5Z29uLmMgfCAxNCArKysrKysrKysr
KysrKw0KPiAgIDEgZmlsZSBjaGFuZ2VkLCAxNCBpbnNlcnRpb25zKCspDQo+IA0KPiBkaWZmIC0t
Z2l0IGEvYXJjaC94ODYva2VybmVsL2NwdS9oeWdvbi5jIGIvYXJjaC94ODYva2VybmVsL2NwdS9o
eWdvbi5jDQo+IGluZGV4IGVjNTFjMmI5YS4uYWEzYzgzNWVkIDEwMDY0NA0KPiAtLS0gYS9hcmNo
L3g4Ni9rZXJuZWwvY3B1L2h5Z29uLmMNCj4gKysrIGIvYXJjaC94ODYva2VybmVsL2NwdS9oeWdv
bi5jDQo+IEBAIC0xOTMsNiArMTkzLDIwIEBAIHN0YXRpYyB2b2lkIGluaXRfaHlnb24oc3RydWN0
IGNwdWluZm9feDg2ICpjKQ0KPiAgIA0KPiAgIAlpbml0X2h5Z29uX2NhY2hlaW5mbyhjKTsNCj4g
ICANCj4gKwkvKg0KPiArCSAqIEFkanVzdCB0aGUgZGllX2lkIGFuZCBsb2dpY2FsX2RpZV9pZCBm
b3IgSHlnb24gbW9kZWxzIDB4NC0weDguDQo+ICsJICogSW4gSHlnb24gQ1BVIGRlc2lnbiwgdGhl
IE5vZGVJZCBmaWVsZCBvZiBDUFVJRCBsZWFmIDB4ODAwMDAwMWUgKEVDWCkNCj4gKwkgKiBpcyBu
b3cgZml4ZWQgdG8gcmVwcmVzZW50IHRoZSBzb2NrZXQgSUQgYW5kIGRpZSBJRCwgYWxsb2NhdGVk
IGFzDQo+ICsJICogNCBiaXRzIGVhY2g6IHNvY2tldCBJRCA9IE5vZGVJZFs3OjRdLCBkaWUgSUQg
PSBOb2RlSWRbMzowXS4NCj4gKwkgKi8NCj4gKwlpZiAoIWJvb3RfY3B1X2hhcyhYODZfRkVBVFVS
RV9IWVBFUlZJU09SKSAmJg0KPiArCSAgICBjLT54ODZfbW9kZWwgPj0gMHg0ICYmIGMtPng4Nl9t
b2RlbCA8PSAweDgpIHsNCj4gKwkJYy0+dG9wby5kaWVfaWQgPSBjcHVpZF9lY3goMHg4MDAwMDAx
ZSkgJiAweGZmOw0KPiArCQljLT50b3BvLmxvZ2ljYWxfZGllX2lkID0gKGMtPnRvcG8uZGllX2lk
ID4+IDQpICoNCj4gKwkJCQkJIHRvcG9sb2d5X2FtZF9ub2Rlc19wZXJfcGtnKCkgKw0KPiArCQkJ
CQkgKGMtPnRvcG8uZGllX2lkICYgMHhmKTsNCj4gKwl9DQo+ICsNCj4gICAJaWYgKGNwdV9oYXMo
YywgWDg2X0ZFQVRVUkVfU1ZNKSkgew0KPiAgIAkJcmRtc3JxKE1TUl9WTV9DUiwgdm1fY3IpOw0K
PiAgIAkJaWYgKHZtX2NyICYgU1ZNX1ZNX0NSX1NWTV9ESVNfTUFTSykgew0KPiANCg0KTEdUTS4N
Cg0KUmV2aWV3ZWQtYnk6IFB1IFdlbiA8cHV3ZW5AaHlnb24uY24+DQoNCi0tIA0KUmVnYXJkcywN
ClB1IFdlbg==

