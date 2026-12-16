Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408714;
	b=V8iEifbnAkr5818JLyC6GOI5SmkjUzVjYBfAmnm9wWLRBW2rGOpiuJB4sdHpsgo+IMeX
	 0joa0o+62FJJpJzV6lLaQc/V7TaIgdDlInEQAHzffbyG7Mjcdq0jClZZU3naIBRALLQIO
	 YFWfHx336paXjl+JA7O6c4u/AjZZm3lEj/w3FofjPbPzVI1LTnCsKSOhZ8D0i0xmrXcF1
	 E2Slw7pStPBig3BCPW4yWbgW9SJ8wNwblm1t34Tu97WkR8GeNq56OOenNoPRBu59SDrXo
	 A4xltLUYYQ9uDCaTzxmd1IadmIFitOGqU1BWpAykO+qJsqMdeqOifL4fXHJOycuho7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MliKtp/jlwNSf/lRYDpSh3lfq3RTpXzZrQPGdnyDFoI=;
	b=0xv3ykml0c3yocxF3oPlAVFyU8mrb7h4zIpOUPpEVhbzd8H3YFymQF+gJe1l8RD9dbp7
	 telSZxwz0MlfmOR26HvCl/h0rttbrG9t5Xhdh0Ig/byyy67RplNgDkP1SnuXPn154E2dk
	 sB92GFZFPUh+HOjGIZJ8GpTkLICg7ac7lInmZcQzW/iy+T/5ZlEXzflY8n9M86omPoY1B
	 yEG+dHXd68oYy0k/F6wvOoSssVAv3wGMw+lWrFjOzSa80JxYhOjWUVNaO5DxVsOLPS1zy
	 S0M7q0W+s7M9H+x8axTVDbV0D3dHPmdK+IFeU5GSUl1Y/UmfQ9xQIuOMS7jF752Swbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjKmUb4Q;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA4160A2634
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AA4160A2634
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjKmUb4Q
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so15417f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408712; x=1798013512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MliKtp/jlwNSf/lRYDpSh3lfq3RTpXzZrQPGdnyDFoI=;
        b=JjKmUb4QzLmpFuhAJKPNNloRh2GlE/neKvL6cNszpJsspAP6cM3zlYuGrQfmjHrCtU
         s/ZQs7sRxukp2LOkG47GR5r3iTBPMuuHlA3iknVwEf3gvAI/GoLpe9qCDbOP+irw0h6N
         5P8VLi6ufUcZu5pdaqDTiIAL+FZXj1MFUFrAqk29pLKLeyQRvf3lNc/DGeW71TtXmM+T
         HRSczL/2xfxLmjd4f6HG9jEFTQTlu6dvENmdal6WM3MKTMzZ1AU0MaSM6HSPMKjndUVp
         sXFiTIxmS8jQwTkOLGQNDbJ6DxS4P7E/yCNeXw6PSij3EVaQhH/aozWjkqHSGG3DCi/H
         RSgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408712; x=1798013512;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MliKtp/jlwNSf/lRYDpSh3lfq3RTpXzZrQPGdnyDFoI=;
        b=Rb5z77+ry/O22GCdbld9bUnpYNts4uPszzfFxBsoLaKAjaZrvWuvBcp2VrsLUZ/aST
         EDr5U7LE+vb6I+8dYQK32nGc48E8Kd1n5oyE/mbST8UaYX5UEC9RFyHSQubTFpkw7zWD
         skpwtz4RelgWpQLtmp0X1Wrb9kUwhhSP+LVxJGx4B8B+nxaNs7JYNk7iGh71zlTlGtIF
         mmCbeJXXdHpvcKtyAnrzDhfGfiRplKUKAzRQKuX7aR3myRMYHBJdXqEOuS+j2VfLVgbX
         XhkotWMN58g2+0Xc8p2V6iUaxpAChZHfKY3DTE4PFI7riUGv/8hXULeSrx5liEISUCuF
         25aw==
X-Gm-Message-State: AB4q+uEqOUhbQYgS85cWtNeSNFmkJT3zeNhltKV6EQh/BC7daVahFZBO
	Aqv2lnwIfIrpOdp1FL5pE7VAl98/JR6d0XYviTi18f1xRVLw2SCVvU4Jy4LuDr+e
X-Gm-Gg: AZFdTZewB2AYzeLNBC+YiNb6qjrXyM2pNQNRbNPYhyVHupro0XPh3g9056kAaMKr1LG
	b03yfChelvUzPe8TN2dtoYeVbH1Dcgj+5cIUq5jB+eqYrQ72iw1Ed6vu78saXHVZ3fzqjpS+p6/
	Wk+yVIH0CcNySKn7/6lRimYHhC0fI6p8yX3L4AjIyWcc4L7Xzi1+e+PBlxFIjETygamGaXgCcB9
	BZOCv89hrba/989t43LCicccXZievp6bzqOJp1Ak/0sR68DSK8OSpQAaa1fTlR8EodUyo77FlZk
	3DAm4Z34M+utrMkb7rWfqrIgBRvr7nRdztIznnW0S/b/Gq3Jzk+2yeCNlQFXRAxHEknIoKUGs01
	GBBBfAugOS5UHbid7FiYUeQq33kHSiUO7xKv8sP/N/rGPbsG552tpCmDSDYK3pRJcCVDBRQ73vr
	JwNHvFO38O1UQ/nnSBAmzGwDIzEl+QHVlVA4w2KdHRguUWNYg/NF76da+rt1gJ4PBwemja9ir9U
	YZH0YHqA5bMumLpY3+9JDWapRlypqpL6yKcY3Pd7142GbFi4ND+Cux/k+YKgd9y+/J7xIE4ZUh5
	GoQaQlqCKPkh9mueR5WhTFducCiY4wjXgGqnDj99liUqSnT1FsXzJkJSMl8mtbFlyDtDLesC4VU
	7PKoCpnT2mOwLvDhw/ZJY
X-Received: by 2002:a05:6000:1869:b0:48d:db77:d124 with SMTP id ffacd0b85a97d-4ea7bfaaf75mr2483849f8f.6.1797408711813;
        Wed, 16 Dec 2026 00:11:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:51 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 08/13] accel: rocket: Reset the NPU before detaching the IOMMU on timeout
Date: Wed, 16 Dec 2026 09:11:38 +0100
Message-Id: <20261216081143.2332759-10-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

On a job timeout the NPU AXI master can be left wedged with
outstanding transactions. rocket_reset() detached the IOMMU group
before resetting the hardware, so iommu_detach_group() ->
__iommu_group_set_core_domain() asked the rk_iommu to stall and wait
for the in-flight transactions to drain. They never did, the stall
request timed out (-ETIMEDOUT) and the IOMMU core WARNed:

  WARNING: drivers/iommu/iommu.c:157 __iommu_group_set_core_domain
    iommu_detach_group
    rocket_reset
    rocket_job_timedout

Assert the core reset first: it quiesces the AXI master so the
following IOMMU detach completes cleanly. Move the detach after
rocket_core_reset() and out of the job_lock (it does not touch
in_flight_job).

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 454d465a3..9bc66dbdc 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -424,14 +424,18 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	scoped_guard(mutex, &core->job_lock) {
 		put_job_ref = core->in_flight_job;
 
-		iommu_detach_group(NULL, core->iommu_group);
-
 		core->in_flight_job = NULL;
 	}
 
-	/* Proceed with reset now. */
+	/*
+	 * Reset first: a wedged AXI master would make the IOMMU detach stall
+	 * time out.  The reset also wipes the page-table base, so the attached
+	 * domain is dropped below to force re-attach.
+	 */
 	rocket_core_reset(core);
 
+	iommu_detach_group(NULL, core->iommu_group);
+
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
 
-- 
2.39.5

