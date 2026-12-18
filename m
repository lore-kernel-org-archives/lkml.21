Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585127;
	b=hxuS/V+V5faywb9MFCCqlztKap4ICZKOFNqH8KEP9yDemsjwpje8zD7/UyAAY746LnLm
	 H0JKsp9V3Jh8zO6VKW5oulYgkDZPg2XPYyqFifigc7wjN2XaP+xmMqzUSVtH/Xbx7uUlk
	 rt5K0qAMPFUWf53zSXZxw9ckv20GwyoBTprwEPjg7Ugg1cz8QDkhWO46ih0t2vZmydjM2
	 kquxiOsKS4OlXPO2gtE6LiQU21DtoHhzDVe44n6M6pVMT6urfIimjneSwiy0pnKylrBDW
	 rSZRZv7s2vQ0AVXPc7oiwj0NZTrxTtj+I9gjB+QPgmxkjJBDeDECGEbakdksFAK8MQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585127;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=tj9DD+YDZumYtmTsXimp8zrkXwqzc32PYSnXtOWZiQ8=;
	b=qewWusEHyU2/OdGv0kVVR5qYsCUSW18eDq/Lm9l7r2B4l5b5+W7zybagIyVVFYvh2SNh
	 huljg0CyWzN6xc+GLJNWJPfkucRPEVjJnNDKWjTm/MmraEIWO7rQoOjBzgKEXuvmFoD5d
	 tMfwSo5cdT9zTtlJbVT4XVsl6jdRpOu/fsD5e68G6f8maqujPWp+Lib4mQ/PBurQsrDyP
	 FFn0K7RyoBJvZgJ9bDaKilnST8nrAOrB5itZjI7H/kNN37hWoCIuILm3PfsZ6exNiae6m
	 I23ckUvv0gj+MzsqlfqweHlTyk6ElliZ55XAbSb8Ve0phcApG51ybtvVdl+EZz7Ncjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UwSiNbS0;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fydyA8iW;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A28D0606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:12:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A28D0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UwSiNbS0;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fydyA8iW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797585125;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=tj9DD+YDZumYtmTsXimp8zrkXwqzc32PYSnXtOWZiQ8=;
	b=UwSiNbS0bebDoet7Rw8BFjMAzPLPfvBgpZK101Ij0bHzJRHiXe//pu3DFViar6OeRJg3F6
	8bTKdbZkt6wQTTCedGz/u7brPVzxUM9V4n1LVhzxqNf3lsxnXzyQ9/cdRqIu7WxULnVrRJ
	HugNu8tHjbQCcB1vs3FsoNPrJN3HRfA=
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-252-VIwNKG8DMQanjlNI1e6Ppw-1; Fri, 18 Dec 2026 09:12:03 +0000
X-MC-Unique: VIwNKG8DMQanjlNI1e6Ppw-1
X-Mimecast-MFC-AGG-ID: VIwNKG8DMQanjlNI1e6Ppw_1797585123
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e6cea06b1fso1474672b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797585123; x=1798189923; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tj9DD+YDZumYtmTsXimp8zrkXwqzc32PYSnXtOWZiQ8=;
        b=fydyA8iWD7przix94Alt7DBZMSkUqJC9DJ6BEIoMk9dU++lc2n2EMVBCgUtvCg6HaA
         Hm3vrLeh4tVySAkRaow16ekTGdxyMH8DqUop48kwnUIiJIrR/eYb3beDmeKo7iflZ6KR
         xyHKRcoOM0F7IrCdh9EE2Tk6otaf+w+RYAakbVEzXALf7ScI1Hwg7409oV313xTDb+4h
         FZnOraieOcbceExl99nmAWFx2vfE8f+uGpPqD64AfMOvCt+KjOlitLLZRl0OqUKSvi6G
         Y5P7F4drRFsETAX61BuMMnb3+xwn+aE7RBCrVFKY9iyZoY6eG+BLa1x46YJb007t+Mat
         4hLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585123; x=1798189923;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tj9DD+YDZumYtmTsXimp8zrkXwqzc32PYSnXtOWZiQ8=;
        b=WVft48IFX/ebu5sOQp9d+60MQL/4BqgSjiY4JpOWwc0VPFC/U+kyqAAQsvDC2lpDLi
         eYKoqc+Y4EYJjeiWaMP+ioebtEjo3PfpZ4DDyBthd6qJA0udaXmewZH/X/l7rRNvtEjq
         wULaogxqNVt0ssdB70Rr8ZFzl1BL8ErO8tleCUwWMNnjKxh6AnZtD3Z+BlH7CsTCKCwD
         fQqqIyT5S5SWxTdQnbIAKblEAlHDj5qnxsDWuG3aOrbpbhBHs+cXlacNL/yRPmMW4EnR
         DUtP10jrV3pdQ0OgrSkEhMNjSn+cesqK4KcGt96Jz1pXjbUkNIEunfXNe7kI7YAUnk9/
         DMvg==
X-Forwarded-Encrypted: i=1; AL+hErGFkif1M/CXuFKKNGEPcZS9XkBz4qDi/RG0xY8q7RGxwFDonEbFcUo7A2vm9hh1rSYgyxVO42c2fp/+QY0=@vger.kernel.org
X-Gm-Message-State: AB4q+uERT4Qx3cxYKL/9CPPCojqCGOwvIdTd8NquRX1u1nxlKGCWYnvf
	WFsBW0KdlRI0mQrSRRXdSSfaA1FcJqHZj8qSyIrIr7VuBvf8nURxq/Zfk7sFTAM/IjXDbeRjSMi
	3QBpdKxFgmEqzV7wbF/96JG1WewUiJtosBDv4TCTtWMvFaMTTfKeI17ZkZjSsCpEQCQ==
X-Gm-Gg: AZFdTZe51zGdQ+AIxdIRIckumQQTJph0pQhBU2Oa+5BUqQ2q+0V5AoQt6pctpTbgjvz
	qs7+wMwDtszVbdAFD1rqF/PVBj+Em+P58RmUb4O3Vtm2nq83Q7DshHjl9a8AswfeP/cApCTOk5E
	D+zlf9DvsHnZzqWIe3mqu7y+Nn48jsXdasYxEYVuAsQqr2OlOMDatBx8e32qSeiF3nNVMvmsD8I
	ODTEs6KIdTh5KD1p9QKHsY99erqFPGX4HaKM+mYag1SQFofncnSNmiksA8/31Tr8AdDUg5yniAC
	BpWYd184MSG5Z6iFdlZuSLoUWfZJ+b4DUHOlFhXinxX5hn7jIMMfxw9j9gueU8SwbFKlgkIn37M
	YnZI6BjDL3klL2IUp83cWzStrdwqol/V8GUXvciHnPT3ATmQTU3CnDaTrr59c6ULt4yfPLgSAXs
	qETuSOnq8=
X-Received: by 2002:a05:6a00:99b:b0:8e0:632:bf4 with SMTP id d2e1a72fcca58-8f22c140de1mr1443524b3a.3.1797585122347;
        Fri, 18 Dec 2026 01:12:02 -0800 (PST)
X-Received: by 2002:a05:6a00:99b:b0:8e0:632:bf4 with SMTP id d2e1a72fcca58-8f22c140de1mr1443484b3a.3.1797585121813;
        Fri, 18 Dec 2026 01:12:01 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc4:f16a:5ac:de56:d230:4043])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2f7dsm10661122b3a.29.2026.12.18.01.11.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:12:01 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Subject: [PATCH v4 0/3] arm64: kexec_file: load EFI zboot images directly
Date: Fri, 18 Dec 2026 14:41:45 +0530
Message-Id: <20261218-zboot-loader-v4-0-40c431cd185c@redhat.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XPTQ7CIBAF4KsY1mIG6I+48h7GBaWDxWgxgI3a9
 O7Suqk1Ll/yvjeZngT0FgPZrXrisbPBujaFbL0iulHtCamtUyYceME4SPqqnIv04lSNniIIifm
 2KkADSeTm0djHNHc4fnK4V2fUcdwYG40N0fnndK9jY+/PdMcoUMVlkWclVIVhe491o+JGuysZt
 zs+0wwWmieNTIExRumayR8t5rpcaJG0kKJEXkL6T33pYRjedyNpjzcBAAA=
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
Changes in v4:
- Patch 1: add a help section for the hidden CONFIG_KEXEC_ZBOOT option (Mike Rapoport)
- Patch 1: pick up Acked-by from Mike Rapoport
- Patch 3: reject zstd payloads with trailing frames, matching the gzip path (Sashiko)
- Link to v3: https://patch.msgid.link/20261217-zboot-loader-v3-0-3937e270e58a@redhat.com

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
 arch/arm64/kernel/kexec_zboot.c        | 364 +++++++++++++++++++++++++++++++++
 arch/arm64/kernel/machine_kexec_file.c |   3 +
 kernel/Kconfig.kexec                   |  15 ++
 6 files changed, 387 insertions(+)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-zboot-loader-e039e58b60c0

Best regards,
--  
Mukesh Pilaniya <mpilaniy@redhat.com>

