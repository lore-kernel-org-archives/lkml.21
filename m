Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795935534;
	b=EnS98R2r1FD8UJe2wdua4OBTwzPHjPhUJf/5+YhtHN74oKlwAPi4ZlxIpTtIA03CsyAY
	 LfAv+MuAgYyc9CpRWm9TWagGvtAsEMLTW54DXuC26xfmfOsu1vvfoltD30dMaozUFlVaK
	 7dA6wTU07niYnukz0Z2QoyRNcND7CWFJPd7t+/6Pd6Q/yQAAFu23jBLPIB6VM4Xpwg079
	 HvDmSWjR1yM8yf/Sf+WLiU1k4TmlG1qjmT0drkjPMkw5w9tFArsbqQet48ziJp8Uvwviy
	 DlFiXmkFSqPShAQ2/G449+f76pWTgbg9ACZULSD6yZWItVuvpRIna13t7Y1g6oEU9JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795935534;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=3VTyMidG014vLqLTPtNcUI8jPsRvjG7CxeA2ATnUqbk=;
	b=0imVGYyJBJ8r3Y4tHh10krQwJgASxV5uqjjQXHZrnuTICF5QWlUNXbNOXbWJdsj5k6fZ
	 hqyAQVXTSMcGV7kcd0AHLZyjJp3RxkpoOi6W91MDPBCTuZFjCENZAFs+pUwonbRh/u1qe
	 zM1gqlO/pAEFtpGY+V7tao+KTLdYe3bKwTIHboS0xcMgOCgPU7BiV+IVWLWuCKCbeA5TM
	 BL64Ey8/h79pxkbjOzHKmLg7Ne21sYv0OcwyGZ+ABbzn+Zmlj4aGul4dhRWnBAhbvxhCq
	 8UbtghgjdbGUMK+k06kKyp8tD4/PRZ66riTk4IQJC+z/szBcp/Tlv9ai8tDPbGNdMoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=dR2eeYgb;
	arc=none smtp.remote-ip=117.135.210.8
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C06606A32E;
	Sun, 29 Nov 2026 06:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80C06606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=dR2eeYgb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=3V
	TyMidG014vLqLTPtNcUI8jPsRvjG7CxeA2ATnUqbk=; b=dR2eeYgb3rHCPy3ubj
	OfcfufqqcBFQCVkhJnZ2aDOfd1Y9qaQ1uiVk88Pznnfk6JNRdIHttnl15gaKgCl4
	W3G9nzPU9fkDIFoWnCv3i58+sh0Amtol0jFt77VYQhlqEpIFZBXMaa9F+PzFBdkt
	JBceLClid1HIVkEOOOPUYvzI8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDnj3z_zAtrpqXmEA--.25743S3;
	Sun, 29 Nov 2026 14:58:14 +0800 (CST)
From: Bilal Hashim <AeeSec@126.com>
To: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Bilal Hashim <AeeSec@126.com>
Subject: [PATCH] accel/qaic: Hold bo->lock when checking bo->sliced and bo->dbc in qaic_wait_bo_ioctl()
Date: Sun, 29 Nov 2026 14:57:39 +0800
Message-ID: <20261129065740.864-2-AeeSec@126.com>
X-Mailer: git-send-email 2.47.0.windows.2
In-Reply-To: <20261129065740.864-1-AeeSec@126.com>
References: <20261129065740.864-1-AeeSec@126.com>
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
X-CM-TRANSID:_____wDnj3z_zAtrpqXmEA--.25743S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxZw1DAw1rKFWUXF18Ww1fCrg_yoW5Gw1kpF
	ZagFWqqr45Xw4vgrW8Aa1DZw18K340ka13JF93CryYkwnIvrn8Wry5tF90yFy3CrW7AFZ0
	qF1FvFs3Ja47AF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRY2NNUUUUU=
X-CM-SenderInfo: 5dhh2vbf6rjloofrz/xtbBrQcSrGsLzQcYzgAA3o

In `qaic_wait_bo_ioctl()`, `bo->sliced` and `bo->dbc->id` are read
without holding `bo->lock`.

Concurrently, `qaic_detach_slice_bo_ioctl()` calls `detach_slice_bo()`,
which invokes `qaic_unprepare_bo()` (setting `bo->dbc = NULL`) before
`qaic_init_bo(bo, true)` clears `bo->sliced = false`. A thread in
`qaic_wait_bo_ioctl()` can observe `bo->sliced == true` and then
dereference `bo->dbc->id` after `bo->dbc` has been cleared to `NULL`,
triggering a NULL pointer dereference.

Look up the GEM object and validate `bo->sliced` and `bo->dbc->id` under
`bo->lock` before acquiring `dbc->ch_lock` (preserving lock ordering
with `qaic_attach_slice_bo_ioctl()` and `qaic_detach_slice_bo_ioctl()`),
then release `bo->lock` before sleeping in
`wait_for_completion_interruptible_timeout()`.

Found by manual code inspection.

Signed-off-by: Bilal Hashim <AeeSec@126.com>
---
--- a/drivers/accel/qaic/qaic_data.c	2026-11-29 14:54:02.057387256 +0800
+++ b/drivers/accel/qaic/qaic_data.c	2026-11-29 14:54:02.347387185 +0800
@@ -1754,6 +1754,23 @@ int qaic_wait_bo_ioctl(struct drm_device
 		goto unlock_dev_srcu;
 	}
 
+	obj = drm_gem_object_lookup(file_priv, args->handle);
+	if (!obj) {
+		ret = -ENOENT;
+		goto unlock_dev_srcu;
+	}
+
+	bo = to_qaic_bo(obj);
+	ret = mutex_lock_interruptible(&bo->lock);
+	if (ret)
+		goto put_obj;
+	if (!bo->sliced || bo->dbc->id != args->dbc_id) {
+		mutex_unlock(&bo->lock);
+		ret = -EINVAL;
+		goto put_obj;
+	}
+	mutex_unlock(&bo->lock);
+
 	dbc = &qdev->dbc[args->dbc_id];
 
 	rcu_id = srcu_read_lock(&dbc->ch_lock);
@@ -1767,30 +1784,12 @@ int qaic_wait_bo_ioctl(struct drm_device
 		goto unlock_ch_srcu;
 	}
 
-	obj = drm_gem_object_lookup(file_priv, args->handle);
-	if (!obj) {
-		ret = -ENOENT;
-		goto unlock_ch_srcu;
-	}
-
-	bo = to_qaic_bo(obj);
-
-	if (!bo->sliced) {
-		ret = -EINVAL;
-		goto put_obj;
-	}
-
-	if (bo->dbc->id != dbc->id) {
-		ret = -EINVAL;
-		goto put_obj;
-	}
-
 	timeout = args->timeout ? args->timeout : wait_exec_default_timeout_ms;
 	timeout = msecs_to_jiffies(timeout);
 	ret = wait_for_completion_interruptible_timeout(&bo->xfer_done, timeout);
 	if (!ret) {
 		ret = -ETIMEDOUT;
-		goto put_obj;
+		goto unlock_ch_srcu;
 	}
 	if (ret > 0)
 		ret = 0;
@@ -1801,10 +1800,10 @@ int qaic_wait_bo_ioctl(struct drm_device
 	if (dbc->id == qdev->ssr_dbc)
 		ret = -EPIPE;
 
-put_obj:
-	drm_gem_object_put(obj);
 unlock_ch_srcu:
 	srcu_read_unlock(&dbc->ch_lock, rcu_id);
+put_obj:
+	drm_gem_object_put(obj);
 unlock_dev_srcu:
 	srcu_read_unlock(&qdev->dev_lock, qdev_rcu_id);
 unlock_usr_srcu:

