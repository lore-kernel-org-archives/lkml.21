Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263324;
	b=LQQf/IfCWSTJS0QFACz490vY8RCZACMFC81DSP/rHe6tsGJRR4doOtZx0FFvV1uOmdG4
	 BnPnR16NC1i5cpQ1Xqu8/04kOAkxY/A4X71TfYwFsX8kIhgQXJaO5ny4JLKs5DbkPyxKB
	 VUN1fAKzaLqglMphJlgw336aPDZ3VyrXPRVC+086oJTwRbjZ1erYnbFZpjt0eKU9RH5/Q
	 2u9veLwhce3PRiNz0yqaz3aYFbZnImyBoJ1Ru7bzw2AJQT1ctt7wIWCjL+JHR29Fbif/Q
	 gHvy0RX6YlN/A56w0A4DgV93RCuUEU7okimfqwXZUANmeFTNlVZBTjrc0r4LKttWjkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ga7dZCfpRo3n4FfcP6svaRD8YRp58cdgGrciAO2stvk=;
	b=wZi6uHtncOXZ9LG13/LZFiQNshmBOrw02OJWG6N14WQqX3QFCpbfDqK911G6luqJUIL6
	 NV1g6wUaWAc0FLPlZeZvxocCNc4RYCxlEGWbMkXgBKCnHygtw6sTuZOggnSjhqtnAZr/A
	 NvoQTteBQHjYFiSYBxU0rNH7Ydzc2BDKdAXWGBuKK7kB+XlFAkbsb3v852qkfK4PW5+jY
	 AzWNhekD6pwN2nVVU4TTcfBt7buN9OMZRG1mS/yvOnOi3SUnZ6Swjd91UE905Zgtzmvj7
	 nyyFYtyu7jTbX9JZ2pSw5wS+kExLU4emddHHT/NFJihepkYo69TfjZ/DqsBEjlh98RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WmwZMDGc;
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F59C606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F59C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WmwZMDGc
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53639e47be2so268662801cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 18:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796263322; x=1796868122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ga7dZCfpRo3n4FfcP6svaRD8YRp58cdgGrciAO2stvk=;
        b=WmwZMDGcImMgp9+YUCMoAptoOyTKYCGeCectgVC8ED1AIigXWgqo6KHcudKzs9ubt/
         oG9sDUVTXwrFrIxo8lci+QA4Ydm52wSbvyO6zXiwp5lBi6gD1IjxsnxTZ+zyZbu3D9c3
         s8b7q+vsbu09y8GsPFajR0ek/9re/h7RrFe4nf9E5VyuQsMXjJLsKi7dbj/fIR1ujWlL
         q4g1QABjJTjNWugKVpbqhTxEcjN+TYwm+qCTzF+1x08/CXK3KDVl8SsLj3Ych+/7fHem
         KRzB7yB/GwfGJ/LKFkBLfY2aJfdDS2rP56JPBkFXxz/LNiP0NB8hro4/CwwwGSdF6XJa
         Yv1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796263322; x=1796868122;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ga7dZCfpRo3n4FfcP6svaRD8YRp58cdgGrciAO2stvk=;
        b=pn6Et/jDzryI8l7oKAfFcSz+NuorU9zxqEjlTKxwpmLiMiU5VWAt35SetLwP3sKVPD
         QjodkuQ15FW0ulNGZzu0SvWSDUon5o+FNdmHC0RIMAOLuloVLXf8KqPz55KmyKlXcL3I
         0sD3CpTX01e5xfObPlOjvWTAIifOsyB3Vli0u4IC6Kq9dt92r+tAIkX/fxO6CgcDdKqt
         z76uR9NMYeaA5irXQaiEHcjK5BUUJ9CNCZ/UxFymXTcxe5Br0NdmejgoIsAsIbDSCg2A
         7Eg+4k2GaACJVpod8fBmhB0c6YLpYKoKWv5yFtmaMaopXBjcOIb09LaacxBxa4oeLv06
         Jm6A==
X-Forwarded-Encrypted: i=1; AL+hErFiFRCl+mIvVdIWUNpNY7vjqG6E1WWKcwXTWSEjKDgjX0cfF79v747Aj3JYdmj4VnoXwtmeDAbkA4kvaKQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vAlgqIa0gZKxWqFrxcxHdbqplW2llhTjDOBm4FFp6HV7PK5y0
	aCe80J3Bh2HLM/ieah+JyQ0RMIbkcXmhsV6LNj/NB9U3YwD7SmtMRs94HaTGBknmlAN5BEYFm/U
	RXM4lDniTxw==
X-Received: from qvno16.prod.google.com ([2002:a0c:fa90:0:b0:921:6cc:117c])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:5597:b0:535:70b5:806
 with SMTP id d75a77b69052e-55d76ace246mr818711691cf.62.1796263322284; Wed, 02
 Dec 2026 18:02:02 -0800 (PST)
Date: Wed, 02 Dec 2026 21:02:01 -0500
In-Reply-To: <20261124-bond_fail_over_mac-v1-1-9caee319331f@kylinos.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261124-bond_fail_over_mac-v1-1-9caee319331f@kylinos.cn>
Message-ID: <willemb.21a10875e7797@google.com>
Subject: Re: [PATCH net-next] bonding: roll back fail_over_mac if enslave fails
From: willemb@google.com
To: Hangbin Liu <hangbin.liu@linux.dev>, Jay Vosburgh <jv@jvosburgh.net>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Hangbin Liu <hangbin.liu@linux.dev>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes
Content-Transfer-Encoding: base64

SGFuZ2JpbiBMaXUgd3JvdGU6DQo+IEZyb206IEhhbmdiaW4gTGl1IDxsaXVoYW5nYmluQGt5bGlu
b3MuY24+DQoNCj4gYm9uZF9lbnNsYXZlKCkgY2FuIGNoYW5nZSBib25kLT5wYXJhbXMuZmFpbF9v
dmVyX21hYyBhcyBhIHNpZGUNCj4gZWZmZWN0OiB3aGVuIHRoZSBmaXJzdCBzbGF2ZSBjYW5ub3Qg
c2V0IGl0cyBvd24gTUFDIGFkZHJlc3MgYW5kIHRoZQ0KPiBib25kIGlzIGluIGFjdGl2ZS1iYWNr
dXAgbW9kZSwgZmFpbF9vdmVyX21hYyBpcyBmb3JjZWQgdG8gImFjdGl2ZSIgc28NCj4gYm9uZGlu
ZyBuZXZlciB3cml0ZXMgdGhlIHNsYXZlIE1BQy4gSWYgZW5zbGF2ZSBmYWlscyBsYXRlciwgdGhl
DQo+IGZvcmNlZCB2YWx1ZSBzdGF5cyBiZWhpbmQsIHNpbGVudGx5IGNoYW5naW5nIGEgdXNlci1j
b25maWd1cmVkDQo+IG9wdGlvbiBhZnRlciBhIGZhaWxlZCBvcGVyYXRpb24gYW5kIGFmZmVjdGlu
ZyBzdWJzZXF1ZW50IGZhaWxvdmVyDQo+IGJlaGF2aW91ci4NCg0KPiBTbmFwc2hvdCBmYWlsX292
ZXJfbWFjIG9uIGVudHJ5IGFuZCByZXN0b3JlIGl0IG9uIHRoZSBlcnJvciBwYXRoLg0KDQo+IFNp
Z25lZC1vZmYtYnk6IEhhbmdiaW4gTGl1IDxsaXVoYW5nYmluQGt5bGlub3MuY24+DQoNCiAgICAg
V2hlbiByZXNwaW5uaW5nLCBwbGVhc2UgZm9sZCB0aGUgZGlzY292ZXJ5IGNvbnRleHQgYW5kIHRo
ZSBXaXJlR3VhcmQgKyAgDQpYRFANCiAgICAgcmVwcm9kdWNlciBmcm9tIHlvdXIgcmVwbHkgdG8g
UGFvbG8gaW50byB0aGUgY29tbWl0IG1lc3NhZ2UgKHBlciBzaW5mbyksDQogICAgIGFuZCBjb25z
aWRlciBhZGRpbmc6DQoNCiAgICAgICBGaXhlczogMzkxNWMxZTg2MzRhICgiYm9uZGluZzogQWRk
ICJmb2xsb3ciIG9wdGlvbiB0byBmYWlsX292ZXJfbWFjIikNCg0KICAgICBBbHNvIGlmIHRhcmdl
dGluZyBuZXQtbmV4dC4NCg0KPiAtLS0NCj4gICBkcml2ZXJzL25ldC9ib25kaW5nL2JvbmRfbWFp
bi5jIHwgMiArKw0KPiAgIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKykNCg0KPiBkaWZm
IC0tZ2l0IGEvZHJpdmVycy9uZXQvYm9uZGluZy9ib25kX21haW4uYyAgDQo+IGIvZHJpdmVycy9u
ZXQvYm9uZGluZy9ib25kX21haW4uYw0KPiBpbmRleCA5MjQ5YTc5YTE2OGUuLjM4MTdjODJlODll
MiAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9uZXQvYm9uZGluZy9ib25kX21haW4uYw0KPiArKysg
Yi9kcml2ZXJzL25ldC9ib25kaW5nL2JvbmRfbWFpbi5jDQo+IEBAIC0xODkwLDYgKzE4OTAsNyBA
QCBpbnQgYm9uZF9lbnNsYXZlKHN0cnVjdCBuZXRfZGV2aWNlICpib25kX2RldiwgIA0KPiBzdHJ1
Y3QgbmV0X2RldmljZSAqc2xhdmVfZGV2LA0KPiAgIHsNCj4gICAJc3RydWN0IGJvbmRpbmcgKmJv
bmQgPSBuZXRkZXZfcHJpdihib25kX2Rldik7DQo+ICAgCWNvbnN0IHN0cnVjdCBuZXRfZGV2aWNl
X29wcyAqc2xhdmVfb3BzID0gc2xhdmVfZGV2LT5uZXRkZXZfb3BzOw0KPiArCWludCBvcmlnX2Zh
aWxfb3Zlcl9tYWMgPSBib25kLT5wYXJhbXMuZmFpbF9vdmVyX21hYzsNCj4gICAJc3RydWN0IHNs
YXZlICpuZXdfc2xhdmUgPSBOVUxMLCAqcHJldl9zbGF2ZTsNCj4gICAJc3RydWN0IHNvY2thZGRy
X3N0b3JhZ2Ugc3M7DQo+ICAgCWludCByZXMgPSAwLCBpOw0KPiBAQCAtMjQxMiw2ICsyNDEzLDcg
QEAgaW50IGJvbmRfZW5zbGF2ZShzdHJ1Y3QgbmV0X2RldmljZSAqYm9uZF9kZXYsICANCj4gc3Ry
dWN0IG5ldF9kZXZpY2UgKnNsYXZlX2RldiwNCj4gICAJa29iamVjdF9wdXQoJm5ld19zbGF2ZS0+
a29iaik7DQoNCj4gICBlcnJfdW5kb19mbGFnczoNCj4gKwlib25kLT5wYXJhbXMuZmFpbF9vdmVy
X21hYyA9IG9yaWdfZmFpbF9vdmVyX21hYzsNCg0KICAgICBTaW5jZSBjb21taXRzIDRkYzVhNDBi
M2JjOSAoImJvbmRpbmc6IGFubm90YXRlIGRhdGEtcmFjZXMgaW4gc3lzZnMgYW5kDQogICAgIHBy
b2NmcyIpIGFuZCAzMTdjZWZkY2FhY2MgKCJib25kaW5nOiBubyBsb25nZXIgcmVseSBvbiBSVE5M
IGluDQogICAgIGJvbmRfZmlsbF9pbmZvKCkiKSwgYm9uZC0+cGFyYW1zLmZhaWxfb3Zlcl9tYWMg
aXMgcmVhZCB3aXRob3V0IFJUTkwgdmlhDQogICAgIFJFQURfT05DRSgpIGluIGJvbmRpbmdfc2hv
d19mYWlsX292ZXJfbWFjKCkgKGJvbmRfc3lzZnMuYzoyNjgpLA0KICAgICBib25kX2luZm9fc2hv
d19tYXN0ZXIoKSAoYm9uZF9wcm9jZnMuYzo3MSksIGFuZCBib25kX2ZpbGxfaW5mbygpDQogICAg
IChib25kX25ldGxpbmsuYzo4MDQpLCBwYWlyZWQgd2l0aCBXUklURV9PTkNFKCkgaW4NCiAgICAg
Ym9uZF9vcHRpb25fZmFpbF9vdmVyX21hY19zZXQoKSAoYm9uZF9vcHRpb25zLmM6MTU4NykuDQoN
CiAgICAgRG9pbmcgYW4gdW5hbm5vdGF0ZWQgcGxhaW4gc3RvcmUgaGVyZSDigJQgdW5jb25kaXRp
b25hbGx5IG9uIGV2ZXJ5IGZhaWxlZA0KICAgICBib25kX2Vuc2xhdmUoKSwgZXZlbiB3aGVuIGZh
aWxfb3Zlcl9tYWMgZGlkIG5vdCBjaGFuZ2Ug4oCUIGludHJvZHVjZXMgYQ0KICAgICBLQ1NBTiBk
YXRhIHJhY2UgYWdhaW5zdCB0aG9zZSBsb2NrbGVzcyByZWFkZXJzLiBHdWFyZCB0aGUgcmVzdG9y
ZSBhbmQNCiAgICAgdXNlIFdSSVRFX09OQ0UoKToNCg0KICAgICAgICAgaWYgKGJvbmQtPnBhcmFt
cy5mYWlsX292ZXJfbWFjICE9IG9yaWdfZmFpbF9vdmVyX21hYykNCiAgICAgICAgICAgICBXUklU
RV9PTkNFKGJvbmQtPnBhcmFtcy5mYWlsX292ZXJfbWFjLCBvcmlnX2ZhaWxfb3Zlcl9tYWMpOw0K
DQogICAgIChUaGUgcHJlLWV4aXN0aW5nIGBib25kLT5wYXJhbXMuZmFpbF9vdmVyX21hYyA9IEJP
TkRfRk9NX0FDVElWRTtgIHN0b3JlDQogICAgIGVhcmxpZXIgaW4gYm9uZF9lbnNsYXZlKCkgYXQg
bGluZSAyMDE4IGlzIGFsc28gbWlzc2luZyBXUklURV9PTkNFKCkgYW5kDQogICAgIGlzIHdvcnRo
IGFubm90YXRpbmcgaW4gdGhlIHNhbWUgcGF0Y2guKQ0KDQo+ICAgCS8qIEVuc2xhdmUgb2YgZmly
c3Qgc2xhdmUgaGFzIGZhaWxlZCBhbmQgd2UgbmVlZCB0byBmaXggbWFzdGVyJ3MgbWFjICovDQo+
ICAgCWlmICghYm9uZF9oYXNfc2xhdmVzKGJvbmQpKSB7DQo+ICAgCQlpZiAoZXRoZXJfYWRkcl9l
cXVhbF82NGJpdHMoYm9uZF9kZXYtPmRldl9hZGRyLA0KDQo+IC0tLQ0KPiBiYXNlLWNvbW1pdDog
OTU0NWJmNTI5M2RmYjgzMTM4ZmFlYzAxM2Y3Y2U0MTg0MjE4ZjMwNA0KPiBjaGFuZ2UtaWQ6IDIw
MjYxMTI0LWJvbmRfZmFpbF9vdmVyX21hYy1lNzk1Mjc5N2U4MGINCg0KPiBCZXN0IHJlZ2FyZHMs
DQo+IC0tDQo+IEhhbmdiaW4gTGl1IDxsaXVoYW5nYmluQGt5bGlub3MuY24+DQoNCg0KDQo=
