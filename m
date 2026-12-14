Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267073;
	b=b7fNP6S5dgY/Em24Oda0JUdD0Tn/vNiFzG7e19fQ/GD0bOdgfBXycmd/xuzgXSx/kgU2
	 9i6QtqG2sUxP5bCPZG4+jaadBGTbgN3EwA4gfxoIieQy+meuAY9/MB0Zd6UjerDTkOSbF
	 /hV4g95b0guYUMYcFil13jas2p8Dll4oNrBtPyZXmfbvFq8q9pL6spnL5VglTOA2jgDdR
	 lKvjfZe+0eHRj2xHMFHIYL9Jn5HtN5maIlOgZhrcwguShMc62Bf6FO/aWGpRwMnr3Ja/B
	 Ybj79/YXlGI4kNKgkXeaqVkJQq5nscjAu1FNQj+xNBpUbCiGMWABGul1OPaXf4PXnHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jBclWNSRpLS8OXh+CP9ENWhXS9Mjq+EJJI7f+9YoRV8=;
	b=482kzQ8/9qAUgggSYVwMdlKe06jrLgJvP+SV4X79q5giVgTui7r/EJ0pRmBMyy58qisK
	 54tiSonhz/UMAR0XXGIGI6UExmPrlt4itvhprcA5+GaYhK6H9Xe9sNZSEcxWF3aS8y4V3
	 v2TOZf86PD4v4pRTVwywWXFPgtrWxjPkDv8uWbD3vcYG2vlvI88zZ0MTvMnogZxpgPxDM
	 7WEHRYa34tGzyFzv8KS5HzhqK8pdvwmbBBQrsxcImLp0Bb+NyOczGUw6rSxYMwXmuR5QH
	 k1/ikBjf4JQOIVwg7Unl0bAh5+a5mTtaByjP2subJv5HGC69TIoGZMNqYHHYub7e0Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LI0reZ9z;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2DB606A685
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D2DB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LI0reZ9z
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so1637771a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267072; x=1797871872; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jBclWNSRpLS8OXh+CP9ENWhXS9Mjq+EJJI7f+9YoRV8=;
        b=LI0reZ9z0DA84Dc0FJacs11I+8631RRTF6PPx8oJw7HD6xsweT4G3m2/swNxKP1xVO
         E/P8QLL/fRF5D0q3nfIbSikiFW9qGLspEmcOynDfX4/fSvUOTnBJLjOJtlmpcL/bcw4h
         +a80gn+BNay8l+rNJCC6D9tvilJdKDCLlnuEVn/GN1f7sTCAyxqVdn3kzFqkIUQa++Eg
         hbYl3jEG1jCiasJJJORRW7ED7pPF2HVtbjdRer6VXGisjse1HbXWI61j6oep7Fkje2k5
         xGnUht9O9agy2Np7193j++PBNSeOm/LC97K263TLilcrWEGrXlEOq3DvYAG/BGgmj6/k
         k49g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267072; x=1797871872;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jBclWNSRpLS8OXh+CP9ENWhXS9Mjq+EJJI7f+9YoRV8=;
        b=X/xwA8lUoIY+jlWRuPY9qNpfc94QijmUqzT+9aqzqDKhD3ie/swJxkYqhmUZQesi1p
         3qXzh3jCtFLWNaMVYo6hSnKac0b/blpTXBpwZXF+ySRUltQ/8WYghVVqFX1vJNCXhlNT
         zx1li5jIJPAP/JdnnyI6/gX+lQmCDQH/hAUkNYJ1XnMpXIqMdI61sS/pqWCA2mvZdIIw
         FNFXq0E8qhjs5gKAnmqoAQITt80q8sqjsz2730RO2VKDz6dYJVFA/Pdf31SFSY++w1Ii
         w9CDDPRGYwoNCGKjk8UCOik4UUT0o0hJV2vsaePC87+1Gylir9db+97K2Lr5fIKYAv5a
         CnWw==
X-Forwarded-Encrypted: i=1; AL+hErFXxjfSllDbFMdVc8agKjT30HW27xeyRAfz5kS+XiefXdxCyIj0JElfg+YI8ZSIkeVbmylgTHjSxumKxrc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0vlPWSQrn1vQe/lrb5N58KFQvRxND6hJ/dTZX6+CKMbLjrobj
	6m4yMYOBcZW8d7w1D3U3wIQWtqOnPmEJKsfdqXHeJA1FvDixWN0skNM8futNYsViYZA=
X-Gm-Gg: AZFdTZdBu4kWYZsBjH4M8xcASZVg0ayBe+wk4Ej1m8qMkeAIRWKfotaPphaOQgyvk0D
	1MnftDXZgQfcI5Dt9wlTwX8vjOOkYsI66goYAChD3VpwooXoG6eLa7HY2mH4FFEwpQ89991EnhT
	hMkx1I7tEOQLJqzcouTaqOCgpdO+hbRgkvlK7cYi7QibJj69OQNDxgYGWJ3KY2XiDIAngw3WOnU
	H8fOWjvuVJKdN/Oc9uHlULFDdRzk8OeXf0diEf17mXUQ42IwjEtzG+IDGwi0RQy4PgPaQln8Lvi
	zL06gDiYQ35o1wXyPDnp5NnISsKM6a0cu+MygHRwZ15ODB62aPncWxnARwrDuJ3Fp1mHat7CL8w
	x4wf705JIa10+YtBFjfxW3cGnK5mbRnDTg7zIr6qeYhAiKsy0v0S2EDZCK3wjZtbqWSIY2vBMOW
	JOCVRuMnpi1N6s6Vxz7c64Gqf3Bu2IWd+JSZSMHKXue0s6RiXCOLjG+1xCatHE+/nv9u2jIiUij
	AE8b+b0zvU8pjdMEN7LwVIvzTF4A7sdSTUCgVgVhO0tGK6NVI7Jf0bSzBfFTkl0x0kWu3UGec0p
	4QtEpgN/iidMhIeXBZprjQbDAxGnxBvcVErocar7mP5uqszBe1Dsyd5/GSPEWnxM//AP+tnnzwh
	UCJaGpgzszPVxTvM3EJ2ThGpBXU2XGz41PT8=
X-Received: by 2002:a17:90a:dfcf:b0:3ac:4e18:238c with SMTP id 98e67ed59e1d1-3b8e0713933mr5746515a91.49.1797267071871;
        Mon, 14 Dec 2026 08:51:11 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5760d7sm780216a91.8.2026.12.14.08.51.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:51:11 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Pengyu Luo <mitltlatltl@gmail.com>, Hans de Goede <hansg@kernel.org>,
 Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [PATCH v3] platform: arm64: huawei-gaokun-ec: Reject short I2C transfers
Date: Tue, 15 Dec 2026 01:44:06 +0900
Message-ID: <179726664516.526.4039515463281815110.gaokun-ec-v3@gmail.com>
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

Z2Fva3VuX2VjX3JlcXVlc3QoKSBpc3N1ZXMgYSB3cml0ZSBmb2xsb3dlZCBieSBhIHJlYWQuIElm
CmkyY190cmFuc2ZlcigpIGNvbXBsZXRlcyB6ZXJvIG1lc3NhZ2VzLCB0aGUgaGVscGVyIGxvZ3Mg
YSB0cmFuc2ZlcgplcnJvciBidXQgcmV0dXJucyB6ZXJvIHRvIGl0cyBjYWxsZXIuIElmIGl0IGNv
bXBsZXRlcyBqdXN0IHRoZSB3cml0ZSwKdGhlIGhlbHBlciByZXR1cm5zIG9uZSB3aXRob3V0IGhh
dmluZyByZWNlaXZlZCBhIGZpcm13YXJlIHN0YXR1cyBieXRlLgoKUmV0dXJuIC1FSU8gZm9yIGEg
bm9uLW5lZ2F0aXZlIHNob3J0IGNvdW50LiBQcmVzZXJ2ZSB0aGUgYWRhcHRlcidzCm5lZ2F0aXZl
IGVycm5vLCB0aGUgRUMgc3RhdHVzIG9uIGEgY29tcGxldGUgdHJhbnNmZXIsIGFuZCB0aGUgZGVs
YXkKYmVmb3JlIHJlbGVhc2luZyB0aGUgdHJhbnNhY3Rpb24gbG9jay4KCkZpeGVzOiA3NjM2ZjA5
MGQwMmUgKCJwbGF0Zm9ybTogYXJtNjQ6IGFkZCBIdWF3ZWkgTWF0ZWJvb2sgRSBHbyBFQyBkcml2
ZXIiKQpSZXZpZXdlZC1ieTogUGVuZ3l1IEx1byA8bWl0bHRsYXRsdGxAZ21haWwuY29tPgpTaWdu
ZWQtb2ZmLWJ5OiBMZWUgWW91bmdqb29uIDxnZXRmZXVzQGdtYWlsLmNvbT4KLS0tCkNoYW5nZXMg
aW4gdjMKLSBSZXNlbmQgdGhlIHNob3J0IHRyYW5zZmVyIGZpeCBvbiBpdHMgb3duLiBUaGUgY29k
ZSBpcyB1bmNoYW5nZWQKICBmcm9tIHYxIGFuZCB2Mi4gVGhlIGFyY2hpdmVkIHYyIHBhdGNoZXMg
aGFkIHdyYXBwZWQgZGlmZiBoZWFkZXJzLgotIENhcnJ5IFBlbmd5dSBMdW8ncyBSZXZpZXdlZC1i
eSBmcm9tIHYxLgotIERyb3AgdGhlIFBBTiBBQ0sgcGF0Y2guIENvbW1pdCBhMDU0NDkzZGViYjYg
KCJ1c2I6IHR5cGVjOiB1Y3NpOgogIGdhb2t1bjogVmFsaWRhdGUgcG9ydCB1cGRhdGVzIGJlZm9y
ZSBhY2tub3dsZWRnaW5nIHRoZW0iKSBpbgogIHVzYi1uZXh0IGFscmVhZHkgaGFuZGxlcyB0aGUg
ZW1wdHkgQUNLIHdpdGhvdXQgYSBuZWdhdGl2ZSBzaGlmdC4KCkNoYW5nZXMgaW4gdjIKLSBObyBj
aGFuZ2UgdG8gdGhpcyBwYXRjaC4KCnYyOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9yL0NBK200
S3JEdjAtNjlrWHlNLXEza0sxTzNkbmJhZFd3REg9cyt5SF83dUV2VkpzajJvd0BtYWlsLmdtYWls
LmNvbS8KdjE6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvQ0ErbTRLckM1PVF6WXRoZFdPeWVK
eTY4T3JnVENyS2RZRlJvdkQzdlJDK1YyNk5rcUd3QG1haWwuZ21haWwuY29tLwoKT3BlbkFJIENv
ZGV4IGFzc2lzdGVkIHdpdGggdGhlIGZpeCwgdGVzdGluZyBhbmQgZHJhZnRpbmcuCgogZHJpdmVy
cy9wbGF0Zm9ybS9hcm02NC9odWF3ZWktZ2Fva3VuLWVjLmMgfCAyICsrCiAxIGZpbGUgY2hhbmdl
ZCwgMiBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9wbGF0Zm9ybS9hcm02NC9o
dWF3ZWktZ2Fva3VuLWVjLmMgYi9kcml2ZXJzL3BsYXRmb3JtL2FybTY0L2h1YXdlaS1nYW9rdW4t
ZWMuYwppbmRleCBhYzIxZjczMmQwNDFiYzE2YzA4MjQyZDViODJjMGNjZjYxZmJlNmUwLi5hYmYw
NWU3ZWM5N2YyOTcyODQ3MjdiYWI3YTI3YzcyNzY1MjRkNjgxIDEwMDY0NAotLS0gYS9kcml2ZXJz
L3BsYXRmb3JtL2FybTY0L2h1YXdlaS1nYW9rdW4tZWMuYworKysgYi9kcml2ZXJzL3BsYXRmb3Jt
L2FybTY0L2h1YXdlaS1nYW9rdW4tZWMuYwpAQCAtMTQ1LDYgKzE0NSw4IEBAIHN0YXRpYyBpbnQg
Z2Fva3VuX2VjX3JlcXVlc3Qoc3RydWN0IGdhb2t1bl9lYyAqZWMsIGNvbnN0IHU4ICpyZXEsCiAJ
cmV0ID0gaTJjX3RyYW5zZmVyKGNsaWVudC0+YWRhcHRlciwgbXNncywgQVJSQVlfU0laRShtc2dz
KSk7CiAJaWYgKHJldCAhPSBBUlJBWV9TSVpFKG1zZ3MpKSB7CiAJCWRldl9lcnIoJmNsaWVudC0+
ZGV2LCAiSTJDIHRyYW5zZmVyIGVycm9yICVkXG4iLCByZXQpOworCQlpZiAocmV0ID49IDApCisJ
CQlyZXQgPSAtRUlPOwogCQlnb3RvIG91dF9hZnRlcl9icmVhazsKIAl9CiAKCmJhc2UtY29tbWl0
OiA1NjE2NjFlYWRmY2E2ODNjMWQzMjc0NmRiY2E5NTFjNjA3MDhjZjc1Cg==
