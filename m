Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577770;
	b=woyaEtizXkYAyr8XNqQV4MrXJXuTDaH8NVrPCqlCLd8w7fyIueVo/kHYe2GwwI0ktNiO
	 URhU5UienbzMLY4QBO7cAkXua6YvhD0OGuGUEROd7SLJE9sC02yDij9d5iwx55yGQ4I5Y
	 m7YooxBV3WmjgaBUJ/O29iacfB6vyyr5n/HgjpS5khnNkloweNy4tQP566+p4n7DIbATj
	 wLEMuXqFM7sjnS5hNM1eVKiKG9Re00y6pRRKpWa3QZwxlQZ9wtiIOxMMBzQn9L4OOLdP8
	 3iBZ93dr7wFNMJDW94H0GoE4iSqcK6qzCst53k/Yjq/UqN3tZ2kjU9P/bAeTKmX6mfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=M6WWEs2yCN81yiZLQsWp7tlFI1iVL9fl47hpQghhG0Y=;
	b=Js61RijGqGwCiPT5CsdyK576gq2DBeBDg7XpYAzvqadncpMUEAzNvsUC0sViRAaw3fuY
	 y6OBfXBw6zFDvkUC8L/J7cQ6cCOinznOJaK5NO8Jux2TpFZUbEksXPP3ToCOBLP5Trh6u
	 QNIwjn1GJ6sqpNp1TtG/zkPw3MA9agptozSruW8UF3EnK4Q2x8GO51DPL68+qYF0Asppb
	 YKpzOH8ETmemQyErcRBKw6h+bRaefoX5UDM2fk5TU+EpLbXbuhX5nf6KSzj9LdXq8ja19
	 e+C3ly2MJay3K9lmvvAy+yGfFREuwEx46aCCW52Iu1HpSYI6e3aebiojC7Id21KkWPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZRKA5iRQ;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71687606A338
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71687606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZRKA5iRQ
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-384c78aa0dbso3286424eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577769; x=1797182569; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M6WWEs2yCN81yiZLQsWp7tlFI1iVL9fl47hpQghhG0Y=;
        b=ZRKA5iRQJdFBfN7l7JxTpuLyd2lk6GScbnagAH5W+b6/jdwvHiUv9sqgsAsYCm+0hY
         i6OV9ZT9NLxmr3zxU04IL5RfOz/pUBWb4BX0wlWZziC4syWHCqw4SCRW+21K//uqM7LZ
         YSq9nXFquQSndSljDBEEsjmYmkIgJVFbPixYyguCsFM52BnHItKZMJ5n2TBuiIu06q+R
         2Q5DzqBS+d8Zko6T6JOdJ9al48nO7mOHsDqPM0Je5M5XG7FpCafBg+luDfJZR/3oU37a
         o3mGhcr6RSBuPuI5W6zWvld+kL6hdr8WoZet5iTTVhk27m9GtlB9ZYRJ82Lg9HkJdPXj
         0OXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577770; x=1797182570;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M6WWEs2yCN81yiZLQsWp7tlFI1iVL9fl47hpQghhG0Y=;
        b=nswEDE2lIfQGLVorl8xT/1y2KQKwPuAh3UofOZDnxjyAGN2f1o/uAdD29QobBRRZfx
         x9EnUfi3rm0wCxBnYdHU2Rj6VhO+X6nIpijUvuIqGEqMQ4JzWSUXD59LkesyatgBquhe
         V3PGZm0FYu2ew3EGSO39Rctumfo/PZ4XuuU8sGfkPjyr1G9tpvOhb7JAm/RWoYSK8ltK
         hpMMEOhh1dZv/JfLjS+z1ArrFOrMisEQ3Jk1Q0eJNbTcHrRBEdmJZsg0lNEjG4nuDKn5
         umDOKgMoeCZmIYFzQ/RgWW/FLqN2LG3vJellSh4HeKu2v2vMDpLySoXzwFfYgNtl9Zge
         DHfQ==
X-Forwarded-Encrypted: i=1; AL+hErEeBYxnAz5sw2Qz4DtUOsN7/4dKUM57UkUW6d+ts9kef1S9K2bp3X8SQwudevusvMKZATh1X1OsJY5NMc0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRSkRqlmMdxxTwPGI0WOp+FAB9AEPYbem+Ojj5KBiULtfHiIJH
	tp/JunD/fPoBCJj19QYna++0dcncrJF1QLujaBjfw9cszuZ04+c/8RDd4V0/RSC+xoQsb6W3VJx
	sBJuVGiAD+Q==
X-Received: from dybpk23.prod.google.com ([2002:a05:7301:4297:b0:387:491a:9d74])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:8811:b0:386:a70b:75dc
 with SMTP id 5a478bee46e88-3875212b893mr9115793eec.11.1796577769217; Sun, 06
 Dec 2026 09:22:49 -0800 (PST)
Date: Sun,  6 Dec 2026 09:22:41 -0800
In-Reply-To: <20261206172242.3911853-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206172242.3911853-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172242.3911853-2-irogers@google.com>
Subject: [PATCH 1/2] drm/amdgpu: Wait for xcp sysfs kobject release on fini
From: Ian Rogers <irogers@google.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>
Cc: Danilo Krummrich <dakr@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

struct amdgpu_xcp_res_details (embedded in struct amdgpu_xcp_cfg) and
struct amdgpu_xcp (embedded in adev->xcp_mgr) each embed a struct
kobject whose kobj_types lacked .release callbacks. On teardown or
kobject_init_and_add() error unwind, the enclosing structures can be
freed before final kobject cleanup completes (for example under
CONFIG_DEBUG_KOBJECT_RELEASE=y).

In addition, amdgpu_xcp_sysfs_entries_init() adds xcp->kobj for every
slot with xcp->ddev set (regardless of xcp->valid, which dynamically
controls attribute visibility via amdgpu_xcp_attrs_is_visible()), while
amdgpu_xcp_sysfs_entries_fini() previously skipped !xcp->valid slots and
amdgpu_xcp_sysfs_entries_init()'s error path did not unwind earlier
slots.

Add completion-based release callbacks to xcp_cfg_res_sysfs_ktype and
xcp_sysfs_ktype, remove/put/wait on teardown and error unwind, and key
amdgpu_xcp_sysfs_entries_fini() / amdgpu_xcp_sysfs_entries_update() off
xcp->kobj.state_in_sysfs.

Fixes: 4ae86dc87850 ("drm/amdgpu: Add sysfs nodes to get xcp details")
Fixes: cbbab29246c8 ("drm/amdgpu: Add sysfs nodes for partition")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) was queued
  in driver-core-next for v7.5-rc1 via commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), and commit 45eeed1f8094 ("kobject:
  Require explicit initialization of struct kobj_type::release") annotated
  struct kobj_type::release and marked remaining sites with broken kobject
  lifetime using FIXME comments. This patch resolves one of those FIXME
  sites.

  [1] https://lpc.events/event/20/contributions/2392/

 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c | 57 +++++++++++++++----------
 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h |  3 ++
 2 files changed, 38 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c
index 8e21bf57596c..3da4f9ab5d70 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c
@@ -796,17 +796,15 @@ static const struct sysfs_ops xcp_cfg_res_sysfs_ops = {
 	.show = xcp_cfg_res_sysfs_attr_show,
 };
 
+static void xcp_cfg_res_sysfs_release(struct kobject *kobj)
+{
+	struct amdgpu_xcp_res_details *xcp_res = to_xcp_res(kobj);
+
+	complete(&xcp_res->kobj_unregister);
+}
+
 static const struct kobj_type xcp_cfg_res_sysfs_ktype = {
-	/*
-	 * FIXME: Broken kobject lifetime (needs follow-up fix): xcp_res->kobj
-	 * is embedded in struct amdgpu_xcp_cfg, freed by parent xcp_cfg->kobj's
-	 * xcp_cfg_sysfs_release(). While an added child pins xcp_cfg->kobj
-	 * until kobject_cleanup() finishes, if kobject_init_and_add() fails in
-	 * amdgpu_xcp_cfg_sysfs_init() no parent reference is held and
-	 * kfree(xcp_cfg) can race with delayed cleanup under
-	 * CONFIG_DEBUG_KOBJECT_RELEASE.
-	 */
-	.release = NULL,
+	.release = xcp_cfg_res_sysfs_release,
 	.sysfs_ops = &xcp_cfg_res_sysfs_ops,
 	.default_groups = xcp_cfg_res_sysfs_groups,
 };
@@ -981,12 +979,14 @@ static void amdgpu_xcp_cfg_sysfs_init(struct amdgpu_device *adev)
 	for (i = 0; i < xcp_cfg->num_res; i++) {
 		xcp_res = &xcp_cfg->xcp_res[i];
 		rid = xcp_res->id;
+		init_completion(&xcp_res->kobj_unregister);
 		r = kobject_init_and_add(&xcp_res->kobj,
 					 &xcp_cfg_res_sysfs_ktype,
 					 &xcp_cfg->kobj, "%s",
 					 xcp_res_names[rid]);
 		if (r) {
 			kobject_put(&xcp_res->kobj);
+			wait_for_completion(&xcp_res->kobj_unregister);
 			goto err;
 		}
 	}
@@ -996,7 +996,9 @@ static void amdgpu_xcp_cfg_sysfs_init(struct amdgpu_device *adev)
 err:
 	while (i--) {
 		xcp_res = &xcp_cfg->xcp_res[i];
+		kobject_del(&xcp_res->kobj);
 		kobject_put(&xcp_res->kobj);
+		wait_for_completion(&xcp_res->kobj_unregister);
 	}
 
 	sysfs_remove_file(&xcp_cfg->kobj, &supp_nps_sysfs_mode.attr);
@@ -1017,7 +1019,9 @@ static void amdgpu_xcp_cfg_sysfs_fini(struct amdgpu_device *adev)
 	xcp_cfg = adev->xcp_mgr->xcp_cfg;
 	for (i = 0; i < xcp_cfg->num_res; i++) {
 		xcp_res = &xcp_cfg->xcp_res[i];
+		kobject_del(&xcp_res->kobj);
 		kobject_put(&xcp_res->kobj);
+		wait_for_completion(&xcp_res->kobj_unregister);
 	}
 
 	sysfs_remove_file(&xcp_cfg->kobj, &supp_nps_sysfs_mode.attr);
@@ -1070,14 +1074,15 @@ static const struct attribute_group amdgpu_xcp_attrs_group = {
 	.is_visible = amdgpu_xcp_attrs_is_visible
 };
 
+static void xcp_sysfs_release(struct kobject *kobj)
+{
+	struct amdgpu_xcp *xcp = to_xcp(kobj);
+
+	complete(&xcp->kobj_unregister);
+}
+
 static const struct kobj_type xcp_sysfs_ktype = {
-	/*
-	 * FIXME: Broken kobject lifetime (needs follow-up fix): xcp->kobj is
-	 * embedded in adev->xcp_mgr; amdgpu_xcp_sysfs_entries_fini() calls
-	 * kobject_put() and amdgpu_device_fini_sw() later calls
-	 * kfree(adev->xcp_mgr) without waiting for final kobject cleanup.
-	 */
-	.release = NULL,
+	.release = xcp_sysfs_release,
 	.sysfs_ops = &kobj_sysfs_ops,
 };
 
@@ -1092,10 +1097,12 @@ static void amdgpu_xcp_sysfs_entries_fini(struct amdgpu_xcp_mgr *xcp_mgr, int n)
 
 	for (n--; n >= 0; n--) {
 		xcp = &xcp_mgr->xcp[n];
-		if (!xcp->ddev || !xcp->valid)
+		if (!xcp->ddev || !xcp->kobj.state_in_sysfs)
 			continue;
 		sysfs_remove_group(&xcp->kobj, &amdgpu_xcp_attrs_group);
+		kobject_del(&xcp->kobj);
 		kobject_put(&xcp->kobj);
+		wait_for_completion(&xcp->kobj_unregister);
 	}
 }
 
@@ -1109,19 +1116,24 @@ static void amdgpu_xcp_sysfs_entries_init(struct amdgpu_xcp_mgr *xcp_mgr)
 		xcp = &xcp_mgr->xcp[i];
 		if (!xcp->ddev)
 			break;
+		init_completion(&xcp->kobj_unregister);
 		r = kobject_init_and_add(&xcp->kobj, &xcp_sysfs_ktype,
 					 &xcp->ddev->dev->kobj, "xcp");
 		if (r)
-			goto out;
+			goto out_put;
 
 		r = sysfs_create_group(&xcp->kobj, &amdgpu_xcp_attrs_group);
 		if (r)
-			goto out;
+			goto out_del;
 	}
 
 	return;
-out:
+out_del:
+	kobject_del(&xcp->kobj);
+out_put:
 	kobject_put(&xcp->kobj);
+	wait_for_completion(&xcp->kobj_unregister);
+	amdgpu_xcp_sysfs_entries_fini(xcp_mgr, i);
 }
 
 static void amdgpu_xcp_sysfs_entries_update(struct amdgpu_xcp_mgr *xcp_mgr)
@@ -1134,7 +1146,8 @@ static void amdgpu_xcp_sysfs_entries_update(struct amdgpu_xcp_mgr *xcp_mgr)
 		xcp = &xcp_mgr->xcp[i];
 		if (!xcp->ddev)
 			continue;
-		sysfs_update_group(&xcp->kobj, &amdgpu_xcp_attrs_group);
+		if (xcp->kobj.state_in_sysfs)
+			sysfs_update_group(&xcp->kobj, &amdgpu_xcp_attrs_group);
 		amdgpu_ualink_xcp_sysfs_update(xcp);
 	}
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h
index 33157409eda0..dc6c4a4cc1b2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h
@@ -24,6 +24,7 @@
 #ifndef AMDGPU_XCP_H
 #define AMDGPU_XCP_H
 
+#include <linux/completion.h>
 #include <linux/pci.h>
 #include <linux/xarray.h>
 
@@ -74,6 +75,7 @@ struct amdgpu_xcp_res_details {
 	u8 num_inst;
 	u8 num_shared;
 	struct kobject kobj;
+	struct completion kobj_unregister;
 };
 
 struct amdgpu_xcp_cfg {
@@ -120,6 +122,7 @@ struct amdgpu_xcp {
 	struct amdgpu_sched	gpu_sched[AMDGPU_HW_IP_NUM][AMDGPU_RING_PRIO_MAX];
 	struct amdgpu_xcp_mgr *xcp_mgr;
 	struct kobject kobj;
+	struct completion kobj_unregister;
 	struct amdgpu_xcp_ualink ualink;
 	uint64_t unique_id;
 };
-- 
2.56.1.915.g69d5ec7298-goog

