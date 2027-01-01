Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762787;
	b=eiJ6BvqenkgNpD5KPqRWck9Wlsw8u2eGFFbKiZsGHZwTIwQ9KtC/aga0FlVavyyisIgQ
	 cWmdsLQOiJvEa5jwtD7Bttt+A4PbtK0/ez3DFlfaElPqlchaCBZm1qGHLNeU8/iXI5oGv
	 TVmAm7hwHhvOAE6Etmx0jbI1VRm1fV0bM+Lrp3pOWnj4JHSMv/eu4Jw6FqsqmlnELpls2
	 ajXAQss9eY9ohNl4Nc5dGf+8nnJqIXFxyAAW7VVnlCR1rGApmsB8YlQkm0MfayNBU9ixI
	 fOOb8vq0iVDZHl24JkUsrgtxPic/JMLml9nZCfXUf24rxUl5dEwF7RLe78LJpNbSwzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=WbqJ2XCH22sMaGAS014r2wYUwQFOIOkEPkcCoTRNccM=;
	b=GKUzcjzduaQe2sV0TljZv1t54oxIijFUhiNl4iU8QabGGloaEP3V+d/A9ND5XfaOo1+9
	 FO5rKTcJbbhQKxISGDxuAkShjVWaeOQXqQDR7NYdznuWrOG6xVFWyxH43DZnKB6UBDja3
	 6BVakIbNDS5U5QD4lmHpurQ38mUD5xXHzgjHqVqDGq05yfYT3aAgkp4px2w+DJKkGrNoR
	 XrFjf/CLvm6epHk61Wi3BT9M8ck8AQD3BTsFncL21NuUJtsMjIXGAmi4sWCiJqJxywBo5
	 oC6/QQBgmA7ZRxnTNznPZdmhL09y3QWhoQBkYZ/JIZlaoonfP6esHRxqYuRK3SJTfwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L+7pP9h7;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD30606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAD30606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L+7pP9h7
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bf34cbec06so31004295e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762785; x=1799367585; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WbqJ2XCH22sMaGAS014r2wYUwQFOIOkEPkcCoTRNccM=;
        b=L+7pP9h75PVuM/jldhr59QsgIXsIut1T737gz7S17XZQdeVSzGlFfJM644CTZz3Puv
         GpH3gpRp5xhCLPAy0y5XlW9H/XOpiwbfUfw7K13vHqTR8YS9b7gRhGZReXb9TWbSeIKq
         o7HxA3RhE8cCzmo5O0iyGlvND6Vaft+o6MPC27MhKtOPJLMzeNAufr0BwThRODzua/MU
         FiUt1n6mpQeg7rMUqJBNsJtDsYbcyr3UijZZTavxxy8Wg8T8VTW7kg+W7LB1NH/ejCJG
         xIGireOzzUx3A681Yo+EQsnjvDSMQYIR+jhk4Rhw5oQ/RqN5/C8KJw8SEvsWcumhUU0e
         VxLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762785; x=1799367585;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WbqJ2XCH22sMaGAS014r2wYUwQFOIOkEPkcCoTRNccM=;
        b=Hi6MpNLRTHNgZAL+pTfdPiu11qU8dFYznzHwdbpY7gCaVJOX9FfMPwg5Ad1UILMZRZ
         TxoEqv3/OErA07yoNb59UYwE7u2oBAndrEg2GljCCVUIWDmT3Y9p+fBnZENuvQpPajKH
         HOH9uRXfwRjkIqsRXuV/CJlH5f1p7TkPNyJn5bFGreZFDLmBJR6t+J7aDgpHcGAMrfRn
         AC5r0tpvq62C/0qdN0W3j68kHB6L/x36BDhjNa2ZbY836ChV7FQxbqDFv4topdPfJ9iN
         O45lgXpds+9Tp4F8poEqr2T1v5ourt5yioE9VFTJX+QAC9nezCsP/ZC8anqDWTAg3Bi2
         wisw==
X-Forwarded-Encrypted: i=1; AL+hErED6jw6KOvtk/XxAMMA3b1gTv5UXpg3ZZaaXQgjlwBZLeNbARjOuMQrWjDcGdZiIyNc4fhWdA+m/51B/nY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmnK6x8/10xp2VUqauuNzOezlfg+RPJUR0jK8fYtddejPnSHOF
	9lLznE6v6UUo8HUm/cub9MSCIjc03XXlkQBfRhEsolvYtIpBRppnqwtiWW3ZWGPR
X-Gm-Gg: AZFdTZesjR17wMa1xsSApoUl/AtfXotSjQ3A3Q1uFaIqNEpuBJJ2+R/jCLV88XNRzrC
	dCjp9HH/tkuc6WvhqT/AnssJXsPtIYRm4gClgQorzrPE6dns5kAKILygeoKE7Sj+LaR/XRYCMRg
	2k9+A2zV8Rj5KYw9kmO1b2H0NCGLfh7/YUeGccysA0xS8QiYRFC2O7d+or2Or2v5ftQ8YSwsFTi
	AqcmPZjvx+eTeHCBAeD5LOqf2Xw6/pZ2yw7NKzPOc8iSuRXcC2j+cALiCN2vyZ+LE8Vz2XqBIZW
	B5HDkG3u6Lou9LLQNd1kr1tmsnOetybY9YY2jJBYzOKj71DqbGM2HZcLdmt1u1fwAhkH9s85JVC
	Wt74REl4xmOJ8sAvlxDRbU/A68zn2aaQ4Qkp/1LUKr/Yfnbw6ypnEItZ9Z4HRJ0eNpOcd/fa8Qe
	U50o/aDkN0qEnTKs3ClK8uZuPnDvYcdtF2OJ9nrMako8PFCm2OPE6QxWQPeXLn32LNwWNEdwXJb
	z/IP2X/TsYMbVvw0hK6dMLBYaH/kmVqhUbOWTS5VZZW73CmYTHg/gNPSYnXZc3EGUYm8UR52zml
	UMMHJK+Dgd4PzmmPrplfnNstzNnsjdddApmyY5jWACG1Y8n7BfbbPSGEjQ==
X-Received: by 2002:a05:600c:4f50:b0:4bd:93ff:caad with SMTP id 5b1f17b1804b1-4bdcf8f01b0mr448516405e9.33.1798762785188;
        Thu, 31 Dec 2026 16:19:45 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm58929030f8f.41.2026.12.31.16.19.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:19:44 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Subject: [PATCH 0/2] drm/imagination: Free list size and address checks
Date: Fri, 01 Jan 2027 03:19:37 +0300
Message-Id: <20270101-pvr-free-list-grow-v1-0-847827ac9784@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrDvQpKKhV5Eu1Ex0SlGZiVYQ7
 27U5Vv8v4GSMCm8sw2EFlYehwTzyKDt66EjZJ8M9mkLY18Gp0UwCBH+WCN2Mv7Rl3npcutdcA2
 kcBIKvF7T6nNb5+ZLbTxPsO8H7TeZQXYAAAA=
X-Change-ID: 20261231-pvr-free-list-grow-d747842d8f8b
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>
Cc: imagination@lists.freedesktop.org, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762783; l=1668;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=S4zyVC9k1EvPIV6ASRGZTGUzv0h6xpnKFCKl5um7RGk=;
 b=0u/tM7k0lTyldOr5VffybgNjPdnIT6ydPM2qdfhT0KpAo7EUv36BewNFPzukhga577d7IrlLJ
 wgvxX3dxd/7Dxy65myh2zyQqkFqvO5QKkeWEIzVybXsuEco0AGCvsJt
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

Two checks around the free list memory.

Patch 1: the create ioctl accepts grow sizes that don't fit in the
remaining space, so the first firmware grow request can make the kernel
write outside the free list buffer. The only thing I couldn't check is
whether the firmware refuses to request such a grow on its own.

Patch 2: the free list address is checked against the mapping that
contains it rather than the mapping that starts there.

A related issue I did not address: the free list keeps a reference to
the object, but nothing stops userspace from unmapping
free_list_gpu_addr afterwards and mapping a CPU-accessible buffer at the
same address, as far as I can see (pvr_ioctl_vm_unmap() and
pvr_vm_unmap() don't look at free lists). The firmware would then read
the free list from that buffer. Fixing that needs a decision on how a
mapping used by a free list should be protected, e.g. refusing to unmap
PM_FW_PROTECT mappings while a free list refers to them, so I'm only
reporting it here.

Based on current mainline (f69035c81d). Build-tested with LLVM=1 W=1 on
arm64. Not tested on hardware.

---
Orkun Emin Sarı (2):
      drm/imagination: Don't grow a free list past its maximum size
      drm/imagination: Require the free list address to be the start of its mapping

 drivers/gpu/drm/imagination/pvr_free_list.c | 20 +++++++++++++++++++-
 drivers/gpu/drm/imagination/pvr_vm.c        |  2 +-
 2 files changed, 20 insertions(+), 2 deletions(-)
---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-pvr-free-list-grow-d747842d8f8b

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

