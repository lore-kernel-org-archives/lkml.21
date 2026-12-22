Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970817;
	b=0ZkRhshwNu3VN9Yxyl9MmQkNpUT7JzEZWY4mxeTuttpKCRWJBNDq9O7B9/VQsOGKaMFD
	 Fi/5gD2an1RFbjmAJDXLVTTq/iFNkizLxQDygt9PUJjtJiCKxcf8ElG+0C2ou6ngNTUWo
	 XQpGAlOCRF3q5OcaRe3jLVKiBRlGDOCkJFHPu90LYhGN9cUsNuJgy9Idh54i4dLEjtut6
	 StMIRq/ut22l1yU6Uj1mvsnxG3/DkS+T9wD8KnY9wss8sr8t3gomJDgDPMm45h0JAtGtI
	 eIrxGYCIdokIALWSX0kVgCi4LtXlXMmFz8rdjP3mnZVmHrDmJSvQVOmBEEm7fMiOepA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=dsbUoXT4/VZofOycNbryrPndF1/BBwjIQQmsTIJppNk=;
	b=drGIr7FDybKxXSQN9zJpQH+Dak6d5LnueAxHjPkXQfnrBznb4rMuRcYmifpCCaFs0VOr
	 mjRd6mDgH084US65Ih0/f7xzQWQHx6IT0pJ/2gvv0KxCNOJxoNyh6GDtIICRxq7WLQ6G5
	 W2/1vEQlbK/2MEhksk7qoffjs+c1MWu8/uWqugmw5hwUChosJEJouBKmpZdB5XdRIgPYx
	 iYaKxebjx1WIjMleIwP8O/6bFzzCNNAQZbUDL94TZdqxFEMk4KGJ4AwDbxFcRVOS16v4R
	 eGF9qh3jE/Ld5c0Cvh80UPVy9DXBtHzdHrUEaD1BRmIbsP4Ry7P9IkdIYqQBDF0lDnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RjErotIB;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1593B606A680
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1593B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RjErotIB
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b91ed58f1fso6895757b3.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:20:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970816; x=1798575616; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dsbUoXT4/VZofOycNbryrPndF1/BBwjIQQmsTIJppNk=;
        b=RjErotIBk2ApD/A6mjkp4HHpfaT9jLMBUC+FEE9ZzEC+ez9VXIl5KK5ONOTnn1mQUv
         2dNgh14yKO5MwgQ/O2C4tFyyUPb2f+pg8XbWp+4FX/ms9XcHHt9wKf8tEQ82O1Wzmuf5
         zTCq+DUk93Ti1DKe8rJw9coTAsiGrZ0uO2PgkwxqmPoBN3Bxh0OF/F0Y1qMeWjx8pzk6
         Eqvy9cNDZ2iNuf5deo82xvHkv8E/EWRYq0KPH8pi1QJxet63MYd5dVFyWa4YpL2EpDnw
         JdoW5JkyMbk6n7nz22n+aK206MsbYKJdYqSnE3u845w/rfmoXjLs3KeT9/GmEXPhLIfj
         qCJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970816; x=1798575616;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dsbUoXT4/VZofOycNbryrPndF1/BBwjIQQmsTIJppNk=;
        b=PeEBiPQxNQJQP4UzHTW5YuGo9pX4+m0pMOmLKfQ8013w9H4ohREIbCBk2oWlLpZnKi
         jcC40b97yL6ayps/j4alvdGHFnsQMSNpkx16ILVbYs4jFxx1414JuoPIxWoUG7foWCuB
         6a53uvr8FEmY6HWFyDNdfKrgfb8LfgDOeLARPNaIzsOpQvtj20DRE2hYRDHaNnEiGDtr
         hLaiPLpKERDG1/bhBEr8Gs2AVh6zZls1WBMbWRDUiTq4E0Wp/QTWvnSeCKbDdw4PxqS1
         wWZ7wqMwRnNz0bSX4yUG+8d+TT+MzaGXDKa43QANTv1tl6oaauJ0EKr1WPlD/UEPAApJ
         qjHg==
X-Forwarded-Encrypted: i=1; AL+hErHWv3vNieb4YvpVHmzkmBFRlevFQ3PTMdR08Ym/eUZj5U6WZ8g8R7yZrjuvmhYxvTAIUX5t8xhodykyClQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtRt8SEJxLV5/hsSmm3nsrFCNidBRmLfZmyUQo0yw3CE5SgPAG
	/2I6dfrUvwMUMgqaWe4x1fK0LB7FRg8iQNO7SHpfkf9Ro6gMrACDa3Cy
X-Gm-Gg: AZFdTZcpHEktqdAjhTeYH32SgyEWEQpHCkrVai7N5YByeNMbfJaXH05DHAbh5n4N4h4
	iEDki0P/GkXU2FhgN0Y38LH+BhoP8AuRR1x2TRjPywZfXXR4TGEJOWmoLyHBqSZYo4b/UATElnY
	9SmGjxjO0LMvs74hJiK7ncFc7fc4chwr6o0G5ag8H38jTCbnL625dZsCStA3Fm7CheQxbrBT+FN
	Ubb9/cddz7GWlgE5AoJVkNsboMRo8k8ti3ObfbNdma8FxS4Ut1MidIiHPzE33wYHkHPx9QotYe/
	zjO+j6e+JKRYezGltEKU9Kcg6WkGIlnuFodEcJgjaYMBoIrKKoC7JfEd3MnhnQ9B/lALP4Lxi/x
	IMOKwCN0u2UeM36f2Q9yiDMDGmT8A9jU/Idz1P/ICPWPq4cDWPIxGr0yGI6QPjx5s2pcV3HlFnS
	cPvAImx39nT6atx2ru2aD/1aih5KLEH5NqEv9k1YA6kGnX6Fa6nJMuZHDcZ7SS8pHUkyRYIxZOX
	DvC+Ht3FvuYpeZLVl66iLAG93POp0Ayi9pf6H7TSRAfVnmkgJmXvp1VEw+lY+XT9PoINiQ7VubA
	R4soluc0gX41yE2B0BH0+MMSHJqTOdDDeAKjQqzt1dBWIcYZHfaTsmjZdI5u4FqdQlFFd+1fhBr
	pUPKkoQXH3CIu1mbYtsw0HeH7pWU04zYM9AZAZni+D/PB/53wKx3/x0TbQCEObbo=
X-Received: by 2002:a05:690e:11c3:b0:67d:bbf9:11f9 with SMTP id 956f58d0204a3-6820eb5ecfcmr1223812d50.41.1797970816116;
        Tue, 22 Dec 2026 12:20:16 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d941910esm4545881d50.2.2026.12.22.12.20.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:15 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:14 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:12 -0500
Subject: [PATCH 1/5] drm/radeon: use the PCI bus address of BAR 0 as the
 VRAM base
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
Message-Id: <20261222-b4-radeon-fixes-v1-1-874970a1e56d@gmail.com>
References: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
In-Reply-To: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dave Airlie <airlied@redhat.com>, Wu Hoi Pok <wuhoipok@gmail.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2732; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=ojKf6aVMXKXylIxvyVWWf45DB9HH1FS8DiVUItDs4S8=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1btfs8lzPedaiYlK4+LEp99QUpFd/0tyulbrMIbzj1
 amH1pGzOiayMIhxMViKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChY8TAxSkAU325g+F/0LGUlGsbNGruRYtOdDt69OYErnK5bSsP/3mhstBoRwBPEiPDjbaPh7Z
 PnPryQx2L69vPgazbTP+ZFsjYTHBhbvr7aw07KwA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

r100_mc_init() and r300_mc_init() put VRAM in the GPU's address space
at rdev->mc.aper_base, which is pci_resource_start(), a CPU physical
address, not a PCI bus address. On parisc the two differ: the host
bridge maps 32-bit PCI memory at 0xffffffff00000000 ("F-extension"),
so on a C8000 a Radeon 9100 whose BAR 0 is at bus address 0xa0000000
gets

  radeon 0000:40:02.0: VRAM: 128M 0xFFFFFFFFA0000000 - 0xFFFFFFFFA7FFFFFF
  radeon 0000:40:02.0: GTT: 512M 0xFFFFFFFF80000000 - 0xFFFFFFFF9FFFFFFF

MC_FB_LOCATION and the CP only take the low 32 bits, which hides this
until an address is packed with other fields. r100_copy_blit() builds
its pitch/offset dwords as (pitch << 22) | (offset >> 10), so bits
22-31 of every source and destination dword are set: the pitch field
reads 0xff (16320 bytes) and bits 30-31 select macro- and micro-tiling
(RADEON_DST_TILE_BOTH). radeon test=1 fails on the first buffer with
"Incorrect GTT->VRAM copy 0", and the data comes back interleaved in
16-byte units across 256-byte rows, in both copy directions.

Use pci_bus_address() instead. aper_base remains the CPU address,
which is what the ioremap and fbdev users of it want.

Fixes: d594e46ace22 ("drm/radeon/kms: simplify memory controller setup V2")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Tested with radeon test=1 gartsize=256 on a Radeon 7500 (R100) and a
Radeon 9100 (R200) in a C8000. The r300_mc_init() hunk is build-tested
only.
---
 drivers/gpu/drm/radeon/r100.c | 2 +-
 drivers/gpu/drm/radeon/r300.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/radeon/r100.c b/drivers/gpu/drm/radeon/r100.c
index 533215d6e9cb..7febfe689868 100644
--- a/drivers/gpu/drm/radeon/r100.c
+++ b/drivers/gpu/drm/radeon/r100.c
@@ -2864,7 +2864,7 @@ static void r100_mc_init(struct radeon_device *rdev)
 
 	r100_vram_get_type(rdev);
 	r100_vram_init_sizes(rdev);
-	base = rdev->mc.aper_base;
+	base = pci_bus_address(rdev->pdev, 0);
 	if (rdev->flags & RADEON_IS_IGP)
 		base = (RREG32(RADEON_NB_TOM) & 0xffff) << 16;
 	radeon_vram_location(rdev, &rdev->mc, base);
diff --git a/drivers/gpu/drm/radeon/r300.c b/drivers/gpu/drm/radeon/r300.c
index 60a784769120..c7144f537451 100644
--- a/drivers/gpu/drm/radeon/r300.c
+++ b/drivers/gpu/drm/radeon/r300.c
@@ -488,7 +488,7 @@ void r300_mc_init(struct radeon_device *rdev)
 	default:  rdev->mc.vram_width = 128; break;
 	}
 	r100_vram_init_sizes(rdev);
-	base = rdev->mc.aper_base;
+	base = pci_bus_address(rdev->pdev, 0);
 	if (rdev->flags & RADEON_IS_IGP)
 		base = (RREG32(RADEON_NB_TOM) & 0xffff) << 16;
 	radeon_vram_location(rdev, &rdev->mc, base);

-- 
2.56.1

