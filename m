Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942246;
	b=H/vHpgFFXaYDoKfZ8JA0qGzhiUYlFDnom9WXk5/D1BXdQUBw1c0K0SR/yf7Bkd1uaxvX
	 sELOg4s0At7FVOfbDcN8B2ZqjDHsOnfJCxCgk7vQG/u4A10u3wjdlgcYMItT9tvlCNfsq
	 iOfz54tZ7HSADfeKx5f/PVBY0eEHMkl4FrdBnhonBa1JUca5cP+iP7ms+KsXrkA36GrfZ
	 QlR96EMHOgQd9JuYcquDYu+Pq4SXMccgy35MYmFNalZ2vuWo3Cm0QGRfG/j5DEe3BDLwL
	 w4LTEAD/INeR6neuP5MndRwU0/++hSS8WUsy8xDBVrN8ImoXowpPRuNWioL4ya/OQoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942246;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=oyeFz+mUVar8E1ou1NzzoCsE+E9Rjy+/CoJhSuJr/uI=;
	b=Gmzk600XTFu+DyWKK9j4F+flwXOxee4e4eK5ddKNN32h1LSetjbJ1Qr9OmgTcaNy6prG
	 DMGINau2Zu1mDAr1RECG+UGcaUIOfakA9JYPgZ3wpDTaHNhExOOM/waVOUG0UHmg0W2P9
	 scXXyU7VnfX6hRcoRmtkuf80DMVbCaicTUz48zBlneCMjTO0AS8o7K3atWP9RwDhxnNmE
	 GGiUVDC1dkyGBa5QG34OGHeXJMIu86hrmEG4fPtDrAMOEJIolpbN3moqt/qfRV7JyThpY
	 ZspjLV1j5VWASFEXs9fBDCTKjYpBHM8kKL6SDK1Ye7xgNqtqcbSJBSyUBg3ACiU9tbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Srhi9SXn;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DCB9606A31A;
	Tue, 22 Dec 2026 12:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DCB9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Srhi9SXn
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BMCNukR61676589, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797942236; bh=oyeFz+mUVar8E1ou1NzzoCsE+E9Rjy+/CoJhSuJr/uI=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=Srhi9SXnQMjtCCMPUbg/aP8TGn4iFPBLbGLIdl24gssOxxoPz+MBSREuGG9chqtk8
	 FR3IHSSFUKbgJOfbm0vQM3rj4ZI4D2BAufpWMqT+w0RupDoIcTYBF+kN0zadK/++Tr
	 Q8tqVUy0Me6kwZCbM+snlTyQdCv4pZia63F0CadG+85cx5582cayheqlImARcDsmFQ
	 1bKp8weqxk8FH5cIXQHImGdXUXID7eCAeYjwp5ECWH0QruZtC8k2WCKa8FwTGVeEuj
	 QBYWdnlJ48zL08bIgmjhO35C33+cnz5/bDWxXK8AUaA8hgXPtZvUfHo1RfC36tF/gr
	 Y7uUSoQb+xwyQ==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BMCNukR61676589
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 22 Dec 2026 20:23:56 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 20:23:56 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 20:23:56 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 22 Dec 2026 20:23:56 +0800
From: =?utf-8?B?WXUtQ2h1biBMaW4gW+ael+elkOWQm10=?= <eleanor.lin@realtek.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
CC: "lee@kernel.org" <lee@kernel.org>, "robh@kernel.org" <robh@kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "tglx@kernel.org" <tglx@kernel.org>, "radu@rendec.net"
	<radu@rendec.net>, "mfd@lists.linux.dev" <mfd@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	=?utf-8?B?SmFtZXMgVGFpIFvmiLTlv5fls7Bd?= <james.tai@realtek.com>,
	=?utf-8?B?Q1lfSHVhbmdb6buD6Ymm5pmPXQ==?= <cy.huang@realtek.com>,
	=?utf-8?B?U3RhbmxleSBDaGFuZ1vmmIzogrLlvrdd?= <stanley_chang@realtek.com>
Subject: RE: [PATCH v6 1/6] dt-bindings: mfd: Add RTD1319 and later system
 controllers
Thread-Topic: [PATCH v6 1/6] dt-bindings: mfd: Add RTD1319 and later system
 controllers
Thread-Index: AQHdkJjzCXfTGZgouUK1rWwCxg5kjrdlvVGAgAM/9PA=
Date: Tue, 22 Dec 2026 12:23:55 +0000
Message-ID: <c69acf48677b428bace98b0b0933f445@realtek.com>
References: <20261220154408.2351892-1-eleanor.lin@realtek.com>
 <20261220154408.2351892-2-eleanor.lin@realtek.com>
 <20261220-dazzling-industrious-wasp-c9bcda@quoll>
In-Reply-To: <20261220-dazzling-industrious-wasp-c9bcda@quoll>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
Content-Type: text/plain; charset="utf-8"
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

SGkgS3J6eXN6dG9mLA0KDQo+IE9uIFN1biwgRGVjIDIwLCAyMDI2IGF0IDExOjQ0OjAzUE0gKzA4
MDAsIFl1LUNodW4gTGluIHdyb3RlOg0KPiA+ICtwcm9wZXJ0aWVzOg0KPiA+ICsgIGNvbXBhdGli
bGU6DQo+ID4gKyAgICBpdGVtczoNCj4gPiArICAgICAgLSBlbnVtOg0KPiA+ICsgICAgICAgICAg
LSByZWFsdGVrLHJ0ZDEzMTktaXNvDQo+ID4gKyAgICAgICAgICAtIHJlYWx0ZWsscnRkMTMxOS1t
aXNjDQo+ID4gKyAgICAgICAgICAtIHJlYWx0ZWsscnRkMTMxOWQtaXNvDQo+ID4gKyAgICAgICAg
ICAtIHJlYWx0ZWsscnRkMTMxOWQtbWlzYw0KPiA+ICsgICAgICAgICAgLSByZWFsdGVrLHJ0ZDEz
MjUtaXNvDQo+ID4gKyAgICAgICAgICAtIHJlYWx0ZWsscnRkMTMyNS1taXNjDQo+ID4gKyAgICAg
ICAgICAtIHJlYWx0ZWsscnRkMTYxOWItaXNvDQo+ID4gKyAgICAgICAgICAtIHJlYWx0ZWsscnRk
MTYxOWItbWlzYw0KPiA+ICsgICAgICAgICAgLSByZWFsdGVrLHJ0ZDE2MjUtaXNvDQo+ID4gKyAg
ICAgICAgICAtIHJlYWx0ZWsscnRkMTYyNS1pc29tDQo+ID4gKyAgICAgICAgICAtIHJlYWx0ZWss
cnRkMTYyNS1taXNjDQo+ID4gKyAgICAgIC0gY29uc3Q6IHN5c2Nvbg0KPiA+ICsgICAgICAtIGNv
bnN0OiBzaW1wbGUtbWZkDQo+IA0KPiBZb3UgZG8gbm90IGhhdmUgYW55IGNoaWxkcmVuLg0KPiAN
Cg0KSSB3aWxsIGRyb3AgJ3NpbXBsZS1tZmQnIHNpbmNlIHRoZXJlIGFyZSBubyBjaGlsZCBub2Rl
cywgYW5kIG1vdmUgdGhpcw0KYmluZGluZyB1bmRlciAnRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVl
L2JpbmRpbmdzL2ludGVycnVwdC1jb250cm9sbGVyLycNCmluc3RlYWQuDQoNCj4gPiArDQo+ID4g
KyAgcmVnOg0KPiA+ICsgICAgbWF4SXRlbXM6IDENCj4gPiArDQo+ID4gKyAgaW50ZXJydXB0LWNv
bnRyb2xsZXI6IHRydWUNCj4gPiArDQo+ID4gKyAgaW50ZXJydXB0czoNCj4gPiArICAgIG1pbkl0
ZW1zOiAxDQo+ID4gKyAgICBtYXhJdGVtczogNA0KPiA+ICsgICAgZGVzY3JpcHRpb246DQo+ID4g
KyAgICAgIENvbnRhaW5zIHRoZSBHSUMgU1BJIGludGVycnVwdHMgbWFwcGVkIHRvIHRoZSBleHRl
cm5hbCBpbnRlcnJ1cHQNCj4gbGluZXMuDQo+IA0KPiBXaHkgaXMgdGhpcyBmbGV4aWJsZT8NCg0K
SSdsbCBjb25zdHJhaW4gdGhlIGV4YWN0IGNvdW50IHBlciBjb21wYXRpYmxlIHdpdGggYWxsT2Yv
aWYvdGhlbjoNCnJ0ZDE2MjUtaXNvOiAzLCBydGQxNjI1LW1pc2M6IDQsIHJ0ZDE2MjUtaXNvbTog
MSBhbmQgY29ycmVzcG9uZGluZw0KdmFsdWVzIGZvciB0aGUgb3RoZXIgU29Dcy4NCg0KPiANCj4g
PiArDQo+ID4gKyAgJyNpbnRlcnJ1cHQtY2VsbHMnOg0KPiA+ICsgICAgZW51bTogWzEsIDJdDQo+
IA0KPiBXaHkgaXMgdGhpcyBmbGV4aWJsZT8NCj4gDQoNCk9yaWdpbmFsbHksIEkgaW50ZW5kZWQg
dG8gdXNlIGFuIGV4dHJhIGNlbGwgZm9yICdyZWFsdGVrLHJ0ZDE2MjUtbWlzYycgdG8NCmRpc3Rp
bmd1aXNoIGJldHdlZW4gaXRzIHR3byBpbnRlcnJ1cHQgc3RhdHVzIHJlZ2lzdGVycyAoJ01JU0Nf
SVNSJyBhbmQNCidNSVNDMl9JU1InKS4NCiANCkhvd2V2ZXIsIG9uIHNlY29uZCB0aG91Z2h0LCBJ
IHdpbGwgY2hhbmdlIGl0IHRvICdjb25zdDogMScgKG1hcHBpbmcgMC0zMQ0KdG8gJ01JU0NfSVNS
JyBhbmQgMzItNjMgdG8gJ01JU0MyX0lTUicgZm9yICdyZWFsdGVrLHJ0ZDE2MjUtbWlzYycpLg0K
DQo+ID4gKw0KPiA+ICtyZXF1aXJlZDoNCj4gPiArICAtIGNvbXBhdGlibGUNCj4gPiArICAtIHJl
Zw0KPiA+ICsNCj4gPiArdW5ldmFsdWF0ZWRQcm9wZXJ0aWVzOiBmYWxzZQ0KPiANCj4gV2h5Pw0K
DQpUaGVyZSBpcyBubyAnJHJlZicgdG8gYW5vdGhlciBzY2hlbWEgaGVyZSwgc28gSSB3aWxsIGNo
YW5nZSBpdCB0bw0KJ2FkZGl0aW9uYWxQcm9wZXJ0aWVzOiBmYWxzZScuDQoNCkJlc3QgcmVnYXJk
cywNCll1LUNodW4NCg==
