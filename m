Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797028261;
	b=eOeONFe+JUNBvg6L92Z5e6YdG5yrkbJyd8AM2ob3nyA8DfGSP/ZzAKGJIOAoj7Z9UMfm
	 JmgSTzGDUxuxks8c7GwU/7Dw2j37SfU1aVEt534j443gxO0R2q2rk+1/VHwIeVH1Uecb8
	 n7Zbw4iemYtkItyC1um1f+gM4N9e7x7qsn9nNARPn442v7YbiuunsdGO/Yo9UOsBSX9n1
	 fPG7mJk2xPK407l1zC8lvuYm/nZjsKJ25r6K2NWv3rKc5dObd5eHG1c2TmcMcTHUaj3xu
	 rKZTVcT06HijSElAV7Y39pqbbrhEBs/YJVvFOXiL3ZN8J3NMobyoIymVsHirQxF7v5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=v7DHEKxt12xSW7qoNKpzgwxc5iZBNgKixa3elqe9t1M=;
	b=l1ErUoNaQubJjyPhen8gPSnjo+T/z2/567Sc6TUhzHCxKFEmX0rIR+tOPCcJrjsL2Qge
	 Traxi9KQbxRMEcLDmAFeU64SLVBd4wwOyVVAavf0CWBQRpB0PXLfrnIMsllNf+1rTTXKW
	 0JDJDjC5DBghRaVej9zE9cRxh/pyofOL54TSRYAc/rALG2coquQQdi5+S6rgEGNi0awDx
	 EEzyqHv0thuKQnB9D6mp+baOSDzsxKa7Z+unveY7sGHXkuMNNJeFf5BU/Ttaq6y1MkdxM
	 mEoW6QPo0q7DPlVSmiLXTvB+1JxOOfJO+Q5rwYNEHmNgRObw1pPufIuZg25wxumAHYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGuueT2w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15189606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15189606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGuueT2w
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-93f20c3aaa5so134660185a.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:31:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797028260; cv=none;
        d=google.com; s=arc-20260327;
        b=cOhXQI3gsjlEZx39AB7Z1v+/Q6UOg2VqvgEV+Og4C4Yvb0pZ6hRDo5PV5v5ajwVMMj
         KTx22Gv5lL5UJCE0fWWFYpt5dJdHsv3tqTDFOhJIsxZGeBka6TJSsBDfXte16VGn5Flj
         CzRl8LTPItx+Ck+Ml9CKCqM02aSSe3ofREPfrhARLJHRXUqq5ruRV3DoC/5itQgqqrpn
         m4CwCBOtMMVUhSPrCWlMyZYzc5nsp2eM5eltAIceV2AaHkOpIbdO42Yh9+Gjc0xHoXpn
         tUtuggos8gvw3FO/4+DWGVSgZNCssOHHaQB9jtVp5unSICW5KOnbmjKLSs8BysKhyKxe
         u4NA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=v7DHEKxt12xSW7qoNKpzgwxc5iZBNgKixa3elqe9t1M=;
        fh=+mXlLxlxKLQaoCGHAq0DXZ8umnNOFzSTfqpezw7gpKA=;
        b=iKaHGuxMurR0g9lcHTHymR1LnkFKtqeZUeRHj/Hq3++fouAVjtJ4WBVZ54yo2Dw3Bj
         Dj7PT9emmDJdbnwma2QVLcyJdb0vsrSd/YF3xVwvSj6GiyB5r6Su36Ddd7rgvXtv4nI/
         +Vy5WXjGQuh3ckLFXn4uE5M7LGVzj6odQyuSdn1ztmzXhkJegrshcWaJtTXybanLecTx
         OOo3P6OxfGBcfD2zh4oUEyYs9Fp4WMfqmgbvUPDlyLmlU8vZ7Lm5H2+tI3FRKtr+LZcb
         z0//sfx4n2PSIQ+Ep8B8/rlr5IqEMd99ciH21gSbcleY7zMLcl+Km/k2ddB3G6YKR9tI
         fbCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028260; x=1797633060; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v7DHEKxt12xSW7qoNKpzgwxc5iZBNgKixa3elqe9t1M=;
        b=cGuueT2w7boimVFaItkTybpKVPgQVQXEQ/dJK50d75T/9hxSQJ+cWfWLMwXQ0YxKbF
         P1P8HdXCSPEE4DChPKlf5HxK6QukEIZhVz7x6+7lvb9fca8PFxqkVqoBlmfdsviwNLE1
         IfZjUk2guy41hP978yIUkjJOCyHUIJjgVAQbVINkkbwHukrgdq8jT2bdIiXPRBqF7+S6
         4gvxxOVyL8cw5Ij0fwun/rIab3RBJVB1cjzgAHAkPA3B5nULg815qG+FODXSIVbSTHwu
         o2DfePHrjzQhTbh61suJlNbRaxTufakKKnI/g8F8Q8nJ8qKLn4IaHZWMTSaUOEKuBPc8
         dpEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028260; x=1797633060;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v7DHEKxt12xSW7qoNKpzgwxc5iZBNgKixa3elqe9t1M=;
        b=CQd00/TtO2nImP1eRP6Y9ik1rVVnPoT9Xi1vHLTDEgLKk+xbi8AmpSSRbgfSy5a92W
         Mw1J3w0yWbvN0drgSdHCx8OPVfeJGKH5FNqxxZHx/rxCGcdB9LMQjt/uQr2PP1WD+1CW
         j2IegLjfuvAZvqKtOq+TW+bdX+/3CesJBV9b9aXC3hNOOTnnQBfCaO31NCMvdPku8lXE
         vfxOOTpZAbkDloqkVV8M6h/YT1INQsmY/97bonti4XHhYeRgt7RzuA1i3L685GOd1YvF
         abM0gJ4C++VQhxXnSusuZP7VL+wd85RGApzaUjr6TAwgWOEUZrngnQapE1h2kmt5EpMR
         /pLA==
X-Forwarded-Encrypted: i=1; AL+hErH/JRcb28m1qzR3E3sRbvxay0huvbzvjGDr95xt7qIThrfmGSTXbHxAmbHhYkyrqX91ktzCgW3D6vGtCZc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AJ/nQbZM01cDQ7NJWkNdZCzeULFT7QerFR7DSeXFs1Abyk1Y/
	ffA4H8f6OPpvFb8VUppLGunDzntXiEYKlk2fqUcFsobHtEdAgAgSL4G2rEjI1xQtyVuTlkO5BX8
	dvrM0QuKlHgoiaqWMqMsceqoekca8/DCIXYdilef1WQ==
X-Gm-Gg: AZFdTZfgTTcEp+D5+CDIf9rbTqJi6bPF9kXV7XqlmpvUH6qZXKiXRiegOCQ3kwTohG2
	Up2z0qd2OMfM/QhSPjw9IDrbxCpYRTcSNHAT//CvtBVNbo2u3J/pgFjDriK1CjeVIARWLIuSCtc
	11h15aEN0sxpQMA1Qc9Tnc7BiHRXtxG29UXap9iJd1mKdM9Bi2LHhcLmWovW02gfr7hQgw0UZkm
	vxXi1E8ziWGOpUUj52GaMHBsnmWFM3EIb6EX8iVGI8p1E6p52pJQlRhU0Kh/7tTOq10HFG/oD9U
	c092f27Z4pO/pwJiM59yhztXPm1Pe2wpqK2geWIpwwwHSPrbcAETqbVfJf7zQjuojqE7POmzXsG
	WNwdUsDIcjK9cHY9T5JqmTj94RPsB6NuMLjJ+NMJgMvWUfaFa6Ba7pzCbBoXrSbCJGtxSUfWpF2
	fzx+vV4YEsXB2MfsD5DVtms5Xg02W32radB5t+7lwc09o=
X-Received: by 2002:a05:620a:4624:b0:949:76ed:591f with SMTP id
 af79cd13be357-94ae6aa7f9cmr579085885a.8.1797028259624; Fri, 11 Dec 2026
 14:30:59 -0800 (PST)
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
Date: Sat, 12 Dec 2026 08:30:47 +1000
X-Gm-Features: Aa3M54oIvTo3bNDBHwOkAbZZ4n02U9VCkC-UIX72JjUjfQnFhdMbwQb3zrbBiHg
Message-ID: <CAPM=9tx4sHob9bXoguoALmxSCP9qAeMQbRwpcd_KZsf0MVXdOw@mail.gmail.com>
Subject: [git pull] drm fixes for 7.4-rc7
To: Linus Torvalds <torvalds@linux-foundation.org>, Sima Vetter <sima@ffwll.ch>
Cc: dri-devel <dri-devel@lists.freedesktop.org>, LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Linus,

Weekly fixes, usual i915/xe and amdgpu leading the way, and a bunch of
small fixes across the others, I suppose this is calming down in the
current way of things,

Regards,
Dave.

drm-fixes-2026-12-12:
drm-fixes for 7.4-rc7

core:
- atomic: Reject colorop updates in async flips

i915:
- Fix GitLab #16984: Kernel deadlock during PMU use
- Fix GitLab #15671: Black screen during plymouth
- Fix panel flickering on some panels with Panel Replay
- Guard GuC code against rogue firmware
- Guard PXP component access against rmmod
- Refresh global display state after non-atomic sanitization

xe:
- Delay preempt fence retries during VF migration recovery
- Don't send the multi-queue disable KLV to the media GT
- PM fixes

amdgpu:
- UserQ fix
- Runtime PM fix
- Suspend fixes
- ACP error path cleanup fix
- Cursor fix
- UALink fixes
- PCI slot reset fix
- GPUVM fix
- Hibernation fix

amdkfd:
- CRIU fix
- SVM fixes
- PTL fixes
- Event lifetime fixes

etnaviv:
- Handle scheduler entity errors
- Reset core during PM

meson:
- Limit regmap range to available registers

msm:
- Handle scheduler errors

nouveau:
- Do not unmask hardware interrupts while unarmed
- Replace incorrect divisions
- Resolve Kconfig dependencies

stm:
- Add plane blend-mode property
- Select REGMAP_MMIO

verisilicon:
- Fix plane atomic-state handling
The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364=
:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/kernel.git tags/drm-fixes-2026-12-12

for you to fetch changes up to 4f7ab90b08577a26e6b31ba4e1786b3afd7bb81c:

  Merge tag 'drm-misc-fixes-2026-12-11' of
https://gitlab.freedesktop.org/drm/misc/kernel into drm-fixes
(2026-12-12 08:09:17 +1000)

----------------------------------------------------------------
drm-fixes for 7.4-rc7

core:
- atomic: Reject colorop updates in async flips

i915:
- Fix GitLab #16984: Kernel deadlock during PMU use
- Fix GitLab #15671: Black screen during plymouth
- Fix panel flickering on some panels with Panel Replay
- Guard GuC code against rogue firmware
- Guard PXP component access against rmmod
- Refresh global display state after non-atomic sanitization

xe:
- Delay preempt fence retries during VF migration recovery
- Don't send the multi-queue disable KLV to the media GT
- PM fixes

amdgpu:
- UserQ fix
- Runtime PM fix
- Suspend fixes
- ACP error path cleanup fix
- Cursor fix
- UALink fixes
- PCI slot reset fix
- GPUVM fix
- Hibernation fix

amdkfd:
- CRIU fix
- SVM fixes
- PTL fixes
- Event lifetime fixes

etnaviv:
- Handle scheduler entity errors
- Reset core during PM

meson:
- Limit regmap range to available registers

msm:
- Handle scheduler errors

nouveau:
- Do not unmask hardware interrupts while unarmed
- Replace incorrect divisions
- Resolve Kconfig dependencies

stm:
- Add plane blend-mode property
- Select REGMAP_MMIO

verisilicon:
- Fix plane atomic-state handling

----------------------------------------------------------------
Armin Wolf (1):
      drm/nouveau: Fix Kconfig issue with CONFIG_ACPI_WMI

Beomseok Kim (1):
      drm/nouveau: Clear fence channel in no-signaling path

Changyul Lee (1):
      drm/amdkfd: lock event_mutex while counting events for CRIU

Christian K=C3=B6nig (1):
      drm/amdgpu: switch vm->tlb_seq to dma_fence_chain handling v4

Claudio Forain (1):
      drm/amd/display: Disallow idle on cursor update during ISM hysteresis

Daniele Ceraolo Spurio (2):
      drm/i915/pxp: access the component data under lock when sending
IO messages
      drm/i915/pxp: access the component data under lock when sending
stream messages

Dario Binacchi (1):
      drm/stm: ltdc: create blend mode property

Dave Airlie (4):
      Merge tag 'drm-intel-fixes-2026-12-10' of
https://gitlab.freedesktop.org/drm/i915/kernel into drm-fixes
      Merge tag 'drm-xe-fixes-2026-12-10' of
https://gitlab.freedesktop.org/drm/xe/kernel into drm-fixes
      Merge tag 'amd-drm-fixes-7.4-2026-12-10' of
https://gitlab.freedesktop.org/drm/amdgpu/kernel into drm-fixes
      Merge tag 'drm-misc-fixes-2026-12-11' of
https://gitlab.freedesktop.org/drm/misc/kernel into drm-fixes

Dmitriy Chumachenko (1):
      drm/amd/display: guard NULL secondary pipe in dcn_validate_bandwidth(=
)

Felix Kuehling (1):
      drm/amdkfd: Check ownership of device pages for DMA mapping

Fr=C3=A9d=C3=A9ric Mah=C3=A9 (1):
      drm/nouveau/disp/nv50-: don't divide by zero when the DP link is
not trained

Guangshuo Li (1):
      drm/amdgpu: Fix potential stale ACP domain on initialization failure

Hanson Wang (1):
      drm/i915/display: Refresh global state after non-atomic sanitization

Icenowy Zheng (4):
      drm/verisilicon: disable the output before enabling it
      drm/verisilicon: nuke planes' atomic_enable hooks
      drm/verisilicon: check old state CRTC in plane atomic_disable
      drm/verisilicon: nuke planes' atomic_disable hooks

Jerome Brunet (1):
      drm/etnaviv: hold the core in reset while runtime suspended

Joey Lu (1):
      drm/verisilicon: fix DC8200 primary plane disable clearing FB_EN

Kevin Wang (1):
      drm/amdgpu: preserve userqueue WPTR BO relative offset

Lee Shawn C (1):
      drm/i915/alpm: Fix tCDS multiplier in AUX-less wake time

Logatharshan Thothiralingam (1):
      drm/amdgpu: wait for queued user submissions at suspend

Lud=C4=9Bk Habarta (1):
      drm/nouveau: fix 64-bit divisor truncation in DP SST calculation

Lyude Paul (2):
      Revert "drm/nouveau/intr: do not unmask hardware interrupts while una=
rmed"
      drm/nouveau: Update my email in MAINTAINERS

Mario Limonciello (2):
      drm/amd: Apply the suspend state guard to dGPUs
      drm/amdgpu: run prepare-phase eviction for hibernation on APUs

Melissa Wen (1):
      drm/atomic: reject colorop property changes in async flips

Mukul Joshi (2):
      drm/amdgpu: allow sparse UALink accelerator IDs in pPod validation
      drm/amdgpu: reject errored peers in UALink local vPod integrity check

Pengpeng Hou (1):
      drm/stm: select REGMAP_MMIO

Perry Yuan (2):
      drm/amdgpu: keep PTL disable requests across GPU reset and resume
      drm/amdkfd: Fix leaked PTL disable request on process exit

Piotr Pi=C3=B3rkowski (1):
      drm/xe/guc: Don't send the multi-queue disable KLV to the media GT

Pufan Jin (1):
      drm/nouveau/intr: do not unmask hardware interrupts while unarmed

Risto Pajula (1):
      drm/nouveau/fifo: use global nonstall event on legacy FIFO

Shahyan Soltani (1):
      Revert "drm/amdgpu: get rid of amdgpu_drm_ioctl"

Suraj Kandpal (1):
      drm/i915/backlight: Convert GOP PWM level to nits for VESA luminance

Thadeu Lima de Souza Cascardo (1):
      drm/amdgpu: pass job id as part of amdgpu_vm_update_params

Tomasz Lis (1):
      drm/xe: Delay preempt fence retries during VF migration recovery

Tvrtko Ursulin (3):
      drm/msm: Check drm_sched_entity_init() return value
      drm/etnaviv: Release context id on failure
      drm/etnaviv: Check drm_sched_entity_init() return value

Umesh Nerlige Ramappa (4):
      drm/i915/guc: Use a delayed wakeref put in guc_engine_busyness()
      drm/i915/pmu: Use a delayed wakeref put in get_rc6()
      drm/i915/guc: Range check GuC-provided engine class and instance
      drm/i915/guc: Reject unsolicited deregister-done G2H

Vinod Govindapillai (2):
      drm/xe/pm: update pme flag on GT C6 state poll failure on runtime sus=
pend
      drm/xe/pm: update the platforms supported for PM PME

Yaohan Li (1):
      drm/amdkfd: invalidate destroyed events and track all active waiters

Yifan Zhang (1):
      drm/amdgpu: skip PCI slot reset and resume if the device was not prep=
ared

Zhu Lingshan (1):
      drm/amdkfd: don't give a GPU access to SVM ranges when no VM

Zinan Zhou (1):
      drm/meson: constrain the DW-HDMI regmap range

 MAINTAINERS                                        |   2 +-
 drivers/gpu/drm/amd/amdgpu/Makefile                |   1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu.h                |   5 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_acp.c            |   6 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c         |  53 +++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c            |  55 ++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h            |   6 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ioc32.c          |  45 +++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c         |  32 +++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c          |   2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h          |   2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c             | 186 +++++++++++------=
----
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h             |  32 +---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c         |  10 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h    |   7 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c          |   4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c        |  15 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_tlb_fence.c   |   2 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v9_4_3.c            |   6 +-
 drivers/gpu/drm/amd/amdgpu/mes_userqueue.c         |   4 +-
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c           |  18 +-
 drivers/gpu/drm/amd/amdkfd/kfd_events.c            | 122 +++++++++-----
 drivers/gpu/drm/amd/amdkfd/kfd_events.h            |   6 +-
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h              |   3 +-
 drivers/gpu/drm/amd/amdkfd/kfd_process.c           |   2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c               |  41 ++++-
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c  |  17 ++
 .../display/amdgpu_dm/tests/amdgpu_dm_ism_test.c   | 110 ++++++++++++
 .../gpu/drm/amd/display/dc/dml/calcs/dcn_calcs.c   |   6 +-
 drivers/gpu/drm/drm_atomic_uapi.c                  |   8 +
 drivers/gpu/drm/etnaviv/etnaviv_drv.c              |  26 ++-
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c              |  15 +-
 drivers/gpu/drm/i915/display/intel_alpm.c          |   4 +-
 .../gpu/drm/i915/display/intel_dp_aux_backlight.c  |  23 ++-
 drivers/gpu/drm/i915/display/intel_initial_plane.c |   4 +
 drivers/gpu/drm/i915/display/intel_modeset_setup.c |  24 ++-
 drivers/gpu/drm/i915/display/intel_modeset_setup.h |   1 +
 drivers/gpu/drm/i915/gt/intel_gt_pm.h              |  24 +++
 drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c  |  31 +++-
 drivers/gpu/drm/i915/i915_pmu.c                    |  11 +-
 drivers/gpu/drm/i915/pxp/intel_pxp_tee.c           |   7 +-
 drivers/gpu/drm/meson/meson_dw_hdmi.c              |   4 +-
 drivers/gpu/drm/msm/msm_submitqueue.c              |   9 +-
 drivers/gpu/drm/nouveau/Kconfig                    |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/disp.c            |   2 +-
 drivers/gpu/drm/nouveau/nouveau_fence.c            |   1 +
 drivers/gpu/drm/nouveau/nvkm/core/intr.c           |   5 +-
 drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c    |  10 ++
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/uchan.c   |   3 +-
 drivers/gpu/drm/stm/Kconfig                        |   1 +
 drivers/gpu/drm/stm/ltdc.c                         |   1 +
 drivers/gpu/drm/verisilicon/vs_bridge.c            |   8 +
 drivers/gpu/drm/verisilicon/vs_cursor_plane.c      |  42 ++---
 drivers/gpu/drm/verisilicon/vs_primary_plane.c     |  50 +++---
 drivers/gpu/drm/xe/xe_device_types.h               |   2 +
 drivers/gpu/drm/xe/xe_guc_ads.c                    |   5 +-
 drivers/gpu/drm/xe/xe_pci.c                        |  28 +++-
 drivers/gpu/drm/xe/xe_pci_types.h                  |   1 +
 drivers/gpu/drm/xe/xe_pm.c                         |   4 +-
 drivers/gpu/drm/xe/xe_preempt_fence.c              |  19 ++-
 drivers/gpu/drm/xe/xe_preempt_fence_types.h        |   4 +-
 61 files changed, 842 insertions(+), 337 deletions(-)
 create mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_ioc32.c
