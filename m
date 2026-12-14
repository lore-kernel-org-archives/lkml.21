Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211268;
	b=cjFOKqFnhGA26fOPuRdg9tADBeE6/OvZ3yjy8ParvhDva3O+KrA5xql+H4mbbU9CWSCP
	 iDaMXKgzwrEvNPGISUs7EkS9yifF9Pz6XQEc8FlJr1Ir7J1uNe5afiGluSYBWfd0+V90p
	 pm4nU/tWOrni7M7UvLkBYXlqmln8RLHrKyTM2P64Cf7W9O+IfqGbDe+2/6dO287cAmN+s
	 pBIDFjHdwEXM7STxdo5m/YfLgvtPZxYzS5dmjQ9WMdbexI8PDVlIbl4hkrad3eLhAwUWU
	 ImjGYcs6QJ/F10EfpudlSExYpx0/F97cADwImniIqhwjzM3mJykFugQA3CHS2zIaI8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UGKKZxxlPqemyZZwNRI9DJ0ELrZ2SxN542p1LRqUHi0=;
	b=Vg03U7uXPx60jAK7J00Djon1hNF6y9e2q9L60Q1/NwznIEVgsppgfPo1xoA5Q09QyH8f
	 nx7EYwf/BgjI9ClI6rPs9YQNZpmhHYEglTvVBHFWb0g1YAGXttzlOshXZf6CalLEXUPT9
	 4F/qRxxVs/KRFnsoX8x54H8Nx+BqnnXweTw+7IC5PrsdB2tk/1oK/eM+TrBnnzquR3DEp
	 R8WLVLltNVcem1GtTSwvxRStFaWueDtvgq5y8HsBhAv58alYKwqRPDAnT9RaAgaC15T3b
	 hL4MYzAJhJ5jdcRqHbgJRX1ZdHPMmG47faJI9TRbGf8Qww32BbKsF3ugxTIfIY8ZF3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpL4MgIZ;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E25606A331
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38E25606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpL4MgIZ
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b2f59de176so2037225b3a.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797211267; x=1797816067; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UGKKZxxlPqemyZZwNRI9DJ0ELrZ2SxN542p1LRqUHi0=;
        b=tpL4MgIZgOSZprpTNknLgYntCIWb2kdhrSQB+01lxJcbI4t2/e6jHu2YBn+8yoneMy
         K3NneA6Dgz8hcg6IOiOkqeNLO6+5hMWPtaTAzxyALm1V/vHA08VEeDfQTuP+bP2OYeLt
         ouUM+sELnD2qCztIj3s1LPKNbFLWxS7CLk6+WVXwqVP4lVpRuI7Mlqw5LZMTYfJ894Qc
         PjMPvZ1ul3DL+PZsDHBI3SUITDyDi/jKf6Jy3j8Yr4dpcuQvqqiiJ7WMRq4S7lBGvrKf
         eil2q7lrC3BZCSjBH/xcbwctmf8QVHw+ZqgaMvnSIlcRqlRp4NIIDOr2OKpigKtOeuj8
         ncNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211267; x=1797816067;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UGKKZxxlPqemyZZwNRI9DJ0ELrZ2SxN542p1LRqUHi0=;
        b=EPaBHSxTPH3J4I29IK50Zt5KMxa1eKjt5m8iykXYKf+vWJrWoYSrknPnVkjBhk7d9Y
         GftFLdiKgckgs1mbpsgZVvQsUd/xFKhRQFhX03zkaScKIkUcMPfvoy6tShUcXR779rxG
         5a2ZX4S6TbMXCOwt4Z8YgHL9ig9tfOOiYCTJ16dte+rcXpJ8zfO/pDv0LfVVwU7+NJT8
         ykCpGDSEVgc7n8F5+Z8NPE/5J/XRcKuYMsPnVPkYW53gya6eexGimiVnCq3fI0TQN1tw
         OjvxjxZfRhCckGbVWMNts4yD/IqyupoPTmicCh61hUSifpoC9BoAzWcTVHmvp6gSlZph
         bgSA==
X-Forwarded-Encrypted: i=1; AL+hErGJK19fx5oCTS0l80RsgZBwS8Pz9l4KyLRX0Ad5aD2WO4kbVAW9QuPsO6Sb59ottqOnQj3GYfNJxM62TOI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPP1QZSoamvbmn1qENAqTwyN10kEDRMqKz4MLhpjTpbXcKLSfx
	caTmu+ecNCp8vKBB9YpdQNCevYpbISEs7fjuAtd06gLJPlLoKzZOREuM
X-Gm-Gg: AZFdTZcwCTUD0xOErxFcaLOY3a/lg/9FdH59+V7OixehojW+SJJNV9WAdYcxvuxqRsL
	cJJL29lSb7KfQuV6fKQIyCHgANgX7X+6Ek22gYSOiPvRQ++XLYwrKlPtfqdQ5oxlthwenj+XRLn
	FA+vH6oGOsgj9GNiGa8gvslYgm8NuyULiQXke1TgxIVDUT+yfOiRChiP4CfGet9Zi1UP5vCE4aM
	q2GuLYJS/dLdg3Nz3774FHAR8REPio2gO4P171hsF2eGOuHzVI7O9azKrK19jpFupqUDqEGWNih
	FH/E9X7Agag/dyoI5cuCtJ2uXlzRt93MKnM3xQlYS+frpy0CBbH+9pj2et8pZD1kDRR4hEuvTxH
	0nn025AXEZ0/yJgHyuHKYR3cTqBvO/7riRavgHIvLcEw+rl5AroKc0uVPJPJfLCXzbpxN9bOrnW
	0GNpN6Sza8rlsoCkHzsfhr6TI8mnR8ib7vrOseC9t756BBJ5GF3zhRkv3Z0vwE5XNFnIdQXhupz
	EWKV6DZAiycGuvMzPjp64rbvQoWZXZe4R3PrwWGkRdPWUFFyOhxA24XxszvK9ZwyjKra2/VrklA
	Rnt3SirWOf3RuSOzYx0jz0cyB+7CCEwfPNXVTaNJkhuq3Yy1EUagXRBYUDpYxTBv7ZMdyQNzNhp
	AvfBUwUmVElOK+vC9oC1QnyAekVfhPrwF9HA=
X-Received: by 2002:a17:90a:1542:b0:3b8:90a5:9005 with SMTP id 98e67ed59e1d1-3b8e9fdd213mr3191902a91.15.1797211267443;
        Sun, 13 Dec 2026 17:21:07 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4535d066sm2060593b3a.37.2026.12.13.17.21.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 17:21:07 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Pengyu Luo <mitltlatltl@gmail.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [PATCH v3 0/2] usb: typec: ucsi: gaokun: Report HPD low when leaving DP
Date: Mon, 14 Dec 2026 09:59:48 +0900
Message-ID: <179720998844.513.1797595033302301904.gaokun-hpd-v3@gmail.com>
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

V2hlbiB0aGUgR2Fva3VuIEVDIHJlcG9ydHMgYSBtdXggY2hhbmdlIHRvZ2V0aGVyIHdpdGggSFBE
IGxvdywKdGhlIGRyaXZlciBjYW4gbG9zZSB0aGUgRGlzcGxheVBvcnQgU1ZJRCBiZWZvcmUgbm90
aWZ5aW5nIHRoZSBIUEQKYnJpZGdlLiBUaGlzIHNlcmllcyBjb3ZlcnMgdHdvIHdheXMgdGhhdCBj
YW4gaGFwcGVuIGFmdGVyIEhQRCBoaWdoLgoKUGF0Y2ggMSBrZWVwcyB0aGUgcGh5c2ljYWwgZGV0
YWNoIGZpeCBmcm9tIHYyIFsxXS4gT24gYSBIdWF3ZWkKTWF0ZUJvb2sgRSBHbywgdW5wbHVnZ2lu
ZyB0aGUgVVNCLUMgZW5kIGxlZnQgYSBzdGFsZSBkaXNwbGF5IHVudGlsCnRoZSBkcml2ZXIgYWxz
byBmb3J3YXJkZWQgSFBEIGxvdyBmb3IgYSBkZXRhY2hlZCBwb3J0IHdpdGggbm8gbXV4LgpUaGlz
IHBhdGNoIGNhbiBiZSB0YWtlbiBvbiBpdHMgb3duLgoKUGF0Y2ggMiBhZGRyZXNzZXMgdGhlIFVT
Qi1vbmx5IGNhc2UgcmFpc2VkIGluIHRoZSBTYXNoaWtvIHJldmlldwpbMl0uIEkgcmVwcm9kdWNl
ZCB0aGUgbWlzc2luZyBsb3cgYnkgcmVwbGF5aW5nIHBvcnQgdXBkYXRlcyB3aXRoCmEgbW9jayBi
cmlkZ2UuIEkgZGlkIG5vdCBvYnNlcnZlIHRoYXQgdHJhbnNpdGlvbiBvbiBoYXJkd2FyZS4KClN3
aXRjaGluZyB0aGUgTEcgbW9uaXRvcidzIGlucHV0LCB0dXJuaW5nIGl0IG9mZiBhbmQgb24sIGFu
ZAp1bnBsdWdnaW5nIHRoZSBEUCBlbmQgd2l0aCBVU0ItQyBzdGlsbCBhdHRhY2hlZCBhbGwgbGVm
dCB0aGUgbW9zdApyZWNlbnQgbXV4IHNlbGVjdGlvbiBhdCBEUC4gT2YgMjEgcmlnaHQtcG9ydCB1
cGRhdGVzLCB0aGUgb25seQpVU0Itb25seSByZXBvcnQgcHJlY2VkZWQgdGhlIGZpcnN0IERQIGNv
bm5lY3Rpb24uIFRoZSB0ZXN0IGtlcm5lbAppbmNsdWRlZCBwYXRjaCAxLCBpbnN0cnVtZW50YXRp
b24gYW5kIGEgc2VwYXJhdGUgb3JpZW50YXRpb24gY2hhbmdlLgoKQ2hhbmdlcyBzaW5jZSB2Mgot
IEtlZXAgcGF0Y2ggMSB1bmNoYW5nZWQgYW5kIGFkZCB0aGUgVVNCLW9ubHkgY2FzZSBzZXBhcmF0
ZWx5LgotIExpbWl0IHRoZSBuZXcgcGF0aCB0byBleHBsaWNpdCBIUEQgbG93IHdpdGggYSB2YWxp
ZCBDQyBvcmllbnRhdGlvbi4KLSBTdXBwcmVzcyBhIGZvbGxvdy11cCBEUCBsb3cgZm9yIHRoZSBz
YW1lIGRpc2Nvbm5lY3QuCgpUaGUgc2VwYXJhdGUgb3JpZW50YXRpb24gcGF0Y2ggaXMgb3V0c2lk
ZSB0aGlzIHNlcmllcy4KT3BlbkFJIENvZGV4IGFzc2lzdGVkIHdpdGggY29kZSwgdGVzdGluZywg
bG9nIGFuYWx5c2lzIGFuZCB3cml0aW5nLgoKWzFdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xp
bnV4LXVzYi8yMDI2MTIxMzA4NTMyMS4xNjM2LTEtZ2V0ZmV1c0BnbWFpbC5jb20vClsyXSBNZXNz
YWdlLUlEOiA8c2FzaGlrby1vdXRib3gtMjY2NjY1QGtlcm5lbC5vcmc+CgpMZWUgWW91bmdqb29u
ICgyKToKICB1c2I6IHR5cGVjOiB1Y3NpOiBnYW9rdW46IEZvcndhcmQgSFBEIGxvdyBvbiBwaHlz
aWNhbCBkZXRhY2gKICB1c2I6IHR5cGVjOiB1Y3NpOiBnYW9rdW46IEZvcndhcmQgSFBEIGxvdyBv
biBhIHN3aXRjaCB0byBVU0Igb25seQoKIGRyaXZlcnMvdXNiL3R5cGVjL3Vjc2kvdWNzaV9odWF3
ZWlfZ2Fva3VuLmMgfCAzNyArKysrKysrKysrKysrKysrKy0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAz
MSBpbnNlcnRpb25zKCspLCA2IGRlbGV0aW9ucygtKQoKCmJhc2UtY29tbWl0OiAwN2MyNTA0M2Iy
MzM4MzRlZTBjNDA3ZjQxODc1MTYxZjRmZWExYmI2Cg==
