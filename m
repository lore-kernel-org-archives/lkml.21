Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358164;
	b=mQc7Ig9F5fuM2AtjR3hgHuyGGXqWbIB2B1zgrqbUN+cSWYl5Dy2w6qy7m603lBmwR7F4
	 5EruiIZFFk4ntSvQgeCD0TL5a5qQrasIWlMFINnWNkDPov0GeAmFe8LB5SIAtICoZ2g4S
	 /NtEi+Y7bgbvlcyDbfR5FYn2y3cXNe0wLLMrWmO4cnuuLE6i09EemLLz86NgJwbBYCYgY
	 rdsR97WkKDg4NM2dFiIfJQ2zMWBS0Gqw/wgM/GdssxexWFlyJ8OJYI7EqNB+ASApedEMD
	 99Yi3HyoiAdfydeDC5gOA5sg4RE/84nzZcSkhGnoWNyQCQq/6pfbhtGn0f9rVXLw5VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=bfyF2qYg6Xi7SZrc6peuIAn/h7/o1iTlAXD0m4mHbeI=;
	b=UmcG/wKLIl/2uhIUKDQ1X+6Zx/TV7VZGuPxV+W1sQ5IFR7rCoPopFeWvxYPxNQ5PZ1n1
	 xRj6Be+QWJa3G4WHhXjKjoCuptOOKxMjCpSCKPBzIdK5Pz6MYeBwCF8ESRj8/OOH3DXtP
	 DQQm6leHl3m9FaZMfMmw3NMK+NGl9S07DLrVTbUjkUHv5QYgzlDtAXXlsl3F516J9ZFdx
	 Y3zkM9mDqh+kEPAbld6krM+M0nQhyxyRuecI/D9mDfzd6kODPyEtR7ycqDmkHyQ96F80Q
	 HTBGQBnIK5iPfvIZFxaezT2njzaJEYVRAfAiUVbXCOiNh25gaXi2p9J7P6aZ9bYUA2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="h+J3le/i";
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E0A6606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E0A6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+J3le/i
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b2d14968c9so12165737b3.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358162; x=1797962962; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bfyF2qYg6Xi7SZrc6peuIAn/h7/o1iTlAXD0m4mHbeI=;
        b=h+J3le/iO8wT/iFjd4GgcsyFstyy5BOU91Zp487ZkLYfl5Dl9xkf5XwkFVViJo3LfL
         wR4raD11ccOSJKVIcbO56lqYOG7aWXtpLQ7ukNCY/wmaHNnS2X3lyeEyXaAUFEdZinAF
         rARb2jEjSLh9xYevQi1FxOJN1QI6EDbGcqRn2BbqFyi0nnd/BX3MGswtz6bbEZrQPKvL
         JAxQwYc8njdOsDwv75ZeNppWH+c/A0jOfRvJUKCUfnTBbAyMIN2Pe6GBjjGb4NALS9dY
         pBcK5pkOq5D6MMlQvp4lw4STsCaPpm2mkiSmGCDfL5BU26R6cAVqdEbLOz5TS3sJ8XlR
         +V2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358162; x=1797962962;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bfyF2qYg6Xi7SZrc6peuIAn/h7/o1iTlAXD0m4mHbeI=;
        b=TWnvUDn1Ue0GdBd0fvCCSWKs+OHbm8JN/lKGNiR9tV29pWitFsrxKDbnEk1ALXynS7
         rDTGF4T8zOcRCqK9dRKXiW1p+4oVsHL8P2tqIPMNWR+bNdF6fQYwNzQWgb85Q8umk1Gr
         ZOPkdqo19uyDjx8fDB70derzGdIPnZgJyRM1A1rgU2L/JE9BWQQSoBnaxtLodFO2YQuJ
         eRuzvgBJ0RrlOt0OpIVYeJ0RnugjXBRsn0bqz1nWFAfS1d1AQW5c8vbZ5s2xMSE3dOlK
         gbrZWTiq+Uij43y3e37k4OwEmcaSCm7R8SdxT2LeC9MED3W/JZ4yBsIRj4qoc0j6mSko
         lUsw==
X-Forwarded-Encrypted: i=1; AL+hErEs5wdjgIP1x9+CAryPPUpcANSbvseYhwtyfYcX7tWlhAE3oGHWlxM5856a9yUAKIl2lQbgabmr8BPOFIs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHML00qpnltuYN33EpBCvHTw/sUK23D+Dtu/LsShKPBXDwHFuzU
	LCuWWDcjEvUVrMtV1SQ3dplaoQbKZWZFXVJMt34LwNhQFdSnwzn94PVv
X-Gm-Gg: AZFdTZc4gBMewV18AIwI8aczpncojJ7nokgjYv4kJN+FPAt93fDfcHTYqIiIKmOKkcV
	vXKwbzg5XiTGIvgo4TpJ+os7qJ1qdfJjKpmwYaVQUqIBXbRAVXiSq1SCi0jR2F1uYa9IND5xm5b
	7HEqafasJsWtEysbORa55vGNXEJe0ixVuN2GaC0RV+XrLfJ7tpyVXLzRhfuw6Tj8tcflmZxs56z
	iHoz6r4A3duhqfh1r1DUPfCUQazO/NDAYaqWScK6Q7tn6Pif0YcmjNTfyLuPgXnl9hajn6v4jzT
	o/UyoGzeu8BGRXBxloqGeEGRtEpgjkjz10hJlnoPBgiwjOpDpUEK0GmukO2yzZ/EEbarhgIltxf
	WryCKVSqbxtI84B8BZoWhMeC3zY4Axxn3AJF2meu8UHEgT5gCpbWol6qD5ih9DT8D6oUE9cw29Q
	4E1QyBwjV0L0PUc1qAB156TpzdLsYk70FwQSY6MFIpPZmgKIKzXsOnu++Bk/mIn7v3HB7IyChK9
	pNNowNgyJmAHfip/g312+p0Kv3vfQsohMZAnzAezud1r0ME3/qUFAmFfJD/oZsbVSCoEBiJYfF7
	aH77vDfFJNTGVUzNuthTg1Uxwqr2zG9UWyLWeW+3ejwvG0jcf0lmsiGntZ75973FygRxEavDflS
	7rrhBeDQ8f8FQUN1jErnY6Q9p1evZUP82rAgFBOsurGurCqMfkUbUeTeM/JWmQyc=
X-Received: by 2002:a05:690c:39a:b0:8ac:b167:4877 with SMTP id 00721157ae682-8b7775d43aamr38116167b3.36.1797358161800;
        Tue, 15 Dec 2026 10:09:21 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a81b5460sm12660917b3.0.2026.12.15.10.09.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:09:20 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH v6 0/5] drm/amdgpu: devcoredump and reset fixes
Date: Tue, 15 Dec 2026 13:09:19 -0500
Message-Id: <20261215-amdgpu-devcoredump-fixes-v6-0-c26b64697cb3@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43Py2rDMBAF0F8JWletNLbkKqv+R8lCj5EtqB9Ii
 UkI/veOUwqpoSEbwUXcMzNXVjAnLGy/u7KMcyppHCjolx3znR1a5ClQZiBASynfue1DO514wNm
 PGcOpn3hMZyxcVFFUNQQvLDCqTxlvH9T+PFB2tiB32Q6+W0Fy3kLuf70Bz8e11aVyHPPlts8s1
 +7PaHr+Hz1LLrgyUQNYMI02H21v09erH3u2jp7hDpLiAQQESQzKV4ih0W4LVfdQ/QCqCILGBad
 k8MrGLVQ/C9UEIZ2GEJWyQm8h9Syk1o0EOlkbE4X4c9qyLN9Wzv47CgIAAA==
X-Change-ID: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 Gregoire Pean <gpean@netflix.com>, Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8320; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=mPwH6GnXSjQYUS6VxT47JKxDNNRu6ZRLsdhEitU4ldA=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVm/xnrddNrr+z1Vdj+tqFy2s0tjswLzZ2P/kr+NBJj
 oZ3gaFbOj6yMIhxMcwUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDxygeIqfHoJFZXFyaWqSbVlDkkJdfkliSmZ9XrJdfkJpXkF6gl5aZVpKRkV9UnAo0Qi8vtcT
 U1dHNyNDAxNLRwszJwtHUxNnZydDJzdHR2dXJyNLcxMDZ0tHE1dKcgYtTAOaaPS8ZGb47qgQaiT
 4t+6Xwd09T0cSItsCVrxIs3OoPM7GtcHkZsp/hn+nj1J/nZiaJfq0p43+1uvqDZMKem94PhXe2+
 8yfdPL0Tm4A
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Five fixes found while working on the amdgpu devcoredump.

Patch 1 fixes reading the IB contents into the devcoredump: a NULL
dereference for PRT mappings and purged BOs, a wrong offset for
mappings that don't start at the beginning of their BO, no bounds
check of the IB against its mapping, clobbering abo->kmap, dumping
uninitialized memory for an IB address that isn't dword aligned,
reading VRAM of another device in an XGMI hive through the wrong
device, mapping placements with no CPU view or that are registers,
keeping interrupts disabled while reading a large IB from CPU
invisible VRAM, dumping IBs read through MM_DATA byte swapped on
big-endian hosts, and reading VRAM of a runtime suspended device.

Patch 2 queues the devcoredump worker, which reads the IBs of the hung
job from the GPU, once the recovery from the hang is done, rather than
from the job timeout handler before any recovery is tried, and doesn't
read VRAM if that recovery failed or was left to RAS.

Patch 3 makes the devcoredump worker trylock the reservations it takes,
since amdgpu_pci_remove() flushes it with the device lock held.

Patch 4 skips reading the IBs from VRAM if another reset has started
since then, or a reset lost the VRAM holding them, and holds the reset
domain lock for read across all the reads.

Patch 5 skips the MES legacy queue unmap during a GPU reset, as the
KIQ path already does, so a hung MES doesn't add about 2.1 seconds per
queue to recovery.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Changes in v6:
- Patch 1: the CP and SDMA swap IB dwords on big-endian hosts, so IBs
  are stored in host byte order. Swap only what MM_DATA returns, not
  the aperture and system memory copies (Sashiko).
- Patch 1: only read VRAM if the device is runtime active, holding a
  runtime PM reference meanwhile (Sashiko).
- Patch 1: drop Pierre-Eric's Acked-by, since the patch changed.
- Patch 2: don't read VRAM if the last reset failed or a RAS error is
  pending, as amdgpu_device_gpu_recover() then returns without a reset
  (Sashiko).
- Patch 2: take the coredump with xchg() in the worker, so queueing it
  twice is harmless (Sashiko).
- Patch 2: free a coredump that was never queued at teardown instead of
  formatting it, and don't capture or queue one once the device is
  unplugged (Sashiko).
- New patch 3: trylock the VM root PD and the IB BOs in the worker
  instead of waiting for them with drm_exec, since amdgpu_pci_remove()
  flushes it with the device lock held (Christian).
- Patch 4 (patch 3 in v5): check that an IB can be read before
  allocating its buffer, and leave out the IBs that would no longer
  fit in the dump (Sashiko).
- Patch 4: stop reading VRAM if a reset is waiting for the reset domain
  lock (Sashiko).
- Patch 4: size the XGMI peer array from the hive's device list rather
  than number_devices (Sashiko).
- Patch 4: skip IBs in the VRAM of a device outside the locked reset
  domain, as SR-IOV VFs in a hive don't share it (Sashiko).
- Patch 4: still print the IB headers if allocating the IB array
  fails (Sashiko).
- Link to v5: https://lore.kernel.org/r/20261214-amdgpu-devcoredump-fixes-v5-0-20eb1499f00b@gmail.com

Changes in v5:
- Patch 1: return the IBs read from VRAM in host byte order, and swap
  those copied from system memory as well, so the dump is not byte
  swapped on big-endian hosts (Sashiko).
- New patch 2: queue the coredump worker once the recovery is done,
  instead of from the job timeout handler before any recovery is tried
  (Christian).
- Patch 3 (patch 2 in v4): don't wait for the reset in the worker, which
  is now queued after it. Hold the reset domain lock for read across all
  the VRAM reads rather than per IB (Christian), taken with a trylock
  after the reservations, since a blocking down_read() can deadlock with
  amdgpu_pci_remove() (Sashiko). Record the VRAM lost counter of every
  device in the XGMI hive, which can lose its VRAM independently of the
  hung device (Sashiko).
- Patch 4 (patch 3 in v4): unmap all the temporary gfx rings through MES
  in gfx_v11_0_cp_resume(), not only the first one (Sashiko).
- Link to v4: https://lore.kernel.org/r/20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com

Changes in v4:
- Patch 1: read VRAM 4 KiB at a time, since the MM_INDEX/MM_DATA
  fallback keeps interrupts disabled for the whole call, and within
  drm_dev_enter() of the device the BO belongs to (Sashiko).
- New patch 2: wait for the reset to finish before reading VRAM for the
  devcoredump, skip the read if another reset started or VRAM was lost
  since the hang (Sashiko).
- Patch 3: drop the enable_mes check in gfx_v11_0_cp_resume(), since
  gfx11 always uses MES (Alex).
- Not changed: Sashiko's comment on the byte order of the dumped IB on
  big-endian hosts, which comes from amdgpu_device_vram_access()
  returning aperture reads as raw bytes and MM_INDEX/MM_DATA reads in
  host order, and affects all its callers.
- Link to v3: https://lore.kernel.org/r/20261214-amdgpu-devcoredump-fixes-v3-0-27bdb51dc5af@gmail.com

Changes in v3:
- Patch 1: read VRAM through the device the BO belongs to, which can be
  another device in the XGMI hive (Sashiko).
- Patch 1: only kmap GTT and preemptible BOs, and system memory BOs
  whose pages are already allocated. Skip GDS, GWS, OA, doorbell and
  MMIO remap BOs, which v2 kmapped once the NO_CPU_ACCESS check was gone
  (Sashiko).
- Patch 1: drop the memcpy_fromio() path, which none of the remaining
  placements needs, and with it the __iomem cast without __force
  (Sashiko).
- Patch 2: point Fixes at f7fb9d677faf, which added the MES branch, and
  credit 11815bb0e309 for the amdgpu_gfx_disable_kgq() reset check
  (Sashiko).
- Link to v2: https://lore.kernel.org/r/20261210-amdgpu-devcoredump-fixes-v2-0-1ed5c3eed76b@gmail.com

Changes in v2:
- Drop "drm/amdgpu: clear stale JPEG and VCN1 IP dump pointers", which
  Alex applied.
- Patch 1: skip IBs that aren't dword aligned and zero the IB buffer,
  since amdgpu_device_vram_access() can fail without reporting it and
  the uninitialized buffer was dumped (Sashiko).
- Patch 2: gfx_v11_0_cp_resume() also runs after a reset, so unmap its
  temporary gfx ring through MES directly instead of through
  amdgpu_gfx_disable_kgq(), which now skips the unmap during a reset
  and left the ring on an HQD meant for user queues (Sashiko).
- Add Pierre-Eric's Acked-by, which was given for v1.
- Link to v1: https://lore.kernel.org/r/20261202-amdgpu-devcoredump-fixes-v1-0-59f622a29769@gmail.com

To: Alex Deucher <alexander.deucher@amd.com>
To: Christian König <christian.koenig@amd.com>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
To: Sumit Semwal <sumit.semwal@linaro.org>
To: Philipp Stanner <phasta@kernel.org>
To: Hawking Zhang <Hawking.Zhang@amd.com>
To: Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-media@vger.kernel.org
Cc: linaro-mm-sig@lists.linaro.org

---
Matt Turner (5):
      drm/amdgpu: fix IB content read in the devcoredump
      drm/amdgpu: queue the devcoredump worker once the recovery is done
      drm/amdgpu: don't wait for reservations in the devcoredump worker
      drm/amdgpu: don't read VRAM for the devcoredump during a reset
      drm/amdgpu: don't unmap legacy queues through MES during reset

 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 543 +++++++++++++++++++----
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  11 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c       |  12 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c          |   8 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c          |  24 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c           |  36 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h           |   2 +
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c           |  10 +-
 8 files changed, 552 insertions(+), 94 deletions(-)
---
base-commit: a69db917063c539fa09325ea22f3ff7b0626b478
change-id: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2

Best regards,
--  
Matt Turner <mattst88@gmail.com>

