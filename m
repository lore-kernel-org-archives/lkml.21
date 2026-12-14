Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258240;
	b=UIm6dKLVqjMiFrcu8wFdDOXy6fOyBpWdC+h7CosDQ9Y4kxXKBcx1KqCGWlPX1FmWmjiS
	 6rxMOODJdApDhrCAMjOGBVvlg1JpMj1GlZAW7dc/kOIRzdCZY+rEVjjyAATlAkgVgXqiu
	 azJR5pm/taZP8eWMBzgflCS24oTpDZbGfXNFxtfd4PBtIO5JD2jVkVl87CEPJF04cp2Js
	 /oaNstNHTCxFsYZlLFkq40HUifeotbXZFwj67/FFixKJazhLougiPChMbGSIEOeyxXjK0
	 MOLBmw7+VyVDb62/h9QvzuMeOs4RwVw20u9fl4S8tw4zi6FEjUYfED8/Xu8dSjHW92w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Oyk6XDoBzQ826x9phxDtEb+/tlT2UOzHtOvi9K6P1Po=;
	b=bijKeUfE8u/KhwMSIcK8irHbmGNjw/4B3WPMRkxZaIAOb9ig60mtrRq+cQ7JL/ta9S1/
	 LS6YfgZEKAochKmooW7zSmPRlp/zAlqo4TaZlT7toNinop2/7lvGpQuGnDreVqq15BwTR
	 M9PYtyIUCeDDgZml9xj7az8KofBhvp8SOgs5cQdbm3ijlldGza1eqE85k/ieQSRGO7jxa
	 gdbW5gqxf7cd3b+QpjUP5ffn87QTOEFmtc/lSd+bVOPeFaXQX8Xeb1uCD8arFvpfyOD3p
	 wX+jWJhDl1H/FFdNFe/qszqyxBR9VpKmoCVJJkI3Cv9A47cbu3XDMV7EwmO87roN/xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y9Vz5EFO;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD34F606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD34F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y9Vz5EFO
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b0dba37a7fso27717297b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:23:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797258239; x=1797863039; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Oyk6XDoBzQ826x9phxDtEb+/tlT2UOzHtOvi9K6P1Po=;
        b=Y9Vz5EFOwf/QZtJsDZCqKYBMLAuJnvhkPAp3XlEpHxe9lHcyHIKTqbAtXkUZIWVGS5
         6oGTMmd32+GyG8MWKQEmD1J9O983si674A53bSenZNPl+3myobat5orNQd2PEqw2jri7
         NRUPDV5vC0iYAlSdP2ToQ7FIfQLoqj+f6oZeJkcSv788JYC0UUaOKGb9LM6Iwzh4G1tL
         VMGgVt7lmpygKqgkBhO5IPuGuKVisMhmTB4q58mwOvLwTqKxfku2GypClS7QKjulpU/V
         PosOghYY1Gu4+JitHwRVl3wP5CtCQkiiFlheHvpU54OURbANiapXG1kZY6jhJ7UwvJP8
         zCCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258239; x=1797863039;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Oyk6XDoBzQ826x9phxDtEb+/tlT2UOzHtOvi9K6P1Po=;
        b=ayERL3jqxN9RiTm/rM/gShgXILS7QGN2KUyYwkVzUfF8EcpvKUH20QJzt5MpkgVVii
         pVVSFY5Ug3QmfrDsrddn+i/kq8v6zmdC2ZaaYTpPny0EjdTLO9TdUhoZvtVfqxHOlZqD
         9hQ7j+UHpGsz+8NcwYzacurRo6yZ8IUHNjqjbTpD+hzHU+kcSYZovliQMgnu/7soN24g
         r2VnoOikelmkMyfTtbeSq0iH5Wxpqd41WljDHOObeyEGInsfKIlFdhgX/QqaealHQT3c
         w3eudun3plySO6l3iYhSnD4ugBIlFVob+/G85drXqltXt/KM7MAZwnOvkiuabQ9lTOT9
         jFFQ==
X-Forwarded-Encrypted: i=1; AL+hErGPlz9FZStoZ+ux6xfliE406XNGstobqhjqN8tT4K8TMPNHGtKL/HrLttgL9fOXqYrFi1Q6jczuccqOGd8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsVNkVQQgoYwXqZQywTR1BHfU9f2kM0XX+5hNfCUjwzeAbpJ4s
	BHWcTpMVIp5Q0x3Bi2wg4GHlIT2Bmza7WSMCfwsEJZY1iZ6k3mA85WrG
X-Gm-Gg: AZFdTZcDVFfxmRo9MKCL7LMaBhSHFZ4ZQZbOSYvxeb0LRIjvFBuL1vMmF5pfrcn0rbu
	Uh3TWcEyv/gQ8veuFs7uXWjO/mkikmtSkNT/rNn6OS0GKmaKJc7o8HP9A/L36itQRd+iYGHp8C9
	zARaOwsouOfnHiFolMeW32kYh7NIbmb0wQnAtotiIgFQrm7TDIlNLIfAaZ3TLbN1C65UrXelgXr
	lVhzy12pmbR5TbqYqDvkl2pEVRfg6z/QUcf0OXEcsBCe9nlHqcxEgzvbuYAR5gx5VWd59pBCAIF
	ydVps139ey1HCK2vtNWl0PoC67lrfi1MAIfBdZJH0hEkPQmdVWrObaG4vtACeoMwKxcicvqA+di
	bjvoQZj0Z8/mdShuF/a0jWat/AMZFv2HsFcPnXJ0h4z5lgKAZixKwG2ZxLjjaEO5p3SK4PfqNQv
	FNVVENmicGu0xYP+eCt1ulWEVe+FXoHqO71N2/qQZNl1+hBAOILouYDhnCi2Sa+7v0lPdQULk4C
	V12wYd9PDafCP0VGdgMk2TKtjNK75f9vaHm8jcYNNqSVGyDI1CVdoT3q+45FREHHDAhB8z1Lzpc
	NjWLwlF/aTEh7MGL8PNzL+JTM6aew9hVCTaHWOgn9TzS5EYtSYyjjtWYsGp4gwBH/ulnyVMiouG
	cG2u6GHaTSzaaE5j++/OQAdIaouUD3eEcTiNYC+8QLQ==
X-Received: by 2002:a05:690c:389:b0:8b4:c71b:e4fe with SMTP id 00721157ae682-8b7726fa6c2mr26494447b3.29.1797258238527;
        Mon, 14 Dec 2026 06:23:58 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b83c4d3sm25457207b3.28.2026.12.14.06.23.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:23:57 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH v3 0/2] drm/amdgpu: devcoredump and reset fixes
Date: Mon, 14 Dec 2026 09:23:56 -0500
Message-Id: <20261214-amdgpu-devcoredump-fixes-v3-0-27bdb51dc5af@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32OQQ6CMBBFr0K6ttoOAuLKexgXpR2giS2khQZDu
 LsFY8JGN5P8/Lz3ZyYenUZPrslMHAbtdWdjSA8Jka2wDVKtYibAIOecX6gwqulHqjDIzqEaTU9
 rPaGnLK1ZegYlmQAS8d7hVkT6/oi5Eh5p5YSV7SqMnpNy5uuzOA0r1Wo/dO61/RP4yn6m4/k9H
 ThlNCvrHEBAWeTlrTFCP4+yM2SdDrATcfZHBFHEUWUyRVRFXu1Fy7K8AdQdJ/4vAQAA
X-Change-ID: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Jack Xiao <Jack.Xiao@amd.com>, Hawking Zhang <Hawking.Zhang@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Gregoire Pean <gpean@netflix.com>, Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3264; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=YmQo8E30hFwktFBj2Jj/jeo68r/WKBr7wnaMc8nwjnY=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLLlf/95w1zcU77pwGwZi6MhpxYfXOvTsDVw+Z/5LHtuX
 +i9cWtZcsdHFgYxLoaZYooscesVWWa17Vjqc1r6F8wcViaQIdIiDQxAwMLAl5uYV2qkY6Rnqm2o
 Zwhk6BjFQ+T0GDQyi4tLU4t00wqKHPLySxJLMvPzivXyC1LzCtIL9NIy00oyMvKLilOBRujlpZa
 Yujq6GRkamFg6Wpg5WTiamjg7Oxk6uTk6Ors6GVmamxg4WzqauFqaM3BxCsBcUxfIyDDn8ZHHXx
 nYPjhdOacoc87ARLVHzeJTkNlxI31zTt05+qIM/3O3LJh578E/A96On1PcdeZUv//L9Vi88/GdC
 UEzIp7MX84IAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Two small fixes found while working on the amdgpu devcoredump.

Patch 1 fixes reading the IB contents into the devcoredump: a NULL
dereference for PRT mappings and purged BOs, a wrong offset for
mappings that don't start at the beginning of their BO, no bounds
check of the IB against its mapping, clobbering abo->kmap, dumping
uninitialized memory for an IB address that isn't dword aligned,
reading VRAM of another device in an XGMI hive through the wrong
device, and mapping placements with no CPU view or that are registers.

Patch 2 skips the MES legacy queue unmap during a GPU reset, as the
KIQ path already does, so a hung MES doesn't add about 2.1 seconds per
queue to recovery.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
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
To: Jack Xiao <Jack.Xiao@amd.com>
To: Hawking Zhang <Hawking.Zhang@amd.com>
Cc: amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org

---
Matt Turner (2):
      drm/amdgpu: fix IB content read in the devcoredump
      drm/amdgpu: don't unmap legacy queues through MES during reset

 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 102 +++++++++++++++++------
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c          |   8 ++
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c           |  12 ++-
 3 files changed, 96 insertions(+), 26 deletions(-)
---
base-commit: a69db917063c539fa09325ea22f3ff7b0626b478
change-id: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2

Best regards,
--  
Matt Turner <mattst88@gmail.com>

