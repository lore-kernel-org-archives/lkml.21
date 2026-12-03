Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796267353;
	b=U3qezxX4SOFVd0jlj7t9KdARTgAj/KtNzCFL0en5Fjq2Gb5oeFd40H2JMN0zbSbGdW81
	 nfyKULg8qH11Q8dhBz9MsE2nMbgTXqE6blZJzJW+Aul9dCwwbuVZX/roqfdjHTh4DcCRN
	 W+aEiNaWoClNft8Wd9+s8NLS5HP/yqLKkfzyP2OHPt5sxHUJWHYdaQZFlaNrI/zTWIYmL
	 5dUtkcxkgJeeShinlKtdlDGC4yoMue32fQ28jWAnflPK/LouQlLaWQPVx3DProJM4i32H
	 r0HFe7qNO/nA6MyAJU5XAJmDY077HAMRxJ+Sn1VCV70DfRDnzXuGqMywSXGOdyp+rTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267353;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WxguzU5HhPWunRmwsl/ahollNgzRm9XOJ9cAHeWciD0=;
	b=vp1cO/y4GLpUFLp3A1bgVT6rt3/26U3y/WInpOLndT2Np9gOCEmP+s9d+KEZxs18NpEG
	 4ubb88lXqWkUADZEg/CS4pVGly8NnqK+MFS7krnfODTZwfrAVk6+FfCxSVybteOi3YMjj
	 An+cPKoEUnaatnsqsfenb3RXgIhwQeZ9HOP8LJDTPBR7dvg/AiDGF4OYyLU/5RQPeQdMo
	 whC64JvcI6sIkL4tlRTNonjmRBurddjZG1YJMoZGmT7GldA5n1giXLOvxcwMw0G8IHYlF
	 uYI7aMkYkdVyCJbmv+q+jWfwZRm2HBbedMPqoeNzGigVoC/nuUImSXDMOzwGfUwb9mQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNIf0hxo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF4C606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNIf0hxo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796267352;
	b=jFtkLn6ho1tlq9kj5EutP/iAkxKwJvxi/b3eDXNkSSxkUtQ7hmzyQDdkk89iNz6OmEuJ
	 HrLof3eaC40vsUtjz1UPnYFouYBBylKevMN3r3FNQiQD3wnNo44jxT3AOzZXRnB3Ly8bg
	 /X1f0E5Cq49rRMZZ0Y5mU7hWXN1MzFZwp7tKxn59GQZKSMPZjoqHDGDtocwpBYlvRcqN5
	 mp2T/BZSlyymf2zeHfV03sdGSg3lRCGTuTIczqw3bU9+tUU/zQ8kR9W4t7GPw5A1u7X85
	 LcoCtXv5gEd9kUSwnFUjw0iu+Jrgd1CzaS+jrs/pdP2HWpfekHI7yUAb7A3IbOtOpEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796267352;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WxguzU5HhPWunRmwsl/ahollNgzRm9XOJ9cAHeWciD0=;
	b=y7gyx50VaXov/O22lT0CtmMGX7JG+vH4p4GBQkMQw3qYJKAfHlzZ1CgcnJLf9PV+EPWq
	 Fp7qmk/+DRM0eCA8/Iom8CQKYDSvByfrOOsOWFAXETGCYuBbWT8+pvFbuhYzEQ/4rc32Q
	 GdX8I7KgI3YwG8ZZ/uhib4xp2n5yTMEbblySzPIzqu3sFATdi+kMdRqMapqlw5dmHhxph
	 nKw4yqPepLmuXe+0wG5CPikABejoWkuD1e//b+9E2L+a1WcuQ3tUEMfXL5v7LNFoVPf4P
	 oMjIZhMHgskG0KYlctFC5jkA4vxmmtWa2tME1KWp1bDEo8ne74wICkmtMNh52l5hAAg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A73F1F000C1;
	Thu,  3 Dec 2026 03:09:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267352;
	bh=WxguzU5HhPWunRmwsl/ahollNgzRm9XOJ9cAHeWciD0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=TNIf0hxoi7C+vMIK/GOqhdjmUprol79nkCU6IVMm3M/vSh36YHabrG6fNgDwnDVOr
	 +ozzl7P8Gh+AkADf7imlzoWWvE5pFqBCNaPhYTugP7SVlBjcEQg05Rnc7BRQNfXgKE
	 r/5WOsZeK6Ymtc/mQsVrDon7QvUWzl8uf4RYnZgEpP3lYkGSwfqw1a2zXf/Bdo7xA2
	 bacjj76NIss1vr2U15pThGRTEqgMy38ivZkJ8zE5zs43m3Co0AHwILt6HGl9AGHbGZ
	 4f99sTP+s2rFvcpvW/yVLBlvnDNczhoEy9CXipT3JzSd3J8xktb1HGcago6yWQAc9J
	 td27AnH3T13Hg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AF8294F784;
	Thu,  3 Dec 2026 03:09:11 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Wed, 02 Dec 2026 21:09:12 -0600
Subject: [PATCH] drm/gem-dma: Read vaddr before dropping the object
 reference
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
Message-Id: <20261202-kbug-l955-v1-1-54b0fdfb7a63@gmail.com>
X-B4-Tracking: v=1; b=H4sIAFfdEGsC/yXM0QpAMBTG8VdZ59rK6Kh5FblgjjlotCEl7264+
 epXX/8LAnmmAKW4wNPBgRcXoRIBZmicJcldNGRpVqg4cmp3K2eNKJHyAnWnDKKC+F899Xx+rar
 +HfZ2JLO9AbjvB1NlTIttAAAA
X-Change-ID: 20261202-kbug-l955-5e3659d1c551
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Benjamin Gaignard <benjamin.gaignard@linaro.org>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796267351; l=1789;
 i=zzjas98@gmail.com; s=20261126; h=from:subject:message-id;
 bh=pFtV0QooInId6POhS3tCXX787Pgi5aRJ177beMCiVhw=;
 b=NXCB3TtHPXsNQuAdT2bLiqw7s1TALPVJ2mXWUFQv5AEsQbm9AsH7m9UOtMfQqx/gWBZaPahMQ
 8WkDq60hGojCe5ogHTEBks9jYos1tWFXoxFZdw4lklaFYtvFuvA07KT
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=JH1SXIjc6vLfCjl6NzH9q8FTNJnOj4FyHWYhz1uELOE=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261126 with
 auth_id=1645
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

drm_gem_dma_get_unmapped_area() reads dma_obj->vaddr after
drm_gem_object_put(), which may have dropped the last reference and
freed the object. Read it before the put.

Found by a static analysis tool.

Fixes: 62a0d98a188c ("drm: allow to use mmuless SoC")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/gpu/drm/drm_gem_dma_helper.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/gpu/drm/drm_gem_dma_helper.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_gem_dma_helper.c b/drivers/gpu/drm/drm_gem_dma_helper.c
index 7d9612075d31..8c305f7ad969 100644
--- a/drivers/gpu/drm/drm_gem_dma_helper.c
+++ b/drivers/gpu/drm/drm_gem_dma_helper.c
@@ -355,6 +355,7 @@ unsigned long drm_gem_dma_get_unmapped_area(struct file *filp,
 	struct drm_file *priv = filp->private_data;
 	struct drm_device *dev = priv->minor->dev;
 	struct drm_vma_offset_node *node;
+	unsigned long ret;
 
 	if (drm_dev_is_unplugged(dev))
 		return -ENODEV;
@@ -390,10 +391,11 @@ unsigned long drm_gem_dma_get_unmapped_area(struct file *filp,
 	}
 
 	dma_obj = to_drm_gem_dma_obj(obj);
+	ret = dma_obj->vaddr ? (unsigned long)dma_obj->vaddr : -EINVAL;
 
 	drm_gem_object_put(obj);
 
-	return dma_obj->vaddr ? (unsigned long)dma_obj->vaddr : -EINVAL;
+	return ret;
 }
 EXPORT_SYMBOL_GPL(drm_gem_dma_get_unmapped_area);
 #endif

---
base-commit: 4d6d0a4639a335df10598e6a4373299bc3f167c0
change-id: 20261202-kbug-l955-5e3659d1c551

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


