Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287071;
	b=RSkoEJL90AYbmDvL/o2jgDaeFdKqjlxDdRNlAkvhwBTsJSQIuSHQOnuo9/+w6puSBMaY
	 PuJTOW2UY8hIzVfWAXoGDaWqbGBLSFohEvd9dMD6qkHFIZEXD2tV75PRHEZH1zhqoetyc
	 OEDufyI3g98jgJ5h3ropKqojPPbNuqLHRKLhfrC4llDUuaOvT97ADiahjhGGvuzN4ADEJ
	 xEPxeLbGTEAQT7HW0EkpOBaRih+paf85+zG5oho2y5ns/vmqZFhWl8LIolbqWcfuCXuBb
	 FN3KcBo9Dcj8y5p/AqFZWOOpWaHjMKPjtw4RHmiWCurZvSn9hhrN2zmtKp6YDk8jbfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=71HXQfUBdoUaYOkWv0igT/pUx29wV2LP++K3BlYZnDQ=;
	b=aleMYjKAWVWwQi3w2Qrc8NatUqQtd7VeZo5Gxyk181BU4sRyRm6Sun3moGxD8jalCsVM
	 VxqkLku6EnDZUjHPOczuFi6nj/3Rf01w6MqZETIlZBL9yAHzw5dZyerd8JunSmKBhic0I
	 GU7jo1Np6Ejg7QEGqgmqcgt+gtVBbxKZKZbeI3fCPyg5msxPoTNHYKO51i/SOk0ZHnunN
	 z6RO5an8yiDywk2J++mmxwmeFzmZPQM8fbNKl9WHBBloa1Nped5P7MvPBgDg3CE+IhFtM
	 clg2TgKDOMOPt5jHVWMqsfhFyH23mKNwT2ZlJHy+b2Vh0CA7o0wVCDtP4pe12hgFIaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GCY0HihD;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13513606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13513606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GCY0HihD
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc28257948so1273935e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:24:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797287068; x=1797891868; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=71HXQfUBdoUaYOkWv0igT/pUx29wV2LP++K3BlYZnDQ=;
        b=GCY0HihDkZEK7XOTxlgDlkMg9jpFdtBd8GKyW+s0AMu/uM432asNlmPWod3zvYyTjS
         C7J6TTJJrih/DmkTyqE/STNTQ+NOpeMe8oXhFyrNGKHCskZQvAu/lDNIwigpkM+cM1Zg
         l9F6NvwG5y7KoxiOLDGt7s8/BkGYJ+ztk2lEKCIpzqJ0WX++i1OE1Fc/Nf1/S1BIq39y
         SM+zpArhdKf8j+cV+Om2KO4KPP15P1TBkuLwiQVvbYVHB56d9TVrzFrNEl+fxCBYEV/g
         P6bCu2lvQC5oFdJE6pYHjozgSF30FqzfrzAmlwvjOh+ZtHURgMRHKFa3JvHLqb01Txfl
         V+wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287068; x=1797891868;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=71HXQfUBdoUaYOkWv0igT/pUx29wV2LP++K3BlYZnDQ=;
        b=Wn/DAV7ddgrytyCoXpLxj6Gk85/v5MaLrYNK9aHLHsYkuT0IESMGCLrMk8g5Lr4mv3
         SdxfQfh5tRt9NDtw4YjUIYWKB9Td+vVrOTDyiC70DDSmlnTYw7if3D/SgD356+oShDef
         5FwiZLrfy8epwy0Ww5fULOPTHm8PdiI0Nz4IXKzcYJyBKv+MbnrHrnrZpvtArtwYkKdL
         Wqcr1wdOrSVzlVjujSEhCVopXesebKTvm9f0xLIczLAtENvLGyk/PeoHxcDbdEzUHl59
         YwE1gRTN54lpr0JRXquV2/ADQHVyu95mPPr3mNSef9bNmqJu8X3QUYLoZUapZu3ZoLe6
         CWdQ==
X-Gm-Message-State: APuU4Z82E7mIch+VAOfEN7huKlKoglDal0nKFqHg2EQsomUyVZUUqvqm
	6DQ95hFf1L/GQtDFnDAUA5GCceK6pvzzUYhRt6dhNPbKaBABf2tZyn3Illc2uzQPrTc=
X-Gm-Gg: AZFdTZea4e41F9y+6yepwxwopfunL54IwpPfWcd0hrm2M6RNeu8r3mRo8n6jjSU9zYB
	PqSsAgdN1XHoQpvLGm8e1y4cWxIwD3PAPvUMdm8u/k6dqAuwN003tSaP30VI92syESYyobOGai5
	QM3CGxexTbBAvR8Ev6TE5oUNwryyfk3sSETjZ/fK4AEoYEG6I0wl76ISAGdsdVAQxduRkzf2QP9
	wmDAsTd7mvhA06YRfad5PFcpyvRjkNt7TWOLS6l4Ekzyn0hqQOnKUx02klJ/l2WOH1/qPs8PcD8
	RpApNyxoGFyhw6GcjUbAK8S+IWanyls7hmKA4XZxGbWcWHAxK5sdsnZjbMZVp0bLd6s7JI1W36a
	vIW8J9rJnh3dlhV3lVHpjjnkjMx3bABLotsUYHqwCMmi5utozu/XWSMCpTr/OVlVlwtcb5wpFNw
	rRcx7+lFaRklmjLSWfz3etsJR3imuZymN86uMVx+omFdhPo2ROPchkpDy2G4rayHk73rOXVlAKe
	5E4W680D9CTxN9TQbafAd2YXOl730sQzXItwfneESdkdhoW/HposEqcTsnV+G2tbthQahfzlu+C
	vUs+XqNH2lFaOSq+1uX9GY7/v3GrJMqEMLGtw4cToeOkoAcPTkXvM6NdDrpS+Sz7rwl+hc63nK5
	cClmNSQ==
X-Received: by 2002:a05:600c:540e:b0:4bc:39f8:eaee with SMTP id 5b1f17b1804b1-4bd8c100c77mr1572195e9.3.1797287068374;
        Mon, 14 Dec 2026 14:24:28 -0800 (PST)
Received: from alienfox ([2a00:f29:260:a91:a2ac:c1db:ffac:4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm38855475e9.15.2026.12.14.14.24.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:24:28 -0800 (PST)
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
Subject: [PATCH 1/2] drm/nouveau/mmu: sparsify bootstrapped BAR2 VMM
Date: Tue, 15 Dec 2026 02:23:17 +0400
Message-ID: <20261214222318.17420-2-mohamedahmedegypt2001@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214222318.17420-1-mohamedahmedegypt2001@gmail.com>
References: <20261214222318.17420-1-mohamedahmedegypt2001@gmail.com>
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

Commit 4ffab70118f removed the overlapping UC- ioremap() on BAR2 page 0
so the BAR2 io_mapping is now write-combining.

WC memory allows speculative CPU reads such as hardware prefetching
across page boundaries, which can now happen during runtime suspend.
Because nvkm_vmm_boot() leaves unmapped BAR2 PTEs invalid and unmapping
restores them to invalid, reads into adjacent unmapped BAR2 pages trigger
fatal BAR2 PRI MMU faults on GSP-RM.

Match OpenRM's virtual BAR2 setup by initializing bootstrapped BAR2 PTEs
as sparse on MMUs supporting NVKM_VMM_PAGE_SPARSE (GM200+) and restoring
unmapped BAR2 PTEs to sparse instead of invalid.

Fixes: 4ffab70118f ("drm/nouveau/bar: take the GSP-RM flush pointer from the BAR2 io_mapping")
Reported-by: Ramon Meireles da Silva <ramon.meireles32@gmail.com>
Closes: https://lore.kernel.org/nouveau/CAN-h+BK7BQqChriPBuq4dwcYq3wiSLLRTTcyuvnLZZT4LjT=Sw@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c
index 190c082b12c8..ac4625936ec7 100644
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
@@ -1948,7 +1954,13 @@ nvkm_vmm_boot(struct nvkm_vmm *vmm)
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
 
-- 
2.56.1

