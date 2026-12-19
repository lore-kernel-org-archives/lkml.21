Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797702086;
	b=fNExgoJ664IaQoq+wLtfsxtBKdPbygkP+7529REA1WW8QlqPiHpHbK+TDEMpZv9oN+oc
	 N1eDbqikzo/QkDYEo3igIuE/5/z4+D7iSi/tIOf6QOt3oJRv8vEBeGsXc+WtIDlQRv2xa
	 DPw2l52Fhz//npGMhLXNVRbht5rszU5FUV5DDsRsaUxW+x6VjA5kUic2x3+R/4HcObFPr
	 eCMy/0Gc44MtbJ/ASSn/B3yc1YfqHRLX/LyFbjUDSBc89sNJNGG6GQNlEMMAJJMmOEL3N
	 sDKxo0nkHawJSsgzAYzoV6iCtCBGRGHUmaKpZ1pF4CQBs+nk4YPPN1gKesic5fltLNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=57z1nA7ejVGSRivXFL2y0UtgelzaJ6q4oUrGUkml9FA=;
	b=yHKnJIg5DIF255fEpX6UF8rHkEF74SaZdvTePc9EyI3qE1NNdeDSO7oyz72QJvcp0v9Y
	 7htxVSDlKM1mQpzg8zCzm4uE2wmjyU0mhyBJII5ikDNtENnWcaTCm1G65B2PjGpt1GJ9H
	 KCTDPXFndqeF1QYhNpXQUDkx92U1P5kzbMNkQa89YrMMFFbBZgxsu60K+bTrB7AEgOj8i
	 Esu+4Fdr0wYDVoMwKcP5IJqePi7sLFepBYewfkaQhsQLph/olEJLy6to2QEzoC7cTVfDg
	 IxoPw5IvS0F7c2wl7Feed8b/82cT7wSWdzcdR/0k5Q+ZCdoxkjPNNA4WHrevvux9MCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CuJF1M0c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1894D606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1894D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CuJF1M0c
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b7bec38038so26619507b3.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:41:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797702085; cv=none;
        d=google.com; s=arc-20260327;
        b=CX/XT8sxYZHkSJptfbqmOBHsynUvDqkf4IPSJGxWErniP2hSQiHL+WEwMiysw6tkpq
         depAfK/gjTQlG6/GDx4ReaAoGW4iTXeV6nVc3l+jHLo9Mtu6605Z383mlCv4rfx+XJND
         Fdj+F7P8+ZvsOCImSXjVNicI3lPyTknE8Oj2InoCDGP2UAjA1Kjo2WWZafBtBC7cKC39
         Ml17jLqyurAjnj03elWoZsk5tAj5l3WllkZNu168kGYiF6u50KEWOKrSWFUFgOWKK7iI
         X+yYx/eMxmHy2xZuan786SIMpqMHLOOR0myfEJFAzMWWV9uxsIxmaRo5OwE3C9amY+Oz
         u9hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=57z1nA7ejVGSRivXFL2y0UtgelzaJ6q4oUrGUkml9FA=;
        fh=OsxpHFVO0TTWpkd9nz9iIoXNJG/cbfzAlmsmMnvz/wI=;
        b=BNTso6jvns/jVEhOIjrjfvlhwfhCAwBgO72UHIcyGLsCZTXa6xjzm7KtSE6cJwG0cH
         lq9WPUv+Dr16wz/qRHOgHlU37DtzTPTw3NpgckLoQndYHJywqNZxVhWPcE4qWe+ez/YK
         KtZJCNWTxu/XEPk5DvVX+eldnwRqVgGvPo5K2rch7zWqSgyQ3foeA1ZgoQBKo5/zTaiU
         NfsiPpM6AS8lpPPj4IK2wrefjMDIz3X06zUsLrpTWNA/4GOBLk8fFa4SDal7p4lWHxhJ
         d4M/ji23j0vDKIfdqNAOGONqEfc2qzjzuVem5y3ywIdRTW9Sbv51DTT1hXhQ3UY8u5qV
         bF5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702085; x=1798306885; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=57z1nA7ejVGSRivXFL2y0UtgelzaJ6q4oUrGUkml9FA=;
        b=CuJF1M0cvNWP3kK6BEiOYDrpdKaBmb1RtyVsHsm16mMvtdPXn7aAGxOsVLn4+X0A6j
         yIhi2Y2atS+ksBmPhk4mR+ndHIW6mxkvtRmupHCEQMAjUr1JUOz0aTKA1jCDzruMnILL
         SrSL6htfmsU4itg47hyl7gcONkiMTPyMUcxEGwadutSnEWnTCyrbf+n4K9SnuytqpWYL
         ULfMdUAAKcrS8OzppulDt9KONy5yKeNAQj7K5Z6BXnCCv9PMFFkJ+Z1TWNd500LGTqKh
         uQV83vLM89c3DLp9z3uDiA4qqc0HjGbSf4KNFwemr+QZQ0+7HhLGGm5gEnn05MKBTbdv
         WDag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702085; x=1798306885;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=57z1nA7ejVGSRivXFL2y0UtgelzaJ6q4oUrGUkml9FA=;
        b=NDdrrmX345yi3FTf8y1vbjQvocyESRq6Ccn1/aQk3sugnHd8D83dsba5Ah2R9Ze7/x
         AiDB6nPFyucRS8u9rHPup51jl+/4ZaStfI92jwCKx9a1SWLVGrkNOF1mnPXjRYw3Sona
         0DOrxyYHJQK33vu60E7nR09opPzuVcL2+dN/yei5nlCreHd/EnQTSF+PeVpEWcLWbMaG
         eZVTLvjqVkASeOS5sOcJPz3XPZXTpLcW5J9S31m/8r5kR7r4NtcOI5kyYl/wTp9WXLYV
         LLXREtj3m2iqp+KjldaBeavMtTQ6995AtLSoMe0ap3dvKg8gnxRloIWaZ/5BN7l1Ms8w
         8jkQ==
X-Gm-Message-State: AB4q+uH+sPoNNYeVpgbg8fDvngR9aBbc7++HXTnUA2d3DQEE/DpF25dZ
	CGHzEezhHAI1Tt3GkTKVoxdae96GBwyU58SABXnEx+uLIvdWqOYIyFH/W8MbKcylzi4IoBp/oaB
	PjB1kH/kPc4Gl0H7miGfTffOEHRxvfHE=
X-Gm-Gg: AZFdTZeVE54KTP7wsWEiy9myynwQCOIVjHYMDkz6hNqX0unWRsBVtB4zYpUaFJ4UI8n
	W4SABbG0DQLmtcLlIuL8AadANF8GXktybsXm7UTa3Eco8aEf5gxcCHebFLIcfNIGeqcEZP1Tm/W
	A3pOC+i/l7ruAaZfyGNK9KgEiXz20mIvUeYOYHbmXKSb8pbXCvRunq+QVsKzPSo6Ox+0rqxN/6a
	PVCw/bzHdCxoE/a9+H1piO2s8qGioOJnVvWCLvNtWq/8foFCaFZmwQWMrGSna68ZwjBdfDsoAqI
	qfK24Jw3x2vpWlesKI4+VCAy0q+jLzx9z9gUHDYDv8xpsGGcxgnl6C4Fs1xCNrW/Wc7eHejLyMJ
	swO9QtlJr0axXAeDPNayOTPG2KE6B7du0+/rnVg72Q452pRVxoCiLUmIEISSyEbit/i8y53Rbpr
	6Nh3cS5WgPwEp+VU75Us74CUXwd3ar4sQlPSDXZaTNyl9vtJ+H7uGjjCaQ/yc15uSF+fxJRroTb
	jXH7U3ZpzzHkll3sKpJQp2j6fMDTnEottw2ABC8UOBWX1+1EG9hCKA=
X-Received: by 2002:a05:690c:81:b0:8b3:5121:3d7d with SMTP id
 00721157ae682-8b8e4dc7373mr7714807b3.30.1797702085045; Sat, 19 Dec 2026
 09:41:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Bishnu Neupane <bishnuneup4ne@gmail.com>
Date: Sat, 19 Dec 2026 23:26:13 +0545
X-Gm-Features: Aa3M54oTczCPzRBPLWecHjH2Ho3rnaNlYG1hvrQqv7Zf8x47ogMhpm2MYNEnoBc
Message-ID: <CAPMkEqaSsOsr4i7ArmHp79fPo7dv1-YJm5gLjSsLP-zeAB+pQA@mail.gmail.com>
Subject: [PATCH] lib/math: fix slow_is_prime_number() for input 1
To: akpm@linux-foundation.org
Cc: linux-kernel@vger.kernel.org
Content-Type: multipart/mixed; boundary="0000000000003128570663002230"

--0000000000003128570663002230
Content-Type: text/plain; charset="UTF-8"

Hi Andrew,

slow_is_prime_number(1) currently returns true. This patch fixes the
issue and also makes slow_next_prime_number(0) return 2 instead of 1.

I used an AI coding assistant to help write this patch. I reviewed the
change and tested the logic in userspace with a small C program. I did
not run a full kernel build.

Thanks, Bishnu Neupane

--0000000000003128570663002230
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0001-lib-math-fix-slow_is_prime_number-for-input-1.patch"
Content-Disposition: attachment; 
	filename="0001-lib-math-fix-slow_is_prime_number-for-input-1.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mxupe6d50>
X-Attachment-Id: f_mxupe6d50

RnJvbSA5YWYzZjRlZGM3MTkyN2IwZTQ5OWMxOTMyYTI3Nzc2NTMwMjNjODZhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBiaXNobnVuZXVwNG5lIDxiaXNobnVuZXVwNG5lQGdtYWlsLmNv
bT4KRGF0ZTogV2VkLCAxNiBEZWMgMjAyNiAxMDo0NTo0OSArMDU0NQpTdWJqZWN0OiBbUEFUQ0hd
IGxpYi9tYXRoOiBmaXggc2xvd19pc19wcmltZV9udW1iZXIoKSBmb3IgaW5wdXQgMQoKc2xvd19p
c19wcmltZV9udW1iZXIoMSkgcmV0dXJucyB0cnVlOiBpbnRfc3FydCgxKSBpcyAxLCB0aGUKdHJp
YWwtZGl2aXNpb24gbG9vcCBkb2VzIG5vdCBydW4sIGFuZCB0aGUgZmluYWwgY2hlY2sgc2VlcyB5
ID09IDEuCkEgcHJpbWUgbnVtYmVyIGlzIGFuIGludGVnZXIgZ3JlYXRlciB0aGFuIDEuCgpSZXR1
cm4gZmFsc2UgZm9yIGlucHV0cyBzbWFsbGVyIHRoYW4gMiBiZWZvcmUgY29tcHV0aW5nIHRoZSBz
cXVhcmUKcm9vdC4gIFRoaXMgYWxzbyBtYWtlcyBzbG93X25leHRfcHJpbWVfbnVtYmVyKDApIHJl
dHVybiAyIGluc3RlYWQgb2YgMS4KCkZpeGVzOiBjZjRhNzIwN2IxY2IgKCJsaWI6IEFkZCBhIHNp
bXBsZSBwcmltZSBudW1iZXIgZ2VuZXJhdG9yIikKU2lnbmVkLW9mZi1ieTogQmlzaG51IE5ldXBh
bmUgPGJpc2hudW5ldXA0bmVAZ21haWwuY29tPgotLS0KIGxpYi9tYXRoL3ByaW1lX251bWJlcnMu
YyB8IDYgKysrKystCiAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9u
KC0pCgpkaWZmIC0tZ2l0IGEvbGliL21hdGgvcHJpbWVfbnVtYmVycy5jIGIvbGliL21hdGgvcHJp
bWVfbnVtYmVycy5jCmluZGV4IDk1YTZmNzkuLjIwNGVkY2UgMTAwNjQ0Ci0tLSBhL2xpYi9tYXRo
L3ByaW1lX251bWJlcnMuYworKysgYi9saWIvbWF0aC9wcmltZV9udW1iZXJzLmMKQEAgLTc3LDgg
Kzc3LDEyIEBAIHN0YXRpYwogI2VuZGlmCiBib29sIHNsb3dfaXNfcHJpbWVfbnVtYmVyKHVuc2ln
bmVkIGxvbmcgeCkKIHsKLQl1bnNpZ25lZCBsb25nIHkgPSBpbnRfc3FydCh4KTsKKwl1bnNpZ25l
ZCBsb25nIHk7CiAKKwlpZiAoeCA8IDIpCisJCXJldHVybiBmYWxzZTsKKworCXkgPSBpbnRfc3Fy
dCh4KTsKIAl3aGlsZSAoeSA+IDEpIHsKIAkJaWYgKCh4ICUgeSkgPT0gMCkKIAkJCWJyZWFrOwot
LSAKMi41My4wCgo=
--0000000000003128570663002230--
