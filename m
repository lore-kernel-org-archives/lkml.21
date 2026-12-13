Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797129234;
	b=21EW95EJA7CbuGXEDHchlWFyv79YE8+elg0BesCfcuG/gndJ05et9OIyXonYrpgruJ6o
	 TpAIJZEjsq6xR5/X28eDi1FxRAdfB2lcIN3H9I1YpwwmbCkNX8T3Gq4x7vlaixTfMKLcu
	 bGetq+hhSZY3rm/du6zb9pO9Hi9czqJhLS5pZ7et3+r/gOiEtqnXnj41bzjfjfEWbiKEj
	 uAnZakNxUax0UxI1snuTAtR1g9erEzcFrZsKNzKBNkZg7RMJ84kVH6p3i+593VwAloGxb
	 zDqoyArQOcfdfjn3P6fziG/vEUERx5i1SmzeCGjs34z2OCBcgFS2U3VhqAuCoi0LSmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=vEJ8pcMxj6GuAcLdjMcCV0vCqxg/XF3pCVrsFABbwys=;
	b=e6k3a13G17BNIuRLSHgWoQfStmZZei3d/C1FySQlOGUsd0qIR+Qj4p2LTuRlJpkhy6zg
	 9NHEm3ZBMZaweq9ZbkRXQFlpAt4BMu2hvlkJrIAzI6oTsncpEL/ykzLLnuaJkmWl2GwHa
	 4QqakqHxBdpRCEN0KVjyKwnOGdTb35Fx0tFrjsbLXGTBSBkjqt1IJXe9AoPS+92cAfwEh
	 oeVo6rpKXRlDbwLfLJGRlLNOPTNrKjgyqkbhX20HFUsBGYnOZpvR+RX1jyENHR6L44s+/
	 z3zMfD/d+sIpwc4YB2/jtmBT+M2RaAh+3XKRaNJXeemOOc8FLefTJKr3f+Uw8bEkkdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMmDZy2I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 070CE606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 070CE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMmDZy2I
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4d28f75d62so341109766b.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 18:33:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797129232; cv=none;
        d=google.com; s=arc-20260327;
        b=aT7hQVbz2/yMXM7KMfYKmUVN8Ag+cdYJKNoiG4K/ZPbCKahy4C2+TyXOjF8LOCG+Bo
         FMz9Pd136X3GX+rxMsseZ+G3wTzVwzmrCzLYtF6BtZQW0DD04HM3hnIss/GWyb768Eib
         Ybt6aNHwoCNueWMTW/orieOp586Sb7R2XCTW4W30i31YXDt/bjN1Y1dYRD5Tj0/fPMqB
         ++HamSbCbb6f2ioyekFkX2KDkFT+WzSnMsW/cB7V3LU8NvbErv6a328dPSFS9QwXNnfh
         Tj79C2+a0plPfXPptDXaRsFGP4MgaCjjYXpBLgsi7sF4pkQLeJaHTiNlvnOhqbkQdD8C
         c0qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=vEJ8pcMxj6GuAcLdjMcCV0vCqxg/XF3pCVrsFABbwys=;
        fh=hY7n8thycoE8wkDLrAOADmUy3PSQcxwtMhORkE2+qgE=;
        b=r8orVFyJExJIRPVP4kfoiWI9ftROa+hAfCnY/Kdq79bb4pGR9D5SC55fwXA8JRoHh4
         K455eLnsG0cVkLnJ6hppYODq7vh1CxuEPy+VEpXiAlXMNTzCJKC9h6IFezeLCdtAd1Rs
         7OjowPhh4jDp3r4yC0N6X1QCA7qkVjlnd2nIWBQMFFM4xavln1MQeAPc3EpkEMMxf8Oe
         An1RJuAa3Fn7v67oeP0Pozbmu88TjZmfU/FUzsiqntZ1P6zeGvkbc2ZA9St0E9lkVyxF
         N8ATI2aDAb9ufuleNbWj0B9exOZfXuCi9ItCkQalgjADXCieMgsBouudKW0+pkCNO6VA
         AgFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797129232; x=1797734032; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vEJ8pcMxj6GuAcLdjMcCV0vCqxg/XF3pCVrsFABbwys=;
        b=hMmDZy2In///saOhtyYrNenGd02BFs6q4ggYE2AmS80m+ke959XAAl40nx0hQ8FyQp
         NRmWvKyAnsXlsJLx1fJJ2EZbyR5yJUXfQvWyvnnp1M5igwqs5jsbjZrIRORIcZ7CJ5kD
         knotDySAI0Afjvzi9H3CkzkpuQz1XUR0rMRxLztCGW7kicfBioGmFEWWXSWcTKAyrVIs
         j6ZwLbDvtvJvBZB4/RvafvGdYqGXgFkL2/ZV0my5h6LqNiQ4GQs0IRxy4GWXqllQlfLy
         zSKdomtBZ7ogq/YuFRKUJiIisUUHi+uWcwW3J+NdZ3Hfkbt5/GnHgB0pV/EjQrK/7FiH
         0Lng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797129232; x=1797734032;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vEJ8pcMxj6GuAcLdjMcCV0vCqxg/XF3pCVrsFABbwys=;
        b=fkiq3MoMzA4a1lLrEHWw6D6ld6i9oUek99GueN3uLFWKsrCWD+bBbhstJvZyvN41ww
         royKkVsEBMeGoMbIHo0mQ6TQKzJYPHzDv4qRYUrIrIADCs+SNp+Pbq4SXcvQ3J8rhnO+
         jFS3b7FZQwSOiY1MQUc0tOOC6XfcJMvZhcytJ4CgZ9QMZWc1flzBLs9pgv60yfqTEZE2
         mfECdz1MISN5uXV0mEkRcuoOhqXFWtdde5KtMaJY112ePUk6N9Jkp1ULoVGBaN5NSX/1
         prXGObsPdGCBs58zMNhzAV9+YvCUU68+usJz5Govak0tN7nJVibPxnzNiaBTn8nB+S0q
         SXOw==
X-Forwarded-Encrypted: i=1; AL+hErH5PGk3aIhDn6BYgo6YL7heq2OIvakdzI3V7SUsqJiPQOnqZBY7Qtr/kPWy6JiKytQNK3DZNvkQXQfyHTE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlA3rehpGFug89IjOT5RGN92FiaPafwRqnCbxXkMZZWoWozEv8
	UbK1MtdKqq1NA030lsn8u+ghQg4ZEKlBfczI2htu6+uY1Dqy/Sjkhlv9YZefR3tEwuaR0vYgdVH
	/xBWFC3Xdu2gy742Pt7E+NhlyJWRX6rBJAQE5hvw=
X-Gm-Gg: AZFdTZcZjtI/ZZdE9x9gLNpV79c63KOmuCdqkJHunktwHENAHhmjiMkQt/Ovr1bcICx
	x19Hh8h/bGOgs5WByLGToka+IaxbUkFyjaH/TENM6k6tg9GEAHnBsV6l9EAkPVrH9c+ArPQJM6j
	frM4siloH32jdBeWFw1MRbHebC8D/r2qXSzQfR5ySrZWmaJvS6PwJ4wWik9MFYVALpOp+68TJBO
	gDRF3RfuQJvIoxcVzWAnPBxAAYzxWVG7c4hyTtD+z0eypXRKyEyPYtZnwTSDFYkRrGX6MYeA+OR
	eRLXt61P7dBs7uc2Y7aWCr0fOirQsqC+gz2AH33ghSW1JXOlTaIjiKuf6Itg/qSy7Nv4TOJOLxG
	bECptfbYYvEQ5UqVNnfOxNBaO5bROpf1CvFxPrcY=
X-Received: by 2002:a17:907:3d8c:b0:c55:ce7f:e2f7 with SMTP id
 a640c23a62f3a-c55f3853377mr130206866b.13.1797129232063; Sat, 12 Dec 2026
 18:33:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Davi <daviazevedopessanha@gmail.com>
Date: Sat, 12 Dec 2026 23:33:40 -0300
X-Gm-Features: Aa3M54pEhwW2wWx_H4g3fPR1MyWhpFPHy-BEbdo_jrGpEheEZ5k8e8G5CHP7J6o
Message-ID: <CAFvbL31N71EaUp8GLj8YLUyHAEstQvm8m-YkNdQ2=80cwxAR0g@mail.gmail.com>
Subject: [RFC PATCH] ACPI: x86: Override I2CD status on VAIO VJFE69F11X-B0321H
To: rafael@kernel.org
Cc: lenb@kernel.org, linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	hansg@kernel.org, heikki.krogerus@linux.intel.com
Content-Type: multipart/mixed; boundary="0000000000007e58d806627ac160"

--0000000000007e58d806627ac160
Content-Type: text/plain; charset="UTF-8"

The VAIO VJFE69F11X-B0321H with BIOS V1.24.X reports the I2CD
controller as absent while its TPDD touchpad child reports present.
Without a platform controller, the in-tree I2C HID drivers cannot
register the touchpad.

Hardware is Positivo Bahia - VAIO VJFE69F11X-B0321H, board VJFE69B,
Ryzen 7 5825U (AMD family/model 0x19/0x50), AMI V1.24.X dated
2025-06-19.

Static ACPI analysis found that I2CD._STA requires TSOS >= 0x70 and
IC3E == 1. TPDD._STA separately requires TPOS >= 0x60 and THPD == 3.
In the control boot, firmware status was 0 for I2CD, with no platform
node, while TPDD reported 15. The initial TSOS and IC3E values were
not measured.

The physical A/B used the same Fedora-prepared 7.3.8 source and
identical resolved configuration, with different release suffixes
and local signing keys. The prepared command lines had no explicit
acpi_osi argument. Secure Boot remained disabled. Neither
amd_i2c_enable nor v4l2loopback was loaded. These were not official
Fedora-signed kernels.

The control had no I2CD platform device or touchpad event node. With
the override, the I2CD DesignWare adapter, TPDD i2c_hid_acpi client
and hid-multitouch Mouse/Touchpad devices registered. A repeated
five-second input test on the 0911:5289 Touchpad node counted 0 bytes
hands-off and 30480 bytes during finger movement. An earlier run
counted 13680/21696 bytes and was inconclusive. I2CE/F remained absent.
These are photograph transcriptions and physical observations, not
raw logs; cropped paths have not been reconstructed.

Override only I2CD on the tested CPU, product, board and BIOS
version/date. Retain the exact CPU, path and four DMI checks used in
the tested build. The candidate changes only the source comment
relative to that entry. It neither writes the firmware presence
fields nor explicitly invokes RSET, and leaves all children and
siblings to their existing methods. Successful enumeration does
allow the normal drivers and firmware power callbacks to operate.

The A/B supports enumeration and touchpad activity, not which parent
firmware condition caused absence. Clicks, gestures, suspend/resume
and long-term stability remain untested. Secure Boot and EAC
eligibility have not been established.

Link: https://bugzilla.redhat.com/show_bug.cgi?id=2597506
---
Hello,

Tool-use disclosure: AI coding assistants GPT-6.3 Astra and GPT-6.1 Sol
assisted with ACPI source analysis, the narrowly matched quirk, test
automation and this message. GPT-6.3 Astra played a fundamental role
in developing the fix and preparing and validating the experiments;
GPT-6.1 Sol assisted with subsequent review and submission preparation.
The requests were to diagnose native touchpad enumeration, minimize
the workaround to I2CD and check it against kernel source and A/B
evidence. I performed the physical tests reported above. Automated
checks covered patch application, style and laboratory boot.

This is an RFC for early guidance, not a request for stable inclusion.
No Signed-off-by or Tested-by tag is asserted in this review draft.
A genuine contributor DCO sign-off is still needed before a
merge-ready submission.

Are override_status_ids and this conservative match appropriate?
Would you require a different way to constrain the quirk or specific
PM tests before considering it? The four DMI slots are occupied by
product, board, BIOS version and date; there is no additional vendor
check. I have not generalized it to other BIOS revisions.

The Fedora bug also requests an early officially signed test build
while upstream review proceeds. VAIO has been asked for firmware
guidance; no firmware correction is confirmed.

Patch application was checked against mainline commit
239844758791b9204d574c61f67b87e9a08c6b43. That mainline revision has
not been built or physically tested. The patch also applies to the
exact Fedora source used for the A/B.

The original patch is attached to preserve its whitespace and formatting
for this preliminary review.

Thank you,
Davi Azevedo Pessanha

--0000000000007e58d806627ac160
Content-Type: application/octet-stream; name="vaio-i2cd-presence.patch"
Content-Disposition: attachment; filename="vaio-i2cd-presence.patch"
Content-Transfer-Encoding: base64
Content-ID: <>
X-Attachment-Id: 

U3ViamVjdDogW1JGQyBQQVRDSF0gQUNQSTogeDg2OiBPdmVycmlkZSBJMkNEIHN0YXR1cyBvbiBW
QUlPIFZKRkU2OUYxMVgtQjAzMjFICgpUaGUgVkFJTyBWSkZFNjlGMTFYLUIwMzIxSCB3aXRoIEJJ
T1MgVjEuMjQuWCByZXBvcnRzIEkyQ0QgYXMgYWJzZW50CndoaWxlIGl0cyBUUEREIHRvdWNocGFk
IGNoaWxkIHJlcG9ydHMgcHJlc2VudC4gV2l0aG91dCBhIHBsYXRmb3JtCmNvbnRyb2xsZXIsIHRo
ZSBpbi10cmVlIEkyQyBISUQgZHJpdmVycyBjYW5ub3QgcmVnaXN0ZXIgdGhlIHRvdWNocGFkLgoK
QW4gQS9CIHRlc3Qgb24gdGhlIHNhbWUgRmVkb3JhLXByZXBhcmVkIDcuMy44IHNvdXJjZSBhbmQg
cmVzb2x2ZWQKY29uZmlndXJhdGlvbiBzaG93ZWQgbm8gSTJDRCBwbGF0Zm9ybSBkZXZpY2UgaW4g
dGhlIGNvbnRyb2wuIFdpdGgKdGhpcyBvdmVycmlkZSwgdGhlIG5hdGl2ZSBEZXNpZ25XYXJlIGFk
YXB0ZXIsIGkyY19oaWRfYWNwaSBjbGllbnQKYW5kIGhpZC1tdWx0aXRvdWNoIGlucHV0IGRldmlj
ZXMgcmVnaXN0ZXJlZC4gQSByZXBlYXRlZCBpbnB1dCB0ZXN0CnJlcG9ydGVkIG5vIGJ5dGVzIGF0
IHJlc3QgYW5kIDMwNDgwIGJ5dGVzIGR1cmluZyBmaW5nZXIgbW92ZW1lbnQuCkJvdGggZXh0ZXJu
YWwgd29ya2Fyb3VuZCBtb2R1bGVzIHdlcmUgYWJzZW50IGFuZCBTZWN1cmUgQm9vdCB3YXMgb2Zm
LgoKT3ZlcnJpZGUgb25seSBJMkNEIG9uIHRoZSB0ZXN0ZWQgQ1BVLCBwcm9kdWN0LCBib2FyZCBh
bmQgQklPUyByZXZpc2lvbi4KTGVhdmUgY2hpbGQgbWV0aG9kcyBhbmQgb3RoZXIgY29udHJvbGxl
cnMgdW5jaGFuZ2VkLiBUaGUgcXVpcmsgZG9lcwpub3Qgd3JpdGUgdGhlIGZpcm13YXJlJ3MgcHJl
c2VuY2UgZmllbGRzIG9yIGV4cGxpY2l0bHkgaW52b2tlIFJTRVQuCgpUaGUgQS9CIGVzdGFibGlz
aGVzIGVudW1lcmF0aW9uIGFuZCBpbnB1dCBhY3Rpdml0eSwgbm90IHdoaWNoIGZpcm13YXJlCmNv
bmRpdGlvbiBjYXVzZWQgYWJzZW5jZS4gQ2xpY2tzLCBnZXN0dXJlcyBhbmQgc3VzcGVuZC9yZXN1
bWUgcmVtYWluCnVudGVzdGVkOyB0aGlzIGlzIGEgcmVxdWVzdCBmb3IgcmV2aWV3IHJhdGhlciB0
aGFuIGEgc3RhYmxlIGJhY2twb3J0LgoKTGluazogaHR0cHM6Ly9idWd6aWxsYS5yZWRoYXQuY29t
L3Nob3dfYnVnLmNnaT9pZD0yNTk3NTA2Ci0tLQpObyBEQ08gc2lnbi1vZmYgb3IgVGVzdGVkLWJ5
IHRhZyBoYXMgYmVlbiBmYWJyaWNhdGVkLiBUaGUgY29udHJpYnV0b3IKbXVzdCBzdXBwbHkgYSBy
ZWFsIHNpZ24tb2ZmIGJlZm9yZSBhIG1lcmdlLXJlYWR5IHN1Ym1pc3Npb24uCgogZHJpdmVycy9h
Y3BpL3g4Ni91dGlscy5jIHwgMTEgKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAxMSBpbnNl
cnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9hY3BpL3g4Ni91dGlscy5jIGIvZHJpdmVy
cy9hY3BpL3g4Ni91dGlscy5jCi0tLSBhL2RyaXZlcnMvYWNwaS94ODYvdXRpbHMuYworKysgYi9k
cml2ZXJzL2FjcGkveDg2L3V0aWxzLmMKQEAgLTE3NSw2ICsxNzUsMTcgQEAgc3RhdGljIGNvbnN0
IHN0cnVjdCBvdmVycmlkZV9zdGF0dXNfaWQgb3ZlcnJpZGVfc3RhdHVzX2lkc1tdID0gewogCQlE
TUlfTUFUQ0goRE1JX1BST0RVQ1RfRkFNSUxZLCAiWU9HQVRhYmxldDIiKSwKIAkgICAgICB9KSwK
KworCS8qCisJICogQklPUyBWMS4yNC5YIGhpZGVzIEkyQ0QgYWx0aG91Z2ggaXRzIHRvdWNocGFk
IHdvcmtzIHdoZW4gZW51bWVyYXRlZC4KKwkgKi8KKwlQUkVTRU5UX0VOVFJZX1BBVEgoIlxcX1NC
Xy5JMkNEIiwKKwkJCSAgIFZGTV9NQUtFKFg4Nl9WRU5ET1JfQU1ELCAweDE5LCAweDUwKSwgewor
CQlETUlfRVhBQ1RfTUFUQ0goRE1JX1BST0RVQ1RfTkFNRSwgIlZKRkU2OUYxMVgtQjAzMjFIIiks
CisJCURNSV9FWEFDVF9NQVRDSChETUlfQk9BUkRfTkFNRSwgIlZKRkU2OUIiKSwKKwkJRE1JX0VY
QUNUX01BVENIKERNSV9CSU9TX1ZFUlNJT04sICJWMS4yNC5YIiksCisJCURNSV9FWEFDVF9NQVRD
SChETUlfQklPU19EQVRFLCAiMDYvMTkvMjAyNSIpLAorCSAgICAgIH0pLAogfTsKIAogYm9vbCBh
Y3BpX2RldmljZV9vdmVycmlkZV9zdGF0dXMoc3RydWN0IGFjcGlfZGV2aWNlICphZGV2LCB1bnNp
Z25lZCBsb25nIGxvbmcgKnN0YXR1cykKIHsK
--0000000000007e58d806627ac160--
