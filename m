Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448126;
	b=DkJkmMDmMDwweaFRV7LPitpvKBWs524jO5oRBpups7B/aFYcUZvuAAl7frdaS1bnGQU9
	 Zzugbhma8//BIqVTLjPl/Zei24FbkgfvEKLSTqndfm0jKdHK25gi6nd3IQYY3WWwDLCEa
	 rp/z5+70r8om39uQIej0gha4OlWQbQqXyhf1IzIQGpkJJrK+X4tcQAdQ+0djqQ8L7bq58
	 qvsTqiQ3BjD2Z0c5/lQ0zU+BhDAwZMEbfIqnI5tBMB9TB2Kajs8DN6flkcwGQ/BOl4PjP
	 O7DhwjWHzx5nll/20oOIvQvt28iwieA9BAk17tne+y9Z1WpOtwk7PEYPX/pH6F6JHVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rW8DzRhjMoMM8Kmqr8ATjs5BJP4PDjKss+bG2MBN04Q=;
	b=H5pVas2djhdy0EZnzLQEHluQbAXTUKGi3zYaokVp/sj74/W8y8Dqosklk3IgXyVjmALc
	 KUn70CWU7EiLHAG9mpSD2z1+QTSLCeUAO2QDPMlhqAxtCIAPPt0HwaukkH64bFbmeI6xi
	 yVV0cGf3rYv+ZgoCyzjr/6kckXw0u4DH8nY8of6cd8UcdHFX1DupQggLZdSMKyGeNeISm
	 tVhTS7HKf8fyfTKUBPFK1P7ELPlAVHgPU2I28gcnjQaCF6HCMA5omMMvDYP+/61H3ypsz
	 gRJ+yShQ0sn3C2DN09JX6bPyxm1h0aujHQygQN7vfttcWxGO4F3S07Lmw+UXjqK/HMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xakI5fl8;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05173606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05173606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xakI5fl8
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-483c607ccb4so1294417fac.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797448125; x=1798052925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rW8DzRhjMoMM8Kmqr8ATjs5BJP4PDjKss+bG2MBN04Q=;
        b=xakI5fl8J/rLlw1wgvKc0xRwTAPs92AC3XQ3iheKLrB2g0X0d67Sfd4+48cuYuM6tu
         ulrrVVF82Hxyd/418VtGx5Q24lvQtonzhZgioGiQbvhsng+CadFDtCsBS5RzscegPapl
         3QQnItFmV4I6IyY6+cxk2LVkcw2VxfOmKf6SyM7/uDWL4Y8ndU///cCjH5AwuLgN9vqk
         whKms1XS5RUF/P2vwpqGBVm7dh6U78Gfy4RUysfG4BxkXwY25SWh2FS7/VouJSfHxw8M
         tnC40kf4/XUQvbnKpGqKVaF93jeE8teMU7Z2JP2YihepkurDsznupmqXP5vi6hxhPrhe
         T+dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448125; x=1798052925;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rW8DzRhjMoMM8Kmqr8ATjs5BJP4PDjKss+bG2MBN04Q=;
        b=WETC+WN6ZJyiJgE0Xkej5+0/oyQX7OXwcy64dszH936dOaZTvy64aBLPRNdyrnMWUS
         zoM4SnUlbqWjGYFUtHgC3moWoOXoecEY/pT5KaP93fJiR0hxX+swwT3kEGPaplRj4kg+
         RgZr/D8ub9wOOWiMmc9BZaGs/TZudBXFnKYqL0+zRuB8OP/rjdOrC2uq3s5+f9PvZf9N
         d7Q71Sf7XSupTxaF4ls5CT4x4FBrF58NT0za/PY6ZQaC0BMWY3znx6cKoLKvFN0Nbj1W
         E8LJRgTNRdR5CfjCXvBbnLxO1xfY6BmyhLvA/hTJ+96wbcWpIbPy508SZGPBf3NTkR2a
         tg2g==
X-Forwarded-Encrypted: i=1; AL+hErGosRgXAwD0yPj8nuuW1v4Rx/+EW0VD6SWruBGwomoOa8sLnne8/cG8n3jouds3YDXXQq4xW5fTPAcwZx0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRKJB93znFSXvTshJcsPilnjbw2AIfKCKMDL5pEFP4MsBUQNAk
	J28ESBIQV4pVkw8AZuuOv3MLmBJFwiXUGWXSgLEnUMUnPfxesOmS9qSr
X-Gm-Gg: AZFdTZeJ+kZpolYWRzZHHizT1ownW4+Iq2LugT1t9DIcmTvp6zF3yBR5M1eTmKWvYDP
	kIud9XUUUlDviMmO2Ae3ZpzLBGqgn9JNhw/wOexyzsDiWnZeBIBHed/lOXDO79P8UFi0tnhWoFc
	UJA22GhpP8t+m6WMPEflWJFELzH2qGAqxIJKp7R5i29R4/w5wIe4EV5UKYMvq5rT/CyPxqStYG+
	Cke/Z/u+bfKyJEDM3jvJ2cJv5qCLLNIeQaGkV2o+77Cxm0linZrm4BHIRGi0Ps0layjXNptpIv2
	Zb1rXBxWvr20qTyFZsv5XusUe51SVPalRKNxn+N88Z5sNuQj0Nt8cFLRoUlwrM6JUXV8kqIMILe
	KYaP8CnY1FKOEkdVgEKWR6JhstJLSj9eNl68sf/YSDAAo5oxOftwPsT7BTGkSqOMKIMaVC2DCbq
	dnY1nx50RnEbGH4CpF7mzNnrMaRbk9rHwkIQk/xNEtDDp43PGWUz/bJUIuMJz74fsb+DE3lchlT
	xmiwiAiCjfAcw5gzGzRAylQnpnm4FYlMqrI8niFtpB3rhtaj0NypOSizlSnJAKpgWDaoLYvqAS6
	J6OuPFIqfUzcIssxlDKO0Yb7s6oyD1FQNyYB8Qkpjze9U+6vTHiZNrmwtfEyciAhcosiXs1WExV
	sNAi+mcHt43C2BRCCSdsvm4B31NWqZmR8JQ+ZxvsXPKJwed+1OMqMF3zkSSHdw8xJGL+cARi3gZ
	oODcyqf9oZqbrrRQ==
X-Received: by 2002:a05:6870:6712:b0:4be:8ad1:9a0a with SMTP id 586e51a60fabf-509251aef2bmr2639779fac.60.1797448124926;
        Wed, 16 Dec 2026 11:08:44 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1730bsm5987201fac.3.2026.12.16.11.08.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:08:44 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Fei Li <fei1.li@intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 0/3] virt: acrn: Handle a VM the hypervisor refuses to destroy
Date: Wed, 16 Dec 2026 19:06:11 +0000
Message-ID: <20261216190841.4149960-5-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

acrn_dev_release() frees the VM even when the hypervisor refused to
destroy it. The VM is then still on acrn_vm_list, and ioreq_dispatcher()
dereferences it on the next I/O request notification. Patch 1 leaks the
VM instead.

Patches 2 and 3 follow Fei's review of v1. Patch 2 keeps the module
loaded while a VM exists, so a leaked VM cannot outlive the module code
that its threads and callbacks run. Patch 3 pauses the VM before
destroying it on release, so a VM whose device model exited without
pausing it is destroyed instead of leaked.

I used an LLM to help write and run the reproduction test.

I tested this in a QEMU/KVM guest with KASAN on 7.4-rc7 (f44a4fe50d4b).
There is no ACRN hypervisor there, so a test kernel replaces the
hypercalls with a stub that follows hcall_destroy_vm() and
hcall_pause_vm() of the ACRN hypervisor: a VM is destroyed only after it
was paused, and a real-time VM can be neither paused nor destroyed. The
test program creates a VM, closes /dev/acrn_hsm, runs the I/O request
dispatcher and then tries rmmod:

  mainline:      KASAN reports a use-after-free in ioreq_dispatcher(),
                 for a running VM and for a real-time VM
  + patch 1:     no report, the VM is leaked, rmmod unloads the module
  + patches 1-2: no report, the VM is leaked, rmmod fails with EAGAIN
  + patches 1-3: a running VM is destroyed and rmmod works; a real-time
                 VM is leaked and rmmod fails with EAGAIN

If the test program pauses and destroys the VM before it closes the file,
there is no report and rmmod works on all four. I can send the stub and
the test program if they are useful.

Changes in v2:
- Patch 1: shorten the commit message, no code change.
- Patches 2 and 3: new, as suggested by Fei.
- Test with a stubbed hypervisor; v1 was only compile-tested.
- Drop Shuo Liu from Cc, as the address bounces.

v1: https://lore.kernel.org/all/20261111015250.1037116-2-oss.patchbox@gmail.com/

Yuho Choi (3):
  virt: acrn: Don't free a VM the hypervisor refused to destroy
  virt: acrn: Keep the module loaded while a VM exists
  virt: acrn: Pause the VM before destroying it on release

 drivers/virt/acrn/hsm.c | 17 +++++++++++++++--
 drivers/virt/acrn/vm.c  | 13 +++++++++++++
 2 files changed, 28 insertions(+), 2 deletions(-)


base-commit: f44a4fe50d4b32a2724e239ebdfacb150f0159a3
-- 
2.56.1

