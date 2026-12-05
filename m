Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481895;
	b=Kz7cvmYbtnbWXzEpATSgQENthKju0IR7C8SxzzWaRT8RpeLSHZumccZHJ/VTD/CcxM+S
	 YKPaflLS7FrdNOEuzS5p3UOc49Mo4dqUtHpNrqAqZLmEdFb0a191LR2ZhJUiQpy7PvGx7
	 H50hD9HLJpPbzj9kNqvKRM8KyOsQJKoKjTZROU5wcdheLonhoCMhLVW0aqIDlYzAI9Hbx
	 BK7kkI86o6IPTNdc/WSxaITj9TwXWP4NkfM8WxM4589KDkTmqIIisrKZ4skf7LVR5zP+c
	 jVd565PF71yXZ8XAUPNV2rLC0t5RoTCUiRDmR4guelwGQSLDqG25vLwCl6b5lcpW3Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Message-ID:Subject:Content-Transfer-Encoding:
	 MIME-Version:Content-Type;
	bh=FZM1JyAvakOovFOEzsddUPu1uDrKV9iuR0adPvt6S2M=;
	b=34K8RHWKDvLiqKVUWkku+EtCMq3JvoUXE8hYG9WDcXRXjnKtmJVPToOnurt4TuiciYIV
	 2nOVQDXtSqNAjk1bRRENmLFUCHln8rWgPzc8pc4xREMJc/YoWw4mg1YhThBnLOxpqkoqS
	 a3BEqBGai+2dzyTIvZcipH00DGEFyI+l0k6gvzF0mHo5eh57et0CRbv15AfLEbWspWsUm
	 Kydf90VGbX/SPLRlj8RSw2v9EFc6pvhKkKaQAeKPpZ8JbGWP89CmMGUKnhEPodPUlZOUE
	 V9gOw/qFclJvrhgRVwmV9D1PM/zHKjapLYcboCnjR9taBIkLmghiSnvJ0ql3Kidattw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lnp4XVSs;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A854B606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 14:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A854B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lnp4XVSs
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso177383b3a.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 06:44:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796481894; x=1797086694; darn=vger.kernel.org;
        h=content-type:mime-version:content-transfer-encoding:subject
         :message-id:date:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FZM1JyAvakOovFOEzsddUPu1uDrKV9iuR0adPvt6S2M=;
        b=lnp4XVSsnksEG1DX4oHxX1mTZV4ySQPBxDcMm605RJJVVmESmIxuOEM3u98MMytAlH
         1R84XMY45IlhitynQRZpEqPsrBe4vdfAgyz8o8sCQdF6jBnBpd4svNvKEBclsYvnAeAv
         3G0huXnbmXNaLi3OJRkqYFp8OeOP2sy9gD8Qmk9aYacbadzLZjmkchVk4wa9M35II2vc
         nXR9Ho/obKOSOakDvOB/3mEqk2/TId6FnJLeyjZwEWr08vTrmYNckgEOoR5PbIpXKIrV
         4vAW4SCvC/u7S7BOHKfafDR3OFgolxM4IkDnsK2RGm9aWWw7LQGPTBOGi8jjzcGHDo0R
         2jVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796481894; x=1797086694;
        h=content-type:mime-version:content-transfer-encoding:subject
         :message-id:date:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FZM1JyAvakOovFOEzsddUPu1uDrKV9iuR0adPvt6S2M=;
        b=VvvGGMWK0dAoi5HQKSCil7ZOoXDFkfIWNGeYlbKlW1FSvwruIaX72H8Ti3IrohsnEs
         CDxcQu9ytY9k4YOhIuJm5Jt7uVDT3J/TkOLyQwhUXQn5fIIbqL0y+3Hxm2juAznfSZM9
         1bHYLtrOYzhgnPqekbzUiAoEBz1qf9I+EBXJv/O6vcrM919aFHZeZdwflf2Pig2FiDQ8
         OKAkh7mfxgL7kQq5u3UggMKCxixwyVRTQP7QV8IScR2t69QtwKbMV48besU8M9mYMeRE
         xez2563e/kwbN5PuHTCNAnhuKJ1B9eDIXvRBDWOXwpBNgFMKCc59V54/JDJ+Njb6R1v5
         pMzw==
X-Forwarded-Encrypted: i=1; AL+hErHi/DITu7nrQTxDcMpFSP/GpiXOtJU478yIEW/Qh0jZPcEdAJbzCJGlIoSRMJYQyFEO5pUJ4JOBkBRl7wk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUmi2AuDVWYKwF/XEbFpx6aZt3hxWrH64Z4of3PAFC4hDchVt9
	FxuzxsDmiwPrfFLeLjzeQ5xhi7Y6zEIsHkBpkbhXK0F7+sCbkXZT4S2kmdSsDjE0WVM=
X-Gm-Gg: AZFdTZfrl4jaCswh3qDKF9ob7f4kvtWjV8k+XZIXA8fYTeLmaU2fgyIUkNkouWoNMgD
	KkqTvW9rpHyjHJAmrvyPUg1xwhD/9JMhRkexWvV/RCZOsPo5e9IRqMdyLodPUcDJ9YfF6RsmOvH
	NJyeRNWQVFW3ubmesUhQlMcNVFG2gPEokG0uhX6aht9QFmzgPI62eKrdyJrW4igDieFcmzxlnD2
	Y/9GXhyoz5UnY/i6havvxFzTfj02oaC6hY7yy581eOksiaQkF3q+PUfTptuedS+0mkJKH5fxPh7
	6AnW4JEQpIZCRwPkNbMiPPl2bZujDjXoL0VMkgPceaFoCtrAa0e28xDLSULJQ9JiR+DMZH3GEp6
	UWjyHY6Yngn9QasRvuEZ9/RyZlMlfiz8Eg0ExfDRClkuPLrR1CVD+qCcflaEOA2rGzTPINQlrch
	cJnpTTFPWNNrWRx52TAsiRW5Iqxh2+mRC+RP+8UVe2bW8DwzsY7O7TxfZKc7bQfP5T4UyPIUvar
	fQXAdIeyi5WVuQv/wOT6vE03KJW2BilJyJdgdgJiL9LwZkEKvdXjgLVh94+gZMuH8CV3bUTRWg3
	5kLaCkOcAsxNNpCbR8NQujGyvxB3IMn5JCE2R+Q8IYIvFR1+KM+mZ0SvdNh8Z8oLftqINO5l4Sh
	oJUcydJE1637sriie4EsZnN28WnMdwpO2d+E=
X-Received: by 2002:a17:90b:3146:b0:3a7:250:333e with SMTP id 98e67ed59e1d1-3b5e0692ca5mr4319955a91.11.1796481893923;
        Sat, 05 Dec 2026 06:44:53 -0800 (PST)
Received: from [192.168.183.1] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc35aecsm8736603a91.9.2026.12.05.06.44.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:44:53 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 05 Dec 2026 23:42:58 +0900
Message-ID: <20261205-rpmh-flush-batch-v2-7d613ac2dff0@gmail.com>
Subject:
 [PATCH v2] soc: qcom: rpmh: Preserve the first error from flush_batch()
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
Content-Type: text/plain; charset="us-ascii"

QSBmYWlsZWQgc2xlZXAgb3Igd2FrZSBUQ1Mgd3JpdGUgc2tpcHMgdGhlIHJlc3Qgb2YgaXRzIGNh
Y2hlZCBiYXRjaC4KSWYgYSBsYXRlciBiYXRjaCBzdWNjZWVkcywgZmx1c2hfYmF0Y2goKSBjYW4g
cmV0dXJuIHN1Y2Nlc3MuIE9uY2UgdGhlCmluZGl2aWR1YWwgY2FjaGVkIHJlcXVlc3RzIGFsc28g
c3VjY2VlZCwgcnBtaF9mbHVzaCgpIG1hcmtzIHRoZSBjYWNoZQpjbGVhbiBldmVuIHRob3VnaCBz
b21lIGJhdGNoIGNvbW1hbmRzIHdlcmUgbmV2ZXIgcHJvZ3JhbW1lZC4gVGhlIG5leHQKZmx1c2gg
dGhlbiBza2lwcyB0aG9zZSBjb21tYW5kcyB1bnRpbCB0aGUgY2FjaGUgY2hhbmdlcy4KCktlZXAg
dGhlIGZpcnN0IHdyaXRlIGVycm9yIGFuZCByZXR1cm4gaXQgYWZ0ZXIgd2Fsa2luZyB0aGUgYmF0
Y2ggbGlzdC4KQ29udGludWUgdG8gdHJ5IHN1YnNlcXVlbnQgaW5kZXBlbmRlbnQgYmF0Y2hlcy4g
QSBwYXJ0aWFsIGZsdXNoIHRoZW4KbGVhdmVzIHRoZSBjYWNoZSBkaXJ0eSBzbyB0aGUgbmV4dCBm
bHVzaCBwcm9ncmFtcyB0aGUgY2FjaGVkIHJlcXVlc3RzCmFnYWluLgoKRml4ZXM6IGM4NzkwY2I2
ZGE1OCAoImRyaXZlcnM6IHFjb206IHJwbWg6IGFkZCBzdXBwb3J0IGZvciBiYXRjaCBSUE1IIHJl
cXVlc3QiKQpTaWduZWQtb2ZmLWJ5OiBMZWUgWW91bmdqb29uIDxnZXRmZXVzQGdtYWlsLmNvbT4K
LS0tCkNoYW5nZXMgaW4gdjI6Ci0gS2VlcCBwcm9jZXNzaW5nIGxhdGVyIGNhY2hlZCBiYXRjaGVz
IGFmdGVyIGEgd3JpdGUgZXJyb3IsIGFzIEtvbnJhZAogIHBvaW50ZWQgb3V0IHRoYXQgdGhleSBj
YW4gdGFyZ2V0IGluZGVwZW5kZW50IGVuZHBvaW50cy4KLSBUZXN0IHRoZSBuZXh0IHJwbWhfZmx1
c2goKSB3aXRoIHRoZSBmYWlsaW5nIGJhdGNoIGZpcnN0IGFuZCBsYXN0LgoKTGluayB0byB2MTog
aHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci9DQSttNEtyQWFFYmJaeXd3Q3EzOEJxdlR1aDlkbjIr
MjNicjZOM0ZZeEItbWl4XytSNmdAbWFpbC5nbWFpbC5jb20KUmV2aWV3OiBodHRwczovL2xvcmUu
a2VybmVsLm9yZy9yLzc4MDdhNmQzLTFiZGYtNGE1ZC05ZjU1LTNhOGMyZjEwN2FjYUBvc3MucXVh
bGNvbW0uY29tCgpPcGVuQUkgQ29kZXggYXNzaXN0ZWQgd2l0aCB0aGUgY2hhbmdlLCBjb21taXQg
bWVzc2FnZSBhbmQgaG9zdCB0ZXN0cy4KCiBkcml2ZXJzL3NvYy9xY29tL3JwbWguYyB8IDEwICsr
KysrKystLS0KIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0p
CgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9zb2MvcWNvbS9ycG1oLmMgYi9kcml2ZXJzL3NvYy9xY29t
L3JwbWguYwppbmRleCAzNjAyNDJhMzEuLmE0NDlkY2I3NCAxMDA2NDQKLS0tIGEvZHJpdmVycy9z
b2MvcWNvbS9ycG1oLmMKKysrIGIvZHJpdmVycy9zb2MvcWNvbS9ycG1oLmMKQEAgLTMzOCw3ICsz
MzgsOCBAQCBzdGF0aWMgaW50IGZsdXNoX2JhdGNoKHN0cnVjdCBycG1oX2N0cmxyICpjdHJscikK
IHsKIAlzdHJ1Y3QgYmF0Y2hfY2FjaGVfcmVxICpyZXE7CiAJY29uc3Qgc3RydWN0IHJwbWhfcmVx
dWVzdCAqcnBtX21zZzsKLQlpbnQgcmV0ID0gMDsKKwlpbnQgZmlyc3RfZXJyb3IgPSAwOworCWlu
dCByZXQ7CiAJaW50IGk7CiAKIAkvKiBTZW5kIFNsZWVwL1dha2UgcmVxdWVzdHMgdG8gdGhlIGNv
bnRyb2xsZXIsIGV4cGVjdCBubyByZXNwb25zZSAqLwpAQCAtMzQ3LDEyICszNDgsMTUgQEAgc3Rh
dGljIGludCBmbHVzaF9iYXRjaChzdHJ1Y3QgcnBtaF9jdHJsciAqY3RybHIpCiAJCQlycG1fbXNn
ID0gcmVxLT5ycG1fbXNncyArIGk7CiAJCQlyZXQgPSBycG1oX3JzY193cml0ZV9jdHJsX2RhdGEo
Y3RybHJfdG9fZHJ2KGN0cmxyKSwKIAkJCQkJCSAgICAgICAmcnBtX21zZy0+bXNnKTsKLQkJCWlm
IChyZXQpCisJCQlpZiAocmV0KSB7CisJCQkJaWYgKCFmaXJzdF9lcnJvcikKKwkJCQkJZmlyc3Rf
ZXJyb3IgPSByZXQ7CiAJCQkJYnJlYWs7CisJCQl9CiAJCX0KIAl9CiAKLQlyZXR1cm4gcmV0Owor
CXJldHVybiBmaXJzdF9lcnJvcjsKIH0KIAogLyoqCgpiYXNlLWNvbW1pdDogMWU1YmJmNjMxMDVk
MGIzNjdlZmM2ZGYwYmY4N2M3ZmRlMGY5MTk5NQo=
