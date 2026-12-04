Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796407113;
	b=zH3SBx2TJPaq1ibnSjFleg5i+fRFWw38AoNWLe112Ilm6OBVf7CvvEWX38T1wLfsUNUT
	 I5EfqpFKAkobvaTxPOTcMemmBNZdP6m3HfG26EhLkNCmPul7B34TuhAbjRxgva61RrKfF
	 gFLpUzF7UgSE1yhtBwYxhFd+rT0p3Wvz5r4i2rIZC9+Bd6rf3mArbqUc5oE9P3w+exg1X
	 SRVfoOU5YPwEk7kRgNGrWt46CqXIJV6mRRCCYeR4bDfT8hSbm91/d03bBZzCNczUyUgUh
	 jYA9jT5ZEsyxj16GIXh2DUvs8CtAZZ4wzfWjvnqYsPtY3hv6iuJZSfeaDEGNojqAw9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=1CZUTZxYVocUhQsjPR7fxtqFdd2LeY2naHE2s69WlSQ=;
	b=cKvKbvTYDGQT+owFHYxG+19nmBR6Mq30pTd3KI+omUClzIcgjsRW605glOHwn+f5D9Bd
	 z6+nzSnJOFBc93AihKs21m/0Ytn/Aij9d3KuOTMu7FF0jd/lCaSkZkDpyvlJ2Seijb7YW
	 w1QPsEAIxF1Wy/OCjno7sQLmb8OvDMjKA1PCoZ0wstxAuejzXzZkjhcVNzuR3Errzvkpi
	 9FpyTSgxMAnwdu0wdRN0mpwhlxVKwIUqLvw1tc+jBsVRBsIbPqBWjC3ki//khsLXHcAaS
	 AREkretaILBLUe6Oys1qKSiOdkb/8inC0iJtMpJDP73+a5lCDiNtWL7f1mIYP3xD18Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FT6bpkFn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D595606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D595606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FT6bpkFn
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-921d4d38913so13807426d6.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:58:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796407112; cv=none;
        d=google.com; s=arc-20260327;
        b=I3yMcCuqbH5fWinlo8PVFNpi/dDqULm7Vb60WMb93ITf6v/n/35yK+kpykkVX3cgdP
         fffGLJ6+bi7BGFWTmBodKPvjzDQqPvD5FwHYDQ8WeQqjDz6c4ZHZiG7+NBPF9+J4RtRU
         fcl9tB4/JztBrNqIGyOm5owEBQzSzPJonmiG4bU25bANfJVbmjGhc+tiiCwE33IQGzGe
         s2i2p5oejLFRXsx0RYHozVhOqbeF210IVw5DldaRWtW+4IEasw9PlNolhXX8G1wlPWts
         673m4Vcb53D3jsyFlkYlBMMRVvW9Ckx1DATS+aYMURIuP3eJmf5+Quqj9TJ6QwTGBKx2
         gdgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=1CZUTZxYVocUhQsjPR7fxtqFdd2LeY2naHE2s69WlSQ=;
        fh=8hmW2UVV3/qc867nUgLK9z18xQlM2K5fOrw6FNQ6w6M=;
        b=InnFhz3fX+PgTgT9DsSrHbiyQ28+C+Dp2Tzj9uKMeJRS8nNqyWG4LAAUMv65FgPFkj
         u0Twnv/WpGShh2WLo1rW4zxiqA+8zvZNFGtQbrQrUMqwTlq305m4bwBEnwTiP8beVvNO
         rEjmrLcDm9if2/ntQafoXTn4ER/9OQBx5Eu8GtnZIBkI1Fl0o91ftbryB1wqX+9oVeua
         k3ZSQH91tUTIGmbytO96ElDSRch1/jjwN794BmOGgZFevWT0paDDReSfvrMVrlgXWsbZ
         GH32cyt4AqKZ9b/CekjYIczu2ileD2ZiB/axLRHMqJrYf9uNac5EC8S1ntROaRtg5K+C
         mjvw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796407112; x=1797011912; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1CZUTZxYVocUhQsjPR7fxtqFdd2LeY2naHE2s69WlSQ=;
        b=FT6bpkFnGbGf4QloFwP6F8MOk6nwWMk2DUiL9cFrFhc45fZDr3fYZqqOTeaVRI+n9H
         DW/oS9Eu+wOB17Hn3Fh9K3UPi49qJSiy8x4+743cEMPckvkDWHrm0jCHCP4lL/5fB0lB
         mKnE0T/mK9+iIQ0XqUbgoS4UUef61PYjYoiRcXFSGSUn09ghO9tYanymIbYcmzYVsXJ2
         /0265KxsvCg8VVlFc9sTOxfK10Qs3ljaw7Y6kvQU64MXToVWhms0ZvYWjanEIeaQxmkF
         YlOGoccVHMlyGEjIW6jwCdvI+Kz1uZjoeG6p2KCFAfYUNOsLis9DI4FQNhWZEeQpAhV6
         rqgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796407112; x=1797011912;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1CZUTZxYVocUhQsjPR7fxtqFdd2LeY2naHE2s69WlSQ=;
        b=nvwMcTlWChP7hRZGPVKRne/yEhP7A+gFy+cqvtrix9onxNiO326j2yt/thxailam/d
         k6vHAs82OaYhc0usEGznUwWjkMbd0oCNPal+b+a/mGoWT8oj16V7Cn19GCN83jRy1bqv
         EXfDnUOf1MmmDmeSEiPjqCPmIi8BgWl8DgCHk0Z192RtN0bLUoqPWeKP4ga4LLC3+jK0
         efNv46u/lyU8N2jL1/vu7DRXP7gG6YFK7IXDVSSwn2mF4OhiydtWleATh1Q4zfsgUWcd
         hHWf8pCk8c8QvQv6hwNdkc6t+0iIZArQTRE+HBQCmvw50OVkrt0+Cf/XpPxQE+1ffRNq
         m+sg==
X-Forwarded-Encrypted: i=1; AL+hErE6HX8kK7FnWORr1wJdfPpoAeeK3fI3J5/UQLIjgsQo+Dm6PEj1f3AJISjHCtkDN1ZeqRvJZNHlUK+9auM=@vger.kernel.org
X-Gm-Message-State: APuU4Z845W/z/j1VFwHuspDNbb9qTNt/kkFJsqA0npO1hUpOhpsxY2oL
	p/w63uISUftm8zg+ZYYcsekxLO74JS7vF3fl4ixE3QUKSOnw5FnI7EYV+llV8DAhh3OnsWW/iwO
	HO9jQfbF8NxljaJRFPqXVONq/1XNcsmE=
X-Gm-Gg: AZFdTZfqiktiXNqc4qedWwAS+JuziHIuy+7s8nBw3ICImqnzmOcpzUHsayN22L6VJGn
	N0+X4htLXYyqf/bCYTyw9nYkbnUD9pu5a0WU+7rvJliAgzQoSMy+LZ0YYkEu9u8fiYwbABlGOQW
	+pG35SSzhOyJu9ElMHXHQ+UHBKOy24D9A0HPAAUnx99azOK3PTx+VD9Fv2QYD8k3iWQ5XzfZdK9
	m3REBA0WsHHS8wd8hwXKqoFVbvWhQcZuIU+BmRoRTvDrbLv0IqsB94/BGWNKMcy/qufyi+yr5Cl
	IxJvDBTi2DdlBAOWUqmkDxFoDR9wbdWAbB7JH9k+omdsH7akOLtGpEl8BdCT7czOuA3bu/jYSSM
	jI2ZA6ypfJ23vKKFxn1Rac7ak7KrpSqJUjrT4Jt/E9guS4U9F78gNWhAmxmp2i0y1F2WcIol02A
	ooFHEoGJEb8+BNYl47P7ii6aZJVD7hWMkp6yuYOF8UH9Cv2IdgCiCARhEZ+++srwLnS6GufWbVi
	gH2VGab4EgtlbNDqmUY0j7e1DCQQRbHySmM8S2YZSyqK7LWwFvY7NpdefRl
X-Received: by 2002:a05:620a:2b85:b0:93c:6417:f9c8 with SMTP id
 af79cd13be357-94a827f0c29mr425036785a.29.1796407112445; Fri, 04 Dec 2026
 09:58:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?5q2m6Ziu5rOw57at?= <karaoxiz@gmail.com>
Date: Sat, 5 Dec 2026 00:58:19 +0700
X-Gm-Features: Aa3M54oShjf9fZg_lVQkhXiD16y9K3dIoR8yRPu7CTruDjnQBhcSVG9xJDVDb0U
Message-ID: <CABTfK2pbh8R-8aKnySXOKVjOv_6DSPta3uok+LU0kQnbwOqfzA@mail.gmail.com>
Subject: [PATCH 2/5] auxdisplay: lcd2s: fix a potential infinite loop
To: andy@kernel.org, geert@linux-m68k.org
Cc: robin@protonic.nl, linux-kernel@vger.kernel.org
Content-Type: multipart/mixed; boundary="000000000000cf67510661d29fde"

--000000000000cf67510661d29fde
Content-Type: text/plain; charset="UTF-8"



--000000000000cf67510661d29fde
Content-Type: application/octet-stream; 
	name="0002-auxdisplay-lcd2s-fix-a-potential-infinite-loop.patch"
Content-Disposition: attachment; 
	filename="0002-auxdisplay-lcd2s-fix-a-potential-infinite-loop.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mx9aehae0>
X-Attachment-Id: f_mx9aehae0

RGF0ZTogRnJpLCA0IERlYyAyMDI2IDE3OjEzOjQ0ICswMDAwClN1YmplY3Q6IFtQQVRDSCAyLzVd
IGF1eGRpc3BsYXk6IGxjZDJzOiBmaXggYSBwb3RlbnRpYWwgaW5maW5pdGUgbG9vcApNSU1FLVZl
cnNpb246IDEuMApDb250ZW50LVR5cGU6IHRleHQvcGxhaW47IGNoYXJzZXQ9VVRGLTgKQ29udGVu
dC1UcmFuc2Zlci1FbmNvZGluZzogOGJpdApUbzogQW5keSBTaGV2Y2hlbmtvIDxhbmR5QGtlcm5l
bC5vcmc+LAogICAgR2VlcnQgVXl0dGVyaG9ldmVuIDxnZWVydEBsaW51eC1tNjhrLm9yZz4KQ2M6
IFJvYmluIHZhbiBkZXIgR3JhY2h0IDxyb2JpbkBwcm90b25pYy5ubD4sCiAgICBsaW51eC1rZXJu
ZWxAdmdlci5rZXJuZWwub3JnCgpsY2Qyc193YWl0X2J1Zl9mcmVlKCkgcG9sbHMgdGhlIHN0YXR1
cyByZWdpc3RlciB3aXRoIG1kZWxheSgxKSB1bnRpbCB0aGUKZGlzcGxheSByZXBvcnRzIHJvb20g
Zm9yIHRoZSBuZXh0IHRyYW5zZmVyLiBUaGUgbG9vcCBoYXMgbm8gdXBwZXIgYm91bmQsIHNvCmEg
ZGlzcGxheSB3aGljaCBzdG9wcyBkcmFpbmluZyBpdHMgYnVmZmVyLCBvciB3aGljaCBrZWVwcyBy
ZXBvcnRpbmcgYSBib2d1cwpmcmVlLWJ1ZmZlciBjb3VudCwgcGlucyB0aGUgY2FsbGluZyB0YXNr
IGluIHRoZSBrZXJuZWwgZm9yZXZlci4gRXZlcnkgd3JpdGUKdG8gL2Rldi9sY2QgZ29lcyB0aHJv
dWdoIHRoaXMgcGF0aCwgaW5jbHVkaW5nIGNvbnNvbGUgb3JpZ2luYXRlZCB3cml0ZXMuCgpCb3Vu
ZCB0aGUgd2FpdCB3aXRoIGEgZGVhZGxpbmUuIFRoZSBzbG93ZXN0IGNvbW1hbmQgdGhlIGRpc3Bs
YXkgY2FuIHJlY2VpdmUKKGNsZWFyIGRpc3BsYXkpIHRha2VzIGFib3V0IDEuNjQgbXMgYW5kIHRo
ZSBsYXJnZXN0IHRyYW5zZmVyIGlzc3VlZCBieSB0aGlzCmRyaXZlciBpcyAxMCBieXRlcywgc28g
YSBoZWFsdGh5IGRldmljZSBuZWVkcyBsZXNzIHRoYW4gMjAgbXMgaW4gdGhlIHdvcnN0CmNhc2U7
IDEwMCBtcyBrZWVwcyBhIGdlbmVyb3VzIG1hcmdpbiB3aGlsZSBzdGlsbCB0dXJuaW5nIGEgaGFu
ZyBpbnRvIGEKZmFpbHVyZS4KCk5vdGUgdGhhdCB0aGUgZXJyb3IgaXMgb25seSB2aXNpYmxlIHRv
IHRoZSBjYWxsZXIgb2YKbGNkMnNfd2FpdF9idWZfZnJlZSgpOiBjaGFybGNkX3ByaW50KCkgaWdu
b3JlcyB0aGUgcmV0dXJuIHZhbHVlIG9mIHRoZQpkcml2ZXIncyBwcmludCBjYWxsYmFjaywgc28g
YSB3cml0ZSB0byAvZGV2L2xjZCBzdGlsbCByZXBvcnRzIHN1Y2Nlc3MuClByb3BhZ2F0aW5nIGl0
IG5lZWRzIGEgY2hhbmdlIGluIHRoZSBjaGFybGNkIGNvcmUgYW5kIGlzIGxlZnQgZm9yIGxhdGVy
LgpGaXhlczogOGM5MTA4ZDAxNGM1ICgiYXV4ZGlzcGxheTogYWRkIGEgZHJpdmVyIGZvciBsY2Qy
cyBjaGFyYWN0ZXIgZGlzcGxheSIpCgpTaWduZWQtb2ZmLWJ5OiDmrabpmK7ms7Dntq0gPGthcmFv
eml4QGdtYWlsLmNvbT4KLS0tCiBkcml2ZXJzL2F1eGRpc3BsYXkvbGNkMnMuYyB8IDE0ICsrKysr
KysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgMTQgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBh
L2RyaXZlcnMvYXV4ZGlzcGxheS9sY2Qycy5jIGIvZHJpdmVycy9hdXhkaXNwbGF5L2xjZDJzLmMK
aW5kZXggN2I2NWY0MzA2ZmFlLi5mNzQ1MzdjZGQyMWQgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvYXV4
ZGlzcGxheS9sY2Qycy5jCisrKyBiL2RyaXZlcnMvYXV4ZGlzcGxheS9sY2Qycy5jCkBAIC0xMiw2
ICsxMiw3IEBACiAgKiAgQWxsIHJpZ2h0cyByZXNlcnZlZC4KICAqLwogI2luY2x1ZGUgPGxpbnV4
L2hleC5oPgorI2luY2x1ZGUgPGxpbnV4L2ppZmZpZXMuaD4KICNpbmNsdWRlIDxsaW51eC9rZXJu
ZWwuaD4KICNpbmNsdWRlIDxsaW51eC9tb2R1bGUuaD4KICNpbmNsdWRlIDxsaW51eC9wcm9wZXJ0
eS5oPgpAQCAtNDYsNiArNDcsOSBAQAogCiAjZGVmaW5lIExDRDJTX0NIQVJBQ1RFUl9TSVpFCQk4
CiAKKy8qIE1heGltdW0gdGltZSB0byB3YWl0IGZvciB0aGUgZGlzcGxheSBidWZmZXIgdG8gZHJh
aW4gKi8KKyNkZWZpbmUgTENEMlNfQlVGX0ZSRUVfVElNRU9VVF9NUwkxMDAKKwogI2RlZmluZSBM
Q0QyU19TVEFUVVNfQlVGX01BU0sJCTB4N2YKIAogc3RydWN0IGxjZDJzX2RhdGEgewpAQCAtNTUs
MTMgKzU5LDIzIEBAIHN0cnVjdCBsY2Qyc19kYXRhIHsKIAogc3RhdGljIHMzMiBsY2Qyc193YWl0
X2J1Zl9mcmVlKGNvbnN0IHN0cnVjdCBpMmNfY2xpZW50ICpjbGllbnQsIGludCBjb3VudCkKIHsK
Kwl1bnNpZ25lZCBsb25nIHRpbWVvdXQgPSBqaWZmaWVzICsgbXNlY3NfdG9famlmZmllcyhMQ0Qy
U19CVUZfRlJFRV9USU1FT1VUX01TKTsKIAlzMzIgc3RhdHVzOwogCiAJc3RhdHVzID0gaTJjX3Nt
YnVzX3JlYWRfYnl0ZV9kYXRhKGNsaWVudCwgTENEMlNfQ01EX1JFQURfU1RBVFVTKTsKIAlpZiAo
c3RhdHVzIDwgMCkKIAkJcmV0dXJuIHN0YXR1czsKIAorCS8qCisJICogR2l2ZSB1cCBpZiB0aGUg
ZGlzcGxheSBzdG9wcyBkcmFpbmluZyBpdHMgYnVmZmVyLiAgVGhlIHNsb3dlc3QKKwkgKiBjb21t
YW5kIGl0IGNhbiByZWNlaXZlIChjbGVhciBkaXNwbGF5KSB0YWtlcyBhYm91dCAxLjY0IG1zLCBh
bmQgdGhlCisJICogbGFyZ2VzdCB0cmFuc2ZlciBpc3N1ZWQgYnkgdGhpcyBkcml2ZXIgaXMgMTAg
Ynl0ZXMsIHNvIGEgc2FuZSB3b3JzdAorCSAqIGNhc2Ugc3RheXMgd2VsbCBiZWxvdyAyMCBtczsg
dGhlIHRpbWVvdXQga2VlcHMgYSBtYXJnaW4gb24gdG9wLgorCSAqLwogCXdoaWxlICgoc3RhdHVz
ICYgTENEMlNfU1RBVFVTX0JVRl9NQVNLKSA8IGNvdW50KSB7CisJCWlmICh0aW1lX2FmdGVyKGpp
ZmZpZXMsIHRpbWVvdXQpKQorCQkJcmV0dXJuIC1FVElNRURPVVQ7CisKIAkJbWRlbGF5KDEpOwog
CQlzdGF0dXMgPSBpMmNfc21idXNfcmVhZF9ieXRlX2RhdGEoY2xpZW50LAogCQkJCQkJICBMQ0Qy
U19DTURfUkVBRF9TVEFUVVMpOwo=
--000000000000cf67510661d29fde--
