Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797628618;
	b=xxekfXAUpnw2TTcXUWaGNyV04ky9t2e2Fx/kdSXyhSNGDNjchD7bViYVyE5HoV/AKD3a
	 kJhfpgdRoNK+qFfKVk21XC0ykEMPlR2ULkhKek/nTJsu5pKLi58jrvvwCXjomvCO7L12r
	 f3qPrlZK1qA7b64osKnMw3LiB09JkLgTKLa7U4ivJg0y4sgMUuWc9YqNZBFLPe2+WOAOF
	 VLF00oUzlERTF8beP5IHxNfay7ohMmvmtFJDM5+VO8nwwS6S41iBkLBJuUXALrYbWM2/V
	 d32uVsKOXMCX69Jommq9yN85Aj88ONwQ4FOSjCpSt6u7bmUs03212X9jOy2MqQJapnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=ZwezznxtNv2JhGaQWz2uCcPVYmIfVW28IP06ApPSMyI=;
	b=YVYPIw/1FJy2LxFyk3abCeKNFS18DYPn+TjBM93/ulDF2DF56JUDf8SU0e+5qBwtPoLi
	 UvBMLL/KqC76CGcSekML6ixkE5Y/YlfUN+SjU58WpQJFPwf56P8zT2vC62uDNSJP2LjbG
	 Ue1X44c99YPZuTPj4Db8MJ/BAk+EdaV8SmrBqOZcVpOnEfv98guMlEI1AYk+jc877rkMZ
	 SUtsSQwb1TPawp4TDAJSlLR0DWjiqnAA/dSBa5oxjWGR7f/QufyWj7YjlN/QiW0ZYqKLk
	 ja82LCubPhWUzbx8mxNWSRvbB5oQ2RONNpGSTC7GuShtmEHXqLLXc8ioPpWf4inIQDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YbRICr/5";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B26606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88B26606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YbRICr/5
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-924480e90edso21268086d6.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:16:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797628616; cv=none;
        d=google.com; s=arc-20260327;
        b=hVNHaFjSgXu0egjsbq/SA6uzTklcQ+VPOEuUyGibFjcxb/8ckXwvtFeAKCMmrihs8O
         Y35SkDrA19zTtwVanVwQ0m9fKVwVMKwvrAqoK+WvynVo6HQb5zyY7EHnrV9mMuDx2EIf
         4L+YnGXo+ql76uaVKeITcveXzVyW8M3do1nQl1AXa/GccHp48Ljy30oaZ+J7+AoHPNGN
         PGglhr7SL/teuSRfdxsg1zfD8vLBqPdo77IKbJS9bYm48g6Iwa9wQqHKJOyRNQJvcUsK
         g6Eya/gPgcuBCu9ECIFi3W0e8bOjacEnk229rlC6mJ/AMtE7vCFh1tPEEn6Cvk6nAXAR
         0r1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ZwezznxtNv2JhGaQWz2uCcPVYmIfVW28IP06ApPSMyI=;
        fh=1kFTnukq4aUUO1e6f/HpNJmLaNAFfrqaYuCYmqnA6vE=;
        b=dp8CShHala+7hyM4uiBpeK5KvtO1mo9Asjjps8cg/80Fw8DeQDSJfnP1aJ6WkmIiVh
         vNWa8j3vi6+WgbOZahJZwBKO19Uu0WlfuVoX+yVC/qySe+MGRE2DGQJ2VZrnEn0nEWkV
         TbcbJG0eT0dxXEDnfKO68502J5a3FUVPbD+ckS54yAzuxs/MspMSx5c3nlpkaDGN5NNP
         Y4YitsUZ8oHxw7dEp/WHVzGNnaX7AhUi8rYlaz5cpjWhp4GValOCSZjm4PpnPYo0A3e3
         wCcgxyNT4whzQ3/qhrpNQtisqXD21mtkkbOXHFsY1C4djObX+sh4pZWrs8NLo2/cP3vx
         TsUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797628616; x=1798233416; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZwezznxtNv2JhGaQWz2uCcPVYmIfVW28IP06ApPSMyI=;
        b=YbRICr/5uWR8tni9mQ/MuOkdFit5t/raXGlmXpM3BN04yN2mVl3T90EV3hEeLw5GGa
         6goReYJiZsnRLYFvPnWEhOX2DBzVPmSz5EbTAtZ2jHIJ9NX02PK/TmBzJ4RoEmhk2Xyk
         wOwy1jTVvypN/NqtDmnTu3fDMFr445oxqOm78iTIkElHUpGQkC2jdjAQhF5aQaEFSElN
         UTFn1iG26sJ+3K+Z2xe1aeOhHoFJsd7zVMw+P/lh6VXZukFgoyNjoJx0NjqzLeewwL6q
         Ap6XTAlKgWTC4ijrFOF8UMQsKg+Qh/JSLsrgIgWgKQ96Jl260iEgjBeQZbJRJWqtNS3t
         gx0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628616; x=1798233416;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZwezznxtNv2JhGaQWz2uCcPVYmIfVW28IP06ApPSMyI=;
        b=HIEFQ19i9GKTob2oz6pyBhwJd0O6GgDm75Dr6dawynICdOegxvVADIppUynK4OL51h
         FQyaRu5h6thrUBbLRx3Ip4S0HRG+7/iTay/yVENCaRSW2HoNj2wuNoistsXu+vhg3av8
         xN93XJV9Vf31j8/ImZeSfL5Z10f2dNKwZXlDpASmLC2qjTB+8uQwUkaobfhbWifjj/yj
         bjOBxEomgmia+NGN6ePh66G+Dhy5/5sqwN83Y9DYswqsoNo4EWbQg8hdykveh3411HJY
         2/AUsACEJdBW+XCyBAydUi3k0F+twWKVWu7ZLY/zbam+Pl3HQq+N0gkRwcxQf9z1/oqM
         5lcQ==
X-Forwarded-Encrypted: i=1; AL+hErFPBL0PqViVHQ2jP3L2iF/BX5C64kfywdoPuJIS2jN5JokXh0tyzB5+E9OMaZycpUV6v//VFTX5S2T/HTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO7m6SwtYZ29iquu99ug9c9MuYaqbr4CVK//TXsfpNcXlCQgX+
	+1BP1RUJ6pDKfloocNtTjCBEwoArkFpn35892cVsOvn4CX7ND7i3oYtR3hGcbmabiz6D5C+IQxS
	hSUqt8EFWEw3YdtAkdKwxepwu2xaVzHyLFctVZ6s=
X-Gm-Gg: AZFdTZeeYIcZxrEXdT50rBGWYqBUvrKru+3cdhLCThQNZNVshFbAL/B5NJ5vF/vklJJ
	H7pIyYECQDzc27Od4ge6Hakln/if58PyagcKEmVqMOo8lkTkmBy3xaz55XZx8Tp4ZNQbm9ApKYc
	tY4AGz1tRXZqHkLKLhZBqts6R9wAcvbyl7i7RlPcaLsTJqhNvesSprDQvUON/nC/D2wrLNB84K+
	sMDtWmr8BVYDDM8vAUtqshFVE1+H/vWMVprvVBVu4AePPs0LCsMMv+gGjLae5rYmV3RbgkUPEu9
	ROrAlOQoUXppeEbSAtEsoOml7SGahvh6wY4O+DvVYBvISq3Nkc/Q+0507bRcKU+wu4tojztAG4+
	J+E++LHX4Rm44vjY2bZ38xPBiVnEOwmrXER3IW5BoNY1UeN4ZKjsgDnOHa03mlq2Ghnr4Pro1dS
	jvFe4W4jYaEOyLupXxXUb+BgQuzqVq1Z4CxEsyy4PpL1M=
X-Received: by 2002:a05:6214:1bc9:b0:919:557c:f0a1 with SMTP id
 6a1803df08f44-9246045e6d7mr66576596d6.24.1797628616323; Fri, 18 Dec 2026
 13:16:56 -0800 (PST)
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
Date: Sat, 19 Dec 2026 07:16:43 +1000
X-Gm-Features: Aa3M54rL9bfjwGlnea3aHvwiazdrSkyJy1t987TosxoyrzRo0aDFGUZIMhDHpHU
Message-ID: <CAPM=9twxf0V3OjM+j6-3gougY0iLcvfUDrKRDnPSquUoxMVgTA@mail.gmail.com>
Subject: [git pull] drm fixes for 7.4 final
To: Linus Torvalds <torvalds@linux-foundation.org>, Sima Vetter <sima@ffwll.ch>
Cc: dri-devel <dri-devel@lists.freedesktop.org>, LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Linus,

This is the final set of fixes for 7.4. I missed some earlier exynos
fixes so they might be a bit out of place but there were some later
fixes so I just took them, otherwise amdgpu is most of this, with a
couple of minor core changes and some small driver fixes otherwise.

I'll try and get my next pull requests done a bit earlier to avoid
Christmas rush!

Dave.

drm-fixes-2026-12-19:
drm fixes for 7.4 final

exynos:
- hdmi: Free the EDID when the HDMI connector update fails.
- Release the scaler runtime PM reference when reset fails.
- Release panel node references after lookup and on DPI parse errors.
- fimd: Switch the FIMD-to-DP pipe clock in the encoder enable and
disable callbacks to restore video after system resume.
- plane: Reject a zero destination width or height during atomic plane
validation to prevent division by zero.
- fimc: Embed each formats array in its driver context as a flexible
array member annotated with __counted_by for bounds checking.
- gem: Remove the duplicate 0x prefix from DMA address output.

i915:
- Fix for perf memory leak on error path and stream open/disable race
- YUV420 mode limit check fix for scaler

xe:
- xe_late_bind_fw: Correct fan count parsing
- restore TDR timeout for kernel queue
- A couple GuC log fixes related to memory pressure

amdgpu:
- UALink fixes
- Reset fixes
- hwmon power reporting fix
- Ctx stable pstate fix
- usrptr fix
- DP MST fixes
- DMCUB fix
- DCN 3.1.5 fix
- Mutex ordering fixes
- GC 11 pipe 1 fix
- GART cleanuo fix
- GC 12.1 fix
- MacbookPro16,1 fix
- RAS fix

amdkfd:
- Profiler fixes
- Fix firmware version reporting
- Fix MQD update flags
- execve() fixes
- APU memory reporting fixes
- GC 12 fixes

bridge:
- ite-it66121: Fix probe regression

core:
- edid: Fix polarity of VESA DMT mode
- vblank: Stop drm_crtc_wait_one_vblank() when vblank is turned off

qaic:
- Hold dma-resv lock when mapping imported buffers

vkms:
- Avoid overflow in format block-size calculation
The following changes since commit 41f000256e9545e9a06aa412cc62e796953ce694:

  drm/nouveau/bar: order BAR2 WC writes before the GSP-RM flush read
(2026-12-16 11:25:22 +1000)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/kernel.git tags/drm-fixes-2026-12-19

for you to fetch changes up to ae0542ad5667fc4714d3ccb02556e741411656e1:

  Merge tag 'drm-xe-fixes-2026-12-17' of
https://gitlab.freedesktop.org/drm/xe/kernel into drm-fixes
(2026-12-19 06:25:30 +1000)

----------------------------------------------------------------
drm fixes for 7.4 final

exynos:
- hdmi: Free the EDID when the HDMI connector update fails.
- Release the scaler runtime PM reference when reset fails.
- Release panel node references after lookup and on DPI parse errors.
- fimd: Switch the FIMD-to-DP pipe clock in the encoder enable and
disable callbacks to restore video after system resume.
- plane: Reject a zero destination width or height during atomic plane
validation to prevent division by zero.
- fimc: Embed each formats array in its driver context as a flexible
array member annotated with __counted_by for bounds checking.
- gem: Remove the duplicate 0x prefix from DMA address output.

i915:
- Fix for perf memory leak on error path and stream open/disable race
- YUV420 mode limit check fix for scaler

xe:
- xe_late_bind_fw: Correct fan count parsing
- restore TDR timeout for kernel queue
- A couple GuC log fixes related to memory pressure

amdgpu:
- UALink fixes
- Reset fixes
- hwmon power reporting fix
- Ctx stable pstate fix
- usrptr fix
- DP MST fixes
- DMCUB fix
- DCN 3.1.5 fix
- Mutex ordering fixes
- GC 11 pipe 1 fix
- GART cleanuo fix
- GC 12.1 fix
- MacbookPro16,1 fix
- RAS fix

amdkfd:
- Profiler fixes
- Fix firmware version reporting
- Fix MQD update flags
- execve() fixes
- APU memory reporting fixes
- GC 12 fixes

bridge:
- ite-it66121: Fix probe regression

core:
- edid: Fix polarity of VESA DMT mode
- vblank: Stop drm_crtc_wait_one_vblank() when vblank is turned off

qaic:
- Hold dma-resv lock when mapping imported buffers

vkms:
- Avoid overflow in format block-size calculation

----------------------------------------------------------------
Alex Deucher (1):
      drm/amdgpu/gfx11: disable gfx pipe1 support

Andre Eikmeyer (1):
      drm/amd/pm: use the VBIOS trained UCLK levels on the MacBookPro16,1

Arun R Murthy (1):
      drm/i915/scaler: Prune YUV420 modes against the max source width

Asad Kamal (1):
      drm/amd/pm: fix hwmon power1_input above 2147 W

Avi Weiss (2):
      drm/exynos: hdmi: free EDID on connector update failure
      drm/exynos: hdmi: free EDID on connector update failure

Ce Sun (1):
      drm/amdgpu: skip ras error reset in gpu reset only when uniras is enabled

Chen-Yu Tsai (1):
      drm/exynos/gem: Drop extra "0x" prefix in front of "%pad" format

Dave Airlie (6):
      Merge tag 'exynos-drm-fixes-for-v7.4-rc3' of
git://git.kernel.org/pub/scm/linux/kernel/git/daeinki/drm-exynos into
drm-fixes
      Merge tag 'exynos-drm-fixes-for-v7.4' of
git://git.kernel.org/pub/scm/linux/kernel/git/daeinki/drm-exynos into
drm-fixes
      Merge tag 'drm-intel-fixes-2026-12-16' of
https://gitlab.freedesktop.org/drm/i915/kernel into drm-fixes
      Merge tag 'drm-misc-fixes-2026-12-17' of
https://gitlab.freedesktop.org/drm/misc/kernel into drm-fixes
      Merge tag 'amd-drm-fixes-7.4-2026-12-17' of
https://gitlab.freedesktop.org/drm/amdgpu/kernel into drm-fixes
      Merge tag 'drm-xe-fixes-2026-12-17' of
https://gitlab.freedesktop.org/drm/xe/kernel into drm-fixes

Deshui Guo (1):
      drm/amd/display: Add set_low_power_state for DCN315 clk_mgr

Frank Min (3):
      drm/amdgpu/gfx11: fix mutex unlock position for ucode loading
      drm/amdgpu/gfx12: fix mutex unlock position for ucode loading
      drm/amdgpu/gfx12.1: fix mutex unlock position for ucode loading

Haoran Wang (1):
      accel/qaic: hold dma_resv lock when mapping imported buffers

Himal Prasad Ghimiray (1):
      drm/xe/guc: Restore TDR timeout when resubmitting jobs after GT reset

Jernej Skrabec (1):
      drm/edid: Fix sync polarity of DMT 1920x1080@60Hz

Jesse Zhang (3):
      drm/amdkfd: Report the full SDMA firmware version
      drm/amdkfd: Fix overlapping MQD update flags
      drm/amdkfd: Update the perfcount bit on existing GFX12 queues

Jiale Yao (2):
      drm/exynos: fimd: handle runtime resume failure for DP clock
      drm/exynos: fimd: handle runtime resume failure for DP clock

Karthik Poosa (1):
      drm/xe/xe_late_bind_fw: Correct fan count parsing

Luca Ceresoli (1):
      drm/bridge: ite-it66121: fix silent probe regression due to reset timing

Marek Szyprowski (1):
      drm/exynos: dp: Enable pipe clock from encoder enable/disable callbacks

Michael Chen (1):
      drm/amdgpu: send MES limit_single_process change on the scheduler pipe

Mukul Joshi (1):
      drm/amdgpu: reject UALink imports from peers outside the vPod

Oarora Etimis (1):
      drm/vkms: widen the packed pixel offset to size_t

Pierre-Eric Pelloux-Prayer (3):
      drm/amdkfd: avoid NULL kfd_process_device in kfd_profiler_pmc
      drm/amdgpu: use pci_set_master in amdgpu_device_mode1_reset
      drm/amdgpu: always clear stable_pstate_ctx in amdgpu_ctx_fini

Prike Liang (1):
      drm/vblank: Stop drm_crtc_wait_one_vblank() when vblank is turned off

Priya Hosur (2):
      drm/amdkfd: bound APU available memory by host available memory
      drm/amdkfd: bound the APU GTT pool size by KFD's system memory limit

Rosen Penev (2):
      drm/exynos: fimc: allocate formats as a flexible array member
      drm/exynos: gsc: allocate formats as a flexible array member

Ryan Neph (2):
      drm/xe/guc: Fix chunk boundary overrun in crash dump check
      drm/xe/guc: Reduce GuC log snapshot chunk size to 16 KiB

Shirong Zhao (1):
      drm/exynos: reject zero-sized plane destination

Suyuan Wang (1):
      drm/amdgpu: Unreserve the GART BO before freeing it on bind failure

Tom Chung (6):
      drm/amd/display: Count free MST time slots like DRM in increase_dsc_bpp()
      drm/amd/display: Offset the DSC fairness vars by link in the MST loops
      drm/amd/display: Bound the DMCUB tracebuffer debugfs by its window
      drm/amd/display: Compute FRL MST DSC bandwidth in 64 bits
      drm/amd/display: Give an unallocated MST payload no old time slots
      drm/amd/display: Take the bandwidth as u32 in kbps_to_peak_pbn

Tvrtko Ursulin (1):
      drm/amdgpu: Check correct field in amdgpu_ttm_tt_is_userptr()

Umesh Nerlige Ramappa (2):
      drm/i915/perf: Enable the stream before installing its fd
      drm/i915/perf: Remove sysfs group on OA config idr_alloc() failure

Wentao Liang (2):
      drm/exynos: dpi: fix panel node reference leak
      drm/exynos: dpi: fix panel node reference leak

William Palacek (1):
      drm/amdkfd: fix eviction of a secondary context used after execve()

Xiangwu Lai (2):
      drm/exynos: scaler: Fix runtime PM reference leak in scaler_commit
      drm/exynos: scaler: Fix runtime PM reference leak in scaler_commit

Yinjie Yao (1):
      drm/amdgpu: clear ring backup pointer on init failure

Yongqiang Sun (1):
      drm/amdkfd: reject KFD fd inherited across execve

 drivers/accel/qaic/qaic_data.c                     |  4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c         | 15 +++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h         | 10 +++
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_fence.c   |  8 ++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c   | 24 +++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c            | 12 ++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c         |  4 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c           |  4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c            |  3 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c           |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c            |  2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c         | 21 ++++++
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c             | 23 ++----
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c             |  2 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c             |  2 +-
 drivers/gpu/drm/amd/amdgpu/mes_v12_1.c             |  2 +
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c           | 19 +++--
 drivers/gpu/drm/amd/amdkfd/kfd_device.c            |  2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c   |  4 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c   |  4 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c   |  7 ++
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c    |  8 +--
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_vi.c    |  4 +-
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h              | 17 ++---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c           |  8 +++
 .../gpu/drm/amd/amdkfd/kfd_process_queue_manager.c |  2 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c  |  9 ++-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c  |  6 ++
 .../amd/display/amdgpu_dm/amdgpu_dm_mst_types.c    | 64 ++++++++++-------
 .../amd/display/dc/clk_mgr/dcn315/dcn315_clk_mgr.c | 26 ++++++-
 drivers/gpu/drm/amd/pm/amdgpu_pm.c                 | 31 ++++----
 drivers/gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c    | 56 +++++++++++++++
 drivers/gpu/drm/bridge/ite-it66121.c               |  2 +
 drivers/gpu/drm/drm_edid.c                         |  2 +-
 drivers/gpu/drm/drm_vblank.c                       | 16 ++++-
 drivers/gpu/drm/exynos/exynos_dp.c                 | 41 +++--------
 drivers/gpu/drm/exynos/exynos_drm_dpi.c            |  7 +-
 drivers/gpu/drm/exynos/exynos_drm_fimc.c           | 16 ++---
 drivers/gpu/drm/exynos/exynos_drm_fimd.c           | 10 ++-
 drivers/gpu/drm/exynos/exynos_drm_gem.c            |  2 +-
 drivers/gpu/drm/exynos/exynos_drm_gsc.c            | 17 ++---
 drivers/gpu/drm/exynos/exynos_drm_plane.c          |  7 ++
 drivers/gpu/drm/exynos/exynos_drm_scaler.c         |  4 +-
 drivers/gpu/drm/exynos/exynos_hdmi.c               |  4 +-
 drivers/gpu/drm/i915/display/skl_scaler.c          |  2 +-
 drivers/gpu/drm/i915/i915_perf.c                   | 24 +++++--
 drivers/gpu/drm/vkms/vkms_formats.c                | 11 +--
 drivers/gpu/drm/xe/xe_guc_log.c                    | 83 +++++++++++++---------
 drivers/gpu/drm/xe/xe_guc_submit.c                 | 12 +++-
 drivers/gpu/drm/xe/xe_late_bind_fw.c               | 12 +++-
 50 files changed, 461 insertions(+), 215 deletions(-)
