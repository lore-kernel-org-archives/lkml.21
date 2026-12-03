Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261654;
	b=kdND+5xE2UqkzoqjgJ7RCwR1C1NKzn12+zL4xMn6lK6nLefI8OrSid+0bcTgRN8zejxn
	 NRl7Wu/eTZ8kOjKnGBOZ8y6b7eHuysTzLb/qSrUesp5pl4cKV0nOK02o/+L0T3ALxhIty
	 lxx4etDupViVNH6LAtwSfeQg0uF7doPEPVB60hhpwuX0FMcLnobC1a01llXRwYwTuIOC/
	 /l3cgi+p04YdUWOoi+NaqZismdYcgPUmlk0eXQhUwuEJRrJjPlzGCml9S/F5UbgGHJ7jw
	 aSXbTRdD4KhmPCLnDC4ZXVoInBuAWdPb2W3xDDQwI13wrETbdFuHRHxckFAS7sGywvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261654;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=nnTCHt15veS+s0HKj4CWObkitYGSNyDZac7kd+ixkaA=;
	b=AxdGHdHTt0YSeae3Qe4CFFm+JwkrUXW9BGqN+OsqmkLQkSVomEycYewFzX+uCii52B+b
	 lj3IofywgeilitR59QP9oqA8Fn9TbmZ6CG3sUk5VlIvA7QeBBQSmQBhCWo4U/tUeefMrV
	 ebP9udCCGttcZ6a7ilnxRywqd3t/IW+QGNYEFjLwebfqZIalwCBh7P3oRrzNHDamnHHZF
	 NvAkfWrICfqhfuF2ARuW9uL8JM50f7PsDpa0QrNs7L0nWP2adxKzifHzglS3fEGCoRulI
	 lG95NT3lcJrAyQGJZDgHEstOdsl4E8FjS/u3SZmpG1fmbatowbxMKrsoR3diOxsgqyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=gCU9tSuj;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12620606A322;
	Thu,  3 Dec 2026 01:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12620606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=gCU9tSuj
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B31XKboC1511148, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796261600; bh=nnTCHt15veS+s0HKj4CWObkitYGSNyDZac7kd+ixkaA=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=gCU9tSujj+bbq3iUqW9Q12lZ2EAJMnnz35mgjC6LhYcXQpP1omWrhNRPbdOWR90Kj
	 kvlD0vv1/byRtfsGW2WCiw9zGTFHyp76XrxjogoHGgbkrq/BLh1OkosD6Pe/3bz3Dr
	 WcirX1Stw6npALAuQfeJFNgIHrkunO+8P2H0c5Dq+aOZRzFL+zrf3M9pP9STjJ+Zpl
	 SDHoKNeeHnz7YqejWS7KYzNb/vAaxW0o5hNInCY6hAz4XKKN8fch+s62vtL8hSSF4a
	 Uw9rYg4S+fx/qD55dD8WKb0Yw0txJFRILs6T8c0nYpefmVLpynvRsbbFvj6dr6cKjW
	 z7zahSEblM25Q==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B31XKboC1511148
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 09:33:20 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 09:33:21 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Thu, 3 Dec 2026 09:33:21 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: "martin@rfdeck.de" <martin@rfdeck.de>, Luka Gejak <luka.gejak@linux.dev>
CC: Ahmet Zeren <niko3x@proton.me>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>, Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH RFT rtw-next v3 2/2] wifi: rtw88: honour the retry count
 and NO_ACK of injected frames
Thread-Topic: [PATCH RFT rtw-next v3 2/2] wifi: rtw88: honour the retry count
 and NO_ACK of injected frames
Thread-Index: AQHdgQpyp+vNrmSlLU+aI2zc0McbPLdHKv6AgACZb4CAAAs4AIAANQmAgAAcxYCAARrBAIAAW3qAgAAXVACAANq+IA==
Date: Thu, 3 Dec 2026 01:33:21 +0000
Message-ID: <52345f86b4e14594af9ff37d11c748da@realtek.com>
References: <20261130-b4-rtw88-inject-v3-0-d79a5bd7f7b5@proton.me>
 <20261130-b4-rtw88-inject-v3-2-d79a5bd7f7b5@proton.me>
 <179610495596.388673.17226481768635307690.rtw88-v3-reply-2@linux.dev>
 <d7YfQC1QaUx2bBXEMuyjSm5n_nXLotvsVgnM3lEOntwQX5NWu3ud6RuyfWXkNkCwl1c8d0Pf0KLSAhoi4hOEI5EK5viJT2-D6fjEV_CGh20=@proton.me>
 <179614018754.510251.407796548731926771.rtw88-v3-patch-2-ccx@linux.dev>
 <20261201200157.Horde.pys6lNB6v7JanBQ-2MHPLkc@mail.your-server.de>
 <-RKOZlishhO6gG57mhaFLSgPTjmn_0O7YttBfVOiUO97-bH5BXEztFwPYHGXXhJsSEMaPomUhd00yt_5eO2IRgkd0ama4DWb5dNo8DiW2oc=@proton.me>
 <179621860550.102138.11851901145907170904.rtw88-v3-monitor-followup@linux.dev>
 <20261202200421.Horde.qgST9rORkW577-FQM0YuRZU@mail.your-server.de>
 <20261202212750.Horde.Y9AXbHEnXePXJuB4_DIASOE@mail.your-server.de>
In-Reply-To: <20261202212750.Horde.Y9AXbHEnXePXJuB4_DIASOE@mail.your-server.de>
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

bWFydGluQHJmZGVjay5kZSA8bWFydGluQHJmZGVjay5kZT4gd3JvdGU6DQo+IG1hcnRpbkByZmRl
Y2suZGUgd3JvdGU6DQo+ID4gcnR3X2lwc19wd3JfdXAoKSBkb2VzIGNhbGwgcnR3X3NldF9jaGFu
bmVsKCkgYWZ0ZXIgcnR3X2NvcmVfc3RhcnQoKSwgc28NCj4gPiBkb2luZyB0aGUgc2FtZSBpbiBy
dHdfb3BzX3N0YXJ0KCkgbG9va3MgbGlrZSB0aGUgc2ltcGxlc3QgZml4LiBJJ2xsIHRyeQ0KPiA+
IHRoYXQgb24gYm90aCBhZGFwdGVycyBhbmQgcmVwb3J0IGJhY2suDQo+IA0KPiBUaGF0IGZpeGVz
IGl0LiBXaXRoIG9ubHkgdGhpcyBjaGFuZ2UgaW4gcnR3ODhfY29yZSAoc3RvY2sgNy4wLjAtNDMN
Cj4gb3RoZXJ3aXNlKToNCj4gDQo+ICAgICAgICAgbXV0ZXhfbG9jaygmcnR3ZGV2LT5tdXRleCk7
DQo+ICAgICAgICAgcmV0ID0gcnR3X2NvcmVfc3RhcnQocnR3ZGV2KTsNCj4gKyAgICAgICBpZiAo
IXJldCAmJiBody0+Y29uZi5jaGFuZGVmLmNoYW4pDQo+ICsgICAgICAgICAgICAgICBydHdfc2V0
X2NoYW5uZWwocnR3ZGV2KTsNCj4gICAgICAgICBtdXRleF91bmxvY2soJnJ0d2Rldi0+bXV0ZXgp
Ow0KPiANCj4gdGhlIHNlY29uZCBzZXR1cCBvbiB0aGUgc2FtZSBmcmVxdWVuY3kgbm93IHdvcmtz
IG9uIGJvdGggYWRhcHRlcnM6DQo+IHRoZSBSVEw4ODE0QVUgcmVjZWl2ZXMgKDExMjUgYmVhY29u
cyBpbiAzMCBzLCAwIHdpdGhvdXQgdGhlIGNoYW5nZSkNCj4gYW5kIGJvdGggaW5qZWN0IGFnYWlu
ICg1MCBvZiA1MCBmcmFtZXMgYXQgdGhlIHJlY2VpdmVyLCAwIGJlZm9yZSkuIEENCj4gc2Vjb25k
IHNldHVwIG9uIDUyMDAgYmVoYXZlcyB0aGUgc2FtZS4gVGhlIGRydl9jb25maWcgbWFza3MgYXJl
DQo+IHVuY2hhbmdlZCwgc3RpbGwgd2l0aG91dCAweDQwIGFmdGVyIHRoZSBzZWNvbmQgc3RhcnQs
IHNvIHRoZSBmaXgNCj4gY29tZXMgZnJvbSB0aGUgY2FsbCBpbiBydHdfb3BzX3N0YXJ0KCkuIFRo
ZSBSRkUgcGlubXV4LCBSRUdfQ0NLX0NIRUNLDQo+IGFuZCBSRUdfTEVEX0NGRyB2YWx1ZXMgYWZ0
ZXIgdGhlIHNlY29uZCBzZXR1cCBub3cgbWF0Y2ggdGhlIGZpcnN0LiBObw0KPiB3YXJuaW5ncyBp
biBkbWVzZy4NCj4gDQo+IFBpbmctS2UsIHdvdWxkIHlvdSB0YWtlIGEgcGF0Y2ggbGlrZSB0aGlz
IGZvciBydHc4OCwgb3Igd291bGQgeW91DQo+IHJhdGhlciBoYW5kbGUgaXQgaW4gbWFjODAyMTEn
cyBpZWVlODAyMTFfaHdfY29uZl9pbml0KCk/IEkgY2FuIHNlbmQNCj4gaXQgYXMgYSBwcm9wZXIg
cGF0Y2ggaWYgdGhhdCBoZWxwcy4NCg0KV2lsbCBpdCBiZSBzaW1pbGFyIHRvIG5vIGNoYW5jdHgg
Y2FzZSBvZiBydHc4OSBjb21taXQgYmVsb3c/DQoNCmUwN2M5YWY3YmJjOCAoIndpZmk6IHJ0dzg5
OiByZXN0b3JlIGNoYW5uZWwgd2hlbiBsZWF2aW5nIGlkbGUgb24gbm9uLWNoYW5jdHggZGV2aWNl
cyIpDQoNCg0KDQoNCg0K
