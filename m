Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764924;
	b=hshKf/VZr6NIRc7IGoiUmBy8v2Yq9buZRGIYBsFfC0o1xwDAgzVFKXRvxpxUBdf98rCh
	 e/AIbG/OXBaWQcnjTL/3R2Dr9FYhiAE7BebraaoabYBnDDEDEQRolWwZhgZ6Q1lvKtf1X
	 OeiuFs/YkwiGAsXd1C3K0kGHLYkRvMExHKP84a0MWPaGXXtqjS/wS1gHCVLeMwU4Z5kJR
	 gKf5bvC/g4OxMwvUq2P2ist+NZZvLGZGnbLWxDONgfGFmFgv1W/alroS7mk+yZzMWEi1H
	 8y3OAxFDj3uLEpTebBZKTnHsnbc3E1quBZCPZe3Dg9g78NII4FbRG55/9NjCUlUznyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z7uYwWKKIkZgS7aFQ2aD7MBvXJ6jK8sTNrade975JiI=;
	b=LCnJJRbUb5oq+JBcAsHzA5VzO5f1p6+pBaP5W5e1bpX2yZdHuvAHqNFU98AK6r7V+CGp
	 UtgkUAZfCH4hFoWhrBArt9NCho0Cp9uGaqx/93pPuLPKEW0oSsculU59UXAGg/HHr6AFK
	 HNpVR+z6RSuTnAT2WTdKGzech6Bj/kPNpQXSlYACZHhMbKgdfOKYMvnLtzt5l08kF1jPB
	 GJGCn8gUzq0ob05bk6S+kTOylrB1LTrwGUiPlBlUbwUN6I8Io/LvrlrP9753/vVJfNEPq
	 382uF7iSsss6SocbopGoG7FaHLPVgbD8MBIj78qA+AsKJxF4QAqI5iJhdPjvQL2VJxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0WZ9e1Gt;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80AFD606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80AFD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0WZ9e1Gt
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f3f8e00920so9785785ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 03:08:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797764924; x=1798369724; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z7uYwWKKIkZgS7aFQ2aD7MBvXJ6jK8sTNrade975JiI=;
        b=0WZ9e1GtgnNaqrgBvu2LIkCpXI6x51c/L11rrmsEa2mWbP2tID9L8nL2TK8To8TD4D
         rxb9JdL2ofDuA8SazVzHYfmOgdAFLq/xfutAzJyemZoof4rmFBKC6ecukD3zijTqaT/G
         QECxsXOV1bzvC1lKYP1656Nf+dAuYdcW8BveWorpBOiBWZ+epNccygR6Ai7o9YbnBHUj
         6pzlflF1SLHtqFpG2rVlTwvjkoIBprQ3QvKCmW433nQ0vgxITj13zzmTD6aWq7HuHKRy
         9UTD/qgrI0j9SWPnEqds2gtvEyBN5lLc5ppcIr/HUxkZHErZ0j/JXs3mpz4/EPRWp+2X
         E9/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797764924; x=1798369724;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z7uYwWKKIkZgS7aFQ2aD7MBvXJ6jK8sTNrade975JiI=;
        b=QhpKEtDogZD0V5HolE02RY4a0m4hM8ferYikqrmv2DLMzXfXq9uqys3ezOeliQSz9+
         gZM1YlZePh85gDeHBEeEuTU+Cn1kru2vpUMi74QJvX7yPWuYMUVTX4Y7Sjazvgfs0d9l
         WygK14aszdutuTFRaAmXUJb7Aw2BYOkr4m7eXnIaplAGLAf0e+hYS7F/QX4ahZyl6Kt8
         YPxI8Vg6WvdlSkUYz602cvq2SA1iUL9EhSuEjuROHMWi1xXMV2b4Ud+JbQlUwyWKI/GD
         bKk9hzSCEyBcHcZbXVfk58sox4/pcdrJHGgw/2ApW7S+k7G6sN+4ytOiVL7S/L8BxwOI
         WPEg==
X-Forwarded-Encrypted: i=1; AL+hErHb8Glj8aq/kQBVU2nvzPRorjiOZB2L27cMnZoIeDLsfAv9zMRSu3pwRS2dRlWFHP/V/3NhsUnLarI4ACE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1TH3fcmtPSLoOyhbnxS8NOiWpQ6C598rFf+hZF6Vk6hqNtrmg
	3mc3uWJPZoW+6z5kQDc/QgzTDiO+uby9HA2Eo189Vf4njahHiVM/EJQN
X-Gm-Gg: AZFdTZcNERSAPjDjS13yRWbUzEaT2QAjcD4TMUczFC0wrttLOe41NJpjj92mc44J3gQ
	gKLS1vWHSswYeiolxYwZa+c2vnlPpzfIBB1ki9X9cGCwOS8IRf3vUTRAZqaMJsmID1YtWDt/p+o
	eH51tJfQiIvbtypKa0yc1ijdCYBwBIfioJS+J8RBZ4AMp5KGmmzEpPGlfXtw8Wt5tu3szfPGa52
	S5OYB2eLY7i8yrkkgDIh8cSU0hc1jqzj9fHT7yf5Fo9cZky9KBG42CTwXh0oBnblCqTgDcFBWjY
	HaEZ1vYpclvmJcXlGJEFo9P8JVHzHu6Da76zulZvdmUV83IXyBOrU9tTVSiEtuD9ef3bLrpabeD
	1q9y93F7wfXMgvnEIyoaQv0wwslKBtkxikP7w7abJP/1jZ/VT87hhyrI9emj+O9kibJjfMRcLTM
	kvsx/I+qA7LEmwU1HFtT2nG6tH2j0RbSB8GPsnmEFBpMHbeJFtuD1K2W11mw0vIX25yZk9V8PCR
	LIu+ecGN6/0IGxWelRbUeicgHecycP0gPB5ZrQtLbnxAKVeZWhMuxoNMwvDgW5s9hLMcdk4CFyr
	XBhw8kCvfVxBlFLui8vSJFFGpjFl1o4CUXYgeeaMRPfEmbvZQhU8/eguIoYy
X-Received: by 2002:a17:903:1a07:b0:2f1:73dc:f36d with SMTP id d9443c01a7336-2f580875433mr30982305ad.10.1797764923684;
        Sun, 20 Dec 2026 03:08:43 -0800 (PST)
Received: from localhost ([47.82.67.49])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm20569605ad.1.2026.12.20.03.08.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 03:08:43 -0800 (PST)
From: Guangshuo Li <lgs201920130244@gmail.com>
To: bp@alien8.de,
	tony.luck@intel.com
Cc: stevewong@hust.edu.cn,
	shyckless@gmail.com,
	linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2] EDAC/device: Fix double free on sysfs registration failure
Date: Sun, 20 Dec 2026 19:08:33 +0800
Message-ID: <20261220110833.48631-1-lgs201920130244@gmail.com>
X-Mailer: git-send-email 2.43.0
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

edac_device_alloc_ctl_info() allocates dev_ctl and passes it to
edac_device_register_sysfs_main_kobj() to initialize and register its
embedded kobject.

When kobject_init_and_add() fails, kobject_init() has already
initialized edac_dev->kobj with ktype_device_ctrl, so the error path's
kobject_put(&edac_dev->kobj) invokes edac_device_ctrl_master_release().
That release callback drops the module reference and calls
__edac_device_free_ctl_info(edac_dev), freeing the sub-arrays and
edac_dev itself. However:

  1. edac_device_register_sysfs_main_kobj() then dereferences the freed
     edac_dev to call module_put(edac_dev->owner) a second time; and
  2. edac_device_alloc_ctl_info() still holds its non-NULL local
     dev_ctl pointer (passed by value) and jumps to the free label,
     calling __edac_device_free_ctl_info(dev_ctl) a second time on the
     already-freed object.

Have edac_device_register_sysfs_main_kobj() release edac_dev on all
failure paths (returning immediately after kobject_put() once the
kobject has been initialized, and freeing edac_dev directly on earlier
failures while flattening the bus_get_dev_root() check), and return NULL
directly from edac_device_alloc_ctl_info() when sysfs registration
fails.

Fixes: 17ed808ad243 ("EDAC: Fix reference count leaks")
Reviewed-by: Suyuan Wang <stevewong@hust.edu.cn>
Tested-by: Suyuan Wang <stevewong@hust.edu.cn>
Cc: stable@vger.kernel.org
Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
---
Changes in v2:
  - Clarify in the commit message why __edac_device_free_ctl_info()'s
    if (ci) check does not prevent the double free (dev_ctl is passed by
    value and remains non-NULL in edac_device_alloc_ctl_info()), and
    note the UAF/double module_put(edac_dev->owner) in err_kobj_reg.
  - Collect Reviewed-by and Tested-by from Suyuan Wang's KASAN
    reproduction.
  - Rebase onto v7.4-rc7 and compile-test with W=1 (CONFIG_EDAC=y).
  - Link to v1: https://lore.kernel.org/linux-edac/20260714121113.1488956-1-lgs201920130244@gmail.com/

 drivers/edac/edac_device.c       |  2 +-
 drivers/edac/edac_device_sysfs.c | 20 +++++++++++++-------
 2 files changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/edac/edac_device.c b/drivers/edac/edac_device.c
index 638be1f47c59..522fc99e174e 100644
--- a/drivers/edac/edac_device.c
+++ b/drivers/edac/edac_device.c
@@ -133,7 +133,7 @@ edac_device_alloc_ctl_info(unsigned pvt_sz, char *dev_name, unsigned nr_instance
 	 */
 	err = edac_device_register_sysfs_main_kobj(dev_ctl);
 	if (err)
-		goto free;
+		return NULL;
 
 	/* at this point, the root kobj is valid, and in order to
 	 * 'free' the object, then the function:
diff --git a/drivers/edac/edac_device_sysfs.c b/drivers/edac/edac_device_sysfs.c
index 6359007701ba..37a82fe3c78b 100644
--- a/drivers/edac/edac_device_sysfs.c
+++ b/drivers/edac/edac_device_sysfs.c
@@ -252,15 +252,17 @@ int edac_device_register_sysfs_main_kobj(struct edac_device_ctl_info *edac_dev)
 	edac_dev->owner = THIS_MODULE;
 
 	if (!try_module_get(edac_dev->owner))
-		goto err_out;
+		goto free_ctl_info;
 
 	/* register */
 	dev_root = bus_get_dev_root(edac_subsys);
-	if (dev_root) {
-		err = kobject_init_and_add(&edac_dev->kobj, &ktype_device_ctrl,
-					   &dev_root->kobj, "%s", edac_dev->name);
-		put_device(dev_root);
-	}
+	if (!dev_root)
+		goto module_put;
+
+	err = kobject_init_and_add(&edac_dev->kobj, &ktype_device_ctrl,
+				   &dev_root->kobj, "%s", edac_dev->name);
+	put_device(dev_root);
+
 	if (err) {
 		edac_dbg(1, "Failed to register '.../edac/%s'\n",
 			 edac_dev->name);
@@ -279,9 +281,13 @@ int edac_device_register_sysfs_main_kobj(struct edac_device_ctl_info *edac_dev)
 	/* Error exit stack */
 err_kobj_reg:
 	kobject_put(&edac_dev->kobj);
+	return err;
+
+module_put:
 	module_put(edac_dev->owner);
 
-err_out:
+free_ctl_info:
+	__edac_device_free_ctl_info(edac_dev);
 	return err;
 }
 

base-commit: d89e1d186ec9271bf78e62771779e9fc03bf0fc3
-- 
2.43.0

