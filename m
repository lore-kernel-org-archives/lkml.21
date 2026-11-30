Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050237;
	b=a4Hj9VCADGMV9QgmJkZE9tfNhjOmsrN9JcAOgPRWXSDc5nyaYJjPOs7pB6wuwAaT/6D3
	 9Od1vO4T7CJ2N9libOmpeAu4iRY3v2YL62+UH/oJDxuKvY1Z0SIlNC44FDeO4LZ5kUlR4
	 548WMPykHUBUwWwQ/JdlJkFO6am4RFI43wyl5QGMW8HykHqFWo9pfP4jLyRoKcB4siv4t
	 nDhdiJESvtozDBfLW7+GZ1eRp9tE1mxCvyhTZiGjhkaepHe7FAnEaYydAMIynqRe2UpPd
	 U9zOIANn/dD994i4d06EMr2mqXj6leotlG/hdJ+wUWEnV1z7cmQRh0m3qZkyHgxBBrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=tBFoLlL7AJU2mUdy++fYnEQNEkhIIK4Qa9a8vhe1QOs=;
	b=rTougGFOvslEtCtrFNuykuFxBUGMISCCf2Svgsk1tE2uO1QeMZNkKEQ6f4873FXO8Tqp
	 6B1DZJpf/IbUaGRMLka1W6gAE9+OSd1O59FOtLxDK1yejbzpq1M5FSAUWMeEDkN81I2Bh
	 5vP4potCAmreAGywWqYicOIidi9aGrCRrEqpg0nwP9R6udeeAfGVw+uz9IhKjWMSl6Km4
	 3gT3/JMAh2xJlKHkbw9DL+8fJ5jUu3LYPH0ui1p0KwKoi7e2wIpUTgZrGSeKfH++8busW
	 /lIOk/xbyRjG78jb0qBw4OCRIQrVLE6X1xnyKP5dMkiz+kQrTABe+wh76wUQiHoQiGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e2v77DWA;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF5B606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DF5B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e2v77DWA
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9308eafb465so2024320885a.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796050236; x=1796655036; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tBFoLlL7AJU2mUdy++fYnEQNEkhIIK4Qa9a8vhe1QOs=;
        b=e2v77DWAMXwIrqg1REWoSvTK3yI5hWOJPeeRd2rZm0/9T8JiDMTZZ/oflGalmji7uK
         Da6Zwn3gOHrE/CHbaYBlFz/iVdDQJNwlSotzh+Xhnr8r12N3ADRYRUtMwfm+QKBdmJN4
         neZmjRFIu+TFPrMqo/pTbTuTBN9pOBIfz/HDelJ0k2wkNtDuxP8ojI3sx/PyZ/mF3fwr
         2kcl7ENBXmbGrxW67v3tVjj3DK9/cczLMRAFMplVJKymA1U44CvU8k9uiPcfGo22sol0
         FlVuKY9OlU94Q2aTpK1a2GFEp2OlNVa7RCmJQSrnyQAybvA6rzGYW311TYhgZgFg6TIX
         UwxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050236; x=1796655036;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tBFoLlL7AJU2mUdy++fYnEQNEkhIIK4Qa9a8vhe1QOs=;
        b=XwOActwDJV4D42jG3wM5/7XmxjwOjZLrrqGnw9SxldcQ47T+0uX3HIp2Dz6BIJ90sW
         FXLDsuPPh87oOU8FXaFG7yHhx6reD+gUIu0dZJ8C8fRdBzRB5ziUtiKxRiwoRCwAScMr
         Sazm/4Y4yE2jG/iDA+iqQrM8uZ6zG21l8d4zMQVDiEacyoUbXNup0OnzHEs0UqjcLwvF
         KCkhhm05+4+cqhBImZSVFuQXMW/mg4hdx4Z8/b9OCuoA+ilBS+pPvmg1JSYowb9uNgTX
         I1iSBFfflQ5izbqUYngkCs/+7750NCW9JSoYZIZvGPtdJHv+1JB+3dPptKKBqQhTG5/W
         u3iA==
X-Forwarded-Encrypted: i=1; AL+hErFgAG4a7was23FhIAyZzQ9A2i3Djv8V8cLhO88+m/LfZfZ2+WrzWO8I7mft0ek99RlZBZpzxK2chbTlI0I=@vger.kernel.org
X-Gm-Message-State: APuU4Z86AlpbzY4YbTjevuCDEUr652AfyR8B4VpJC/Jd3BnwmdcClWZ6
	j7DNox1fsRDdDD/X0Gz9jow6f/s4YHFmmDcYSSsvHszlS4LZp2CpUUez+wqWIrjNacWqkMPiI85
	8TDDoVijiRg==
X-Received: from qkoe8.prod.google.com ([2002:a05:620a:12a8:b0:946:279:8863])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:a094:b0:94a:8bf:19b2
 with SMTP id af79cd13be357-94a08bf1c6dmr2537095885a.31.1796050235649; Mon, 30
 Nov 2026 06:50:35 -0800 (PST)
Date: Mon, 30 Nov 2026 09:50:34 -0500
In-Reply-To: <179545031306.3135.11482802242328622537@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261122160907.200727-4-krzysztof.kozlowski@oss.qualcomm.com> <179545031306.3135.11482802242328622537@kernel.org>
Message-ID: <willemb.3ade2fe24e53d@google.com>
Subject: Re: [PATCH net-next 2/2] dt-bindings: net: dsa: Flag unexpected
 ethernet ports
From: willemb@google.com
To: netdev-bot+sashiko@kernel.org, krzysztof.kozlowski@oss.qualcomm.com
Cc: hauke@hauke-m.de, andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, matthias.bgg@gmail.com, 
	angelogioacchino.delregno@collabora.com, woojung.huh@microchip.com, 
	UNGLinuxDriver@microchip.com, jensemil.schulzostergaard@microchip.com, 
	ansuelsmth@gmail.com, arinc.unal@arinc9.com, Landen.Chao@mediatek.com, 
	dqfext@gmail.com, sean.wang@mediatek.com, daniel@makrotopia.org, 
	marex@denx.de, john@phrozen.org, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes
Content-Transfer-Encoding: base64

bmV0ZGV2LWJvdCtzYXNoaWtvQCB3cm90ZToNCj4gVGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1
dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgMSBwb3RlbnRpYWwNCj4gaXNzdWUocykgdG8g
Y29uc2lkZXIuDQoNCj4gQ3JpdGljYWw6IDAgwrcgSGlnaDogMSDCtyBNZWRpdW06IDAgwrcgTG93
OiAwDQoNCj4gSWYgeW91IGJlbGlldmUgbm9uZSBvZiB0aGUgaXNzdWVzIGFyZSBsZWdpdGltYXRl
LCBwbGVhc2UgcmVwbHkgdG8gZWFjaA0KPiBpc3N1ZSBvZiBNZWRpdW0gc2V2ZXJpdHkgb3IgaGln
aGVyIGFuZCBleHBsYWluIHdoeSB0aGUgQUkgaXMgd3JvbmcuDQo+IElmIGFueSBvZiB0aGVtIGFy
ZSBsZWdpdGltYXRlIGFuZCB5b3UgcGxhbiB0byByZXNwaW4sIHBsZWFzZSBsZXQgcGF0Y2h3b3Jr
DQo+IGtub3cgYnkgaW5jbHVkaW5nICJwdy1ib3Q6IGNyIiBhcyBhIHNlcGFyYXRlIGxpbmUgYXQg
dGhlIGVuZCBvZiB5b3VyIHJlcGx5DQo+IChvbmUgc3VjaCByZXBseSBwZXIgc2VyaWVzIGlzIGVu
b3VnaCkuDQoNCj4gLSBbSGlnaF0gVGhlIGZpeCBpcyBpbmNvbXBsZXRlIGJlY2F1c2UgaXQgc2tp
cHMgYSBzaWJsaW5nIERTQSBiaW5kaW5nDQo+ICAgIHRoYXQgaGFzIHRoZSBleGFjdCBkZWZlY3Qg
ZGVzY3JpYmVkIGluIHRoZSBjb21taXQgbWVzc2FnZS4NCg0KPiAtLQ0KDQo+IGR0LWJpbmRpbmdz
OiBuZXQ6IGRzYTogRmxhZyB1bmV4cGVjdGVkIGV0aGVybmV0IHBvcnRzDQoNCj4gU2V2ZXJhbCBE
U0EgYmluZGluZ3MgcmVmZXJlbmNlIGRzYS55YW1sIHBvcnRzLCB1c2UgImFkZGl0aW9uYWxQcm9w
ZXJ0aWVzOg0KPiB0cnVlIiwgYW5kIGxpbWl0IHRoZWlyIHBvcnQgbm9kZSBwYXR0ZXJuIHRvIGEg
c3Vic2V0IG9mIHVuaXQgYWRkcmVzc2VzLg0KPiBCZWNhdXNlIG9mIHRoYXQsIHBvcnQgbm9kZXMg
d2l0aCBhbnkgb3RoZXIgdW5pdCBhZGRyZXNzIHBhc3MgdmFsaWRhdGlvbg0KPiB3aXRob3V0IGEg
d2FybmluZy4gVGhlIHBhdGNoIGRyb3BzIHRoZSB1bml0IGFkZHJlc3MgZnJvbSB0aGUgcGF0dGVy
biBhbmQNCj4gbGltaXRzIHRoZSBwb3J0IHJlZyB2YWx1ZSB3aXRoIGEgbWF4aW11bSBpbnN0ZWFk
Lg0KDQo+IFsgLi4uIF0NCg0KPiA+IGRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2RldmljZXRy
ZWUvYmluZGluZ3MvbmV0L2RzYS9xY2E4ay55YW1sICANCj4gYi9Eb2N1bWVudGF0aW9uL2Rldmlj
ZXRyZWUvYmluZGluZ3MvbmV0L2RzYS9xY2E4ay55YW1sDQo+ID4gaW5kZXggMTY3Mzk4YWIyNTNh
YS4uMzg0MGIzMzZiZGI5MyAxMDA2NDQNCj4gPiAtLS0gYS9Eb2N1bWVudGF0aW9uL2RldmljZXRy
ZWUvYmluZGluZ3MvbmV0L2RzYS9xY2E4ay55YW1sDQo+ID4gKysrIGIvRG9jdW1lbnRhdGlvbi9k
ZXZpY2V0cmVlL2JpbmRpbmdzL25ldC9kc2EvcWNhOGsueWFtbA0KPiA+IEBAIC03NSwxMyArNzUs
MTUgQEAgcGF0dGVyblByb3BlcnRpZXM6DQo+ID4gICAgICB0eXBlOiBvYmplY3QNCj4gPiAgICAg
IGFkZGl0aW9uYWxQcm9wZXJ0aWVzOiB0cnVlDQo+ID4gICAgICBwYXR0ZXJuUHJvcGVydGllczoN
Cj4gPiAtICAgICAgIl4oZXRoZXJuZXQtKT9wb3J0QFswLTZdJCI6DQo+ID4gKyAgICAgICJeKGV0
aGVybmV0LSk/cG9ydEAiOg0KPiA+ICAgICAgICAgIHR5cGU6IG9iamVjdA0KPiA+ICAgICAgICAg
IGRlc2NyaXB0aW9uOiBFdGhlcm5ldCBzd2l0Y2ggcG9ydHMNCj4gPg0KPiA+ICAgICAgICAgICRy
ZWY6IGRzYS1wb3J0LnlhbWwjDQo+ID4NCj4gPiAgICAgICAgICBwcm9wZXJ0aWVzOg0KPiA+ICsg
ICAgICAgICAgcmVnOg0KPiA+ICsgICAgICAgICAgICBtYXhpbXVtOiA2DQoNCj4gW1NldmVyaXR5
OiBIaWdoXQ0KPiBXYXMgcmVuZXNhcyxyem4xLWE1cHN3LnlhbWwgbGVmdCBvdXQgb2YgdGhpcyBj
b252ZXJzaW9uIG9uIHB1cnBvc2U/IEl0DQo+IGxvb2tzIGxpa2UgaXQgaGFzIHRoZSBzYW1lIHBy
b2JsZW0gdGhlIGNvbW1pdCBtZXNzYWdlIGRlc2NyaWJlcy4gSXQNCj4gcmVmZXJlbmNlcyBkc2Eu
eWFtbCBwb3J0cywgaXRzIGV0aGVybmV0LXBvcnRzIG5vZGUgdXNlcw0KPiBhZGRpdGlvbmFsUHJv
cGVydGllczogdHJ1ZSwgYW5kIGl0cyBwb3J0IHBhdHRlcm4gc3RpbGwgbGltaXRzIHRoZSB1bml0
DQo+IGFkZHJlc3M6DQoNCj4gRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL25ldC9k
c2EvcmVuZXNhcyxyem4xLWE1cHN3LnlhbWw6DQoNCj4gYWxsT2Y6DQo+ICAgIC0gJHJlZjogZHNh
LnlhbWwjLyRkZWZzL2V0aGVybmV0LXBvcnRzDQo+IC4uLg0KPiAgICBldGhlcm5ldC1wb3J0czoN
Cj4gICAgICB0eXBlOiBvYmplY3QNCj4gICAgICBhZGRpdGlvbmFsUHJvcGVydGllczogdHJ1ZQ0K
PiAgICAgIHBhdHRlcm5Qcm9wZXJ0aWVzOg0KPiAgICAgICAgIl4oZXRoZXJuZXQtKT9wb3J0QFsw
LTRdJCI6DQoNCj4gVW5kZXIgYSByZW5lc2FzLHJ6bjEtYTVwc3cgc3dpdGNoLCBhIG5vZGUgc3Vj
aCBhcyBwb3J0QDUgb3IgcG9ydEA3IGRvZXMNCj4gbm90IG1hdGNoIHRoaXMgcGF0dGVybi4gSXQg
ZG9lcyBtYXRjaCB0aGUgZ2VuZXJpYw0KPiAiXihldGhlcm5ldC0pP3BvcnRAWzAtOWEtZl0rJCIg
cGF0dGVybiBpbiBkc2EueWFtbCwgc28gb25seSB0aGUgZ2VuZXJpYw0KPiBkc2EtcG9ydC55YW1s
IGNoZWNrcyBhcHBseSBhbmQgaXQgcGFzc2VzIHZhbGlkYXRpb24uIFRoaXMgaGFyZHdhcmUgb25s
eQ0KPiBoYXMgcG9ydHMgMC00ICg0IHBvcnRzIHBsdXMgMSBDUFUgcG9ydCkuDQoNCj4gV291bGQg
dGhlIHNhbWUgY2hhbmdlIHVzZWQgaGVyZSBmb3IgcWNhOGsueWFtbCB3b3JrIGZvciB0aGF0IGZp
bGUgdG9vLA0KPiBpLmUuICJeKGV0aGVybmV0LSk/cG9ydEAiIHBsdXMgcmVnOiBtYXhpbXVtOiA0
Pw0KDQo+IG54cCxuZXRjLXN3aXRjaC55YW1sIGhhcyBhIHdlYWtlciBmb3JtIG9mIHRoZSBzYW1l
IGdhcDoNCg0KPiAgICBldGhlcm5ldC1wb3J0czoNCj4gICAgICB0eXBlOiBvYmplY3QNCj4gICAg
ICBwYXR0ZXJuUHJvcGVydGllczoNCj4gICAgICAgICJeZXRoZXJuZXQtcG9ydEBbMC05YS1mXSQi
Og0KPiAgICAgICAgICB0eXBlOiBvYmplY3QNCj4gICAgICAgICAgJHJlZjogZHNhLXBvcnQueWFt
bCMNCg0KPiBBIG5vZGUgbmFtZWQgcG9ydEAxIChubyBldGhlcm5ldC0gcHJlZml4KSBvciBldGhl
cm5ldC1wb3J0QDEwIGRvZXMgbm90DQo+IG1hdGNoIHRoaXMgcGF0dGVybi4gSW5zdGVhZCBpdCBt
YXRjaGVzIHRoZQ0KPiAnXihldGhlcm5ldC0pP3BvcnRAWzAtOWEtZl0rJCcgcGF0dGVybiBpbiBl
dGhlcm5ldC1zd2l0Y2gueWFtbCwgd2hpY2ggaXMNCj4gcmVhY2hlZCB0aHJvdWdoICRyZWY6IGRz
YS55YW1sIyBhbmQgb25seSBhcHBsaWVzIHR5cGU6IG9iamVjdC4NCg0KPiBTdWNoIGEgbm9kZSBz
a2lwcyB0aGUgTkVUQyBwb3J0IHNjaGVtYSwgaW5jbHVkaW5nIGRzYS1wb3J0LnlhbWwgYW5kIGl0
cw0KPiB1bmV2YWx1YXRlZFByb3BlcnRpZXM6IGZhbHNlLCBhbmQgcGFzc2VzIHdpdGhvdXQgYSB3
YXJuaW5nLg0KDQo+IFNob3VsZCB0aGlzIHBhdGNoIGNvdmVyIG54cCxuZXRjLXN3aXRjaC55YW1s
IGFzIHdlbGw/DQoNCkNvdWxkIHlvdSBhbnN3ZXIgdGhpcyBzYXNoaWtvIHF1ZXN0aW9uPw0K
