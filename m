Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247507;
	b=cciNVeeEMDxNGRCBHZtlyLe8XoC8OX0foEkzKf3OIgTB8fXR6TvVe6TnIkH3MycMzI4t
	 ivUWdOXFiWxAl2PHicW3+4gTPmAZqaC+B8l9wKYi6CgDyoKSuKjmUV0YbbgK8EGYyS/tp
	 pqUfr0CviVbZVKrulUUB8/VBGiKcP5mF7TBkYZ4Lzsva1XFSPl7UuDxx7PNs9Ak+PthhU
	 /M2+OuLb+LZEufubOpe5shSIlpG+92BhxLHup9NSqAHA1Zkjpj4nCSdUqtpcoETiWTP4A
	 USEV9wHsG0wuY6p3SK4MlWm3xR2cNZ3pGtsjYV8n39Wf3k7zti2pK1CeYOrYZmvUweQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247507;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=wytb47+Ucx84Dri6rmNIzZzVxFMGgOyiAPF+ftgGAWE=;
	b=DkiHUFmsvjLiciztErOqN55XnveCzTbAOUjEbKqVyfbzIxfflpBs/J6uUkg/WBHvgUwL
	 JJQnJr8nLa23PEf5B5cVo1ad0kbN3SXkYQFed2ZHEcsHCPDNoVvVX1rKuPU4Hy6tUWfMD
	 P/gKJdPGYq1P6gbVXINsah2+cnlPSofamq4c+kgKsP6pjiEzlukefjr2eLWv0akqL9tml
	 vl/1a6fwAYy+F8ZCKVPXqenQj8nQYEMysdptOyC1ZVP0cu5WjQ1ggl7krFeUlShR7czIJ
	 U1S/YAgbbZ9e3diEWz2c7ZLHVFKYBYM3zSxwm0neI4cHyu+LzkPPlF9J3YyMMp4c+og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FX+PiDTv;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42EF6606A339
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42EF6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FX+PiDTv
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-cdb684859cbso7816181a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:38:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247506; x=1796852306;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wytb47+Ucx84Dri6rmNIzZzVxFMGgOyiAPF+ftgGAWE=;
        b=NLbpgvDtBvTSuq3v/dLp6QxQ5kx9nrcNXbm/ivbjdcv2mIisXZrNQYNSQ9lsiNtA7t
         Zsvdnrl9pmbvY314afNTpkZrPDTwF08WBcKoCya6FxRSZ54iYGAEwmMRc1YzOyG8gzBK
         tFLPK7JKgPfCSUR58JUw2SyEEuuCgFY3L3N57Ilo5WY8QwnQRYEoF9hHFxWDXm4JyTwT
         1M6UyiZkYootKO88eCCzI3QRzPfVqU2SAqXOvKa2pkaONkc4TTQKIPIjDIcX16i92dw7
         HX9L4bxU5go1vo9hqMlLuXpX3nGAmk9sxAYwWNvFqKNnau2e/lK8tLE0qpjKOo5U+5Yk
         p9SQ==
X-Forwarded-Encrypted: i=1; AL+hErH6NqpjKPrBJiXNr4hnBQ7swJPq8PryO9vx4df9tH9ViobxO61MuLvYQzzkNyF1M9NiRbzJ/il2FswJYOE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+XmE3/vlV3msmH5zZ991SBJL1CT9aCYI0nKjVRB6aOzFFbu5e3
	WwS/+o3S3c3Yojp9QBxrDWUoeFcg+W6L7U8Si5qgzK7SfypVGAjfJ7yJCUcNcxNPkKWaM9VKd57
	tM06WGeQFwJINwg/IntpQbgApDwdI4WLodiGpstpINRTQZPnRUdiDr1fmtbwePb0EagLtg303BW
	8py0UxCygPGWCIe9uIBO78ARWE4GUcea0UF5ptPk8QlzXJP/8gRYlrPLuYGVH0YX55H47T123cB
	yozPb47IaQyPGlBtENS8Yfv4SNr
X-Gm-Gg: AZFdTZeHoTP/E6YvGtK1FmsAAjshZ0SZisAaB3Xoq2hwl5noNJbvLP6n1uLaxz/5ens
	+QkCm6S9WU0AloYrFD2mKFL8+rg6F2oyK/hFbVBpgG20av6QRJAevuatZkXrwL8+8wFMDmgHpZt
	zqtKzgl4Kk1/n95ynn0uuEr8HC3AiJgSZvSEWGwnGQWr++mnwxYNhPcyeG1EUV/QFjZ+6+b3UGd
	rersznFWRHYkpgoIyXrFYFH+8kcGWdemPprSrNphAMa4E3p+RuANcZzzd0TW7pAzem1vimZUN30
	+wbpQ/h+0ACu+UataSW/Ox6GArhVd0fZRZGHTZuNOb3jYxH7BI934LCNXilVH9lHywt0Q7Q/2tm
	Fdge8ba68hEU7BVqXbIZo8bFlE+l2f4GUqFr+ZoUUXbZ0TqBzRZ7ZPGZBhNF/JaZ+AWrrJHEQ+A
	Ha0LypxmgtRIMsoH1EntK/39MN4G4lutbSU+dBF5J2VHCC5So=
X-Received: by 2002:a17:90b:1a92:b0:3ac:9e76:aa97 with SMTP id 98e67ed59e1d1-3b41c85283fmr42810742a91.6.1796247506356;
        Wed, 02 Dec 2026 13:38:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7cdc65asm406758a91.7.2026.12.02.13.38.25
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 13:38:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so20272898eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796247505; x=1796852305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wytb47+Ucx84Dri6rmNIzZzVxFMGgOyiAPF+ftgGAWE=;
        b=FX+PiDTvD/UvqIALv4Gvg/dWw2ktrSSRwNBnThzRN+yj4NenEBKtv0TCdCEycdgR7J
         zQ/WeQBQ7+2lub7wcot1Dt4XDu048T09VS1Q2BC33pkgPlSZozDnwYv1a1kZjHaxTQc/
         l/MeFDkdbFhYVVwFaQ2rQMxJ5ZZQxxTptPxm0=
X-Forwarded-Encrypted: i=1; AL+hErHz8pPLRLEUK8ZY1Yf+HTn72TllHKyAwoyx9zvRLPHV0CoNbChx9gN4d1Agx1fQSFKzM3Ci4FwG//U17Ac=@vger.kernel.org
X-Received: by 2002:a05:701b:21cd:b0:1b2:4871:b1f7 with SMTP id a92af1059eb24-1b5568fbfcbmr35525007c88.39.1796247504569;
        Wed, 02 Dec 2026 13:38:24 -0800 (PST)
X-Received: by 2002:a05:701b:21cd:b0:1b2:4871:b1f7 with SMTP id a92af1059eb24-1b5568fbfcbmr35524965c88.39.1796247503730;
        Wed, 02 Dec 2026 13:38:23 -0800 (PST)
Received: from vmware ([192.19.50.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm113416487c88.6.2026.12.02.13.38.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:38:23 -0800 (PST)
From: Jerrin Shaji George <jerrin.shaji-george@broadcom.com>
To: gregkh@linuxfoundation.org,
	arnd@arndb.de
Cc: Cyprien Laplace <cyprien.laplace@broadcom.com>,
	Keerthana K <keerthana.kalyanasundaram@broadcom.com>,
	Jerrin Shaji George <jerrin.shaji-george@broadcom.com>,
	Ajay Kaher <ajay.kaher@broadcom.com>,
	Alexey Makhalov <alexey.makhalov@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	x86@kernel.org
Subject: [PATCH v1 0/2] vmw_balloon: Add arm64 support
Date: Wed,  2 Dec 2026 21:38:19 +0000
Message-ID: <20261202213821.22333-1-jerrin.shaji-george@broadcom.com>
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

Patch 1 adds arch/arm64/include/asm/vmware.h with the definitions
needed to build the w7 value that tells the hypervisor which I/O
instruction to emulate. Patch 2 adds the arm64 transport and VMware
detection to the balloon driver.

The interface is as follows. Registers x0-x6 correspond to the x86
AX, BX, CX, DX, SI, DI and BP, and w7 describes the instruction to
emulate: bits [1:0] hold the access size, bit 2 selects IN rather than
OUT, and bit 3 says the port number is in DX rather than an immediate.
The balloon uses a 32-bit IN with the port in DX.

Notes on the design:

 - Only the single hypervisor call is architecture specific. The x86
   "inl" sequence moves into __vmballoon_call() and an arm64 variant is
   added next to it. The x86 behavior is unchanged.

 - The vmware_hypercall*() helpers in arch/x86/include/asm/vmware.h do
   not fit the balloon, which uses its own magic and port and needs
   full-width outputs, so the driver keeps a local call.

 - arm64 has no equivalent of x86_hyper_type, so the driver returns
   -ENODEV unless the SMCCC conduit is HVC and the DMI system vendor is
   "VMware, Inc.", which VMware's arm64 firmware reports in SMBIOS.

 - The hypervisor assumes 4 KiB pages, so on arm64 the driver depends
   on ARM64_4K_PAGES. Big-endian is excluded as well.

Testing:

 - Built with W=1 and KCFLAGS=-Werror on v7.4-rc4 with GCC 15.2.0:
   arm64 defconfig with VMWARE_BALLOON=m, and x86_64 defconfig with
   HYPERVISOR_GUEST and VMWARE_BALLOON=m.

 - Ran the driver in an arm64 guest with 4 KiB pages on ESX 9.1. The
   guest has 8 GiB of memory, about 6 GiB of it clean page cache. With
   a 5 GiB memory limit set on the VM, the balloon inflated to its
   target of 777216 pages (about 3 GiB), reclaiming the page cache.
   After the limit was removed it deflated back to 0 and free memory
   returned.

 - VMware's internal ESX balloon test group was also run against an
   arm64 guest with this series, and passed.

 - x86 was only build tested.

Origin: this is based on the VMware Photon OS arm64 patches by Cyprien
Laplace and Keerthana K, linked from the individual patches.

AI assistance: parts of this series were prepared with the help of LLM
coding assistants, namely porting the Photon patches to current
mainline, and reviewing the hypervisor call interface and register
usage. I have reviewed all of the code and take responsibility for it.

Jerrin Shaji George (2):
  arm64: Add VMware virtual I/O port definitions
  vmw_balloon: Add arm64 support

 MAINTAINERS                     |  1 +
 arch/arm64/include/asm/vmware.h | 26 +++++++++++
 drivers/misc/Kconfig            |  4 +-
 drivers/misc/vmw_balloon.c      | 82 +++++++++++++++++++++++++++------
 4 files changed, 98 insertions(+), 15 deletions(-)
 create mode 100644 arch/arm64/include/asm/vmware.h


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.52.0

