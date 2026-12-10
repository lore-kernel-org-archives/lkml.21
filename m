Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899071;
	b=EX9Eqxr5N3aMLpb1k4JiOF7MiWeWZL8Y6LNrM8J5vnrSvxgPClNmxl3+7zahzcLHf9Cw
	 KzdDt0ecxwH3LqDA4nfNv/8azR6tQOwklQ8Cr/7lJNwZwEmLZhnJt6reJ1CGfzZXMV++A
	 OJ22nKrK2RAUsjcYH1HcvmogsUEERwY+HThzLunw5YaBNQeJCBv9VqyUnRwwcJso6wj31
	 3LTp+vKvBfWor+NZXeAqyxjLKLQY51kwn0MH5j8HZdQnixgJHCVymG3pLCSMbSx9MkPxg
	 bazYhSYCG1bEUByFKaxjnjCIPWwNf03WPucKBg7pkDcClccXlc6G0GOES6zIjT3BBpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ThAWajd5diYufTGHULkPxve3N523RfR8jkwRMrSCPWI=;
	b=VT7fbVojWfxult+GHVYhCudVDnYG57X/rdSm1BczibNDfRP35ik4lmHnM45TbjDEyg30
	 QHpBX4TkGjPH8ckE0P/rz8GH4XqgaJuAd/bN8q3bNomnMoCLOtmT34J+wZHERlAnaAmZD
	 uVDJxQQ2hM6fTLfjyTOyQ2FC0U8ibDiaz0ZQWpoKiVL2RRW1CxktmtpxLN+nPVy+lrakn
	 k5G5tzn748dVgk1Go2+3bXZq/B225DW72MXEelp4KJYBK10ynWbGn95ltEALNcjzKjNfT
	 1h+k6Mbnf/l+cw4ASTRypTKbQk82fEWVEMJY7bhvlRr53Dgip2Zw0PxQ8lhqBZG/QWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=thUkC61u;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA4A606A692
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BA4A606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=thUkC61u
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-862b3a39d0dso1069478a34.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:37:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899068; x=1797503868; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ThAWajd5diYufTGHULkPxve3N523RfR8jkwRMrSCPWI=;
        b=thUkC61uRtEu3IfBw+NIFy8ANTEmOvn5ilLXHj+eHVxzmjSlYvS4Z9mddMgG5QPhVJ
         AXwnl+SvFAObmw1GiePlt6i7tPu7uDLhggW4OZGH/fqVirLsCvyJOSnscOlPUjEIg6c2
         p7lH68hOsqJ8bcBqFOPsno7FeUARMrXV9fgcTR4y88WjCyfwpWf8tLidyCLZZ52jmmFH
         RXSovKJyN+EhZryOhwzmBinfP6fdytiBGmCswVtYkkjsO7vX6XmI8Du917/BAds3kK8V
         0UvZrzfKOPPKOyryzsONhaEmTU8sCSu6m6Opd7LzjtCXtXXwgSJVVmW1AqHwoHCyMmS/
         yyPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899068; x=1797503868;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ThAWajd5diYufTGHULkPxve3N523RfR8jkwRMrSCPWI=;
        b=PQb8qBupHinrFIcCGgjtZdYVg9+bPZHFHcaF4Yl7w8W5apvx1nOMOGwivAJk6CbL0U
         JcWmdFEMcfYqK/lFI85ck6CsOv+H8DdiwUQAGmYJBIkUsjf+wZ8perYGfLH/6+VDF5M+
         yK+kjqwhCAZMC7mvL61ZMyxfMb+vI78VEzZZhZMg9vTEBAeEvmzMZwTsU6AwS9WT6Z3e
         x544hKYVKhfFr5gtGeXLNiCpPmPdTiOsXRpolY5npaG10U6l4/rQhsScEXcyjo0jqFO5
         WycaZ/DnxIDsKmoGCGz71rghY0CciRGioljMV8RM4eFBGL0wBol3O4yeBWWagHESJKUz
         9lJA==
X-Forwarded-Encrypted: i=1; AL+hErH0pjxAZLujtUJ05rfd6O6J3LndpAb+8vj7cYwfp/Yrt8mRIMM/ztTxsNnDYBfk1BZawc4/dHEyBtIGYEI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vRWdD5R6lZgM1XccMn+uW/18RFBDiAX9CUtANvQ/zPGVKH7Db
	aRHKCLyqado161n7A6T+vLeoNfAnk2ZlM/wQoDiNTrv5YHYRFS26vUJbn8Bq2QGB
X-Gm-Gg: AZFdTZcHxVsolGBBkp/m4adTb17l0vtaUOkgfAZToD7INDIJuDSibyB2BBsvpAD6sXq
	Z9YdqO6V3yiYsAUu+mdIh147iW8FWXQBdq+YIWnN9KNHwc18edP1+EGWEC9NjU7HBvBQeC34PFK
	8x9aoyQuMHeoHpGBrZQNahiRCXY49cKDNf1BL9cAtSOaNHnf70t28guq6bCePV8w9jTynkQiMre
	oaWNjCFjz+B8WwUMdUZdA0Mh0Xlra5D6KAHwsdST7m07SEMkNNYmz8l0m8zTM0ejWjJqlD7nLez
	OzXQ8snRr6PxdttXha2nHab4xSMwZexL9Pdh+7lXtnJKcuumMnEmnq6fpOA/Pkhg36BwCJQqfgZ
	WhaZ7EaIHjjI/3HEgypogCMB7QTTOujNZnjO6OUCd3AbHKjUDFVxajNk3TSyDoosuaRnFHBAjKr
	KHZd32IUgzhtif67jWpuinkV0guscBFR8mU8kAa7i7V9LvzECwZzmVJQ/mrQGaluzyZMZoSCxTD
	D4S2XBbkZdVNHlmwff1ZUi2S8VBg012U3F35Rf1vHRWuL9ccsA3GP3YqN20n1/4DWSQ/FsAH9Jl
	gbvKADT8L3XoT6axCo3MzTYGUTxrOEpGsqDyiKiKHV7zfyDgoJnkdFu8wse7EUFiZSTY4DPLXKu
	1NROXGo/YXUD9S1BJSWI9ZcCZ6lZPtMMcyjZ0dJx6dWSxkdL6bU+F4aYEBnCD1rQ0oG5ugNfiS8
	9H6XDpg0AT4VMoY/oBZ2MwbIon3hlw4xYS0uCkDN/ZoR/25x+o023aBvnrgNWdjxzMkQQswaVsd
	Pk=
X-Received: by 2002:a05:6830:3114:b0:81b:9d18:75a with SMTP id 46e09a7af769-8643c4f89bemr5030640a34.21.1796899068144;
        Thu, 10 Dec 2026 02:37:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86450c4c6cesm1270269a34.6.2026.12.10.02.37.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:37:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 03:37:39 -0700
Subject: [PATCH v5 5/7] nvmem: manage sysfs files per cell
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-nvmem-provider-lifetime-v1-v5-5-6cf034d74f35@gmail.com>
References: <20261210-submit-nvmem-provider-lifetime-v1-v5-0-6cf034d74f35@gmail.com>
In-Reply-To: <20261210-submit-nvmem-provider-lifetime-v1-v5-0-6cf034d74f35@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michael Walle <mwalle@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Michael Walle <michael@walle.cc>, Linus Walleij <linusw@kernel.org>, 
 Khouloud Touil <ktouil@baylibre.com>, Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, 
 linux-mtd@lists.infradead.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The cells directory contains attributes from both the provider and its
layout. A single attribute group gives the core no way to remove just
one layout's files without also invalidating open provider files.

Keep the directory until provider unregistration and store each binary
attribute with its cell. Remove the file and drain its readers before
dropping the registration reference. Release the cell-list mutex before
waiting for readers. Keep the existing one-time publication for now.

Each cell now owns its attribute and name, so the provider no longer
needs the attribute arrays and group it kept for removal at
unregistration.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/nvmem/core.c      | 133 +++++++++++++++++++++++++---------------------
 drivers/nvmem/internals.h |   8 ++-
 2 files changed, 74 insertions(+), 67 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 52a6154933c3..606efe1ac51e 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -42,6 +42,9 @@ struct nvmem_cell_entry {
 	struct device_node	*np;
 	struct nvmem_device	*nvmem;
 	struct list_head	node;
+#ifdef CONFIG_NVMEM_SYSFS
+	struct bin_attribute	attr;
+#endif
 };
 
 struct nvmem_cell {
@@ -484,83 +487,80 @@ static void nvmem_sysfs_remove_compat(struct nvmem_device *nvmem)
 		device_remove_bin_file(nvmem->base_dev, &nvmem->eeprom);
 }
 
-static int nvmem_populate_sysfs_cells(struct nvmem_device *nvmem)
+static int nvmem_sysfs_add_cell(struct nvmem_cell_entry *cell)
 {
-	struct nvmem_cell_entry *entry;
-	unsigned int ncells = 0, i = 0;
+	struct nvmem_device *nvmem = cell->nvmem;
+	struct bin_attribute *attr = &cell->attr;
 	int ret;
 
-	guard(mutex)(&nvmem_mutex);
-
-	if (list_empty(&nvmem->cells) || nvmem->sysfs_cells_populated)
+	if (attr->attr.name)
 		return 0;
 
-	/* Allocate an array of attributes with a sentinel */
-	ncells = list_count_nodes(&nvmem->cells);
-
-	const struct bin_attribute **pattrs __free(kfree) = kzalloc_objs(*pattrs, ncells + 1);
-	if (!pattrs)
+	sysfs_bin_attr_init(attr);
+	attr->attr.name = kasprintf(GFP_KERNEL, "%s@%x,%x", cell->name,
+				    cell->offset, cell->bit_offset);
+	if (!attr->attr.name)
 		return -ENOMEM;
 
-	struct bin_attribute *attrs __free(kfree) = kzalloc_objs(*attrs, ncells);
-	if (!attrs)
-		return -ENOMEM;
+	attr->attr.mode = 0444 & nvmem_bin_attr_get_umode(nvmem);
+	attr->size = cell->bytes;
+	attr->read = nvmem_cell_attr_read;
+	attr->private = cell;
 
-	/* Initialize each attribute to take the name and size of the cell */
-	list_for_each_entry(entry, &nvmem->cells, node) {
-		sysfs_bin_attr_init(&attrs[i]);
-		attrs[i].attr.name = kasprintf(GFP_KERNEL, "%s@%x,%x", entry->name,
-					       entry->offset, entry->bit_offset);
-		if (!attrs[i].attr.name) {
-			list_for_each_entry_continue_reverse(entry, &nvmem->cells, node)
-				kfree(attrs[--i].attr.name);
-			return -ENOMEM;
-		}
+	ret = sysfs_create_bin_file(nvmem->cells_dir, attr);
+	if (ret) {
+		kfree(attr->attr.name);
+		attr->attr.name = NULL;
+	}
 
-		attrs[i].attr.mode = 0444 & nvmem_bin_attr_get_umode(nvmem);
-		attrs[i].size = entry->bytes;
-		attrs[i].read = &nvmem_cell_attr_read;
-		attrs[i].private = entry;
+	return ret;
+}
 
-		pattrs[i] = &attrs[i];
-		i++;
-	}
+static int nvmem_populate_sysfs_cells(struct nvmem_device *nvmem)
+{
+	struct nvmem_cell_entry *cell;
+	int ret;
+
+	guard(mutex)(&nvmem_mutex);
+	if (!rcu_access_pointer(nvmem->ops))
+		return -ENODEV;
+	if (nvmem->sysfs_cells_populated || list_empty(&nvmem->cells))
+		return 0;
 
-	memset(&nvmem->sysfs_group, 0, sizeof(nvmem->sysfs_group));
-	nvmem->sysfs_group.name = "cells";
-	nvmem->sysfs_group.bin_attrs = pattrs;
+	if (!nvmem->cells_dir) {
+		nvmem->cells_dir = kobject_create_and_add("cells", &nvmem->dev.kobj);
+		if (!nvmem->cells_dir)
+			return -ENOMEM;
+	}
 
-	ret = device_add_group(&nvmem->dev, &nvmem->sysfs_group);
-	if (ret) {
-		i = 0;
-		list_for_each_entry(entry, &nvmem->cells, node)
-			kfree(attrs[i++].attr.name);
-		return ret;
+	list_for_each_entry(cell, &nvmem->cells, node) {
+		ret = nvmem_sysfs_add_cell(cell);
+		if (ret)
+			return ret;
 	}
 
 	nvmem->sysfs_cells_populated = true;
-	nvmem->sysfs_attrs = no_free_ptr(attrs);
-	nvmem->sysfs_pattrs = no_free_ptr(pattrs);
-
-	return ret;
+	return 0;
 }
 
-static void nvmem_sysfs_remove_cells(struct nvmem_device *nvmem)
+static void nvmem_sysfs_remove_cell(struct nvmem_cell_entry *cell)
 {
-	int i;
-
-	if (!nvmem->sysfs_cells_populated)
+	if (!cell->attr.attr.name)
 		return;
 
-	device_remove_group(&nvmem->dev, &nvmem->sysfs_group);
-
-	for (i = 0; nvmem->sysfs_pattrs[i]; i++)
-		kfree(nvmem->sysfs_pattrs[i]->attr.name);
-
-	kfree(nvmem->sysfs_attrs);
-	kfree(nvmem->sysfs_pattrs);
+	if (cell->nvmem->cells_dir)
+		sysfs_remove_bin_file(cell->nvmem->cells_dir, &cell->attr);
+	kfree(cell->attr.attr.name);
+	cell->attr.attr.name = NULL;
+}
 
-	nvmem->sysfs_cells_populated = false;
+static void nvmem_sysfs_remove_cells_dir(struct nvmem_device *nvmem)
+{
+	if (nvmem->cells_dir) {
+		kobject_del(nvmem->cells_dir);
+		kobject_put(nvmem->cells_dir);
+		nvmem->cells_dir = NULL;
+	}
 }
 
 #else /* CONFIG_NVMEM_SYSFS */
@@ -573,7 +573,12 @@ static int nvmem_sysfs_setup_compat(struct nvmem_device *nvmem,
 static void nvmem_sysfs_remove_compat(struct nvmem_device *nvmem)
 {
 }
-static void nvmem_sysfs_remove_cells(struct nvmem_device *nvmem)
+
+static void nvmem_sysfs_remove_cell(struct nvmem_cell_entry *cell)
+{
+}
+
+static void nvmem_sysfs_remove_cells_dir(struct nvmem_device *nvmem)
 {
 }
 
@@ -593,14 +598,18 @@ static void nvmem_cell_entry_put(struct nvmem_cell_entry *cell)
 	kref_put(&cell->refcnt, nvmem_cell_entry_release);
 }
 
-static void nvmem_device_remove_all_cells(const struct nvmem_device *nvmem)
+static void nvmem_device_remove_all_cells(struct nvmem_device *nvmem)
 {
 	struct nvmem_cell_entry *cell, *p;
+	LIST_HEAD(cells);
+
+	scoped_guard(mutex, &nvmem_mutex)
+		list_splice_init(&nvmem->cells, &cells);
 
-	list_for_each_entry_safe(cell, p, &nvmem->cells, node) {
+	list_for_each_entry_safe(cell, p, &cells, node) {
+		nvmem_sysfs_remove_cell(cell);
 		srcu_notifier_call_chain(&nvmem_notifier, NVMEM_CELL_REMOVE, cell);
-		scoped_guard(mutex, &nvmem_mutex)
-			list_del(&cell->node);
+		list_del(&cell->node);
 		nvmem_cell_entry_put(cell);
 	}
 }
@@ -1192,8 +1201,8 @@ void nvmem_unregister(struct nvmem_device *nvmem)
 
 	nvmem_sysfs_remove_compat(nvmem);
 	nvmem_destroy_layout(nvmem);
-	nvmem_sysfs_remove_cells(nvmem);
 
+	nvmem_sysfs_remove_cells_dir(nvmem);
 	device_unregister(&nvmem->dev);
 }
 EXPORT_SYMBOL_GPL(nvmem_unregister);
diff --git a/drivers/nvmem/internals.h b/drivers/nvmem/internals.h
index 8dfc992cbf8f..af16acb06bf1 100644
--- a/drivers/nvmem/internals.h
+++ b/drivers/nvmem/internals.h
@@ -38,12 +38,10 @@ struct nvmem_device {
 	struct nvmem_layout	*layout;
 	struct nvmem_operations __rcu *ops;
 	void *priv;
-#if IS_ENABLED(CONFIG_NVMEM_SYSFS)
+#ifdef CONFIG_NVMEM_SYSFS
+	struct kobject		*cells_dir;
 	bool			sysfs_cells_populated;
-	struct attribute_group	sysfs_group;
-	struct bin_attribute	*sysfs_attrs;
-	const struct bin_attribute **sysfs_pattrs;
-#endif /* CONFIG_NVMEM_SYSFS */
+#endif
 };
 
 int nvmem_layout_add_cells_from_dt(struct nvmem_layout *layout, struct device_node *np);

-- 
2.53.0

