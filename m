Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798757225;
	b=tHdnVuQENL5o1YTkK58qXEheAFVgymUiTV3M6pWqW9dUEGTeV3rfxoue3nApV1ICkg9Y
	 9XDgaokfeeCapI6rgx1Quvh5d5YUn6A0IJKSYnbnL0qbpI5e2WI2SIFXdONw5EkweJHwB
	 ajHAmutLBIUkg/+KgkMQTVM0tJrDpU/TO1bYnHSuDm+bdSRKlXg4KjrPWC5BQ0rBs9DrW
	 FaQ9ARHc1VbmP/7WEDIdNNiQSdEPw0CAwrJqU6OH9aeE1mZVUJxwwqZVFKnhw9XAMhN7K
	 SYguOLWeKPNasxey6GaBWjGaZTNNVkSH23boPQDQtvl75kfCSaAdGTIZ4w5usOYZ3hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798757225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=EtKuOg4VgTWqodcUrOfq0qCkbHd6rSdTDdJqxo5ck6c=;
	b=RREG/jb6cVkEjBZ6KDv2lbo3ZViYb+oM3mlFfkXtV2YzuoLDVo8YAAlXd0ZXVK/qN83b
	 ryDX2gquoKemG7SMdEwI3wjqIMCKDnpx1WHvNnwwUuo8zYcYsjv5jODJu/GjCx2EViaMd
	 8+r08Yl8CMmQg+Y+isuI8b7Z5C/02EDv0JaithAsU3d7f1jKyQTUC3kyxiLXe1u2xUXzY
	 Bj3NDdLApJqbelu6SCEkz1oMmNSCJ9V+vII//WbtW8JM4u4IxQVJtQSk47iS+DBqV43Pz
	 LW0sLjhxdeUVyKnPsOZ+stiFxrevJEboPFQ/QDRCE9+jV7O6Jq5AZ6QgW4IeYN3CTIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nO1EeD7T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE1D8606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 22:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE1D8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nO1EeD7T
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5606ff21b94so127685491cf.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 14:47:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798757224; cv=none;
        d=google.com; s=arc-20260327;
        b=VymjSQ1L4YhkKUWlZA7S0FYPNrCFsKQvb+sb0385U3odY0tzGYVx14oqdxJyN6XNEV
         LqqKHXo9V7Ewucjhhy8mvxftuuDNPTv8odbjgcd71s7CBJVjsiFZI8EMJV6UOQLQWVAL
         4NzBAFypIi1wZvRSZ6bJoUucOxbYgb7pgCyOJQxtR9DIZT50H7+1fmqz6RtM4q8uWKQE
         vz8eQClb9LXUWv5Xudjw6BxMdfSWj9rcqY2aYyicUrtVoz19rr6bAcQIzjBehkEaS7Vg
         knv8x5g1aiK68tej37HSkrc8u9B7ZXGhncglOwqfOiNiacgQQ9OtMiWlHnPqKQfyparY
         DVWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=EtKuOg4VgTWqodcUrOfq0qCkbHd6rSdTDdJqxo5ck6c=;
        fh=bXHci0EOlFzRTv/kvLE89XfZ0mORlgR3Qm5uHCFwZCA=;
        b=nEfXtfY7o3zu4NCO6xpvy8l953t1BnCQuyMi1Xe0JRzX8KOkyzR3o1iR5MC0I1lTuF
         vDR3Gg6F+9jHHmAB7Vx+2/g0KWH9VDMjkM4+dVcJyVCHdhkwGf2ecTvv+nbSUsUp1RTC
         Odi6hFKR9SUAZpHE1/bJhU9vijHvZ30pw8X43JWQbJqAns+K+iSuTPsoAiJZKHzH0AGC
         5m1MZO78EDjLo60b5tfgal/0O3mx0yIpQCOR6ubVqlGJBfBwjjn7RjuSzlGSUZ+/rean
         mTs0YJ4kVUrF6xJywpW2beL5y6ddXVQVaGOHqN+tCKIeqp02sKVH9uhn5JRCocVmXM06
         Jb0A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798757224; x=1799362024; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EtKuOg4VgTWqodcUrOfq0qCkbHd6rSdTDdJqxo5ck6c=;
        b=nO1EeD7TTm51DBSlnsPu4hgiEZC3dmbRMGTWtkXsmUbyEhLhYpslIseQenwyHMn/Yz
         EwXdNOwFo7LjOrhCyqfd3Ud1ubX+liRPzRtOGZKP6XgT4EJfDLMTTS+tbMkQEbqsqVm9
         W+hT4H2N7O+Hl/dKTvSTHFqNnBD95MVMYG0g6e1XJdxfxo3oNXsNXoxESaW6C7XJN3p5
         7EwufIfsBs9R3IHp2kaas6WWwzdakRYEq4prYL29vA+P7gy4ZZ9Tq1Tow4zEJn5j8qCZ
         9DKQldXgFREwtKxKd/wbDsw2RHDHpdk45v5Wi8CUhJBZLKL2WAAw4zvCeyulDqmqba1z
         Ou/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798757224; x=1799362024;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EtKuOg4VgTWqodcUrOfq0qCkbHd6rSdTDdJqxo5ck6c=;
        b=VWyrpLh6ay1N/VQyMkv1n9Y3okHMjd4bPPE593YZBQ6nxS/lNvLjnzDajYtmgwJ4uG
         pQyrwQK8inxe7uqFuSpSv8OKUEy9Ea+IM1I47c5rNd6extZVyM/duhslxFAC9ufqjpTb
         GMepx1jNP4AutKYZAKroQpDemxE0N+wG4igLjN7Irn3An1/tHu6ojEyBzPsuUOlzaAUX
         vZju/or7MMj1NOw63LG1CfOgZWTc89LH7rm1NGiQ77qYVfwnbsrvUA7IHti9D92BPW8J
         DLlvtZi1KCOgC4/qv4ljJBZ3sDExdram5SwgpjYYHpAq6wbhYd0U1lvuYZQSoIsgxpN6
         yZmg==
X-Forwarded-Encrypted: i=1; AL+hErHeBD+2Uwkt5DbudVJIWBn0Ng0GE49vO+6oPPZbYU6a+0IuIbbU/lOXpkWk7yp2EF3v07y95KONCaVAPpM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDEzYy0r1A9EREcQgO3JXNAS6ssqR/eSdWFu/hLF+8IcCJxIoH
	EK6oSC3k29oiumxg5DqJ3clHLg3QgyXk5zgzA/Jzye+sxXbDl1WT4r2LL3y84qem8eV3cwphcSy
	UeBHKAfGHdcAHilx9LorAbBcmmI+s+oxDpsxQX7U=
X-Gm-Gg: AZFdTZeSJvXa1VpmjxcElbk5nvUVAjYG6o2SZJPEZzd9Ed7h6fs+dQFShHCsjlUBpHz
	2vy61GqqO7/pKVbBdhnqOgMKkwjVstzQqUBRf2BmjAKKnYiz3ajcCbMeFusIX5bYX6ttk+JhTyT
	OIP1/d9zWhMvBLaJZApJ5ZTFcC9gqX07/88haD1yVG5PQ00EN9Tst+9C59/thsrD8GR+E036WV5
	5TXHbGgID25WjEezGoRgvzJAyqgtzDpi6Ksv4aP96V8Vb98a6zZc2nLCCXMAYkxVTa/FaASJkOE
	CM6DyH1E9tzQP7XyNqRU18eJiluHHwFXcsGnEuHhk+DjCVuTKhqK7cgDS0gwWgB2bU/FmJolODF
	+8wHHYIiZJURbOvQ3ICXhwdU0T7TBV4PwPU2MBdl15Vx/91zMdprg74VlNKuqAzccy/AjimrMkY
	wSQCtv9TdPyAdb4/Bp7JcMO6fETknJHlYNS/v9EYIyFCE=
X-Received: by 2002:a05:622a:560d:b0:533:983b:e53f with SMTP id
 d75a77b69052e-5608f49b108mr433416801cf.59.1798757223860; Thu, 31 Dec 2026
 14:47:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Dave Airlie <airlied@gmail.com>
Date: Fri, 1 Jan 2027 08:46:50 +1000
X-Gm-Features: Aa3M54oSaODc9p0VFJn6nQWdrtDd_vc8v9JpaNFSnHjzEHhgP96GZ9mVdls4NI8
Message-ID: <CAPM=9tyRpr=T7hbpmSwK_6xF3TmPoP1Do2jddb7pp4=rRTxdtQ@mail.gmail.com>
Subject: [git pull] drm next fixes for 7.5-rc1
To: Linus Torvalds <torvalds@linux-foundation.org>, Sima Vetter <sima@ffwll.ch>
Cc: dri-devel <dri-devel@lists.freedesktop.org>, LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Linus,

Happy New Year for down under, might not have caught you yet. This is
the I've no idea what day it is pull request for whatever was sitting
in the queue.

It's mostly xe/i915 with a couple of patches to finally enable GV11B
tegra support on nouveau.

I've got a follow up fixes pull from the other timeline, will send it after=
.

Dave.

drm-next-2027-01-01:
drm next fixes for 7.5-rc1

xe:
- dma-buf, prefetch and BO migration fixes
- vm bind/unbind and user fence fixes
- GuC PC frequency bounds fixes
- vm/bo teardown ordering fixes
- VF bo sleep evict fix
- SVM get pages retry limit fix
- parallel WQ snapshot fix
- fix resume racing a pending suspend

i915:
- Sanity check GuC-reported hwconfig table size
- Don't WARN for a missing DPLL0 override bit on SKL/derivatives
- Validate the CPD entry offset before manifest read for huc
- Validate the CPD entry offset before manifest read for gsc
- Fix OOB access of reset_engine_count for compute class
- Bump surface alignment to 32k on MTL for async flips
- Fix error handling onion in intel_framebuffer_init()
- Fix VSC DSP when PSR/PR is enabled
- Avoid out of bounds access in pmdemand port clock readout
- Fix HDR or eDP panels which use Intel AUX HDR

nouveau:
- add fuse clock enable fix for tegra
- final tegra GV11B devicetree enable
The following changes since commit d38fec6627e2e412506457d1c17f38a68e9bce38=
:

  Merge tag 'drm-xe-next-fixes-2026-12-17' of
https://gitlab.freedesktop.org/drm/xe/kernel into drm-next (2026-12-21
07:14:39 +1000)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/kernel.git tags/drm-next-2027-01-01

for you to fetch changes up to 3cdc1429d35b9986c28708010e7d5f432b37286f:

  Merge tag 'drm-intel-next-fixes-2026-12-31' of
https://gitlab.freedesktop.org/drm/i915/kernel into drm-next
(2027-01-01 08:21:14 +1000)

----------------------------------------------------------------
drm next fixes for 7.5-rc1

xe:
- dma-buf, prefetch and BO migration fixes
- vm bind/unbind and user fence fixes
- GuC PC frequency bounds fixes
- vm/bo teardown ordering fixes
- VF bo sleep evict fix
- SVM get pages retry limit fix
- parallel WQ snapshot fix
- fix resume racing a pending suspend

i915:
- Sanity check GuC-reported hwconfig table size
- Don't WARN for a missing DPLL0 override bit on SKL/derivatives
- Validate the CPD entry offset before manifest read for huc
- Validate the CPD entry offset before manifest read for gsc
- Fix OOB access of reset_engine_count for compute class
- Bump surface alignment to 32k on MTL for async flips
- Fix error handling onion in intel_framebuffer_init()
- Fix VSC DSP when PSR/PR is enabled
- Avoid out of bounds access in pmdemand port clock readout
- Fix HDR or eDP panels which use Intel AUX HDR

nouveau:
- add fuse clock enable fix for tegra
- final tegra GV11B devicetree enable

----------------------------------------------------------------
Alan Previn (1):
      drm/i915: Fix OOB access of reset_engine_count for compute class

Ankit Nautiyal (1):
      drm/i915/dp: Compute VSC SDP late

Arun R Murthy (1):
      drm/i915/display: Use crtc->pipe for pmdemand port clock readout

Balasubramani Vivekanandan (3):
      drm/xe/guc_pc: Make pc_get_max_freq return u32
      drm/xe/guc_pc: Refactor pc_adjust_freq_bounds
      drm/xe/guc_pc: Clamp the minimum frequency to RP0

Baoli Zhang (4):
      drm/xe: Reject binding a VM-private BO into another VM
      drm/xe/sync: Do not WARN when a user fence address is not writable
      drm/xe: Fix notifier_lock assert when unbinding a never bound userptr
      drm/xe: Don't add fences to the BO of a never bound VMA on unbind

Bommu Krishnaiah (1):
      drm/xe/hw_engine_group: Fix resume racing a pending suspend

Dave Airlie (4):
      Merge tag 'drm-xe-next-fixes-2026-12-22' of
https://gitlab.freedesktop.org/drm/xe/kernel into drm-next
      Merge tag 'drm-intel-next-fixes-2026-12-24' of
https://gitlab.freedesktop.org/drm/i915/kernel into drm-next
      Merge tag 'drm-misc-next-fixes-2026-12-30' of
https://gitlab.freedesktop.org/drm/misc/kernel into drm-next
      Merge tag 'drm-intel-next-fixes-2026-12-31' of
https://gitlab.freedesktop.org/drm/i915/kernel into drm-next

Himal Prasad Ghimiray (3):
      drm/xe/guc: Skip unallocated LRCs in exec queue snapshot
      drm/xe/guc: Skip parallel WQ snapshot when LRC is unallocated
      drm/xe/svm: Limit get_pages retries in the SVM page fault handler

Jesus Narvaez (2):
      drm/i915/huc: Validate the CPD entry offset before manifest read
      drm/i915/gsc: Validate the CPD entry offset before manifest read

Matthew Auld (6):
      drm/xe/bo: check placement before early return in xe_bo_migrate()
      drm/xe/dma-buf: keep non-p2p imported buffers in system memory
      drm/xe/vm: make PREFETCH to TT sticky
      drm/xe/dma-buf: propagate xe_bo_pin_external() errors
      drm/xe/dma-buf: reject mapping VRAM-pinned BOs for non-p2p importers
      drm/xe/vm: fix off-by-one in prefetch region assert

Mikko Perttunen (1):
      drm/nouveau/tegra: Add device tree compatible for GV11B

Sanjay Yadav (2):
      drm/xe/vm: Do the final GPUVM put from the VM destroy worker
      drm/xe/bo: Put the parent BO and VM last in xe_ttm_bo_destroy()

Sasha Levin (1):
      drm/nouveau/tegra: Keep the fuse clock enabled while the GPU is power=
ed

Umesh Nerlige Ramappa (1):
      drm/i915/guc: Sanity check GuC-reported hwconfig table size

Ville Syrj=C3=A4l=C3=A4 (3):
      drm/i915/cdclk: Don't WARN for a missing DPLL0 override bit on
SKL/derivatives
      drm/i915: Bump surface alignment to 32k on MTL for async flips
      drm/i915/fb: Fix error handling onion in intel_framebuffer_init()

Yitian Shao (5):
      drm/i915/dp: Drop LSPCON check from intel_dp_has_gamut_metadata_dip()
      drm/i915/dp: Attach HDR_OUTPUT_METADATA on eDP with TCON HDR support
      drm/i915/display: Check gamut metadata DIP support in LSPCON HDR dete=
ction
      drm/i915/dp: Always write the HDR content luminance
      drm/i915/display: Force a full modeset on HDR metadata change

=C5=81ukasz Sobala (1):
      drm/xe/pm: Keep BO eviction for VFs on non-hibernation sleep

 drivers/gpu/drm/i915/display/intel_atomic.c        |  19 ++-
 drivers/gpu/drm/i915/display/intel_cdclk.c         |  16 ++-
 drivers/gpu/drm/i915/display/intel_dp.c            |  48 ++++++--
 .../gpu/drm/i915/display/intel_dp_aux_backlight.c  |   9 +-
 .../gpu/drm/i915/display/intel_dp_aux_backlight.h  |   3 +
 drivers/gpu/drm/i915/display/intel_fb.c            |   2 +-
 drivers/gpu/drm/i915/display/intel_lspcon.c        |   5 +
 drivers/gpu/drm/i915/display/intel_modeset_setup.c |   6 +-
 drivers/gpu/drm/i915/display/skl_universal_plane.c |   9 ++
 drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c          |  27 ++++-
 drivers/gpu/drm/i915/gt/uc/intel_guc_hwconfig.c    |  18 +++
 drivers/gpu/drm/i915/gt/uc/intel_huc_fw.c          |  14 ++-
 drivers/gpu/drm/i915/i915_gpu_error.h              |   2 +-
 drivers/gpu/drm/nouveau/include/nvkm/core/tegra.h  |   1 +
 drivers/gpu/drm/nouveau/nouveau_platform.c         |   8 ++
 drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c |  22 +++-
 drivers/gpu/drm/xe/xe_bo.c                         | 132 +++++++++++++++++=
++--
 drivers/gpu/drm/xe/xe_bo.h                         |   7 ++
 drivers/gpu/drm/xe/xe_bo_types.h                   |   7 ++
 drivers/gpu/drm/xe/xe_dma_buf.c                    |  42 ++++---
 drivers/gpu/drm/xe/xe_guc_pc.c                     |  38 +++---
 drivers/gpu/drm/xe/xe_guc_submit.c                 |  64 +++++++---
 drivers/gpu/drm/xe/xe_hw_engine_group.c            |   4 +-
 drivers/gpu/drm/xe/xe_pm.c                         |   6 +-
 drivers/gpu/drm/xe/xe_pt.c                         |  17 ++-
 drivers/gpu/drm/xe/xe_svm.c                        |   5 +-
 drivers/gpu/drm/xe/xe_sync.c                       |   2 +-
 drivers/gpu/drm/xe/xe_vm.c                         |  89 +++++++++++---
 drivers/gpu/drm/xe/xe_vm.h                         |   6 +-
 drivers/gpu/drm/xe/xe_vm_types.h                   |  15 ++-
 30 files changed, 524 insertions(+), 119 deletions(-)
