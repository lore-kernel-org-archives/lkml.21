Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713232;
	b=Ly8C62VxPcq8hg1zPHwlCwjsqfsmKAKRiNGrfqXltbw9ye4h1rw35nB/0L7ToU/V7kQG
	 /aYKJcz0Z0KNyTGFtG5CPLrPnsGqw2CryxYA/MLEHzvZT+P+XnnywN4rhA9eIPB4ISVvw
	 WgEvlUrqclkjnWr+5Ei62uRg3Azt1oBSkEIt1B/v1+SXSgnm3GYSPXzvY8lL+KMXF8pQE
	 nZw4eFEAQTXP+JZQapUU9zrFz7WcL3Ka09GO+V1VnlSSAMvOEv0YqK0mFF9VVOCZ0fsFZ
	 0JQnpIsJbZ4izSxOHMDfyvApXQ+6OnXq5s5qXxHtXw9KR1elJ/MBXIAmGyXWH+Epemg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713232;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=C4DifhWDPj8QHoRN3AweuN8rcbANaizwUqXnEYhDLkI=;
	b=UZ7AmmflYxKa21IqI2UQZW8jj3fNaeSN/n1g3312fEE0gXBSBPjSkxPPPwCKXTScb/kx
	 kjtGFsfFHoUk6KBk8xa6iUCVWoWIdGlrTY24NDDY+zrQOntNMgvYm74gRG3SKqRatodAw
	 +2X2077uYpOk62tGZmxTqPJ5+V9wh4K+2XGTUMlubXxkJCQBhS//uy1jpZg7zx6SO0SbQ
	 bypnlOXza0w34NpbWbgUXug5rhn45LUzJC+9KmBXHa+RQVlL925hCdnhS13flxGxzmXbs
	 7tmqSwyVSUMtHk4+4ryiBV26yH1cCdiuDkSSDajqc/StpwiSpdfWaPO2AKwewbbUE3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HmZ2eQVo;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB93606A68A
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 07:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCB93606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HmZ2eQVo
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-cdece95eca4so1829667a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 23:00:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713231; x=1797318031;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C4DifhWDPj8QHoRN3AweuN8rcbANaizwUqXnEYhDLkI=;
        b=JAR1xLjRL8u9B5jDoVrdy6AJNxrwvhT0AjYI36xkkKrGGsaLkgtsJpo8TnZrXVycCl
         kerG6IW/zu1e/ecTmi3w2Ac9gDdw6Jj8F1a3JxNkm6XssJpHDFLOWrM7EXYTUyenFGsl
         9zfVLfYqG4KZKzi3j77OxShWPQ0Gcf9CE/2NSbvCvWhcDPEXNkWhc0YReaorfPyY243o
         XTrmL3W51UelkpQc/6dp1vY/9VicUpMg3WVCHv1XEdQ36OIWIC2tJ86Baps+nco5gXQb
         3NVUqSUm9Th95HRE4ftKc/kRqDI3NLLKAEDCW9e3oj4NonJ6ibs8R9ANg5ryf0WAP35P
         xeog==
X-Forwarded-Encrypted: i=1; AL+hErH4MNo/9vwHlH65hg4/s05mp9kYExZJOvWN3S065Kt8Xy2aJoYHUsjPMnj7KfahFmUVYKVjBD8VAbSIXJo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIlKhJ9Vl3hoVOhp9IY+rwyczki4wshpK0GswD+D9yq4Xfi1ua
	wuQi8+zHcp0VbYgevSdyYkC2cZPRRkelCK8XXe/l+m2CgoE2+5MGeJRe1e+jaaqSpNJlzjc7cih
	EAdY88K91DjUQkIwStHw/GUrqiF7VdP/zMMKGdrsRz5S9/BhnJEG6yp+Uf8GnNXmjIOGEul2Exg
	nhsS+5MLL0IMl++Z9Vgki1aJld8ArSrucQ7vdIGGdpTlEvmi9GoFsaAwwngCo75NXmefhhO9R4Z
	AQkkyZmmt48/shpLMyo5rUXqglw
X-Gm-Gg: AZFdTZczP2q2/2Ms8h2R9CrZ/xD3BTom/GJVMw5RRhsNBUy5NaVi8M08bykA8WnqkHi
	jO944x/AOrxhAJt8RUIq+EocPfO3TMPgs28YrSyMP0hKIO/2RJMfd9foj5XXiiOzwUY2OyNO9g8
	pqmkXlbRSyEqk8BISb4vkz/Napn4B+5LlnxeKDJ7pZKskpbAUPNkmWrz1FAR0StbABzaithlv1w
	/q0XVpvhJDIk12mgdyLg9yI4XD+a2PyscOkcSv3k7XhZSZSurttvFGWqPiXI/D/TXR5AlcedQ/M
	Gz4m0Wmj1U9u+UkgjJU49j5zpsgD7SMxmXS9342CaGd1pYYuKttlmGo1m44lvXQC46TGKMvv//9
	zQFDfsGzVKnTaBAndgT6BOfcLJG3azgqpuGDRzyy/GETHWyXs54YlhJMPeVcd3AbRxLZ774U9jw
	C+th1Q/mHo3g5mL++lpUsauulh8uswu6Z4M999U8IH+nOL
X-Received: by 2002:a17:90b:2ec8:b0:3ac:403d:6239 with SMTP id 98e67ed59e1d1-3b5e0639499mr9749729a91.43.1796713230129;
        Mon, 07 Dec 2026 23:00:30 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84f8c4976sm316474a91.4.2026.12.07.23.00.29
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 23:00:30 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921e1950a0dso82551026d6.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 23:00:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796713229; x=1797318029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C4DifhWDPj8QHoRN3AweuN8rcbANaizwUqXnEYhDLkI=;
        b=HmZ2eQVoMKTKVDAxf1fwaO3C0W9ZXEMojrhMGCtOKRbKWrl8iH8GpdPSlRAxvkB4r5
         Vgmhgu52jK/kP4HdE+5odE7V5h3faq/0fiUICoxOdT58M5VehUhRsmhZB58giq0pDCtR
         Vg3iHhoioKjH8MP41XL4a8qFQic99cJRoNRoc=
X-Forwarded-Encrypted: i=1; AL+hErHhpxB06IA1cIAdhd7hLFbLjnwYpQbsPwNWx2i4btztbFx34DpAzHK7neOEqdLrezm8iepA/6e1ASuFjKY=@vger.kernel.org
X-Received: by 2002:a05:6214:29ee:b0:921:a41c:8c5c with SMTP id 6a1803df08f44-921e247a622mr171557396d6.38.1796713228521;
        Mon, 07 Dec 2026 23:00:28 -0800 (PST)
X-Received: by 2002:a05:6214:29ee:b0:921:a41c:8c5c with SMTP id 6a1803df08f44-921e247a622mr171556886d6.38.1796713227846;
        Mon, 07 Dec 2026 23:00:27 -0800 (PST)
Received: from vmware (c-73-71-201-56.hsd1.ca.comcast.net. [73.71.201.56])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e24efsm108428446d6.6.2026.12.07.23.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:00:27 -0800 (PST)
From: Jerrin Shaji George <jerrin.shaji-george@broadcom.com>
To: gregkh@linuxfoundation.org,
	arnd@arndb.de,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Cyprien Laplace <cyprien.laplace@broadcom.com>,
	Keerthana K <keerthana.kalyanasundaram@broadcom.com>,
	Jerrin Shaji George <jerrin.shaji-george@broadcom.com>,
	Ajay Kaher <ajay.kaher@broadcom.com>,
	Alexey Makhalov <alexey.makhalov@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	x86@kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2 0/2] vmw_balloon: Add arm64 support
Date: Tue,  8 Dec 2026 07:00:11 +0000
Message-ID: <20261208070013.24933-1-jerrin.shaji-george@broadcom.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

VMware's hypervisor lets arm64 guests use the same I/O port based
backdoor interfaces as x86 guests by executing HVC #0x86, which asks
the hypervisor to emulate an x86 I/O port instruction. This series uses
that mechanism to run the VMware balloon driver in arm64 guests, so that
VMware can reclaim memory from them the way it already does for x86.

Patch 1 adds arch/arm64/include/asm/vmware.h with the HVC #0x86
definitions, a vmware_x86_inl() helper that issues the call, and
vmware_hypervisor_detected(). Patch 2 uses them in the balloon driver.

The interface is as follows. Registers x0-x6 correspond to the x86
AX, BX, CX, DX, SI, DI and BP, and w7 describes the instruction to
emulate: bits [1:0] hold the access size, bit 2 selects IN rather than
OUT, and bit 3 says the port number is in DX rather than an immediate.
The balloon uses a 32-bit IN with the port in DX. This is not an SMCCC
call: SMCCC uses HVC #0, and the hypervisor handles the two separately,
so the arm_smccc helpers cannot be used.

Notes on the design:

 - Detection: VMware's arm64 firmware does not describe a balloon
   device in ACPI, but it identifies the hypervisor in the ACPI 6.0
   FADT Hypervisor Vendor Identity field as "VMware", the same way
   arm64 Hyper-V does. vmware_hypervisor_detected() checks that field,
   and the driver returns -ENODEV unless it reports a VMware guest.
   The hypervisor does not implement the SMCCC vendor hypervisor UID
   call, so arm_smccc_hypervisor_has_uuid() cannot be used. If a future
   version adds it, vmware_hypervisor_detected() can check it as well,
   as Hyper-V does.

 - The balloon protocol works in 4 KiB pages (each batch entry is a
   4 KiB-aligned address with status in the low 12 bits), so on arm64
   the driver depends on ARM64_4K_PAGES.

 - On x86 the driver keeps its existing "inl" sequence, moved into
   __vmballoon_call() next to the arm64 variant. The x86 behavior is
   unchanged.

Changes in v2 (addressing Arnd's review of v1):

 - Move detection out of the driver into vmware_hypervisor_detected()
   in asm/vmware.h, which checks the ACPI FADT Hypervisor Vendor
   Identity field. Drop the DMI system vendor and SMCCC conduit checks.
 - Move the HVC #0x86 asm out of the driver into vmware_x86_inl() in
   asm/vmware.h.
 - Drop the !CPU_BIG_ENDIAN dependency, which no longer exists on arm64.
 - Explain the 4 KiB page requirement in the Kconfig help and commit
   message.
 - Retitle patch 1 to match its new contents.

v1: https://lore.kernel.org/all/20261202213821.22333-1-jerrin.shaji-george@broadcom.com/

Catalin, Will: are you OK with patch 1 going through char-misc together
with patch 2, which depends on it?

Testing:

 - Built with W=1 and KCFLAGS=-Werror on v7.4-rc4 with GCC 15.2.0:
   arm64 defconfig with VMWARE_BALLOON=m, and x86_64 defconfig with
   HYPERVISOR_GUEST and VMWARE_BALLOON=m.

 - Ran the driver in an arm64 guest with 4 KiB pages on ESX 9.1. The
   guest has 8 GiB of memory. With a 5 GiB memory limit set on the VM
   and a process allocating 5.5 GiB, the balloon inflated to about
   771k pages (about 2.9 GiB). Once the guest was below the limit it
   deflated back to 0, and it stayed at 0 after the limit was removed.

 - VMware's internal ESX balloon test group was run against an arm64
   guest with v1 of this series, and passed.

 - x86 was only build tested.

Origin: this is based on the VMware Photon OS arm64 patches by Cyprien
Laplace and Keerthana K, linked from the individual patches.

AI assistance: parts of this series were prepared with the help of LLM
coding assistants, namely porting the Photon patches to current
mainline, and reviewing the hypervisor call interface and register
usage. I have reviewed all of the code and take responsibility for it.

Jerrin Shaji George (2):
  arm64: Add VMware hypervisor detection and I/O port helpers
  vmw_balloon: Add arm64 support

 MAINTAINERS                     |  1 +
 arch/arm64/include/asm/vmware.h | 82 +++++++++++++++++++++++++++++++++
 drivers/misc/Kconfig            |  6 ++-
 drivers/misc/vmw_balloon.c      | 69 +++++++++++++++++++++------
 4 files changed, 143 insertions(+), 15 deletions(-)
 create mode 100644 arch/arm64/include/asm/vmware.h


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.52.0

