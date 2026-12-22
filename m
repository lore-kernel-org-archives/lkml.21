Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970831;
	b=KHnFP1irWtVF/fF7rmA8r1nja/2o9832JwPL0L3ldY4tWotzVCWPmRpSTzg2A2/ECHAX
	 UAS0HyXJnAfaas+/Qd7oCd3+a+SY++xs2Cpqcrhmcm+YiFSVnOHE0/lqNtR9FgnHR4ZKe
	 s48R5T9AvR/bvRJkAljj2iyZ38rAUmDRIS6JvMuReHgsr8Mr06DiamjIlFUCIlY/Penkv
	 E8wN4ZufmqxGM/QBl0mi/mavNoF8HtjFvpwS1I1prjex1MPMX6rEdTA6z3Tlzwli8PEDx
	 fS+ZbPwGP05TioD5wY1qjgThnny8pHkUo0p1zXP0YeY/4FeAiRxULusQ1+1ahzMzzCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=xxRsW/Qdh0Zp5g0h8kMYhQLHhftyI+6MukUc6T3AWQE=;
	b=cjj/O8OSvWIsjbsTM/rh5s0Rt+5A+Q5BpQrr2PtsP0MDLRdQL1a6HMlvsLDfE/N2EweL
	 qNzNL7l07LMV1Oe4Eoo6uhvIs6XaQh+ntHYKQMX61YaxuIxpyd7B8z5qU8yPI0XbIPyeR
	 IVVp5iigcWX18U6WMJ4I9a39jlAx7HweAbEZV67m3NEGxd4pgFEeSfepn/LjyO2tvmXZl
	 MFgQfC9UaAUOt6qx7WzVuM2RPHeUZbdHDJRU+fNzaOO72+wCUtjOygtzuBL6+vjG4mNwm
	 RZDRm97JO82hPHU2dHQNemOSKrqGjR4fj2Qk/BeOjJ6eC8AMXtoB82dNJW7Us9q/MVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BGDDQVgX;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A10606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:20:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0A10606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BGDDQVgX
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b903d98bf6so11964007b3.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:20:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970830; x=1798575630; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xxRsW/Qdh0Zp5g0h8kMYhQLHhftyI+6MukUc6T3AWQE=;
        b=BGDDQVgXiL9KLQg+FxWF+ta3m1QBsStHvn8m/unwP4NyzJOBYQsIBgLW2z2pkjhird
         RdhkH+aQZ+vKIudK2WTaSEVw2zOlxfl+PhzudfASIc0JsTDRuuTswWJu5gxyA+vhk54/
         +MGxDFmJijHxZYI7ehvjc7UiFHspo66LPUYrbpSbbBtGjV9i/JxTGGIaoF2jHWVcYbBy
         GIvvp3GDcH2AP3PFjozL2Xplp9KGuSMpqdLOlugkOtDdBGXGiY4WCoL2UypfvM5Zhiw3
         dalmgUf3fFJ3sRUlk2/gGbYzLvhvdestn7D5vmNjhV9HS1CQoL7XHBuHvLJGSgSBE+A7
         tJag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970830; x=1798575630;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xxRsW/Qdh0Zp5g0h8kMYhQLHhftyI+6MukUc6T3AWQE=;
        b=BWvukvfiLs5qPqnyFh/oyxMkot4wheDOwP1Fl5vdnlrapl+nxygz8J/AAwWKSY8Qh2
         WIUl9VcgMt6N7KlDC6AV74YHQDqiZ56OVKurvn2/yOomXBB7VZeo5mrZMGaaOsjM9Xdv
         QBOcc9uYWJX09usrshyFLyd1O/6lud2ypoxAXmDUPmPfCjPLJuawr5xAmuTg6cUhr3TP
         LreiA7L4WVIN4KT2PAEabLxX2BVrarzcKFq2Ret95hK+0vKRn5q3w3cBqdZpm+JIVikf
         rvALy6BMOpnBDTRxTlc8xTZZ6y/FCrj5dVX6yvcZcbqH9BMHnrQBb/YfWuyCezJonPbf
         QNBg==
X-Forwarded-Encrypted: i=1; AL+hErHiKwswcugivAbtzXaUSPn1xRyI+Bssa21gf7mr1WGQyFiA2aUcVZRn0B+SP1oeL9x764tIy/vIb/mvPg8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHafbepjDR/sPLT7iGadk6CgtkWRN/54yrZ7Bk7qP+vYKyQdMIs
	fl96whGXnV5/sw2nW5bQTxzLQA79/dm2JO3EbIWii4FkFGu0AioBr433FiAO/6ve
X-Gm-Gg: AZFdTZcj879BSZ+/6SWyGF1LbxFN+I99uzYWo0OCILsQTX96Rj9yLQqBwusP8qzr4AD
	Yb6t6kS08py5J9VymtRCuANgs7tYkKA3heeJneNAwCKHt/bQCcAZYffEhpAU6DbPlAolwMRf1k3
	eq0mndRj0rFaTcwNab1KtlryAqehLLKB10kd2D8lFbu4K4/Jd5mbmmmxr8C1prwfXIaIrRA9Dwl
	EGcAZL5x6ubFdimMzIrahzIC3axzvvs90KAnEYSBqxC608qr8auxf34D3CTEI39hR/MB+0JroQN
	fuGFgLu0mqZ421JkRdiT3ZPxVHBKGodFHJ9lSbjYJkq9S43WIMtHnJOlCn+j6n1pyMqkMWksh8p
	05O1otMYbfvHK67avA91cnJjhEhfkPO0XgiqoFPY8sfW/KsDqPYOp2rFfe+HnvioIsMxUqdSOW9
	yjdpB267Yh/CS/AyfuSgnD8XqbvbNy66Ilalc3YK4iR9eMugbMoHBfJRvljJyCsyG4k3MW3uH/R
	gps99mrjXBAnjpWbHafrtKuyTn2qcxPv/bz6yukkyxUevK/m/a8owMT+0NwQ5yM/JwAxxpiRaFo
	VljQ1h2HYNU7hnJFlhDjrRLw+dkoyYhDFhrttR64Ntfepa3cUT6vbsFoz83fBsVv7lwzC6umFPd
	r49YBUcdwtPAxFwaege+bBSJAtrgEXj2s2bIwLf9fqtUOIO0vGcqwmE+ek1pZgJo=
X-Received: by 2002:a05:690c:c115:b0:8b3:4b5d:b27e with SMTP id 00721157ae682-8b9192e4586mr8634867b3.97.1797970829612;
        Tue, 22 Dec 2026 12:20:29 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e24219a8sm4071769d50.21.2026.12.22.12.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:28 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:27 -0500
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH RFC 0/5] parisc, drm/radeon: make GTT buffers coherent on
 PA-RISC
Date: Tue, 22 Dec 2026 15:20:26 -0500
Message-Id: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMD3SQT3YLEosziZN2ixJTU/Dzd5PyM1KLUvORKXRMDM5CyVFNzQxM
 loAEFRalpmRVgw6OVgtyclWJrawG75fe5cQAAAA==
X-Change-ID: 20261220-b4-parisc-radeon-coherency-4062026e5714
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-parisc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3601; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=CW2Cpb0P8aMqgaJvmaX6uxsKH32ohW1LeBDsmyxSGIU=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bnetCNu4h13d+pHeIb+s+df/P5LakvP1V+N71kfL2
 c6obXRL7pjIwiDGxWAppsgSt16RZVbbjqU+p6V/wcxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkCGjhEDF6cATHXnN4Y/HF36Nr88+w9Nm3/VXzY2vi1KZdLdMPmGd3VvNz/c9eKeDSPDSfHXvhk
 tLed6zmfpGjJEMN8ozBQTePfMq+bnHMva94d4AQ==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

With these patches, a Radeon HD 4650 AGP (RV730) works in my HP C8000
with Mesa's r600 driver. Without them, radeon fails its ring test.

On PA-RISC, DMA snoops the data cache at the address a page has in the
kernel's linear map. The caches on PA8800 and PA8900 are virtually
indexed, so if the CPU accesses the page through a vmap or a userspace
mapping, its data can be in cache lines that the GPU doesn't snoop. TTM
and radeon use both kinds of mapping for GTT buffers.

Patch 1 turns off write-combined GTT, because the GPU hangs on the first
draw with it. Patch 2 makes the kernel write the ring and IBs through
the linear map. Patches 3 and 4 flush the userspace mappings of every
GTT BO in a command stream. For BOs the GPU only reads, patch 5 flushes
only the pages userspace has written.

I'm posting this as an RFC because I'm not sure about the approach:

- Should this be in TTM or the DMA layer instead of radeon?
  ttm_bo_kmap() could return the linear map address for contiguous
  cached pages, and the flush could be an arch hook instead of an
  #ifdef CONFIG_PARISC.

- The flush happens only when a command stream is submitted. If
  userspace reads a BO while the GPU is still writing to it, the cache
  lines it loads go stale. Do we also need to flush before the CPU reads
  the results, for example after the GEM wait ioctl?

- Would it be better to map GTT BOs uncached into userspace on parisc?
  I haven't tried it, so I don't know what it costs.

- Patch 3 clears _PAGE_DIRTY under the PTE lock, but the TLB miss
  handlers don't take that lock unless CONFIG_TLB_PTLOCK=y. A miss on
  another CPU can leave a dirty TLB entry for a clean PTE, and we then
  miss a flush. Is that acceptable, or should this depend on
  CONFIG_TLB_PTLOCK? On the C8000 that option made no measurable
  difference with one thread, but TLB misses took 6 to 7 times as long
  with four threads in one process.

Userptr BOs and BOs mapped through a dma-buf are not flushed. Mesa's
r600 driver doesn't expose userptr on big-endian.

The series applies on its own, but a C8000 also needs "parisc: iommu:
fixes for large mappings and IOVA exhaustion", "drm/radeon: bug fixes
found on an HP C8000" and big-endian fixes for Mesa's r600 driver. With
those, my GPU reset series and a patch that clears new VRAM buffers, a
full piglit run had 11652 passes, 6 warnings and no failures. The
warnings are all from ext_framebuffer_multisample_blit_scaled. With only
patches 1 and 2 of this series, texwrap and fbo-generatemipmap-formats
fail.

I used Claude to write these patches.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Matt Turner (5):
      drm: disable write-combined GTT memory on parisc
      drm/radeon: make ring and IB writes visible to the GPU on parisc
      parisc: add flush_mapping_user_aliases()
      drm/radeon: flush userspace aliases of GTT BOs in each command stream
      drm/radeon: flush only written pages of GPU-read GTT BOs

 arch/parisc/include/asm/cacheflush.h   |  3 ++
 arch/parisc/kernel/cache.c             | 65 +++++++++++++++++++++++++++++
 drivers/gpu/drm/radeon/radeon_cs.c     |  4 ++
 drivers/gpu/drm/radeon/radeon_object.c | 75 ++++++++++++++++++++++++++++++++--
 drivers/gpu/drm/radeon/radeon_object.h |  6 +++
 include/drm/drm_cache.h                |  8 ++++
 6 files changed, 157 insertions(+), 4 deletions(-)
---
base-commit: 1fe77ae4352dad3841cca7eba06b14d7e08d4147
change-id: 20261220-b4-parisc-radeon-coherency-4062026e5714

Best regards,
-- 
Matt Turner <mattst88@gmail.com>

