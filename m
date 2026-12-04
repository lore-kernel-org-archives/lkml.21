Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425867;
	b=dnVE00tJNdOcszXGbKRJ9qcisajrwxyBFoixB6quAmdoGoVDME3lzV1y9FvHN6Gbx8UL
	 By11PbZSigd8yMyW9aNtl78PTMj7BbtlhiuKW+KIF+C7QIOicKCjT8XHBEkoMvCcuBP3d
	 FzWALI/tuqUlqmfDYIQ5KQF4YHFHABFw/8Tk/kzwJpK4PF5d8cx8MJH49K8OI3pbNLg5n
	 mU2QlU8IzWWIF5ApBXyeaOgp6iMhOHG8vHewyzjy5Ri5JDLB0kh42TGXrpYyUd5cENYwj
	 guOsl1CMDlYEaaM27I0XmRO9+cYKIo+PW5scJkLWRvQYrSiyc8orvixQQItsIl1VzZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ti5jXHhgcMUfDFget8qpzo6hdaxER6DZ39hX9J8tyc4=;
	b=NCBuykONfkPbh7IsjSqVE8C6kAvPk2iqdafH+fD0CQ4QKYXWPzwcqasYHE7MMgAVGrwG
	 9OSn0NWqxqiPLwhoCqjm5hEml/RwTGc5vbgGWgC8N8B2UKXw0SVkdyfH5wCgkpMN/+JR6
	 obl9G1GG6e8QdTsAjYAmICkSEwcVYMScoNYlN8OmX8ZiNi1HxKo5+ow5YshOJqeih1kGD
	 8BmuCQaJX/QIhkQM8dVlTqGko+x8FNg14GL9wmJeFi67XZtniF4nDeom+3BiNEcB9W3QL
	 Fc+E4OkPrRTDmlFMpHS1A7vMyc0dlkUMi9VxdCCaH6cHfH7B2FuqhtaLagV7YJmsEpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ixfnJeZ1;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3947606A332
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 23:11:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3947606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ixfnJeZ1
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e09aa5264so911626f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 15:11:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425865; x=1797030665; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ti5jXHhgcMUfDFget8qpzo6hdaxER6DZ39hX9J8tyc4=;
        b=ixfnJeZ1pZafhZOsGuxagPNmzjFM/i8XpB/M9uDpOUvBEIGn1cJqNMWHmuZgZb3v5b
         OoXnrreHu9LC2keQ28oRpLwt5kyn2sOpCq388QDTFjFidTMDQBWoryJbW0kkoE0Y0yeg
         AWAKNdP351DZXvseYuIVUS0GdDCJqsiZ5RCZve0FwCKT4aMZdThF0UuMVd9f5V6s8D+9
         lxtsCbFsRVrIYBjDTTJhbOS6LBp8uVKlZNJ/T0yRcK4eaNRzmd89fDlowJnWzruZw5+p
         b9HS90l4rAyZ3lDNjt/q5Y6WFmbpss1h9JDXo7I00NMWRbn4lYhF8uDGsARIjz4+BUUt
         W+5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425865; x=1797030665;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ti5jXHhgcMUfDFget8qpzo6hdaxER6DZ39hX9J8tyc4=;
        b=eIanQ36ZzXPpY9QsICQ9Bf/XN297OUlu944Y+KbdqXszw5I4UiFfZQU4mlP57vZQwh
         EWiVCv9bZMKCoPC3RhpuCIw3p1w4pZgXX9jfrBgHvpY5YG7MM6H3RZw1r9RG6aEovWjf
         Hd5zpxkJUwrrXlof3GwyF/qkrme7/Q3SCfgwj4LdkqXjI89nonCP3OT1DaJk7JQ39a/U
         jyX+4YLR833jKuZhhRWu8Ryd9rMABk9LTBHt2JCNVFKgaTiCxQ4thTOgMHzWrUCfpW8L
         10WVy/RNUSGL9Y+monTZUyxeuQy36zPHm551ZiTLYF67nDGE648s4LirvymN0sxAY0Ag
         eECw==
X-Forwarded-Encrypted: i=1; AL+hErEfEHWAbqp9Mqe0LKkzeNe4JnnGZe5GO0HLlO6pmI79qtr9w1vEjaE1TR5Twn5b2kqozwLWuwofhZ1G/rE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/4aXYiwm0yh2UA0hF4EiygYfJ4QHP7I2fjYagbrpuTMvFbE7X
	v/9UKiR3OhJm3ETb23PCNVlLpm6gD+G6+ppAMcWV7Fp/T71TQ3lh9W9V
X-Gm-Gg: AZFdTZdHC6xQLluUasRD1lVp/hzexCzxM4XbZIMQDbFmq4MrmltnfzmTvpRsX6SaLLm
	yYswWOLCzMx0yPuhP0wST5mBQzU7BoFtswl+DqbH7urtK1tU9jaGkoEnNezdqIo+nnntAieOgi7
	iMZDIFifkcC5gFzizhGl+AZ3+16wxUiIbFg2X4CZm58pl54qIEg81z+4LfbOJPLf0QHXftVrdWK
	v+ZE/gfW2g7Dheh0RmP6FHn9XMMPcq5ydVIyhExR6z7niHHs3qHgIlA2bjDM1KvMwA6bk3+RflM
	5il4OiYz//atS6TrWxdRDZP83kavLAoeGjCd8LxNgRasqpX/n99KIhFImuj0J7SQL22iHV0xvw1
	96JXqGnEdgHARIY9LHeS16uSrpxnaNx5Dt8ekMDdQ6rR5YkLcwtNTds1+2zHgXuXsv65RKCXwIX
	UEfM91styG75SlMpaWcskN9XYEQfNFghqE5vHWsou6LEDQldSbz6PaY4kveTqO7ZKlyhaxSdDHr
	ZIairqRvUOWEolnJOqyh2wzX2YDImltFruLLI57mB5bJFAW9dV+Lm3reGbGvfRCLw6OjL/g46Iy
	ZTSJq6HQqiOBZfoB/NNzbMDaV49fUgp8qZUYQOttR6fhZ2xxBid0FXUDpEp+6wuy3F5cIHD3gXF
	7CbPF3757L/vRJshxxko4
X-Received: by 2002:a5d:594a:0:b0:4a3:d77e:4659 with SMTP id ffacd0b85a97d-4d1e2b0795amr4536410f8f.6.1796425865408;
        Fri, 04 Dec 2026 15:11:05 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm7707857f8f.28.2026.12.04.15.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:11:04 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/2] drm/msm/gem: defer shared GPU VM teardown until last VMA user
Date: Sat,  5 Dec 2026 02:10:57 +0300
Message-ID: <20261204231058.699120-2-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204231058.699120-1-vlwwwwww@gmail.com>
References: <20261204231058.699120-1-vlwwwwww@gmail.com>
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

On GPUs without per-process pagetables (a2xx-a5xx), every context shares
priv->gpu->vm.  When a buffer is shared between two processes (for example,
an app and a compositor via dma-buf), closing the handle in one process
calls msm_gem_close() -> put_iova_spaces(obj, ctx->vm, ...), which tears
down the single shared GPU VMA while the other process is still rendering
with it.  On Adreno 306 (MSM8916), this triggers continuous GPU IOMMU
faults and display corruption.

Skip the per-handle teardown in msm_gem_close() when ctx->vm is the shared
priv->gpu->vm, and instead tear down that mapping in msm_gem_vma_put() once
vma_ref drops to zero -- matching how the shared priv->kms->vm is already
handled.  Check has_vma() before waiting on fences or locking priv->gpu->vm
so GPUs with per-process pagetables pay no extra cost.

After waiting unlocked for fences, re-check both vma_ref and fence
signaling under msm_gem_lock_vm_and_obj() before calling put_iova_spaces()
so a concurrent msm_gem_vma_get() (or a get/submit/put cycle) cannot race
with teardown.  Also re-check vma_ref under the lock for priv->kms->vm.

Fixes: 111fdd2198e6 ("drm/msm: drm_gpuvm conversion")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/gpu/drm/msm/msm_gem.c | 58 ++++++++++++++++++++++++++++++++++-
 1 file changed, 57 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
index 6ee0e7d14..aac5926fb 100644
--- a/drivers/gpu/drm/msm/msm_gem.c
+++ b/drivers/gpu/drm/msm/msm_gem.c
@@ -53,8 +53,21 @@ static int msm_gem_open(struct drm_gem_object *obj, struct drm_file *file)
 static void put_iova_spaces(struct drm_gem_object *obj, struct drm_gpuvm *vm,
 			    bool close, const char *reason);
 
+static bool has_vma(struct drm_gem_object *obj, struct drm_gpuvm *vm)
+{
+	struct drm_gpuvm_bo *vm_bo;
+
+	msm_gem_lock(obj);
+	vm_bo = drm_gpuvm_bo_find(vm, obj);
+	drm_gpuvm_bo_put(vm_bo);
+	msm_gem_unlock(obj);
+
+	return !!vm_bo;
+}
+
 static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 {
+	struct msm_drm_private *priv = obj->dev->dev_private;
 	struct msm_context *ctx = file->driver_priv;
 	struct drm_exec exec;
 
@@ -69,6 +82,15 @@ static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 	if (!ctx->vm)
 		return;
 
+	/*
+	 * Without per-process pagetables, all contexts share priv->gpu->vm,
+	 * so tearing down the VMA on handle close would break other users of
+	 * an imported/shared buffer.  Leave it to msm_gem_vma_put() once the
+	 * last user is gone.
+	 */
+	if (priv->gpu && ctx->vm == priv->gpu->vm)
+		return;
+
 	/*
 	 * VM_BIND does not depend on implicit teardown of VMAs on handle
 	 * close, but instead on implicit teardown of the VM when the device
@@ -105,6 +127,39 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
 	if (atomic_dec_return(&to_msm_bo(obj)->vma_ref))
 		return;
 
+	/*
+	 * Without per-process pagetables, every context maps the object in
+	 * the shared global GPU VM, see msm_gem_close().  Drop that mapping,
+	 * and the reference it holds on the object, once the last user is
+	 * gone.  Check has_vma() first so GPUs with per-process pagetables
+	 * don't wait on fences or lock the global GPU VM.
+	 */
+	if (priv->gpu && priv->gpu->vm && has_vma(obj, priv->gpu->vm)) {
+		struct drm_exec exec;
+
+		for (;;) {
+			dma_resv_wait_timeout(obj->resv,
+					      DMA_RESV_USAGE_BOOKKEEP, false,
+					      MAX_SCHEDULE_TIMEOUT);
+			if (atomic_read(&to_msm_bo(obj)->vma_ref))
+				return;
+
+			msm_gem_lock_vm_and_obj(&exec, obj, priv->gpu->vm);
+			if (atomic_read(&to_msm_bo(obj)->vma_ref)) {
+				drm_exec_fini(&exec);
+				return;
+			}
+			if (dma_resv_test_signaled(obj->resv,
+						   DMA_RESV_USAGE_BOOKKEEP)) {
+				put_iova_spaces(obj, priv->gpu->vm, true,
+						"vma_put");
+				drm_exec_fini(&exec);
+				break;
+			}
+			drm_exec_fini(&exec);
+		}
+	}
+
 	if (!priv->kms)
 		return;
 
@@ -112,7 +167,8 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
 	struct drm_exec exec;
 
 	msm_gem_lock_vm_and_obj(&exec, obj, priv->kms->vm);
-	put_iova_spaces(obj, priv->kms->vm, true, "vma_put");
+	if (!atomic_read(&to_msm_bo(obj)->vma_ref))
+		put_iova_spaces(obj, priv->kms->vm, true, "vma_put");
 	drm_exec_fini(&exec);     /* drop locks */
 #endif
 }
-- 
2.43.0

