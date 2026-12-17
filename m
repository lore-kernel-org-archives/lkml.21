Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476932;
	b=f0pDKUamm3shqaRhGrqkbQubWGANr3gBs80aZz5JNnDBszlWw3BsKvOwrit8yEXl7pdT
	 5zeCfE/npxqBAGBU/s0xJK1r2vNJ/AbUFSG8uLkh50aujOAkfC9cqesGqN+htgeO69Upy
	 imFsyrB+LJbziizbbDasw68PXe6S4dsD/0RUyr1nLbZUkQwEKS5dkJZqrvFCZmNrEatYk
	 KBZH8mnY8BPo+enigxKbgNSDMg/ogRv8SWnMEY6wmSlqnYrlkyE+8Nhxdf18lG/pDdFE7
	 yXuail2G7EcudATGyALVV8W7ypjIHJwV+5IB28V+r2TK3D6+0wsi4iwHdrMZkSCXcnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FTiyeTW28Hhn+UM+nKQTt8zTc8NOBY/Tln8kVJETRkM=;
	b=b/TytqKxhRQAGHTHeGgdShcHc5fhXc8CyDwlXZaA8cXPpOqsH4fUL1j42BLbVbxrN7SS
	 wbvT0WW7bKDpMU92CHEf7NTGHR+y2ss/WIjhhWQAXUBfp2gZqliGd8faUWzHu13V9PJHz
	 SpvzCsnI8Arj8rssD6a7SKqbW2I0I/UxAAw2MPzpWVXcxrfJAkWLTMsgCd6uNRGzyQZv1
	 8bUsRe0Id38Sh3jrJlnEhijpoHURuN7gE6yh+JXe4I88jrznbe8vaNkmp53kXsgba+XMF
	 //txEaub8rp/mFTZB9nDRx91yuw/WLbL+KcHaBrQ9HKdKHLEUvu+uPmoovPc+rXqB1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rb6c0u2l;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD49606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CD49606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rb6c0u2l
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f05b465cd1so1530335ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797476930; x=1798081730; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FTiyeTW28Hhn+UM+nKQTt8zTc8NOBY/Tln8kVJETRkM=;
        b=Rb6c0u2l7BCEh1ZLk9/mtac5JaGEMPoDU5dHliJRkEvDwC3DK6lc411My87jXPyjQG
         bVG8HDzFD1Wk3R57IfE6D/87cA4rumt1jJE86+TGIuxQcNpGnReDQVbgXKaY4ygfL8pE
         CKHGzpW7tlqpKbgNZfM0o0H09QWrSyyFGZ99Ligs0uQQeKqtBgREP8Mgce7xKjKOhlBe
         FDQbBs/xzQCy+5r0RtAKHH35trqXpidCsrqv4Pa734ZSBT2tTvWdTszFiCvG2j3iqMNz
         k3nIGNjg+2C0F2B9er4TivzkW1UscsI4+Bitwc6J3Qewdmwr91RWssQ7vdl8QRpzTUx2
         OWlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476930; x=1798081730;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FTiyeTW28Hhn+UM+nKQTt8zTc8NOBY/Tln8kVJETRkM=;
        b=Cr9pdze5ui53pjVQS+jED3jzhv1yoHAjmqhAAfgw2L85VQJ0BuDU/07FQk+P0ZOgQ1
         FcQRJNLLzUB7zCB3yP69lcbILyYMwnrD6jPS2JWMjZ8g0ydMiyD8BmVoulvEFu7EyiU6
         CZQGrSiY/m/zcV2oxgJbAzPEZ+d2luFfgECes9Oz7KLFApk6yohkqrotoOl1JYuZbmGE
         k/g9/Esiv1c0fxGszhQUVUD/al81fApPN2sKNll16yoPvNxGqSZvXTXTKSjwebuQlTLO
         6t1OyI4NxoeDKyOxHeG67HSNq4FfYyzXM8/l0E+OYsCdC4K3l98I2VqMmO8FIPb+IlyT
         AqFg==
X-Forwarded-Encrypted: i=1; AL+hErEhUUCIrJtXRoIvV6K9M/psESwF7/s9rJ0VsRiIpRWcxNXmpV4P8gH5oP/8tb4fb1fKY8R6x1awLlXIT30=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSOE1DVFolJzw3VNcgS8+9ZgwY/prgNYZQT3OptK/m0DBDD80g
	z8OZOLbjphXTSO0SBfMbvTIKZypXH6K4HrCxmK198eDYeTLZLk8ImE0=
X-Gm-Gg: AZFdTZew4E2uAM0s5jv733YcHvN+lQnwCB4FoYZ5UFQnXWXZ842g1t2siNlq4XCcUP+
	eGc7kCcA46u2KLE7E7BxlB2AxZKYoSFUAmIz0ogy23Ig64bRecwBmtgz/vi1ragg4f8mfuPpJvS
	Whtn1iH7eYzcMKZy3vB+PGXcooeRCPy+bJpA8KkvZYdVb2x8L02BakwEiAP6e/NXlz2/uaX7B0B
	NSh+LqJ4ClcHQK5NitCFKreZscdY/xCPWKfg0Hl+4bB8ufpJVQ8LTto8Qaji/K5ZMb7E3eSg5NM
	7RZQ1uC/yAQ3VTWdST/4Z1+Dt/s20wku5uVlgoiwXpcahXqkazZ7neYSsZDWEws6dY2P/cMnYqa
	RhNJJdSvZWu/Zf7kQ0kJ2t7LAsC1kC0Bwd6ZjcLjbFV5jIJZuNlFTlYEvpGRX6jZ+Zb1nRw6qRk
	vx8Tv0dhpTpWLgno2leSJN8t788Cj3JdNXhTRkMBWzG5zXvQMfPA6mos7zNNmdhHsnoLSt8TUjG
	0hyFuwqnHjhbdw7m00GBTmfrivM5K7ilpiHguJyywr035AzHiWAfWJ10gKhxAWfIoBruXxGwQEj
	LkrZtvwiMbCaURv2P4Yd1xFPPRMDigUgohsISwtJ3qYmPDOpuAJfDfDsBDoJd6uALLgcq/CXxNM
	a3TyHOENfq8TdJP9i
X-Received: by 2002:a17:903:1a10:b0:2dd:ad73:5b6d with SMTP id d9443c01a7336-2f548b7207emr4380425ad.29.1797476930401;
        Wed, 16 Dec 2026 19:08:50 -0800 (PST)
Received: from localhost.localdomain ([103.175.98.14])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f53583882dsm18915365ad.2.2026.12.16.19.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:08:49 -0800 (PST)
From: Yuyan Dang <dangyuyan0427@gmail.com>
To: christoph.boehmwalder@linbit.com,
	philipp.reisner@linbit.com,
	lars.ellenberg@linbit.com,
	axboe@kernel.dk
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuyan Dang <dangyuyan0427@gmail.com>
Subject: [PATCH next v3] drbd: fix peer_device conf and rs_plan_s memory leak in drbd_create_device()
Date: Thu, 17 Dec 2026 11:08:30 +0800
Message-Id: <20261217030831.193-1-dangyuyan0427@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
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

Fixes: 0375d719bbc3 ("drbd: rework module core for DRBD 9 transport and multi-peer")
Fixes: 4e54202c982a ("drbd: rework the netlink core for DRBD 9")
Signed-off-by: Yuyan Dang <dangyuyan0427@gmail.com>
Reviewed-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
Changes in v3:
  - Add Fixes tags for both affected commits and Christoph's Reviewed-by tag.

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
