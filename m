Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117018;
	b=kk0l6N2o6r+nXlRf5X6lbhaYbnfgBlZRho5NsaBicQtfUJdOjzO6M8p58HlePHXDJo4w
	 mfIr9bXrboh4YE9/EYoetW7aQdpTEH0HsBvEM61nUK24AXHFMuZjpLsCyfu6tC5PYO6er
	 bMjnpFzOUOMjAv/dltZtzfFCF4JMvaqojUlmr3vFcJ1hSYMf8K6CHiiKj0Ut+Yv1/wcTG
	 t/BCQ0DpZLWxMcVRWu++yVqgeFrytystqY7GBojkJU8ht/8emLJpSIl70PSf+nOBJPdRs
	 GKdlBY/Fbo/RBQ2vX4GwJsRf2p7GS36RV2wP6QQWfpnWCK5neYkFiXit1pUb9uWtxPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117018;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=j6V/kKwICcy/e0qrOz6vHyembUtlyaZ35TVHOcq5DaA=;
	b=u6i3H8qYOa5ydrpkgZ45N6apwQEc4lRlV+25s2KrBD6221wC7Qk8pPMZftUXmkHEn2EX
	 Lt4EwpuHA6aFK1cgs3vv0kxr2ojBbt0pBtmLyovJvnKPyjiwqwKZfc9duscAqdw4zYEUz
	 fytlj89xR9j5RPg5Si3I7IVOBnpod+ENZ3jB2cXVy/SAzpHgB5iGeM8jJVUKGiaqh8LJo
	 KYVpLTVsmoCNqcU9IrZmo2fzwngzJqiCyhmJUID60CXhnxiH6IS6L+QUR8MVztE1Kbu/g
	 fTYQxeJxm4tS/v8yAf9Q2cz9set90XV8EWhTUrNJKJ3q0aFmc4uG+CozbEeh2/rG+5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=V2DhBOAw;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 311A6606A31A;
	Tue,  1 Dec 2026 09:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 311A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=V2DhBOAw
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B19NAhJ44136935, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796116990; bh=j6V/kKwICcy/e0qrOz6vHyembUtlyaZ35TVHOcq5DaA=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=V2DhBOAwXGZVtgnC0WduYrWxVWe63ehZsQPwauph721+VROtzRigoNVwQ0LErDLfs
	 U8t6pqP1LbkEp3fvDvKX/jk0zyUU7THSxB3zwUMOaceEAS+uB4BufI891xcC+mTtJ0
	 MVcJqsNyWf+gQM6aH0j2riWIhpe7VR0erjsRiBC2g+fyXweWLlyQUvskItuKSAgicf
	 bouRR3VWfkVCHUbb1sgOgfvyTRTgL/JmUICnqp+8RaYjqTrrzm30skJOpHM/6VaINB
	 YQpMFN8B5EmN8aZ6GeISzofe2OXdxjTg6GYK+uC4z2cmHjZXKpkKYfoFOFnW0OAQvf
	 dF6t/EsAbznXg==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B19NAhJ44136935
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 1 Dec 2026 17:23:10 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 17:23:10 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 17:23:10 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Tue, 1 Dec 2026 17:23:10 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: =?utf-8?B?R2VvcmcgTcO8bGxlcg==?= <georgmueller@gmx.net>,
	"mehmet.fide@gmail.com" <mehmet.fide@gmail.com>, "Jes.Sorensen@gmail.com"
	<Jes.Sorensen@gmail.com>
CC: "rtl8821cerfe2@gmail.com" <rtl8821cerfe2@gmail.com>, "hi@shreyan.sh"
	<hi@shreyan.sh>, "mehmet.fide@screeningeagle.com"
	<mehmet.fide@screeningeagle.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [RFC PATCH v4 3/5] wifi: rtl8xxxu: update max report mac id on
 station add / remove for 8188e chips
Thread-Topic: [RFC PATCH v4 3/5] wifi: rtl8xxxu: update max report mac id on
 station add / remove for 8188e chips
Thread-Index: AQHdfZUNoVk1T9DeNEiC6eP7brhMt7dH7pcA
Date: Tue, 1 Dec 2026 09:23:09 +0000
Message-ID: <1a3d251f7532436d852271707583e155@realtek.com>
References: <20261126054350.2893087-1-mehmet.fide@gmail.com>
 <20261126105742.1086282-4-georgmueller@gmx.net>
In-Reply-To: <20261126105742.1086282-4-georgmueller@gmx.net>
Accept-Language: en-US, zh-TW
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

R2VvcmcgTcO8bGxlciA8Z2VvcmdtdWVsbGVyQGdteC5uZXQ+IHdyb3RlOg0KPiBkaWZmIC0tZ2l0
IGEvZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVhbHRlay9ydGw4eHh4dS9jb3JlLmMNCj4gYi9kcml2
ZXJzL25ldC93aXJlbGVzcy9yZWFsdGVrL3J0bDh4eHh1L2NvcmUuYw0KPiBpbmRleCBlMzI2NmVk
OWMzMDIuLjQyMDdlNjhjY2RlMCAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9uZXQvd2lyZWxlc3Mv
cmVhbHRlay9ydGw4eHh4dS9jb3JlLmMNCj4gKysrIGIvZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVh
bHRlay9ydGw4eHh4dS9jb3JlLmMNCj4gQEAgLTM4ODYsNiArMzg4NiwxNSBAQCB2b2lkIHJ0bDh4
eHh1X2luaXRfYnVyc3Qoc3RydWN0IHJ0bDh4eHh1X3ByaXYgKnByaXYpDQo+ICAgICAgICAgcnRs
OHh4eHVfd3JpdGU4KHByaXYsIFJFR19SU1ZfQ1RSTCwgdmFsOCk7DQo+ICB9DQo+IA0KPiArc3Rh
dGljIHU4IHJ0bDh4eHh1X21heF9hY3F1aXJlZF9tYWNpZChzdHJ1Y3QgcnRsOHh4eHVfcHJpdiAq
cHJpdikNCj4gK3sNCj4gKyAgICAgICB1OCBtYWNpZDsNCj4gKw0KPiArICAgICAgIG1hY2lkID0g
ZmluZF9sYXN0X2JpdChwcml2LT5tYWNfaWRfbWFwLCBSVEw4WFhYVV9NQVhfTUFDX0lEX05VTSk7
DQo+ICsNCj4gKyAgICAgICByZXR1cm4gbWFjaWQ7DQo+ICt9DQo+ICsNCj4gIHN0YXRpYyB1OCBy
dGw4eHh4dV9hY3F1aXJlX21hY2lkKHN0cnVjdCBydGw4eHh4dV9wcml2ICpwcml2KQ0KPiAgew0K
PiAgICAgICAgIHU4IG1hY2lkOw0KPiBAQCAtNzU2Niw2ICs3NTc1LDcgQEAgc3RhdGljIGludCBy
dGw4eHh4dV9zdGFfYWRkKHN0cnVjdCBpZWVlODAyMTFfaHcgKmh3LA0KPiAgICAgICAgIHN0cnVj
dCBydGw4eHh4dV9zdGFfaW5mbyAqc3RhX2luZm8gPSAoc3RydWN0IHJ0bDh4eHh1X3N0YV9pbmZv
ICopc3RhLT5kcnZfcHJpdjsNCj4gICAgICAgICBzdHJ1Y3QgcnRsOHh4eHVfdmlmICpydGx2aWYg
PSAoc3RydWN0IHJ0bDh4eHh1X3ZpZiAqKXZpZi0+ZHJ2X3ByaXY7DQo+ICAgICAgICAgc3RydWN0
IHJ0bDh4eHh1X3ByaXYgKnByaXYgPSBody0+cHJpdjsNCj4gKyAgICAgICB1OCBtYXhfbWFjX2lk
Ow0KPiANCj4gICAgICAgICBtdXRleF9sb2NrKCZwcml2LT5zdGFfbXV0ZXgpOw0KPiAgICAgICAg
IGV3bWFfcnNzaV9pbml0KCZzdGFfaW5mby0+YXZnX3Jzc2kpOw0KPiBAQCAtNzU3Nyw2ICs3NTg3
LDE4IEBAIHN0YXRpYyBpbnQgcnRsOHh4eHVfc3RhX2FkZChzdHJ1Y3QgaWVlZTgwMjExX2h3ICpo
dywNCj4gICAgICAgICAgICAgICAgICAgICAgICAgcmV0dXJuIC1FTk9TUEM7DQo+ICAgICAgICAg
ICAgICAgICB9DQo+IA0KPiArICAgICAgICAgICAgICAgaWYgKHByaXYtPnJ0bF9jaGlwID09IFJU
TDgxODhFICYmDQo+ICsgICAgICAgICAgICAgICAgICAgc3RhX2luZm8tPm1hY2lkID49IFJUTDgx
ODhFX01BWF9NQUNfSURfTlVNKSB7DQo+ICsgICAgICAgICAgICAgICAgICAgICAgIHJ0bDh4eHh1
X3JlbGVhc2VfbWFjaWQocHJpdiwgc3RhX2luZm8tPm1hY2lkKTsNCj4gKyAgICAgICAgICAgICAg
ICAgICAgICAgbXV0ZXhfdW5sb2NrKCZwcml2LT5zdGFfbXV0ZXgpOw0KPiArICAgICAgICAgICAg
ICAgICAgICAgICByZXR1cm4gLUVOT1NQQzsNCj4gKyAgICAgICAgICAgICAgIH0NCg0KRHJpdmVy
IGRlY2xhcmVzIHRoaXMgYWxyZWFkeS4gQ2FuJ3QgaXQgZW5zdXJlIG1hY19pZCByYW5nZT8NCg0K
aHctPndpcGh5LT5tYXhfYXBfYXNzb2Nfc3RhID0gcHJpdi0+Zm9wcy0+bWF4X21hY2lkX251bSAt
IDE7DQoNCg0KPiArDQo+ICsgICAgICAgICAgICAgICBpZiAocHJpdi0+cnRsX2NoaXAgPT0gUlRM
ODE4OEUpIHsNCj4gKyAgICAgICAgICAgICAgICAgICAgICAgbWF4X21hY19pZCA9IHJ0bDh4eHh1
X21heF9hY3F1aXJlZF9tYWNpZChwcml2KTsNCj4gKyAgICAgICAgICAgICAgICAgICAgICAgcnRs
OHh4eHVfd3JpdGU4KHByaXYsIFJFR19UWF9SRVBPUlRfQ1RSTCArIDEsIG1heF9tYWNfaWQgKyAx
KTsNCj4gKyAgICAgICAgICAgICAgIH0NCg0KQ2FuIHdlIG1lcmdlIHR3byBSVEw4MTg4RSBicmFu
Y2hlcyBpbnRvIG9uZT8NCg0KPiArDQo+ICAgICAgICAgICAgICAgICBydGw4eHh4dV9yZWZyZXNo
X3JhdGVfbWFzayhwcml2LCAwLCBzdGEsIHRydWUpOw0KPiAgICAgICAgICAgICAgICAgcHJpdi0+
Zm9wcy0+cmVwb3J0X2Nvbm5lY3QocHJpdiwgc3RhX2luZm8tPm1hY2lkLCBIMkNfTUFDSURfUk9M
RV9TVEEsIHRydWUpOw0KPiAgICAgICAgIH0gZWxzZSB7DQo+IEBAIC03NjAyLDEwICs3NjI0LDE2
IEBAIHN0YXRpYyBpbnQgcnRsOHh4eHVfc3RhX3JlbW92ZShzdHJ1Y3QgaWVlZTgwMjExX2h3ICpo
dywNCj4gIHsNCj4gICAgICAgICBzdHJ1Y3QgcnRsOHh4eHVfc3RhX2luZm8gKnN0YV9pbmZvID0g
KHN0cnVjdCBydGw4eHh4dV9zdGFfaW5mbyAqKXN0YS0+ZHJ2X3ByaXY7DQo+ICAgICAgICAgc3Ry
dWN0IHJ0bDh4eHh1X3ByaXYgKnByaXYgPSBody0+cHJpdjsNCj4gKyAgICAgICB1OCBtYXhfbWFj
X2lkOw0KPiANCj4gICAgICAgICBtdXRleF9sb2NrKCZwcml2LT5zdGFfbXV0ZXgpOw0KPiAtICAg
ICAgIGlmICh2aWYtPnR5cGUgPT0gTkw4MDIxMV9JRlRZUEVfQVApDQo+ICsgICAgICAgaWYgKHZp
Zi0+dHlwZSA9PSBOTDgwMjExX0lGVFlQRV9BUCkgew0KPiAgICAgICAgICAgICAgICAgcnRsOHh4
eHVfcmVsZWFzZV9tYWNpZChwcml2LCBzdGFfaW5mby0+bWFjaWQpOw0KPiArICAgICAgICAgICAg
ICAgaWYgKHByaXYtPnJ0bF9jaGlwID09IFJUTDgxODhFKSB7DQo+ICsgICAgICAgICAgICAgICAg
ICAgICAgIG1heF9tYWNfaWQgPSBydGw4eHh4dV9tYXhfYWNxdWlyZWRfbWFjaWQocHJpdik7DQo+
ICsgICAgICAgICAgICAgICAgICAgICAgIHJ0bDh4eHh1X3dyaXRlOChwcml2LCBSRUdfVFhfUkVQ
T1JUX0NUUkwgKyAxLCBtYXhfbWFjX2lkICsgMSk7DQo+ICsgICAgICAgICAgICAgICB9DQoNCk1h
eWJlIG1vdmUgaW50byBhIGZ1bmN0aW9uIHJ0bDh4eHh1X3VwZGF0ZV9tYXhfcmFfcmVwcm90KCku
DQoNCj4gKyAgICAgICB9DQo+ICAgICAgICAgbXV0ZXhfdW5sb2NrKCZwcml2LT5zdGFfbXV0ZXgp
Ow0KPiANCj4gICAgICAgICByZXR1cm4gMDsNCj4gLS0NCj4gMi41Ni4xDQoNCg==
