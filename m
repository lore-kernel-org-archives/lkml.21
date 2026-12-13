Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165114;
	b=zqEcpaVMQ12ge4S1JXupXND5+pw+4XAXjwQAisUBKvR1NE0hc3R0kru0wCjpfnX942l0
	 HN16A8/lEkzNVM797smUBvgIgfexWY1FbfKk+nPmeCXy6/DyFUNzLswKEmg2KLY6lYAKR
	 V5sgRkstu02vm0DzXPGpEw/5NAtMTFRat+W3NdNfaRpUcr0xDw6hL77s1l+xd7VI4Uj8r
	 NZNNlVxBqOWHyPORjYOLNFCL8QLSgDTPCJFkP2+Gzk6dqPvUPxKy91tU0n0Lx8RJ/Tq+J
	 yOD9SkhUc++IYnvklj0U9WT/78AfEebfrctbwW/FAmRqxh6mmVEszugB0LMW305561w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ABxCVEfRKjlnCfnm8jydsVNTK72cC+nXqeLw4pVvaC8=;
	b=Ox1Hcn8xQ8jDXMBsIyKTDX0XD424OOlCweCkGEaVjnklozWBrYFASCfPHzMU21d+wHL2
	 U8mrl0t3p20kQ1Ek9dlJW1n09WwHZS8A93FLuSEBQ3iB8TJPW5l5JUDVy1y6/yN5ZpsTm
	 Zv/9OjdsPEXa1dQohvSr2QE1R5m7LgRAdxVfLnCda74IhfeT/+YxGYJygfxjTdVyK+826
	 s4WvE68praIRIJUyQZ9y/CVHkHowMWz5tVKC2Aile37ym9HEwkWvK8NvepazCP9DiNJaU
	 WlqX/kqqp/fmG/9FMdqZlXcZ2NlIYnDkoCtMzOBGQ+2TX/8ulsZeBmoAA/Q+SmAVQyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QaMlz7Et;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6EA9606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6EA9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QaMlz7Et
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8bef8d4fb90so160992b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:31:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165113; x=1797769913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ABxCVEfRKjlnCfnm8jydsVNTK72cC+nXqeLw4pVvaC8=;
        b=QaMlz7EtWUxC1pEb2HnR2qpGuMBNcwlD6Kf+RUkjGgIo+jG+oqZNbd9QWd9C9UDtHI
         XgSS2DKWEA5TVLXOoVPc/p114mwSf2ah7HBE/EjrHQ4B7BlSrle3/oggjuJ7besO2F5i
         GLry9dPlVa0o2qO79J9++sQ9kzn6j2GWa7fSbI7z8sn4Z3JFzPS09xaka0G/+iGdJpde
         5bdJnkH2jqYSqWSSdNSg/rBYubQ6xRpZlQXsUDNFq1To+A5UzaorK4nNhQFiZacZ8LWt
         6GDEdCV5tnRozli1tP7lX3jxsVDH7F1V6HAI2HaCBGKhYQdUa8CGAvkC2C7amfo+8A4c
         xgDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165113; x=1797769913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ABxCVEfRKjlnCfnm8jydsVNTK72cC+nXqeLw4pVvaC8=;
        b=vpW1Wf/R4Wx3dJnfRQtzGlFXpTrekzB90d2STJ+LCUizc5M8cGIB5QNGsnrcLDkOrh
         LhkQVbSO8Zw6gvcQFCJluZnUFP+FNcU0PQM94D652wxx5WKQjCt03CWRZkUGCAnE6GNu
         Q3fm5ORUIXSz86OCeisgY+h4phSQWt+c0LeK66pgSIahJXmHcXDOau+SzQaZU/QHGWi2
         D/VaPLWi1ZZh+HbtPZ1ZKqgTV2Y92uPixQYLp1748MQk+fgOonCgb8mOYWFyJijnMhSU
         ne4M+9N5BJC0J0iW2uE1NXkKardQcL6dFQPlr1z2/1t+2y4FWVo0cGbuGG74Na7U1mAQ
         xTkw==
X-Forwarded-Encrypted: i=1; AL+hErGIGcOXqj7tAH1gFQs928kSP6HTJnrs6s47cgzedUnEwAthC38fVmZZFBc5zmy2rxgOjLfiTw1cTYHipi8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGntNTOuDb0asgAe51K91SANyB2mk7kJRwrS5oPCqssdLhsPDsN
	08hgmt0X0AgKYP7QZ506F/zctVg6I0IeEk8+UhY7a8r/DgpTyJeDwmLY
X-Gm-Gg: AZFdTZcvHb9EAkiiJygzVNBX37FWZJmhZklLefviAzks4eKQSSKeHQHFLiTKISZa6c9
	DI0XROtzAgjksmUPafr5t0Tz6l26G8VNu74hXa3FJ3aljS6oJEYaGzvB8kguz7PMNYtObRron1/
	SN7Bb69/Zb1CigFOetJCGIQaIRZYs2IsjtnxfbyY7l7Fiel5mmtUqeamCtAs9h7ZnjRaHYss9e8
	cm6cJ2pcCUaqEK6+Xj/VbqDSQaxfYld7Wcqld/n57IGTmT30PYjFsh0bFQYYTvSlU/JRvBp8SKV
	xSdipMSjb3xkMHN/GiuWMxGnfYbJ9+G5IgahiSJvXwkFJrrv3MBYquNBhQjEMFBn1iEBXqOADdM
	D0m7isJ+4mxQePlSI4XKHxxRUJqiRzmTgoXdurxAD/cWNqU2EshAj4D9aS80Drovbevtddid/iM
	Ld9zB/ScKqMU6DxmMIyGo6R810m+flL2CYRZapW1V43N7lANP054fF2HIJ4xeXRJolYuvijEQj+
	EVG1pHMlyltclr0h96FKc0O98mVXMhakJdZwB3f7YocUfv4sHaJ1ALh8+fN/r9DJJwUGZkvRPX0
	AR0Lb9isbZJkzbdfM8gPCnNf6f4Zrd+7ikSvLB9fQOhNEQdVAOhSb3f5uHC901hp6y8ZUEo41CN
	rCK0=
X-Received: by 2002:a05:6a00:6b91:20b0:8a0:4f14:8a4d with SMTP id d2e1a72fcca58-8e89261a650mr6541544b3a.2.1797165113196;
        Sun, 13 Dec 2026 04:31:53 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4536098esm1385671b3a.43.2026.12.13.04.31.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:31:52 -0800 (PST)
From: Jiwoo Kim <arpe1618@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Anna Maniscalco <anna.maniscalco2000@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v9 3/7] drm/msm: Reject VM_BIND maps of _NO_SHARE objects of other VMs early
Date: Sun, 13 Dec 2026 21:31:26 +0900
Message-ID: <20261213123131.1149-4-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213123131.1149-1-arpe1618@gmail.com>
References: <20261213123131.1149-1-arpe1618@gmail.com>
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

A _NO_SHARE object shares the resv of the VM that it was created for,
and must not be mapped into another VM. It cannot be exported as a
dma-buf, but another file can still open it through a flink name. For
VM_BIND, the only check is the GEM_WARN_ON() in msm_gem_vma_new(), when
vm_bind_job_prepare() creates the VMA of the map. By then, the VMAs
that the map replaces have already been removed from the VM and their
unmaps queued on the job, so the ioctl fails with the pages of those
VMAs still mapped, and frees the job without applying the unmaps or
dropping the references to the unmapped objects. If the map was the
first op, the VM also stays usable.

Check this in vm_bind_job_lookup_ops(), along with the other checks of
the handles, before anything is changed.

The patch and its changelog were drafted with an AI coding assistant.
The issue has not been reproduced, and the change has only been
compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-264827@kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
New in v8, for the first issue in Sashiko's review of v7 patch 3.

v9: the error message only gives the index of the op, as op->obj has
overwritten op->handle by then, which Sashiko pointed out in its review
of v8.

msm_gem_vma_new() keeps its GEM_WARN_ON(), which no VM_BIND map should
reach anymore. Outside of VM_BIND, get_and_pin_iova_range_locked()
rejects _NO_SHARE objects altogether.

With this and the next patch, msm_ioctl_vm_bind() only fails after
vm_bind_job_prepare() has queued unmaps when a memory allocation in
vm_bind_job_prepare() fails: in msm_gem_vma_new(),
drm_gpuvm_bo_obtain_locked() or vm_op_enqueue().

 drivers/gpu/drm/msm/msm_gem_vma.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 27aaabf8bb83..c1f8a112d479 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1227,6 +1227,17 @@ vm_bind_job_lookup_ops(struct msm_vm_bind_job *job, struct drm_msm_vm_bind *args
 				   op->range, op->obj_offset, obj->size);
 			goto out_unlock;
 		}
+
+		/*
+		 * Check this before anything is changed, see msm_gem_vma_new().
+		 * Another file can open a _NO_SHARE object through its flink
+		 * name.
+		 */
+		if ((to_msm_bo(obj)->flags & MSM_BO_NO_SHARE) &&
+		    obj->resv != drm_gpuvm_resv(job->vm)) {
+			ret = UERR(EINVAL, dev, "_NO_SHARE object of another VM at index %u\n", i);
+			goto out_unlock;
+		}
 	}
 
 	*nr_bos = cnt;
-- 
2.43.0

