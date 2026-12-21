Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830326;
	b=bWBtqjGI08N1gH1ILAwCx4ntf6QUHwMn8qlevxgI4DKprIYI7YHn2Y1vOnwt7wBO5rt4
	 2Xh2krtOkzJzEXmsGQhvGz0So4W+Gz6QXcK8KRC0Y9b6eWBQdLMIPfcSHwYk9Ay053eSz
	 9ofg56vcwnXbqkE52Vxn6Uk1nYlwpsg2xFTQASzJWYpkBwZHYrx0ijJziG7DQQbI4n6mt
	 W8K7YCtrLHHBLQdeEMwCO2P67WtJYTwZ08xEBZbYuC6eSP6Yn8OA/Aue4O//BRN0tp49b
	 1wptRCIERqihPzHJxqXC0UBit3s5uUa6VrzDiqseLi2p2mG0cj84vt+zGt2+/G7HX6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ph9irUB8ZvAaoG76/BCG067MhG/07UqQT/o5GQs6JeE=;
	b=YfdRTIVpc4iTKUolADsgQA7NZR8VOsRtzsPx6lGz+yH4/S8nWUiEYPKufvlVyiHmCV7p
	 WansFxIor+NAAy+wv+EKqzRBIVh+eNgMvG/gjzmmCoEJcbTg5i0ejSV4ho0iEQI/aYwL7
	 9mq8mYyJSDEhWmZ3QYYTk0bANCENqgnk9ZRqmMnWoPdw+eWHTYoa3/0p0ulX/9d7AAhrt
	 920EKtxIhry7xl7WYhxLRL8VVvlRpFWWUG9CBzknnGnYtBTS8mx7sLKbOzE8eFsR8OU7a
	 ykB8GXP7q7W/fSp41O+y5F2bW5NlvIZg6asfM8U2e9tf3zo46mPi+9i/EzLmAt6jHgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slP7I3EP;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32FF606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B32FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slP7I3EP
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so3359029a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 21:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797830325; x=1798435125; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ph9irUB8ZvAaoG76/BCG067MhG/07UqQT/o5GQs6JeE=;
        b=slP7I3EPpvxSYJ7XFAHxkPszZ9fF81JM7ESRV8fHN/9YVyj1kEcUdhclOKD9+pRu5R
         erZdNNVONrwhXdLQ9ehecuxSQFLdXhQmgIMSx+v8+1Iw551Un1GHJJbfG3g7P2VMMgsg
         5Va7eWS43ApWYzFvSsCaRaZ/plUowdG7pW2MDCdpdaYVVCMYbiUmcmxJ+6sU/noJvgfi
         uTk91QBx+hNDKEg3+pWmkYUZ2d3//u+e2h8MDrAqIftTXvUFlvIQkb6xe6XehJCsw2D1
         Flb2kjqT83mz+Wg5NFRLI4Jqjh43BtxsVM2ZHplmauQR4l4SQ3+/fcXvXnL6nLPBIV0h
         uaTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797830325; x=1798435125;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ph9irUB8ZvAaoG76/BCG067MhG/07UqQT/o5GQs6JeE=;
        b=OfKOF949Nx1Uh88UK2o+k5uylZgwFW2YNqtjN9s4pVQBXRiYRrWoEeVVkN2QEfJ+Pj
         0sCJFG7e4XUSgoDyDWUsj0FbnBXg9dd6zI2VWDunyx7XUP5nzSc9jREe6C3fUUznTLrP
         auELYFkB02WwJKLCYOhdHFYIle7e7H8MiSmPzmmgAnZ5bXpy+DaZcI6Q4jF3pQi54kP7
         ayyvGIyEfXlim9BLd6DEzPfCbr+12K26i1j4hipLwf/s8f6bP/9TRMbC12o0Hhw0qZby
         COxLf308tHnFiVkKFjRkzdQvbzeykuR71+ejhCKLIh6GY4iuZrcmG0bGvocr690ZDKz+
         8uag==
X-Forwarded-Encrypted: i=1; AL+hErHrZ54szpe3VXTNoJr7a+MJFspE1gxe3cWzTGnL2W4qmRMwCPNUY8GHyJ3ar4OXGMPf4Fn7a3hjVQq048M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjDO4BaB8W3/RBSLEmnqjNRffouUYz7tGL49Jlq9sQCnqJBMKj
	bPrqit4dm8cA1YPMk9tyw3eNtwUUMvBJue/9qjRBM5eQHg45H5VLads=
X-Gm-Gg: AZFdTZePC/MP6jz1uS51NGsgrXpkDx+NSZt5neQhUuCrlezQHOUS0+eeU/DRvTFWPPo
	VaJwHWiimri9TOXcslFxAVwbzFDbO+mMSDoWsDAIwPcm5JWfoFXezQSZpPCKmKNSVECzP9N8jjl
	dPNEJ0YXkZ26idIpIbbhF3nFvdmX2Uvq2fnr+87ETuBmrLPHctwBQcxj8CfyRBlzioYDon0IMIm
	Uuwl2lhHQ19eV2QYCgLqGsM60qrclt657y4+i7p43/Slvk9b+uCBf/hwSDWYytLp2yiMp2wjKeT
	SKx6ukh4jHZmRs8yPjfnG/yD3KKgrNXuDcRtcx+E6mG7o1yZ/gntREPNtU2s29k1O09MQdPdBCX
	r9FZX2Kbh7udBI8ydUhj822yO+UTTIELvFxSZI1U03+7Rn1ojUxrBBC2EYO10j3X9pVpqcmCoZn
	YQRoZnaClYFsYqSc6Z8lFJ9k68uJhvV4LCiKyGet3QLP2ilvRao6DnOta9p+SKilU+bhFb4Uato
	dowRiSJEhBwpBb9bhfx5bE4O5LKHyRF9RBqjEBoRJKyZVnELmTA90YkMcU5DnodAO9/mV6ZIAVW
	Ldcp3wSeb4AJnywUyLgwqJ0D3lLBnd9vGZGHU7nWgfwHLDHiKJnV2cXHQnVQeZIsttAmkw5PGUv
	JngN85CgpF5/u
X-Received: by 2002:a05:6a20:3ca3:b0:414:98ed:1100 with SMTP id adf61e73a8af0-42cb7293da5mr4660037637.57.1797830324879;
        Sun, 20 Dec 2026 21:18:44 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:c97d:46c:1927:d7e9])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41ce04826sm4827782a12.0.2026.12.20.21.18.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 21:18:44 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Lucas Stach <l.stach@pengutronix.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Russell King <linux+etnaviv@armlinux.org.uk>,
	Christian Gmeiner <christian.gmeiner@gmail.com>,
	etnaviv@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/etnaviv: only drop the MMU global reference a GPU has taken
Date: Mon, 21 Dec 2026 13:18:38 +0800
Message-ID: <rc-900-20261210-vc-389-938708764858@gmail.com>
X-Mailer: git-send-email 2.50.1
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

etnaviv_gpu_unbind() calls etnaviv_iommu_global_fini() for every bound
GPU core, but only a core for which etnaviv_iommu_global_init()
succeeded holds a reference on the shared etnaviv_iommu_global. A core
that failed init before that, such as the GC355 on i.MX6Q that is
ignored as a VG core with FE2.0, stays bound and still drops a reference
when it is unbound. If it is unbound before the last of the initialized
cores, the global is freed one unbind early, while that last core still
holds its MMU context if it has run a job. On i.MX6Q the cores are
unbound in reverse DT order, GC355, GC320, then GC2000: the GC320 unbind
frees the global, and when the GC2000 unbind then drops the last
reference to its context, freeing the context calls global->ops->free
through freed memory. Root can trigger this by unloading the module or
unbinding the driver after a job has run on the initialized core that
is unbound last and all DRM files are closed.

Record in etnaviv_iommu_global_init() that the GPU took a reference,
and let etnaviv_iommu_global_fini() drop it only in that case.

Fixes: e116be254aaa ("drm/etnaviv: drop GPU initialized property")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
The companion etnaviv patch clears the per-GPU MMU context pointer.
This change concerns the shared MMU global reference and can be
applied independently.

Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_DRM_ETNAVIV=m CONFIG_DRM_ETNAVIV_THERMAL=y (object only, no new warnings).
Not runtime-tested.
Trigger: root runs rmmod etnaviv or unbinds the driver through sysfs on a SoC where one GPU core fails init before taking the MMU global reference (e.g. i.MX6Q with its ignored GC355), after a job has run on the initialized core that is unbound last (the GC2000 on i.MX6Q) and all DRM files are closed.
Found by our LLM-integrated static analysis tool under development.

 drivers/gpu/drm/etnaviv/etnaviv_gpu.h | 1 +
 drivers/gpu/drm/etnaviv/etnaviv_mmu.c | 6 +++++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
index e89d591d7404..97d21d53931f 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
@@ -153,6 +153,7 @@ struct etnaviv_gpu {
 
 	struct etnaviv_iommu_context *mmu_context;
 	unsigned int flush_seq;
+	bool mmu_global_ref;
 
 	/* Power Control: */
 	struct clk *clk_bus;
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_mmu.c b/drivers/gpu/drm/etnaviv/etnaviv_mmu.c
index e3572461b599..5adf93d64db2 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_mmu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_mmu.c
@@ -491,6 +491,7 @@ int etnaviv_iommu_global_init(struct etnaviv_gpu *gpu)
 		}
 
 		priv->mmu_global->use++;
+		gpu->mmu_global_ref = true;
 		return 0;
 	}
 
@@ -523,6 +524,7 @@ int etnaviv_iommu_global_init(struct etnaviv_gpu *gpu)
 		global->ops = &etnaviv_iommuv2_ops;
 
 	priv->mmu_global = global;
+	gpu->mmu_global_ref = true;
 
 	return 0;
 
@@ -539,9 +541,11 @@ void etnaviv_iommu_global_fini(struct etnaviv_gpu *gpu)
 	struct etnaviv_drm_private *priv = gpu->drm->dev_private;
 	struct etnaviv_iommu_global *global = priv->mmu_global;
 
-	if (!global)
+	if (!global || !gpu->mmu_global_ref)
 		return;
 
+	gpu->mmu_global_ref = false;
+
 	if (--global->use > 0)
 		return;
 

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
