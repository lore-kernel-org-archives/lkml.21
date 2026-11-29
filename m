Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795915084;
	b=i/a6wnW4IhVaQSNHBnrouFR7B5349KmL+obb/9i9jKBrhQUUkOY+9rjNeiJmCiP2S1ow
	 m+DSH4zDkz2a3XLRKrbeBotajEZ4dLMv8tKJKUCrRK4nQArS8DaU9H/ESgiCHYnOkREXb
	 I+iwJYho0Snh0rzjb3JNINlGpHgA0S1TrK3oG4PM8VB9V1JDYRLLFCUVtNA9D9w6/jdrP
	 RVS4zmYAOlihkwD+TOrkWO6F2uL/CxJ6wE6r81JMQG76q2CX1O/RDumzNQOcEOwWc8/7q
	 +/poMMjDCbfdJfVcmyvwfz39sgyYCFsXM3ImeGTEKYgtiJVWpSa/ZXpnNeORGRwejsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795915084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tl4kIay33mipDRaM61u+EywfGNCnygE2i6xUjT3lGA0=;
	b=i2Ty5mM1BXSz2L7P17tPbeyt5u5uc0gPhm3GUgb8lrnCVF6PJa5+5gNrcHy9LLAK0S22
	 RDOm0UwUbqBRZKZfXa5ucgHbbW65Lrs0Z4w1Re4zhju4XBqP+QIyMBi8hqPiRN/mnl7qY
	 g/tLmR+lVoMb+fdF6bSAfAdpLQkTCobm6dkxJd+my4AEwchtE6lP2AlVjAZbnxDPOmNf+
	 AWGrE4RUZNnfY4SSxOUfdprS6YXiWcTWOf8C9HdcPWxItdR9M2+8huzsL9y1bo/fitAab
	 8V83znb9RGU2yygtQ02T2qaDqIp/F37UwD1l+9XGO1PsSBdo4kWdL/9FqF6o7tNDrNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhWbmxw5;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B19DD606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B19DD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhWbmxw5
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so76025475e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:18:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795915082; x=1796519882; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tl4kIay33mipDRaM61u+EywfGNCnygE2i6xUjT3lGA0=;
        b=NhWbmxw5iyHTJAQ9BwePbHyBLWawr3hneYR97PJCL1gEZnhSlwFZpLHs27HWCHtbvc
         xeoLkqG7m/ZxZEsXDgWvdyXe8QnQhM/XnY+aes5stsj9Kxl7tQFEdg3siqQlZsKiII8s
         c9zyjNnkr7t4bQZUjMTxWIdzHAfMBeo1n072hsXqHErVQrNjM9wl/vMbXkLE3CV3Ep2f
         ztZDLqLitXt/kBhHkq8E4rynjSkLML87QeuHBGbvA3e1+SgW67D9dzUbjI/ceiO2u8IH
         vRflaL/MZnTZcsO2TzaeugxB+kRgM0XzrZfuDlvwsnsW72U5qqnz6nB/GRnxk4wO8QZE
         vkJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795915082; x=1796519882;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tl4kIay33mipDRaM61u+EywfGNCnygE2i6xUjT3lGA0=;
        b=k24s07BZRaXMN9CNoQaWUo3dj1Trf7jJMnVyeFGxe/jSDEYJd/IG4xnGVrR+KNiE+e
         Ttk72Pcz7kVtxSQHhWYIXgPoJgzwhwMRva93YcQgXtAgHI92XBsP6A0YXYn9IAc5Bs2b
         Ic7Zv9a3Wb4RX5Ef8yR9lpQ5YCMalCcrWTXmM2GnXjpzhkB5ADnT6rwT+J2+bIZ8Bh0e
         tfFoXco3yWfIWtO5mcFMpQZ9dXUzC/Te/+1STg+69NKbw6vJ/s1weSym9O8mlo7Ni88q
         lyU1xXxdR/aphSBZ0Gwul2Sig0nGBa1R9y7c7SXJWWkts5GBdgWN9JnfGfI8R4rt4qI1
         XM0w==
X-Forwarded-Encrypted: i=1; AL+hErEnxqtF4gPBo6MDGBSlkIiMNXg2vMCtDoK+LRhgAUXECWo631WsX9aNUt+qmXsSXAIVsxU9GE78RmhAMP4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7kj5qQgWeLSXkkL0PFr9H0mP8ASBDCIAKtj6nRWc6CZgANTWT
	Mmlqc9LfkUKeFnDetEYOisbtZN1tyikmzzbwfDTUe7bDflBSOgAsroxhw7GSwgtzAm/NCw==
X-Gm-Gg: AZFdTZcQYKCUizfa07BoOntZUji2bfTbXd6GrVsrbeQz0Lp/6HnmoZlsuNlLhLXQA7I
	7cek14FiZXfjm49ajtcz2R34HXvANXhYq+lQWys2cGq8dT3Je1ZBiKW605FhIryI6soyEDKKNju
	ky0aCmMY1GkX267m7LLkrwCr1N1MoFO01qWSR4ZwdSOeMR+WMCyQiCvBOMCNncNWJhp8lLjD8GL
	iNtV9rG2XB8Jsrku4XNPaEEDMXSgvTN9ONYBdIBUvwskuD3srKh4F88zLXcrrR5P3Urk4Ywgs3u
	QGNGE/V1itMjLrddt2cIDKIfF4Z3y/5ypp7/5fcYLplE4/tExz9NKoBU4FI2SIx+RIUHY/AG1Fz
	JEP11zyT0p5rGSkuwF0KJr3N36AMySP8D3dKoikDz9iHZWVP1i6Ovqg+3OivrOWqckhdPNUFwcv
	POadUwchOgQT8iiic7P9PmdMwbkmHNEufY5edAxIG0LKgWedw/0Lmt66rS2LXn+794mrn10rzPq
	7zkJLNctAjnk7oJasvIdEGqmmU1DIxJXcqQUs5lGcAMtOFqqgmrz1Dz3PFnE+ZGeOmByCyt4KhH
	m5OfDfdTooiFNoJ4HGeBKu5sZ7gdanvNmz8zimydrwsqgfILL3H1bOZgWNosH/mqtwtrvaV5y6b
	o
X-Received: by 2002:a05:600c:468c:b0:4bb:6d61:af7c with SMTP id 5b1f17b1804b1-4bb88944bf5mr572834705e9.35.1795915081911;
        Sat, 28 Nov 2026 17:18:01 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884ab091sm1125159865e9.11.2026.11.28.17.17.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:18:00 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] drm/msm/gem: defer shared GPU VM teardown until last VMA user
Date: Sun, 29 Nov 2026 04:17:58 +0300
Message-ID: <20261129011759.1025516-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129000944.986285-1-vlwwwwww@gmail.com>
References: <20261129000944.986285-1-vlwwwwww@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
vma_ref drops to zero — matching how the shared priv->kms->vm is already
handled.  Check has_vma() before waiting on fences or locking priv->gpu->vm
so GPUs with per-process pagetables pay no extra cost.

After waiting unlocked for fences, re-check both vma_ref and fence
signaling under msm_gem_lock_vm_and_obj() before calling put_iova_spaces()
so a concurrent msm_gem_vma_get() (or a get/submit/put cycle) cannot race
with teardown.  Also re-check vma_ref under the lock for priv->kms->vm.

Fixes: 111fdd2198e6 ("drm/msm: Add drm_gpuvm support")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
Changes in v2:
- Re-check vma_ref after the unlocked dma_resv_wait_timeout() and again
  under msm_gem_lock_vm_and_obj() for both priv->gpu->vm and priv->kms->vm
  to close the TOCTOU race with concurrent msm_gem_vma_get() (reported by
  Sashiko AI review).
- Re-check dma_resv_test_signaled() under the lock and loop if a new fence
  was added during an ABA vma_get/submit/vma_put cycle.

 drivers/gpu/drm/msm/msm_gem.c | 60 ++++++++++++++++++++++++++++++++++-
 1 file changed, 59 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
index 6ee0e7d14..191089304 100644
--- a/drivers/gpu/drm/msm/msm_gem.c
+++ b/drivers/gpu/drm/msm/msm_gem.c
@@ -53,8 +53,23 @@ static int msm_gem_open(struct drm_gem_object *obj, struct drm_file *file)
 static void put_iova_spaces(struct drm_gem_object *obj, struct drm_gpuvm *vm,
 			    bool close, const char *reason);
 
+static bool has_vma(struct drm_gem_object *obj, struct drm_gpuvm *vm)
+{
+	struct drm_gpuvm_bo *vm_bo;
+
+	guard(gem_lock)(obj);
+
+	drm_gem_for_each_gpuvm_bo(vm_bo, obj) {
+		if (vm_bo->vm == vm)
+			return true;
+	}
+
+	return false;
+}
+
 static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 {
+	struct msm_drm_private *priv = obj->dev->dev_private;
 	struct msm_context *ctx = file->driver_priv;
 	struct drm_exec exec;
 
@@ -69,6 +84,15 @@ static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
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
@@ -105,6 +129,39 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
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
 
@@ -112,7 +169,8 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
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

