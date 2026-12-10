Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925154;
	b=4vjDrkV7dibDgGzEjbllsPRk0RvO7G6QTULu8y3XE+l7VodIjHjhm6O/7lbOuPVtNtJl
	 6TPYtxooBQpPM94cOPTQrgaQ4muV3GKU6iCQEWjT+RTO+AfAt9mPu2s7NuM04PCDslnEL
	 iPrMVz5ZXQqCDPJIfQszle27dDsavG6L0VCUJfPKdbPZNU0ThHxzu9Uy0ErIexL58sd8T
	 8rkEgre416g1nWIhVBaiSLv7WXb5V1x81NDM8MFi8YwedxTz/cXx9HbMspqE96hPxPd+P
	 Tkm2fjXjz8EjCMmU03rguZz8/FO6SONrla15k6pha4DhK9+RGL8FL8a9bja50fHAjAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=xjYepXU+v40CFKAepEdHt90wF9M/ghCtPUlWN1EpcEQ=;
	b=PHbCRSk2DjxL2a3fxGYfs+cIcN8dHdaIcnK8ddd0PTid1I0SxBpZT0cxlpg1VDuiW6Vc
	 uoBvjnmrNrko3vlJDbk4hzA0NFNqpW5Vj5C03e5FDf/Ak0wPKyrwbAjLeOB3POYuCI80o
	 CX/dgh7yFd6nXvkT6zsjZgAy8soTRb77tiLNGpl5TgNcf9mXrRgkjz9D6XHXZ3/avmfCi
	 d2X236KQ+VsWabLQ7FhrZ12bejFLJ8z+cTqhoVgkzLaDe1BOHdeTkvTatgUjA9fcRhZEB
	 4KvRnktNVMEi2a4qdXurWHqI7zNPq3LnPribPCRXdAXgvprhSKP3hQoJ1VBvMtxIpug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CDym69jU;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8712606A6A2
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8712606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CDym69jU
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4994d67d0e3so523695e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:52:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925152; x=1797529952; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xjYepXU+v40CFKAepEdHt90wF9M/ghCtPUlWN1EpcEQ=;
        b=CDym69jUlx/QZ3DFSB3rYYOic3X0ap1pmIwRsg/9JMstys2R+7eT6QUNb4o9r0ns1p
         lTllkEVTZrh7CUSD8KIEkB9kPFskWkGdOg/5WvaasECYBNZZxxBkeh1VbIjat21d8El0
         +v8V6omaJG+X1rRbT7NXBFv805biGPi0fK4HLFfm7wdVShiBONHhSVLEGiVuyslq85P7
         kcPcykTF47WeZy6dD8dj7Mfq9ss3lH0qTEi5vd6Xs08g26Dy050c/BHBZrNJpYulfxZE
         ynQpHyPX5P2eTm7r9TZ5u9pAO3yE0QqMLBglUDsyHVF2xLcrZLiWmxwGlyrlxYHgH/JG
         2Bpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925152; x=1797529952;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xjYepXU+v40CFKAepEdHt90wF9M/ghCtPUlWN1EpcEQ=;
        b=B4scrEOrkgdXAzmgypGDX+eE2TG20LHD7Y+bgMpTUcw8SMJgnnzlReu5XBujgawrDa
         IL1oFa7bIpXxFBD5JSRPlB7ZfwqHM6cXcYmwB/9kX8APzMI4DDUuIeP1/gyt+6vHWrLl
         ACp1rDJ3qOp4UTnK5wIgRyU+5zlcmb8YK7ktmjqLVCjtaaT2qawhmRU6d9iT83Tb0FrO
         zYd7pgYl/7ry5VLPmqjp83ipuubyv5+YTdBUi0+7zckviSeVwR4SSsXpgY0l4MRlCjAw
         jCttnn6gVviZQT6QGCbc7FPENT299RlFW7AlzD4/J2Ih3cy5ssn7aPjRU3GNyMXcvfFg
         yLjg==
X-Forwarded-Encrypted: i=1; AL+hErFN5oa4h6jdWFSVnS5mkE98WVt9meTqo+9oL7ZnrKKSOvim0621U8jmKH3eRMVmMnxkzR25HjqwUm5FG3Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/HYhjt2UP33PpjN1u32S2MYk1n4iuCJxdEPQMu11ui1uiX0sG
	z8j+aLx5vFI3Mm7/RmbPUQ4rOREATJSd4sNhBMUPC7hcYNzIM8ZalU+IdhF2VOe8QuPkUPcpe2q
	ZGYk9AkyDWoUs70dE7XrSYg==
X-Received: from wrop11.prod.google.com ([2002:adf:f20b:0:b0:4b7:c81b:b8e8])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:474e:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bc27a1ffb6mr1907255e9.19.1796925152026;
 Thu, 10 Dec 2026 09:52:32 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:09 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-10-vdonnefort@google.com>
Subject: [PATCH v4 9/9] optee: Unmap dynamic protected memory from direct map
From: Vincent Donnefort <vdonnefort@google.com>
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
	sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
	thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

When memory is lent to secure world, fatal CPU speculative reads can
still occur while it retains a cacheable mapping. Use zap_direct_map()
and restore_direct_map() to unmap pages before lending and restore them
upon reclaim.

If the architecture cannot modify the direct map globally, a
lendable-dma-pool reserved-memory node can be used to back those
allocations.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 drivers/tee/optee/protmem.c | 55 +++++++++++++++++++++++++++++--------
 1 file changed, 44 insertions(+), 11 deletions(-)

diff --git a/drivers/tee/optee/protmem.c b/drivers/tee/optee/protmem.c
index bf2c678108df..b6f698e25421 100644
--- a/drivers/tee/optee/protmem.c
+++ b/drivers/tee/optee/protmem.c
@@ -6,6 +6,7 @@
 
 #include <linux/errno.h>
 #include <linux/genalloc.h>
+#include <linux/set_memory.h>
 #include <linux/slab.h>
 #include <linux/string.h>
 #include <linux/tee_core.h>
@@ -21,6 +22,7 @@ struct optee_protmem_dyn_pool {
 	u_int mem_attr_count;
 	refcount_t refcount;
 	u32 use_case;
+	bool unmapped;
 	struct tee_shm *protmem;
 	/* Protects when initializing and tearing down this struct */
 	struct mutex mutex;
@@ -32,6 +34,33 @@ to_protmem_dyn_pool(struct tee_protmem_pool *pool)
 	return container_of(pool, struct optee_protmem_dyn_pool, pool);
 }
 
+static int zap_direct_map_dyn_protmem(struct optee_protmem_dyn_pool *rp)
+{
+	int ret;
+
+	ret = zap_direct_map(phys_to_page(rp->protmem->paddr),
+			     rp->protmem->size >> PAGE_SHIFT);
+	if (ret && ret != -ENODEV)
+		return ret;
+
+	rp->unmapped = !ret;
+
+	return 0;
+}
+
+static void restore_direct_map_dyn_protmem(struct optee_protmem_dyn_pool *rp)
+{
+	if (WARN_ON(!rp->protmem))
+		return;
+
+	if (!rp->unmapped)
+		return;
+
+	restore_direct_map(phys_to_page(rp->protmem->paddr),
+			   rp->protmem->size >> PAGE_SHIFT);
+	rp->unmapped = false;
+}
+
 static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 {
 	int rc;
@@ -42,19 +71,15 @@ static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 		goto err_null_protmem;
 	}
 
-	/*
-	 * TODO unmap the memory range since the physical memory will
-	 * become inaccesible after the lend_protmem() call.
-	 *
-	 * If the platform supports a hypervisor at EL2, it will unmap the
-	 * intermediate physical memory for us and stop cache pre-fetch of
-	 * the memory.
-	 */
+	rc = zap_direct_map_dyn_protmem(rp);
+	if (rc)
+		goto err_put_shm;
+
 	rc = rp->optee->ops->lend_protmem(rp->optee, rp->protmem,
 					  rp->mem_attrs,
 					  rp->mem_attr_count, rp->use_case);
 	if (rc)
-		goto err_put_shm;
+		goto err_restore_direct_map;
 	rp->protmem->flags |= TEE_SHM_DYNAMIC;
 
 	rp->gen_pool = gen_pool_create(PAGE_SHIFT, -1);
@@ -75,7 +100,12 @@ static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 	gen_pool_destroy(rp->gen_pool);
 	rp->gen_pool = NULL;
 err_reclaim:
-	rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem);
+	if (rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem)) {
+		rp->unmapped = false;
+		goto err_put_shm;
+	}
+err_restore_direct_map:
+	restore_direct_map_dyn_protmem(rp);
 err_put_shm:
 	tee_shm_put(rp->protmem);
 err_null_protmem:
@@ -111,7 +141,10 @@ static void release_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 	gen_pool_destroy(rp->gen_pool);
 	rp->gen_pool = NULL;
 
-	rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem);
+	if (!rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem))
+		restore_direct_map_dyn_protmem(rp);
+	else
+		rp->unmapped = false;
 	rp->protmem->flags &= ~TEE_SHM_DYNAMIC;
 
 	WARN(refcount_read(&rp->protmem->refcount) != 1, "Unexpected refcount");
-- 
2.56.1.987.g2ec0ab4260-goog

