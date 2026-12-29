Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798523738;
	b=GB/ka+cePNq0TI1aO6Gj4+kE9YBt7Oyu1Ee2Zy310uAL0KD4x/HqOm9/a/1nkhkNFeXd
	 aabt4ZJmWUR4dC8TdETjJMJ0U/A0nL+Jdr1X3A/Jyz8F7hdJh6tpgf8GFNcMZ3i9ZYYa1
	 lcmXrInkv/7ITL2q360KKmFwkjgzJlz48oZWvx0m4OOHumvyAb9/MKniM5baSEb/75qjk
	 Us0siztmS0eDGjQj4DecpxZ284gmFo/bntZ+qLf8ICUBYvPOC5pFro3MKQcAQmt8wzwkb
	 lxbQulQ87BNM2nBKgh8/oQRT3v6043xS/UtrjCtxnedGwjTV66tVbjlkiy+kRoOv4qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798523738;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=HBrdj3KbR2EUjJuxYWGqN6FgazAq/er+SMD8d2MGpoc=;
	b=FUNgZpaSk5SsJnIutaZa+jssL0WRMsXNLGNnKqjgZcknGJEeVWpr/I5Bx40Vx8LxRsja
	 UIfVzDmAEZ4K5/rVLjm7lVlgs+bbHYrfWrNxMrMZ7HJWSr6T0rM+pEdBxbJM141n4U+Ll
	 kiN/8rW3ucsGcS9l68NwbrnjmFHF8L4oiMs28dnhWExh3+AbFZemIhHPdauWTMoW/ABMI
	 il2d+870IdRhhWeTRZ7PNF5kqXxtgiM+QgtRaLyZZMUzqTxH80feLefInrWesVXoLss6p
	 ROZ+8JYuCKfP+wx4i3FbQxH+SUAcxy3fbEouE01wC2VDkrXPxb8CBy6LBwLy7G+ADvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=bJARFnyF;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11F67606A31F;
	Tue, 29 Dec 2026 05:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11F67606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=bJARFnyF
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BT5tXrjD3033165, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798523734; bh=HBrdj3KbR2EUjJuxYWGqN6FgazAq/er+SMD8d2MGpoc=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=bJARFnyFFwbAtIsUJ2LUHDgjcSSpyEnhRnNztUHDW9mia32lE1rPOZbp/m+nU/AXs
	 3GijmQC65F+9ssD5QHhqvvNMocRuVZQJPUQaHQwdES4XEUu9DRToFSbOu62cXeYV7b
	 oRfm9SE5GmmPz0ly/vBq7umq13uUVWQi9sd3XRKnLXMqemUmRnvjdFlranb0qON5QM
	 6VAs61Xojj0jb4gwYNqk+jB434VA+GVtPPkd7NEiMlsOxTgZJO8vuf5AltmYtYqSIQ
	 gEmuS3KIHA30etcgFAQy4JfthZqllgcj2VkS32R/vWyd1Qbfh0bigdLFrbnJvkpBed
	 PfQkxptPfpd1w==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BT5tXrjD3033165
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 13:55:33 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 13:55:34 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 13:55:34 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 29 Dec 2026 13:55:34 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: =?utf-8?B?0JzQsNGA0Log0J/QtdGC0YPRhdC+0LI=?= <midimaxicraft@gmail.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [BUG] wifi: rtw88: RTL8822CE initialization holds RTNL mutex for
 over one second
Thread-Topic: [BUG] wifi: rtw88: RTL8822CE initialization holds RTNL mutex for
 over one second
Thread-Index: AQHdk6N3XJztC9L+ckiVsWNTJJThzLdzihzw
Date: Tue, 29 Dec 2026 05:55:33 +0000
Message-ID: <840381d3d8484a3f81e08d95f59757ff@realtek.com>
References: <CAKRcyWBDs_CZpUUGNzCEuLv4GKQ+k-Bv0CLLuQYK-jMLb=0d4A@mail.gmail.com>
In-Reply-To: <CAKRcyWBDs_CZpUUGNzCEuLv4GKQ+k-Bv0CLLuQYK-jMLb=0d4A@mail.gmail.com>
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

0JzQsNGA0Log0J/QtdGC0YPRhdC+0LIgPG1pZGltYXhpY3JhZnRAZ21haWwuY29tPiB3cm90ZToN
Cj4gTXVsdGlwbGUgYmxvY2tpbmcgZXZlbnRzIHdlcmUgb2JzZXJ2ZWQgZHVyaW5nIFBIWSBjb25m
aWd1cmF0aW9uLg0KPiANCj4gUmVwcmVzZW50YXRpdmUgc3RhY2s6DQo+IA0KPiAgICAgX19zY2hl
ZHVsZQ0KPiAgICAgc2NoZWR1bGUNCj4gICAgIHNjaGVkdWxlX3RpbWVvdXQNCj4gICAgIG1zbGVl
cA0KPiAgICAgcnR3X3BhcnNlX3RibF9waHlfY29uZA0KPiAgICAgcnR3X3BoeV9sb2FkX3RhYmxl
cw0KPiAgICAgcnR3ODgyMmNfcGh5X3NldF9wYXJhbQ0KPiAgICAgcnR3X3Bvd2VyX29uDQo+ICAg
ICBydHdfY29yZV9zdGFydA0KPiAgICAgcnR3X29wc19zdGFydA0KPiAgICAgZHJ2X3N0YXJ0DQo+
ICAgICBpZWVlODAyMTFfZG9fb3Blbg0KPiAgICAgaWVlZTgwMjExX29wZW4NCj4gICAgIF9fZGV2
X29wZW4NCj4gICAgIF9fZGV2X2NoYW5nZV9mbGFncw0KPiAgICAgbmV0aWZfY2hhbmdlX2ZsYWdz
DQo+ICAgICBkb19zZXRsaW5rDQo+ICAgICBydG5sX3NldGxpbmsNCg0KSSBzZW50IGEgcGF0Y2gg
WzFdIHRvIHNlbGVjdCBjb3JyZWN0IHBhdGhzIGZvciB0aGUgREFDIGNhbGlicmF0aW9uLCB3aGlj
aA0KcmVkdWNlcyB0aW1lIHRvIGRvIGNhbGlicmF0aW9uLiBQbGVhc2UgdGVzdCBpZiBpdCBjYW4g
aW1wcm92ZSBpbiB5b3VyIHNpZGUuDQoNClsxXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9saW51
eC13aXJlbGVzcy8yMDI2MTIyOTA1NTAzMy4zODM0OS0xLXBrc2hpaEByZWFsdGVrLmNvbS9ULyN1
DQoNCg0KDQo=
