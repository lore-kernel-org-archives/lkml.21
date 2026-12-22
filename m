Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970841;
	b=hbFKJGv6kBdH96HdnhFA+8DogbGaoUG7ay5IRfc2Hehq1nJ65JKIXat4KLno9IcHruak
	 aLHG2oBihPHTTyWndFW5MZ6TnUScC3IJWu5+h3wxbpTu1UMvwXDEQnpXWcj9VOzB/ZE70
	 x4poSmgoquYyZzdO1cJ9216QzO+6kKOJ+qr05/XnBmzanUwLZYYFZ9Ss9+EEALVf5PKNf
	 Y1XFHEXbD86LaB+9xznrgefBeWTYx5dCgFMuXDDhfJONKMjD8+kMNpJ9pXbyCYu1rYq3o
	 j3LSGCaGSBs5vnLxBCkDMLvosYpu6ySTXkO0ff9Vr6J9zMGH6RzEV36e50fXyIZ3/Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0Skwo1ujVR5K8y7zhLGoO3vhWzkip/mmStfrBYlBUbU=;
	b=RWwBg5uc+FoGJfTsA4mha1uXY4X4PT5kUqjJiAg7vCrKHojtoqp79G5AFr+eZWSXvtru
	 rhbej5jh4lX68whIZaUJrcMGyUw6/0/6DFk+gDg1rtr/irzANc/myhQiZ3TT77eWP5XxM
	 aU7lb4Pucaoqzb5e6V5OU+K5Ej2CBsXks9zM//B0paol0UrxY+E90Y8cNJwAH+g+VzZOU
	 nRuokjDtW9ui4E7ePOvnlutR4OZPO0yO+U7JnTo+cbroXLAaHbpSoSiiDbsOin6Yzdo2o
	 tMwQqtEhOLH3Bnb1Iobh3xlMQmBAtFM0gnAQS7z9z7qw1gkmnQr4g5ihK/rU8vA5Nlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NoR/HfQR";
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A35AB606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A35AB606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NoR/HfQR
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b8f6f6b224so11162907b3.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:20:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970840; x=1798575640; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Skwo1ujVR5K8y7zhLGoO3vhWzkip/mmStfrBYlBUbU=;
        b=NoR/HfQRr0UmJJb8iLj5JPyw3njjYDqV1MWiJxF3MgU5rOG7b4x3cOmQdQ+u2zOrKS
         hmmeE1ZSM65XJ4eKaP8Eb+BzAJkbhpQSxPkVxHsjyYXIFFBquL1Kp9cnaT/BPWUPH6iu
         5+sZexRjA2pOgYdtzpvwZb4GoptlkrUVrmVRRpZbreFK/b4ZPDvLsJ556VnuVX+t5umu
         U72IDKn2lwm4iImx2p6D2orejXqaPnlgOtEa3ybXjim6dWGGxLuE5Po7peA0IPtvV0be
         aZ+qKLjRucCZ0Fs6YT3op8bGQLhhThrh1/dktg8vmzM4MNTeMEtdQgZ4Xq45UfN5qpjL
         Khgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970840; x=1798575640;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Skwo1ujVR5K8y7zhLGoO3vhWzkip/mmStfrBYlBUbU=;
        b=EurIQTOMDNHa6ZnozefWH9CErG/cr3AL5am8FsMu6eQoJBsimo9kvaC8znquYVjx1l
         6IFd7l4fQ01xGXq436vnuYpwx5Wm6Fa6qkR/jEzDQDuU2d9hC3nO3+IDPE24LvvPjfG8
         FYaLRePnQ11Jv1UH+9wIYOdsosmAl/t56d2WWaxP90Dk1xCuMpdDTFYvGZ3NvR0Iz/CH
         LTTEBRPw/ptorh2jXFTTG1ItgJmMUp6vNk+K8+ULFOFgwIXDKrPbMGKLEbDUdYPOY8y8
         9YZ1AqTCccz9f/kBdCGsZ/entbF9B3U/I8Kky+jA1eS0PuhZn0rKdo+BjJlTysOmL3Xh
         K5dg==
X-Forwarded-Encrypted: i=1; AL+hErGo6mrUO72t4SOkDG6Jn63mvQ+EoYqGQef/NLn4CAW9Y007aMH2gE/cNfqy2EZ9lG/JxrCpU+jWuUc1OR4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMKRu7uteBfmHxzDVb3DuL15XWFaJj43b+gEo+c0CkS1WNQg9O
	/JM4B0YNCMVtja0y2v2yG9Sm5EKPEkzFT5daAU7FtccI+UJU5/IRjvy2
X-Gm-Gg: AZFdTZe01J2s4QMxSxSR8rFHmx5+QMW+ni1ylhwLnqshqc6BvmoEyTjfExRFB9F/ORw
	64g+BJKpUfHLYHf7LvyAe+MInIZZC1CB09JK3vHH3Khcws1b+XD1WdM0Z4yHHMsD2uCH9tuUnI8
	PVrsLKB0GSRVtUiRBiEOUj8/hNTQRntuMv1zYmmkz9zMWwameAYDNu4RWvfM07Bvi0hrXs5Oj2d
	Y320KlEyMHIa+ou+2rRcIWr16l5hb0tOaK9iX8by03HziYZbef1ivz7MWrbX2Ubm4yOkO7DX44h
	kHcjNRJ90DRamY+PKYIENmVIGa/BpkyKBh12D2qdY3DobRmYUvLhAslrUCKPAud/6zZRbNn9zWr
	dito6IEcHRp03vPTmOFgfZx+qkaTkgJfHgEkaf3mksb7Id6xBGZUsf9lCC2/En2GAVcnCZdKvJO
	EqcmIEyfbKHrvmLWwxSEc1HqT8dS7W7WsdpngkZRkwXRk2FF04oMOfM8OZQvtifhGaTaDFLsaT6
	2Ld0Ks4YB2grUkAPni+c6IIDdh8bNMx2o00hGiCX0gNgZAqW0AC3duoxN+GhMDhXzosmRtvRUOc
	s7Nc1OE+yDrbIfJV/s0wuWPsG8ssLQ/XjCLqJ2XqgSHR3AFqWBGvcmeQ8ZFZ+J7cfpwx/Iw8E43
	ngexQGj4/d/MCkU3Axssp/IRgWA/5mwHVH2gfdzIrAmKe2RGTYCzaViIJtSRfZmgFog1CGPbVp4
	eouFaFRqMo
X-Received: by 2002:a05:690c:1a:b0:8b9:221c:1b2b with SMTP id 00721157ae682-8b9221c1b7dmr5143157b3.67.1797970839587;
        Tue, 22 Dec 2026 12:20:39 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b9226bd983sm6527577b3.40.2026.12.22.12.20.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:38 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:38 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:31 -0500
Subject: [PATCH RFC 5/5] drm/radeon: flush only written pages of GPU-read
 GTT BOs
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
Message-Id: <20261222-b4-parisc-radeon-coherency-v1-5-116577b78bd9@gmail.com>
References: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
In-Reply-To: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-parisc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3603; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=teGDGBiIkXnC0c2bhvn8J8QqaOKh4XxvVeY2GwYA8tQ=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bneXTXC/MkX37KrNxqvSTeZULLV+eaPh5E8GyRq9m
 gDTv6wPOiayMIhxMViKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChY8TAxSkAU625g5Hh+4UA6d5TF81XBbdtZWluZj2+4HWFEVezkn3ooc9zNJgWMvxPOxN8w/C
 L+9Iq0daq20VW0t0N+oyaH9eZPv8iVerjZ8MHAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

radeon_cs_parser_relocs() flushes every mapped page of every GTT BO in
a command stream. Mesa maps its 1 MiB upload buffer into userspace, and
on an HP C8000 flushing the aliases took about 160 us of each
DRM_RADEON_CS ioctl. piglit's arb_sync-flush-readback, which submits
300000 small command streams, took 163 s alone.

For BOs that the GPU only reads, flush only the pages that userspace
wrote since the last flush. BOs that the command stream may write still
get every mapped page flushed, because userspace's clean lines would go
stale.

On the C8000 with an RV730, this cut the alias flush in each command
stream of arb_sync-flush-readback from 161 us to 28 us, the CS ioctl
from 234 us to 96 us, and the test from 163 s to 121 s.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_cs.c     | 3 ++-
 drivers/gpu/drm/radeon/radeon_object.c | 6 ++++--
 drivers/gpu/drm/radeon/radeon_object.h | 5 +++--
 3 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/radeon/radeon_cs.c b/drivers/gpu/drm/radeon/radeon_cs.c
index 1bbd7db63e19..543b1ffb737d 100644
--- a/drivers/gpu/drm/radeon/radeon_cs.c
+++ b/drivers/gpu/drm/radeon/radeon_cs.c
@@ -204,7 +204,8 @@ static int radeon_cs_parser_relocs(struct radeon_cs_parser *p)
 		mmap_read_unlock(current->mm);
 
 	for (i = 0; !r && i < p->nrelocs; i++)
-		radeon_bo_flush_user_aliases(p->relocs[i].robj);
+		radeon_bo_flush_user_aliases(p->relocs[i].robj,
+					     p->relocs[i].shared);
 
 	return r;
 }
diff --git a/drivers/gpu/drm/radeon/radeon_object.c b/drivers/gpu/drm/radeon/radeon_object.c
index ef7ed80d5cf4..3eee9bef371a 100644
--- a/drivers/gpu/drm/radeon/radeon_object.c
+++ b/drivers/gpu/drm/radeon/radeon_object.c
@@ -294,10 +294,11 @@ void radeon_bo_kunmap(struct radeon_bo *bo)
  * radeon_bo_flush_user_aliases - write back and invalidate userspace's
  * cached mappings of a GTT buffer object
  * @bo: buffer object, reserved
+ * @written_only: the GPU only reads @bo
  *
  * Call this before the GPU uses @bo; see flush_mapping_user_aliases().
  */
-void radeon_bo_flush_user_aliases(struct radeon_bo *bo)
+void radeon_bo_flush_user_aliases(struct radeon_bo *bo, bool written_only)
 {
 	struct ttm_buffer_object *tbo = &bo->tbo;
 	struct address_space *mapping = tbo->bdev->dev_mapping;
@@ -313,7 +314,8 @@ void radeon_bo_flush_user_aliases(struct radeon_bo *bo)
 	first = drm_vma_node_start(&tbo->base.vma_node);
 	if (!first)
 		return;
-	flush_mapping_user_aliases(mapping, first, ttm->num_pages, false);
+	flush_mapping_user_aliases(mapping, first, ttm->num_pages,
+				   written_only);
 }
 #endif
 
diff --git a/drivers/gpu/drm/radeon/radeon_object.h b/drivers/gpu/drm/radeon/radeon_object.h
index ac4eac949a2f..6877359ee690 100644
--- a/drivers/gpu/drm/radeon/radeon_object.h
+++ b/drivers/gpu/drm/radeon/radeon_object.h
@@ -142,9 +142,10 @@ extern int radeon_bo_create(struct radeon_device *rdev,
 extern int radeon_bo_kmap(struct radeon_bo *bo, void **ptr);
 extern void radeon_bo_kunmap(struct radeon_bo *bo);
 #ifdef CONFIG_PARISC
-void radeon_bo_flush_user_aliases(struct radeon_bo *bo);
+void radeon_bo_flush_user_aliases(struct radeon_bo *bo, bool written_only);
 #else
-static inline void radeon_bo_flush_user_aliases(struct radeon_bo *bo) { }
+static inline void radeon_bo_flush_user_aliases(struct radeon_bo *bo,
+						bool written_only) { }
 #endif
 extern struct radeon_bo *radeon_bo_ref(struct radeon_bo *bo);
 extern void radeon_bo_unref(struct radeon_bo **bo);

-- 
2.56.1

