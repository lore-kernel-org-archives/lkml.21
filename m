Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363188;
	b=32RVW8/NGcZ3DTl+SEZaDsqBvy0Qkrr45Rz9dFXN02ZKjEJyDvAFejmxTQv2T6kJTpIK
	 p0nLAdA9k6SERkIHFctm3vAnLg0YZdDzfJ3xQhU570fS/aMN4InmXUt+GR7SlIkKpuFxv
	 Nb7MsrW8TY/POfPROPXFV452BGFDSwIaujRM0kh2CtwgY4AKcJb3hwNCj+d36Q2co2HLh
	 VP8m0dMO8/apvgTrCcdNtjSzVejc6dBrvyap1gVfL9hsK1M9Ez1X4tlIWaH8iBU27RumX
	 D4hwC0HnUPM8trlhAW4ceDLUCECFSIs6MX4OYRNUZB0fZbieuGss0J1aW9fjlPHSm0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DgXmSGb87yNAAPaW4sKwKwht6slHif57U36tSoHcDs4=;
	b=WmOEz/GBmjJMI8ETgNFEzd2ZqO9EfMz6wCDcjg8K868PyXLvF6ywHzEFZxj8Zl3dFD6m
	 mr+2Bifhen22UPyfIWkV5GLDF8jelLJZSmzHPXfL0Qj7AhVRDLg8qIDZaNzabY/BrdP1k
	 +kre2tVi06kErPxSeBpINV0TT6D11Jvk9ej6AV0GQj8xQQ+SQYkrx1+ep21sGosbx3U9d
	 xgIwpDdOTKZnw/eKxQu04TjgnElz11YnmQtKxeWsWl539S5U/gdDMTH/vqflCQmBQOOIH
	 AKDc23NsqcPg7JhhM8TL9ahce5yuikIRDy34li7nQkI8/ag762OXh8or3Q6c0IE3roA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYqIE22v;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 625F9606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 625F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYqIE22v
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48dee593f18so915555f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797363187; x=1797967987; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DgXmSGb87yNAAPaW4sKwKwht6slHif57U36tSoHcDs4=;
        b=XYqIE22vfNT+tTOc1sV5lACCDUFH4YHZtEnfVcLuXLR0LnjrLqR+ttTBRfKPyJFEbm
         rKx+nryO0R5XJ1g5yb0IoMCSG3x/l7rKVDwzupji1e3Kw3OBee3kYW2vvFA2kZJU8WIF
         N4B5qLvURqyO+uAITDxKVvwRO105kHlImV9Y87v0+IuIihwGKrYE6umMoHy/P3HhL9TN
         f6t7gE10RThovJaPaAlLMHY4zvpOaG3F0FpIZ1ruIxbHly/23Ul7kDd+kZLBPjLRbQ6u
         /xXF9qQ3TbdtWXVYgm/OZBD372Fh0+7Fb7/Ns1twEcJJuqvcXnzbw9t3BKpaFY5kcLmv
         yEJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363187; x=1797967987;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DgXmSGb87yNAAPaW4sKwKwht6slHif57U36tSoHcDs4=;
        b=QL0i+au2qTEIpr3ZelLOg5ghkkz1BKaz+kLMSfIC+mTYolwG2+FGGNz9trt1KQVICk
         CTGec6JOdh0JyirImbd6siT7XhN8CgcRAFI98yihoIt2cSCIFwuqb6hFLGzdE6ppaT9T
         O4yoxW4PU26vhnwfoJqb8TeBbYUqjscau2ku57/6pfhnG0+niP+yhY/wYKKoSiR06+CY
         xQmy/sLYh8CgwKUO4mXYaT2untzYm1zUWSsB+OuYXHukH+dOruH29STpgcOdt69zo/R+
         wUbh1tIYCKuA3AUxh1gaAvSJasjq6LgUNUh8/8wFhWWEhZogI613YYzyDaQq2+2xv8nk
         rASQ==
X-Gm-Message-State: AB4q+uEYT04fBrnOXYm5OV7hWWEeYxLkVU+813Pg+mV55f5LzOtV/ndb
	jFsE005h63ze4UDJdvoX9QHNJD+G6GJ24y4kGzYBg8TE7CyriiqrmWXKZWIbBvzGfLo=
X-Gm-Gg: AZFdTZeBW0QXQfj16E0b0smeRnSRoN4FWWLntCIEU2sj3JnTm9LqCmQ6x3X1CbtIlKP
	V3qVRMYX9mEPb58X2oJFLhBSqUEtCViPVekIYyHB9hrG4nqCYVXuLK5ripjEB5Zpq545NmUcYZm
	l2TD9CmKk/LiHHWptZaJKT4vSbQXAibwrwBjyHRaSafGTAAFnW++yueACBWqpXKDmSJ7hvyva43
	QWMOYZpGTtbSeJ5NHMPgeSp7qEDCKmEAFAgBI4Eau5twtk6qrhZKYU3txLJ2w8zuBntGJiDjRm2
	PeAj6fIsuK5nk4tKhmI2RxzeDJlqcmcSyjyIJIPV35yMIIbCaMfUOWvfGp9g+fS1t0vGU+31LV3
	/Isl/mJ28/FM4wPQGePPdVoZzbLTvG5rS6z78+raH2MDx0qYwZMznAJ9wh1hHdaqJblg9nLlS3S
	wgwyhN9QyrcUsAv0If4WfpHTEY6VpCYC9spQi2SIOOkwlLnx8reWF1mofX/sQgeKBx2RjOVU/Hw
	NVEXTB2gZVHG5HrLFOTKp5YMNiybAzd55kc2BJtwConz/Y8RNrQSvmI1axni3txxr+KSyCtJmoi
	ekTnEYiSdcJBfp8mY4C/Q9GaLy3Dw/P4c4i3t97YIUHyUxJ+ciciksK/OWO7qNau4g==
X-Received: by 2002:a05:6000:2086:b0:4bc:5a78:9d9 with SMTP id ffacd0b85a97d-4ea5ec77dd2mr440494f8f.55.1797363186732;
        Tue, 15 Dec 2026 11:33:06 -0800 (PST)
Received: from alienfox ([87.201.31.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm424652f8f.31.2026.12.15.11.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:33:06 -0800 (PST)
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Mary Guillemard <mary@mary.zone>,
	nouveau@lists.freedesktop.org,
	Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>,
	Ramon Meireles da Silva <ramon.meireles32@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] drm/nouveau/mmu: sparsify bootstrapped BAR2 VMM
Date: Tue, 15 Dec 2026 23:32:25 +0400
Message-ID: <20261215193227.60877-2-mohamedahmedegypt2001@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215193227.60877-1-mohamedahmedegypt2001@gmail.com>
References: <20261215193227.60877-1-mohamedahmedegypt2001@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit 4ffab70118f8 ("drm/nouveau/bar: take the GSP-RM flush pointer
from the BAR2 io_mapping") removed the overlapping UC- ioremap() on
BAR2 page 0 so the BAR2 io_mapping is now write-combining.

WC memory allows speculative CPU reads such as hardware prefetching
across page boundaries, which can now happen during runtime suspend.
Because nvkm_vmm_boot() leaves unmapped BAR2 PTEs invalid and unmapping
restores them to invalid, reads into adjacent unmapped BAR2 pages trigger
fatal BAR2 PRI MMU faults on GSP-RM.

Match OpenRM's virtual BAR2 setup by initializing bootstrapped BAR2 PTEs
as sparse on MMUs supporting NVKM_VMM_PAGE_SPARSE (GM200+) and restoring
unmapped BAR2 PTEs to sparse instead of invalid.

Fixes: 4ffab70118f8 ("drm/nouveau/bar: take the GSP-RM flush pointer from the BAR2 io_mapping")
Reported-by: Ramon Meireles da Silva <ramon.meireles32@gmail.com>
Closes: https://lore.kernel.org/nouveau/CAN-h+BK7BQqChriPBuq4dwcYq3wiSLLRTTcyuvnLZZT4LjT=Sw@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c
index 190c082b12c8..ac1e612d1ae1 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c
@@ -704,6 +704,9 @@ nvkm_vmm_ptes_unmap(struct nvkm_vmm *vmm, const struct nvkm_vmm_page *page,
 {
 	const struct nvkm_vmm_desc_func *func = page->desc->func;
 
+	if (vmm->bootstrapped && (page->type & NVKM_VMM_PAGE_SPARSE))
+		sparse = true;
+
 	mutex_lock(&vmm->mutex.map);
 	nvkm_vmm_iter(vmm, page, addr, size, "unmap", false, pfn,
 		      NULL, NULL, NULL,
@@ -765,6 +768,9 @@ __nvkm_vmm_ptes_unmap_put(struct nvkm_vmm *vmm, const struct nvkm_vmm_page *page
 {
 	const struct nvkm_vmm_desc_func *func = page->desc->func;
 
+	if (vmm->bootstrapped && (page->type & NVKM_VMM_PAGE_SPARSE))
+		sparse = true;
+
 	nvkm_vmm_iter(vmm, page, addr, size, "unmap + unref",
 		      false, pfn, nvkm_vmm_unref_ptes, NULL, NULL,
 		      sparse ? func->sparse : func->invalid ? func->invalid :
@@ -1948,13 +1954,19 @@ nvkm_vmm_boot(struct nvkm_vmm *vmm)
 	while (page[1].shift)
 		page++;
 
-	ret = nvkm_vmm_ptes_get(vmm, page, vmm->start, limit);
+	if (page->type & NVKM_VMM_PAGE_SPARSE) {
+		mutex_lock(&vmm->mutex.ref);
+		ret = nvkm_vmm_ptes_sparse_get(vmm, page, vmm->start, limit);
+		mutex_unlock(&vmm->mutex.ref);
+	} else {
+		ret = nvkm_vmm_ptes_get(vmm, page, vmm->start, limit);
+	}
 	if (ret)
 		return ret;
 
+	vmm->bootstrapped = true;
 	nvkm_vmm_iter(vmm, page, vmm->start, limit, "bootstrap", false, false,
 		      nvkm_vmm_boot_ptes, NULL, NULL, NULL);
-	vmm->bootstrapped = true;
 	return 0;
 }
 
-- 
2.56.1

