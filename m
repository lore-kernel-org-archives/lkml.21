Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970847;
	b=pQh5VXb2lonYBvS+mzfFmDrBBlzyltYcqJGJp2JUkoUmyrEW88+NKkn3bA0tloLjLXD8
	 nlzDxUTYkmbbVZSQA1Au4sAOWViHpF/xmuFPCTL5pmrZVW+FtITEzZeBcYz+cV5JDowXR
	 lc+Sq7e1OYLkIaeIldnQNt77s4NQm8PYE0XAgJfRMGedY2jME/nmlwDCf574nboUIKc4a
	 cMgO9+Ll1EsdLPgTY9k9nvpgVVrBJjRXReZ8Lwh+dBVe108gSK3UczbQnw78XyAKfAe+I
	 ZdJVlqOouI+i9+SmO+CJ6DMbPmpCxZ5XrpNf6Uy4TeFGXELDJAFDJFCN4jOGqHj+DLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Lotd7Qst4o0+3cA8mSG/cJjTK2OjIaIIdYgVtWHmvuo=;
	b=U1ct3cKkZ+ySo70AP//D26i8N7XNtZ7q0YHBwN2kzpjb5C9KlrdS/ZKimUtbvCXWS/Q2
	 hjCiN4xGCkvrCbG5xu+Z7kss0FjJzdyYImMKa6DyXdYCnQ8U4XScUn22Oc+UAgTfm1emf
	 xizH1CQecvAFYp7rFOof18CkljoPz6qCggPxlEli79YaQQAr6XG5b3f2Br2vL/Rlgg5gj
	 454a3CGmxoyeXdFzSBOrEKKfppsau4GhVQWn5H84M82eNsaSdDQaqGg7rhoJ5WSTyz6Vc
	 WgDwNzcupQ0XFL+VvhFKGFoSEzMY4Wyu55mluG2ld+/DJDZDHSRSZFG89vU0u4+g7ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lokykesx;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 613FC606A682
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 613FC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lokykesx
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b7a47e4595so12155677b3.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970846; x=1798575646; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lotd7Qst4o0+3cA8mSG/cJjTK2OjIaIIdYgVtWHmvuo=;
        b=lokykesxXFFFaUaay4RTFmwmTdUg4p87auioLqUeLRqzX+GChpsCzpAXHu5ky2Mvyf
         B2QlFG9ohE9MDLBP17GP0j+O25fBzN43Dj/ebHfs94JJKImg8iOcktN3AnFfPxz+pNzC
         5T2zWKeaxKr0qeMJr58FQ+9/SJZFXFDbR/+UFMj0ufEKkrcRG54zh2q3fnc9ItYC+jCh
         Ny/d/DEyG/4inAaeuBTepmHLtgfUtU2albL8gIG3rw3YFTTbbJaUrmdMqnCrfEo0texL
         lF/9fPjkk9oB07Jz3WwiYVdJwm3+2Q8TqiOe3AYkAwGSJvKToNgFLyiUf2WRns94xHbp
         aFhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970846; x=1798575646;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lotd7Qst4o0+3cA8mSG/cJjTK2OjIaIIdYgVtWHmvuo=;
        b=Q/BwoRe2wbwqcaSTZmQGDSCY1vzkffpBSXiQTpY5BzPqTh/+T4SQz7EGDKu7dTG9YO
         ALNHtkegndy1YJoST9WBQjkWiiIx+YrqIWRbmoPxXuI9MqPttRcOgBIWvspXspko5P9V
         OOPabhZ9qOxc/kqA1ILsPQB53LV6VFQle8O+Hjyywdz9sBNTjycZETkzxKyaqj8p53nU
         HgohTonwmMkiGTpgzykxt0qSEVUuRbyWHVvd7GnO5h6ARqvEzFs0+AitKHP8KDLgsKPJ
         6JMVSy9LFf7T/T/d3mn347N7Rz5vEGuT+KKMFCiEbZ+3LPIAFc38GNAlevCIpY31ayxv
         LyQQ==
X-Forwarded-Encrypted: i=1; AL+hErGlmYQzZb486/Sg8JJiYIoKqztTIjKYqc+xRjLcFim+NAt6Rz3Z0GgcoO3pGwq7ykWBJIE+zOa4Hv3CXcA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEg2ueIpE012AshjxcFtzt9BO+zbXIv7jPN6DndTu43uR5XacKf
	jI1a5w1kgAwG6QWliVQa5xv0zu3j5iCJwbyi8lcOsmsbmGCZHec45Bw0
X-Gm-Gg: AZFdTZfO+EjicAeGLsO5+OpjP1kOwgKoLsv9U3MxWzjaataOBNO/+MjEkGPiVyM39ds
	HttEnoHVe83HY31/ukLzD43YDdPSThiBnEMJlwtka49bG1SPy+of/rGngfPTSJC2xbnOv9JNwip
	O+t35Xw7NTztn0nXsRZS0nS5ytNN6GVRaW6LJ4EQMAQq0Pqjqh3hFyHS0XdIulXYRDpNMWGTm2g
	L4R7KT7Ir5XHzHl5UsJbSvYixy5PkNa6X0MMeuSKoRYN21eMo/5w4O6eKrDagRl50+Fs9xlq6Kh
	DbNNF0z9ayBfe8g6lMEzm4nhYkLkQst0D4ULSnVqzpOuR/vGFegSCZ5wx3T8iyAbaPezxZDII4A
	9uFvcqbEiOUh8jnVODhcBIM+TxeTSLwmq+Tr0WCqWqnTgYe3XGEezKrY9Ev8z7YXzk2J8YVI70K
	WycisCl3UDaffzd6Cl1fwQLoRjSkt5z/chh8cb2bswIR8zNowqAwkSyg3ZlOcmx66ivIHRyoJxm
	x2PlTjzslC+iWrZG6w0O0CF9jAIdTHPqQkbWc7ET75CNAJdFXz62GcbzEyqbeCtOBtBAP5hK6Zo
	CJs41aOFFGwf10w/yst4H+3Wq6yIC8TCedp3F2aStHepaJaHW4He1qYFeG+nqA6hReT9jp+jhXl
	R6BkHuw+Z/JuzSdjdvL9z8/fwtwSsuRbHw0DKk4M7d4TJqQHJeeW+fGEpS/5ErxY=
X-Received: by 2002:a05:690c:450e:b0:8b3:b779:fb2c with SMTP id 00721157ae682-8b911a78552mr16215467b3.29.1797970846389;
        Tue, 22 Dec 2026 12:20:46 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e6d0e23fsm3798632d50.14.2026.12.22.12.20.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:45 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:45 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:42 -0500
Subject: [PATCH 1/6] drm/suballoc: add drm_suballoc_insert_timeout()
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-radeon-reset-v1-1-7ad648958880@gmail.com>
References: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
In-Reply-To: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5672; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=q7jcWpiKTuRjonvfThlJQXSDfPONKOmTY0tRsQZ9Lf0=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bs/aWT6hT1vobfTMf9XBIWICrxpn+Rk+n1tu7W6y5
 1vzx9etHRNZGMS4GCzFFFni1iuyzGrbsdTntPQvmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 EMjQMWLg4hSAqeYIZfjvs55VusMz/sUkQzEjRw3mE7mTDjxJqGqNKMv6EiH0q+MyI8Pl1TeUBKN
 LXnN6zl+QUfPQY6ILs2Ks/N8Qp2szHsi+0GIBAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

drm_suballoc_insert() waits for the fences of earlier suballocations
with MAX_SCHEDULE_TIMEOUT. A driver whose fences stop signaling when
the GPU hangs, and which only resets the GPU after a waiter has
returned, then blocks forever in the suballocator.

Add drm_suballoc_insert_timeout(), which bounds the total time spent
waiting for fences and returns -ETIMEDOUT when it runs out, so such a
driver can wait in steps and check for a hang in between.
drm_suballoc_insert() calls it with MAX_SCHEDULE_TIMEOUT.

Cc: stable@vger.kernel.org # 7.1+
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/drm_suballoc.c | 57 +++++++++++++++++++++++++++++++++---------
 include/drm/drm_suballoc.h     |  4 +++
 2 files changed, 49 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/drm_suballoc.c b/drivers/gpu/drm/drm_suballoc.c
index b74277bbc14b..0e222f4c013d 100644
--- a/drivers/gpu/drm/drm_suballoc.c
+++ b/drivers/gpu/drm/drm_suballoc.c
@@ -320,7 +320,7 @@ struct drm_suballoc *drm_suballoc_alloc(gfp_t gfp)
 EXPORT_SYMBOL(drm_suballoc_alloc);
 
 /**
- * drm_suballoc_insert() - Initialize a suballocation and insert a hole.
+ * drm_suballoc_insert_timeout() - Insert a suballocation, bounding fence waits
  * @sa_manager: pointer to the sa_manager
  * @sa: The struct drm_suballoc.
  * @size: number of bytes we want to suballocate.
@@ -329,16 +329,19 @@ EXPORT_SYMBOL(drm_suballoc_alloc);
  *        non-interruptible context from above layers.
  * @align: Alignment. Must not exceed the default manager alignment.
  *         If @align is zero, then the manager alignment is used.
+ * @timeout: The total time in jiffies to spend waiting for the fences of
+ *           earlier suballocations, or MAX_SCHEDULE_TIMEOUT.
  *
- * Try to make a suballocation on a pre-allocated suballoc object of size @size,
- * which will be rounded up to the alignment specified in specified in
- * drm_suballoc_manager_init().
+ * Like drm_suballoc_insert(), but give up once @timeout has been spent
+ * waiting for fences. If there is no fence to wait for, waiting for another
+ * suballocation to be freed is not bounded by @timeout.
  *
- * Return: zero on success, errno on failure.
+ * Return: zero on success, -ETIMEDOUT if @timeout expired, or another errno
+ * on failure.
  */
-int drm_suballoc_insert(struct drm_suballoc_manager *sa_manager,
-			struct drm_suballoc *sa, size_t size,
-			bool intr, size_t align)
+int drm_suballoc_insert_timeout(struct drm_suballoc_manager *sa_manager,
+				struct drm_suballoc *sa, size_t size,
+				bool intr, size_t align, long timeout)
 {
 	struct dma_fence *fences[DRM_SUBALLOC_MAX_QUEUES];
 	unsigned int tries[DRM_SUBALLOC_MAX_QUEUES];
@@ -384,12 +387,16 @@ int drm_suballoc_insert(struct drm_suballoc_manager *sa_manager,
 
 			spin_unlock(&sa_manager->wq.lock);
 			t = dma_fence_wait_any_timeout(fences, count, intr,
-						       MAX_SCHEDULE_TIMEOUT,
-						       NULL);
+						       timeout, NULL);
 			for (i = 0; i < count; ++i)
 				dma_fence_put(fences[i]);
 
-			r = (t > 0) ? 0 : t;
+			if (t > 0) {
+				timeout = t;
+				r = 0;
+			} else {
+				r = t ?: -ETIMEDOUT;
+			}
 			spin_lock(&sa_manager->wq.lock);
 		} else if (intr) {
 			/* if we have nothing to wait for block */
@@ -409,6 +416,32 @@ int drm_suballoc_insert(struct drm_suballoc_manager *sa_manager,
 	sa->manager = NULL;
 	return r;
 }
+EXPORT_SYMBOL(drm_suballoc_insert_timeout);
+
+/**
+ * drm_suballoc_insert() - Initialize a suballocation and insert a hole.
+ * @sa_manager: pointer to the sa_manager
+ * @sa: The struct drm_suballoc.
+ * @size: number of bytes we want to suballocate.
+ * @intr: Whether to perform waits interruptible. This should typically
+ *        always be true, unless the caller needs to propagate a
+ *        non-interruptible context from above layers.
+ * @align: Alignment. Must not exceed the default manager alignment.
+ *         If @align is zero, then the manager alignment is used.
+ *
+ * Try to make a suballocation on a pre-allocated suballoc object of size @size,
+ * which will be rounded up to the alignment specified in
+ * drm_suballoc_manager_init().
+ *
+ * Return: zero on success, errno on failure.
+ */
+int drm_suballoc_insert(struct drm_suballoc_manager *sa_manager,
+			struct drm_suballoc *sa, size_t size,
+			bool intr, size_t align)
+{
+	return drm_suballoc_insert_timeout(sa_manager, sa, size, intr, align,
+					   MAX_SCHEDULE_TIMEOUT);
+}
 EXPORT_SYMBOL(drm_suballoc_insert);
 
 /**
@@ -426,7 +459,7 @@ EXPORT_SYMBOL(drm_suballoc_insert);
  *         If @align is zero, then the manager alignment is used.
  *
  * Try to make a suballocation of size @size, which will be rounded
- * up to the alignment specified in specified in drm_suballoc_manager_init().
+ * up to the alignment specified in drm_suballoc_manager_init().
  *
  * Return: a new suballocated bo, or an ERR_PTR.
  */
diff --git a/include/drm/drm_suballoc.h b/include/drm/drm_suballoc.h
index 29befdda35d2..f6d873798947 100644
--- a/include/drm/drm_suballoc.h
+++ b/include/drm/drm_suballoc.h
@@ -59,6 +59,10 @@ int drm_suballoc_insert(struct drm_suballoc_manager *sa_manager,
 			struct drm_suballoc *sa, size_t size, bool intr,
 			size_t align);
 
+int drm_suballoc_insert_timeout(struct drm_suballoc_manager *sa_manager,
+				struct drm_suballoc *sa, size_t size,
+				bool intr, size_t align, long timeout);
+
 struct drm_suballoc *
 drm_suballoc_new(struct drm_suballoc_manager *sa_manager, size_t size,
 		 gfp_t gfp, bool intr, size_t align);

-- 
2.56.1

