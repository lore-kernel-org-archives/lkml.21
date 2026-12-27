Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.53.114.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798345969;
	b=eKsM3InKEuub2//Vf4bSn3c6dau9ouRpl5g7psSuWJz3PogsnUt3CH2W8fpkzq/TAQU1
	 ph6ZCmHJsIgT5bk9yk/xuyKNkwWrYKOrPCXbQQjJ34z+I6dYCtbZQF6s2y2EPoNtgl2hq
	 AXvQm6zzxWMm8lHl7dCzZsiIz3IyPUJQrBqjQo662L/hwoy9sz4UIQzJW43PASgCPOWt6
	 92BkK5TtiQD8JEuPyMSDCAcAPubMgDXBgiCz0Iz1wWIxJ1lrA6GCK2zpRNcx25bkJyXw6
	 7/18L+f7VXR9gFwvVCD85w50lp4ihZpg3UPGmi0lIa0aMCubWhW1eMNWjZxOak2MLdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798345969;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 X-TERRACE-DUMMYSUBJECT:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-TERRACE-SPAMMARK:
	 X-TERRACE-PEERIP:X-TERRACE-SID:X-TERRACE-CLASSID;
	bh=aDZSB0o5AXQub9pThlksBoJ54oV7OuIa2XvPQeVx7Fs=;
	b=znPLTrLoWW8LCJlZNc86goanDYmxN5k3UBwSnfxIDP5/8b20d7mrXp708s7UHgLQu+bH
	 zfabF3bKsPYKJlpegkiLXk9GUrR3l8aqNBq1Qh3CrtB9uoG/SiQqevAzGHsK72AikFxKo
	 ElFRr9tCJOLdXfaOp55kZLzmzsW9wFLOCT7oydhInkYT3/5SZliT4qaXKEazjIkZGLzMy
	 yzTSevDcTRgGVKrqL7m6U5FCFJrxlxDYxYCUKY5iriJBrgeN0vFJ1N3RBcWNjhxNW78rW
	 PDJHlsJCtKDra+ngz7UBaaleqFWTTos0jY7wq5F5urN52K4woSFddf/RX/G0yKaFu4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nate.com;
	spf=pass smtp.mailfrom=nate.com;
	dkim=pass header.d=nate.com header.i=@nate.com header.a=rsa-sha256 header.s=s20231130tx header.b=gVuqjYVj;
	arc=none smtp.remote-ip=117.53.114.173
Received: from mailmtx3.nate.com (mailmtx3.nate.com [117.53.114.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF017606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 04:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF017606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nate.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nate.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=nate.com header.i=@nate.com header.a=rsa-sha256 header.s=s20231130tx header.b=gVuqjYVj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=nate.com;
	s=s20231130tx; t=1798345960;
	bh=57PzA08ZmoCIfBXiZmh5j/Lc6KhAD5GUIGTg1CTBl5g=;
	h=Date:From:To:Subject;
	b=gVuqjYVjcw8f1N67vPT282gfQUN2XH/vDh/izV8dGejCB/UilPyiw9coQaMZs/wPX
	 yg+4dnvd9WZB7dWybS1ErTs2tEiG+kd6cYkLQdwvGl9iv9OEbAzY7PmAxb6mDhQLMf
	 jehJKf5oVTXbhvE/nOLcx5w9tuRBKzPgBh97CvQ8=
Received: from [121.143.20.106] ([121.143.20.106]) 
          by mailmtx3.nate.com ([117.53.114.18]) 
          with ESMTP id 1798345952.6527.140446313563904.mailmtx3
          for <>; 
          Sun, 27 Dec 2026 13:32:32 +0900 (KST) 
From: Hwangyu Choi <asdsxc@nate.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Hwangyu Choi <asdsxc@nate.com>,
	Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Melissa Wen <melissa.srw@gmail.com>,
	Oarora Etimis <oaroraetimis@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	=?UTF-8?q?Jos=C3=A9=20Exp=C3=B3sito?= <jose.exposito89@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/vkms: Don't fail the module load if the default device fails
X-TERRACE-DUMMYSUBJECT: Terrace Spam system                                  *
Date: Sun, 27 Dec 2026 13:32:19 +0900
Message-Id: <20261227043219.1238-1-asdsxc@nate.com>
X-Mailer: git-send-email 2.40.0.windows.1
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
X-TERRACE-SPAMMARK: NOT spam-marked.                              
  (by Terrace)                                            
X-TERRACE-PEERIP: 121.143.20.106
X-TERRACE-SID: 1798345952.6527.140446313563904.mailmtx3
X-TERRACE-CLASSID: Terrace Spam system                                      

vkms_init() registers the configfs subsystem first, and then creates
the default device. When vkms_config_default_create() or vkms_create()
fails, vkms_init() returns the error without unregistering configfs.
The failed load frees the module, but vkms_subsys in that freed memory
stays linked in the configfs subsystem list.

I hit this when I tested the error paths with fault injection (failslab
with the stack filter, to make vkms_create() fail with -ENOMEM). After
the failed load, there are two problems:

1) Loading vkms again gives a list corruption warning, and the load
   fails with -EBUSY:

  list_add corruption. prev->next should be next (ffffffffb9f7a1d0), but was ffffffffc0a6e0c0. (prev=ffffffffc0a6e0c0).
  WARNING: lib/list_debug.c:32 at __list_add_valid_or_report+0x14b/0x1d0, CPU#2: insmod/1112
  Call Trace:
   link_group+0xb3/0x2d0
   configfs_register_subsystem+0xc8/0x530
   vkms_configfs_register+0x39/0x50 [vkms]
   vkms_init+0x16/0xff0 [vkms]
   do_one_initcall+0xc6/0x560
   do_init_module+0x30b/0x940
   load_module+0x5e9f/0x7f90

2) mkdir in the stale /sys/kernel/config/vkms accesses the freed module
   memory and gives an oops (needs root):

  BUG: unable to handle page fault for address: fffffbfff815ac17
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:kasan_check_range+0x194/0x200
  Call Trace:
   __kasan_check_write+0x14/0x30
   config_item_get+0x26/0x70
   configfs_mkdir+0x283/0xf30
   vfs_mkdir+0x2ae/0x730
   filename_mkdirat+0x3ee/0x5f0
   __x64_sys_mkdir+0x6c/0xa0

Unregistering configfs on these error paths is not enough. While
vkms_init() creates the default device, userspace can already create a
configfs device or open /dev/dri/cardN, and a failed module init frees
the module anyway. Registering configfs last only moves the problem to
the card.

So don't fail the module load when the default device cannot be
created. Log the error and return 0. vkms stays loaded in the same state
as with create_default_dev=0, and devices can still be created via
configfs. A failure in vkms_configfs_register() still fails the load.

This can also happen without fault injection, when an LSM denies the
sysfs node of the default device in security_kernfs_init_security().

Fixes: 13fc9b9745cc ("drm/vkms: Add and remove VKMS instances via configfs")
Cc: José Expósito <jose.exposito89@gmail.com>
Signed-off-by: Hwangyu Choi <asdsxc@nate.com>
---
Found with an AI coding assistant (Claude Code, Claude Opus 5.5) while it
ran automated fault injection tests in a QEMU VM. It reported the bug
and drafted the fix and this changelog. I reviewed the ways to fix it,
had it test them, and chose this one. I reviewed the code and the test
logs, and I take responsibility for this patch.

Testing (x86_64 QEMU, drm-misc-next 5eb3613c6c87):
- Found with KASAN and failslab (stack filter) while testing the
  drm_minor_alloc() fix [1] with vkms as a second driver.
- With this patch (KASAN off, kmemleak and UBSAN on): when each slab
  allocation under drm_sysfs_minor_alloc() fails, the load succeeds
  without the default device, a configfs device works, and the unload
  is clean. When each one under configfs_register_subsystem() fails,
  the load fails cleanly and the next load works.
- A mkdir loop and a process holding the card during a failed load:
  no oops (the card case oopses on the first try without this patch).
- A BPF LSM program that denies only /sys/devices/faux/vkms, without
  failslab: without this patch configfs is left behind; with it the
  load succeeds and a configfs device works.
- Two unrelated reports also happen without this patch: a WARNING in
  drm_mode_object_unregister() (drm_dev_register() does not clear
  dev->registered on its error path), and UBSAN in
  drm_connector_cleanup() (the hdmi/writeback union, pointed out by
  Sashiko [2]).

If you prefer that the load still fails, I also tested unregistering
configfs on the error paths and rejecting mkdir with -EBUSY until
vkms_init() is done. It closes the configfs case, but not the card case.

Note for Louis: in your v8 series, Sashiko pointed out that the
vkms_init() error paths also need rcu_barrier() with patch 15/42 [3].
With this patch the module is not freed when the default device fails,
so only vkms_exit() needs to wait.

[1] https://lore.kernel.org/all/20260929094322.1874-1-shechenglong@xfusion.com/
[2] https://lore.kernel.org/all/sashiko-outbox-234745@kernel.org/
[3] https://lore.kernel.org/all/20261218-vkms-all-config-v8-15-009c1c59b71a@bootlin.com/

 drivers/gpu/drm/vkms/vkms_drv.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
index f851cef4ff..15406a33bd 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.c
+++ b/drivers/gpu/drm/vkms/vkms_drv.c
@@ -229,20 +229,31 @@ static int __init vkms_init(void)
 	if (!create_default_dev)
 		return 0;

+	/*
+	 * Do not fail the module load if the default device cannot be created.
+	 * A failed load frees the module right away, even if userspace already
+	 * uses configfs or the device. Devices can still be created via configfs.
+	 */
 	config = vkms_config_default_create(enable_cursor, enable_writeback,
 					    enable_overlay, enable_plane_pipeline);
-	if (IS_ERR(config))
-		return PTR_ERR(config);
+	if (IS_ERR(config)) {
+		ret = PTR_ERR(config);
+		goto out_err;
+	}

 	ret = vkms_create(config);
 	if (ret) {
 		vkms_config_destroy(config);
-		return ret;
+		goto out_err;
 	}

 	default_config = config;

 	return 0;
+
+out_err:
+	DRM_ERROR("Failed to create the default device: %d\n", ret);
+	return 0;
 }

 void vkms_destroy(struct vkms_config *config)


