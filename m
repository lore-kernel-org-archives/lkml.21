Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.53.114.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798372416;
	b=ouB9LCZRrbolD0nE4YLmLhziMvkOmJjkw9P7rkXlNiSYQGAIwjFDS81ttWS9gqvhYDHs
	 s0mfvHQka9K+M/KjtPF7N/EywVvKieyBHpNJm6vUM9I9oyk5ww2ZyH0hGXmLdhFrEoija
	 nFLm9/aD2rrnGiR8Gz4wxV7C2kmeGzIuLbM2ycCgMj3CS/naQcNr4JFlYogl0YvviKe43
	 v9VvjQ2XK2PE1RTzs3hBicaAO70zB7msxMrfAgiL0FzH6H46FetGiH55XVS0bqm6N1jfn
	 poCVxbOnVSAB++5kAKSb+F4XabIpk/+TZHcLPo6kiuOZm8d8wagZt/Yp8w/6yOWG31w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798372416;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 X-TERRACE-DUMMYSUBJECT:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-TERRACE-SPAMMARK:
	 X-TERRACE-PEERIP:X-TERRACE-SID:X-TERRACE-CLASSID;
	bh=lc6d23tRIUg9NYXSSo5F3ersvRkEkRAgDhWKx4esNCY=;
	b=J9fnBEr2xAMU+LAex0jIIVgTw2Kq6BS1FQwEIzUJW9tOq+3hj0829LwzRrFFYpd02uWG
	 P744MIAMGrsBfUahfoy6rDDDlZgSD37gcRbjyyQM8qxor+aUvxgzN8jp/UFJJb6NBLDy4
	 OW9GC2YAyOYIthbyu5PTLUblOlAdC096ce9z9E+tqCABnyjBSZbJs+wLDOCR93Cak5J+q
	 sEBbwWWC6BYv0wmySGgoRrMUihZlO8kSoa0iz6K3IXQZgJaCHvt8k3a2ZWcOwiLk4mvGx
	 Q8HwhfzYtnawDTahl8uSG1wvq26Sm3tx2NZuGMGDGdGSyqsy2948uTT+F90LB+CdDjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nate.com;
	spf=pass smtp.mailfrom=nate.com;
	dkim=pass header.d=nate.com header.i=@nate.com header.a=rsa-sha256 header.s=s20231130tx header.b=oJwnOk+n;
	arc=none smtp.remote-ip=117.53.114.172
Received: from mailmtx2.nate.com (mailmtx2.nate.com [117.53.114.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1571E606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 11:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1571E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nate.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nate.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=nate.com header.i=@nate.com header.a=rsa-sha256 header.s=s20231130tx header.b=oJwnOk+n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=nate.com;
	s=s20231130tx; t=1798372407;
	bh=DuspPE9qfUZCx3bMK4uAB/Q9GksBCdlJ3pvjivFEOkw=;
	h=Date:From:To:Subject;
	b=oJwnOk+nZAeWk++iAo2df2IS9A6eD5KHo/XeYWI7HTPItQfHR3aJht0fq+yaNRe/Z
	 47Weou/d15GDbFTMNlEs0JnOtohvIrRbEv/+d3S+pMmdLIuGa+X/ad34EOP47ziyNK
	 UbImDtKOsJiPZU1YwbvKg/DMOIS1yQbQ9NkDpTs0=
Received: from [121.143.20.106] ([121.143.20.106]) 
          by mailmtx2.nate.com ([117.53.114.18]) 
          with ESMTP id 1798372399.14956.139954970900224.mailmtx2
          for <>; 
          Sun, 27 Dec 2026 20:53:19 +0900 (KST) 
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
Subject: [PATCH v2] drm/vkms: Register configfs last in vkms_init()
X-TERRACE-DUMMYSUBJECT: Terrace Spam system                                  *
Date: Sun, 27 Dec 2026 20:53:07 +0900
Message-Id: <20261227115308.1432-1-asdsxc@nate.com>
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
X-TERRACE-SID: 1798372399.14956.139954970900224.mailmtx2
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

Unregistering configfs on these error paths is not enough. Once configfs
is registered, userspace can create a device with mkdir while
vkms_init() is still running. configfs_mkdir() takes two references on
the module, and configfs_unregister_subsystem() does not remove the
device: it prints "Tried to unregister non-empty subsystem!" and
detaches the subsystem with the device still in it. The device can then
no longer be removed with rmdir. The failed load frees the module
anyway, so the device points into freed memory. With the pending module
patch that waits for these references [1], insmod never returns instead.

So register configfs after the default device is created, and destroy
the default device if the registration fails. With create_default_dev=0,
only configfs is registered, as before.

This can also happen without fault injection, when an LSM denies the
sysfs node of the default device in security_kernfs_init_security().

[1] https://lore.kernel.org/all/20261207114202.3068-1-mjambigi@linux.ibm.com/

Fixes: 13fc9b9745cc ("drm/vkms: Add and remove VKMS instances via configfs")
Cc: José Expósito <jose.exposito89@gmail.com>
Signed-off-by: Hwangyu Choi <asdsxc@nate.com>
---
v2:
- Fail the load again, and register configfs last instead (Oarora)
- New subject, v1 was "Don't fail the module load if the default
  device fails"
- v1: https://lore.kernel.org/all/20261227043219.1238-1-asdsxc@nate.com/

I found this with Claude Code (Claude Opus 5.5) while it ran fault
injection tests for me in a QEMU VM. It also wrote most of the patch,
the commit message and the tests. I picked the approach, checked the
code and the logs, and I am responsible for this patch.

Tested on x86_64 QEMU, drm-misc-next 5eb3613c6c87 (one build with
KASAN, UBSAN and kmemleak, one build with [1] and without KASAN):
- failslab in drm_sysfs_minor_alloc(), configfs_register_subsystem()
  and drm_sysfs_connector_add(): the load fails, nothing is left in
  configfs, sysfs or /dev/dri, and the next load works.
- mkdir loop on /sys/kernel/config/vkms during failed loads: only
  -ENOENT, no oops. Unregistering configfs on the error paths fails
  this test, details in my reply to v1.
- card held open during a failed load, with [1]: insmod waits until
  it is closed, no oops.
- The WARNING in drm_mode_object_unregister() when drm_dev_register()
  fails is old, it also happens without this patch. So does the UBSAN
  invalid-load in drm_connector_cleanup() on a normal rmmod (the
  hdmi/writeback union).

Louis: Sashiko said the vkms_init() error paths need rcu_barrier()
with your v8 15/42 [2]. In v1 I said only vkms_exit() needs it, but
with v2 the load fails again, so the error paths need it too. Sorry
for the confusion.

[1] https://lore.kernel.org/all/20261207114202.3068-1-mjambigi@linux.ibm.com/
[2] https://lore.kernel.org/all/20261218-vkms-all-config-v8-15-009c1c59b71a@bootlin.com/

 drivers/gpu/drm/vkms/vkms_drv.c | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
index f851cef..dcee3d4 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.c
+++ b/drivers/gpu/drm/vkms/vkms_drv.c
@@ -222,12 +222,8 @@ static int __init vkms_init(void)
 	int ret;
 	struct vkms_config *config;
 
-	ret = vkms_configfs_register();
-	if (ret)
-		return ret;
-
 	if (!create_default_dev)
-		return 0;
+		return vkms_configfs_register();
 
 	config = vkms_config_default_create(enable_cursor, enable_writeback,
 					    enable_overlay, enable_plane_pipeline);
@@ -235,14 +231,27 @@ static int __init vkms_init(void)
 		return PTR_ERR(config);
 
 	ret = vkms_create(config);
-	if (ret) {
-		vkms_config_destroy(config);
-		return ret;
-	}
+	if (ret)
+		goto out_config;
+
+	/*
+	 * Register configfs last. Once it is registered, userspace can create
+	 * devices that hold module references, and a failed init cannot
+	 * remove them.
+	 */
+	ret = vkms_configfs_register();
+	if (ret)
+		goto out_destroy;
 
 	default_config = config;
 
 	return 0;
+
+out_destroy:
+	vkms_destroy(config);
+out_config:
+	vkms_config_destroy(config);
+	return ret;
 }
 
 void vkms_destroy(struct vkms_config *config)


