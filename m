Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796423102;
	b=jlHkH6Mg3SYLIYfZTsvwe4q1DHnHIWYX3RiCfP5Lg4IetRJK0on1LQFRegBbGVmWmFl0
	 3Rig9g9WSrx0FegSFe7DOlzD6+J8hofK07gPVgZ/Sb5VbExRzqyMcRQpIbDVDlXHD/USG
	 s6wiBVcpGR1HfD7XCRZzWqWnquyGavSwEYzZ/WpyGKFsUMN4mqpKnVmwEIXjOSE6ZgNCd
	 dVuMZLa2yYc3PuO6qfUkUTarxErdvbru5ZcK+cz6qYVsXSG7O9xxuzBjZEt3K1EEYH+oF
	 Bin/ftIv0J6mOZq17XJ6+DowYE3sKFhGdFEIAWY6zc6Imeb5AJPaNtO7NosMNTkMxbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=+/Wa5+80IHLv2InrDKtEjGclXbJtIlKNY5yE2SXOuOE=;
	b=mbyQIMM4RpMKmQ0wGFN7ilSCnaJuif+GNrDH6NhVT7gDtcRSIgRM6D6AwmlnLM2SDyYR
	 vqvYVtJn5BtXi9hTQ4C+LE57PKktpWIblulTQFBec5uBt3eyNpOZEvBGmmxj7EkhrbZ+N
	 QF3E5x9BwUwKsahUyeoJ2pODTI/+sYPBPsKfUfzYe2YnEVxAA1NopzX5mZyYJFwuktKz9
	 M+UA/lXI8qY5k8xVDzizDBsxjX2m/eLooyPX67dm003ofWLHMGIwrEbdsVVe8T732D4u3
	 Dm3U98DrU5DlNAAE0l+1vdOejiR1sVZW5+sfwOQ8XW/lflgE7JEgIpkyIEgb52YP9hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o0dN9ipP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C6C606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:25:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42C6C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o0dN9ipP
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55d2b4a99d4so14473741cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 14:25:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796423100; cv=none;
        d=google.com; s=arc-20260327;
        b=OSpORvBgULVxJSJraGrz8FXGNpyvwuYW6UME7EXIzrUo0mhYSryFGDIp0BUJOfjgbB
         SSfhR1wNBikgxJn2TurD3Lzka5gpDgsrtcohHCoT8pCrBc2Bb1se0/HVP55fJ7B1Oqro
         13MUIJBj/B5ruWKXHhVxU39e2F/EsH+wpWVxXKbg4gBQkc6U9mVuh/2heUJN1x7HyCpq
         dyy+xRzcWExjB9U6ncZd2FQg9hJ6pDnDOn65g7a03TU+tK+MzVCXXxb9Fq1yuHBIvYpM
         Q054NfOI2mm1iSOLjNB56BFFstTwMrkcGxNe8OGU3eQVUL2SwU6Y4aQFwPswXVRFPwYr
         HbEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=+/Wa5+80IHLv2InrDKtEjGclXbJtIlKNY5yE2SXOuOE=;
        fh=jyg5nmU0azVa2jHC0RwwiRdkWy4k0zkSWm3tP/sr1rM=;
        b=jvT3vSHiBLVeV+FLY6M26Ug5mume5n1a7UQQC1fjofMdkXw85kpNh0CkHu9NW9dhJo
         7pSLzFbXqHc7ou3B2oti9bJASnxVLb3bRIjDyw25U0gM89CpD0SuFxjCUVODNnGjnJNh
         b0Bd/joMBspWdht1NGHHIHtrTPT1LqFDRgdTc9n0Jf+PbVrpW4mGx+CYxVXxZ/CwNR5t
         CU+RE5hmmpg3madHqHOuNbrxDnCXxZQt0xU5tb6BUVNRflRaCrIMAdoLdII6qUVt2T/h
         AmZIuPqcRwtZt14kxJvAAanIAHFrw2slkkRAzBN3chZ/x3bMqKkQwBZmgwO+DZ1UuEBY
         rrxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423100; x=1797027900; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+/Wa5+80IHLv2InrDKtEjGclXbJtIlKNY5yE2SXOuOE=;
        b=o0dN9ipPfSXsTd9uliyCRoHEGwwGzUMlSyQxzuhKXV7M6+2/3RZG+qdyxEBSdPNdUk
         TL0VYWnEMVUFa5/abp21qGJH8mbSLbQGuWPTIx1eK0kE62Hhfsjl7Vbs7I76Y1VYFsy8
         35QmmR+aGnstMKkJ1FnTZJtcusVmloOzLc19PClD8JfzEH2oTMb/nsyazFxaWm2iVM6b
         eLVorphfcQ2ky7v15es1UJPiq2+Qfcu+fozqN6OzAWsHV8K7JeYX/rm99Vcf2jgWC663
         NPZL6HZbjKrVboveMNw38XPV0zLa3Mtbc/I+vbhQgzgPhA231ruocC6O1KtbFnPrSNnp
         mRxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423100; x=1797027900;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+/Wa5+80IHLv2InrDKtEjGclXbJtIlKNY5yE2SXOuOE=;
        b=ESrgjsjNEiKxux3Rrx3uUxMUC9sFJsuu40RA+fF0UpXDGQ2hKdY79qjpSP/hi4KoPK
         CHOb9XXAAtmlBwtHwDwBkqlBMeLnKupLpO6hkJLpRrv0HymuDRkE4peUYhQk8ZKKSBAz
         cHax2+GaWx1oMHsS8Ts/ccteDcYCSQk1J4doxFzywrxd+TXIlUYr2DocFgIwTTkcRd8t
         ilrsS4aJ7/XNs5q7+e3GHxGJgCRKHqqCfmEAMA9lGrNtNn9rRqTOf48slY80srxuoGqV
         Ts5IrrALHzIAbxMbQ2RySrR/je4FY0VFG4/gNuS/hyhNoJXYEgROHsqEnagE+1VxAd46
         HdaA==
X-Forwarded-Encrypted: i=1; AL+hErEv68lQBdgpkbEl6sp3UOiz5li17Xozha3J+4o7VXqpItWeCXuE7Ln6x3Sjwm5ju8tmxfTwREEMY9sslsM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8GaiCq7xKUkDJ7puTby8E490rbWMVy2fspar3PvVDm1yZXO4Yq
	0CZuzWWzk4YoXdvnC77UB7Jhnzheohu49Edfxgd9vV8C32ajLWgxb5BsB0JL475QIjlLcU1uF8K
	5/334GpEoE/4E3EyxL24GsZl1EeiPKZs=
X-Gm-Gg: AZFdTZcM5P740bNQmbHCkNecVtW2F4ZAzl67+yNGNW0dWI4AAxONZLb6w7UA6O10fL9
	upm2AYLv4/Oxtfo20g7CSO2LoRIU1rc3EN1UsrVNGUoJMRARs2jHRwT1o/Yy3Az1TB64jKjnRHv
	bzBQxvj+Im8nGSi0HkHaHY2BB8crPnBVNKi7GfmvtzmePjfaFwqozPQqBWpNXoEXGV+DX6/fxN+
	o/SxHYssff7/KZbh+lj/hp3f6LLIQaYtKf8H+HzmalSjDNRp1TkKLS8biBC4E5v7b6IX/fzB6ey
	i5nkFlJ67u8g8tbefWVF7vX4JeytXVuFXk/APANzuw6xXAqYl/SyFA12Kqx/WCrOKW8LfpckCRK
	nDTZfSRtEdLk6AOO5CfzZA5tjpmPKOHx5Wg3oybyzfDEpNaQZVhBkzcMU9lACnlgztYpXtcAXGp
	t978TAQiM7Agw9ndokmc4IKQ==
X-Received: by 2002:a05:622a:1e8c:b0:536:9980:9a66 with SMTP id
 d75a77b69052e-55e38978e9emr52356451cf.41.1796423100144; Fri, 04 Dec 2026
 14:25:00 -0800 (PST)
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
Date: Sat, 5 Dec 2026 08:24:47 +1000
X-Gm-Features: Aa3M54o8oxDS49t4GX9ryXs6YXoyx_McevbKtm258isAe--Q1m2XpzU14Muo5wk
Message-ID: <CAPM=9tzxzk1szqktPRZEsNei_Nr884FuhK76gR7MDS3EsfDfaQ@mail.gmail.com>
Subject: [git pull] drm fixes for 7.4-rc6
To: Linus Torvalds <torvalds@linux-foundation.org>, Sima Vetter <sima@ffwll.ch>
Cc: dri-devel <dri-devel@lists.freedesktop.org>, LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Linus,

Usual weekly fixes, the usual suspects in xe/i915/amdgpu, but mediatek
seems to have ran into the AI hammer for this week, but they are all
small trivial fixes, otherwise just a few scattered fix across other
drivers and core.

Dave.

drm-fixes-2026-12-05-2:
drm fixes for 7.4-rc6

core:
- edid: Don't mark DisplayID Type VII YCbCr 4:2:0 timings preferred
- sched: Fix timestamp handling
- ttm: Destroy the ttm_tt in ttm_bo_move_null() when it's no longer needed

bridge:
- lt9611uxc: Fix firmware update verification
- nwl-dsi: Fix DSI disable logic
- tc358762: Fix reset gpio handling

dma-buf:
- dma-fence: Fix timestamp misordering

panel:
- raydium-rm68200: Set prepare_prev_first

i915:
- Reject relocation writes to RO userptr
- Fix GitLab #17232: eDP panel stays black after s2idle
- Fix GitLab #17848: No signal on DP on ThinkPad TB5 dock
- Fix 2 PPC hscale adjustment for min CDCLK
- Refcount fixes to folio handling

xe:
- Hold a fence reference while waiting for migration
- VSEC requires soc-remapper
- Restore default PF scheduling on failed VF enable
- restore userptr invalidations on VMA op unwind
- vf: Free preempt fences on rebind worker retry
- survivability: Fix infinite loop in aux info traversal
- hwmon: Improve mailbox power limit init and visibility
- guc: Scale suspend wait timeout with preempt timeout
- Unplug the drm device on probe failure
- Bump the LRU on a successful page fault
- OA fixes related to cleanup stream on PCI unbind/remove
- migrate: fix pte_update_cmd_size() for non-4K PAGE_SIZE
- allow callers to specify interruptible suballocator waits
- configfs: Fix out-of-bounds read in parse_wa_bb_lines
- GuC state machine harding checks

amdgpu:
- Fix timestamp misordering
- TMZ fixes
- GPUVM fixes
- GC 12.x fixes
- GC 9 fix
- UALink fix

amdkfd:
- MES fix

exynos:
- hdmi: Put bridge on errors

imagination:
- Fix leaks in HWRT data set handling

nouveau:
- Do not unmask hardware interrupts while unarmed

panthor:
- Fix NULL deref in syncobj handling
- Fix partial unmaps

mediatek:
- mtk_hdmi: Set tz_disabled for mt8167
- mtk_hdmi: Improve the secure output bit toggle
- mtk_crtc: Look up connector routes in the CRTC's own mmsys
- mtk_crtc: Skip the empty connector route slot in destroy
- mtk_crtc: Pick the connector route on every CRTC enable
- mtk_dsi: Fix handling of long packet reads
- Keep the mutex node reference across deferred binds
- Validate gamma_lut size
- mtk_dsi: do not enable HS clock in pre-enable for LPM panels
- mtk_dsi: Don't let a signal cut the IRQ wait short
- dp: Unregister child devices on probe failure
- mtk_hdmi_common: Fix clock reference leaks
- Initialize ret in mtk_drm_of_ddp_path_build()
- mtk_dsi: return tx_len for write transfers in mtk_dsi_host_transfer()
- ovl: Report coverage blending on older SoCs
The following changes since commit 4cd3c5bdf16789fc8c8736ed1a1a645b8cecb3b6=
:

  i915/vma: use kfree_rcu to make sure vma are freed after a rcu grace
period (2026-12-02 08:53:56 +1000)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/kernel.git tags/drm-fixes-2026-12-05-2

for you to fetch changes up to a11b38521a1204adac03fe85e5abab9f167b53e1:

  Merge tag 'mediatek-drm-fixes-20261203' of
https://git.kernel.org/pub/scm/linux/kernel/git/chunkuang.hu/linux
into drm-fixes (2026-12-05 08:10:33 +1000)

----------------------------------------------------------------
drm fixes for 7.4-rc6

core:
- edid: Don't mark DisplayID Type VII YCbCr 4:2:0 timings preferred
- sched: Fix timestamp handling
- ttm: Destroy the ttm_tt in ttm_bo_move_null() when it's no longer needed

bridge:
- lt9611uxc: Fix firmware update verification
- nwl-dsi: Fix DSI disable logic
- tc358762: Fix reset gpio handling

dma-buf:
- dma-fence: Fix timestamp misordering

panel:
- raydium-rm68200: Set prepare_prev_first

i915:
- Reject relocation writes to RO userptr
- Fix GitLab #17232: eDP panel stays black after s2idle
- Fix GitLab #17848: No signal on DP on ThinkPad TB5 dock
- Fix 2 PPC hscale adjustment for min CDCLK
- Refcount fixes to folio handling

xe:
- Hold a fence reference while waiting for migration
- VSEC requires soc-remapper
- Restore default PF scheduling on failed VF enable
- restore userptr invalidations on VMA op unwind
- vf: Free preempt fences on rebind worker retry
- survivability: Fix infinite loop in aux info traversal
- hwmon: Improve mailbox power limit init and visibility
- guc: Scale suspend wait timeout with preempt timeout
- Unplug the drm device on probe failure
- Bump the LRU on a successful page fault
- OA fixes related to cleanup stream on PCI unbind/remove
- migrate: fix pte_update_cmd_size() for non-4K PAGE_SIZE
- allow callers to specify interruptible suballocator waits
- configfs: Fix out-of-bounds read in parse_wa_bb_lines
- GuC state machine harding checks

amdgpu:
- Fix timestamp misordering
- TMZ fixes
- GPUVM fixes
- GC 12.x fixes
- GC 9 fix
- UALink fix

amdkfd:
- MES fix

exynos:
- hdmi: Put bridge on errors

imagination:
- Fix leaks in HWRT data set handling

nouveau:
- Do not unmask hardware interrupts while unarmed

panthor:
- Fix NULL deref in syncobj handling
- Fix partial unmaps

mediatek:
- mtk_hdmi: Set tz_disabled for mt8167
- mtk_hdmi: Improve the secure output bit toggle
- mtk_crtc: Look up connector routes in the CRTC's own mmsys
- mtk_crtc: Skip the empty connector route slot in destroy
- mtk_crtc: Pick the connector route on every CRTC enable
- mtk_dsi: Fix handling of long packet reads
- Keep the mutex node reference across deferred binds
- Validate gamma_lut size
- mtk_dsi: do not enable HS clock in pre-enable for LPM panels
- mtk_dsi: Don't let a signal cut the IRQ wait short
- dp: Unregister child devices on probe failure
- mtk_hdmi_common: Fix clock reference leaks
- Initialize ret in mtk_drm_of_ddp_path_build()
- mtk_dsi: return tx_len for write transfers in mtk_dsi_host_transfer()
- ovl: Report coverage blending on older SoCs

----------------------------------------------------------------
Alex Deucher (4):
      drm/amdgpu: move tmz init into early_init()
      drm/amdgpu/gfx11: don't enable gfx on pipe1 with tmz
      drm/amdgpu: allow dispatch tunneling on GFX12
      drm/amdgpu: allow dispatch tunneling on GFX12.1

Andreas Kemnade (1):
      gpio: tc358762: fix reset gpio handling

Arun Iyengar (1):
      drm/edid: Don't mark DisplayID Type VII YCbCr 4:2:0 timings preferred

Ben Grisdale (1):
      drm/mediatek: dsi: Fix handling of long packet reads

Bob Zhou (1):
      drm/amdgpu: keep the address of cleared PDEs with translate further

Bommu Krishnaiah (1):
      drm/xe: Hold a fence reference while waiting for migration

Boris Brezillon (5):
      drm/panthor: Avoid false positives in iova_mapped_as_huge_page()
      drm/panthor: Fix iova_mapped_as_huge_page() for imported BOs
      drm/panthor: Consolidate the is-huge-page-mapping test
      drm/panthor: Actually check huge-page mapping on sparse regions
      drm/panthor: Remove redundant panthor_fix_sparse_map_offset() call

Christoph Berliner (1):
      drm/amdgpu/gfx9: deactivate the KIQ before MODE2 on APUs

Dave Airlie (5):
      Merge tag 'drm-intel-fixes-2026-12-03' of
https://gitlab.freedesktop.org/drm/i915/kernel into drm-fixes
      Merge tag 'amd-drm-fixes-7.4-2026-12-03' of
https://gitlab.freedesktop.org/drm/amdgpu/kernel into drm-fixes
      Merge tag 'drm-xe-fixes-2026-12-03' of
https://gitlab.freedesktop.org/drm/xe/kernel into drm-fixes
      Merge tag 'drm-misc-fixes-2026-12-04' of
https://gitlab.freedesktop.org/drm/misc/kernel into drm-fixes
      Merge tag 'mediatek-drm-fixes-20261203' of
https://git.kernel.org/pub/scm/linux/kernel/git/chunkuang.hu/linux
into drm-fixes

Dmitry Baryshkov (2):
      drm/bridge: lt9611uxc: read the flash back in read mode
      drm/bridge: lt9611uxc: report a failed firmware update as a failure

Fei Shao (1):
      drm/mediatek: Validate gamma_lut size

Frederik Schwan (1):
      drm/i915/dp: Fix source PHY updates for UHBR links with LTTPRs

Haoxiang Li (2):
      drm/mediatek: dp: Unregister child devices on probe failure
      drm/mediatek: mtk_hdmi_common: Fix clock reference leaks

Himal Prasad Ghimiray (1):
      drm/xe/guc: Scale suspend wait timeout with preempt timeout

Ian Rogers (1):
      drm/mediatek: Initialize ret in mtk_drm_of_ddp_path_build()

Ilia Snezhkov (1):
      drm/mediatek: dsi: return tx_len for write transfers in
mtk_dsi_host_transfer()

Jesse Zhang (3):
      drm/amdgpu: unlink userptr bo_vas under the notifier_lock
      drm/amdgpu: reject userptr BOs at address 0
      drm/amdkfd: only fence and flush the devices whose queues got suspend=
ed

Joonas Lahtinen (1):
      drm/i915: Reject relocation writes to RO userptr

Karthik Poosa (1):
      drm/xe/hwmon: Improve mailbox power limit init and visibility

Krzysztof Karas (2):
      drm/i915/gem: Count mapped pages in a folio
      drm/i915/gem: Free sg table on failure to acquire second folio

Lin Huiyi (1):
      drm/amdgpu: Unwind UALink peer GART mappings on sw_init failure

Liu Ying (1):
      drm/bridge: nwl-dsi: Move DSI host disablement to ->atomic_post_disab=
le()

Luca Leonardo Scorcia (2):
      drm/mediatek: mtk_hdmi: Set tz_disabled for mt8167
      drm/mediatek: mtk_hdmi: Improve the secure output bit toggle

Marcin Bernatowicz (1):
      drm/xe/pf: Restore default PF scheduling on failed VF enable

Matthew Auld (3):
      drm/xe/vm: restore userptr invalidations on VMA op unwind
      drm/xe/migrate: fix pte_update_cmd_size() for non-4K PAGE_SIZE
      drm/xe/sa: allow callers to specify interruptible suballocator waits

Matthew Brost (1):
      drm/xe: Bump the LRU on a successful page fault

Maxime Ripard (1):
      MAINTAINERS: Add Luca Ceresoli as bridge maintainer

Michael J. Ruhl (1):
      drm/xe/vsec: VSEC requires soc-remapper

Philipp Stanner (3):
      dma-buf: dma-fence: Fix timestamp misordering
      drm/sched: Prevent overwrite of non-existing timestamp
      drm/amdgpu: Fix timestamp misordering

Pufan Jin (1):
      drm/nouveau/intr: do not unmask hardware interrupts while unarmed

Raag Jadav (1):
      drm/xe: Unplug the drm device on probe failure

Roman Vivchar (1):
      drm/mediatek: mtk_dsi: do not enable HS clock in pre-enable for LPM p=
anels

Ryan Brue (1):
      drm/mediatek: ovl: Report coverage blending on older SoCs

Shahyan Soltani (1):
      drm/amdgpu: clear root PT after setting vm->is_npa =3D true

Sk Anirban (1):
      drm/xe/survivability: Fix infinite loop in aux info traversal

Stefan Ghetu (1):
      drm/panel: raydium-rm68200: Set prepare_prev_first

Stuart Summers (1):
      drm/xe/configfs: Fix out-of-bounds read in parse_wa_bb_lines()

Suraj Kandpal (1):
      drm/i915/pps: Reject eDP ports whose PPS is already in use

Suyuan Wang (2):
      drm/imagination: Destroy the common FW object when HWRT data setup fa=
ils
      drm/imagination: Don't truncate the layer count in max_rts

Thomas Hellstr=C3=B6m (2):
      drm/ttm: Destroy the ttm_tt in ttm_bo_move_null() when it's no
longer needed
      drm/xe/vf: Free preempt fences on rebind worker retry

Tuo Li (1):
      drm/panthor: Fix NULL pointer dereference in sync signal cleanup

Uma Shankar (1):
      drm/i915/cdclk: Fix 2 PPC hscale adjustment for min CDCLK

Umesh Nerlige Ramappa (5):
      drm/xe/oa: Ignore a HW tail pointer outside the OA buffer
      drm/xe/oa: Use the drm device address_space for the OA stream fd
      drm/xe: Reject vm_ops->access on BO mappings of an unplugged device
      drm/xe/guc: Reject a duplicate deregister-done G2H
      drm/xe/guc: Sanity check GuC-reported hwconfig table size

Yige Jiang (2):
      drm/mediatek: Keep the mutex node reference across deferred binds
      drm/exynos: hdmi: put bridge reference on probe failure

Zhigang Luo (1):
      drm/amdgpu: align the sysvm GART start to 8GB

Zi-Hao Huang (1):
      drm/mediatek: dsi: Don't let a signal cut the IRQ wait short

zoan37 (3):
      drm/mediatek: mtk_crtc: Look up connector routes in the CRTC's own mm=
sys
      drm/mediatek: mtk_crtc: Skip the empty connector route slot in destro=
y
      drm/mediatek: mtk_crtc: Pick the connector route on every CRTC enable

 MAINTAINERS                                        |   2 +-
 drivers/dma-buf/dma-fence.c                        |   9 ++
 drivers/gpio/gpiolib-of.c                          |   7 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c            |   4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c         |   6 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c            |   2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c            |  13 ++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c         |   5 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c             |  46 +++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c          |  36 +++----
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c             |  14 ++-
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c             |   3 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c             |   3 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c              |  13 ++-
 .../gpu/drm/amd/amdkfd/kfd_device_queue_manager.c  |  12 +--
 drivers/gpu/drm/bridge/lontium-lt9611uxc.c         |   3 +-
 drivers/gpu/drm/bridge/nwl-dsi.c                   |   6 +-
 drivers/gpu/drm/bridge/tc358762.c                  |   6 +-
 drivers/gpu/drm/drm_edid.c                         |   8 +-
 drivers/gpu/drm/exynos/exynos_hdmi.c               |   6 +-
 drivers/gpu/drm/i915/display/intel_dp.c            |  12 ++-
 .../gpu/drm/i915/display/intel_dp_link_training.c  |  16 ++-
 drivers/gpu/drm/i915/display/intel_plane.c         |  42 +++++---
 drivers/gpu/drm/i915/display/intel_pps.c           |  59 ++++++++---
 drivers/gpu/drm/i915/display/intel_pps.h           |   2 +-
 drivers/gpu/drm/i915/gem/i915_gem_execbuffer.c     |   4 +
 drivers/gpu/drm/i915/gem/i915_gem_shmem.c          | 103 +++++++++++------=
--
 drivers/gpu/drm/imagination/pvr_hwrt.c             |   2 +
 drivers/gpu/drm/imagination/pvr_hwrt.h             |   2 +-
 drivers/gpu/drm/mediatek/mtk_crtc.c                |  26 +++--
 drivers/gpu/drm/mediatek/mtk_disp_ovl.c            |  20 ++--
 drivers/gpu/drm/mediatek/mtk_dp.c                  |  20 +++-
 drivers/gpu/drm/mediatek/mtk_drm_drv.c             |   3 +-
 drivers/gpu/drm/mediatek/mtk_dsi.c                 |  20 ++--
 drivers/gpu/drm/mediatek/mtk_hdmi.c                |   3 +-
 drivers/gpu/drm/mediatek/mtk_hdmi_common.c         |   6 +-
 drivers/gpu/drm/mediatek/mtk_hdmi_regs.h           |   1 +
 drivers/gpu/drm/nouveau/nvkm/core/intr.c           |   9 +-
 drivers/gpu/drm/panel/panel-raydium-rm68200.c      |   2 +
 drivers/gpu/drm/panthor/panthor_drv.c              |   4 +-
 drivers/gpu/drm/panthor/panthor_mmu.c              | 112 ++++++++++++++---=
----
 drivers/gpu/drm/scheduler/sched_main.c             |  15 ++-
 drivers/gpu/drm/ttm/ttm_bo_util.c                  |  20 ++++
 drivers/gpu/drm/xe/xe_bb.c                         |   4 +-
 drivers/gpu/drm/xe/xe_bb.h                         |   9 +-
 drivers/gpu/drm/xe/xe_bo.c                         |  15 ++-
 drivers/gpu/drm/xe/xe_configfs.c                   |   6 +-
 drivers/gpu/drm/xe/xe_device.c                     |   2 +-
 drivers/gpu/drm/xe/xe_guc_buf.c                    |   4 +-
 drivers/gpu/drm/xe/xe_guc_hwconfig.c               |  19 ++++
 drivers/gpu/drm/xe/xe_guc_submit.c                 |  34 +++++--
 drivers/gpu/drm/xe/xe_hwmon.c                      |  16 +--
 drivers/gpu/drm/xe/xe_migrate.c                    |  22 ++--
 drivers/gpu/drm/xe/xe_oa.c                         |  50 ++++++++-
 drivers/gpu/drm/xe/xe_page_reclaim.c               |   2 +-
 drivers/gpu/drm/xe/xe_pagefault.c                  |   6 ++
 drivers/gpu/drm/xe/xe_pci_sriov.c                  |   1 +
 drivers/gpu/drm/xe/xe_sa.c                         |   6 +-
 drivers/gpu/drm/xe/xe_sa.h                         |   9 +-
 drivers/gpu/drm/xe/xe_survivability_mode.c         |   8 +-
 drivers/gpu/drm/xe/xe_vm.c                         |  37 +++++--
 include/drm/ttm/ttm_bo.h                           |  15 +--
 include/linux/dma-fence.h                          |   6 +-
 63 files changed, 688 insertions(+), 290 deletions(-)
