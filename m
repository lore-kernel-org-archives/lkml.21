Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796406957;
	b=t4NWD1u18fCgMKQxPAB9Z4IA7nZItRdQrDh12hq5HAcxhX285yrARlC27C3PRiuQUr84
	 lh++XXtJ91cPC5SA7bGJtpgZQg6acZN/SJNGgy7LhgR8zTnve3BDdK0CbNb3VGfhQOpiZ
	 XRA7qxA4/LUBJWEYOrxq4ojEI5MBsY+JZ8cx7E3e70rrIngb/zLsFp5oVp858wQnAzVII
	 sButbzDuTbiMgWZIfTme7cX3MqqwHoVYVQWL9MUjS1EA27BnQUHdyTVFxBmHegljpbQVg
	 Pl9uRwETECI4rFsFZtffKTEGS8BHc3tKIeuziaB9C7AXnM8u3E+YpZ0mmTBFY9NQpCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=QAFFwDdLqwfS+bTk5iSJFHHWZo/s7s736zKDfv0snhs=;
	b=Vx5RCHs7F6xomeAFoFQ5BBkLNeEhXvr63XZcOo9O6XI8vYoCaQDDt0VQLySOi9tHXIOt
	 P5jkFfhSG7fDZ0rngx0VKlyczi/9ifILoynE5DnJfzqpe/picFs9F36HtlDcLcvQTJCki
	 bCCG8qp/RH39Nrf1FtcGzybAy9kCDyMZw6ULEfcz7mwcRBzEH7OaVoetvZRAVmardtGHg
	 VFFyNa6DrNr7melVutJ92kjiSKDi2FW5oReL0y9za6Mj0Hjr8V5GaWpUWHuwqa2I09rC2
	 LzG72dtHJipv306aAwfOQtsvU1eOn3wpvgQIWERlEP+oUf0OsDrrOL0gzA49DDLK9Ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bfVM7Sai;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C4A606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C4A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bfVM7Sai
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-92110499585so12042136d6.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:55:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796406956; cv=none;
        d=google.com; s=arc-20260327;
        b=epbNIAj3G4oXKX+NMTvqFtV1V25N74B4hCJUn6J2C62wPf2YY8dygSsTkeCwDfLuFY
         ZcFEbfVds6xEfjJFiBavDzfRX8MSIFG8c/rrzBWBDS1AnDBdnLpiR+GbntUGNUGmFEgM
         RWr3IodrzuEDKJHQOncStGU0abWfhcSzjrrDAXaY3q690Y0+GuhZI0vywHNUen1f+Nan
         Mh2IbO7+SX1vl5e2c3xChXvPGDY1Ide2GpziaiTqOOEQ+WzD34LhHwo8jYzy+jipwGO+
         1YRyQOYynTrrYX+uT2vEUYuYjhSYFWAxTBTJ2Ixo5//lQ6mra1zsxoX4xFN96tJShDXJ
         O8/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=QAFFwDdLqwfS+bTk5iSJFHHWZo/s7s736zKDfv0snhs=;
        fh=0BgVFb4E+YTKq/B7jdkKo6aixAgQwubb/JyxMpoFbyU=;
        b=nr16G9KppWi8HCKsm0iwsmSYmJvua9IrYDS38omgUu18YLSJXMvKo6nsUfiMi4oRyA
         35n4/P//RyCGQ2jibdl8l37q83LGo6AKGQMJDga3hKCYbE4U/PZmufR8rlxac8KSpzk5
         MJD3br31xtIYCEYngaJdjJ7J9u7nUKQ4qEa3ApzbDUY0qn/xP8kSkPR8H8ZeHfEPZGok
         8kQBMrIbCwnjhtdIIvaGYCy3/3t+w0AIMv4tMR6PFX4mkh7n8DcTXTz7XyzumLvKsxZa
         yrWXbEYxIjXO2Mk5yC4hXiBX82BV2KfOoZ8BC+X9OpYW424yXa9DRUfvQOZiGUxL3oTO
         z/yw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796406956; x=1797011756; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QAFFwDdLqwfS+bTk5iSJFHHWZo/s7s736zKDfv0snhs=;
        b=bfVM7SaiS4qn539QyRcVry1b3z897Nckvb6dtdzNTZrjNaWtfooRLzwbG1O05Pz2UR
         YuC2MibED1A6xhGuZ0Ot3J4IgbFkYLzQI6cJ2rPxueiJEPGet3Lvb9yy05RM67LrgVQ1
         Mg0axNKp19FgR9jfZvM9crtXBZCOWZEXybN6FMcxUGuOSJ7058+i6YTPaWEXSKniUkhV
         8X3qHP27qqAw8XevnRRa5sTkhZeQzj5JeMc2mBJd7t0PHXIX5rSx+z6CzEMG9C2gblT0
         Q0TFCORFD2ZPvcH/BPSutxhzjTnIkHP3qTFXDcLta6lNFn2gixUuAuycxGry0F2bwzTY
         nzMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406956; x=1797011756;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QAFFwDdLqwfS+bTk5iSJFHHWZo/s7s736zKDfv0snhs=;
        b=MoB9Qz0AWx9eFwtYqyvhdwIbjwrnHqe8siELYtcHDfA1uGDS1TIbNmT/Rv6Vbyq/wR
         6/LAcAJHNgnvYKP9VVIwHdyohzRaW9fMRcEMuL9bTILrDRTusxSwM/U2VlxjndmFhv7F
         HKRrMESlC+a7EV9I+IApY9dRYrSxa0PDY9tJURv2OoJYr62WgAVYBvcjCPl6Y+DEfeSj
         lP9MqyKqGJLF6fadGKx7Yj2wrD6yXpvkdwaGgL6LfyWHszBdZvCTOqehhWyg+RyFegnU
         So+aklWWLjIqwyycw+drq7sriTL07T1joSnKFryqD/uUmLCVcRjizRSNLxGmvOOZQIn9
         20WQ==
X-Forwarded-Encrypted: i=1; AL+hErHq+Xdw1lL7woXy5hpTOag6TzXpizLZ9SMwyV30t0Gc5MAOgCxhnGwLuEfVhmsR4LcWBFdEt/vr1ak2lhU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFH0huuoX3s0k0IyNpjGgLlkiE9SoSC9oT9Pl3yhdg3g3/PYqYe
	pYUTFkEnf36oRSlaO8+8h3OFaERZkNDDdm2kak0nUH1bPN/SbzoFA/QNP+h6gM3dY7qqN6KaM52
	vfywAGNQYS+1T+rRQDmzH+cVc72naHYl/Tv3vPBw=
X-Gm-Gg: AZFdTZcG8sc74nMwiiu5mi3f+8REPkvF0FKJV0V48xQsK5bMdst3Qpt/xhAEe2qZe3K
	OVGO21A7RgpGy+ysoQEq2v5eDNw47wgeWANbDgswO9NPFPvkvh9J3/ruCntyGEoG7w4zilt0Cel
	lDSAbT52mk+gL2mL6fHjxISzF+AuVtoG8uDda5pVPBUx5Jv3DUQXwRe+KdvbhJxx+SBmuiaLLM6
	sLtae9mla2juckjH1c75IrDOarQTbDYEP/y++CsucJxG1w+zfpnZ8g41uBoiNJ118Te0URwRgsr
	5wo43CCC1AC2SokgJ+bB18ibrwMfWv9wAd4vqwlv+hiqgW73kNU22gk5HgNltofqRl4qjoR1+el
	XC0KCPU0QgvkEBeqvAXu+271o/+E5M9UwOeXWuFAemwA9DgTT/KQ4iqx0frSgCRDiyYjPbrieYx
	R39q0GlHEMQhYXt2pc3hyAOlHClxFH+g/AK4JjhLFgpKe4Qmn8WW5dEKtSwHQvHEt0X8W9vcKJH
	UCXnKYKAQh5qir/NB1z+btB5itk4+2aqkzIz0UWX/TU+r/yBuH1SZAfm9gR
X-Received: by 2002:a0c:e01b:0:b0:921:f03f:b6fe with SMTP id
 6a1803df08f44-921f03fbb37mr2215446d6.1.1796406956021; Fri, 04 Dec 2026
 09:55:56 -0800 (PST)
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
Date: Sat, 5 Dec 2026 00:55:43 +0700
X-Gm-Features: Aa3M54qVFx9KxpwP42D2iZDH7nZuKfeZbsqsXt1ft_t38x91SekJUMbf_rNiAd0
Message-ID: <CABTfK2qU9i+1kmPsh_n8kni=ruTTG31RSpy--dzYs0EgdPX2Nw@mail.gmail.com>
Subject: [PATCH 0/5] auxdisplay: five small fixes for linedisp and lcd2s
To: andy@kernel.org, geert@linux-m68k.org
Cc: robin@protonic.nl, linux-kernel@vger.kernel.org
Content-Type: multipart/mixed; boundary="0000000000007cec940661d29654"

--0000000000007cec940661d29654
Content-Type: text/plain; charset="UTF-8"



--0000000000007cec940661d29654
Content-Type: application/octet-stream; name="0000-cover-letter.patch"
Content-Disposition: attachment; filename="0000-cover-letter.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mx9ab6f90>
X-Attachment-Id: f_mx9ab6f90

RGF0ZTogRnJpLCA0IERlYyAyMDI2IDE3OjI4OjUzICswMDAwClN1YmplY3Q6IFtQQVRDSCAwLzVd
IGF1eGRpc3BsYXk6IGZpdmUgc21hbGwgZml4ZXMgZm9yIGxpbmVkaXNwIGFuZCBsY2QycwpNSU1F
LVZlcnNpb246IDEuMApDb250ZW50LVR5cGU6IHRleHQvcGxhaW47IGNoYXJzZXQ9VVRGLTgKQ29u
dGVudC1UcmFuc2Zlci1FbmNvZGluZzogOGJpdApUbzogQW5keSBTaGV2Y2hlbmtvIDxhbmR5QGtl
cm5lbC5vcmc+LAogICAgR2VlcnQgVXl0dGVyaG9ldmVuIDxnZWVydEBsaW51eC1tNjhrLm9yZz4K
Q2M6IFJvYmluIHZhbiBkZXIgR3JhY2h0IDxyb2JpbkBwcm90b25pYy5ubD4sCiAgICBsaW51eC1r
ZXJuZWxAdmdlci5rZXJuZWwub3JnCgpUaGlzIHNlcmllcyBmaXhlcyBmb3VyIHNtYWxsIGJ1Z3Mg
aW4gdGhlIGNoYXJhY3RlciBsaW5lIGRpc3BsYXkgY29yZSBhbmQKaXRzIHVzZXJzLCBwbHVzIG9u
ZSBpbiB0aGUgbGNkMnMgZHJpdmVyLgoKIC0gbGluZWRpc3BfYXR0YWNoKCkgbGVha2VkIGxpbmVk
aXNwLT5tYXAgYW5kIGxpbmVkaXNwLT5tZXNzYWdlIHdoZW4gaXQKICAgZmFpbGVkIGFmdGVyIGFs
bG9jYXRpbmcgdGhlbQogLSBsY2Qyc193YWl0X2J1Zl9mcmVlKCkgaGFkIG5vIHVwcGVyIGJvdW5k
LCBzbyBhIGRpc3BsYXkgd2hpY2ggc3RvcHBlZAogICBkcmFpbmluZyBpdHMgYnVmZmVyIHdvdWxk
IHBpbiB0aGUgY2FsbGVyIGZvcmV2ZXIKIC0gbWFwX3RvX3NlZzcoKSBhbmQgbWFwX3RvX3NlZzE0
KCkgcmV0dXJuIC1FSU5WQUwgZm9yIGFueSBieXRlID49IDB4ODAsCiAgIGFuZCB0aGUgc2VnbWVu
dCBkcml2ZXJzIHNlbnQgdGhhdCB0cnVuY2F0ZWQgdmFsdWUgdG8gdGhlIGhhcmR3YXJlLAogICBz
aG93aW5nIGEgZ2FyYmFnZSBiaXRtYXAgaW5zdGVhZCBvZiBhIGJsYW5rIGRpZ2l0IChzZWctbGVk
LWdwaW8sCiAgIG1heDY5NTksIGh0MTZrMzMpCiAtIGFuIGVtcHR5IG1lc3NhZ2Ugd2FzIHJlYWQg
YmFjayBhcyAiKG51bGwpIgogLSBkaXNhYmxpbmcgc2Nyb2xsaW5nIGF0IHJ1bnRpbWUgbGVmdCB0
aGUgbGFzdCBzY3JvbGxlZCB3aW5kb3cgb24gdGhlCiAgIGRpc3BsYXkKClRoZSBpbnB1dDogeWVh
bGluayBlcXVpdmFsZW50IG9mIHRoZSBzZWdtZW50IG1hcHBpbmcgZml4IGlzIG5vdCBwYXJ0IG9m
CnRoaXMgc2VyaWVzLCBpdCBnb2VzIHRvIGxpbnV4LWlucHV0IHNlcGFyYXRlbHkuCgpUZXN0aW5n
OiBidWlsdCB3aXRoICJtYWtlIFc9MSIgb24geDg2XzY0IGFuZCBVTUwsIGNoZWNrcGF0Y2ggLS1z
dHJpY3QKY2xlYW4uICBUaGUgbGluZWRpc3AgY2hhbmdlcyB3ZXJlIGV4ZXJjaXNlZCBhdCBydW50
aW1lIG9uIFVNTCB3aXRoIGEKZHVtbXkgbGluZWRpc3AgZGV2aWNlIGRyaXZlbiBvdmVyIHN5c2Zz
OyB0aGUgbGNkMnMgY2hhbmdlIGlzIGNvbXBpbGUKdGVzdGVkIG9ubHksIG5vIGhhcmR3YXJlIHdh
cyBhdmFpbGFibGUuCgoK5q2m6Ziu5rOw57atICg1KToKICBhdXhkaXNwbGF5OiBsaW5lLWRpc3Bs
YXk6IGZpeCBtZW1vcnkgbGVhayBvbiBhdHRhY2ggZXJyb3IgcGF0aHMKICBhdXhkaXNwbGF5OiBs
Y2QyczogZml4IGEgcG90ZW50aWFsIGluZmluaXRlIGxvb3AKICBhdXhkaXNwbGF5OiBibGFuayB1
bnJlcHJlc2VudGFibGUgc2VnbWVudCBkaXNwbGF5IGNoYXJhY3RlcnMKICBhdXhkaXNwbGF5OiBs
aW5lLWRpc3BsYXk6IGRvIG5vdCBwcmludCAiKG51bGwpIiBhcyB0aGUgbWVzc2FnZQogIGF1eGRp
c3BsYXk6IGxpbmUtZGlzcGxheTogcmUtcmVuZGVyIHRoZSBkaXNwbGF5IHdoZW4gc2Nyb2xsaW5n
IGlzCiAgICBkaXNhYmxlZAoKIGRyaXZlcnMvYXV4ZGlzcGxheS9odDE2azMzLmMgICAgICB8IDE2
ICsrKysrKysrLS0tLS0tLS0KIGRyaXZlcnMvYXV4ZGlzcGxheS9sY2Qycy5jICAgICAgICB8IDE0
ICsrKysrKysrKysrKysrCiBkcml2ZXJzL2F1eGRpc3BsYXkvbGluZS1kaXNwbGF5LmMgfCAzMiAr
KysrKysrKysrKysrKysrKysrKysrKysrLS0tLS0tCiBkcml2ZXJzL2F1eGRpc3BsYXkvbGluZS1k
aXNwbGF5LmggfCAzMSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKIGRyaXZlcnMvYXV4
ZGlzcGxheS9tYXg2OTU5LmMgICAgICB8ICA4ICsrKystLS0tCiBkcml2ZXJzL2F1eGRpc3BsYXkv
c2VnLWxlZC1ncGlvLmMgfCAgMiArLQogNiBmaWxlcyBjaGFuZ2VkLCA4NCBpbnNlcnRpb25zKCsp
LCAxOSBkZWxldGlvbnMoLSkKCg==
--0000000000007cec940661d29654--
