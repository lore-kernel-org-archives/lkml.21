Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136997;
	b=PFaj4YffI9YdBaTTfoxvjbeWNe5CSYzjPbt5qYBZKwiv/hEpUr/0Yfrfor/z0Vl+9pGa
	 Z/txjF+DXtQvz5eLcIIhVKdMX/tR7n692aFT/dKkJx2cWwsuLlJ84p7+ykbuRuov4L4L0
	 tqQVnsg11YshiPcXGDOwp1cV1YMvHYlr3slvdc3KD2VVYAizJkGFobN8cYbCr1lLiTXBN
	 zRSNlwEcWVxHU24yvwsUu/ZZdWs33r/RF9W6cbijqiB4BMXB9YgnIBWCxMKswPAcRNBh4
	 SmYTaPVgv/CRoZZ1dM6wzM4EJZOzZ03RhYpwgoI4ZT5VkPpREn5dDZBgoe3d6u3KR8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=geFsewKfe0r+6SFd29yJ+Ldih1T8UDFOzcyuGULaIc8=;
	b=BRgB+dY1ykz3XuWbri5aCPb6OXG5s1bR43O7vw1eGw2fYsyFpANnz8ybpByu0UYmvdJI
	 AI3G2eh+ZCnAhkIxV9oJFSKmfCAJxAiPGeD3SVx3x/mONoa4V4dvD2B5oVOfWaOxm4VLA
	 sXXAe3wqXP5JUNUIV22cTG4oOQXja+klurXZUOO5DMRIJ+OZW8Q3s7b2GGN2FC0GXg1sl
	 DoOKmApLUTpuc21j1hVsfdRggtIxP4yrHoviiSB9HIcv0JNSxsCCIgzv1WFBXKIZV6Ol6
	 1NJ93qIXUMI74OaRbEbr6XRLBPEwNTlNyXYqnwcw23KrLTY1QD8IjPa7gUBMlil+kdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bHlBK1xQ;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B661D606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B661D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bHlBK1xQ
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c4d288b67ccso196557266b.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796136995; x=1796741795; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=geFsewKfe0r+6SFd29yJ+Ldih1T8UDFOzcyuGULaIc8=;
        b=bHlBK1xQ2+OY6kqBm1pS3lQHpJfOIZU9YC46VqYYBoWuKuhhR1IQ6GHwDwLd3yQV7X
         q30NkZjbuNW6iZoogvQ4rQg4fqG1JN/4yv29922AuQsZWHB9uanFRBdiRWmx0i9hAOMn
         c6O9LzGRiNthymyEah4SwuWoTXZRYY2M9mHih9mTnwbRGsRDhQLmURsQKKUpMe3flurK
         3IBI9uREpuBT+1F43FU6u/KmdsbmsbsJezXBo/2/AzsVKBsCx/D8/157Cj+cqeC9Pw91
         bdNVHiuDyUWiLTTvgP2R71WFII6JPUDuluUleevV30OFMTUOAmcc5TsCMTznitAL5+kb
         kuNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136995; x=1796741795;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=geFsewKfe0r+6SFd29yJ+Ldih1T8UDFOzcyuGULaIc8=;
        b=ESXye4AgAGqntGSaQ7IjB2z8xUR9A5CielLDqhwagBBn4GBnQoI8Bl9Lj58uhZ4hCQ
         3Q3zlQ/AyF5ESOZBNqU60Ax9V3fyOkguZF2m2S/i/3T6bEWAb47A2Re/KTMobqYlRrbr
         sM5NHjQjopcAfoQHN8VNZ+8razm93bVAD8JMiMIHjVbSRuquIJ7yIW6YKLuMFieD6A0j
         C4Ek9ErsHi+96XInFXfYf1M4ayCQAF1LM6vEHXpCVATWtXjubIxkAfsV4FZTZblzKZUs
         gzEku9N1sKPgQ6Y7mfzMbJFC6xqt/M1PRYFttdh6yzloY6KDm3F/PmQ0xKgt1QEfediw
         0WPA==
X-Forwarded-Encrypted: i=1; AL+hErHb9Ns0RRI1R/kDZsu4XwjRgDgUkwVN6Cd02F36xbXqr9eJqEdh1bBerUFDAlkUHjAdetuMsnFC6crtoN0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+j8XNF5I5emGMbN1cCbPQmk9lH3Iv+lUfHk1egEZyOVRcKy0bU
	ADt9XsPSvz5uBmrFpksYWVdojClr5x4AT1sOvP4HCdimZ1SUeU9guPjVs3RYGDduFCtaB7lDH4L
	xZA==
X-Received: from ejzp8.prod.google.com ([2002:a17:906:b208:b0:c50:516e:e261])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:365a:b0:c46:50c6:f737
 with SMTP id a640c23a62f3a-c513a88d971mr2406488566b.31.1796136994880; Tue, 01
 Dec 2026 06:56:34 -0800 (PST)
Date: Tue, 01 Dec 2026 15:56:22 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIABfgDmsC/0XMSw6DIBSF4a2QOy4JFx+tbKVxAHKpJFUpUNPEu
 PcSHTj8T3K+DRJFTwkU2yDS6pNf5hJ4YzCMen4R97Y0SCFblAL5lIkHXfaR3oFi4ta1xnbN3eg
 GodxCJOd/B/nsz470+RY5n+MFK3awKLuL1cFzJx9N0WqH2qr1UI1OxIdlmnxWTKCk2gwCqaqg3 /c/wTORWMYAAAA=
X-Change-Id: 20261201-mte-page-helpers-df6bd957ba51
X-Mailer: b4 0.14.3
Message-ID: <20261201-mte-page-helpers-v1-0-5aab4a7a7ebc@google.com>
Subject: [PATCH 0/3] Introduce MTE page tagging helper APIs
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Will Deacon <will@kernel.org>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	Marc Zyngier <maz@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, kvmarm@lists.linux.dev, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

(Based on my previous rework of the page tagging API [1])

This series aims to provide ergonomic wrappers of the MTE page tagging
interface, less errorprone for callers. It is a pure refactor leveraging
the newly introduced interface and decoupled from that series to avoid
interfering with it. By the end, the legacy mte_[zero_]clear_page_tags()
is removed.

[1]: https://lore.kernel.org/linux-arm-kernel/20261201-mte-page-api-v1-0-5e=
38d19462ea@google.com

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
Pierre-Cl=C3=A9ment Tosi (3):
      arm64: Introduce mte_tag_[clear_]highpage[s]()
      arm64: Introduce mte_tag_[clear_]folio()
      arm64: Remove mte_clear_page_tags()

 arch/arm64/include/asm/mte-tagging.h | 52 ++++++++++++++++++++++++++++++++=
++--
 arch/arm64/include/asm/mte.h         |  4 ---
 arch/arm64/kernel/cpufeature.c       |  2 +-
 arch/arm64/kernel/mte.c              | 12 ++-------
 arch/arm64/kvm/guest.c               |  4 +--
 arch/arm64/kvm/mmu.c                 |  4 +--
 arch/arm64/mm/fault.c                |  4 +--
 7 files changed, 59 insertions(+), 23 deletions(-)
---
base-commit: 012e4bc01e339a65dc7c59181b5efb33b171d12c
change-id: 20261201-mte-page-helpers-df6bd957ba51
prerequisite-change-id: 20261129-mte-page-api-f285a514f1ad:v1
prerequisite-patch-id: fc2943d14606f01e9594700b3b8e616a4e66d1d7
prerequisite-patch-id: 87fc04e73de4eaf7d0d5ab4be5718e362dc47409
prerequisite-patch-id: 0925d5cf3e744a9d6a71462a7198cfea73bb737c
prerequisite-patch-id: 1ef6c57e30b209f30577f98d8e289e77977964ed

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>

