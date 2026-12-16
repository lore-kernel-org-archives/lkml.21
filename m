Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389599;
	b=cT+5M2b0yO3TC5ni2ZYk8zhIH6OS7/cpAWcbEQPHKuRJEz0Y3KjbCP8WPGUQFCEBwhJp
	 iGWeChjYsg/mIk7BiqpCeIQfy/78Rf65Mx8arwj79PG9a4j3QOKe7ZSHWMkV36pQscxsk
	 oZsTa0uWBjdWzZgbL2ni/oBembPjrib6w3FXAZ8AKrweRHgLaW54+AILP0Ea2UhGKf72J
	 nzN9M6JJxH/+JRtV5Ok8UnhNaHzvfC149keK9hr9kn6VBJkvS7gZVDhUr/nh32bZWrEr6
	 zTh1BCp7QVOQNI5SysMoDSTEhznEBI9FIZ6kUjtPGpayasZDDe0JcpphezyJDkyN6pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389599;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=MpjJtrb0kHy433f43VuoiE3NXGVEDsTOiOgpGrCclO0=;
	b=lBldNKRbXzYWPemrITgtsuXRpXHsrv+qwhnoHdF8DYUzZX6QTjvBZV8YN/WloeIm75h9
	 K/5mipWRZTIWtH1hbjf7JHkId1HJXaMf2jgpnpRgVVTAphaIv+feOrk5psSZ5c4REBG+9
	 0SWLNAQTGnA75BPlXGcMarecdQQCiXhyQnXa/w3hnIK+wF39EScrkVhOHYiBt9Qb9DdK1
	 8n6R1RI3nNUE+g9S5c0FQCtJE6imyW178elCU+dEhi4mGPY/Ax8ynq8LXmbvCmyjeaPZF
	 L0DhLYl3ph0ZEKSuzUoIqTUFRg8uDwPX+s618oor6EZ2FJP88EVdiDz6CM7ChSdKtHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realsil.com.cn;
	spf=pass smtp.mailfrom=realsil.com.cn;
	dkim=pass header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=KDSyiCia;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DDBF606A31D;
	Wed, 16 Dec 2026 02:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DDBF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=KDSyiCia
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BG2qjwS7416766, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realsil.com.cn;
	s=dkim; t=1797389565;
	bh=MpjJtrb0kHy433f43VuoiE3NXGVEDsTOiOgpGrCclO0=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=KDSyiCiaL0JkCZKw1tirq+BKb3YoemrHDPmHEk/JTjLGiyTU498ZP2hzST+4r6sVZ
	 SYZKVKT/VvGvNH6VuxD2XCz80jeJFWMeSo8NvmES6RY21cCcJRfVH8noa/8+5qD30E
	 yikSsSrax0qHHbcp+Sgr7zD1Szi1aNCF+EO3tggoG22eDa6R28cD+/TxZsCvsW8RGy
	 v5hPJerO5avt6BCitg6okqsgCS+ctpUDqxDSsuTYQ9l62vzvqO3QMi90Svw23xJ3DK
	 6f+p6Fa8S7he8OjBLEx8W5wrlEENup2clrxCO9dve7luQl/WRw8wyIzVUnRnmmPF6/
	 Z6bcZjUWIXT2Q==
Received: from RS-EX-MBS1.realsil.com.cn ([172.29.17.101])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BG2qjwS7416766
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 16 Dec 2026 10:52:45 +0800
Received: from RS-EX-MBS3.realsil.com.cn (172.29.17.103) by
 RS-EX-MBS1.realsil.com.cn (172.29.17.101) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:52:44 +0800
Received: from RS-EX-MBS3.realsil.com.cn ([172.29.17.103]) by
 RS-EX-MBS3.realsil.com.cn ([172.29.17.103]) with mapi id 15.02.2562.058; Wed,
 16 Dec 2026 10:52:44 +0800
From: Javen <javen_xu@realsil.com.cn>
To: "netdev-bot+sinfo@kernel.org" <netdev-bot+sinfo@kernel.org>
CC: "hkallweit1@gmail.com" <hkallweit1@gmail.com>, "nic_swsd@realtek.com"
	<nic_swsd@realtek.com>, "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>,
	"davem@davemloft.net" <davem@davemloft.net>, "edumazet@google.com"
	<edumazet@google.com>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "horms@kernel.org"
	<horms@kernel.org>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH net v2] r8169: use new Tx descriptor format for TSO on
 RTL8127A
Thread-Topic: [PATCH net v2] r8169: use new Tx descriptor format for TSO on
 RTL8127A
Thread-Index: AQHdi6Rw01FAqDLIOU66pg0t9a+oT7dbrLAAgANLRoA=
Date: Wed, 16 Dec 2026 02:52:44 +0000
Message-ID: <dec902e3a43745cab1ad681de21c8875@realsil.com.cn>
References: <20261214082344.1762-1-javen_xu@realsil.com.cn>
 <179723688600.3294.655654275163673935@kernel.org>
In-Reply-To: <179723688600.3294.655654275163673935@kernel.org>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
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

Pg0KPkhpIQ0KPg0KPlRoaXMgaXMgYW4gYXV0b21hdGVkIG1lc3NhZ2UuIFRoaXMgc2VyaWVzIGxv
b2tzIGxpa2UgYSBmaXgsIGJ1dCBpdHMgY29tbWl0DQo+bWVzc2FnZXMgc2VlbSB0byBiZSBtaXNz
aW5nIHNvbWUgaW5mb3JtYXRpb246DQo+DQo+IC0gSG93IHRoZSBpc3N1ZSB3YXMgZGlzY292ZXJl
ZCwgZS5nLiBoaXQgaW4gcHJvZHVjdGlvbiwgaGl0IGR1cmluZw0KPiAgIGRldmVsb3BtZW50LCBz
eXpib3QgcmVwb3J0LCBtYW51YWwgY29kZSBpbnNwZWN0aW9uLCBMTE0gb3Igc3RhdGljDQo+ICAg
YW5hbHlzaXMgdG9vbCBzY2FuLg0KPg0KPiAtIFdoZXRoZXIgdGhlIGlzc3VlIHdhcyBhY3R1YWxs
eSB0cmlnZ2VyZWQsIG9yIGlzIG9ubHkgdGhlb3JldGljYWwNCj4gICAoZS5nLiBmb3VuZCBieSBM
TE0gYW5kIG5vdCBwcm92ZW4gYXQgcnVudGltZSkuIElmIGl0IHdhcyB0cmlnZ2VyZWQNCj4gICBw
bGVhc2UgaW5jbHVkZSB0aGUgc3ltcHRvbXMsIGxpa2UgdGhlIHN0YWNrIHRyYWNlIG9yIGtlcm5l
bCBtZXNzYWdlcy4NCj4NCj5QbGVhc2UgZG8gbm90IHJlcG9zdCB0aGUgc2VyaWVzIGp1c3QgdG8g
YWRkcmVzcyB0aGUgYWJvdmUuIEluc3RlYWQsIHJlcGx5IHRvIHRoaXMNCj5lbWFpbCB3aXRoIHRo
ZSBtaXNzaW5nIGluZm9ybWF0aW9uLCBzbyB0aGF0IHJldmlld2VycyBjYW4gdGFrZSBpdCBpbnRv
IGFjY291bnQuDQo+DQo+KklNUE9SVEFOVCo6IElmIHlvdSBkbyByZXBvc3QgKGZvciBvdGhlciBy
ZWFzb25zKSAtIHBsZWFzZSBpbmNsdWRlIHRoZQ0KPnJlbGV2YW50IGluZm8gaW4gdGhlIGNvdmVy
IGxldHRlciBvciBjb21taXQgbWVzc2FnZXMuDQo+LS0NCg0KUnVubmluZyBpcGVyZjMgd2l0aCB0
aGUgbGVnYWN5IFRYIGRlc2NyaXB0b3IvVFNPIGZvcm1hdCBjYXVzZWQgaGVhdnkgVENQIHJldHJh
bnNtaXNzaW9ucyBhbmQgYWJydXB0IHN5c3RlbSBoYW5ncy9zaHV0ZG93bnMgdW5kZXIgMTBHIGxv
YWQgd2l0aCBBU1BNIGVuYWJsZWQuIFN3aXRjaGluZyBSVEw4MTI3IHRvIHRoZSBuZXcgNERXIFRY
IGRlc2NyaXB0b3IgZm9ybWF0IHJlc29sdmVkIHRoZSBpc3N1ZS4NCg==
