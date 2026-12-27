Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383276;
	b=aJqAzZXWwqvNf553xDYzIqamE+oJxBjGCAmN+u54sV33xSgPy/iHSyDEnMRwh5wBS6tu
	 47v07Pf6ZY/ro8ZTXyEzcXzjEz0ISk55IIENXcmNjca1Oxmjq0/lHYbGlMA4HbNPY3Qlg
	 kd4EYcMQT/s6/Zb008vWGpaIm+fb3z5HrDJRdyXP3/6XLjh4R65Yce5o9qp17oAppomvj
	 70OqEj2XH18rk+SJbi4vH6JcTCzfR4XjzP8+ros8Mr0zdeKX0JOJPLp9+pO02xHmYSyEk
	 UcnLZf0hIh8psNdTI9Xcay5r+SO7Wdedz5cOapoAl+5F/4nqimCT+1lcBpQ83ufMFcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JtI4LGV7IzvR7WsScZqFrmAWkOMmvHFHmq+cK5NT9uw=;
	b=0Bpq4r6pwKOHbEKCz5SEOXVESRcLM4D8iXJOclfmCJ/q9QWyh8/CMRmDI0+jot7BDkZJ
	 Ms616dkZ/+4Nh4OM9f3NAlXhg7pYXI6UcYigmEbGdYiV0CBYWHzPb88JtQSYQ+vndWsbn
	 L6QFb4ur1TWSpkAArRn7ufi0YFGkywgWomxTF0kSg0yWQ+iA2Jtu6i6tKKT/d1AlX1Z3b
	 2RTqfy1jK19da8QKzES9wlJ8SUL/H5UW40b1mfQITokFW/qby1hLaJ2oZY9iJmQwPXofy
	 dAhpkT4SWkZ5Ezw1vTD5fc4JoP3e68gJXz6OTlZn7QpJNkCBiQxslB/VdIuNi1d/Q/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMwE749+;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA7F606A6A5
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FA7F606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMwE749+
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-95157d59e0cso515740785a.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:54:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383275; x=1798988075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JtI4LGV7IzvR7WsScZqFrmAWkOMmvHFHmq+cK5NT9uw=;
        b=gMwE749+vBcntZy3yMNyDF90c7xJo6t/hiqnGd5GDT0xi/aJvC8Sl48mhs2pnuLBm1
         dRd/0ZGEICBcUtFN9lSIxkV3iF0ZjPUKZYhrwtHjhggWbwVHsp1DbTA6zbZ8m8wCv/lB
         2hH7mgJEo3D55eO17jVYt/ViTvNx7L++fR47Kq8Uvnj7c1taOLhXoFNyHwAkx3QGaWJx
         KJ0yN+DcsaE0JxdCb1ZOpGb2hrsAaH0UX2ed2zW/x09NeFm5t46P9DhoTW0gsyZE0Rlb
         CE9nVpe8fhWVQpql1+DzYIn/k4g9Pq2ox/QFvzYuKZLLSsCMrqI1NXrOiu8zKhWUqOfa
         nsCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383275; x=1798988075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JtI4LGV7IzvR7WsScZqFrmAWkOMmvHFHmq+cK5NT9uw=;
        b=gRq4XwzolUMqjLbXwh8JEl6Fw1iKECgM1XeSPLQlBDMgnJ5zNXBta25Aqytjk0zaqH
         teQdaG7eU6d+LpmpJdznoFwQNkUE4ul+8Qi3G4PYorTkQ4a+P5jIUI+I7rJsB0ddUg9Y
         uc318XvDaixm94IhuXbBfKf4Gk89qYxYUula1MW0mqIK8ml7NrfJKh6eOx7uO9wQZYIZ
         dXFsDI6QwmwqrFBWAq0tjIKbBry4KVqmh+fLF61LxmFgylroyQ6Qb+VrhivyeQE+ZjF+
         kKok1O6o2JHlPZ+QEEWXEUh/ElzFtRIk4UqftHY6PbfEQ8pLSguB+/WTc67c7JXv1BHe
         mcSQ==
X-Forwarded-Encrypted: i=1; AL+hErGhraFZNP/gS3RlsV8Yp91QoeqFX7zBcimA69UyVPMAaVFWt2nKeEdMUm8zQ/dGBMK31UKJdDs+/gzzlR4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMAZaoI0qxSOSxHum96hjKHLeqf3m4OfTiGs07jMtc+rR8ybUq
	RtEYnr+Vf2eFy1lYLJFfwFwKDXV6dCXHJ1EJXkvER3OETK7zLGHT+fP/
X-Gm-Gg: AZFdTZcryD8yRl+OPZjaToESI6CXvj6oy4L1uk8cIJOwxMD5Ajo3f5T2CHaeCkf8L7E
	6e//twUjHiwPN2LnHvzRp5tRLp/eWeZZXxcHUZ94EH3I89B/eHJ3Y4LarL9QnqiZQyCXCpNdmwu
	5p9Yeu2jPqfL1I6eaTHZVB2dEZTXejUQfDsKC9a50BWAVTKFUTcM+F86OEc7jWe18natCp2fehD
	DpYl7VJJ+Hiole8zonHkncpn5OTCJoZWVsuHstYZR8C7yjnZF6f5xyiprV5wYF2DuNVYZyxc2zk
	qmjv6/73feqhxNcduWdCGkE8IOEEF34f7YrNkRx1uJbTRVnMcxcdEWQiWPsmwOAWYH7CuGHzRrG
	F2PwPttsiCUnQU2uTFOaGh70lxVvkRpuUBsrSH3lCL7ml3CvTxu7a1bhX18jR1dNVOHF6fVLx5L
	Lg8yARK2ppz+YpZBBbKgXuaeC2IcrOTQryR7s5xFCHvCDFupbUj+NruLOML/g7pqzHSzs5KjQzG
	0V4I1Dv547uoeLqkU0XAtof/TRP5dX/fPWVXEQYTY1IbGI+laASrX21lz4ucvQHEu8OTGJa6ze/
	hpPQ2eVnzDhVk0NPh/9GriF57+B5bejFCnvz7RC5hPY7hGDPXjZbQKMOSDpKsER9sjSd7A+0fub
	LfAtYt121+APSTgadxDjcmoRTGrl3ABK5hRcF1X4+i1C5XNlk4nyJMYMSKLRvbth6f7EvCaAs
X-Received: by 2002:a05:620a:448f:b0:949:70ec:7e76 with SMTP id af79cd13be357-9562784233fmr2902112985a.1.1798383275148;
        Sun, 27 Dec 2026 06:54:35 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9526c2bca86sm1892317285a.14.2026.12.27.06.54.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:54:34 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Tejun Heo <tj@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>,
	devicetree@vger.kernel.org,
	driver-core@lists.linux.dev,
	selinux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [RFC PATCH 4/4] sysfs: remove the non-lazy private binary files
Date: Sun, 27 Dec 2026 09:54:29 -0500
Message-ID: <20261227145429.71634-5-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261227145429.71634-1-zhangfeionline@gmail.com>
References: <20261227145429.71634-1-zhangfeionline@gmail.com>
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

sysfs_create_priv_bin_file() and sysfs_remove_priv_bin_file() have no
users left: the devicetree was the only one, and creates the files of
its properties lazily now.

Remove them. All private binary files are lazy files from here on, and
kobj_type.priv_bin_ops->lookup() and ->populate() are not optional any
more.

Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
 fs/sysfs/dir.c        |  3 +-
 fs/sysfs/file.c       | 66 -------------------------------------------
 include/linux/sysfs.h | 34 ++++------------------
 3 files changed, 7 insertions(+), 96 deletions(-)

diff --git a/fs/sysfs/dir.c b/fs/sysfs/dir.c
index f8a5e0eee..62ee7646f 100644
--- a/fs/sysfs/dir.c
+++ b/fs/sysfs/dir.c
@@ -65,8 +65,7 @@ int sysfs_create_dir_ns(struct kobject *kobj, const struct ns_common *ns)
 	}
 
 	kobj->sd = kn;
-	if (kobj->ktype && kobj->ktype->priv_bin_ops &&
-	    kobj->ktype->priv_bin_ops->lookup)
+	if (kobj->ktype && kobj->ktype->priv_bin_ops)
 		kernfs_enable_lazy_dir(kn);
 	return 0;
 }
diff --git a/fs/sysfs/file.c b/fs/sysfs/file.c
index 634893489..c858c032e 100644
--- a/fs/sysfs/file.c
+++ b/fs/sysfs/file.c
@@ -662,72 +662,6 @@ static bool sysfs_is_priv_bin_file(struct kernfs_node *kn)
 	       kn->attr.ops == &sysfs_priv_bin_kfops_ro;
 }
 
-/**
- * sysfs_create_priv_bin_file - create a private binary file for an object
- * @kobj: object we are creating for
- * @name: name of the file
- * @mode: mode of the file, of which only the read bits are used
- * @size: size of the file, 0 if it is not known; reads are not bounded then
- * @priv: what &sysfs_priv_bin_ops.read gets to identify the file
- *
- * Return: 0 on success, a negative error code otherwise.
- */
-int sysfs_create_priv_bin_file(struct kobject *kobj, const char *name,
-			       umode_t mode, size_t size, void *priv)
-{
-	static struct lock_class_key key;
-	struct kernfs_node *kn;
-	kuid_t uid;
-	kgid_t gid;
-
-	if (WARN_ON(!kobj || !kobj->sd || !kobj->ktype ||
-		    !kobj->ktype->priv_bin_ops))
-		return -EINVAL;
-
-	kobject_get_ownership(kobj, &uid, &gid);
-	kn = __kernfs_create_file(kobj->sd, name, mode & 0444, uid, gid, size,
-				  &sysfs_priv_bin_kfops_ro, priv, NULL, &key);
-	if (IS_ERR(kn)) {
-		if (PTR_ERR(kn) == -EEXIST)
-			sysfs_warn_dup(kobj->sd, name);
-		return PTR_ERR(kn);
-	}
-	return 0;
-}
-
-/**
- * sysfs_remove_priv_bin_file - remove a private binary file of an object
- * @kobj: object
- * @name: name of the file
- * @priv: what the file was created with
- *
- * Nothing is removed if @name is not the private binary file that was created
- * with @priv. The caller must not create a file of that name at the same time.
- *
- * Return: 0 if the file was removed, -ENOENT if @kobj has nothing called
- * @name, -EEXIST if @name is something else.
- */
-int sysfs_remove_priv_bin_file(struct kobject *kobj, const char *name,
-			       const void *priv)
-{
-	struct kernfs_node *kn;
-	int ret = -EEXIST;
-
-	if (WARN_ON(!kobj || !kobj->sd))
-		return -EINVAL;
-
-	kn = kernfs_find_and_get(kobj->sd, name);
-	if (!kn)
-		return -ENOENT;
-
-	if (sysfs_is_priv_bin_file(kn) && kn->priv == priv) {
-		kernfs_remove(kn);
-		ret = 0;
-	}
-	kernfs_put(kn);
-	return ret;
-}
-
 /* serializes the creation of lazy files with sysfs_update_priv_bin_file() */
 static DEFINE_MUTEX(sysfs_lazy_mutex);
 
diff --git a/include/linux/sysfs.h b/include/linux/sysfs.h
index b7a495a85..c86696d1a 100644
--- a/include/linux/sysfs.h
+++ b/include/linux/sysfs.h
@@ -356,16 +356,13 @@ struct bin_attribute {
  * burden. All such files of an object are served by its
  * &kobj_type.priv_bin_ops.
  *
- * With @lookup, the object also has lazy files: private binary files that are
- * created only once they are used. They take no memory until then, and stay
- * from then on.
+ * The files are lazy: they are created only once they are used. They take no
+ * memory until then, and stay from then on.
  *
- * @lookup: optional; @name is looked up in the directory of the object and is
- *	    not there: call sysfs_create_lazy_priv_bin_file() if it is a lazy
- *	    file
- * @populate: needed with @lookup; the directory of the object is about to be
- *	      listed: call sysfs_create_lazy_priv_bin_file() for all the lazy
- *	      files
+ * @lookup: @name is looked up in the directory of the object and is not
+ *	    there: call sysfs_create_lazy_priv_bin_file() if it is a lazy file
+ * @populate: the directory of the object is about to be listed: call
+ *	      sysfs_create_lazy_priv_bin_file() for all the lazy files
  *
  * Both return 0, or the error of sysfs_create_lazy_priv_bin_file(), which
  * fails the lookup or the listing.
@@ -474,11 +471,6 @@ int __must_check sysfs_create_bin_file(struct kobject *kobj,
 void sysfs_remove_bin_file(struct kobject *kobj,
 			   const struct bin_attribute *attr);
 
-int __must_check sysfs_create_priv_bin_file(struct kobject *kobj,
-					    const char *name, umode_t mode,
-					    size_t size, void *priv);
-int sysfs_remove_priv_bin_file(struct kobject *kobj, const char *name,
-			       const void *priv);
 int sysfs_create_lazy_priv_bin_file(struct kobject *kobj, const char *name,
 				    umode_t mode, size_t size, void *priv);
 void sysfs_update_priv_bin_file(struct kobject *kobj, const char *name);
@@ -648,20 +640,6 @@ static inline void sysfs_remove_bin_file(struct kobject *kobj,
 {
 }
 
-static inline int sysfs_create_priv_bin_file(struct kobject *kobj,
-					     const char *name, umode_t mode,
-					     size_t size, void *priv)
-{
-	return 0;
-}
-
-static inline int sysfs_remove_priv_bin_file(struct kobject *kobj,
-					     const char *name,
-					     const void *priv)
-{
-	return 0;
-}
-
 static inline int sysfs_create_lazy_priv_bin_file(struct kobject *kobj,
 						  const char *name,
 						  umode_t mode, size_t size,
-- 
2.47.3

