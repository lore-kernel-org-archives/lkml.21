Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512142;
	b=0ZQt/6nSFln/azmBQ5ized0S5OjHt1aNOL4puK+xUQ/eTXMPwPWDGhPDEqUYd1dkTMDz
	 4jSsN4fmj12E99bSyVRwqtmKmaqpizGB7z+8Whff6K0+a0uNi1lcgRaKUlLkx0GNwp1bW
	 EuBfzydM2DcdO7ApkiIOUeuGkt1gkdnQd6cYTuBr8DwPehz/pmbp65wcroPWMgRKYFmN1
	 sezF9Y0edkSfgx79IQeoeJ3YbpRX3AjWuT2qUxbbn8ktFeO+g6n99LNm+htkWP8vEI2rh
	 VSes1cvLfAY8TEa/eLqX/Px1gistHPzRFk9TJJvzNzU31Y5tb1DiNSduCXpoHN34OCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512142;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=hKAO+9Yfy6BLMBFooFH3+o3AwrhZ+Xtn/jyW8+NG0hs=;
	b=BT7e26h4vlLnAIJ0PU58uPqEFxC3Ejex9vlUE+FK9uS7ulbLNxk+CxrzP5xHWe7xf1/5
	 N6i1py+ifTlr6MYzPDNFdqU8jm1SQCVs56lV9mVGO5P/rP0l6c7qddZRNbVFg43t8+Xvq
	 ieLIJXJxhulUNnaTLygSWfiiQIMwWbI4xb7enCGpl0GjhxQpEXE3NdiMMA1YoEDT9mrFU
	 8TXbVAqpParwVAG7tcirWktFz4EOcRh6Uu7dw9vSCzdZh/mDn8tl0QXz7NuGttK5xFTt6
	 Ch8YeIn92CIBsmAEd0PWFSyu3rQjLIF2LpXLtWx9/02CsgHTLzNDVJUip8AmY0O9idw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NwYOaOhS;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ROUQ+vyD;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE95606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AE95606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NwYOaOhS;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ROUQ+vyD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797512141;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=hKAO+9Yfy6BLMBFooFH3+o3AwrhZ+Xtn/jyW8+NG0hs=;
	b=NwYOaOhSEY9XzZDVCgDmGcgAgwU0ePp8WDSxGIysjHZxIJu38dho2Z4V1X++te88/U82t8
	NOSwhP1e3jQn/ktJCmFt/DOROZvn2wH9r8Z9GuzLo0a7u6f2F9hL0KsmLBJBYZIdqM0URB
	yCwyCcjxf3hYWiE2ExA/v+oOWuyRru8=
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-516-Sv3B7aYBP3iwPG0GSN4lKw-1; Thu, 17 Dec 2026 12:55:39 +0000
X-MC-Unique: Sv3B7aYBP3iwPG0GSN4lKw-1
X-Mimecast-MFC-AGG-ID: Sv3B7aYBP3iwPG0GSN4lKw_1797512138
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e4825e0729so850005b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:55:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797512138; x=1798116938; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hKAO+9Yfy6BLMBFooFH3+o3AwrhZ+Xtn/jyW8+NG0hs=;
        b=ROUQ+vyDiEJd4/Cp0agIInbKkmcmKA0WUOGnSA5sHb6rpFq+aGE35BvnsBUc6n9dc0
         1Wga7ZqbFP5V7HTsa37i0ANSs2waYYp0UJSGfgdWnpjtzbiznVkx6cgUuyM+KTXNDRFE
         4MaklXs1ZaQkEFmDDuVUSLd3zENhUFjdSR0A6+AXG98SY7QbDypfNqIsxAC8QUN+GVN0
         +QlDv0U9xDoNmfQeFrN5boerPjOBXge99iNm+DV5zoeOX2aBHlmXEDNRoe658PGeDyQR
         /PmYy++N0DZILH2GEPidYQdr0qn6/ywG8NATf0VFEhazi6xsl/yGP/FWvhfALEajd2vT
         WBmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512138; x=1798116938;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hKAO+9Yfy6BLMBFooFH3+o3AwrhZ+Xtn/jyW8+NG0hs=;
        b=Q62dIP4ldp7weZNVgH8shwCABwurVxd2dO9UutSb4uLq5E4nqOOMF+ELkMPERSpslI
         XDn0upkly9JtGKOjHFrUp7ZmYMfpNsCo1bM/Uc8uE3/EVf01l2X2E17ORjCFifxfrVNJ
         D4E4NWa98has+LOWQEWIEztcbTTK20iARb3Y4vUn3cSoYx1zRuatAUPJI6ReJKFXRU0W
         0CP6GuXSB/JiEaeuIFX8xMutqHOC3xqmXK402YVIZ/uedNnMXWBsjett4A98OgYJG84P
         GA1Z4FOGjWs52e8Dxn0qxtron2FMh1wk8IrieCyRojivRmU3/3srLz/ygeEDYR5F0QOB
         pBFw==
X-Forwarded-Encrypted: i=1; AL+hErFeg5h1fZjzDQMvqetB4R+8LB72eXhe4pdsL2QUVw+81bFmVhDhtTGgJ40hM2N5EVb1HaH9YfWPXFawMpE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8lSc17A2EUW2xp845W/v7+FaDPioDWoT0Hqdur8mfMx/bwEaj
	W9c29H1H0P2XkkzBW7Ph2NWB6MfmjFyOB7L9S71eQ3pqgcxMybDg8/wRSV8KOR7TEHAdReXkToj
	928otIH6REGBKjq8toug4q0qWp7cV9UfJEAsQ1M4/omp69NOgh3Mn6WJ+0t0UOV+xCg==
X-Gm-Gg: AZFdTZdI/B6VVDvv4/wZiJLGJoZABeVQqfrE3ZfsNEfreE1or3d4Mxjtrx44jc4jh/c
	GHyDP2J/6p7PdRtW/r82kvALLibtruxl1sLUzapYN7bsf5QysrXGjtKrE/NPIjqODN2GKbGBtzi
	sm0XmyYoW9rFUQvRwBQfPs41gwHeJJat0R9jOGIWtAnPz00pFNZ6Iyt9OHS+B2dly84J/N0eOGN
	9PhbQp5t7rT1vxSSMXXeEyOe0+KHUoDzWEfuwkRGhpQT/4lweGOkIHgQJ3OcJXaQBPoe8dJOTQW
	/DIK8y3aP1aw/y3xCzZJLhvr9r59fJtXnnRU4/MHrz5VMbUGwfRHDK9cNnLY+ma7AQpYaEVq+VS
	HX23ygU/VqXSfGmnzrmcgNl7flfJlJHnObfOzMT2ZGKpwVYR63Ng6BU9L1ZEWU2/VUaIj34WLYB
	E=
X-Received: by 2002:a05:6a00:2c89:b0:890:92c9:9630 with SMTP id d2e1a72fcca58-8f212b9b190mr1380789b3a.60.1797512138233;
        Thu, 17 Dec 2026 04:55:38 -0800 (PST)
X-Received: by 2002:a05:6a00:2c89:b0:890:92c9:9630 with SMTP id d2e1a72fcca58-8f212b9b190mr1380772b3a.60.1797512137774;
        Thu, 17 Dec 2026 04:55:37 -0800 (PST)
Received: from [127.0.0.1] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm8270505b3a.53.2026.12.17.04.55.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:55:37 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Subject: [PATCH v3 0/3] arm64: kexec_file: load EFI zboot images directly
Date: Thu, 17 Dec 2026 18:25:21 +0530
Message-Id: <20261217-zboot-loader-v3-0-3937e270e58a@redhat.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw7CIBQFf6VhLeZCbbWu/A/jgsfFYrQYQKI2/
 XehbtTE5SRn5owkoLcYyLYaicdkg3VDhnpREdWL4YjU6syEA28Zh44+pXORnp3Q6ClC3WGzkS0
 oIFm5ejT2Puf2hzeHmzyhiqVRFr0N0fnH/JdY2f1JJ0aBCt61zWoNsjVs51H3Ii6Vu5DSTvzDZ
 vBj82wjE2CMEUqz7suepukFh59ZZPkAAAA=
X-Change-ID: 20261209-zboot-loader-e039e58b60c0
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
 Chris Down <chris@chrisdown.name>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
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
(CONFIG_KERNEL_ZSTD), including images built before 0b2c29fb68f8 that
used the zstd22 name and a trailing size word.

  Patch 1 adds the loader and the CONFIG_KEXEC_ZBOOT option (gzip only).
  Patch 2 registers it in the arm64 kexec_file loader list.
  Patch 3 adds zstd support.

Testing (QEMU, aarch64), for gzip, zstd and legacy zstd22 zboot:
  - with signature enforcement (lockdown on): the signed image loads,
    unsigned and tampered images are rejected, and a crash kernel stages
    (kexec_crash_loaded=1); with enforcement off all of them load.
  - a malformed zstd payload is rejected before any allocation, even when
    the PE signature over it is valid.
  - the bare Image path still loads, confirming the loader list ordering
    did not regress it.

Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
Changes in v3:
- Patch 1: make CONFIG_KEXEC_ZBOOT a hidden bool that defaults to y, since the prompt did not buy much
- Patch 1: reject an Image whose image_size is smaller than the payload or
  whose image_size + text_offset wraps, per Sashiko:
  https://lore.kernel.org/all/sashiko-outbox-261131@kernel.org/
- Patch 3: accept the legacy zstd22 compression type written by kernels before 0b2c29fb68f8
- Link to v2: https://patch.msgid.link/20261210-zboot-loader-v2-0-e1a0fffacd19@redhat.com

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
 arch/arm64/kernel/kexec_zboot.c        | 359 +++++++++++++++++++++++++++++++++
 arch/arm64/kernel/machine_kexec_file.c |   3 +
 kernel/Kconfig.kexec                   |  11 +
 6 files changed, 378 insertions(+)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-zboot-loader-e039e58b60c0

Best regards,
--  
Mukesh Pilaniya <mpilaniy@redhat.com>

