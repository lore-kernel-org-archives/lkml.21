Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980697;
	b=t7W7wOIjfgquLqJY4E0VHHWXJG33FWyG9AtNDvejXZpM1oRmxOM/Rr3gNK4pOEXk3uEU
	 NxxxD5H+eZ/Dfmonn0nQ8FFpJcX+wFSU1Dejxw7MuZvmkpruKXGwbg+YqWdruSApY3xoB
	 /IDakVIWcDQt1hfiUqCBBjRQVtTygI73/tXfYv+2bxqx6qztC+jLdzETr/9mYNt0QyuLg
	 Hte3scJgv6xMerLNlUorfDR0Llih/J6nicQaN6abLtqybvI/jz4Ha7pnIDNrMOS7r4dFs
	 9v5gD0vVCC635c0sTmX4kWmhm76GmNQTzwAaMg4lQhAtG4ecyynhWPGKxNdfpVDcpsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FeQIp03d+tPu8xRCPYxlX/Mo3UMlLNSYA3qT0X+fGBM=;
	b=1mbl04Yq7vL3lzDQ66ytXeoxaU0R3Aajr2dyi50N6zTjTVl+OgiPXKtDsI+6MuRwqI42
	 +iYQJZ+ZjNBZ/SpHn2mYn6hiA7C1FGKZvIYjLQrLyBaO/+NXUZb4sXB3zqudfGiVO79un
	 iNyR8BifSfEhQM29Z6tgOtlXuH/79G8U2rqD6YCumrXypMF+detF85OE7JnLfimha8iw1
	 7I903svxUdx98LOJclbBYq+XyOZbzE1x0L3xXN7fq+aO9+lNUPZYozrZleMCAd4s4ttW6
	 o1gZ+c9/O0tED+Yjaa62ms18KkvsHsfhpJe5pAmyeFed5msStnzmgXcGLvGOou4HQdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=HLp6aQyF;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AEC4606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AEC4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=HLp6aQyF
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f59c999af7so10140965ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797980696; x=1798585496; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FeQIp03d+tPu8xRCPYxlX/Mo3UMlLNSYA3qT0X+fGBM=;
        b=HLp6aQyFS9Ix69mrcaHnmPHecTN3gqW+7v1qYtNt5uMooPSondPM93r52EBtkjmJp8
         XlfmLQDdEJGaFQUT7PmDL9/zsb1gIcb8LRbd0+qBKcv4fbG/fukD+fmOwJLT/1GPP9O0
         R2LDqShNaagBkFNX3gTPBvck/RpGtRz5hUzGnbfr+bOecwBszSHVusu1tkq0xvkK5A3C
         OVhqBPob0WhMYLzp908+jmV0Fckhv8iJaV6tbJpiMEmEra8c94wQAQhq3BCw03rY++Vh
         JQmSk3Z6wtQVrshcmcUWNFt4FaOVkPfR5L3gZlwlogX5NQepyeyDlgSO3yfI7OQZfGkO
         zp3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980696; x=1798585496;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FeQIp03d+tPu8xRCPYxlX/Mo3UMlLNSYA3qT0X+fGBM=;
        b=rCf5FusLlT42QsfUerw07AJ+wFRMH+6csWiqCzLKDzYfyStm80CstXJD35KcgXUIwM
         GQLI+VQyszSt03PGgMJ/8lQnUpa7qF9qNK+qCXTHyhGfG+IDIqU3ukd+xjWZYTfIsyUW
         awXmG6kP7nQwvdVvBrSFZ/TmK/KDgKl4eB5+aVrkwfKvZYEJXnWCx4+1teX6Wstn9O4T
         JjKAoYZayuDrCTpLA8EY5UkQ6DhgrieSOXy1fVnMduvGgb2ZRGbzy6iYBXsSHlVWsWLL
         us3ANW8RZgl8IAo7WNdGJBCBkziWn+B9L4ab9n9jgl65lzkKOj76wR4CQP8MMnLmOuUF
         1eHg==
X-Forwarded-Encrypted: i=1; AL+hErEcPWir/H92RkKS5ehFTcbR3ye59e1AuvKiYSJ9WmKHTQ19ZOaAOLnIaoj/Gimhm9x9yKTNtSAy6SG5cjg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlecWUa2/UL9NMaLde+QU1U87TjpTW6xpywmwSGZwmYdPxhzRl
	asSvy06HW35ZKKqxCGbvXmBr95whbwvswRUMQqua2jCRx2CHJPvnb0Gw7Mh8/o0Escs=
X-Gm-Gg: AZFdTZf8o8EGIHOCoh5E8wDfoWux2XPzTthEA+tweDi9IxWMH25aeeX+1Ul30nuoUuB
	QRA6DxnW4tkbJb53JBZIspW7WH3jcz4dxxYSb2jzmopJ/8Bl0MSPTxN9fQ0vF/q8Uvw0ca8exgf
	80wj/kH7tUmmGAfHqgPxZnL972gy0GCeiKPOClLkN+plZ+mNsVLiXgY/a9vM9pxciwp0yTiqWBK
	yOsw92E6HknbFQojY3zXeoBmozCu3MpiIDqsR4INk+W+1w987nO9iODo9w27wWcRGEKCRRwx3+b
	RYCDW1+Ad/tziQLofZ2424K9fYLPWNDUD9SkUW7AIY5Jjp3F92wRpicGAeIGjB1QEvhMZopkGjS
	fjYsPsWjZRmweiEKZVlFXsUZCt7NT29IuLOrUfjMdsPX0WOVwI0af466EBwDc9rCRUDAE9ocrM1
	H2skbV0F+Mg9qOVTcUEHZMmYu06NXTof63b0nTzbDQJEdFBnPCYqoSsFFBd5BkJDFSaQLKL6adR
	/wYYPbkhf7Y2oQGvn2avBtYc4lGJxygG9IYkwawhlMjVohIF4I0/pAyWP+020SrVcgBYqxmpwnC
	5USK5jejo1PE/xLxw5xQdMVPov/ywgQ/Fk+1R5g+GnxA2gEtoEXK87R//rJrnLpCwhrpQM6fIEH
	upOCrByeKwe07d7NjQll0ce5JIlxQqfljCyFVPO/js+ecIExcuom+4ddfEAfwCdBbAaL3VTm4W9
	4BssGNh0hd0oyYxak=
X-Received: by 2002:a17:902:fda3:b0:2e9:5ed2:c3a3 with SMTP id d9443c01a7336-2f772334770mr31112435ad.37.1797980696373;
        Tue, 22 Dec 2026 15:04:56 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-a4e5-8a22-4475-4a35.sta.dodo.net.au. [2403:4800:34cf:9200:a4e5:8a22:4475:4a35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm79063215ad.19.2026.12.22.15.04.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 15:04:56 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Laurent Dufour <ldufour@linux.ibm.com>,
	Nathan Lynch <nathanl@linux.ibm.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 0/6] powerpc/swsusp: Resume from hibernation in a radix pseries guest
Date: Wed, 23 Dec 2026 10:04:39 +1100
Message-ID: <20261222230445.35663-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resume from hibernation (swsusp) does not work on 64-bit powerpc under
radix. The low-level code dates from the PowerMac G5 and was not
written for radix, for a guest, or for firmware that owns the timebase.

This series fixes what is in the generic 64-bit resume path and in the
pseries code. With it, a radix pseries guest using XICS hibernates,
powers off, boots and resumes.

It goes on top of two patches posted on their own:

  powerpc/swsusp: Load restore_pblist through the right register
  https://lore.kernel.org/linuxppc-dev/20261218063301.42146-1-8@tle.id.au/

  powerpc/pseries: Unregister the DTL before the VPA on CPU offline
  https://lore.kernel.org/linuxppc-dev/20261219015821.56939-1-8@tle.id.au/

The first is the regression from v6.1 that stops every resume at the
copy loop. The second is needed by patch 5.

  1/6  tlbia and the SLB flush are for hash; a radix guest under TCG
       traps on the tlbie
  2/6  set PID for the task that resumes
  3/6  restart the hard lockup watchdog's clock
  4/6  copy the image back in real mode, so that pages the linear
       mapping lacks (KFENCE) don't fault
  5/6  stop the hypervisor writing the boot CPU's dispatch trace log
       into the image's memory
  6/6  do not write the timebase in an LPAR, and make up for the jump

A guest stops at the mttbl until patch 6, so no kernel in the middle of
the series resumes. That is the reason for the order: patches 4 and 5
deal with what damages the memory of a guest that gets past that point,
and patches 2 and 3 with failures that only show there. The numbers in
the changelogs were measured with the one patch left out, on earlier
versions of this series, before it was put in this order. The table
below is from the series as posted.

The series relies on something the existing code already relied on,
and now relies on in more places: that the kernel which loads the
image is the kernel in the image, booted the same way, so that what is
allocated early in boot is at the same address in both. That covers
where the kernel itself is loaded (the test configuration is
RELOCATABLE), the paca (SPRG is not restored), the process table and
the page tables used when translation is turned back on (patch 4), and
the boot CPU's lppaca, which stays registered with the hypervisor
(patch 5). check_image_kernel() makes sure the version and build are
the same; nothing checks where things are. I would like to know
whether that is acceptable, or whether powerpc should carry something
to compare in the image, as arm64, riscv and x86 do with
ARCH_HIBERNATION_HEADER.

Testing

QEMU 11.1.3 pseries guests only, ic-mode=xics, 4 CPUs, 4GB, with NVMe,
e1000e and xHCI plus a USB disk, under KVM HV on a POWER9 (Raptor
Blackbird) and under TCG with -cpu POWER9. Not tested on PowerVM. The
kernel is powerpc/next at 18aa406c518c with Fedora 45's configuration,
CONFIG_HIBERNATION, and so without STRICT_KERNEL_RWX. Userspace is a
busybox initramfs, so the image is small: about 120MB. One cycle is:
boot, swapon, hibernate in shutdown mode, boot again with resume=,
resume, then check that all CPUs are online, that a counter left
running in memory goes on counting, and that all three devices work.

With the whole series, little-endian:

  KVM, VIRT_CPU_ACCOUNTING_NATIVE=y, KFENCE off   6 of 6 cycles clean
  KVM, KFENCE on                                  6 of 6
  TCG, KFENCE on                                  2 of 2
  TCG, VIRT_CPU_ACCOUNTING_NATIVE=y, KFENCE off   2 of 2

and big-endian under KVM, one cycle each for ELFv2 and ELFv1, both
clean; that kernel is a smaller pseries configuration without KFENCE.
Clean means resumed, the checks above passed, and no panic, oops,
warning, lockup, stall or KFENCE report during the resume.

When the devices are thawed to write the image, every run logs
"xhci_hcd: xHC error in resume, USBSTS 0x401, Reinit". The controller
is set up again and the USB disk works. It was there in my first runs
too, on 18 December, and I have not looked into it.

Every commit builds without warnings with that configuration. The whole
series also builds without warnings with PPC_RADIX_MMU=n, with
PPC_64S_HASH_MMU=n (which needs POWER9_CPU, and KVM and the platforms
that select hash switched off), and big-endian with both ABIs, and
arch/powerpc/kernel/ builds with HIBERNATION enabled on
corenet64_smp_defconfig, g5_defconfig and pmac32_defconfig (for the
last, only the files the series touches were built).

What this series does not do

 - A guest using XIVE resumes, but its device interrupts are dead
   afterwards (nvme: "I/O tag 25 QID 0 timeout, completion polled").
   That was seen with an earlier version and not tried again with this
   one.
   The queues and routes the hypervisor has are those of the kernel
   that loaded the image. That needs resume support in the XIVE code.

 - PowerNV needs more than this: OPAL's memory must be kept out of the
   image, the offline CPUs cannot be left where they are across the
   copy, and XIVE and the PHBs have to be set up again. I have that
   working in QEMU powernv9 and partly on a Raptor Blackbird, but not
   reliably on the real machine, and will write about it separately.

 - Taking the image with KFENCE enabled still produces false KFENCE
   reports from copy_data_pages(), because kernel_page_present() is a
   stub on powerpc. The image is correct.

 - Hash is not tested at all, in a guest or on bare metal. Patch 1
   leaves what hash executes on bare metal unchanged and takes the
   tlbie loop away from a hash guest; under hash patch 4 only adds the
   srr_regs_clobbered() call.

 - HIBERNATION still excludes STRICT_KERNEL_RWX on ppc64.

Trung Lê (6):
  powerpc/swsusp: Don't run hash MMU flushes on resume under radix
  powerpc/swsusp: Restore PID on resume under radix
  powerpc/swsusp: Touch the hard lockup watchdog on resume
  powerpc/swsusp: Copy the image back in real mode under radix
  powerpc/pseries: Unregister the boot CPU's DTL across hibernation
  powerpc/swsusp: Don't restore the timebase in an LPAR

 arch/powerpc/include/asm/time.h       |  2 +
 arch/powerpc/kernel/swsusp_64.c       | 32 ++++++++++-
 arch/powerpc/kernel/swsusp_asm64.S    | 81 +++++++++++++++++++++++++--
 arch/powerpc/kernel/time.c            | 23 +++++++-
 arch/powerpc/platforms/pseries/lpar.c | 52 +++++++++++++++++
 5 files changed, 182 insertions(+), 8 deletions(-)


base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
prerequisite-patch-id: 174c8071bc0b89445b71dfd45e42618e90e512a0
prerequisite-patch-id: 46fb33067bdafd044163890007a2393ea0c15b40
-- 
2.56.1

