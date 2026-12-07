Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.70.160.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609623;
	b=a4CMZwPtdp+a1By5gZnZ0KyP40CRa8c/B0Cuv6SuG324IHkiNCraCoW4e0KCfPZDuGzQ
	 dAufYkHmIU5MpwbTh3YLZLofems8Ec1ZCw/YBWQ9tnpzmd6UeVuUAY6G1dQmbMk9SjJdg
	 lO5K6CHl2eRFaFC5mymOPQAlwmf/XxeQIyDD8UrxLAHMvDtmWlwvNt4I8CUJ9frKegd3R
	 48ShGRkxrzGvv8AfmJ8aj642osqOEINPLDOZwUW1WBCimZyIlkGGEc0mG1irWqKzYA00J
	 NVeEyuLoS/3Npeaa28qUSicrHBRoyb0685s6tFDrZSQmlvdWyK6pbT98oXLkMcenPHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609623;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-originating-ip:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=q2P9AMIjHPWGh+8VL8CyR6JWu31WXwBxgGqzn3ePpUU=;
	b=gtR4FXcG3G5q7Thhfy3xp5eBQger2MbBscBXgVkDwi1/CaywL3krFIN0tqImrfl+8aPj
	 5mmxCgrMDOdUGLzr9QStQA48WGZLAok6wLqQXutoZMDuQormFHT6blqQfkfCCK/5yhDrt
	 xIQwSPV107ob7Em4BVdxssO5V96Z/REmuCOu97NT4wE1Hz4nV38fE6jg1drkqLN/TSkT6
	 q7uJ6n0aMZq7grvgcQgO8jUv1CrqcAHdrKJNcHFFdLKC2R+LC/ZzNmLuKc0kt1u2d7WXP
	 MCeN2ppVbfLzPyXwGNB5ycnwL9kmtxdO9IalArLuAcclpPry5XtrYIGdLKtFCUyODwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=honor.com;
	spf=pass smtp.mailfrom=honor.com;
	dkim=pass header.d=honor.com header.i=@honor.com header.a=rsa-sha256 header.s=dkim header.b=Wy6hekke;
	arc=none smtp.remote-ip=81.70.160.142
Received: from mta21.hihonor.com (mta21.hihonor.com [81.70.160.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4408606A31F;
	Mon,  7 Dec 2026 02:13:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4408606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=honor.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=honor.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=honor.com header.i=@honor.com header.a=rsa-sha256 header.s=dkim header.b=Wy6hekke
dkim-signature: v=1; a=rsa-sha256; d=honor.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=To:From;
	bh=q2P9AMIjHPWGh+8VL8CyR6JWu31WXwBxgGqzn3ePpUU=;
	b=Wy6hekkefYBftuAK0BKWZZWR58PU3wY8k2viUKfgHM7AxyJ3vffg/U706CtBjhxk7UZ0vxzpw
	ZSW9DBCc+6ylfk+z01dXuZp1DTjzDgVdGz5nxymPKJxAJyZSUQJ2QeklB/QpcrMHimATsNLR+sC
	+zzFemefn+cF0tazw6hVsJA=
Received: from TW004-1.hihonor.com (unknown [10.77.232.85])
	by mta21.hihonor.com (SkyGuard) with ESMTPS id 4jjQcr6V4GzYky8H;
	Mon,  7 Dec 2026 10:13:32 +0800 (CST)
Received: from TA009-1.hihonor.com (10.77.226.44) by TW004-1.hihonor.com
 (10.77.232.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 10:13:32 +0800
Received: from TA012-1.hihonor.com (10.77.199.132) by TA009-1.hihonor.com
 (10.77.226.44) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 10:13:32 +0800
Received: from TA012-1.hihonor.com ([fe80::6668:8cd2:ec5c:99b2]) by
 TA012-1.hihonor.com ([fe80::6668:8cd2:ec5c:99b2%13]) with mapi id
 15.02.2562.056; Mon, 7 Dec 2026 10:13:17 +0800
From: wangzicheng <wangzicheng@honor.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Barry Song <baohua@kernel.org>
CC: Chuanhua Han <hanchuanhua802@gmail.com>, Suren Baghdasaryan
	<surenb@google.com>, Andrew Morton <akpm@linux-foundation.org>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>, wangtao <tao.wangtao@honor.com>,
	zhangji <zhangji1@honor.com>, Yu Zhao <yuzhao@google.com>, Kalesh Singh
	<kaleshsingh@google.com>, Kairui Song <kasong@tencent.com>, Qi Zheng
	<qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen
	<axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu
	<weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, Baolin Wang
	<baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>,
	"liam@infradead.org" <liam@infradead.org>, Vlastimil Babka
	<vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko
	<mhocko@suse.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn
	<jannh@google.com>, Johannes Weiner <hannes@cmpxchg.org>, Jonathan Corbet
	<corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
	<rdunlap@infradead.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>, Matthew Wilcox <willy@infradead.org>, "Hugh
 Dickins" <hughd@google.com>, Ridong Chen <ridong.chen@linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [RFC PATCH 0/5] mm/mglru: walk page tables under per-VMA locks
Thread-Topic: [RFC PATCH 0/5] mm/mglru: walk page tables under per-VMA locks
Thread-Index: AQHdgZWnkrFypkKwhES1I9mC3vhG07dMLgsAgAABS4CAAAq9gIAEn+Pg
Date: Mon, 7 Dec 2026 02:13:17 +0000
Message-ID: <26d793bdfa414d7880d43b0ff22ed482@honor.com>
References: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
 <20261204103856.71027-1-wangzicheng@honor.com>
 <CAGsJ_4xbvgmZ-prxJh7ejnPw1CuCpEMNE6FBD6_DV4DJyMRWng@mail.gmail.com>
 <axKhUdzhlqgs4DNY@gremlin>
In-Reply-To: <axKhUdzhlqgs4DNY@gremlin>
Accept-Language: en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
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

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogb3duZXItbGludXgtbW1A
a3ZhY2sub3JnIDxvd25lci1saW51eC1tbUBrdmFjay5vcmc+IE9uIEJlaGFsZg0KPiBPZiBMb3Jl
bnpvIFN0b2FrZXMgKEFSTSkNCj4gU2VudDogRnJpZGF5LCBEZWNlbWJlciA0LCAyMDI2IDc6MjIg
UE0NCj4gVG86IEJhcnJ5IFNvbmcgPGJhb2h1YUBrZXJuZWwub3JnPg0KPiBDYzogd2FuZ3ppY2hl
bmcgPHdhbmd6aWNoZW5nQGhvbm9yLmNvbT47IENodWFuaHVhIEhhbg0KPiA8aGFuY2h1YW5odWE4
MDJAZ21haWwuY29tPjsgU3VyZW4gQmFnaGRhc2FyeWFuDQo+IDxzdXJlbmJAZ29vZ2xlLmNvbT47
IEFuZHJldyBNb3J0b24gPGFrcG1AbGludXgtZm91bmRhdGlvbi5vcmc+Ow0KPiBsaW51eC1tbUBr
dmFjay5vcmc7IHdhbmd0YW8gPHRhby53YW5ndGFvQGhvbm9yLmNvbT47IHpoYW5namkNCj4gPHpo
YW5namkxQGhvbm9yLmNvbT47IFl1IFpoYW8gPHl1emhhb0Bnb29nbGUuY29tPjsgS2FsZXNoIFNp
bmdoDQo+IDxrYWxlc2hzaW5naEBnb29nbGUuY29tPjsgS2FpcnVpIFNvbmcgPGthc29uZ0B0ZW5j
ZW50LmNvbT47IFFpIFpoZW5nDQo+IDxxaS56aGVuZ0BsaW51eC5kZXY+OyBTaGFrZWVsIEJ1dHQg
PHNoYWtlZWwuYnV0dEBsaW51eC5kZXY+OyBBeGVsDQo+IFJhc211c3NlbiA8YXhlbHJhc211c3Nl
bkBnb29nbGUuY29tPjsgWXVhbmNodSBYaWUNCj4gPHl1YW5jaHVAZ29vZ2xlLmNvbT47IFdlaSBY
dSA8d2VpeHVnY0Bnb29nbGUuY29tPjsgQmFvcXVhbiBIZQ0KPiA8YmFvcXVhbi5oZUBsaW51eC5k
ZXY+OyBCYW9saW4gV2FuZyA8YmFvbGluLndhbmdAbGludXguYWxpYmFiYS5jb20+Ow0KPiBEYXZp
ZCBIaWxkZW5icmFuZCA8ZGF2aWRAa2VybmVsLm9yZz47IGxpYW1AaW5mcmFkZWFkLm9yZzsgVmxh
c3RpbWlsIEJhYmthDQo+IDx2YmFia2FAa2VybmVsLm9yZz47IE1pa2UgUmFwb3BvcnQgPHJwcHRA
a2VybmVsLm9yZz47IE1pY2hhbCBIb2Nrbw0KPiA8bWhvY2tvQHN1c2UuY29tPjsgUGVkcm8gRmFs
Y2F0byA8cGZhbGNhdG9Ac3VzZS5kZT47IEphbm4gSG9ybg0KPiA8amFubmhAZ29vZ2xlLmNvbT47
IEpvaGFubmVzIFdlaW5lciA8aGFubmVzQGNtcHhjaGcub3JnPjsgSm9uYXRoYW4NCj4gQ29yYmV0
IDxjb3JiZXRAbHduLm5ldD47IFNodWFoIEtoYW4gPHNraGFuQGxpbnV4Zm91bmRhdGlvbi5vcmc+
Ow0KPiBSYW5keSBEdW5sYXAgPHJkdW5sYXBAaW5mcmFkZWFkLm9yZz47IGxpbnV4LWRvY0B2Z2Vy
Lmtlcm5lbC5vcmc7DQo+IE1hdHRoZXcgV2lsY294IDx3aWxseUBpbmZyYWRlYWQub3JnPjsgSHVn
aCBEaWNraW5zIDxodWdoZEBnb29nbGUuY29tPjsNCj4gUmlkb25nIENoZW4gPHJpZG9uZy5jaGVu
QGxpbnV4LmRldj47IGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmcNCj4gU3ViamVjdDogUmU6
IFtSRkMgUEFUQ0ggMC81XSBtbS9tZ2xydTogd2FsayBwYWdlIHRhYmxlcyB1bmRlciBwZXItVk1B
DQo+IGxvY2tzDQo+IA0KPiBPbiBGcmksIERlYyAwNCwgMjAyNiBhdCAwNjo0MzozM1BNICswODAw
LCBCYXJyeSBTb25nIHdyb3RlOg0KPiA+IE9uIEZyaSwgRGVjIDQsIDIwMjYgYXQgNjozOeKAr1BN
IFppY2hlbmcgV2FuZyA8d2FuZ3ppY2hlbmdAaG9ub3IuY29tPg0KPiB3cm90ZToNCj4gPiA+DQo+
ID4gPiBIaSBTdXJlbiwgQ2h1YW5odWEsIExvcmVuem8sDQo+ID4gPg0KPiA+ID4gV2UgaGl0IHRo
ZSBzYW1lIHN0YWxscyAoMTQwLTI1MG1zIG1tYXAvbXVubWFwL21wcm90ZWN0IHdhaXRzIG9uDQo+
ID4gPiBTdXJmYWNlRmxpbmdlciBhbmQgTGF1bmNoZXIpIGFuZCBoYXZlIGEgbWVhc3VyZW1lbnQg
dGhhdCBtYXkgYmUNCj4gPiA+IHJlbGV2YW50IHRvIHRoZSB0cnlfbG9ja19uZXh0X3ZtYSgpIGRp
cmVjdGlvbi4NCj4gPiA+DQo+ID4gPiBJbiAzIGRvZ2Zvb2QgdXNlciB0cmFjZXMgd2UgcGlja2Vk
IGZvciB0aGlzIHByb2JsZW0sIGVhY2ggd2l0aCBqYW5reQ0KPiA+ID4gZnJhbWVzIG92ZXIgNTAw
bXMsIGEgZGlyZWN0IHJlY2xhaW0gdGFzayBkb2luZyB0aGUgYWdpbmcgd2FsayBob2xkcw0KPiA+
ID4gbW1hcF9sb2NrIGZvciAxNDAtMjUwbXMuIE92ZXIgOTklIG9mIHRoYXQgaG9sZCBpcyBzcGVu
dCBydW5uYWJsZSwNCj4gPiA+IHdhaXRpbmcgdG8gYmUgc2NoZWR1bGVkOyB0aGUgYWdpbmcgd2Fs
ayBpdHNlbGYgcnVucyBmb3IgbGVzcyB0aGFuIDFtcy4NCj4gPiA+IEVhY2ggdHJhY2UgaGFzIHRo
b3VzYW5kcyBvZiBkaXJlY3QgcmVjbGFpbSBldmVudHMgaW5zaWRlIHRoZSBqYW5rIHdpbmRvdy4N
Cj4gPiA+DQo+ID4gPiBBIGZpbmVyIGxvY2sgbmFycm93cyB3aG8gd2FpdHMsIGJ1dCBub3QgaG93
IGxvbmcuIFRoZSB3YWxrZXIgcnVucyB3aXRoDQo+ID4gPiBwcmVlbXB0aW9uIGVuYWJsZWQgd2hp
bGUgaG9sZGluZyB0aGUgbG9jaywgc28gYSByb3VuZCBjYW4gYmUgcHJlZW1wdGVkDQo+ID4gPiBt
aWQtd2F5IGFuZCB0aGUgbG9jayBpcyB0aGVuIGhlbGQgZm9yIHRoZSB3aG9sZSBzY2hlZHVsaW5n
IGRlbGF5Lg0KPiA+ID4NCj4gPiA+IFNpbmNlIHRoZSBhZ2luZyB3YWxrIGl0c2VsZiBpcyBhbHJl
YWR5IGZhc3QgKDwxbXMpLCBjb3VsZCB3ZSBzaW1wbHkNCj4gPiA+IGRpc2FibGUgcHJlZW1wdGlv
biBkdXJpbmcgdGhlIHdhbGsncyBsb2NrLWhvbGQgd2luZG93IGluc3RlYWQgb2YNCj4gPiA+IGNo
YW5naW5nIHRoZSBsb2NrPyBXZSBhcmUgdGVzdGluZyBhIH42MC1saW5lIHByb3RvdHlwZSAobm8g
bmV3IGxvY2sgb3INCj4gQVBJKQ0KPiA+ID4gYW5kIHdpbGwgc2VuZCB0aGUgcGF0Y2ggYW5kIGRh
dGEgc2VwYXJhdGVseeKAlG1haW5seSB3b25kZXJpbmcgd2hldGhlcg0KPiA+ID4geW91IHdvdWxk
IHByZWZlciBib3VuZGluZyB0aGF0IG5vbi1wcmVlbXB0aWJsZSB3aW5kb3cgYXQgUFVEIG9yDQo+
IFBNRA0KPiA+ID4gZ3JhbnVsYXJpdHkuDQo+ID4NCj4gPiBIaSBaaWNoZW5nLA0KPiA+DQo+ID4g
RGlzYWJsaW5nIHByZWVtcHRpb24gZm9yIDEgbXMgaXMgdW5saWtlbHkgdG8gZmx5IHVwc3RyZWFt
LCBhcw0KPiA+IHRoYXQncyBzaW1wbHkgdG9vIGxvbmcuIE5vdyBpbWFnaW5lIDIwMCB0aHJlYWRz
IGRvaW5nIGRpcmVjdA0KPiA+IHJlY2xhaW0sIGVhY2ggaW4gYSBkaWZmZXJlbnQgbWVtY2cuIFRo
YXQgY291bGQgcmVzdWx0IGluIGENCj4gPiBjdW11bGF0aXZlIHByZWVtcHRpb24tZGlzYWJsZWQg
dGltZSBvZiAyMDAgbXMuDQo+IA0KDQpGYWlyIHBvaW50LiBGb3IgdGhlIHJlY29yZCwgb3VyIG1l
YXN1cmVkIHdpbmRvdyBpcyBhdCBtb3N0IDMwMHVzLCBvZnRlbg0KdGVucyBvZiB1cywgd2hpY2gg
aXMgc3RpbGwgdG9vIGxvbmcuIEknbGwgZHJvcCBpdC4gVGhhbmtzIGZvciB0aGUgcG9pbnRlci4N
Cg0KPiBZdXAgOikgSW4gZ2VuZXJhbCB3ZSBkb24ndCBkaXNhYmxlIHByZWVtcHRpb24gdW5sZXNz
IHdlIGhhdmUgdG8sIGFuZCBpbg0KPiBnZW5lcmFsDQo+IEkgdGhpbmsgd2hlbiB5b3UgbG9vayB0
byBhIHNvbHV0aW9uIGxpa2UgdGhpcyBpdCdzIHR5cGljYWxseSBpbmRpY2F0aXZlIHRoYXQgdGhl
DQo+IGFic3RyYWN0aW9uIGxldmVsIG9mIHRoZSBwcm9wb3NlZCBmaXggaXMgd3JvbmcsIGkuZS4g
eW91J3JlIGFza2luZyB0aGUgd3JvbmcNCj4gcXVlc3Rpb24gOikNCj4gDQo+IElPVyB0aGlzIHN1
Z2dlc3RzIHRoYXQgaG9sZGluZyB0aGUgVk1BIGxvY2sgaXMgdGhlIHJpZ2h0IHNvbHV0aW9uLg0K
PiANCj4gU2luY2UgKGFzIEkgZ2F0aGVyKSBTdXJlbiBpcyBsb29raW5nIHRvIHByb3ZpZGUgdHJ5
X2xvY2tfbmV4dF92bWEoKSBhbmQNCj4gdXBkYXRlDQo+IHRoZSBCUEYgY29kZSB0byByZWZsZWN0
IHRoaXMgKFN1cmVuIC0gbGV0IG1lIGtub3cgaWYgdGhpcyBpcyBhY2N1cmF0ZSksIEkNCj4gc3Vn
Z2VzdCB5b3Ugd2FpdCBmb3IgdGhpcyB3b3JrLg0KDQpXaWxsIGRvLiBXZSBoYXZlIHByb2R1Y3Rp
b24gdHJhY2VzIG9mIHRoaXMgc2NlbmFyaW8gYW5kIGFyZSBoYXBweSB0byBzaGFyZQ0KdGhlIG51
bWJlcnMgb25jZSB0cnlfbG9ja19uZXh0X3ZtYSgpIGlzIHRlc3RhYmxlLg0KDQpUaGFua3MsDQpa
aWNoZW5nDQo+IA0KPiBBbm90aGVyIHBvaW50IHRvIGJlIGNhdXRpb3VzIG9mIGhlcmUgaXMgdGhh
dCBhIHB1cmUtVk1BIGxvY2sgd2FsayBvZiBWTUFzIGlzDQo+IHZlcnkgZmlkZGx5IC0geW91IGNv
bnRyb2wgbm90aGluZyBhYm91dCB3aGF0IHRoZSBfb3RoZXJfIFZNQXMgYXJlIGRvaW5nDQo+IGku
ZS4gaGF2ZSBubyBzdGFiaWxpdHkgb24gdGhhdCwgc28geW91IG1heSBvYnNlcnZlIHVuZXhwZWN0
ZWQgdGhpbmdzIGluIGENCj4gdHJhdmVyc2FsLg0KPiANCj4gU3VyZW4gaGFzIHdyaXR0ZW4gYSBs
b3QgYWJvdXQgdGhpcyBpbnRvIHRoZSBWTUEgbG9jayB3b3JrIGFyb3VuZA0KPiAvcHJvYy8kcGlk
L21hcHMNCj4gKGluIGJvdGggY29tbWVudHMgYW5kIGNvbW1pdCBtc2dzIGFuZCB3aGF0IGlzIGFz
c2VydGVkIGluIHNlbGYgdGVzdHMpIHNvIEkNCj4gc3VnZ2VzdCBoYXZpbmcgYSBsb29rIGF0IHRo
YXQgY29kZSBpbiB0aGUgbWVhbnRpbWUgdG8gYXNzZXNzIHdoYXQgd291bGQNCj4gbmVlZCB0bw0K
PiBiZSB0YWtlbiBpbnRvIGFjY291bnQgaW4gdGhpcyBhcHByb2FjaC4NCj4gDQo+IC0tDQo+IENo
ZWVycywgTG9yZW56bw0KDQo=
