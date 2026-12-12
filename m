Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070337;
	b=EEjA+U+NF2yV2aJYSAQwWQcdzmDUw7srIkiM3WugLvHz/N/9x98mHktisPVJDj81O5ZQ
	 XWWfQAylnnn39jtLapJ3uEozTOelzY2TayuBLnxSesmXYmyOOJnwJWrjzJC0VDNjoE2ZF
	 xiZNXNgewYO9QuJvHNHqsf+UnsDBRX97a0KdgKT9+2ZNoWcYDnSjXfyoN0SfY3CmIijud
	 HQJCna5cO18y35UD8puiHDTMjqouDZ2Fcphpsz+Bk4mYxsm6opyEdNux+75h274QegLMw
	 J7eOW6KuD4SSFuWMkwIM76SaqGC74M/eeuu90LEYwTuxvgtcIxS3vF8MfJu3lyfXr4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8n/5OWcP6rOqMHjAkL8WWS2tLRgZIAuCZvVye/DAIeQ=;
	b=qjUi8u6xURT9aeBskzirPdU55tZ9uUt/E6jWFWjTvaXgVytSIXZQ3JbIhdFBp/SyWPpO
	 R9tg38sWB2dXRanxMd0X+6JyM55Dnq1ONnBiR6ZSov+UYtio0Jt/jA9sdqhPX0fZH2Ri1
	 Y+JNtkMwZaO2mVburBsbs/psHMyfiB5OhvbNyttWPiofcX03H1YgeiQAwYUKUJ41Rj7MK
	 6ZtyAkkvNoMZe+WAA08mkBAIYgAoj7f6WIrYSa3UQ2khVPIkHZhu7VSNLHkfFpcrK4jWP
	 cwjFwdNoRLPY65MHMAF0LPOeSZdLqubXn1HQT2lTOac/RkkB4WLRmyrml2x2h7uC/xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GCGTLeqH;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D01060A2609
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D01060A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GCGTLeqH
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33c10faf6easo115775eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070336; x=1797675136; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8n/5OWcP6rOqMHjAkL8WWS2tLRgZIAuCZvVye/DAIeQ=;
        b=GCGTLeqHV1ap7lL4Ex7db9m5gmkc/degRlEpxZrCT2uxO4q6lldMlAV00Fw8xzWbMt
         u+u4vZ353fZACiPv0nenhgZtrfasGCXQlzoooJpgoHl8L4Loznu4LNnjg37ZHjxbqLWu
         8LwVx/Gn1hWQq4i+MN8mDN514/PNjgQsJPfD1m1OJ6+vC4bZJeD2W1Ja6a9NtpQPilWh
         SjGhQlml/vXOzIplhI8dj2Qoyhs2aqxVcoBHuWd3ucjLthBg0VI84e+f0kgcanhkR1Xl
         A2als0Eq4ilJjKlsoMXpgazOyGuqLTUF63rr57Ec0cC0bAZz3SVL7IBaPdF1XeyVRCoK
         Y3QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070336; x=1797675136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8n/5OWcP6rOqMHjAkL8WWS2tLRgZIAuCZvVye/DAIeQ=;
        b=GkqazOqHXC7x7KopgJ5gbJE/FhnbgtEaxTBgHL3Qa2j2GxfiOKxjz1EgIZuj/BEs0O
         wrsJD4MGrcstSiTzTnMyh/66JiXoSbq7Hdd4eMIIVKT0I/LdWz+sO+V+KVIzSkExxXay
         2pqSUphDBpWpXmnRF1q+u4Qjwh2yDfVsFRCuolhK1n3sT7kk+XuSkE94DjAEYU/6zq/M
         Da0EWnXXczgj9UtKRZPA0Kb8tJkW7jc5NLIln+8VDw1D1W/nq02FlbLJMf4byscLay/W
         KA/5DAA7+Nkml6Zv6oN000h5Vmu+k2yd/OnBWfNvnTCta2jCNCxHpG5BOOcMWqB2B4NB
         VXhg==
X-Forwarded-Encrypted: i=1; AL+hErHci89GCFYraQrU8C5X1cDzYW1GTvi/mc3WXc8Oye6KEaV31efMMZZbKsNU88v7kF0/pbyNEt7tFIQnJ2M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGW+sP8mBQAGuJsI/C2uHPE367it22W0kHzn2CeiGbiRZo0rmpE
	4Q7BDR8dYCiMj1WEjW1M2xLvIRsgx/xfmwjnI9Z8Pl3zCatNV1MBOAWA
X-Gm-Gg: AZFdTZer2ZUjjNS9gIKlzq4xXFMHTqMNt6tYKFkBA5Y67tjInEsasrSDcwPr7IRZSWk
	MPY9a49BdRu5dgBYhFeSEaKUf8jogKEIbVmb6EKbayg7pSwy0cEKwNxfhnvaKm1p39iDdjPU43R
	vrVT7A/S44Nvp7qkYmSVqlokj7ZchzK4dd5qiPoL1QyufOJzli0Mhl65nKNRMfOJyRHVOlFp1V3
	hOrRMfXM/VvZ05mch8Y8ntS+8LQYphtaqXaAbMBYJchCbnEVTydKtUQS5buelG2fMP63hq0zgl3
	30w1EpLwlW+jObN4b74ps0iQCLUqRQUNJ+geY9jv2zogFQNP+E6rIj8Xlxb1y4o3W/g8mfX3aql
	zhjBzZIzIzN1Oz4MG+RFxbEyMTejfL/2ujUabxu5mj1tKmRaralRxxxmdOcFSdaZBTWQQPkKuQO
	fuELWC5tcx5kOsEmEz6ipxUxui1Nn4VtFYiB7Dd99QaoI3RiAuke2YCv4HkNu5P/bwAFfLOw5wB
	0ceh8nkdmCsl4F6WmZl6BueyoCP3eFYEWkkevk87pR8bUiKQB6E3H0Mz3Hh33zaBiFEdFd19TVS
	SuYOUNcayPyUNhbqG/o2XvoSEhTVf5IjLnq8B+BFyqTmrERfWKFQU4BcipfTw98+7B5m+ngFwy4
	+en4=
X-Received: by 2002:a05:7300:828a:b0:36d:cd5d:d809 with SMTP id 5a478bee46e88-389f47d1e9bmr2180342eec.1.1797070335631;
        Sat, 12 Dec 2026 02:12:15 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm5482714eec.20.2026.12.12.02.12.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:12:15 -0800 (PST)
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
Subject: [PATCH v8 3/5] drm/msm: Reject VM_BIND maps of _NO_SHARE objects of other VMs early
Date: Sat, 12 Dec 2026 19:11:50 +0900
Message-ID: <20261212101152.1472-4-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212101152.1472-1-arpe1618@gmail.com>
References: <20261212101152.1472-1-arpe1618@gmail.com>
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

msm_gem_vma_new() keeps its GEM_WARN_ON(), which no VM_BIND map should
reach anymore. Outside of VM_BIND, get_and_pin_iova_range_locked()
rejects _NO_SHARE objects altogether.

With this, msm_ioctl_vm_bind() only fails after vm_bind_job_prepare()
has queued unmaps when a memory allocation fails: in msm_gem_vma_new(),
drm_gpuvm_bo_obtain_locked(), vm_op_enqueue() or sync_file_create().

 drivers/gpu/drm/msm/msm_gem_vma.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 27aaabf8bb83..10464b01a37e 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1227,6 +1227,18 @@ vm_bind_job_lookup_ops(struct msm_vm_bind_job *job, struct drm_msm_vm_bind *args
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
+			ret = UERR(EINVAL, dev, "_NO_SHARE handle %u of another VM at index %u\n",
+				   op->handle, i);
+			goto out_unlock;
+		}
 	}
 
 	*nr_bos = cnt;
-- 
2.43.0

