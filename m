Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643902;
	b=uLsRmw+V7v5iwXpTKyrahwrTHIsjikrVY1qpbrcdcJL3SYavL79au0Ry7yYHhr/9k6NL
	 ISJMiNiLTWZJpdraLCW40p6ob5iC2eD6o+1LCTkvASMNwIGNRGk8fOQ9g7kvZJhN5eZ5s
	 kAhQnhIGIOAAaQoIGR62Kl1JaoEr8HNH6X/0jP7Kx6F7xvE5vi5nn7sIrJA8YTGt49YrD
	 Oqguy0dkK5LVTfO9ZQ/nkOuSq1KuEcW+M8vZNnQ6teKn2nI8t2eLzo1zyDhyEm1AodEaK
	 ztyZGnNceP9KdSTjam4qUvkLZQrbhYE0IRs8TfMbmYXzwuijJhHbJ9aSsuSRHtuVHWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SbOC9PkozA/AnRZ1dR0PHAOmcMj24BCrVCRUlECvsTU=;
	b=EPXvLeTDjw7Xst3J6gicU8dzxZxrYhR2N3H0V5t9rSbp0+djGaf3b0fz7F6XB6bGfAQY
	 8vp01+3cRmkHYQh02c0fh3e8pnGTAupNWNakgUY+KLBULEmjdC5+zGONr+oiy79gshY7R
	 jtJVd4qEQFkYVjPR/Ma9HJ/mW2THw7lHyo/AelXOlxVGpSR4yfkwzoKUyUayeJvzV0Z0T
	 WcxzVzxMfADv9cqR9DuBNTMdKS4CtNv95OVBbWGUUbKRRmmUfMWxjurXavge3Wz7rE1rZ
	 WcWtcKbNhvzag2cD4UKE20q2akMLzNC4eiQvwwMoqaSVRi48KeAF7K+RHyj6V9knh/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oycWjKir;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85DEF606A697
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85DEF606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oycWjKir
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-930c0f9c1b1so983873085a.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:18:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643901; x=1799248701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SbOC9PkozA/AnRZ1dR0PHAOmcMj24BCrVCRUlECvsTU=;
        b=oycWjKirQtmDVUOhhndWHHfJiaFCwb7URazb9hXzXxFb6a8VCj5kqXAfs2M8H/1FBu
         H7w8gMST7bKC30Vyft2QgsKHFkksgf74X1NTJih3tvggb4r9XOMggqOW2TP56Oq1RApK
         n5tlvvAJ1iMoBn0qnRX/emGlI6wvnmCnbwxK4tJ2u7rO1pIuiFMpyhoXphiQv1Z/KeK3
         VBvwYpj7hjSUE4cWd5QFCRKOoie5iQYxLrcDxn6mvGV/jvHtInbeZS8KXG0dJZa9KfxW
         a6Cpy6u+tchf+zNBoLeCmGiYAwxyXl0D+46FiSioN5DDqkQvuNmp73Fga82Iromac6Ew
         RK7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643901; x=1799248701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SbOC9PkozA/AnRZ1dR0PHAOmcMj24BCrVCRUlECvsTU=;
        b=yffxKCRp9oGD+zn2UsNeEcsNqAtGWcyvgEFInW9qgVIx8hsMG53f1DR64uO4oyVZAe
         iNten3Kz2eFyUHBL0Pf2ccWbqYALbnhJiY0lnBu1ioOVj4emzEavRnDYco7GdUs2wIP8
         qL+qSKnqMB5qTwZG47PPTKM3s/e75QMa5OUJy23IjYinMvKBu3KZbaAOFvT2NTqeMFT+
         AIuNwJxqg3xPv/tjBrS3Y9t31l7NdtrEB8wI3TRaFvZBL1uPRJOK/sNMQN9Y8aU5j2wD
         HqR26wmQqr4b95xOEr1cshzq/jQqPT3rOXfE5dIlrlErrykugApLtX8sVPAPKY+qJntT
         OLMw==
X-Forwarded-Encrypted: i=1; AL+hErEo6ioZMjAhSOdbILL/NItsBe4zAp8RkKAMqh+VDBTGqB3gDg0sQVuYzKcFXDSH6j20ZzjZoSEUjHxGY9k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTUMp2Hx65cr8qrHxNZpA97NtWnecxLTbYyYbOTqROz6mITd5T
	XwQ5S8t94Ec9LPa+AHMwiW/8KA8bjZ4us+GswdoHlRfoinf8YZeUtpSc
X-Gm-Gg: AZFdTZdrZ6EkkgbXM/E6uTd92nzlJ04NjfyZtnyVdHd0UeaJH0Qg10uJ5HWtzyTBbkd
	3PHvZIg6ZVuywPnafR0HxVv45SFafoUSPVIO7aMSeF1iKGvtWW53j63TjJqmU3FJWSoeCGMh+Xc
	jNcm4UY9hRk3KU2WqosCJPJkvqMjIBK0IMtIwb6/PBuegNGbws2FGSXIRvhhHm8M2ECiy8vtVS2
	C2KHnCgFXgCxeKDIiNy9bNGVWCjHeVetAgX0u1pNVRR9vXNi5nWg44WZYeW1GaufE4Snp9FR0+p
	6cYIuzWWNIJyN5g1ba2PaMSDKQscSqrCXhvLC9Bql0StYQVpxcu55O+MDaWLSCYU2z/IFH1LCuq
	J/45LCFJMgpgDc4V9fQPEaU2Yo/DsFa097uIMXwwhJ8b6V+UhGulzBAnhjqcPkatsE0YrCldqiP
	pFAOY2yjYo3VV/IoeiZZKswhwr88VMdk14UK61Jb54AmCHiOwcaRoC9Thj32cGHIa+pGXsqdidZ
	jsr1XbYzSMStERZ25mtcGueYxafTRHUcdpkie3qS8d7f9nXfO/wIcq5zGEKQk7L5I9o6eaqXQv3
	4HM8oEBl6zR0iKOXM+qybvGMIIl7HgQSJwAfXsdwHMSvGD/H99ZBTN8iW2HYHQ/kHpiiZRlI9aH
	w3Y/a0b+5mYqaDR1N0EzGM7SPxKHy+C4FTtR9h93VKoFm79dr9AU=
X-Received: by 2002:a05:620a:290e:b0:94a:d3a7:2f62 with SMTP id af79cd13be357-9562c0022camr4463136585a.83.1798643901439;
        Wed, 30 Dec 2026 07:18:21 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:398d:593f:430:db23])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95323cac1a0sm2442645785a.37.2026.12.30.07.18.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 07:18:21 -0800 (PST)
From: "Pengfei Zhang (Xiaomi)" <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>,
	devicetree@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [PATCH v2 3/3] of: Drop the bin_attribute from struct property
Date: Wed, 30 Dec 2026 10:18:16 -0500
Message-ID: <20261230151816.77175-4-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261230151816.77175-1-zhangfeionline@gmail.com>
References: <20261230151816.77175-1-zhangfeionline@gmail.com>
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

Every struct property embeds a struct bin_attribute for its file in
/sys/firmware/devicetree, which repeats the name, the length and the
value of the property.

Use private binary files of sysfs and drop it. struct property goes
from 112 to 40 bytes on 64-bit with CONFIG_OF_DYNAMIC.

The pointer that identifies a file is the property. Nothing records
any more whether a property has a file: sysfs_remove_priv_bin_file()
leaves alone what was not created for the property, such as the child
node that had its name.

The file is gone, and all reads of it have returned, before
of_remove_property() or of_update_property() return, so the pointer is
not used after the caller frees the property, as pseries does.

Nothing changes for user space. On arm64, with the devicetree of an
SM8550 phone (3591 nodes, 17351 properties), 1216 KiB less are
reserved at boot for the unflattened tree.

Signed-off-by: Pengfei Zhang (Xiaomi) <zhangfeionline@gmail.com>
---
 drivers/of/kobj.c  | 43 ++++++++++++++++++-------------------------
 include/linux/of.h |  3 ---
 2 files changed, 18 insertions(+), 28 deletions(-)

diff --git a/drivers/of/kobj.c b/drivers/of/kobj.c
index 42a0356c9..3dd8d95bf 100644
--- a/drivers/of/kobj.c
+++ b/drivers/of/kobj.c
@@ -26,19 +26,24 @@ static void of_node_release(struct kobject *kobj)
 }
 #endif /* CONFIG_OF_DYNAMIC */
 
+static ssize_t of_node_property_read(struct kobject *kobj, void *priv,
+				     char *buf, loff_t offset, size_t count)
+{
+	struct property *pp = priv;
+
+	return memory_read_from_buffer(buf, count, &offset, pp->value, pp->length);
+}
+
+static const struct sysfs_priv_bin_ops of_node_priv_bin_ops = {
+	.read = of_node_property_read,
+};
+
 const struct kobj_type of_node_ktype = {
 	.release = of_node_release,
+	.priv_bin_ops = &of_node_priv_bin_ops,
 };
 EXPORT_SYMBOL_IF_KUNIT(of_node_ktype);
 
-static ssize_t of_node_property_read(struct file *filp, struct kobject *kobj,
-				const struct bin_attribute *bin_attr, char *buf,
-				loff_t offset, size_t count)
-{
-	struct property *pp = container_of(bin_attr, struct property, attr);
-	return memory_read_from_buffer(buf, count, &offset, pp->value, pp->length);
-}
-
 /* always return newly allocated name, caller must free after use */
 static const char *safe_name(const struct kobject *kobj, const char *orig_name)
 {
@@ -79,9 +84,6 @@ int __of_add_property_sysfs(struct device_node *np, struct property *pp)
 	if (!of_kset || !of_node_is_attached(np))
 		return 0;
 
-	/* Without a name there is no file to remove */
-	pp->attr.attr.name = NULL;
-
 	kn = sysfs_get_dirent(np->kobj.sd, pp->name);
 	if (kn) {
 		sysfs_put(kn);
@@ -90,15 +92,9 @@ int __of_add_property_sysfs(struct device_node *np, struct property *pp)
 		return 0;
 	}
 
-	sysfs_bin_attr_init(&pp->attr);
-	pp->attr.attr.name = pp->name;
-	pp->attr.attr.mode = secure ? 0400 : 0444;
-	pp->attr.size = secure ? 0 : pp->length;
-	pp->attr.read = of_node_property_read;
-
-	rc = sysfs_create_bin_file(&np->kobj, &pp->attr);
-	if (rc)
-		pp->attr.attr.name = NULL;
+	rc = sysfs_create_priv_bin_file(&np->kobj, pp->name,
+					secure ? 0400 : 0444,
+					secure ? 0 : pp->length, pp);
 	WARN(rc, "error adding attribute %s to node %pOF\n", pp->name, np);
 	return rc;
 }
@@ -108,11 +104,8 @@ void __of_sysfs_remove_bin_file(struct device_node *np, const struct property *p
 	if (!IS_ENABLED(CONFIG_SYSFS))
 		return;
 
-	/* The name was taken or the file could not be created */
-	if (!prop->attr.attr.name)
-		return;
-
-	sysfs_remove_bin_file(&np->kobj, &prop->attr);
+	/* Removes nothing if the name was taken when the property was added */
+	sysfs_remove_priv_bin_file(&np->kobj, prop->name, prop);
 }
 
 void __of_remove_property_sysfs(struct device_node *np, const struct property *prop)
diff --git a/include/linux/of.h b/include/linux/of.h
index 44d83133a..ae28613c8 100644
--- a/include/linux/of.h
+++ b/include/linux/of.h
@@ -36,9 +36,6 @@ struct property {
 #if defined(CONFIG_OF_PROMTREE)
 	unsigned int unique_id;
 #endif
-#if defined(CONFIG_OF_KOBJ)
-	struct bin_attribute attr;
-#endif
 };
 
 #if defined(CONFIG_SPARC)
-- 
2.47.3

