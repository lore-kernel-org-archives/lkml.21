Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267954;
	b=G5gY4GneYE1lZzxO+n1z8YJBK6O7G9fyrdbqztFpbGE10edHCpTxmzTAggKlLi+VVwQZ
	 cTbqqC5pllumyYM+IMpIyFrKI8pkEwwMrfFmsJGpB8/75ZSOpzAbSdWfdxwtlMtjVLPr3
	 HdBYQfujbQIwOSnExBoGdchUPk9HRaoW6B+KGQEKLU2LsbloUj3GyTPf8l5oO8kdH6MiP
	 G7yPyHjYUrbi67EyI48rXAiXgAPPEJT0Ox21t6qOhppl4PkjdLTht1xa6cUYM9L17j165
	 XwNobTcUJIMkB2+dX2oXuGMupaXUMERcFvllHBNqARVx+kUf8YhiQWs4oP7mwLI1nkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=IOsndkAnyU/4PVcLF4BinlesbLTj+cq+m5oFi/lyALE=;
	b=hp/2XMDp9tOH/s2oUY+4bzJ69LvR8ZdG8jRbR739qVuM6FAxB2DKqOU587eqfVcz5q+2
	 2r9A6A3cbn5LmBwnyt5i3LQ5KkdZJyze4cVUwh1HEbtDM/n8jCQSf5Y7l8z/sBIa5E7QN
	 FCYrLBwXITH+zFs1r/ytzteCpEkyozkwWXTaGKPj/1tocIzpduBywDvyhy5TekxPYTvV7
	 Z2aY2bBglMU624yyK0JSHIPK4w3RIm3oWnCsnjIwjqR3KOrOvL2aXFSuWlFA8w8uxExFc
	 m+kF6DG5pcwHfWH1DJEGsnFSDJeAWt/ztNwsBJOqFbVThKb8rbeq7g44HE+pD7D0Gyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RcRFiao7;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA7A1606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:05:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA7A1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RcRFiao7
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4e04eda5aso22688007b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:05:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267952; x=1797872752; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IOsndkAnyU/4PVcLF4BinlesbLTj+cq+m5oFi/lyALE=;
        b=RcRFiao77ddnSX9Otgs5VZbqwZ48TTovAuUC3u5mhfXYXOEWOCGwl4ynavlLfVeZWV
         w4sFnvmBEniJhTNORlpWhz6r/76VducX7OYZMxqbqK/Yb+tkUpL9WDFhJ8S2GrshVudc
         edG56lXwdyWhDe/xzXn2lUSupabC4ebE9Ckqi16c2+NVU8rejrxzldahH60h1Cjoo/uu
         Zx3FhRcCiP/EGDROUqyVmn2SNMuynrBS1lSDR815f9Qc/9nDWKyH5y/gMdZpcEExapiw
         i+7Q1MoiPf0yTnnqOH+DRT/WX6m1Pn6Q8rTLeizUAb2kNbv0vlGis8FLtFRdgPbK5P5g
         Ex4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267952; x=1797872752;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IOsndkAnyU/4PVcLF4BinlesbLTj+cq+m5oFi/lyALE=;
        b=uvSMog5BqQ4m5Cf3pwhsMJSHuUj9P7gEnAjfllQwM91iew1YEZr0HkcDqH04mUpVd4
         F6ckDSRSpqBcFSH4DJ5EdOyXX0No+SLxa68kfEsMNOIxqu0MVEcY4m4LU3qnFTndmApc
         t7Pc+6nv9xnhsfHm+uWLqOIJGTAIYNqty7XijBy487dqyXw32OIhHvMBFi6pN2X+jaxo
         aLu9Vjfo7J/JuSBzi/dmfEqB/67pa2eVmmF9C3jZ9XN6rpl645+1YXMi3mBG81Mx/5PB
         SRKepRMno6mnSGvuv69S6OFW/70feavrQDKCW9aJo/KB6m/hmLZrM3783feDQUozJVdI
         CEIA==
X-Forwarded-Encrypted: i=1; AL+hErECskmpkEn4JvZnlzVg6HfYf/ub2owKr6mdzX+fvYC7R8CogZPudRCdpTX8pCW1k6LeMJNnaW8DBgFSFAc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsrn1mWKyfz2Bu4QzwLsI1IdtauHAqVXum1S1CLq8OonkAjhDk
	ax0XEjgZ1CQtKPfesgJH7YglmVYt3RIytN7OckMWnUNF786b8g1mpVKt
X-Gm-Gg: AZFdTZcf4pHGcK4ZR44CpbhBkl9O7xSedhDIKYU4KjVeAuMWdi/KaPhTo1OMwotvBFH
	piWDBFbxAboJV7bYUHhjGKssh7ZT1cPBGaEU1TB3OSbeTNFf2hgae9HJDUgHBdbx3cvQeZmm7IX
	yctTzKNnlA/Bfe1tpLwUDe3aP7LbYShazcVuoFEC2j8oFp/+zkRO8NkaWgmbxT1BRKhIWlUBDAo
	bnBDldJwoIluHp8RQQHUTjNJhHMavdg0sRN69DeW4TTmyIdtn2q/3oQRMNzUZi5Jbyu++lsKCul
	wq04bJu1+NhFLnU1HBaz/egFpROBFLBw8rnXi0ROYKb2U7DmzgFGfV9veISyH0IMiGL25LEi/5J
	id3DWbBgdXT9fKqJpoXeQi9k3qxZ39819Rzpx5Cw5P/siv9P6SSX7Z1DsSnCuMYGPWG91Kr0rPl
	l153d04hNtcaHGY3TbZiW9+EF1IthpXgVgZPi6unXdBJZPlfr617wyAQpQC2a3jQdD1A5DVopNU
	jH8byn+vmfShmrJhgH6oFzOYDH6bIAVG1yItOzlxnfXNzeK11v+IQTnJVWOKQ28GmqhM+lp23kN
	nTMlycxl54zvBfU7Jld+d/fzpkNE9wX0Kx4s5jDqwlhJTvQVNBpIy+GR4gPJFOyQ4VNJTzkOC2x
	XPFQ5Eo0WCuHBEYW7H9UYBZIMfOnqOGoRQ0P5GwT0+Q==
X-Received: by 2002:a05:690c:f09:b0:8b0:d9ff:4f74 with SMTP id 00721157ae682-8b7727b57cemr44308547b3.42.1797267952232;
        Mon, 14 Dec 2026 09:05:52 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b845212sm27113167b3.32.2026.12.14.09.05.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:05:45 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH v4 0/3] drm/amdgpu: devcoredump and reset fixes
Date: Mon, 14 Dec 2026 12:05:44 -0500
Message-Id: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33OTWrDMBAF4KsEratWGvmnzqr3KFlImrEtqGwjJ
 SIh+O4dpxRModkIHsP7nu4iUwqUxfFwF4lKyGGeOFQvB+FHOw0kA3IWoKDRWr9LG3FYLhKp+Dk
 RXuIi+3ClLJXplakAvbIguL4kehy4/Xni7Gwm6ZKd/LiB7Lxhir/eRNfz1hpDPs/p9vhP0Vv3Z
 5qf/6eLlkrWXd8AWOjapvsYog1fr36OYpsusIO0egIBQ5qw9oYI28b9hcweqp5AhiFoHbpao69
 tv4fWdf0GcHKvBHgBAAA=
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4538; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=ivy91iDlNBKziMbsYxbPKftEEaMzQe+xFTnzsThvMaQ=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVFF9U2vKm+wV99zMovrPxcNAdu2OOfl1X9hzWO2fwa
 3e2c69tx0cWBjEuhpliiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGMVD5PQYNDKLi0tTi3TTCooc8vJLEksy8/OK9fILUvMK0gv00jLTSjIy8ouKU4FG6OWllpi
 6OroZGRqYWDpamDlZOJqaODs7GTq5OTo6uzoZWZqbGDhbOpq4WpozcHEKwFyT5cTI0C+hkurPXb
 3t/aRtIdHH7+bIzMjlZFoi+mr2o5dS011e5DIyvP++u6a4iGtu33nJ/NWFedbbT+ZrF27nWz9/S
 ndHjtRlBgA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Three small fixes found while working on the amdgpu devcoredump.

Patch 1 fixes reading the IB contents into the devcoredump: a NULL
dereference for PRT mappings and purged BOs, a wrong offset for
mappings that don't start at the beginning of their BO, no bounds
check of the IB against its mapping, clobbering abo->kmap, dumping
uninitialized memory for an IB address that isn't dword aligned,
reading VRAM of another device in an XGMI hive through the wrong
device, mapping placements with no CPU view or that are registers,
and keeping interrupts disabled while reading a large IB from CPU
invisible VRAM.

Patch 2 waits for the reset that follows the hang to finish before the
devcoredump worker reads the IBs from VRAM, instead of reading the BAR
and programming MM_INDEX/MM_DATA of a GPU in the middle of a reset.

Patch 3 skips the MES legacy queue unmap during a GPU reset, as the
KIQ path already does, so a hung MES doesn't add about 2.1 seconds per
queue to recovery.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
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
Matt Turner (3):
      drm/amdgpu: fix IB content read in the devcoredump
      drm/amdgpu: don't read VRAM for the devcoredump during a reset
      drm/amdgpu: don't unmap legacy queues through MES during reset

 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 152 +++++++++++++++++++----
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |   1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c          |   8 ++
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c           |   8 +-
 4 files changed, 141 insertions(+), 28 deletions(-)
---
base-commit: a69db917063c539fa09325ea22f3ff7b0626b478
change-id: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2

Best regards,
--  
Matt Turner <mattst88@gmail.com>

