Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136604;
	b=ASmuCWdJxAm1XfjEijeDkBZ4xwqjCdjX8HYQgcNrY3PHvwCvo9S1Xyt7uqJSejZ786AE
	 wGDSA6nQ+ju1++vRZKAq73Tts/+oqH+w5rngaiV19fZ0ZkUCAk1cGq/lS7JaKrx6zQZX8
	 RmPmLMRnrpY26z4c51OfvseV60ORzQ8smBbCmcV1Xg14OmAY+HBgV8c1fKxAeujpyI4yy
	 WmctIQYhqq48UYshTCWKAfYWMJtF5Aj2ogS/QDNB9tOj8ECbpSarfMb9slgDYaKSEkjoh
	 fXmsrCd49f2Nt9EG2xr5OndAZRsWUkOnfDEBUnt28Z2TJNsmI3f1NVN9JSoSnbzEJLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=jeE5xu6qS2qaZmMzkwBzdcW4LVwAMUhrCkndGWv77PE=;
	b=gWa0L+UQHBsSTC6Z3+CmwTWxFV6HbVJAK/C0NtTYXjX42803DR6ZXqb5DRiel6Zp8PVE
	 EVpi6SpC/UaP6PzmGxWsh5GzSXHy/3v3ZO0Lzm1lATW3cLB5vxViWkHTtD3A+lzL3UK/T
	 /Iwbwa87QsHLcuB6Av40/F80FasbOP71U6cQkOCdj5zpOV9Hr3c/3soHExclhD/gbWAgK
	 S24Z9oU/5oC4f3g01IHdZ64Esf9TVkVig+k8GayJdsdmR96L/lXSK7cpeODvt6HuXrvLI
	 zwDuxxy4kIZL8JzlUnZU4GVhZLVMxr4rKa4XlsLSABOxlCi281m1qYBMZgGlIaijqcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lih7vjGR;
	arc=none smtp.remote-ip=209.85.208.199
Received: from mail-lj1-f199.google.com (mail-lj1-f199.google.com [209.85.208.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11DE8606A335
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11DE8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lih7vjGR
Received: by mail-lj1-f199.google.com with SMTP id 38308e7fff4ca-3af91c8557bso8593771fa.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796136602; x=1796741402; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jeE5xu6qS2qaZmMzkwBzdcW4LVwAMUhrCkndGWv77PE=;
        b=lih7vjGReyhBk1iPjvjvamXlsdqt+gGrD1WcczjNCKA1NNWtg5AfYa1hXM42tzjJlH
         kU5Dnb2qQckWZkMCkL4jSFFBfr4TAAc9aNZ4GoKBalVoew+cENX49z2gWbtVf7f8bj/D
         Lu2VJNlAq9VqTSrmJSPWnRmQzDeMxqFerdbfaVVFw+Y7OiYPgEHjiu7eqAMej1JKydZ2
         PQtOA101t9pNzqnbgqkBIvIpsBln5wF1hlB0Qe9eHFbju8TR8r0L9w/5yUXiDzuYXcfv
         PFS86Y8BZEoJikLPUPwa9qRQZfiD+02BloaJZ2U+dtu1QuTnwxN8OrwyWipgieestryW
         MYsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136602; x=1796741402;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jeE5xu6qS2qaZmMzkwBzdcW4LVwAMUhrCkndGWv77PE=;
        b=DFxCqlf1Pzhtfi5gzFT+jqFIEdE5e31zIQLkTHRBvn/gyFhMDNROZkCRdsDInG25Z1
         Bj6Tu0ChaYiQTPkRzrGLMHGOpBfcSW21JiPpfLwPNkAwBkyY3Bmkz/W36m4sZzQQu4mR
         0M7EDaZCEt885RJPkmq9yu0OkMXiVEHTlC8NHCy56TupYmYtqiETX5Ery1bw9XDBwo2M
         aVWnSzaTBylXouL6oW6vhd9mRVi3ddke6XiO+XI86cWVHdGYkZSiAe9/4pT10gxr+Y2L
         tvOMdoX/K4Jc9Ox4aJ03UbX1fEx09TL1TK8t+fVjcNdQ7xmSXoaoRFMAdStmAlxZZvCB
         tFgA==
X-Forwarded-Encrypted: i=1; AL+hErG0eTjbVkWJRHuMOq359jAcpQvZvV9UJCoiDhAnos0K9kwBOKLEZDy7GZf3yI84VdRc54JKCk0u8UBr3W0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+u0U60OrhwyCh6VKjxrqGfg3r+7yup1a8m42/0OPn0LCbIcUm/
	lkUbQl49hpiwUiMBcF5b/+u6vDSpMwwEOXH7cUKe3tpieyMwQEBivmjGrtgN94KZPZa9MPL1qAw
	efg==
X-Received: from ljhx17.prod.google.com ([2002:a2e:8811:0:b0:3ab:4a7c:7a5a])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:651c:31d4:b0:3a8:bd3d:546d
 with SMTP id 38308e7fff4ca-3ae7f996d37mr101354321fa.5.1796136601995; Tue, 01
 Dec 2026 06:50:01 -0800 (PST)
Date: Tue, 01 Dec 2026 15:49:16 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAGzeDmsC/x2MQQqAIBAAvyJ7Tmglo/pKdFhyrT1kohFB+Pek4
 wzMvJA5CWeY1AuJb8lyhgrYKFh3ChtrcZXBtKZHNKM+LtaRqqco2pvBksXOIzmoSUzs5fl381L KBz5Z6ZxeAAAA
X-Change-Id: 20261129-mte-page-api-f285a514f1ad
X-Mailer: b4 0.14.3
Message-ID: <20261201-mte-page-api-v1-0-5e38d19462ea@google.com>
Subject: [PATCH 0/4] Expand MTE tagging API to multi-page and !0 tags
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

(Based on kvmarm/fixes, to avoid conflicts with Fuad's patches [1])

This series aims to provide an MTE page-tagging API which

1. supports non-zero tags, such that KASAN can reuse it (future series)
2. has built-in support for multi-page passes, for folios, (m)THP, ...

It achieves this as follows:

- patch 1 adds helpers for logical tags, used by later commits
- patch 2 decouples the page tagging API from mte.h, to address on-going
  pains of circular dependencies that header is very prone to
- patch 3 adds support for multi-page tagging with any tag value
- patch 4 adds separate functions for clearing the data along tagging

The new functions are named to fit in with existing kernel APIs and for
conciseness and clarity. A later series will make use of them and
introduce helpers for callers not dealing directly with void*, which is
most of them. That's moved out into a separate series so that the
bikeshedding doesn't delay other series (optimizations & integration
with KASAN).

Tested on v7.4-rc1 with [1]:
	git cherry-pick cbf47fe57a56 62b9e1f75a3c da9f24dc4336

[1]: https://lore.kernel.org/all/20261021110700.493315-1-fuad.tabba@linux.d=
ev

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
Pierre-Cl=C3=A9ment Tosi (4):
      arm64: Introduce mte_tag_of()/mte_tagged() helpers
      arm64: Introduce <asm/mte-tagging.h>
      arm64: Introduce mte_tag_page[s]()
      arm64: Introduce mte_[tag_]clear_page[s]()

 arch/arm64/include/asm/mte-def.h     | 20 +++++++++++
 arch/arm64/include/asm/mte-kasan.h   |  4 +--
 arch/arm64/include/asm/mte-tagging.h | 67 ++++++++++++++++++++++++++++++++=
++++
 arch/arm64/include/asm/mte.h         |  5 ---
 arch/arm64/kernel/cpufeature.c       |  1 +
 arch/arm64/kernel/mte.c              |  1 +
 arch/arm64/kvm/guest.c               |  1 +
 arch/arm64/kvm/mmu.c                 |  1 +
 arch/arm64/lib/mte.S                 | 26 +++++++-------
 arch/arm64/mm/fault.c                |  3 +-
 arch/arm64/mm/proc.S                 |  8 ++---
 11 files changed, 111 insertions(+), 26 deletions(-)
---
base-commit: 012e4bc01e339a65dc7c59181b5efb33b171d12c
change-id: 20261129-mte-page-api-f285a514f1ad

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>

