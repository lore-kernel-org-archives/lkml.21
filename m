Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398859;
	b=sTnVdp6KNqeN0FZoCjA+cZckVLt0Epxh5hqMIfWWjcBtiBsAnQYyR7ol4otXlpafxRqs
	 KD3Yo5GAR7YlrhXqgIfC7f4McY66iTGM3BDAvszMkFa+pR2uyaV8UhRdLXN2+uaG37DmD
	 t87oHDARNrtiqAq75wAyLHY/ZBLdWDuESJyCeX7c3ubquGRuclYNie9FrEBcFSZxBQ0Ls
	 tMRvN3K3kOVrnA68KFHNT+aTaq/cxmodQ7zNwic7o17qdV5GyOdVylpw5305gR4X88YA2
	 bXvKgVALGB8bNCm9B8xrsQAFuBVWeJ5fZ4he9ojB+pQifRBXvhFiVwkNEI+9Groo83Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VLnUbzQPI6x4fv0JuwMXQwNN60EKYbXh9SGWQCwkJP0=;
	b=L+ZCBkEud8zkTpForWQc6xOhXcBQ/1i1JOPjEDIizRi1/Sz4WWnliA9VZUM03ho4ylH4
	 uCFLt2+uzIano7QY1VpDckBLqS+xeTGCk0F6mvA0KbLSf5ouAAjuPFnOUf+lMdhID7UZd
	 MEmMbnp/D7HBBleG+LhN5QRF4Jh8Q4OIAN0kSYsPK4XhCemXGXiNDqbY2lfocdILn3jJd
	 HLkvdWLKUZ0UohT5teZhQhQHWRhOSF/u7Xi9KjZTcwgzfwSUMIYnjvUcl4+w/veETjP0n
	 +5d6Btb0JqCdQFWN6JTrFt7mT0hxmngXZSxnRGWJQL/fVv+vOfXGeGbGnAfXS8xGg3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CpEISYpK;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57037606A33A
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57037606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CpEISYpK
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cded3aee68bso789136a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:27:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797398859; x=1798003659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VLnUbzQPI6x4fv0JuwMXQwNN60EKYbXh9SGWQCwkJP0=;
        b=CpEISYpKocS/nC3pxVSjKu7s2wcy21Nbd4n+KwZpboKNl4yaPUWgwWd58+zFMHlzTK
         rN5QwrER7lidLV7c/UTM9mAHDqFX5Vgow8s9XRgzvjVCJn7w2qbALDIz529XQf5G9UhR
         hvfvEAnctUMLQ8BKQqtkcmleZTcZFYNnYqKhnBLGiFhxOvm7EGBxflDEQV65tQ34U8VR
         u6dKtvMtTnXJ8VPCCQEquXSTHs8SemeYqXunDTkJoC8t9vcN97VYqzBUkM/GFZnAekyR
         FdiywoxISDXivrMBobbl0fXbN3Cgls5W7FF3ikWzibiNXgXQIQ0yFCZpo70t0zPZoIAu
         X8dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398859; x=1798003659;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VLnUbzQPI6x4fv0JuwMXQwNN60EKYbXh9SGWQCwkJP0=;
        b=HEXK6MzoVhVvMNBtdUGfMszkK1kOMwqV3N328RI3R69RI30kQblHnQoQaE1GduVOgk
         lJ2Gb0QnXo+cWG8ZtNSbcFWxk7S343HTlNALd9syzsUK1Zz0t8eqbCke/C8DSb7Z4ab3
         FumLD4dkpskdlwTKa25D1m3JVyqg/r4JabKbIMhKVTi9AxUZwnyL34sHJS4DaMzxQaAv
         +UVvKfiEhETUjBDanOxABydS9haxr3awfm3GIVXhh3iN1fh3NtUkbKu5+ykvtr6Wb+oN
         KDHAK9scwNaP0iXuShF5jvCGzimcmiLFjr3gwjZVYVS0rCGSCOwQw9lslz9IWQKPofG7
         M5BA==
X-Forwarded-Encrypted: i=1; AL+hErEiDVN0KHXwfl0XvdC1PHqnfNfVAHpIevJSaAPkeGtN70XrCQfynvB3xdZ74Dqa8Vr8UT6f5Ixc+MXtrRw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLpJMGatwIZwEQjL/PixhGi+QzVHjYTiDw3Rv8tSlq9/O4RzIC
	lAcz2JMCIwuJoqqpyyUz5Qs4f9xXzRHq4BUKTTZ4FWTuEKepyfmkPA6w
X-Gm-Gg: AZFdTZdDnUnXU+99SkfHe3UBB9XdOE681eX4YcglxG4CZkFhtafutCievEvkf8grRHd
	SkNIE/2VeGyJE7xbh5ZIrGuEnj/NUTpE+luiRUmNB45eJlN/4RxuqFd4p8krttv9hwU8Lf913NM
	4I66nU5ImLKw2bJ2EYpEV8bbrRtZcJ9xNwgXsD1LwjrK8+oaS1ayaOvS1SLtgiLtelDprLY13Bj
	5QjyAqmXn0lhmf8dhn2iy3bWakBPV2rp0NDYBCAQGfp+8IjBKynVDPwCRmIlQ3HpXif4xVpdLvi
	+ZoaI+R+gU1YgJkTsuVm/WqeIjNh91O0QUvaJ/YRjBrdCr3KCKLtV3bT992vBfeZao5BUz43DRD
	6Itj+2BtPK6cUyuHlDvd6DnFUJRbWHS9TixcId5rdYmH4JGHmyrM1m3C3TWOlY8KI/iTJvP1Y8g
	sGKsz21FaQWRrl38bPLN7g4FvGyIN/AGlGJzEZms3V6ga8AhMHnvNid3zXs2NSH/IjVD45umOuB
	HGNeKwFIj3IXXR6u/dIiy+G4lINSnySiU2LWxfOIATAt6nlQvUoG4iNQDQVzBPmyuGaQHvcjS8c
	fhWZiMZ71fOcB8zvXEGWSwU4XzSqcHFbxg+TXiLYYNf2JgddgzgjGgTSNIiVfkg4M8nMaJ7ilX+
	IDvn6raoGkZV/dXGT
X-Received: by 2002:a05:6a21:2c03:b0:41d:4d16:5760 with SMTP id adf61e73a8af0-4286538f9a4mr837896637.42.1797398858611;
        Tue, 15 Dec 2026 21:27:38 -0800 (PST)
Received: from localhost.localdomain ([2402:1980:c2e1:5b12:1c5c:aa80:12b8:7870])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm1159236a12.26.2026.12.15.21.27.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 21:27:38 -0800 (PST)
From: Dracen W <dracen1111@gmail.com>
To: Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	=?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
	Rob Herring <robh@kernel.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Dracen W <dracen1111@gmail.com>
Subject: [RFC PATCH 1/2] drm/panfrost: factor out BO lookup and job creation helpers
Date: Wed, 16 Dec 2026 13:27:01 +0800
Message-ID: <20261216052702.79263-2-dracen1111@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216052702.79263-1-dracen1111@gmail.com>
References: <20261216052702.79263-1-dracen1111@gmail.com>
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

Decouple panfrost_lookup_bos() from struct drm_panfrost_submit by
passing the userspace BO handle array pointer and count explicitly,
dropping the unused drm_device parameter and switching to
u64_to_user_ptr().

Also extract JM context lookup, panfrost_job allocation, and
drm_sched_job_init() from panfrost_ioctl_submit() into a reusable
panfrost_job_create() helper so a new timeline-capable SUBMIT2 ioctl
can share the exact same job setup path without duplicating code.

No functional change to DRM_IOCTL_PANFROST_SUBMIT.

Prepared with AI assistance and reviewed against Linux 7.4 panfrost
internals.

Signed-off-by: Dracen W <dracen1111@gmail.com>
---
 drivers/gpu/drm/panfrost/panfrost_drv.c | 112 +++++++++++++++---------
 1 file changed, 69 insertions(+), 43 deletions(-)

diff --git a/drivers/gpu/drm/panfrost/panfrost_drv.c b/drivers/gpu/drm/panfrost/panfrost_drv.c
index 91acfa1..8ea0e6a 100644
--- a/drivers/gpu/drm/panfrost/panfrost_drv.c
+++ b/drivers/gpu/drm/panfrost/panfrost_drv.c
@@ -12,6 +12,7 @@
 #include <linux/pagemap.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
+#include <linux/uaccess.h>
 #include <drm/panfrost_drm.h>
 #include <drm/drm_debugfs.h>
 #include <drm/drm_drv.h>
@@ -178,9 +179,9 @@ out:
 /**
  * panfrost_lookup_bos() - Sets up job->bo[] with the GEM objects
  * referenced by the job.
- * @dev: DRM device
  * @file_priv: DRM file for this fd
- * @args: IOCTL args
+ * @bo_handles: Userspace pointer to array of GEM BO handles
+ * @bo_handle_count: Number of BO handles in @bo_handles
  * @job: job being set up
  *
  * Resolve handles from userspace to BOs and attach them to job.
@@ -189,23 +190,22 @@ out:
  * failure, because that will happen at panfrost_job_cleanup() time.
  */
 static int
-panfrost_lookup_bos(struct drm_device *dev,
-		  struct drm_file *file_priv,
-		  struct drm_panfrost_submit *args,
-		  struct panfrost_job *job)
+panfrost_lookup_bos(struct drm_file *file_priv,
+		    u64 bo_handles, u32 bo_handle_count,
+		    struct panfrost_job *job)
 {
 	struct panfrost_file_priv *priv = file_priv->driver_priv;
 	struct panfrost_gem_object *bo;
 	unsigned int i;
 	int ret;
 
-	job->bo_count = args->bo_handle_count;
+	job->bo_count = bo_handle_count;
 
 	if (!job->bo_count)
 		return 0;
 
 	ret = drm_gem_objects_lookup(file_priv,
-				     (void __user *)(uintptr_t)args->bo_handles,
+				     u64_to_user_ptr(bo_handles),
 				     job->bo_count, &job->bos);
 	if (ret)
 		return ret;
@@ -287,16 +287,67 @@ fail:
 	return ret;
 }
 
-static int panfrost_ioctl_submit(struct drm_device *dev, void *data,
-		struct drm_file *file)
+/**
+ * panfrost_job_create() - Allocate and initialize a panfrost job.
+ * @dev: DRM device
+ * @file: DRM file for this fd
+ * @jc: GPU virtual address of the job chain head
+ * @requirements: Validated PANFROST_JD_REQ_* flags
+ * @jm_ctx_handle: JM context handle (0 for the default context)
+ *
+ * Return: Initialized job on success, or an ERR_PTR() on failure.
+ */
+static struct panfrost_job *
+panfrost_job_create(struct drm_device *dev, struct drm_file *file,
+		    u64 jc, u32 requirements, u32 jm_ctx_handle)
 {
 	struct panfrost_device *pfdev = to_panfrost_device(dev);
 	struct panfrost_file_priv *file_priv = file->driver_priv;
+	struct panfrost_jm_ctx *jm_ctx;
+	struct panfrost_job *job;
+	int ret, slot;
+
+	jm_ctx = panfrost_jm_ctx_from_handle(file, jm_ctx_handle);
+	if (!jm_ctx)
+		return ERR_PTR(-EINVAL);
+
+	job = kzalloc_obj(*job);
+	if (!job) {
+		panfrost_jm_ctx_put(jm_ctx);
+		return ERR_PTR(-ENOMEM);
+	}
+
+	kref_init(&job->refcount);
+
+	job->pfdev = pfdev;
+	job->jc = jc;
+	job->requirements = requirements;
+	job->flush_id = panfrost_gpu_get_latest_flush_id(pfdev);
+	job->mmu = file_priv->mmu;
+	/* Ownership of the JM context reference transfers to job->ctx. */
+	job->ctx = jm_ctx;
+	job->engine_usage = &file_priv->engine_usage;
+
+	slot = panfrost_job_get_slot(job);
+
+	ret = drm_sched_job_init(&job->base,
+				 &jm_ctx->slot_entity[slot],
+				 1, NULL, file->client_id);
+	if (ret) {
+		panfrost_job_put(job);
+		return ERR_PTR(ret);
+	}
+
+	return job;
+}
+
+static int panfrost_ioctl_submit(struct drm_device *dev, void *data,
+				 struct drm_file *file)
+{
 	struct drm_panfrost_submit *args = data;
 	struct drm_syncobj *sync_out = NULL;
-	struct panfrost_jm_ctx *jm_ctx;
 	struct panfrost_job *job;
-	int ret = 0, slot;
+	int ret = 0;
 
 	if (args->pad)
 		return -EINVAL;
@@ -313,41 +364,19 @@ static int panfrost_ioctl_submit(struct drm_device *dev, void *data,
 			return -ENODEV;
 	}
 
-	jm_ctx = panfrost_jm_ctx_from_handle(file, args->jm_ctx_handle);
-	if (!jm_ctx) {
-		ret = -EINVAL;
+	job = panfrost_job_create(dev, file, args->jc, args->requirements,
+				  args->jm_ctx_handle);
+	if (IS_ERR(job)) {
+		ret = PTR_ERR(job);
 		goto out_put_syncout;
 	}
 
-	job = kzalloc_obj(*job);
-	if (!job) {
-		ret = -ENOMEM;
-		goto out_put_jm_ctx;
-	}
-
-	kref_init(&job->refcount);
-
-	job->pfdev = pfdev;
-	job->jc = args->jc;
-	job->requirements = args->requirements;
-	job->flush_id = panfrost_gpu_get_latest_flush_id(pfdev);
-	job->mmu = file_priv->mmu;
-	job->ctx = panfrost_jm_ctx_get(jm_ctx);
-	job->engine_usage = &file_priv->engine_usage;
-
-	slot = panfrost_job_get_slot(job);
-
-	ret = drm_sched_job_init(&job->base,
-				 &jm_ctx->slot_entity[slot],
-				 1, NULL, file->client_id);
-	if (ret)
-		goto out_put_job;
-
 	ret = panfrost_copy_in_sync(dev, file, args, job);
 	if (ret)
 		goto out_cleanup_job;
 
-	ret = panfrost_lookup_bos(dev, file, args, job);
+	ret = panfrost_lookup_bos(file, args->bo_handles,
+				  args->bo_handle_count, job);
 	if (ret)
 		goto out_cleanup_job;
 
@@ -362,10 +391,7 @@ static int panfrost_ioctl_submit(struct drm_device *dev, void *data,
 out_cleanup_job:
 	if (ret)
 		drm_sched_job_cleanup(&job->base);
-out_put_job:
 	panfrost_job_put(job);
-out_put_jm_ctx:
-	panfrost_jm_ctx_put(jm_ctx);
 out_put_syncout:
 	if (sync_out)
 		drm_syncobj_put(sync_out);
-- 
2.54.0 (Apple Git-157)

