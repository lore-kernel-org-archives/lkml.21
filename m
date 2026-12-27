Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332128;
	b=cgB5lNE6o1sop180MKtB7tAsAfbQnMem02N0bnyeGpHkUOT9o3pHRF7Rppp5lH3qppwl
	 0rP5zSHNEdr1x1Fw7fxVdKN5Uqgt5sQDkBQWV0ve+e4Ll3vVnCJUMYAR6rmcp/CMnLCv/
	 8pEpnhee7usN4/1+o7Wofldb4JiYB15WQlVchAeuOdDtMpXFsfXm+D8So+AnpV7JcHR6e
	 f34pT/o7nma5/MVQt4Uu5hzD9gsA54S5rdoruDdCC92E1NhXYTx9it66/6Xj3/y7vNHVm
	 MTwMDLTFti4vtiB298sBod6zIpaZwIkLtlshPhxXi4yUUYkVp36spXXXdb0OrGNfmrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:Content-Language:Content-Type:
	 Content-Transfer-Encoding;
	bh=YuNyaO9VoJg76NkzKWPf9HO66jD1rGEsLT7DKpDWLtA=;
	b=tQI5Tp3DwSHJovkJp9xPh3nSuTvMjBPc8pn75nYNnEaJKxUgp6f8tAgTKWogUOOjEofr
	 ZUzsepGIDCNzQkahaQOjSzX6qZLzaLU6mQf/m25ZYjbbCZIymC26XoO4qRg3UfybejKVN
	 JzKdxHejOsfiK2iB6YBzc3cZL0UST7kZ9f2etEOyMzqy6nL0prbzJuuHjPwmNm9tzBFtA
	 rtPbZXk5pCiFAsGhW+neRWMs3YY1pp0llhrV8nNkOhbowVkL5g9aQ1chWTtebirD5GMWt
	 pleZe2ho6+vGd+CTg7qPOAOaGPbddYGpXrx27IyeX2SgW8//IJU1afn62fVtXd3AZ5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tXTU3A4h;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B580F606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 00:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B580F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tXTU3A4h
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-92651848f35so22248826d6.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 16:42:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798332127; x=1798936927; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:user-agent:mime-version:date:message-id:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YuNyaO9VoJg76NkzKWPf9HO66jD1rGEsLT7DKpDWLtA=;
        b=tXTU3A4hEjVIBO/epWGaLo71lz9w7ipPicQB6bb83HlfdyjJFl5J3AxXPowLR19eWQ
         CybOAh09N+6gNETYfBvN2M/jEP3cgZpklygTtkFHQohq8T1r137uIrJC3Gq0FswaV5vm
         vlEn2GZvjK0hKXedng9EYpgGhbFJK3OPI5RiTOk+eSzEfMh8SBO4rCDdBdQbq9UyQwOH
         MLy6MhmvdfmDR72CmV57a67LHuKTj2zDW4BFu0MMg3fD2J4zA4naaJ949YUwrNncPS1S
         olkh4dXUQtKHMAsztKN74ZVFQrnjvpCgf0hq0Y+Q6IajELCLwk1Bzd5U/HMwZOXq5ca0
         PiOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798332127; x=1798936927;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:user-agent:mime-version:date:message-id:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YuNyaO9VoJg76NkzKWPf9HO66jD1rGEsLT7DKpDWLtA=;
        b=1ia6+Sc3i5LnLl7TLi6HCFDMy+ffXx6ajebZyPXq3Q0Yo9K0MN40w1KGekIo54Dxn2
         d05oL8mLUXrnWuwvZdgljjbrVP5lo7XQj/LCSrXPUAUdPO/UMbf64CEQXhnPmxHuYsAb
         TY+xSo35WjdmvIp7mm0OJ0KK3HCH2UgQIUlKDYCqKMx5HeT7KakeFQI9QYZT3DNu6PG7
         rMZKuVntGu379zU6jBVW5SlFSu8N6P9BmbjAJ9CbBscb9Pssg4O9Q01sOuWu8AzFOCVQ
         Ki5ubYIodZi6eu9a5pEZubvBDYarNkudqjXpRyM5aBLVwIZ3IpP4H7MhlWZStfgYGcCB
         chpw==
X-Forwarded-Encrypted: i=1; AL+hErFvMz4a8DhxF7gqO2HcKeX8Qjz7L+fromyrkHnh3juLKgRM6FJgolqORNy59ZWJKeSwt4t5d0NkRPMkCAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHbw5KStrPgbUsW/gWMdZ2aaTOa1ZHF9plX/suIpG6zM01s9S2
	rM7+x2qWwslbN2X3LsZMM4sDlBrCLDtNBYWjrKh/OyQNxN4WBzIBlPp3
X-Gm-Gg: AZFdTZcA2uDCW2knnd86ZWiDkoRRZ10bs2zFrJiln42DARGZnJtN2ZXiTEDzna4sgze
	LCTYHjVTS8wDCopk99dTPlNM4fImbMs7Pj75lruJnIeOMb/Zl9UKLQw+3yascBYe8vNmb0wWdHd
	89P9RqcH+uCOwB57prfY7K21XuB4aVpg+QJjDc0I/XxSqjQ6ur9tJiMIEmTFmHL4k6ROThctUZK
	7mv9z+yadS0xJmDAoBDuT6XUO+x1i5pvRrZ1XK2MiF9WlSbDoWKkpCwSJJau1ZReFuUGfyDsmjB
	MdpspjSXQs8DyC37nKvg/PXHwwLnMxZxpHKiKLRNefuHK2o626bkC9vka2I0eIkp0BCx+geB1vI
	HUVbj8m74HvOcht6GwjEoUVemUpVlU2vPnSwR1aYTHypxYv3Bqc3kKDUQCMEp9IhpkUt7DJtfCq
	RI+2l6JP6EY9CZKxU1pLmdWoZKGt7kAWV6BDz2knBdeEfGLtVm0fFmCHxLCxe2XfOdQz9Yh8+DU
	Pw45h+497bP9HA6PY/WxV6giz+sg46zrrddB54LU8p7GYNQNWcI8UFC7HIfIGnbhqXy3b/58vIL
	CMNMXowaKbZ/x/bbwHvkSyGdWdaDQ0H5VCDozAUUQYrx9aCjzjPenM0OMSZZUqLcuoJ0Li3nNbG
	zkpkdNx+FB2VyjE93eUdLRfdaT6Q5U0vQxuavRvD5IbtH//MXLl+6dvz+1oHPtQMja1xgpLt0d0
	3WaeTy7/b4DyV6QHj/JKTcRGEETLPPs3R5N9o3vmrJ5MRpu1OHIbQK
X-Received: by 2002:a05:6214:87c1:10b0:924:a083:830f with SMTP id 6a1803df08f44-924a083837emr191233436d6.37.1798332126611;
        Sat, 26 Dec 2026 16:42:06 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca. [137.175.139.47])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-926608ba563sm63958206d6.11.2026.12.26.16.42.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 16:42:06 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <cf4cb481-f091-4696-b265-9fe3c63f799b@gmail.com>
Date: Sat, 26 Dec 2026 19:42:04 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH] drm/msm/gem: Don't unmap shared buffers from a shared GPU VM
 on close
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

GPUs without per-process address spaces (a2xx to a5xx) use one VM,
gpu->vm, for every context. msm_gem_close() tears down the buffer's VMA
in ctx->vm, so when one process closes its handle, the mapping also
disappears for every other process that still uses the buffer. Userspace
caches the iova, so the other process keeps submitting jobs with an
address that is no longer mapped.

With a Wayland compositor this happens whenever a client exits while its
last buffer is still on screen. On a Samsung Galaxy S5 (Adreno 330),
starting and closing glmark2 windows under Hyprland gives a burst of

  *** fault: iova=         6ed87c0, flags=0

at addresses spread over the size of the closed window's buffer, then
"hangcheck detected gpu lockup", from which the GPU does not recover.

When the VM is shared, leave the mapping alone while any handle or
dma-buf still refers to the buffer, and remove it when vma_ref drops to
zero, as is already done for kms->vm. The teardown has to be done there
and not in the last close, because the last reference can be a dma-buf,
and the VMA would then keep the object alive forever.

GPUs with per-process address spaces are not affected.

Fixes: 111fdd2198e6 ("drm/msm: drm_gpuvm conversion")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Olivier Pinard <OlivierPinard92@gmail.com>
---
Tested on an Adreno 330 only (Samsung Galaxy S5, MSM8974 Pro), on 7.3.10
with GPU runtime PM disabled: before, the GPU locked up within 3 rounds of
opening and closing glmark2 windows; after, 9 of 9 rounds and 40 more
windows without a fault. This version, on msm-next, is build-tested only
(arm and arm64, W=1).

One case is not covered: if create_private_vm() fails on a6xx or later,
msm_gpu_create_private_vm() falls back to gpu->vm, and the old behaviour
stays. Comparing ctx->vm with gpu->vm would catch that in
msm_gem_close(), but msm_gem_vma_put() would then have to do the teardown
on those GPUs as well. I can add that if you prefer it.

 drivers/gpu/drm/msm/msm_gem.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
index 6ee0e7d146..a91b985309 100644
--- a/drivers/gpu/drm/msm/msm_gem.c
+++ b/drivers/gpu/drm/msm/msm_gem.c
@@ -53,8 +53,11 @@ static int msm_gem_open(struct drm_gem_object *obj, struct drm_file *file)
 static void put_iova_spaces(struct drm_gem_object *obj, struct drm_gpuvm *vm,
 			    bool close, const char *reason);
 
+static struct drm_gpuvm *msm_gem_shared_gpu_vm(struct msm_drm_private *priv);
+
 static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 {
+	struct msm_drm_private *priv = obj->dev->dev_private;
 	struct msm_context *ctx = file->driver_priv;
 	struct drm_exec exec;
 
@@ -77,6 +80,10 @@ static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 	if (msm_context_is_vmbind(ctx))
 		return;
 
+	/* The shared VM is torn down by the last msm_gem_vma_put() instead */
+	if (msm_gem_shared_gpu_vm(priv) == ctx->vm)
+		return;
+
 	/*
 	 * TODO we might need to kick this to a queue to avoid blocking
 	 * in CLOSE ioctl
@@ -98,13 +105,41 @@ void msm_gem_vma_get(struct drm_gem_object *obj)
 	atomic_inc(&to_msm_bo(obj)->vma_ref);
 }
 
+/*
+ * Without per-process address spaces (a2xx..a5xx) all contexts use gpu->vm, and
+ * userspace of any of them may have cached the iova of a shared buffer.  So one
+ * context closing its handle must not unmap the buffer for the others.
+ */
+static struct drm_gpuvm *msm_gem_shared_gpu_vm(struct msm_drm_private *priv)
+{
+	struct msm_gpu *gpu = priv->gpu;
+
+	if (!gpu || gpu->funcs->create_private_vm)
+		return NULL;
+
+	return gpu->vm;
+}
+
 void msm_gem_vma_put(struct drm_gem_object *obj)
 {
 	struct msm_drm_private *priv = obj->dev->dev_private;
+	struct drm_gpuvm *vm;
 
 	if (atomic_dec_return(&to_msm_bo(obj)->vma_ref))
 		return;
 
+	vm = msm_gem_shared_gpu_vm(priv);
+	if (vm) {
+		struct drm_exec exec;
+
+		dma_resv_wait_timeout(obj->resv, DMA_RESV_USAGE_BOOKKEEP, false,
+				      MAX_SCHEDULE_TIMEOUT);
+
+		msm_gem_lock_vm_and_obj(&exec, obj, vm);
+		put_iova_spaces(obj, vm, true, "vma_put");
+		drm_exec_fini(&exec);     /* drop locks */
+	}
+
 	if (!priv->kms)
 		return;
 

base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
-- 
2.98.0

