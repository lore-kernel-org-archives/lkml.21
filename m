Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907609;
	b=zL1+HBLHp2A+AZL48wwaTESV8kJf1YCC4Ut0qeBtrCE6pZnVqZtcdFyMRE7IVqn4UAoP
	 qYnn9nMTtYlzS7JmI2UJtKlCgu6jGHss8nMU1a4sfSpnc85TkRssVq0sTLwx1frO0f7Sp
	 u8hS4tUhmEs9iONIdYDpe08ea7+057sCUiud4ipPMfC80MxPyZGxjUheFeq6/I9R/dX7o
	 WmmvbcyUAu/H2To0Z0OuaiKzZtkHX8qPlexGrdSHWOcJ+1y2HKwCyoMhXNiPnBilIyzNm
	 +5nDReuUgsX38U4gVtchr8XO147uoNghogddX1rf7xBn1kKgc3g/w7Fgnu3IYT8yaRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907609;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=IZNH4UyTgxAerYCcPqyhD6UHEPd4kE/w9fl9XjIf9bA=;
	b=2sj1nouRhn8mQ3WYsWkxl4B9fwyqu1/MFWECVnUgEiMuASPqWbKWp6aKBgncakEYr5pi
	 rfDnVQOJTE6MCOatYFxplif3N6/ahpP9Dv0ssV/y66vS6yOKt4IH1Ej/h+ZUTasI3FUg7
	 xNxjEd0Zspr9LfAwKBw+PC6uU0mjXZTZxVdA432JlVqTqOYmTPr5S+0xrAZYgtUIArANZ
	 VfYHHVnlxlU6YCtUuvkeYWYpROJlY3ugo8bqvwXdekHfVUcryInx1Uk5QDK0Xg9/SM/4u
	 XfMHTkbwEtmMmi2aYd0wHcqoZUJCQMOzQqQcl2JRTapGKXgVy+XMG6D29vN/190b9jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Aoy54XBF;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=a1odmDMP;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E5F606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E5F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Aoy54XBF;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=a1odmDMP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796907607;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=IZNH4UyTgxAerYCcPqyhD6UHEPd4kE/w9fl9XjIf9bA=;
	b=Aoy54XBFafsZbpYX5H63VNqTglX5yRCFlAjMRNdeRfIV/ANaGVcLNoONgy1gWSFmvBSCcN
	GVZJj5C28IRFYn+cWFeJkCZk1zg5BYGMt7l7LByp+S7i8wtQvWw9WOZMzd3JgbdL8dwWNn
	GJme6GoRRj08VEiF3gf6nD7Uwd/EBM0=
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-642-BGseR58vNSyNWKvH-2_mZw-1; Thu, 10 Dec 2026 13:00:06 +0000
X-MC-Unique: BGseR58vNSyNWKvH-2_mZw-1
X-Mimecast-MFC-AGG-ID: BGseR58vNSyNWKvH-2_mZw_1796907605
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0a5868265so19549005ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796907605; x=1797512405; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IZNH4UyTgxAerYCcPqyhD6UHEPd4kE/w9fl9XjIf9bA=;
        b=a1odmDMPtavyr4RZx2Gm4U4P7O78AY0gO7siO9shF4Ce1eKqz1vISUofkz0fmhjJtI
         v51x8R2pC1/jrZ/gUPrKd9lL5RNhn/NssQ9JwNpU3sCC4aaCutfn7DlYCqOnBoqtW7mq
         vMtGM06Z+5OwX/tYESaOdBh1vkMZSacm6JLIHku/kDuSfBshFEo6uZmVaQlJyFwUgRTl
         6pUPefAJC7B+ZTTsGC2j+OuqDolHx6wzFUIme+JIbo3nnaZ2ow3z2irYTbSdjW0i1I6E
         ST1gzrCi+fcUNMt0Q3jIGhH1Og4Fd1EBo9O82MsMjpzy5LSLRBasvVZ70QBZKCVojvvs
         xvGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907605; x=1797512405;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IZNH4UyTgxAerYCcPqyhD6UHEPd4kE/w9fl9XjIf9bA=;
        b=TEWYW5cRs3AThVe15wDIXUw73vUhPfRdvGLgkXbP71gBJvCuK2nJoX/16gEbVj0Uwv
         dKnul23cr+2vvRn+KAbkS43AXhU/EtsKF+afJE0Ov/DP0gNnTrWXPd43IACKOWhPXVAs
         WKgIu051fNduXvwDUfCclPiY0wkzjnO4vyHZ8X9t+B59/2oZX31mCGb0R32UOvoNsEj8
         EBLjIIjsu/kgYzI93v7ktirUWLjuL89E7Wy6ijnh8pdtF7OAYCfZjcIWEb5EqNoH/SJd
         YNZ80KzFibYTZcL5E1XowZTlZ+avlfdDuPnFnqwRlCcrT+6LFrWBUVV5/l4mv7Qp/7wm
         K2gA==
X-Forwarded-Encrypted: i=1; AL+hErGRkTWbAzOAU/aAuT/aLBA5Z1mFk4dit+AkbO2CdEjjJmd+r2EZFvVwGUCxiYbb+f8+oeN42tQsDjTG6HE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3bOqzYsL9j+rVtilAtWQT1Uc4zFYLpuh8hOJ8Ai4ZDXxjnRoy
	dikUSrA3lH25TScRBSEmHuq11jaiTWufb1XCKf4QETwRbCMCcTj45MA0YQVCTtcziLm3gIatjcZ
	qzSGQkKVGmPuUbD/N3j56X1z/f9jy0Amj9aPQEAD84JVlMkBpfLS3iGd8ZQ8uc6kpgA==
X-Gm-Gg: AZFdTZcnkX/64vYxw5WtLs6pu2K9n57utQlq3+z0IyNkBIvh9bVP/cqCp06EGmzP+nW
	gZmZmn6eqh6uFXdljn5weA6JHzGxeM3JoLJKjpkg1gdox59oU/5RkHXVvjqwXuMicPFcb1MoEJR
	oYuuAebQGHaywIdiYporqsr8DOtNx8W7ZdYOQUQNNlXXBe25MQXouBKT0Ul7WjI6ZNrZ3Tmf3nR
	0vFJLsa2VIKrm3+MDtVgvRDmMw/8vBeux2spyjQCsSpadAjDhvsYY6nqRgtTqxc4rYCVOFEMcju
	u9o/rlo12uXKoISmcKTopXJBa4cFFpvogBWqcKbfdXljXWB7KWWVz/44Oi4I7T0ry5LH0W5RDFq
	rCnKNsMP7OgrMUd0uNpGIW4p8IpnL7dk5Z4WLASS8T5EaHS8fKgYsNRNUK1DogwkDVwHroigniA
	==
X-Received: by 2002:a17:903:1b44:b0:2ef:ef0e:df69 with SMTP id d9443c01a7336-2f42c5363d6mr54401715ad.36.1796907604941;
        Thu, 10 Dec 2026 05:00:04 -0800 (PST)
X-Received: by 2002:a17:903:1b44:b0:2ef:ef0e:df69 with SMTP id d9443c01a7336-2f42c5363d6mr54401335ad.36.1796907604435;
        Thu, 10 Dec 2026 05:00:04 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc5:ceb6:58a1:b4c0:e18a:84ef])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f3b31sm39437345ad.60.2026.12.10.04.59.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:00:03 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Subject: [PATCH v2 0/3] arm64: kexec_file: load EFI zboot images directly
Date: Thu, 10 Dec 2026 18:29:43 +0530
Message-Id: <20261210-zboot-loader-v2-0-e1a0fffacd19@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNwQ7CIBAFf6XZs5gFLdqe/A/TA9CtYLQYwEZt+
 u9CPXucZN68GSIFRxHaaoZAk4vOjxnEpgJj1Xgh5vrMIFBILrBhH+19YjevegqMcNdQfdQSDUK
 ePAIN7rXmzt2P41NfyaTSKIZ1MfnwXv8mXrw/6YkzZEo0st4fUMuBnwL1VqWt8XfolmX5Ak2lM
 di7AAAA
X-Change-ID: 20261209-zboot-loader-e039e58b60c0
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kexec@lists.infradead.org, Mukesh Pilaniya <mpilaniy@redhat.com>, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2

On arm64 with CONFIG_EFI_ZBOOT, the kernel a distribution installs as
/boot/vmlinuz is an EFI zboot image: a PE/COFF wrapper around a compressed
bare Image, with only the outer PE signed for Secure Boot. kexec_file_load()
has no loader for that format -- arm64 only understands the bare Image -- so a
zboot kernel is rejected at probe with -ENOEXEC and cannot be loaded. Under
Secure Boot, where kexec_file_load() is the only interface that verifies the
signature, this leaves kdump with no crash kernel.

This series adds a kexec_file loader for zboot: verify the PE signature
over the whole file, decompress the payload in the kernel, and load the
resulting Image through the existing arm64 Image loader. Both formats
Makefile.zboot can emit are supported: gzip (default) and zstd
(CONFIG_KERNEL_ZSTD).

  Patch 1 adds the loader and the CONFIG_KEXEC_ZBOOT option (gzip only).
  Patch 2 registers it in the arm64 kexec_file loader list.
  Patch 3 adds zstd support.

Testing (QEMU, aarch64):
  - gzip zboot with signature enforcement (lockdown on): the signed image
    loads, unsigned and tampered images are rejected, and a crash kernel
    stages (kexec_crash_loaded=1).
  - zstd zboot: the image loads and a crash kernel stages; the signature
    path is shared with gzip and unchanged

Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
Changes in v2:
- Patch 1: fix Kconfig placement; fix header (load_size/static_assert/MAGIC/PE checks); harden gzip; add memsz overflow guard
- Patch 3: fix zstd size discovery (FCS + legacy fallback) and help text ( Chris Down suggestion)
- Link to v1: https://patch.msgid.link/20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com

To: Catalin Marinas <catalin.marinas@arm.com>
To: Will Deacon <will@kernel.org>
To: Mark Rutland <mark.rutland@arm.com>
To: Andrew Morton <akpm@linux-foundation.org>
To: Baoquan He <baoquan.he@linux.dev>
To: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
To: Pratyush Yadav <pratyush@kernel.org>
To: Nick Terrell <terrelln@fb.com>
To: David Sterba <dsterba@suse.com>
To: Jonathan Corbet <corbet@lwn.net>
To: Shuah Khan <skhan@linuxfoundation.org>
To: Randy Dunlap <rdunlap@infradead.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Cc: kexec@lists.infradead.org
Cc: linux-doc@vger.kernel.org

---
Mukesh Pilaniya (3):
      arm64: kexec_file: add EFI zboot image loader
      arm64: kexec_file: register the EFI zboot loader
      arm64: kexec_file: support zstd zboot images

 arch/arm64/Kconfig                     |   1 +
 arch/arm64/include/asm/kexec.h         |   3 +
 arch/arm64/kernel/Makefile             |   1 +
 arch/arm64/kernel/kexec_zboot.c        | 351 +++++++++++++++++++++++++++++++++
 arch/arm64/kernel/machine_kexec_file.c |   3 +
 kernel/Kconfig.kexec                   |  20 ++
 6 files changed, 379 insertions(+)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-zboot-loader-e039e58b60c0

Best regards,
--  
Mukesh Pilaniya <mpilaniy@redhat.com>

