Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795999318;
	b=FSXsoh/XrwQOXF1ZblcW1N655Pn4eT5Rcd3Em0qd8g42C7bqqRN21T3mUEH559d2aJPm
	 h4aXM2EA1oVC16xSpY/a5+anLSlXQoObFS4pmBt9iOtIzd4iWad3OWxcUit3ZkH1bpCfJ
	 GDtHbT7t62EsWnJ735YbiRmBVyDZTjn4JRRI3BU0fnABkbycgGqL4qK+CmgjmvPOgXR/y
	 56ooKBJgocIi6M7P1nkIFf0Bdkc32wZN2BiPqN6VwtqVIMtJUHbrP6F5gUuqe8u1LT/wl
	 x/GDiHFmeQfX/ZWijiD2gsgrtvvvYifvt+r7KlpQIEMRMyK9kw/2JIJ96o281rrStig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795999318;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=xjO+u+ETbuFWSoW0PWDZIsphdiJFuOYkcLTjDuzeuiE=;
	b=Dcqm+OP4CvaQlBYv7fL5VP5Y3Y+M+eaHdDpsoAlK6MELaYO20GQqisMfw7LpomS9qOj5
	 AcBBQXNg5tvyC9FPvHapjYeJVdLL6nboGGS7EqPzyjj7pFqSE4VI986xzp31CmqGIS1L2
	 D2zeqYFncRM5LvEJEu9b5QGP/tIvchBCxJd4u2BptKvFYXxYzQH0T9u7q811NnhadClkS
	 64eGc+favr+nazMNhIlaO6BxuVCWSW5xHkGzsQXMRgSFNzUFfB3x4hcpaJ76/q9PG+6AP
	 RtRzwX2AxKK89CcQhSKCw/KTuXaOwhymL6NaA27MRK3yrtH5cvEC18rtZCYbO2PV7og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=fSy9LGxE;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E59606A31C;
	Mon, 30 Nov 2026 00:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89E59606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=fSy9LGxE
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6AU0fEerD2932055, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1795999274; bh=xjO+u+ETbuFWSoW0PWDZIsphdiJFuOYkcLTjDuzeuiE=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=fSy9LGxEyiOvydPxMlaCrPC8I0wBVQiuOXEbw4C+Mv+/2Kbcag8pHAGreHukC8Pqr
	 cRgtax9KZE8wCzngms9mf28BE5snq2eebkl4PWXLh3v7do1OzbjIEWuR2zoWF/Klh4
	 mJmhTzGFb6EyIQuh91d+y34623oNufTU/l0ZPHSPK7tUeVfu601+9Xuna9ZSe9yat0
	 WHoNRpwFk+avYvxSumjpIb16Xz+eHPKuq9RlwdeuvsVlR8sG3Mgo1hFjjhFpKlY4Y/
	 dsg6ijbgCVlZtCbyt6xc127rM7TQaMzSIW5GeLCnlWyLjIXcNTWL1mci54cHJDjnTK
	 gRvql5ZULO1gg==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6AU0fEerD2932055
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 30 Nov 2026 08:41:14 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 08:41:15 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 08:41:15 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 30 Nov 2026 08:41:15 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Enver Ikromov <owner@ph4ntom-rev.uz>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "Ahmet
 Zeren" <niko3x@proton.me>, Luka Gejak <luka.gejak@linux.dev>, "Bitterblue
 Smith" <rtl8821cerfe2@gmail.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH rtw-next 1/2] wifi: rtw89: fix retry limit and NO_ACK
 status for injected frames
Thread-Topic: [PATCH rtw-next 1/2] wifi: rtw89: fix retry limit and NO_ACK
 status for injected frames
Thread-Index: AQHdfYDfe0tgBtSsfEy+aX+JF/+RGLdBgwoA//+rkICABJsXQA==
Date: Mon, 30 Nov 2026 00:41:15 +0000
Message-ID: <72f64aa30acf4d7ab879cf20cd3cee6e@realtek.com>
References: <20261126083141.1470-1-owner@ph4ntom-rev.uz>
 <20261126083141.1470-2-owner@ph4ntom-rev.uz>
 <06298e2d51ca45e482165b9c7bdbfdf3@realtek.com>
 <20261127101251.1850-1-owner@ph4ntom-rev.uz>
In-Reply-To: <20261127101251.1850-1-owner@ph4ntom-rev.uz>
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

RW52ZXIgSWtyb21vdiA8b3duZXJAcGg0bnRvbS1yZXYudXo+IHdyb3RlOg0KPiBPbiBGcmksIE5v
diAyNywgMjAyNiBhdCAwNzoyNzoxMkFNICswMDAwLCBQaW5nLUtlIFNoaWggd3JvdGU6DQo+ID4g
PiBDb21taXQgOTI2MDhiYjVmMTRmICgid2lmaTogcnR3ODk6IGhvbm9yIEFTU0lHTl9TRVEsIHJl
dHJpZXMsIGFuZA0KPiA+ID4gTk9fQUNLIGZvciBpbmplY3RlZCBmcmFtZXMiKSBoYXMgdGhyZWUg
aXNzdWVzOg0KPiA+DQo+ID4gWW91ciBGaXhlcyB0YWcgaGFzIHNhaWQgdGhpcy4NCj4gWy4uLl0N
Cj4gPiA+IDMuIHJ0dzg5X3R4X3JwdF90eF9zdGF0dXMoKSBzZXRzIElFRUU4MDIxMV9UWF9TVEFU
X05PQUNLX1RSQU5TTUlUVEVEDQo+ID4gPiAgICB1bmNvbmRpdGlvbmFsbHkgZm9yIE5PX0FDSyBm
cmFtZXMgKGluY2x1ZGluZyBSVFc4OV9UWF9NQUNJRF9EUk9QIGFuZA0KPiA+ID4gICAgUlRXODlf
VFhfTElGRV9USU1FKQ0KPiA+DQo+ID4gSSBkb24ndCBrbm93IHdoeSB0aGVyZSBpcyBhIHByb2Js
ZW0/DQo+IA0KPiBJbiBtYWM4MDIxMSAoc3RhdHVzLmMpLCBJRUVFODAyMTFfVFhfU1RBVF9OT0FD
S19UUkFOU01JVFRFRCBzZXRzDQo+IG5vYWNrX3N1Y2Nlc3MgPSB0cnVlLCBzbyBhIGRyb3BwZWQg
c2tiIGdldHMgY291bnRlZCBpbg0KPiBkb3QxMVRyYW5zbWl0dGVkRnJhbWVDb3VudCAoYW5kIHNr
aXBzIHJldHJ5X2ZhaWxlZCAvIGxvc3RfcGFja2V0IHdoZW4NCj4gc3RhIGlzIHByZXNlbnQpIGV2
ZW4gdGhvdWdoIGl0IHdhcyBuZXZlciBzZW50Lg0KDQpBcyBJIHNlZSwgaXQgYWZmZWN0cyB0aGUg
Y291bnRlciBvbmx5LCByaWdodD8gDQoNCnN0YS0+ZGVmbGluay5zdGF0dXNfc3RhdHMubXNkdV9m
YWlsZWRbdGlkXSsrOw0KDQo+IA0KPiBbLi4uXQ0KPiA+IEdlbmVyYXRlZCBieSBMTE0/IENhbiB5
b3UgcmV3b3JkIGNvbW1pdCBtZXNzYWdlIHlvdXJzZWxmPw0KPiANCj4gWWVzLCBzb3JyeSBmb3Ig
dGhlIG5vaXNlLiBFbmdsaXNoIGlzbid0IG15IGZpcnN0IGxhbmd1YWdlIHNvIEkgdXNlZCBhbg0K
PiBMTE0gdG8gcG9saXNoIHRoZSBjb21taXQgbG9nIGFuZCBpdCBjYW1lIG91dCB3YXkgdG9vIHZl
cmJvc2UuIEknbGwNCj4gcmV3cml0ZSBpdCBwbGFpbmx5IG15c2VsZiBpbiB2MiBhbmQgZHJvcCB0
aGUgcmVkdW5kYW50IEZpeGVzIHNlbnRlbmNlLg0KDQpOb3QgbWluZSBmaXJzdCBsYW5ndWFnZSBl
aXRoZXIuIEkgdGhpbmsgeW91IGNhbiB0ZWxsIExMTSB0byBleHBsYWluDQp3aHkgYXQgZmlyc3Qg
cGFyYWdyYXBoIG9mIGNvbW1pdCBtZXNzYWdlLg0KDQoNCg==
