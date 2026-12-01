Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093821;
	b=URqTTgQ47+iIA3KfxsjFhyuH8oMckUGntNKbfqZ0QK2CBSrjfl75cQDBZHhHIX1d2Hyy
	 018cq2LKZMhSlZoo1eMPpAjO8caYcqPXTiQRcKn9tYcTSy5be4e6aNJpt8B8Nbdcg0PzE
	 QD/Oy/BYH/Q/0DLcDJwt3tt7QA1KSb7DQxMd3bO0TW+x21pJ6rOgi0KrNAwzB8aIfaTWU
	 Uy4Dt/O8pgTRK/uNXEH0cZnNDJxQhQ6t5+Iy6dCXv4IDgt0KxAygtDqzG4o/rDpsGXy5R
	 vh849SqmPoCqaAlyE5kxy98RRxqblc2vCS9y80Sj/h4+m+VHBAx1Mzbcgfs3YjeJVhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093821;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=kwWDlhzC8+NXei/3iqQ9R4Kevs4LB489DzGEDzO3GPk=;
	b=yIBxYh5477g8+lSit8P4OkNK5HVCokSq8Vixo4jAoxYMBWhrWKgx4aCBBVUaj0Q405qC
	 NlKQB6bXoYQIzkR6Kr9HUEIAnTXHAaGBniwm6hsXHgcwGT2CkHkVO/vw+KI8acAf4bKb0
	 v6SZL+dgWlTexiLaLz+YHq4khLX8bMOAOTE9xjAH1T8k822v7BgmZ2ZiekKCjCqts+tro
	 GPUxR838rHPVc9VaepplVgvT3eC5l9f1p24AqDPwGjElxUkGMS7UCIJZqsDjzuVCpwCdr
	 HzUKuOJdLrea8uX8A1ytd7ZyFEktYhvFIeME6mmxMopNC64FLcha2jGLP19bakBOnsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=SU0dNid6;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E7C606A320;
	Tue,  1 Dec 2026 02:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8E7C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=SU0dNid6
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B12uI8S13884236, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796093778; bh=kwWDlhzC8+NXei/3iqQ9R4Kevs4LB489DzGEDzO3GPk=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=SU0dNid6KFNK3OR78Jt2LcyCQG8UVSXRoW7lLEUuZKgNtogT4odTimLcciTrK/01/
	 kcqqQtM9E9U4NnoOtvo0pxXYWiFUg10D875PawB/2dHI25MrnspKrsha5eBZnv6/ZT
	 Fr6xeMFkKAWSeGkn4oHONKM/gUA0NH3eFBIvi2HL2J658pl1GyfDLw9q1cdWdygXuT
	 on23lhnO43YjgBFDaoGBYb+InnuHtLmnTCb09GGorRF5Aa9RsJWDR3e164mu1JDh3+
	 feFVQmYarThQzbahY0nTpkv8ToNCm0IwjRSHW11LcCNlzLfF9kdmw96TGSTNE8fFe2
	 +ZcyMPqPWlFmQ==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B12uI8S13884236
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 1 Dec 2026 10:56:18 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 10:56:18 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Tue, 1 Dec 2026 10:56:18 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Ahmet Zeren <niko3x@proton.me>, "martin@rfdeck.de" <martin@rfdeck.de>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "Luka
 Gejak" <luka.gejak@linux.dev>, Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH RFT rtw-next v3 0/2] wifi: rtw88: honour rate, retries and
 bandwidth of injected frames
Thread-Topic: [PATCH RFT rtw-next v3 0/2] wifi: rtw88: honour rate, retries
 and bandwidth of injected frames
Thread-Index: AQHdgQpynstQaBKpQ0a4GN2jXUO6I7dGl9kAgAAN2QCAANb3wA==
Date: Tue, 1 Dec 2026 02:56:17 +0000
Message-ID: <524b527f0ee4499a8819e0f63849eebe@realtek.com>
References: <20261130221610.Horde.eFHjZseA5_cEXfOmVYWbspd@mail.your-server.de>
 <qXLyqIih9VvrA-qaOl6f4MzV3V83wUjp-0OU3CmFAnCCSlS_xkyQdMikPjVKzTWF6xryglhmlvI3Sw9ifP6XECOMaK8LcQydwyin-OdiRT4=@proton.me>
In-Reply-To: <qXLyqIih9VvrA-qaOl6f4MzV3V83wUjp-0OU3CmFAnCCSlS_xkyQdMikPjVKzTWF6xryglhmlvI3Sw9ifP6XECOMaK8LcQydwyin-OdiRT4=@proton.me>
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

QWhtZXQgWmVyZW4gPG5pa28zeEBwcm90b24ubWU+IHdyb3RlOg0KPiBIaSBNYXJ0aW4sDQo+IA0K
PiBUaGFua3MgZm9yIHRlc3RpbmcgdjMgc28gcXVpY2tseSwgYW5kIGZvciB0aGUgVGVzdGVkLWJ5
Lg0KPiANCj4gPiAtIEF0IDgwIE1IeiBvbmx5IHdpdGggYSByZXRyeSBjb3VudDogd2l0aCAtLXJl
dHJpZXMgMyB0aGUgZnJhbWVzIGFycml2ZQ0KPiA+ICAgIGFzIFZIVCBNQ1M4IE5TUzEgODAgTUh6
LCBhbHNvIHdpdGggc2hvcnQgR0ksIGFuZCBtb3N0IGZpcnN0IGF0dGVtcHRzDQo+ID4gICAgYXJl
IGFtb25nIHRoZW0uIFdpdGhvdXQgYSByZXRyeSBjb3VudCwgaS5lLiBhIHJldHJ5IGxpbWl0IG9m
IDAsIG5vDQo+ID4gICAgZnJhbWUgcmVhY2hlZCB0aGUgcmVjZWl2ZXIsIGFsdGhvdWdoIHRoZSBU
WCByZXBvcnQgc2F5cyByZXRyeSBvdmVyDQo+ID4gICAgZm9yIGVhY2ggb25lLg0KPiANCj4gVGhh
dCdzIG9kZCwgc2luY2Ugd2l0aCByZXRyaWVzIHRoZSBmaXJzdCBhdHRlbXB0cyBkbyBhcnJpdmUu
IFBpbmctS2UsDQo+IGRvIHlvdSBrbm93IG9mIGFueXRoaW5nIG9uIHRoZSA4ODEyQSB0aGF0IGJl
aGF2ZXMgZGlmZmVyZW50bHkgd2l0aCBhDQo+IHJldHJ5IGxpbWl0IG9mIDAgYXQgODAgTUh6PyBC
ZWZvcmUgdGhpcyBzZXJpZXMgVkhUIE1DUzggZGlkbid0IGdvIG91dA0KPiBhdCBhbGwsIHNvIEkn
ZCBsZWF2ZSBpdCBhcyBpdCBpcyB1bmxlc3MgdGhlcmUncyBhIGtub3duIGNhdXNlLg0KDQpJIGhh
dmUgbm90IGhlYXJkIGFib3V0IHRoYXQuIEhvdyBhYm91dCBzZXR0aW5nIHJldHJ5IGxpbWl0IHRv
IDEsIG5vdCAwPw0KDQpIYXZlIHlvdSBzZWVuIFZIVCBNQ1M4IGluIHN0YXRpb24gbW9kZSB3aXRo
IFJBPw0KDQpQaW5nLUtlDQoNCg==
