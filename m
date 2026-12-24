Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098305;
	b=Kv3eLrRhwKxXJ6N2Xsg30CRoQgs4E0VMo0HysssEv2zWYd7xB2+jMtPbx3jHD8T/sTWy
	 niO/LukPwGEwKC8TfJlj+5oO1tzZFDheZWLatdAvMOuufRYf0WVKVEnVN9ZZEPGCxom3N
	 jJ5ebn3amJfWJMWvD4i2raTMHBQSUzomG78iwWwKWLFhjT7BZKttZvwL/KPZnTq6WHSBG
	 0zMFGAg0XFlYJCVfqlgFKpeMCDL3/mBlZiqioph7G2GbATy/0rIrs4Q88kNNvnT8D+oCH
	 WbGbduMBmb9vdQtIS+izRs8bv/CCBvPjpJ97YGQuYkQTBjOQNdmMfyoDtnxKzmy9seQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9GCdmx/YCeR8p7M+0KgsjZ3uQwXJfbfMXeO25yObC3E=;
	b=XdGha117nJIX6Wif4Bjm02DKAlE0AMVGmwaTy8pFs9DORqE90XI97sPrSNvl04h5RDzF
	 BJhGj4XbyDmiE9FO4KkQblle3vh0gjfvgsakJfQFcX2aL+IeyXHRlMm5xX4p2lHDMtxZX
	 y+1m59Xd456Y8tT7iSmd2b3t8JQxbbZgh+57RKr0DhlG8ys6+Nk7PFN5j4UfNmluhqG8S
	 F/0Dg4UHrL5Wmiy+YMK6LHLYzt8pGKSvVZTYWt4NBo5QWVynViG/IGzNhdT4S6CkC/RtT
	 MBaOhnOslNwPrbSaBcSM5PRSXIKZSOE8m/edAlSILnAwVtFr1uoptgnDv+EewvzfWZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPTFAKIa;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D586A606A337
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D586A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPTFAKIa
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f7607efdb3so23409855ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:45:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798098304; x=1798703104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9GCdmx/YCeR8p7M+0KgsjZ3uQwXJfbfMXeO25yObC3E=;
        b=zPTFAKIane6IBhV3SFD/suuNcZ01Cv2jBG3P7moHwhwNUCXj4tV8mdVEGhgBVz7Msx
         8pJza5dFqTgquF+n5MJgStQEaJXE7M32eSHcI3AjARPKkXkSuektieuRTT1G89pE3RE5
         p/VempgPsJPk/ZlpgaaNIC6Ls3PUTwqaJGRkEyo4laR5gglZTtM9NN09CCIvkc5yX3sx
         yk2+APaLXkP4ur3BS/3Sr8Z7XL6La3yPiNE2t9j5Z5VvJdrjadUXl3yTHZ8hxvFjkqU/
         SLW6gOyo/JIFL91B+bw9JZvmKFTH/caGtlckiQmWAwQnfnNI8ZnGbm15XFp4KqFQpwea
         5l/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798098304; x=1798703104;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9GCdmx/YCeR8p7M+0KgsjZ3uQwXJfbfMXeO25yObC3E=;
        b=jC3na5t4YnUr+8ulZcqf2F8IaApyfkm5Oy+3eaTUbSxJBJYW4gXxEZBU+XJjHz9Ri3
         jJ6Ddn2pM+85uh/SIigGolD80+Fb1ZHZVjGTvQY83Cvfg726lLuBypqXlcfl7yOXVjty
         r+RzC4kCyo2uSIBLhhJreTtxf+GRV+jYwHmElR9Y2RE1nEqTY0u6Hl1Vi0/dHTvCeHEO
         R1gYJAeOwXzwielOTuWuiOWiL6xppYyVPyKruLUboChQhvfOkqX3ANzmSbngE6HeWqkB
         kphhzZRRBio4HlCirtsj3CG6vLj48P5qjCzVvFAmcVgVrX9sCO+W17+L8IIERh9NaO59
         4NQA==
X-Forwarded-Encrypted: i=1; AL+hErGA3KBzSwLefzzfShrPpzma5TiQxteolj8fcDi7cPqLx01I2PkMt51eh8oAoO++elG31ntOj6KmwUPUUa8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4kiFNnCWIsAc7bD8zuUTFzPZ2xSm1ndtmyBXs7Bs75QmB5UCB
	TMgpGyCvNbMo8Emo5tl6AktCY2YbxRIbT1h8ILlO/MZAqR24Fai0QjP9
X-Gm-Gg: AZFdTZegNWqBSc9YKQ4Z2e4dyObpup+nXsBoTJFQ9hmMBFapy6kJuZ3IPH0FLSRgarZ
	6fYFJYBouP27uJj1zqHiFU/HQU3Az4qLaNBICN968xki4QaT/jDtlutzNWxHnYTBjKxfAapWYmc
	LGprZFPI/oQ/GcI8gOEtVFxfMno0S2QwskLN9Xz8AoFvBDij/klu13ZWMIN+EpofSzRfaaaxwqQ
	prZzRllClgCcnrDLBI2xSGFQNfuAjk6YB+BDdUNulnWgUxHv9JOu4r+xDfm0nxiihnIOToMT5TA
	R5ACE3R/W1bw84v4EhG3lRASrVqhFygZYtHSoZHOJjdWWoTHSqnuVxfvPkDdWOVRsBwUH4fy4ty
	W0Oe5O6FtRAg6Ex2OyyQ5INsu9YSQkFJYGGTIIMZEd+lU7vz1nVrFlAPzkcJttZRDjjWpP4+sbX
	HuPOCyXmNXrAYHbStrBKtTz5/y61B2X9RQr/Wdkars0p81rYok0KgQOyDPpRwLlhijYKn9u0Irz
	D1fWOWvB7zwdicTp6Yo1hxCGdB0pestFRyyBRWKwAwp14r44hFGljHBPl+wmW5aOFrUtaKZbkaH
	I2RraVg5Rcas6LNv6zk84VGeJZpO/8vrp+l8iqrVSmqJNrO7LIroCTQRo3P71ApgF81e2nnbeBq
	EZhqJ3I/+4xvZHpW6l3J+yQgwrFaRbODpkg==
X-Received: by 2002:a17:903:b0e:b0:2f7:349f:a746 with SMTP id d9443c01a7336-2f7722fd226mr81389925ad.16.1798098304168;
        Wed, 23 Dec 2026 23:45:04 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm79632135ad.35.2026.12.23.23.45.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:45:03 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Viresh Kumar <vireshk@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Alex Elder <elder@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: greybus-dev@lists.linaro.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] staging: greybus: fw-management: fix use-after-free on cdev close
Date: Thu, 24 Dec 2026 13:14:53 +0530
Message-ID: <20261224074453.263279-2-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224074453.263279-1-danishkhateeb03@gmail.com>
References: <20261224074453.263279-1-danishkhateeb03@gmail.com>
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

If the interface is removed while its char device is open,
fw_mgmt_release() frees struct fw_mgmt on the last close. The cdev is
embedded in it, and __fput() still uses the cdev after that:

  BUG: KASAN: slab-use-after-free in cdev_put+0x17/0x30
   cdev_put+0x17/0x30
   __fput+0x278/0x390
  Freed by task 75:
   fw_mgmt_release+0x1a/0x20
   __fput+0x23e/0x390

Embed the struct device as well and use cdev_device_add(), so that the
cdev keeps the structure alive. Commit 983cc2c7efbc ("greybus: raw: fix
use-after-free on cdev close") did the same for the raw driver. The kref
and the lookup list are no longer needed.

An open() that races with the removal can now succeed, but its ioctls
still fail with -ENODEV.

Fixes: 013e66537273 ("greybus: fw-management: Add firmware-management protocol driver")
Cc: stable@vger.kernel.org
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    Tested in the same way as patch 1.
    
    An LLM was used to help with this patch.

 drivers/staging/greybus/fw-management.c | 115 +++++-------------------
 1 file changed, 20 insertions(+), 95 deletions(-)

diff --git a/drivers/staging/greybus/fw-management.c b/drivers/staging/greybus/fw-management.c
index 5d01da6b6eb9..91a9d8b05a83 100644
--- a/drivers/staging/greybus/fw-management.c
+++ b/drivers/staging/greybus/fw-management.c
@@ -23,16 +23,13 @@
 struct fw_mgmt {
 	struct device		*parent;
 	struct gb_connection	*connection;
-	struct kref		kref;
-	struct list_head	node;
 
 	/* Common id-map for interface and backend firmware requests */
 	struct ida		id_map;
 	struct mutex		mutex;
 	struct completion	completion;
 	struct cdev		cdev;
-	struct device		*class_device;
-	dev_t			dev_num;
+	struct device		dev;
 	unsigned int		timeout_jiffies;
 	bool			disabled; /* connection getting disabled */
 
@@ -61,49 +58,15 @@ static const struct class fw_mgmt_class = {
 
 static dev_t fw_mgmt_dev_num;
 static DEFINE_IDA(fw_mgmt_minors_map);
-static LIST_HEAD(fw_mgmt_list);
-static DEFINE_MUTEX(list_mutex);
 
-static void fw_mgmt_kref_release(struct kref *kref)
+static void fw_mgmt_dev_release(struct device *dev)
 {
-	struct fw_mgmt *fw_mgmt = container_of(kref, struct fw_mgmt, kref);
+	struct fw_mgmt *fw_mgmt = container_of(dev, struct fw_mgmt, dev);
 
 	ida_destroy(&fw_mgmt->id_map);
 	kfree(fw_mgmt);
 }
 
-/*
- * All users of fw_mgmt take a reference (from within list_mutex lock), before
- * they get a pointer to play with. And the structure will be freed only after
- * the last user has put the reference to it.
- */
-static void put_fw_mgmt(struct fw_mgmt *fw_mgmt)
-{
-	kref_put(&fw_mgmt->kref, fw_mgmt_kref_release);
-}
-
-/* Caller must call put_fw_mgmt() after using struct fw_mgmt */
-static struct fw_mgmt *get_fw_mgmt(struct cdev *cdev)
-{
-	struct fw_mgmt *fw_mgmt;
-
-	mutex_lock(&list_mutex);
-
-	list_for_each_entry(fw_mgmt, &fw_mgmt_list, node) {
-		if (&fw_mgmt->cdev == cdev) {
-			kref_get(&fw_mgmt->kref);
-			goto unlock;
-		}
-	}
-
-	fw_mgmt = NULL;
-
-unlock:
-	mutex_unlock(&list_mutex);
-
-	return fw_mgmt;
-}
-
 static int fw_mgmt_interface_fw_version_operation(struct fw_mgmt *fw_mgmt,
 						  struct fw_mgmt_ioc_get_intf_version *fw_info)
 {
@@ -370,22 +333,8 @@ static int fw_mgmt_backend_fw_updated_operation(struct gb_operation *op)
 
 static int fw_mgmt_open(struct inode *inode, struct file *file)
 {
-	struct fw_mgmt *fw_mgmt = get_fw_mgmt(inode->i_cdev);
-
-	/* fw_mgmt structure can't get freed until file descriptor is closed */
-	if (fw_mgmt) {
-		file->private_data = fw_mgmt;
-		return 0;
-	}
-
-	return -ENODEV;
-}
-
-static int fw_mgmt_release(struct inode *inode, struct file *file)
-{
-	struct fw_mgmt *fw_mgmt = file->private_data;
+	file->private_data = container_of(inode->i_cdev, struct fw_mgmt, cdev);
 
-	put_fw_mgmt(fw_mgmt);
 	return 0;
 }
 
@@ -549,7 +498,6 @@ static long fw_mgmt_ioctl_unlocked(struct file *file, unsigned int cmd,
 static const struct file_operations fw_mgmt_fops = {
 	.owner		= THIS_MODULE,
 	.open		= fw_mgmt_open,
-	.release	= fw_mgmt_release,
 	.unlocked_ioctl	= fw_mgmt_ioctl_unlocked,
 };
 
@@ -589,15 +537,15 @@ int gb_fw_mgmt_connection_init(struct gb_connection *connection)
 	init_completion(&fw_mgmt->completion);
 	ida_init(&fw_mgmt->id_map);
 	mutex_init(&fw_mgmt->mutex);
-	kref_init(&fw_mgmt->kref);
 
-	mutex_lock(&list_mutex);
-	list_add(&fw_mgmt->node, &fw_mgmt_list);
-	mutex_unlock(&list_mutex);
+	device_initialize(&fw_mgmt->dev);
+	fw_mgmt->dev.parent = fw_mgmt->parent;
+	fw_mgmt->dev.class = &fw_mgmt_class;
+	fw_mgmt->dev.release = fw_mgmt_dev_release;
 
 	ret = gb_connection_enable(connection);
 	if (ret)
-		goto err_list_del;
+		goto err_put_device;
 
 	minor = ida_alloc_max(&fw_mgmt_minors_map, NUM_MINORS - 1, GFP_KERNEL);
 	if (minor < 0) {
@@ -606,36 +554,24 @@ int gb_fw_mgmt_connection_init(struct gb_connection *connection)
 	}
 
 	/* Add a char device to allow userspace to interact with fw-mgmt */
-	fw_mgmt->dev_num = MKDEV(MAJOR(fw_mgmt_dev_num), minor);
-	cdev_init(&fw_mgmt->cdev, &fw_mgmt_fops);
-
-	ret = cdev_add(&fw_mgmt->cdev, fw_mgmt->dev_num, 1);
+	fw_mgmt->dev.devt = MKDEV(MAJOR(fw_mgmt_dev_num), minor);
+	ret = dev_set_name(&fw_mgmt->dev, "gb-fw-mgmt-%d", minor);
 	if (ret)
 		goto err_remove_ida;
 
-	/* Add a soft link to the previously added char-dev within the bundle */
-	fw_mgmt->class_device = device_create(&fw_mgmt_class, fw_mgmt->parent,
-					      fw_mgmt->dev_num, NULL,
-					      "gb-fw-mgmt-%d", minor);
-	if (IS_ERR(fw_mgmt->class_device)) {
-		ret = PTR_ERR(fw_mgmt->class_device);
-		goto err_del_cdev;
-	}
+	cdev_init(&fw_mgmt->cdev, &fw_mgmt_fops);
+	ret = cdev_device_add(&fw_mgmt->cdev, &fw_mgmt->dev);
+	if (ret)
+		goto err_remove_ida;
 
 	return 0;
 
-err_del_cdev:
-	cdev_del(&fw_mgmt->cdev);
 err_remove_ida:
 	ida_free(&fw_mgmt_minors_map, minor);
 err_connection_disable:
 	gb_connection_disable(connection);
-err_list_del:
-	mutex_lock(&list_mutex);
-	list_del(&fw_mgmt->node);
-	mutex_unlock(&list_mutex);
-
-	put_fw_mgmt(fw_mgmt);
+err_put_device:
+	put_device(&fw_mgmt->dev);
 
 	return ret;
 }
@@ -649,9 +585,8 @@ void gb_fw_mgmt_connection_exit(struct gb_connection *connection)
 
 	fw_mgmt = gb_connection_get_data(connection);
 
-	device_destroy(&fw_mgmt_class, fw_mgmt->dev_num);
-	cdev_del(&fw_mgmt->cdev);
-	ida_free(&fw_mgmt_minors_map, MINOR(fw_mgmt->dev_num));
+	cdev_device_del(&fw_mgmt->cdev, &fw_mgmt->dev);
+	ida_free(&fw_mgmt_minors_map, MINOR(fw_mgmt->dev.devt));
 
 	/*
 	 * Disallow any new ioctl operations on the char device and wait for
@@ -664,17 +599,7 @@ void gb_fw_mgmt_connection_exit(struct gb_connection *connection)
 	/* All pending greybus operations should have finished by now */
 	gb_connection_disable(fw_mgmt->connection);
 
-	/* Disallow new users to get access to the fw_mgmt structure */
-	mutex_lock(&list_mutex);
-	list_del(&fw_mgmt->node);
-	mutex_unlock(&list_mutex);
-
-	/*
-	 * All current users of fw_mgmt would have taken a reference to it by
-	 * now, we can drop our reference and wait the last user will get
-	 * fw_mgmt freed.
-	 */
-	put_fw_mgmt(fw_mgmt);
+	put_device(&fw_mgmt->dev);
 }
 
 int fw_mgmt_init(void)
-- 
2.98.0

