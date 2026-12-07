Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610852;
	b=qA+fovWYFsxIBX0apdRD52kBAiFK0Q4yH/UkBcleXCRSrVgwq95SR9BCbrYLkVAfTXdp
	 IUncIatOEGlZYsauqeGVz6VG/FUdO/4K1g0r9D4ibBk0hVIc/QqOPgwmU6ezRpELPonte
	 7oy388W4q9+i59sOl7vjst4GR2FSbRdNu/EvBNO0h9d9Qe9gVYd7Rz7iVNs42kdE4a6Qz
	 /A6Yf9OCWL61G4Ft0U6GkvaDW2m0V/fjdKatrNvyr0X+t1wuhO1BC2P0Do8FR58nHnLFp
	 mMXRND3iPbH26FkvS3fxpp2bygbEAglsIqzmilUcZZM0cG2HyjxnAu22LBytO+U/AGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=vBzHKE2dHkpYa8tTP5/qCSlrjSNGRIjGfD3UPGCNkHc=;
	b=35jswry/QMzIIAMudfoe3dEUnWp0RyhQevOwmFfK94BoCYg6YwHif4kiL20zD/zWXhX/
	 1nHL73gb4XVX1hMVQnjt0x6j6asJd6/zWswAh9KG1GAKx9gEyeGjc/ivpx6zq1yYgPRjn
	 qNkDkJrdr/KH2DBDQBFf8BMkjyOtQdWE3BXsGSdGAacud4YVzfq6nGfzotEkBjU1sKmpo
	 ag2etcPTNQCTrpoQz49tDjKgtPFhRbXVBkbfdAwJk5q0MNomOhSDQ+1QyLybv6amxu6uZ
	 X/NudEmFyzoxdNJUpbt8dV9pMH03aEdZoLgHN+LEqUel97nFZzISTnXq5Na8ohJUCUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EEt5IkbA;
	arc=none smtp.remote-ip=209.85.160.200
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 186DA606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 186DA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EEt5IkbA
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536778a8137so55497641cf.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:34:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796610851; x=1797215651; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vBzHKE2dHkpYa8tTP5/qCSlrjSNGRIjGfD3UPGCNkHc=;
        b=EEt5IkbAZimFzx/jIdJaCEgXXJvZZ4xQYcm5IqTAPM0dIK/7aMCd7HN/WEoOp2FRT1
         wjfLbDTiH4F6R8sIjNUTPndy6Q2iieDp0tt300k9JhpOxSWR9pkSYD8WCdcHDT3vpD0c
         4REoT6xGfIhkMdwlf1cdbFZnQWhicepUcTJFvMuyhUeZoYQSbP2zgWp2rzhBa9ooFw9S
         cFdITPUPvZ6GhHqhTGPKGUH0OpE0/pdgbaHnIWITaZIlsjs3VcgtRiW+Kww9G4D72DcA
         iGdxAQv2LrFdigkdK0WES7mok/7BoiF2q0VdH7Xpiz0SBqDAOtwk3A4r6utPW0HJq8oy
         BZgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610851; x=1797215651;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vBzHKE2dHkpYa8tTP5/qCSlrjSNGRIjGfD3UPGCNkHc=;
        b=TiqgMlq7KEftOfSr4DjvwfGTeSWtoRkaMeADfYXwR0td8sk6camhc2Hqq9LOZTwr6j
         OUJPfAlK+uZQ9/Xaw3uWGShjebJXb953wwGRsHBY1dSMR/BHqmZ7wC3ssPW6ZeRb8hfE
         SGH3mFJxtJgfszjVK077iO8w3NeD1awCuABMut33YsRqKfS/0zs5MoykAutcn4B38sI2
         lLJGpAl/ZvTT/I1tM7JV4Nmi0AGr7eOqR8TAzefOfFoXt+fUXrGqmkhY4lXm1tE4t8Xo
         YJ33C14dVQHD2q1JoTv1UK+RA1BEpnE7EJz8VcnrLd6/EDCEHt03iKqYOGx2v7kl0wKL
         9cXw==
X-Forwarded-Encrypted: i=1; AL+hErHSOX345qEJmTPOgCJ45d1vWxVJpqwpdJDnTjbG6JgwGRk30h5kkKvxfhasPO8W7Be/mBfXvl9vjPuzyvM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WU+SoZ3QF8zWqsiq1WBmSZrk/KXUAyNXMT6LSQykZuK3mqLMA
	RhKwSC5upl9ismo29MESQRsdNNL7KlzuUgYNK/fDrFph4lZkZw8NyWrFw9H76uoIlj8s47EfC2i
	jw/fT1R28cw==
X-Received: from qvbev5.prod.google.com ([2002:a05:6214:a85:b0:91f:9071:a1ab])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:1aa4:b0:55d:3689:913
 with SMTP id d75a77b69052e-55e38f91bd0mr131425911cf.77.1796610850798; Sun, 06
 Dec 2026 18:34:10 -0800 (PST)
Date: Sun, 06 Dec 2026 21:34:10 -0500
In-Reply-To: <axBjnrzbdiNAjumX@devvm16445.scu0.facebook.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130174609.314114-1-sdf.kernel@gmail.com> <87bj75zanl.fsf@all.your.base.are.belong.to.us>
 <axBjnrzbdiNAjumX@devvm16445.scu0.facebook.com>
Message-ID: <willemb.e46ec01c2fea@google.com>
Subject: Re: [PATCH net-next v2 0/4] selftests: replace iperf with kperf and
 add RR
From: willemb@google.com
To: Stanislav Fomichev <sdf.kernel@gmail.com>, 
	"=?UTF-8?B?QmrDtnJuIFTDtnBlbA==?=" <bjorn@kernel.org>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@google.com, 
	kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch, 
	edumazet@kernel.org, shuah@kernel.org, sdf@fomichev.me, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes
Content-Transfer-Encoding: base64

U3RhbmlzbGF2IEZvbWljaGV2IHdyb3RlOg0KPiBPbiAxMi8wMSwgQmrDtnJuIFTDtnBlbCB3cm90
ZToNCj4gPiBTdGFuaXNsYXYgRm9taWNoZXYgPHNkZi5rZXJuZWxAZ21haWwuY29tPiB3cml0ZXM6
DQo+ID4NCj4gPiA+IEZyb206IFN0YW5pc2xhdiBGb21pY2hldiA8c2RmQGZvbWljaGV2Lm1lPg0K
PiA+ID4NCj4gPiA+IFJlY2VudGx5IGFkZGVkIGlwZXJmIHRocm91Z2hwdXQgcnVucyAoOTE4Njk2
LTkyNDE2NikgaGF2ZSBub3QgYmVlbiAgDQo+IHN0YWJsZToNCj4gPiA+DQo+ID4gPiAgIGt0YXAt
bWV0cmljLWpzb246ICANCj4geyJnb2FsIjoiaGlnaGVyIiwibmFtZSI6InRocm91Z2hwdXQiLCJ2
YWx1ZSI6OTkuNjA1MDgzMDUyMDEyNzl9DQo+ID4gPiAgIGt0YXAtbWV0cmljLWpzb246ICANCj4g
eyJnb2FsIjoiaGlnaGVyIiwibmFtZSI6InRocm91Z2hwdXQiLCJ2YWx1ZSI6OTAuNjU4MTY4NTE0
MzAwMDZ9DQo+ID4gPiAgIGt0YXAtbWV0cmljLWpzb246ICANCj4geyJnb2FsIjoiaGlnaGVyIiwi
bmFtZSI6InRocm91Z2hwdXQiLCJ2YWx1ZSI6OTIuMDI3OTU2MjE4NzIzNzl9DQo+ID4gPiAgIGt0
YXAtbWV0cmljLWpzb246ICANCj4geyJnb2FsIjoiaGlnaGVyIiwibmFtZSI6InRocm91Z2hwdXQi
LCJ2YWx1ZSI6OTguNzg4NjMzNjU3MTQ3NDd9DQo+ID4gPiAgIGt0YXAtbWV0cmljLWpzb246ICAN
Cj4geyJnb2FsIjoiaGlnaGVyIiwibmFtZSI6InRocm91Z2hwdXQiLCJ2YWx1ZSI6MTAzLjM4MTU3
MTk1ODA4NzQ4fQ0KPiA+ID4gICBrdGFwLW1ldHJpYy1qc29uOiAgDQo+IHsiZ29hbCI6ImhpZ2hl
ciIsIm5hbWUiOiJ0aHJvdWdocHV0IiwidmFsdWUiOjkzLjY0MTM3MjM5MDIxMTA2fQ0KPiA+ID4g
ICBrdGFwLW1ldHJpYy1qc29uOiAgDQo+IHsiZ29hbCI6ImhpZ2hlciIsIm5hbWUiOiJ0aHJvdWdo
cHV0IiwidmFsdWUiOjEwMS43MzU3ODAzNTQ2Mzc3M30NCj4gPiA+ICAga3RhcC1tZXRyaWMtanNv
bjogIA0KPiB7ImdvYWwiOiJoaWdoZXIiLCJuYW1lIjoidGhyb3VnaHB1dCIsInZhbHVlIjo3OC4x
NTMwNDIyMzA3NzQyMn0NCj4gPiA+ICAga3RhcC1tZXRyaWMtanNvbjogIA0KPiB7ImdvYWwiOiJo
aWdoZXIiLCJuYW1lIjoidGhyb3VnaHB1dCIsInZhbHVlIjoxMDMuNzk1MzY1ODc4MTgwNDN9DQo+
ID4gPiAgIGt0YXAtbWV0cmljLWpzb246ICANCj4geyJnb2FsIjoiaGlnaGVyIiwibmFtZSI6InRo
cm91Z2hwdXQiLCJ2YWx1ZSI6OTEuNDg4NDMwMTcyMzc2OTJ9DQo+ID4gPiAgIGt0YXAtbWV0cmlj
LWpzb246ICANCj4geyJnb2FsIjoiaGlnaGVyIiwibmFtZSI6InRocm91Z2hwdXQiLCJ2YWx1ZSI6
NzUuMjc4ODUxODc3MTgyNTl9DQo+ID4gPiAgIGt0YXAtbWV0cmljLWpzb246ICANCj4geyJnb2Fs
IjoiaGlnaGVyIiwibmFtZSI6InRocm91Z2hwdXQiLCJ2YWx1ZSI6MTAzLjUzMjMwMzMyMDU1MzV9
DQo+ID4gPiAgIGt0YXAtbWV0cmljLWpzb246ICANCj4geyJnb2FsIjoiaGlnaGVyIiwibmFtZSI6
InRocm91Z2hwdXQiLCJ2YWx1ZSI6OTIuMDQyODQ1OTk4MzI4MDV9DQo+ID4NCj4gPg0KPiA+IE5p
Y2UgZ2V0dGluZyBSUiBzdGF0cyBpbiEgQ3VyaW91czsgdGhlIGtwZXJmIGNvcHkgcnVucywgYXJl
IHRoZXkgYXMNCj4gPiBzdGFibGUgYXMgdGhlIGRldm1lbSBydW5zIG5vdz8NCj4gPg0KPiA+IEZv
ciB0aGUgc2VyaWVzOg0KPiA+IFJldmlld2VkLWJ5OiBCasO2cm4gVMO2cGVsIDxiam9ybkBrZXJu
ZWwub3JnPg0KDQo+IFRoYW5rcyBmb3IgdGhlIHJldmlldyEgRm9yIHRoZSBsYXN0IDMgcnVucyAo
OTM2NjQ4IDkzNjE2OSA5MzU2ODgpLA0KPiB0aGUgY29weSBydW5zIGxvb2sgbW9yZSBzdGFibGU6
DQoNCj4gIyAjIGt0YXAtbWV0cmljLWpzb246IHsiZ29hbCI6ImhpZ2hlciIsIm5hbWUiOiJ0aHJv
dWdocHV0IiwidmFsdWUiOjgzLjY2M30NCj4gIyAjIGt0YXAtbWV0cmljLWpzb246IHsiZ29hbCI6
ImhpZ2hlciIsIm5hbWUiOiJ0aHJvdWdocHV0IiwidmFsdWUiOjg0LjQzMn0NCj4gIyAjIGt0YXAt
bWV0cmljLWpzb246IHsiZ29hbCI6ImhpZ2hlciIsIm5hbWUiOiJ0aHJvdWdocHV0IiwidmFsdWUi
OjgzLjk2Nn0NCg0KPiBaZXJvY29weSBub3Qgc28gbXVjaDoNCj4gIyAjIGt0YXAtbWV0cmljLWpz
b246IHsiZ29hbCI6ImhpZ2hlciIsIm5hbWUiOiJ0aHJvdWdocHV0IiwidmFsdWUiOjY2LjYzM30N
Cj4gIyAjIGt0YXAtbWV0cmljLWpzb246IHsiZ29hbCI6ImhpZ2hlciIsIm5hbWUiOiJ0aHJvdWdo
cHV0IiwidmFsdWUiOjY2LjI5M30NCj4gIyAjIGt0YXAtbWV0cmljLWpzb246IHsiZ29hbCI6Imhp
Z2hlciIsIm5hbWUiOiJ0aHJvdWdocHV0IiwidmFsdWUiOjc4LjY2fQ0KDQo+IEFuZCB6ZXJvY29w
eSBiZWluZyBzbG93ZXIgdGhhbiB0aGUgY29weSBpcyBzb21ldGhpbmcgdGhhdCBuZWVkcyB0bw0K
PiBiZSBmaXhlZCBhbnl3YXkuIFplcm9jb3B5IG5lZWRzIGEga2VybmVsIGZpeA0KPiAoaHR0cHM6
Ly9naXRodWIuY29tL2ZhY2Vib29rZXhwZXJpbWVudGFsL2twZXJmL3B1bGwvNDYpIGFuZCBhIGhv
c3QNCj4gc2V0dXAgKHdoaWNoIEknbSBnb25uYSBmb2xsb3cgdXAgc2VwYXJhdGVseSkuDQoNCkkn
bSBhZnJhaWQgdGhpcyBoYXMgYSBjb25mbGljdCBvbiBjdXJyZW50IG5ldC1uZXh0LiBQbGVhc2Ug
cmViYXNlIGFuZA0KcmVzdWJtaXQuDQo=
