Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524605;
	b=0Ph9znYWNx76pQesvdjckl059QauMHjrSiZbeStRxI2Mu6EpiOjVZiR9nIcOsEKv6i6g
	 hG07yv2wNolTeGYsKYocJOPqTgsKwYxlxn9qQ6CaGnZ7+vmLkX6DZuSbdru04vaK6fBNX
	 DcZOOOPZkxwu858RpYBe0khdIkgRx3UnB93lrhyVMemQgrGoW8NedJ7W2+zQ8mTA9oWo4
	 wg2r6Jyl1GCyDKKhCV1vuIDDxTUi5ZNZZNVGBPGy7RyTBvvCCcs3dE7/hnr1blO/Zp8EY
	 zdQALtDeYC5oLDF/wR2OmUMCdgdIl5VgC/pbDKhojkOT/dh62PtihCWIXJWgiNByCvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524605;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=fo/RO3dNhG3mNOeOeFaBw/6Ljw2bEhKGqq6JeUIr8Lw=;
	b=Ysf3IHzNZI/JUtnW+VSZKctWTed+nde4d0fcO+YOqsEEW+8r0hHs52R68WDJSneZpQy/
	 Zc55DZz5r9vB7s8RZY2nhnSXVxcUKKnUT5wHo1e70awUBgCo303wrB/shcQDkXCpc4lgm
	 BAjFpz6C/TSIwjKTAtLdpgcj+J4tMHEfeyAqGvPz/XtY6UglG/1XSyMLNSuBHL4Lpann0
	 t1OSlwGijIFBEvcfT1RslMJ7WDV1ZWUnWEMXfm9RZqg4KZs1lW6KiPbLQLsdIk6BZYxw0
	 EpGXMY2UguiJIjAE3FGoYSh0cLfDs8PSy8m9v0ylN7EZYQXzBjkRfqysS0htn91XFMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=VBl1hsjZ;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F19E2606A31F;
	Sun,  6 Dec 2026 02:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F19E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=VBl1hsjZ
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B62aY3H14044070, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796524594; bh=fo/RO3dNhG3mNOeOeFaBw/6Ljw2bEhKGqq6JeUIr8Lw=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=VBl1hsjZAA22+/PZ/txBE8Y+0BHXvLBKyTN/BhMh553l6NuQomGftdEB/pOEXZQab
	 ued36Ufa9DDi/ReHUSTbWfvg6rOC/IcHRbPc6sQnFVjNcCtl7afnOPs9I2e6TJ6KTl
	 rZlRRB5w++sj/rbxRFeTtYNPbS9tjU2fXY/WiQLf7z3SlKTc1OWSihy19VHoA1094o
	 44CJ9lUNYW952wuALSN7j/sRcf4noTuCIU6W9WHTqVvlLFnde77pdT6Yb70zvoO+2p
	 2NiDALAewYSuc1YHNEaNOAtFQybjUqUyP6933z92pouuSCwDt1fNtksIc02swCFPWc
	 F1sWIDbCE7D3g==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B62aY3H14044070
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 6 Dec 2026 10:36:34 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 6 Dec 2026 10:36:34 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 6 Dec 2026 10:36:34 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Sun, 6 Dec 2026 10:36:34 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Luka Gejak <luka.gejak@linux.dev>, Augusto Carneiro <gutoohk@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "Augusto
 Carneiro" <gutoohk@gmail.com>
Subject: RE: [PATCH] wifi: rtw88: pci: add quirk for HP Laptop 17-by4xxx
Thread-Topic: [PATCH] wifi: rtw88: pci: add quirk for HP Laptop 17-by4xxx
Thread-Index: AQHdhEhQKQYgFP6fL0WV8iJxKJXoLbdOHSOAgAEutXA=
Date: Sun, 6 Dec 2026 02:36:34 +0000
Message-ID: <2d97d45420c745268ecf7cfa9e5134f0@realtek.com>
References: <20261204233611.3062683-1-gutoohk@gmail.com>
 <6f97860c1e1a57321cd647caeb4c08c69b481763@linux.dev>
In-Reply-To: <6f97860c1e1a57321cd647caeb4c08c69b481763@linux.dev>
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

THVrYSBHZWphayA8bHVrYS5nZWpha0BsaW51eC5kZXY+IHdyb3RlOg0KPiBIaSBBdWd1c3RvLA0K
PiANCj4gVGhhbmtzIGZvciBsb29raW5nIGludG8gdGhpcy4gVHdvIGNvbW1lbnRzIGJlbG93Lg0K
PiANCj4gT24gRGVjZW1iZXIgNCwgMjAyNiA4OjM2OjExIFBNIEdNVC0wMzowMCwgQXVndXN0byBD
YXJuZWlybw0KPiA8Z3V0b29oa0BnbWFpbC5jb20+IHdyb3RlOg0KPiANCj4gWyAuLi4gXQ0KPiAN
Cj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVhbHRlay9ydHc4OC9wY2ku
YyBiL2RyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnR3ODgvcGNpLmMNCj4gPiBpbmRleCBk
NjEyYTZiM2EuLjVlMGVmMGVkZiAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL25ldC93aXJlbGVz
cy9yZWFsdGVrL3J0dzg4L3BjaS5jDQo+ID4gKysrIGIvZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVh
bHRlay9ydHc4OC9wY2kuYw0KPiA+IEBAIC0xODEwLDYgKzE4MTAsMTYgQEAgc3RhdGljIGNvbnN0
IHN0cnVjdCBkbWlfc3lzdGVtX2lkIHJ0d19wY2lfcXVpcmtzW10gPSB7DQo+IA0KPiBbIC4uLiBd
DQo+IA0KPiA+ICsgICAgIHsNCj4gPiArICAgICAgICAgICAgIC5jYWxsYmFjayA9IHJ0d19wY2lf
ZGlzYWJsZV9jYXBzLA0KPiA+ICsgICAgICAgICAgICAgLmlkZW50ID0gIkhQIExhcHRvcCAxNy1i
eTR4eHgiLA0KPiA+ICsgICAgICAgICAgICAgLm1hdGNoZXMgPSB7DQo+ID4gKyAgICAgICAgICAg
ICAgICAgICAgIERNSV9NQVRDSChETUlfU1lTX1ZFTkRPUiwgIkhQIiksDQo+ID4gKyAgICAgICAg
ICAgICAgICAgICAgIERNSV9NQVRDSChETUlfUFJPRFVDVF9OQU1FLCAiSFAgTGFwdG9wIDE3LWJ5
NHh4eCIpLA0KPiA+ICsgICAgICAgICAgICAgfSwNCj4gDQo+IEFzIGZhciBhcyBJIGNhbiBzZWUs
IHRoaXMgbWF0Y2hlcyBhbnkgU0tVIHRoYXQgdXNlcyB0aGlzIERNSSBwcm9kdWN0DQo+IG5hbWUu
IFRoZSBjb21tb24gUENJIHByb2JlIHNldHMgYm90aCBvcHRpb25zIGZvciBhbnkgcnR3ODggUENJ
IGNhcmQgaXQNCj4gZmluZHMgb24gYSBtYXRjaGluZyBsYXB0b3AuIENvdWxkIHdlIHN0YXJ0IHdp
dGggdGhlIHRlc3RlZCBTS1UsIGFzIHRoZQ0KPiBQM1M5NUVBI0FDQiBlbnRyeSBkb2VzLCBhbmQg
d2lkZW4gaXQgaWYgb3RoZXIgU0tVcyBuZWVkIGl0IHRvbz8NCg0KSSBkb24ndCBsZWFuIHRvIGxp
c3QgU0tVIG9yIG5vdCwgYnV0IHRoZSBzYW1lIHByb2R1Y3Qgd2l0aCBkaWZmZXJlbnQgU0tVDQpt
aWdodCBiZSBleGlzdGluZyB0aGUgc2FtZSBwcm9ibGVtLiBGb3Igbm9ybWFsIHVzZXJzLCBJIGd1
ZXNzIHRoZXkgZG9uJ3QNCmhhdmUgZGF0YSB0byBrbm93IGFib3V0IHRoaXMuDQoNClBpbmctS2UN
Cg0KDQo=
