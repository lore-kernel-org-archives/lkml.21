Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401911;
	b=zCGbBaTMXPo6alpG74qVUj9c/XuiI7qLDm0CAIsiA0YgvSEukQ0Tezuh+ev4z5/rCq0l
	 QPdc4w1fFETOgIqokN/DyLhm8VdkQP85IYlCs4YTEmpZSGo/OUctELtpSGSjcpWPNerCl
	 rIDiDcnpvP+BKwyTQorBLg7tMHpGLWjYPOfCXRXfTzdlKeqV1AeARGLbVUMd01KPf3bBM
	 be7roL+llt3XEi0RcD5V4KmHoiZGxKr2k+ec0yilpF9qRvIN93ENYEQscq3Qsgh8zpbLP
	 zSP95VdQHQyZnFTcDHKK5rbW5huLkkNznz8Ai2HltVhon1Lsul694guFb2k4IFzgCrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GobeQ4rwj08jWUE85f80waoXtJzssElcADJu0Wq935g=;
	b=wwa+Udli/ucBdumgh3vNswHJDKXEM29OhBUdRNLIg4fdxyNT2vTG4ds2UTd0VOtun4aC
	 /jgdejUCei7lZxaADw0YQ/4k56FWM9q17h6SLcjFQ4yC2ouMwwvBI4sZVwnud3Olf6EDu
	 JvEarcydmLSJWGIRMJZze3t3XtmQPFRMxmYakeI98lxZIM0r7/7AL6jLdJFLTXVvDELi5
	 KWksOmtK1DMpyTo1DkgkRHWkZGq6GeLK+tg3TEYrUCMJNQ4L+BA/sLdvF95qO3zvloGbQ
	 O+MiHqFlC0fsQGK8T5YDzgVRE/z+kNy9smY9XVTbwQRJlWAmFFMq91CURGIIG2sUpSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jypTA78R;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D92B606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D92B606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jypTA78R
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1af1d8f9cso995299a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:18:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401909; x=1798006709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GobeQ4rwj08jWUE85f80waoXtJzssElcADJu0Wq935g=;
        b=jypTA78RWn4g3w12jq8gPPtdNjwNM0HIxaxyAmMVSPzZvwzEYRVHrJG9lPCHSUU1XB
         2P88J3eow5MeFt/oZ1Tpp0hPMY0qHlxOn/KpEvM1WbIV7luDaJM5jXQv5ohougU7OPdn
         WUmvKtdaxu2e/lV51DFQkV2f5YZO8f9oZ6xmeeOeChZGXr62NcixYEa3BIZuh9S9K5wX
         n60L1XpZCB91TfSXaTs/Eevmm2+kDszhsK3xWNUlUCfJ5yU9lcAboozQ+xFvSQFr+DuT
         JHF13WtA/FkvKv6gUg8H2VuvXxl1fr/yZtzin3E8SdRS+EKbRN+XVTeewNAuPSgeQmXf
         MrZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401909; x=1798006709;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GobeQ4rwj08jWUE85f80waoXtJzssElcADJu0Wq935g=;
        b=p3TEFTKd3lvkSJ4GI/LGHLyWL4l4wTemWr0KwIq3mqsVtSST8cYVQmfbgyET8OsNfE
         WPIdNZmjuYobEYmogsnLQf5/F0kyUFOAZAfvRpXgdRWBY42SSB9ll1eVipz9dzp67kWt
         bFKRgFBvGUHlVQ3LE+E0rT3+WyrPHf9qC5UA+788oBgkhySxa669UiF/OdPjDAnI1V3r
         mLaB1npa5xql8Lkq1xXJy+HRBgQFKDC0LQz82BSYTnWyJz0EGY6LwJ6JQdara37B1KpE
         R1k3307KYa9ZJRA6heYKTXdCgm+/4nb/VYITzXRP5O/E/rcWZPNnByrGYNdtl9RYHi6p
         Y96A==
X-Forwarded-Encrypted: i=1; AL+hErHPf9gx4f0HwBk49bAu52omdL8j7YMetlZzy2KDIiU5JGb40TN6gOp1wRKZlOD6JyY7cwQurrtv4XiUBXk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhU0v56MAOdesvcy5t2dA1aiMj14K9b9pbWY/4P+iwm9ObgHLc
	yZ+zMvMrN58NWh4+11iAMoPDQXJdqeeFuDmM/JtraDdJdQvsRrZeKe4=
X-Gm-Gg: AZFdTZeVxIoWouG+X0PFlUkciUDPUSBWT8ReC86xPkXPugFlx4oDjXZ8uWqtX6tT7P9
	KoLTp/MMqXKLdEkCmtpbai/t2bozIcPhRnEatbZysgIsatKAJQXv8b98prPEe7qTvS916X/10Nx
	nDBDROe/OhthReVJy3sPUiraXlVl1WcyXkiXb1mFjsZLSy5bbqAXAtA4OHLMBJOOLnmSDJuq1jv
	cO+5tZBhylQi6Nl04n0SnZ0aQ+0CVnfEOSVXOKpvdAwdwWPxxnJO70VGYNJsVytQt5lRD75nJ3U
	j++QV5yG8K2b04wW2Xfi60xk5ruwGldaHAq82IG2UmSOZyCncVH6Np3iKUU8YnPM/OOpSoPoL+8
	DrAN12SXfLcQ0HMshof6EBG29/B/9DBr3DQ+/+m0kbASBe9DsHIKFhoXVhJCrw0e8Idb6GWDmhc
	RjJjpdq3pLjLE45TQHs2pUmsD52QfDGl1kguoXW5tcQNJZoGLq2PhFF31jbttop0RW2DPWGQBAt
	bdNCXqhG6Iifal0KFVLNKj1s5QQk4k4QBPfM0w5F77qjClQH3CIbc96lLkgQwF7g6lkqiu64XyZ
	gySb1hQ/DFXshlPUfQcB3I3wRDdJ9mnrKBp53DraT2imEfLLL6rKHkr2ggYCvgIiIfTid36iG7f
	LSg9qhwMQLsVrt9D3
X-Received: by 2002:a05:6a20:a10b:b0:3fa:e66a:fc52 with SMTP id adf61e73a8af0-4285efcccb8mr1184744637.26.1797401909457;
        Tue, 15 Dec 2026 22:18:29 -0800 (PST)
Received: from localhost.localdomain ([103.175.98.14])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d89dsm1494864a12.4.2026.12.15.22.18.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:18:29 -0800 (PST)
From: Yuyan Dang <dangyuyan0427@gmail.com>
To: christoph.boehmwalder@linbit.com,
	philipp.reisner@linbit.com,
	lars.ellenberg@linbit.com,
	axboe@kernel.dk
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuyan Dang <dangyuyan0427@gmail.com>
Subject: [PATCH next v2] drbd: fix peer_device conf and rs_plan_s memory leak in drbd_create_device()
Date: Wed, 16 Dec 2026 14:18:02 +0800
Message-Id: <20261216061803.397-1-dangyuyan0427@gmail.com>
X-Mailer: git-send-email 2.39.2.windows.1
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

In drbd_create_device(), create_peer_device() allocates a default
peer_device->conf (32 bytes) and peer_device->rs_plan_s (128 bytes via
adjust_resync_fifo()) inside drbd_create_peer_device_default_config().

However, if a subsequent step in drbd_create_device() fails (for example
idr_alloc(&resource->devices, ...) returning -ENOSPC when a duplicate
volume number is requested with a new minor, or
idr_alloc(&connection->peer_devices, ...) failing), both the
out_remove_peer_device and out_no_peer_device rollback paths directly
call kfree(peer_device) instead of free_peer_device(), leaking both
peer_device->conf and peer_device->rs_plan_s:

  BUG: memory leak
  unreferenced object 0xff11000028301dc0 (size 32):
    comm "repro_drbd2_lea", pid 9396, jiffies 4294950542
    backtrace:
      __kmalloc_cache_noprof+0x55a/0x720
      drbd_create_peer_device_default_config+0x45/0x110 drivers/block/drbd/drbd_nl.c:4822
      create_peer_device+0x24a/0xa20 drivers/block/drbd/drbd_main.c:4363
      drbd_create_device+0x14b8/0x3410 drivers/block/drbd/drbd_main.c:4569
      drbd_adm_new_minor+0x451/0x8b0 drivers/block/drbd/drbd_nl.c:8192
      drbd2_do+0x63/0x230 drivers/block/drbd/drbd_nl_drbd2.c:1967

  unreferenced object 0xff11000039011d00 (size 128):
    comm "repro_drbd2_lea", pid 9396, jiffies 4294950542
    backtrace:
      __kmalloc_noprof+0x5aa/0x850
      fifo_alloc+0x22/0xf0
      adjust_resync_fifo.isra.0+0xc4/0x680
      drbd_create_peer_device_default_config+0x95/0x110
      create_peer_device+0x24a/0xa20
      drbd_create_device+0x14b8/0x3410

Additionally, in drbd_create_peer_device_default_config(), if
adjust_resync_fifo() fails, the freshly allocated conf is returned
without being freed.

Use the existing free_peer_device() helper in both rollback paths of
drbd_create_device(), and free conf on error in
drbd_create_peer_device_default_config().

Tested on linux-next (next-20261211), corresponding to the DRBD 9 rework
series ("[PATCH v6 15/21] drbd: rework module core for DRBD 9 transport
and multi-peer", Message-ID:
20261211175147.688458-16-christoph.boehmwalder@linbit.com).

Signed-off-by: Yuyan Dang <dangyuyan0427@gmail.com>
---
Changes in v2:
  - Resend via git send-email with intact tab indentation and no line
    wrapping (v1 was whitespace-mangled by webmail).

Reproduction & Verification Notes:
  1. Create a resource via DRBD2_CMD_RESOURCE_NEW ("r0", node_id=0).
  2. Create a connection via DRBD2_CMD_CONNECTION_NEW ("r0", peer_node_id=1).
  3. Create a device via DRBD2_CMD_DEVICE_NEW ("r0", volume=0, minor=0).
  4. Request a duplicate volume with a new minor via
     DRBD2_CMD_DEVICE_NEW ("r0", volume=0, minor=1), which bypasses
     pre_doit and fails at idr_alloc(&resource->devices, ...) with -ENOSPC.
  5. Tear down the resource via DRBD2_CMD_RESOURCE_DOWN ("r0") and run
     kmemleak scan.

  Before patch: kmemleak reports unreferenced 32-byte (peer_device->conf)
  and 128-byte (peer_device->rs_plan_s) objects on every failed call.
  After patch: kmemleak reports 0 leaks under the exact same reproducer.

 drivers/block/drbd/drbd_main.c | 4 ++--
 drivers/block/drbd/drbd_nl.c   | 4 +++-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/block/drbd/drbd_main.c b/drivers/block/drbd/drbd_main.c
index e5fb543c3..090ef0148 100644
--- a/drivers/block/drbd/drbd_main.c
+++ b/drivers/block/drbd/drbd_main.c
@@ -4662,7 +4662,7 @@ enum drbd_ret_code drbd_create_device(struct drbd_adm_ctx *adm_ctx, unsigned int
 
 		idr_remove(&connection->peer_devices, device->vnr);
 		list_del(&peer_device->peer_devices);
-		kfree(peer_device);
+		free_peer_device(peer_device);
 		kref_put(&connection->kref, drbd_destroy_connection);
 	}
 	idr_remove(&resource->devices, vnr);
@@ -4679,7 +4679,7 @@ enum drbd_ret_code drbd_create_device(struct drbd_adm_ctx *adm_ctx, unsigned int
 out_no_peer_device:
 	list_for_each_entry_safe(peer_device, tmp_peer_device, &peer_devices, peer_devices) {
 		list_del(&peer_device->peer_devices);
-		kfree(peer_device);
+		free_peer_device(peer_device);
 	}
 
 	__free_page(device->md_io.page);
diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
index 1e879a3f7..9db0e9f9d 100644
--- a/drivers/block/drbd/drbd_nl.c
+++ b/drivers/block/drbd/drbd_nl.c
@@ -4825,8 +4825,10 @@ int drbd_create_peer_device_default_config(struct drbd_peer_device *peer_device)
 
 	drbd_set_peer_device_conf_defaults(conf);
 	err = adjust_resync_fifo(peer_device, conf, NULL);
-	if (err)
+	if (err) {
+		kfree(conf);
 		return err;
+	}
 
 	RCU_INIT_POINTER(peer_device->conf, conf);
 
-- 
2.47.0
