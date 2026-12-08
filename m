Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692324;
	b=KY6y3R1EsT+lwdVRlyp2idoNCm4hFO+WDo/NxqKyA+tnZAEO1z23MilL3yFVYymY6sSV
	 wZVRuJItAGjVvagcZtJnfixigxqsgM2clX5Vrcz2M/GZy0t+2wpPPoAy+LWVBXuiHy1Ph
	 ZdIzpC/E0/Sxt8g1UAirM0jdwFZd7llvvpGMV5qycNNcomXjB9gfGNwK1KzQG0xJ0GQIA
	 EGyoxYPCC/zKY3twrl747IxMhHXj+y0nlzyC+W43fDKXWy/qI0cYrBIABEdv/I9PV52E2
	 b9QfIeLzrKEp828auTr2zHZIVJWzDP6XmWR6sDX6BeoOszkCJJdK5/jmGPxhTE81J/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692324;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=lBPlXbSwenjhMt0We0fNdRNcQlj2lTCKi6KHzebdLCQ=;
	b=tL8KUmbwd0JjQ4lAnY604s4VVa9JTUcWX2scMpCIsoJcVJS7/am8S5N01zhSSIPZWlS1
	 XA7gYAHz1nvhFSf6E1+bXhHr9G2zE+SzhYuRPM1ia41oyf9i4GOupMyhufEeCl33yw+E8
	 UgVwaHVeYWGNFzFRYUq6hyrOcIDvbSJLhZVBEwX1+33LOt/gkrR79r3mZExDfgLxqoe9o
	 SCsxoCsjFqz91wpJjIXVJGfJCYj48Od+Pwu7uA75pd1acixbs/GyorDxY0pXYM9l+/Gix
	 FiCtwhiX9GTKHfFKRHwzKugWo/UIVKO9IpxWnuK1W2CFgwdIlWtqf0W98JDYB1Z3IOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=pXE5be8x;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBAC6606A31D;
	Tue,  8 Dec 2026 01:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBAC6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=pXE5be8x
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B81BwfaE1374677, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796692319; bh=lBPlXbSwenjhMt0We0fNdRNcQlj2lTCKi6KHzebdLCQ=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=pXE5be8xgCnEgOq7iiEw8r+Smp7guejvxFNDQ7E0DG9uqGnD2k2tWSgUjowPSB5fl
	 5paZ4u96ZSRzP+yaTlDnyMbOhqGNzTi595XWaJETv76zYqyWJkIG1hYMvFAdoSRcMR
	 Bbbx8MPKXAnjJEB5QrBV1z7tgQNee5EN6qz8Wjvl0WSvgtxFv5CheC2vV6QcmsMAdG
	 N1ddDcEYeZ5wYs56nPdfQGUry2r1B8QB2eQxAYwnJwPpelhtx1wMHRIZOQ/Ze6yej9
	 KyWr731qoBSdTVK2t4wKjrCRVv5vd/YuwwumeEVAL5o6yS7eAqaVw4fYkNEWC+rMVB
	 Ef+mGbmvcjltg==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B81BwfaE1374677
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 8 Dec 2026 09:11:58 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 09:11:59 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Tue, 8 Dec 2026 09:11:59 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Alex Guo <alexguo1023@gmail.com>, DeanKu <ku920601@realtek.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] wifi: rtw89: coex: map DB_MCC to 25G_MCC when bound to
 2.4GHz
Thread-Topic: [PATCH] wifi: rtw89: coex: map DB_MCC to 25G_MCC when bound to
 2.4GHz
Thread-Index: AQHdhkmwkbtuOSJ0H0+hLMRkfKK7Z7dSVP7g
Date: Tue, 8 Dec 2026 01:11:58 +0000
Message-ID: <66cdc259071d421d9428c54cbddd2324@realtek.com>
References: <CAAi4Z-fnUn4d-XgiRNw7r1V-pz9k6t6n4_LwhH2CewLaPUHf4A@mail.gmail.com>
In-Reply-To: <CAAi4Z-fnUn4d-XgiRNw7r1V-pz9k6t6n4_LwhH2CewLaPUHf4A@mail.gmail.com>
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

QWxleCBHdW8gPGFsZXhndW8xMDIzQGdtYWlsLmNvbT4gd3JvdGU6DQo+IF9ydW5fY29leCgpIHRy
YW5zbGF0ZXMgdGhlIFdpLUZpIGxpbmsgbW9kZSAoYnRjX3dsX2xpbmtfbW9kZV92MSkgaW50bw0K
PiB0aGUgb2xkIHYwIGxpbmsgbW9kZSB0aGF0IHNlbGVjdHMgdGhlIGNvZXggYWN0aW9uLiBXaGVu
IHRoZSBCVCBSRiBiYW5kDQo+IGJpbmRpbmcgaXMgMi40R0h6IG9ubHksIHRoZSBzd2l0Y2ggaGFu
ZGxlcyBTVEEsIEFQLCBHTywgR0MsIFNDQyBhbmQNCj4gU0JfTUNDLCBidXQgbm90IEJUQ19XTElO
S19EQl9NQ0MsIHdoaWNoIGZhbGxzIHRocm91Z2ggdG8NCj4gQlRDX1dMSU5LX1YwX09USEVSLg0K
DQpIb3cgY2FuIGEgMi40R0h6IG9ubHkgZmFsbHMgaW50byBCVENfV0xJTktfREJfTUNDIChkdWFs
IGJhbmQgTUNDKT8NCg0KDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC93aXJlbGVzcy9yZWFs
dGVrL3J0dzg5L2NvZXguYw0KPiBiL2RyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnR3ODkv
Y29leC5jDQo+IGluZGV4IDYxZThiNjAxY2EzNC4uZjQxNDc2Njg2MTk5IDEwMDY0NA0KPiAtLS0g
YS9kcml2ZXJzL25ldC93aXJlbGVzcy9yZWFsdGVrL3J0dzg5L2NvZXguYw0KPiArKysgYi9kcml2
ZXJzL25ldC93aXJlbGVzcy9yZWFsdGVrL3J0dzg5L2NvZXguYw0KPiBAQCAtOTI3Nyw2ICs5Mjc3
LDkgQEAgdm9pZCBfcnVuX2NvZXgoc3RydWN0IHJ0dzg5X2RldiAqcnR3ZGV2LCBlbnVtDQo+IGJ0
Y19yZWFzb25fYW5kX2FjdGlvbiByZWFzb24pDQo+IGNhc2UgQlRDX1dMSU5LX1NCX01DQzoNCj4g
bW9kZV92MCA9IEJUQ19XTElOS19WMF8yR19NQ0M7DQo+IGJyZWFrOw0KPiArIGNhc2UgQlRDX1dM
SU5LX0RCX01DQzoNCj4gKyBtb2RlX3YwID0gQlRDX1dMSU5LX1YwXzI1R19NQ0M7DQo+ICsgYnJl
YWs7DQoNClBsZWFzZSBzZW5kIHBhdGNoIHZpYSAnZ2l0IHNlbmQtZW1haWwnLiBZb3VyIG1haWxl
ciBlYXRzIHRhYnMuIA0KDQo+IGRlZmF1bHQ6DQo+IG1vZGVfdjAgPSBCVENfV0xJTktfVjBfT1RI
RVI7DQo+IGJyZWFrOw0KPiAtLQ0KPiAyLjQzLjANCg0KLS0tDQpwdy1ib3Q6IHJlamVjdA0KDQoN
Cg==
