Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383197;
	b=3L/RqedASUxiTaNJFzhu940YNgE3bkdsYlcKIpPMMMLXKznVU9SxH7jLUq58FtTp9kKN
	 OlhhNzD5l7Qk9HJs7aA+O8p1YP/4tW6GqoW9QD4YFqQuphq6a+n0gnFrVeurZQEdGNyVq
	 XRBJEvvQJWkcjEnszn4JUHumW86Yov3vgmswW9oBh7pLRjwHfQU5Xi9fknugiir0BHIwM
	 pIO9ez9aJJLsLFL+2Q9hiw257MXmR2XulyvsK7G6mhYRRigttSOWu13lT7RQhENimofOB
	 am4qekzmk2EtqCX3/Va9hZG5S/a6WC/O6Qj2AYAjI7bvTYMkD7NAzQCvkpfod8QDE7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5v+ZvOLkGKHRrQ8JupC14wGwADfHLBQoNvyxIsXGnqU=;
	b=RRy0WQ1r2IKQuLHlqYN9QbdSRmjvYNZyUZXpuWbzQHm9yjly7ox3lwtJy6XpE+KjiIqi
	 NVsMm3QNgsPuSUwrzyoHnqUXG8NK1N9aHAjF60+9r3HbIbymRJYv+9TLtyzfzwQ1URJdq
	 HwbPOoAZwm2rRKwsYs4/T7djBNYnhSifiPuRntxy8/lfeD6CGpXaaEO97IQAb1zjZrxWM
	 SnJiXxfWEByuvq0SR0VDDjVrr8glAc1rFsEUrgD4Y8TjWR4JQ/A53WJFp15j2okuIelNj
	 AisAxpGjmbYvVO3xeNFr0cczUu6WomCLfEjqUxIXpmnuyT9AjwoTVesvHVTzQVeMx3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oux2sGZv;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546D3606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 546D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oux2sGZv
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94f7bb4890dso756479785a.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383196; x=1798987996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5v+ZvOLkGKHRrQ8JupC14wGwADfHLBQoNvyxIsXGnqU=;
        b=oux2sGZvI6+Dxwlo8iSK/rBHJNxsvr/uWsGI5UKbO+aCU0fUB8/vkQ+LQh8sKcRYE2
         AzO/zAJeeKN6ujupFJBAScIHWp73Y9y1P+UMYO/hPX8jcWlAkeVsilWyf7kWgBqTgqLn
         lZBYYmSbeFurNsvW7PsKYww7v9XvwgST9I8uWaE0PVWgnEviP8WX8jyuEcQOobxbgVds
         I0WQRb6fT+A2T/sTm7dqwr8ZBrRyrjSEH3HLJZyWuCJExHNco8HGJ2lhOSfwTNlUej9w
         TLNVnbhEYOmUmVeY58mali1uFr5a4K0b7u6amp+CYk8CsF3TXbeo6C++i7/QZFZTJuK0
         uWYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383196; x=1798987996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5v+ZvOLkGKHRrQ8JupC14wGwADfHLBQoNvyxIsXGnqU=;
        b=ASJwsGQEUhXarAxal+AdBAiqNQVWeJMy7Kwa+53HDkjHo28Myf+iupHUOMzFcwJ1N6
         rvKuau89pEfCCy75BejQWfAKqqDWfohqWU5y9VzhZHo9sxOugm9vdiri5M/K4aSlxsSN
         N8SiZkjoXfWprarMDdZDWlVjzxU82YWOrw2IWG51nvpiLkexO9HKLv6glccmHkQ/b8Ra
         lDG+FF6cudxkDAPoQfKpxxo5XDyJRhxX0gtDnlyiubYfoSPWbF9jfzWk0VL3q+dpqmJH
         WguYawigT1AiUGAm31WukbWeA+MIS4CPWKxPSHAMY0exzKcSfbxjjQ/pHQLMzBlQ994J
         zGoA==
X-Forwarded-Encrypted: i=1; AL+hErExJYzHwdqv2TrkK4jJ9YS+zikZDRnTNbuomgEFKfiQj9KivolswFnaIJrTYuQLSQOcJax78JbARz57xjM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeC/U5fkboRTAV2t8Kl8muXLyK5nV7toLSGwCPGoKWLj4o2GAz
	LYDpa1p64LzLqivueXiJz7GXUBufIDlU5Gbu9O/M3e+qi9o4CzlF8HwJ
X-Gm-Gg: AZFdTZfqEZbKzc2xmjs0GvY81QLKAuM+G9aVFNGJoQ2UcFyB5HfXvOKreRicO1ACBbb
	b5PGPAjcNTs0oM0hmmA9kKFRAHdmvbf089Wbo0qMhwYZ3jmVlujnOErKUcqB67a391TOAOAJbI8
	crSqrlZggcHaADtuzwdIUYHiCEHNoDuF8ox+ZYNzh5ANDhuuLoUGKW/cQrTN81z+nGqnayTjETa
	YUcUPSMb5UdF9IDnm0PKcpDHu6N7dj70PRrKXlQitZRDezVeolg3GHSWK7CYFFZV7nlD0u9Tpp+
	AdDJn7YGqmypyb6gLYdGHXmL4NVATTCR2F/KXibyc/fSvu7r0OvcOTV/JZgzkmNEJNI4jkXJ6nk
	0mdKnzMjPB7SALyc/ebeXRCuAsmbZBwuYi7uQuTrsmZHAI9owX2Nv2ItWrwChADQdLuNHtz/YyW
	V4swHQTgbHHCJrjekeN0FS72ANWfBR1cT56vtoBkE10HSAotMvSA/YSabf4fA8l/7NwdEww2Rre
	p8olV98NRdEFJUwgOfrTTNzQv8uqhmSeC7Hhu+j+ywe44UL1o6ksbbW/ftvBkbARqbbJMXCHJhw
	SqFB8oQyFQJddFGuZ1e3sKT6RmXQpyQ8hGDmQmv9Yt70w3zP4TDbXAWo4zc/niCoQn0Xrxjn0Y6
	odqZviZS8GqNoybxEDNeLIQVdENvibZjgUACza6RlpL9E75/hddE=
X-Received: by 2002:a05:620a:19a5:b0:949:72c3:def2 with SMTP id af79cd13be357-9562ba34380mr3327874185a.69.1798383196350;
        Sun, 27 Dec 2026 06:53:16 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-962d9807ae0sm134881685a.7.2026.12.27.06.53.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:53:15 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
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
Subject: [PATCH 2/2] of: Drop the bin_attribute from struct property
Date: Sun, 27 Dec 2026 09:53:12 -0500
Message-ID: <20261227145312.71222-3-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261227145312.71222-1-zhangfeionline@gmail.com>
References: <20261227145312.71222-1-zhangfeionline@gmail.com>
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
from 112 to 40 bytes on 64-bit with CONFIG_OF_DYNAMIC. The name of the
file is not kept either: to remove the file, try the name of the
property and then the names that safe_name() may have given it,
OF_SAFE_NAME_TRIES of them.

The pointer that identifies a file is the property. The file is gone,
and all reads of it have returned, before of_remove_property() or
of_update_property() return, so the pointer is not used after the
caller frees the property, as pseries does. For that reason the names
for the removal are allocated with __GFP_NOFAIL.

Nothing changes for user space. On arm64, with the devicetree of an
SM8550 phone (3591 nodes, 17351 properties), 1216 KiB less are
reserved at boot for the unflattened tree, and the kmalloc caches that
had the names of the files have 272 KiB less in use.

Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
 drivers/of/kobj.c  | 54 ++++++++++++++++++++++++++++------------------
 include/linux/of.h |  3 ---
 2 files changed, 33 insertions(+), 24 deletions(-)

diff --git a/drivers/of/kobj.c b/drivers/of/kobj.c
index 7f97e28d0..cf12396ae 100644
--- a/drivers/of/kobj.c
+++ b/drivers/of/kobj.c
@@ -26,18 +26,26 @@ static void of_node_release(struct kobject *kobj)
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
+/* how many names safe_name() tries after the original one */
+#define OF_SAFE_NAME_TRIES	16
 
 /* always return newly allocated name, caller must free after use */
 static const char *safe_name(const struct kobject *kobj, const char *orig_name)
@@ -47,7 +55,7 @@ static const char *safe_name(const struct kobject *kobj, const char *orig_name)
 	int i = 0;
 
 	/* don't be a hero. After 16 tries give up */
-	while (i < 16 && (kn = sysfs_get_dirent(kobj->sd, name))) {
+	while (i < OF_SAFE_NAME_TRIES && (kn = sysfs_get_dirent(kobj->sd, name))) {
 		sysfs_put(kn);
 		if (name != orig_name)
 			kfree(name);
@@ -67,6 +75,7 @@ static const char *safe_name(const struct kobject *kobj, const char *orig_name)
 
 int __of_add_property_sysfs(struct device_node *np, struct property *pp)
 {
+	const char *name;
 	int rc;
 
 	/* Important: Don't leak passwords */
@@ -78,30 +87,33 @@ int __of_add_property_sysfs(struct device_node *np, struct property *pp)
 	if (!of_kset || !of_node_is_attached(np))
 		return 0;
 
-	sysfs_bin_attr_init(&pp->attr);
-	pp->attr.attr.name = safe_name(&np->kobj, pp->name);
-	if (!pp->attr.attr.name)
+	name = safe_name(&np->kobj, pp->name);
+	if (!name)
 		return -ENOMEM;
-	pp->attr.attr.mode = secure ? 0400 : 0444;
-	pp->attr.size = secure ? 0 : pp->length;
-	pp->attr.read = of_node_property_read;
 
-	rc = sysfs_create_bin_file(&np->kobj, &pp->attr);
+	rc = sysfs_create_priv_bin_file(&np->kobj, name, secure ? 0400 : 0444,
+					secure ? 0 : pp->length, pp);
+	kfree(name);
 	WARN(rc, "error adding attribute %s to node %pOF\n", pp->name, np);
 	return rc;
 }
 
 void __of_sysfs_remove_bin_file(struct device_node *np, const struct property *prop)
 {
-	if (!IS_ENABLED(CONFIG_SYSFS))
-		return;
+	const char *name;
+	int i, rc;
 
-	/* safe_name() failed, there is no file */
-	if (!prop->attr.attr.name)
+	if (!IS_ENABLED(CONFIG_SYSFS))
 		return;
 
-	sysfs_remove_bin_file(&np->kobj, &prop->attr);
-	kfree(prop->attr.attr.name);
+	/* The file has the name of the property, unless safe_name() renamed it */
+	rc = sysfs_remove_priv_bin_file(&np->kobj, prop->name, prop);
+	for (i = 1; rc && i <= OF_SAFE_NAME_TRIES; i++) {
+		/* The file must go, the caller may free the property */
+		name = kasprintf(GFP_KERNEL | __GFP_NOFAIL, "%s#%i", prop->name, i);
+		rc = sysfs_remove_priv_bin_file(&np->kobj, name, prop);
+		kfree(name);
+	}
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

