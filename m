Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970857;
	b=ngiiCvVjBQbHoF31cJj104C3HA6tVxYKKd7AuEZd2U8E6EhWmRpS/qA1siFFieTlbUpL
	 btjILe9+b1HwBIYMK3lsKSw2Uke9pZfUK+tyKVY4KJCYNEH6bEah5qRXLU/qyQd7jW/dn
	 UtSEr21gc/eFVD52JqRpBpYAopoVZxI/lQglE+UIjblEB209dqzEua58yezRTFaoD2a+0
	 zYtMH+XcwHstOqZxDMduNObzJBj5MQGSPuitBaZ2zQhxo8a2272DmgLPg6jdcBCHC5NEt
	 stQpL56da4cnWrDSfRdS3JfI9kHp8jWHItMmmDmDO0a4U8kOcaFKRGGeeEBjMwk37/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5xXtEyGP2HSAihFxbHVyFG5Yzvx6Qk2pn9qJOKyQeO8=;
	b=mzLNfl8AjGFOVZHAoyPjLVxYL0nfzrbLnXYWPGJ2cn9Zuzr36FwsxZdP2NQh1Q7jTHe1
	 jiu0fOpJrn8SgCKah2zybHhm+wqIV5+q0ekDgK7rx1ks8fc5uHl2ira+Clswf6RdT4/Lf
	 naZbtDrfWAAH/VJ+dFKb/EafT/m/gZ4HxDDiMwTDmoWB61FknL/RVN9gK3VMHK/eFyaxh
	 iD7u0mdG5jyRdTVl+kvafpiAOsCM8H27z5BpT4uYX4AZF6OsmrY21fOkSUP59nV60ZRxs
	 qH21E6EOAD0maNYEvKRbAa5Q45H6Z13dXPlnUjKaPGRrS1r0GOVtrXOB0PIuyO2gCYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NzURIBRl;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B183E606A6A1
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B183E606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NzURIBRl
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b8e3244f6cso12052437b3.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970856; x=1798575656; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5xXtEyGP2HSAihFxbHVyFG5Yzvx6Qk2pn9qJOKyQeO8=;
        b=NzURIBRliCQxHdMl8gIGXs4g9holS/t99nO7HFOoiOxR5gKXVsXXo0j1MbmBPE7P9d
         Ji3gcD8IFerU0N6JVSsMkc6RUuVHfYJbmWCRtAPaRvZjIYojYvYGQXoR8N+Zpzoc+ppk
         sr/B55FSqbDef9qH59nN9wuLtJfdjpiD/0FblEkexM1kY/XYCB2PJjrq3JqivCx9FSV+
         w6nA+QOR3AAMl23pUx0TBHgdv0j1oiiaYUpaIdfEDklPuRn4WXIAoCCHPiZhvRq7dEEy
         0gA5/ChNfAVcPXcDzwOmmArCZ4A8LF/iFyxPQKoURY7b3A7uWFrINjeAoZ82ZcFVnBN8
         JrKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970856; x=1798575656;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5xXtEyGP2HSAihFxbHVyFG5Yzvx6Qk2pn9qJOKyQeO8=;
        b=KpVoup8NzvMd1J7PcI/LWbdtIfnxr5gczxXqTnENaLzikEj8Rb4u/WUu+glhzpZ+hC
         qDvh7kfLWhsPCsQpZ0iBExbhL3KOL3zOLHH8GvQGLw3v4YqE5zlSCPvpHuj0FdVLyRrf
         taJGzeonQyHbdhFwI6HNxEB1pHCy9BTL2w1mR/DdYMTE3V7+D5VZQ0/RCX+Tpy7J+Sub
         dvBJGwD+oXg9uUbXwfQkX3c7YY8k0iVKkzhnF+qKX98MDnByJArfZq57H8ibRnwoTfNL
         3RXO+ZJbJqxV650SNwYiQTdqYR1MSIfV6tVGl8h6uSpK/eMpkMVd6WLc7aZm7xXAdFTI
         KJWQ==
X-Forwarded-Encrypted: i=1; AL+hErEWonXe5oyCJE/dZ39Wa/jNShM58q7qJlOcRmRV0rNfTPyY9HAZhge61onq3JauG3GfNpRiW6qdfXplgkE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHy8PSTJUOO6z2iZHa53YAOVZf1+1b24r+LtG8+TmFA6Tbg8Wc/
	I/sTLugfAbXVPO4sbEeV8l9Dn5Ug+N2iIjxax63oTK3RbIXJEnk9SS+o
X-Gm-Gg: AZFdTZddbVZL8dMiWub8U473rOrAtWz1+D04zRUTfhOjWObaNl1aGoZMPksxesieZEg
	pnRMGWvYgBLcS2/mQNGzHYcZXLjomEYRCF+kCHMEpLfDmTsjK2ssmkDduMfAIVgqh09cXHUZxvR
	WkzBI93EJZ2U9I1TajGu7KACBME2fYWS3xZTPg2J8C9rjp6wOcM3HyfMGuWdJ9+LIO0CSCLvjLb
	DtbOC19OGcxivkbZq0Uc9OjVCDdm8TIxXAvYIy/bp6YwJmOyDcty8u7/3jxRsOIbMwsi//78Oqx
	WaKLpdmbP1UPaeMp39cUl6+w4yThw2VY2Pgs8PcCD80RyPtG4ZEqC3igTZe+XJh3HQo1X1uEwcf
	8wHkHdseChSLLfiYzL9l/GkCKgLWCAvWAIGHsIw6TpeP8DEdjFhqp3dbXoqZgXJGF0oXp1mHcc4
	f/fwii7mkbTIKB6YlFhQvtUaKyU00Thy8GWLHbNPHUSPfyL4s6dSDqZT6yuJgIp2IgJbEuF5HDs
	deqLo7ZN9sB+O3ShIPENEi9kEtaS00eBLE7Tnk3qsEWjOsC86CRScwotBE69Lf+PcNLQlgJy1B5
	y63LnH4bKlSQwiRxtLIvuLIgmadiBAG+aDy+8+r/1Y7XIh09MgwFJ2VysSgdc+2tomEcx+fhzyi
	m4bW2o7acPcRQB//VXBUU1tRBjGvi9O8akfXYEbF5DopdzA6bgQMQaCx5qCj7tp8=
X-Received: by 2002:a05:690c:388:b0:8b3:4122:f464 with SMTP id 00721157ae682-8b91936fc31mr12125627b3.55.1797970855705;
        Tue, 22 Dec 2026 12:20:55 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ef411csm52632487b3.35.2026.12.22.12.20.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:54 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:53 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:46 -0500
Subject: [PATCH 5/6] drm/radeon: keep the rv770 GART enabled during a GPU
 reset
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
Message-Id: <20261222-b4-radeon-reset-v1-5-7ad648958880@gmail.com>
References: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
In-Reply-To: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=8059; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=YDu9ynmGNn2MeCF23O3HW4zs0Q7dfd/DK09ykyTMzoY=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bs9eJrn1hMSPp0ndAYZTLnVIPLrheojRNUnjYwnX1
 S9zuGofdUxkYRDjYrAUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDx4iBi1MApnrSakaGC0l3TE0PCf0O2dC2+p3RvI31fit7Mud0uypdXT/v0VFueYb/SS6qO5M
 uNe4Qrr7T4bJtRe4mHlWhN7oT7JSrcku1XI4yAQA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

radeon_gpu_reset() calls rv770_suspend(), which disables the GART,
before radeon_asic_reset() soft-resets the hung engines. With the GART
disabled, the MC sends GTT addresses to the bus untranslated. If an
engine is still fetching from GTT at that point, its requests go out
with raw GTT addresses as DMA addresses, which no IOMMU mapping covers.

On an HP C8000 (PA-RISC) with an RV730 (AGP, in PCIe mode, behind the
Pluto IOC), this was an HPMC twice during piglit runs, after GPU
lockups. The IOC logged an error on the GPU's rope with the raw GTT
address as the target:

  ERROR_STATUS        0x0000000000314000
  TARGET_ID           0x000000004012eb80
  ROPE4_ERROR         0x0000000000000240
  ROPE4_REQ_ERR_LOG   0x800000004012eb8c

In later boots, radeon_sa_info put the IB pool at GTT
0x40122000-0x40222000, which contains 0x4012eb80, and the GART mapped
that page to IOVA 0x4860c000, not to 0x4012e000. The HPMC itself was
reported at the next MMIO read through the rope, which happened to be
r600_disable_interrupts() from another task's r600_irq_set().

Removing r700_cp_stop() from rv770_suspend(), so that the CP kept
polling a GTT buffer with WAIT_REG_MEM while the GART was disabled,
reproduced the HPMC, with the same ERROR_STATUS and ROPE4_ERROR and the
buffer's GTT address as the target. With this change, the same test
resets and resumes, and the IB tests on the GFX and DMA rings pass.
Which engine was still fetching from GTT in the two HPMCs during piglit
runs is not known.

Keep the GART enabled, and its table pinned, from radeon_suspend() to
radeon_resume() in radeon_gpu_reset(). The soft reset halts the CP and,
with "drm/radeon: always soft reset GFX when resetting an r600-r700 GPU"
applied, resets GFX and every engine that is reported hung.
rv770_startup() programs the GART registers again.

Freeing a BO does not take exclusive_lock, so radeon_gart_unbind() can
run while rv515_mc_stop() has CPU access to VRAM blocked. As before, it
must not touch the table then, so clear gart.ptr in rv770_suspend(). On
resume, rewrite every entry, which covers the updates skipped meanwhile
and any damage the reset did to VRAM. radeon_gart_table_vram_pin()
already does this; move that code to radeon_gart_restore_table().
radeon_gart_bind() and radeon_gart_unbind() still test gart.ptr without
a lock, so one that is already past the test can race with the reset, as
before.

rdev->in_reset does not cover this window, as it is set only after the
ASIC has been resumed, so add rdev->asic_resetting.

r600_suspend() and evergreen_suspend() disable the GART in the same
order. They are left alone here because I cannot test them.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/radeon.h        |  3 +++
 drivers/gpu/drm/radeon/radeon_device.c |  2 ++
 drivers/gpu/drm/radeon/radeon_gart.c   | 34 +++++++++++++++++++++++-----------
 drivers/gpu/drm/radeon/rv770.c         | 26 ++++++++++++++++++++++----
 4 files changed, 50 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/radeon/radeon.h b/drivers/gpu/drm/radeon/radeon.h
index 527b9d19d730..149b73c8f066 100644
--- a/drivers/gpu/drm/radeon/radeon.h
+++ b/drivers/gpu/drm/radeon/radeon.h
@@ -617,6 +617,7 @@ int radeon_gart_table_ram_alloc(struct radeon_device *rdev);
 void radeon_gart_table_ram_free(struct radeon_device *rdev);
 int radeon_gart_table_vram_alloc(struct radeon_device *rdev);
 void radeon_gart_table_vram_free(struct radeon_device *rdev);
+void radeon_gart_restore_table(struct radeon_device *rdev);
 int radeon_gart_table_vram_pin(struct radeon_device *rdev);
 void radeon_gart_table_vram_unpin(struct radeon_device *rdev);
 int radeon_gart_init(struct radeon_device *rdev);
@@ -2383,6 +2384,8 @@ struct radeon_device {
 	bool				accel_working;
 	bool				fastfb_working; /* IGP feature*/
 	bool				needs_reset, in_reset;
+	/* radeon_gpu_reset() is suspending, resetting and resuming the ASIC */
+	bool				asic_resetting;
 	struct radeon_surface_reg surface_regs[RADEON_GEM_MAX_SURFACES];
 	const struct firmware *me_fw;	/* all family ME firmware */
 	const struct firmware *pfp_fw;	/* r6/700 PFP firmware */
diff --git a/drivers/gpu/drm/radeon/radeon_device.c b/drivers/gpu/drm/radeon/radeon_device.c
index 3bc90a29f696..a0b246e22965 100644
--- a/drivers/gpu/drm/radeon/radeon_device.c
+++ b/drivers/gpu/drm/radeon/radeon_device.c
@@ -1771,6 +1771,7 @@ static int radeon_gpu_reset_once(struct radeon_device *rdev, bool save_rings)
 	atomic_inc(&rdev->gpu_reset_counter);
 
 	radeon_save_bios_scratch_regs(rdev);
+	rdev->asic_resetting = true;
 	radeon_suspend(rdev);
 	radeon_hpd_fini(rdev);
 
@@ -1792,6 +1793,7 @@ static int radeon_gpu_reset_once(struct radeon_device *rdev, bool save_rings)
 		dev_info(rdev->dev, "GPU reset succeeded, trying to resume\n");
 		radeon_resume(rdev);
 	}
+	rdev->asic_resetting = false;
 
 	radeon_restore_bios_scratch_regs(rdev);
 
diff --git a/drivers/gpu/drm/radeon/radeon_gart.c b/drivers/gpu/drm/radeon/radeon_gart.c
index acd89a20f272..f808d7450cff 100644
--- a/drivers/gpu/drm/radeon/radeon_gart.c
+++ b/drivers/gpu/drm/radeon/radeon_gart.c
@@ -139,6 +139,24 @@ int radeon_gart_table_vram_alloc(struct radeon_device *rdev)
 	return 0;
 }
 
+/**
+ * radeon_gart_restore_table - rewrite every gart page table entry
+ *
+ * @rdev: radeon_device pointer
+ *
+ * Rewrite the gart page table from the driver's copy of its entries and
+ * flush the gart TLB. The table must be mapped.
+ */
+void radeon_gart_restore_table(struct radeon_device *rdev)
+{
+	int i;
+
+	for (i = 0; i < rdev->gart.num_gpu_pages; i++)
+		radeon_gart_set_page(rdev, i, rdev->gart.pages_entry[i]);
+	mb();
+	radeon_gart_tlb_flush(rdev);
+}
+
 /**
  * radeon_gart_table_vram_pin - pin gart page table in vram
  *
@@ -169,17 +187,11 @@ int radeon_gart_table_vram_pin(struct radeon_device *rdev)
 	radeon_bo_unreserve(rdev->gart.robj);
 	rdev->gart.table_addr = gpu_addr;
 
-	if (!r) {
-		int i;
-
-		/* We might have dropped some GART table updates while it wasn't
-		 * mapped, restore all entries
-		 */
-		for (i = 0; i < rdev->gart.num_gpu_pages; i++)
-			radeon_gart_set_page(rdev, i, rdev->gart.pages_entry[i]);
-		mb();
-		radeon_gart_tlb_flush(rdev);
-	}
+	/* We might have dropped some GART table updates while it wasn't
+	 * mapped, restore all entries
+	 */
+	if (!r)
+		radeon_gart_restore_table(rdev);
 
 	return r;
 }
diff --git a/drivers/gpu/drm/radeon/rv770.c b/drivers/gpu/drm/radeon/rv770.c
index 7d4b0bf59109..e2c7c5750f76 100644
--- a/drivers/gpu/drm/radeon/rv770.c
+++ b/drivers/gpu/drm/radeon/rv770.c
@@ -900,9 +900,15 @@ static int rv770_pcie_gart_enable(struct radeon_device *rdev)
 		dev_err(rdev->dev, "No VRAM object for PCIE GART.\n");
 		return -EINVAL;
 	}
-	r = radeon_gart_table_vram_pin(rdev);
-	if (r)
-		return r;
+	if (rdev->gart.robj->kptr) {
+		/* rv770_suspend() left the table pinned and mapped */
+		rdev->gart.ptr = rdev->gart.robj->kptr;
+		radeon_gart_restore_table(rdev);
+	} else {
+		r = radeon_gart_table_vram_pin(rdev);
+		if (r)
+			return r;
+	}
 	/* Setup L2 cache */
 	WREG32(VM_L2_CNTL, ENABLE_L2_CACHE | ENABLE_L2_FRAGMENT_PROCESSING |
 				ENABLE_L2_PTE_CACHE_LRU_UPDATE_BY_WRITE |
@@ -1891,7 +1897,19 @@ int rv770_suspend(struct radeon_device *rdev)
 	r600_dma_stop(rdev);
 	r600_irq_suspend(rdev);
 	radeon_wb_disable(rdev);
-	rv770_pcie_gart_disable(rdev);
+	/*
+	 * During a GPU reset an engine may still be fetching from GTT here,
+	 * and with the GART off those fetches reach the bus untranslated.
+	 * Resume reprograms the GART.
+	 *
+	 * The reset also blocks CPU access to VRAM, so clear gart.ptr to keep
+	 * radeon_gart_bind() and radeon_gart_unbind() away from the table.
+	 * Resume writes the entries they skipped.
+	 */
+	if (rdev->asic_resetting)
+		rdev->gart.ptr = NULL;
+	else
+		rv770_pcie_gart_disable(rdev);
 
 	return 0;
 }

-- 
2.56.1

