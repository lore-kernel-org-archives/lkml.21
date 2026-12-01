Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117225;
	b=iFu3+pYL2c+Y2xef+nDiKvDzqQ4djKGBt1QGd+mc570dDJUa9AnSDgQaQKLon4kmyOOk
	 MNShh84c8v0VZrXcs3ES44fjp1yWbh1I0eKdhZ4LmSDLlDALU3fgj05BtOiywYNSl6TYZ
	 PeXVJsWjBWd+rpv0CdVARHHVDoZ58OHQM7VO5ZL4VTraGTEcxy10nwjwKaSpfjWTV035P
	 kqOw3mi00/G3B0WNaXMMvMuzMD82hqOd/dZ/ava/VSR1HagNAwe3UCMgn3TKokq6dVQde
	 ycgxFfVLImBiMWg8TzgKKknO730lBIxs8o3xIJGJ7Nf0FbO58v2BRp70rFsfbNbVADA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117225;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=YMCTuvpl0JYDbzri+T9FRxjZ3h2Ta+sTThgwZgmx3wE=;
	b=uBGwQuU1NtT+CRscK8S06gT2SXVkNCFC27SOWVr6pLM2FLVOaBCoJudE3QRy2/yNnjN3
	 B8Gcafp27+7wLYRJplK26I8F4OHPY6dN9w8kXCsxp5ndBH5ciXPLYaMTBywyGoYaQiV4n
	 Ca/72GxjffZeCxZZu6eS8CntBls/84Ap/7nwUMcjDelEHEaXo82Q2Dq7/ctst1s+P22tz
	 nbo7Bm8jhf6P6Shb1H4X9Gf3DWQECkjiylBfT5HhFFDvEgaqUDML+QpyqLrdIEGb3obpq
	 QfqBwoO+2McsxG0FY74SLgqHabADIyEtX5CZ9R+PrGlatLUY75gbf05I63iMCjuZwSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=FfV83ZzO;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03158606A320;
	Tue,  1 Dec 2026 09:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03158606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=FfV83ZzO
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B19QhRhA4138244, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796117203; bh=YMCTuvpl0JYDbzri+T9FRxjZ3h2Ta+sTThgwZgmx3wE=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=FfV83ZzOClYoGsRvjnfodfX6C3APIrq5f+ffFxUOQW5veEKMC9QeHeztht4TIHPjb
	 K5td83hMDojj8oKGN9azIthEbIxrUPQFACP8FD7OHP54GS0wjBQhZ0IBmZecEAHT6b
	 KV7c3Tr/LbqwAmoQbN2A5Qsmg83beOnyqFicPRPpF2KztbpuinRI47M/LXsQ4CTmix
	 mPVttDzeQoO1tpK1mxIt12RPas5sKKw54V9Q14acieB/8/vzE06TVWB3pH0jWo963t
	 iIyWpzlhBHf6pCoJTKLkAatCfl8s2BEmS3cvso/LDXq9boP2auRNrPuwKo5a66kHcy
	 9g2ZXAuHdxsyA==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B19QhRhA4138244
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 1 Dec 2026 17:26:43 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 17:26:43 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 17:26:43 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Tue, 1 Dec 2026 17:26:43 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: =?utf-8?B?R2VvcmcgTcO8bGxlcg==?= <georgmueller@gmx.net>,
	"mehmet.fide@gmail.com" <mehmet.fide@gmail.com>, "Jes.Sorensen@gmail.com"
	<Jes.Sorensen@gmail.com>
CC: "rtl8821cerfe2@gmail.com" <rtl8821cerfe2@gmail.com>, "hi@shreyan.sh"
	<hi@shreyan.sh>, "mehmet.fide@screeningeagle.com"
	<mehmet.fide@screeningeagle.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [RFC PATCH v4 5/5] wifi: rtl8xxxu: set macid in TX descriptor for
 8188e
Thread-Topic: [RFC PATCH v4 5/5] wifi: rtl8xxxu: set macid in TX descriptor
 for 8188e
Thread-Index: AQHdfZUQ6Aw2KllYr0yjQuW6V+0u0rdH8LNw
Date: Tue, 1 Dec 2026 09:26:43 +0000
Message-ID: <c4de3be293ce44df8ef51a3af2291597@realtek.com>
References: <20261126054350.2893087-1-mehmet.fide@gmail.com>
 <20261126105742.1086282-6-georgmueller@gmx.net>
In-Reply-To: <20261126105742.1086282-6-georgmueller@gmx.net>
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

DQpHZW9yZyBNw7xsbGVyIDxnZW9yZ211ZWxsZXJAZ214Lm5ldD4gd3JvdGU6DQo+IHJ0bDh4eHh1
X2ZpbGxfdHhkZXNjX3YzKCkgZG9lcyBub3Qgc2V0IHRoZSBtYWMgaWQgaW4gdGhlIFRYIGRlc2Ny
aXB0b3IsDQo+IHNvIHRoZSBoYXJkd2FyZSB0cmVhdHMgYWxsIGZyYW1lcyBhcyBzZW50IHRvIG1h
YyBpZCAwLiBUaGUgdmVuZG9yIGRyaXZlcg0KPiBzZXRzIGl0IGluIHR4ZHcxLg0KPiANCj4gU2V0
IGl0LCBzbyB0aGF0IHRoZSBUWCByZXBvcnQgYXR0cmlidXRlcyB0aGUgZnJhbWVzIHRvIHRoZSBy
aWdodA0KPiBzdGF0aW9uIGFuZCB0aGUgcGVyIG1hYyBpZCByYXRlIGNvbnRyb2wgd29ya3MgaW4g
QVAgbW9kZS4NCj4gDQo+IFNpZ25lZC1vZmYtYnk6IEdlb3JnIE3DvGxsZXIgPGdlb3JnbXVlbGxl
ckBnbXgubmV0Pg0KPiAtLS0NCj4gIGRyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnRsOHh4
eHUvY29yZS5jIHwgMTAgKysrKysrKysrLQ0KPiAgMSBmaWxlIGNoYW5nZWQsIDkgaW5zZXJ0aW9u
cygrKSwgMSBkZWxldGlvbigtKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbmV0L3dpcmVs
ZXNzL3JlYWx0ZWsvcnRsOHh4eHUvY29yZS5jDQo+IGIvZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVh
bHRlay9ydGw4eHh4dS9jb3JlLmMNCj4gaW5kZXggNDIwN2U2OGNjZGUwLi44NzUyNmMwNTFhMzEg
MTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnRsOHh4eHUvY29y
ZS5jDQo+ICsrKyBiL2RyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnRsOHh4eHUvY29yZS5j
DQo+IEBAIC01Mzk3LDcgKzUzOTcsNyBAQCBydGw4eHh4dV9maWxsX3R4ZGVzY192MyhzdHJ1Y3Qg
aWVlZTgwMjExX2h3ICpodywgc3RydWN0IGllZWU4MDIxMV9oZHIgKmhkciwNCj4gIHsNCj4gICAg
ICAgICBzdHJ1Y3QgcnRsOHh4eHVfcHJpdiAqcHJpdiA9IGh3LT5wcml2Ow0KPiAgICAgICAgIHN0
cnVjdCBkZXZpY2UgKmRldiA9ICZwcml2LT51ZGV2LT5kZXY7DQo+IC0gICAgICAgc3RydWN0IHJ0
bDh4eHh1X3JhX2luZm8gKnJhID0gJnByaXYtPnJhX2luZm9bbWFjaWRdOw0KPiArICAgICAgIHN0
cnVjdCBydGw4eHh4dV9yYV9pbmZvICpyYTsNCj4gICAgICAgICB1OCAqcWMgPSBpZWVlODAyMTFf
Z2V0X3Fvc19jdGwoaGRyKTsNCj4gICAgICAgICB1OCB0aWQgPSBxY1swXSAmIElFRUU4MDIxMV9R
T1NfQ1RMX1RJRF9NQVNLOw0KPiAgICAgICAgIHUzMiByYXRlID0gMDsNCj4gQEAgLTU0MDUsNiAr
NTQwNSwxNCBAQCBydGw4eHh4dV9maWxsX3R4ZGVzY192MyhzdHJ1Y3QgaWVlZTgwMjExX2h3ICpo
dywgc3RydWN0IGllZWU4MDIxMV9oZHIgKmhkciwNCj4gDQo+ICAgICAgICAgc2VxX251bWJlciA9
IElFRUU4MDIxMV9TRVFfVE9fU04obGUxNl90b19jcHUoaGRyLT5zZXFfY3RybCkpOw0KPiANCj4g
KyAgICAgICAvKg0KPiArICAgICAgICAqIEZvciBncm91cCBhZGRyZXNzZWQgZnJhbWVzIHdpdGgg
YSBrZXksIG1hY2lkIGlzIHRoZSBzZWN1cml0eSBDQU0NCj4gKyAgICAgICAgKiBpbmRleCwgd2hp
Y2ggY2FuIGJlIGJleW9uZCB0aGUgZW5kIG9mIHJhX2luZm8uDQo+ICsgICAgICAgICovDQo+ICsg
ICAgICAgcmEgPSAmcHJpdi0+cmFfaW5mb1ttYWNpZCA8IFJUTDgxODhFX01BWF9NQUNfSURfTlVN
ID8gbWFjaWQgOiAwXTsNCg0KSWYgcmFfaW5mbyBpbiBzdHJ1Y3QgcnRsOHh4eHVfc3RhX2luZm8s
IHRoZSBsb2dpYyBjYW4gYmUgc2ltcGxlci4gDQoNCj4gKw0KPiArICAgICAgIHR4X2Rlc2MtPnR4
ZHcxIHw9IGNwdV90b19sZTMyKG1hY2lkIDw8IFRYREVTQzQwX01BQ0lEX1NISUZUKTsNCj4gKw0K
PiAgICAgICAgIGlmIChpZWVlODAyMTFfaXNfZGF0YShoZHItPmZyYW1lX2NvbnRyb2wpKSB7DQo+
ICAgICAgICAgICAgICAgICByYXRlID0gcmEtPmRlY2lzaW9uX3JhdGU7DQo+ICAgICAgICAgICAg
ICAgICB0eF9kZXNjLT50eGR3NSA9IGNwdV90b19sZTMyKHJhdGUpOw0KPiAtLQ0KPiAyLjU2LjEN
Cg0K
