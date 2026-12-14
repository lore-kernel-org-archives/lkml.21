Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282591;
	b=DWEki1+7VAzxPG0gx7x9f5gvBjF+uv7U9ZrZ/OM/K2Jv8B6L2ec4QGlIoJ9JWVNJNbHF
	 TMQgxGG8uTZ7MSn3ABdEnsCt+K202HsvRTBI6ga+EFTUfzLx5evI1j4djca3+4cR33Zg9
	 GuVvOR75IDFlOMNEseLtgdtBLIQl0u5jz2TA4DXc/nwUrTnX7OVe7AMcjGEBBlDyij6L2
	 0AKpZ33wXvyt8vHd0RGiFWtIBgAMfkn68wF3zhKbccHY8hRrSJ5db/m/HDZVOK0FRzPvx
	 p77Zkhz6ePhzb6DKnMNkBdOC3dEjXffF3plFHC+6I5yUnck/8CWNzWfugNML3JIlIqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=+KI8uZUtW2lbMRZcqyTbNER/0meXWHbiwrdpr258ksw=;
	b=0EhciZ4DJ7vhnP+o4r9ZhIFKjtUJ3U0Gea6NmE0NhxyRJqvPKQDB4Vy6bmAK9vPyGwJq
	 9yNcnpwxOhYCTOfirRGC/CUK/nKOpXa76WTqwWAvDHwKxvbc5AUaCoHLM9Gin7fTVabFA
	 4fgyXxFXHgUydVXfxZpRx8uklTHqSpqgEOYy1QS/jjEgZxMWbgr5TLY4gLxEykapXKjNC
	 yRzEEMjBG+SYo7wkWwhNSCobXIp42fuvbjSIgG4MtTevLMl4oytHFjGkwes8nIVQuujt9
	 JI/14bh321wGBuXW3GBHKYXvi0o0vi8nG+/qeAQIjpR1vkfxMposHmETF1resSRNhag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fwLQuH6R;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 579A0606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 579A0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fwLQuH6R
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so32157b3.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:09:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797282590; x=1797887390; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+KI8uZUtW2lbMRZcqyTbNER/0meXWHbiwrdpr258ksw=;
        b=fwLQuH6R8ynf+GYq+MDPSYAB0aUOLCgWPPv8d8WJ0fLJlJtsSGLj1xUrZ+HjzCADbZ
         p0Tcz8rp+dWi2rtRg7fs4kdt+eOONi0bjaPGQkGgIPQQrXsweaxWCqHw8CwIF1nW2aAz
         C58uz8VAfZLP/O5tsTsk5fk9crs0JPyo+WDXE+HofQmJ8YoRKsTitB4JyzXxQoR2ndM8
         I8aObL4bcjyu7uuNLWUTsB5Hk6l8mOv2fshS//lcPE4vGTNo5RDz49ogL4flngJb4Yaa
         y22Ftg+iRI4YHEIRol4T9KXGEXNx15MtmIUYlGpLeBKFWx7E4BbnCVXRhWTArqFNL24u
         Wumg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282590; x=1797887390;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+KI8uZUtW2lbMRZcqyTbNER/0meXWHbiwrdpr258ksw=;
        b=cr8NmkLCK6NL/lZv3soSWYlFdvVMfGa5fNJVDiUEej3vFVsw/bqbKnp5TLNv+turqf
         AAtdDydCq4EgYQWfPbb0ltasGJQtjLopfnf28C9gI7FX9jU/0yLMnAEw8T5aUtY1nCnf
         MBlW1/razFqx8pzE7JPCGDwhuKQKy/NwU+sNocPCM8y1W+4E4TJXarxy4Koi3cmGzRQA
         IEzz8NY7Csx9zWLy2dOVxAA1LESuAK8MitKKH8s8/sGB8z1S8zLAEX4B2QjdY7o6J3BU
         Did9UfjAwjrk1dZQTzUzmN6IUqh2G6GQb0rzKOIc1s0G+u504QHpShvjdiu1BIVeebu8
         a+gw==
X-Forwarded-Encrypted: i=1; AL+hErGowUkUIFROtSoqZtf7jzIdcbEuVKV/WnuQTD+WhUua4bXlY0VegQo5u/rnWHuspHv+SapmAnYkHHIgusY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEJ2/i3yLzgSFKvLXmv0zZwGFuZu205HW7Gj4p2Krm8ByplOfq
	VJMgQaQ6gm47vHTUv5fwgLNKv9CHDbUpr762fsz5JdhfDF7TUz9mZLV75HMiAku6iuo=
X-Gm-Gg: AZFdTZcEjNuv8tmEEg7XDkqW93qF7uPH/T3oF85wk4mQqEu8mauAwdlebghhb0m0bkv
	VREVQeMstK0W3730fFI63VQufVn/p0uwL4L8LddrzBEX9b/BfzifbLR4Joap4jLROcZ2+/aarpv
	GJNB1RzSbvCu01U26b9OWt9l4vdpf8KNcGAii95nEp4jWRr9ptvpRAAcMhE6R75KSPCNXcopi3m
	xCNUOvKoE1ilXmStP9fiURxjDe+vNpWMZ4Wj1cNtsYsnxunSj5uvSEg2ss9TBngektUiMYhz4we
	X6tN09jkGYtiKB06AP43jBqEc92dcDsImX6AuWdHAMam42HV7wkdVd7w5g4EP2VGH6C6xztio1E
	YQDzoRV1Lk4Um2e5uzFSOzCuGjJ7ThrZAkiCLADvKhnDNlZdmqmm3wWw5sCWGHaYFs4WrpI2mU7
	gN4Bdnr35JskyOyyaS98FMA7gS4ZzWCd8Zn5pRV9X/bNVv3ihsdxaLCatRqCyhpJYW+qIVVFBfK
	7q73JQrSQsFFLP0COjcSw+OURDll9uK29xonZtZiUIuQelR3XTsPjidWR3DQGiLl12lpqT4ANhV
	7/h/Reb0gNL/n/K6J2Gh728cjnKWF9+hp3hpIp5gL1NF6q1xHINkoxdk1Qr+i8hNZ8W/1Fhm3dd
	GW3i9bmZY1Xr5fp23eJgRSJo8b6bIPOJBWf61NlZ/WQ==
X-Received: by 2002:a05:690c:a20a:10b0:8b7:5954:a72b with SMTP id 00721157ae682-8b7a577f86cmr990037b3.1.1797282590324;
        Mon, 14 Dec 2026 13:09:50 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b85d612sm30812287b3.39.2026.12.14.13.09.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:09:49 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH v5 0/4] drm/amdgpu: devcoredump and reset fixes
Date: Mon, 14 Dec 2026 16:09:47 -0500
Message-Id: <20261214-amdgpu-devcoredump-fixes-v5-0-20eb1499f00b@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43PzWrEIBQF4FcZXNdWrzFpZtX3KF34c02EmgSdk
 SlD3r03UwphoEM3wkHOd/TKCuaIhR0PV5axxhLniYJ+OjA3mmlAHj1lBgJaKeUrN8kPy5l7rG7
 O6M9p4SFesHChglANeCcMMKovGW8X1H7/oGxNQW6zmdy4geS8+Jx+vQkvp601xnKa89ftPVVu3
 Z9pOv6erpILrvvQAhjou7Z/G5KJn89uTmybrrCDpHgAAUESvXYK0XetvYfUHmoeQIog6Ky3Wnq
 nTbiHmv9CDUFIX0MIWhvR7qF1Xb8Bm0T/WcEBAAA=
X-Change-ID: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Gregoire Pean <gpean@netflix.com>, Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6008; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=DScUNlJaMgVCvsGnT40NMz3bKnZQAlPQnPQT+KDEJfA=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVomVYlGSebzwatPPJ/z6F3XNFVm7wmfFQtS9Q5Zhhq
 2evE3dTx0cWBjEuhpliiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGMVD5PQYNDKLi0tTi3TTCooc8vJLEksy8/OK9fILUvMK0gv00jLTSjIy8ouKU4FG6OWllpi
 6OroZGRqYWDpamDlZOJqaODs7GTq5OTo6uzoZWZqbGDhbOpq4WpozcHEKwFyT3MnIsJL5R9u01z
 4qLzmTnr+Wnvs1nX3O5b3VJ/6f2OB75MPsTY8ZGU76ipsuy/1mn/1Jq2hJ3wLtg6XW551c9XZPv
 /o2ovhRHjMA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Four fixes found while working on the amdgpu devcoredump.

Patch 1 fixes reading the IB contents into the devcoredump: a NULL
dereference for PRT mappings and purged BOs, a wrong offset for
mappings that don't start at the beginning of their BO, no bounds
check of the IB against its mapping, clobbering abo->kmap, dumping
uninitialized memory for an IB address that isn't dword aligned,
reading VRAM of another device in an XGMI hive through the wrong
device, mapping placements with no CPU view or that are registers,
keeping interrupts disabled while reading a large IB from CPU
invisible VRAM, and dumping IBs byte swapped on big-endian hosts.

Patch 2 queues the devcoredump worker, which reads the IBs of the hung
job from the GPU, once the recovery from the hang is done, rather than
from the job timeout handler before any recovery is tried.

Patch 3 skips reading the IBs from VRAM if another reset has started
since then, or a reset lost the VRAM holding them, and holds the reset
domain lock for read across all the reads.

Patch 4 skips the MES legacy queue unmap during a GPU reset, as the
KIQ path already does, so a hung MES doesn't add about 2.1 seconds per
queue to recovery.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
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
To: Hawking Zhang <Hawking.Zhang@amd.com>
To: Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org

---
Matt Turner (4):
      drm/amdgpu: fix IB content read in the devcoredump
      drm/amdgpu: queue the devcoredump worker once the recovery is done
      drm/amdgpu: don't read VRAM for the devcoredump during a reset
      drm/amdgpu: don't unmap legacy queues through MES during reset

 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 315 +++++++++++++++++++----
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  11 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c       |   5 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c          |   8 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c          |  24 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c           |  10 +-
 6 files changed, 323 insertions(+), 50 deletions(-)
---
base-commit: a69db917063c539fa09325ea22f3ff7b0626b478
change-id: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2

Best regards,
--  
Matt Turner <mattst88@gmail.com>

