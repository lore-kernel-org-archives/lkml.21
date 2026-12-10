Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919222;
	b=1YUTX4H+d+UXXMIiNrrpZXmFMg3bCoDMTtLG/InYlOQfxzFDEt3RYzk0E/O7i4eel72w
	 pwuGWVgP4p51DrwXv9lzyzp/1s4Gxiwb8VpssMyGSgp+h017J20oWawPZUV4O/DzcAEi7
	 SIguE2SZCwbPFSg34GbJXDDae3EmbBq3IGEKlEGhKzbphClJOUHa3e81gc/s8hOtPMx7B
	 u79YPdIVvWGHV9hhF+eikV5VeQV08gJczXJDKjKS+68p0Z59UJO9yEBKopEGnpvoAEOw/
	 y2OHtDB7//d1HwH0Sq1ig38ObOfNBTQh0vcTv25Fjo+vcfqYLHYpbd34LGmRAgjnY1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=U6pbW1KJje92lr/kXI+nEKBmwZCjPaFzKMzlJW1T9jo=;
	b=ra5SA7Zo3k1blowdikjONyKOjVlJJYdaMdVrRhinhnA3DgpL5u87LF8SeKOdFYVe60B4
	 7YXDk8Scuk+hEHwPIq8w1XpvlnYBs3LNnMYRCIN0rYG4HKeKPrHVW6l7ttfQXjZawt/RS
	 q1YwYWPr/ATuixpohKOLO1zfUKc0Bsp3DyPLeoYxDuEg/1S9UyIrf/Dz+qKyETDhQaX+t
	 9B9+0haSsy2RCH1tm8SZGC2ry6LLMe90KTipjwFY5ys1rE7hwCdS+eJFMAQU/zgwvqot6
	 yFsiMoh7ZU4oqF+1RC4cT9SYRWdPSTWWLseoNB9s/ZITXR36oTRZcy92qHGPVsNwDVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pxl945hL;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE86606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:13:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCE86606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pxl945hL
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b10d24345dso20334897b3.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:13:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796919221; x=1797524021; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=U6pbW1KJje92lr/kXI+nEKBmwZCjPaFzKMzlJW1T9jo=;
        b=Pxl945hLlRf2IcqfPgWCMbyPxzW/ZsS+Iu+ZdjmxBCqFsgGeuL3UxFTYpi1ptq6e/t
         EEjxyFvf1CCuHSv0tVSYcyyfIlSWsYbMpCWrYfVq+QjjxuQeO1eODeU+7VSGfJulwTiE
         yXhJG9Lu7GhZA4fbCzYznGRf+u5ZyRwOqt0qaoy+Nc7km5Ys4MzlTV5ORs0yq1G+A/7U
         yONCQLZm7LMS5e0ORmpQOqCCOO7DUBXvwPkouTs+TlHt4ooObAGl3Yz+1S7YvrSxYj9O
         hhoxtDbrkSpPbJS0zsn2m6HEkyuSd3aq40X94pE9TGqH563JazHEx8R09JueGcIH6Xdy
         qKfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919221; x=1797524021;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U6pbW1KJje92lr/kXI+nEKBmwZCjPaFzKMzlJW1T9jo=;
        b=fQJbO5aD14PEzvuovUmisEkB/Cix/xR80I7njeLasPiGJ1t6IXfTvIf28yUfn5/jLW
         HsR9vaLIHCaC0lZ0AhfzP3WsXlt7l9VARJ1hEIAJLjjFxsCud0moordKiTDaHnX+vpIN
         znVSZD9bUz4RdoshGup+q+QVJWGNz1eVk7f5NfyVr9Lx1Sqb/Y2OSBBbElimIWD+MbEd
         //EkEn5pUv32Yl6+kSwqStbNpCUFWYgRc9JbyhHtNh6iKNay5bMvs6+pGRwYD4f27HtG
         N7KeMpP8MtbQNXaUu4Xj1DLs83P/re2clNcU/DSEb1s6QhM+Z2cpKmCmcMweYY5C8Dws
         zHaA==
X-Forwarded-Encrypted: i=1; AL+hErEGeKkw9v+SiHN6LgKvDveagWNWdVg0SOcmbowr2U/fB4NSeSsp8rkHfsXnFhU5BvABXzuE6vY770lus0I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8JDNzVBOdQmqoXhDB9+TStOtThCifmZyXw8o0NJuonqf+vo1r1
	8XoHwaISQ77eTDWRIOcHdbycs+G8C5V72B2rQ56c41tK+fpm5SQ5kNb3
X-Gm-Gg: AZFdTZe4URvZUKsBoLwcTbj7FRPPAAQwLv0xrnAuHheKhDmfoKPXZI9SNJkCPzjVYqG
	EIitFPlTYeja4PKzuaTvmsiACAljdbxVx4zansZsHHUpGerxz5Z6WYOWxmrzskylJtfRNHR5CR4
	kARR8wXAwPlaExEN4QRq7tBq34+ZQh+5FAdvd0zpedpGlJ4SErAF+MV+T2RFS27j7BC0RIddBHq
	lAQSyXYvdUyrIcqW4u9t6ASv17ax5xv6dJaNdQX5KGWLB4vpYS+pxrTZ8BCV8AfKix1whCem7f/
	8gcFEYqj+jtgiXNdmuPVAeapWmkVx4BObGi+o5RpJUTbeHBfGrOOIfAAfGOFnLvXag1veAlFsB2
	kqG2Vk+JXwHgN7EWrNIFPo3uDdnSnt7ZM4Gw2lIDNcQ+5p75fWGr0tYJAS9kqKwlRXnThQcvc4O
	6Vvxhcz23UTBk7yjNBDYwDzD4gi7P4JnQaJ3qV4nz3J4kff5tziguzzGDLs4b0yQ+j3a/Yyd0bJ
	rF0WUIR470ABL25FtotFi4JuJrc73QwH5JSz3TiWTWR9E4ppe4vwUEoYczx04D4r1St/RuuNceV
	EFgvi8gfSMoZu2aFza3fVjMePW2Xa6jbkr/88GvGYJihTsqzwOsXC4k0xGwFJvnBcc5czirEm0j
	ZifHS2TRGzmFiwBC73+RL3y5oQ0RqRulYcBVEixNCJg==
X-Received: by 2002:a05:690c:e682:20b0:8b3:22e5:f539 with SMTP id 00721157ae682-8b735abf396mr22543187b3.40.1796919220739;
        Thu, 10 Dec 2026 08:13:40 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7364e9da9sm26389037b3.2.2026.12.10.08.13.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:13:39 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH v2 0/2] drm/amdgpu: devcoredump and reset fixes
Date: Thu, 10 Dec 2026 11:13:38 -0500
Message-Id: <20261210-amdgpu-devcoredump-fixes-v2-0-1ed5c3eed76b@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOQQ6CMBBFr0K6drQdFMWV9zAsSjtAE0tJCw2Gc
 HcLxqWbSV5+3v+zsEDeUGD3bGGeognG9QnwkDHVyb4lMDoxQ46FEOIG0up2mEBTVM6TnuwAjZk
 pAM8bnp9RKy6RJX3wtAfJflaJaxkIai971W2Fqeekvf319TSPm9WZMDr/3v+JYnO/0+n8n44CO
 FzKpkCUWF6L8tFaaV5H5Syr1nX9ANpxIX7mAAAA
X-Change-ID: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Gregoire Pean <gpean@netflix.com>, Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1932; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=cOGzbCN+807Rw3H/uNTqk+Xn+zVVzmXa/c5Bqcsubl8=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKlzm/yaRY9YPvs/BeH5XGGKXtF3i75xKD7YZ06s9RzL
 gXt3aeaOj6yMIhxMcwUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDxygeIqfHoJFZXFyaWqSbVlDkkJdfkliSmZ9XrJdfkJpXkF6gl5aZVpKRkV9UnAo0Qi8vtcT
 U1dHNyNDAxNLRwszJwtHUxNnZydDJzdHR2dXJyNLcxMDZ0tHE1dKcgYtTAOYaBlFGhlv+FSmT4v
 bnBO+XWPD29eyAepFXnHdLuU7Kla6o/cvX94iRYZ+KyUT399wvpxu/rt2/svTEtsRwd2ETj3JXl
 qQMC8YtrAA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Two small fixes found while working on the amdgpu devcoredump.

Patch 1 fixes reading the IB contents into the devcoredump: a NULL
dereference for PRT mappings and purged BOs, a wrong offset for
mappings that don't start at the beginning of their BO, no bounds
check of the IB against its mapping, clobbering abo->kmap, and dumping
uninitialized memory for an IB address that isn't dword aligned.

Patch 2 skips the MES legacy queue unmap during a GPU reset, as the
KIQ path already does, so a hung MES doesn't add about 2.1 seconds per
queue to recovery.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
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

---
Matt Turner (2):
      drm/amdgpu: fix IB content read in the devcoredump
      drm/amdgpu: don't unmap legacy queues through MES during reset

 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 79 +++++++++++++++++-------
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c          |  8 +++
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c           | 12 +++-
 3 files changed, 75 insertions(+), 24 deletions(-)
---
base-commit: a69db917063c539fa09325ea22f3ff7b0626b478
change-id: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2

Best regards,
--  
Matt Turner <mattst88@gmail.com>

