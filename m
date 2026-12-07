Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681479;
	b=RcPJxmbK7poVbbBjyv7clyj0uwXPhslDjwVQFisw3yvu6T6itzneJVRt3oG+FRCW5ncG
	 oNlO6SIaqxFzINxnbV9n41xCpQ/1J/PyslT1E+graCYlFwQe+YrsC21FAN0mlMYrl5elj
	 8wrCqCYGP7r4a7fCesDaWucNTufG8j4Go4q6jo0cUrP7u7Aff3cZB6+eN2/py6hijuOU/
	 sXh0GIB76/AEsYVDmJQPn6B6BpsqU1Nd+gPxf9mL//siB9EKUanigc2lyqE1cl3N8zLGs
	 l6OKPaFnI0F5g2zXJbP2fQWD6wo5lWDtPx/jV3sQ2nae5AKkCqfl77I9c4dw9e+unVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ijIrJbsbO1TonJ2V+gGRKvivaQ0tGqzK3RwWnZ8C3Vs=;
	b=MBrvYirpPi/pwGQ6IUbFCDqTItRY5u8gF22jmInB4cSQnWvhy5S5Pl+OTA8o//2iFs6D
	 U9e3GxvhFrojVYd3ECK247RogmVUIZVDSZGtXl7QP2RhZ4Pj942/se6/sYCEVWAnNGtVY
	 sJm6QUnStSJV//pQELbrSkADv+1/11iKCQqVE3IO/NivfvLuB6uqWVvgHfu3cIdR/jq8x
	 W25kzoi3ViqoW+ik/PNQa3qqHhVPjJ8c43+3k+Nolbsp0GGIGlKbgPqykM9QYZFnGaetD
	 oyXj8Qe8Je8HiDj45e3LverkePaztVil0MS9Mg56hqakLMyvVxV6ttKZEsdKmHDkZEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="A/Bzymiu";
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2416D60A2610
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2416D60A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A/Bzymiu
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-862b090e3c3so1829243a34.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681478; x=1797286278; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ijIrJbsbO1TonJ2V+gGRKvivaQ0tGqzK3RwWnZ8C3Vs=;
        b=A/Bzymiu4K+pARCyX8faYpFbt0jfuQef9Aw7TuvX/XUat2MxEbz6g7Hebhb2miCZwQ
         WnZ9+m7m0ot9scn+DRk50iE2/5OVif50GgcaLunB+RyBghEtimLyjuJoBLUHS6A39mRq
         Cu6a0aiVTuHs2wahQZWHg6khyY7TEHaxq4QhTnFUK3j8Vq3PJz9D+8s24/4L4apLTdUH
         l7Jk7N8cdykVc/lnDfGx4G6PENLK1cjENlkqcz06kQ03WXIY+jRqFI4UV4CRJfzxJ63W
         Ife0sMz/Rn9mEBxc9IvOo/FYA1VJtoqtOLw5NC17e4IeDk4h0EtF0vRC84WSxWfWMR17
         M43A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681478; x=1797286278;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ijIrJbsbO1TonJ2V+gGRKvivaQ0tGqzK3RwWnZ8C3Vs=;
        b=FKOUK+kG9hI6xjb5RJ9au8/xgXdXnwBbkR5TgwycCKzLbBmaZ58oGnSD4zsypLbbk/
         isYthsC9LdJJ+1zWZrWtnvAZX9oQMs1rMVmZ5F3g4LRS63HylWJScO2Xyqfy50Xj2tdT
         enBno49QPQ9o4Bre1oWVWEY86OjheksHFrM3bpcZuuWA0X6LELA73iiq0TcL7fVfuGQ0
         tMJQMdJCRUIW+X7Slt7slTsW2IH5NejSxLM6NTgdufUMRplZ90Zu1vuPemGZod8leZ7Z
         GxpNaA/7L227+QT9+5wHHqAj1a3F3ulmRY+iO7nRhX8UFQPEA2V5saCcFT41DJMeEAn2
         Jvxw==
X-Forwarded-Encrypted: i=1; AL+hErFapCQGpponGBf9FE8IKZxVQibe/gyep6T6V+dkMB/TZUeMh5RYMX8DD24hrh4+7GlwhCdL6vHzjPySCAI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+I532XtYQubZXn1T6F+K2mJpiqjnihT8dLrgzdVHeX7emcFJ4C
	+BH7pcHDfS+uAJQLIRCWPKbPd1kFMbV9Si52mj+B6azyaLh2bSPt8o9G
X-Gm-Gg: AZFdTZfLU48X0GTHzTsbFqCnnooJfQg22AG6/H4K1kqCaFHeJKxTCdLywPnI1wM6+6T
	xyOjq5zOy8h1k8PEs7FZfMhTpTf7SY21yTHBaSKEpdbNzrv1+eEMAjiqCyxD3G8+eGCdXprum8y
	6KfB+zpz8KDVn8VoTw4NtUFzCQU3ptYd7YjfnsNyN/nySy1/4LtdwA/q6MISFxcPHGLLT/SjDU4
	+Dx08/FsnHhmHtzplp6uf+/sXBufx5DQhjPBQYuS4orQs3S8zjl6Bf988mQIGtFg0OG6ExcPieF
	xhfcN/dGXuWmmDUXjVZW/tJkcdUfYtHKL/XH3c6ZI9KYE45NymvUlCbhoEcNtKUFKuqGqby51s1
	ZzFOWQLCkyoZa6A6dcqDPXYZyFAChJ3Mr2U9KiuyR0D5boo42ToLMBbZkXdghZV64PdmQu5j1Hl
	8YhAXYftk79ba9RATVhaH7G66wr8l5fCLou378oLgUUaStp3Ybz/Hth0gXdZyY4kmPtPjAt8TOp
	CXyp3do+viQvjasZqS7DGFkD4MA2P8e1Shy9xbJSnGFPJk6SxtbeuSZb8t9cNpG/PGkRKMRx1n9
	kA2vnYie1VklXG8gMx7QLXXqxL6fXafp2EeouztH2BQuS3GPdRGIKQ0COxQiHUiPp+89Opp9d+s
	zLV8go8XO1WcIUAZpG6jEqVue5PEAWC3h4LKT6EPgdpPlrvC92JlsUBFUyaIwbu8nV9BaUpWUoI
	PKnot2WcsWFWnZhu2bAGxWMFgyN2j2PW8lbsRM4s/ekvIwbH0FVP2UD/k=
X-Received: by 2002:a05:6830:7195:b0:863:ad49:1f74 with SMTP id 46e09a7af769-863f898cd6amr10062666a34.9.1796681478074;
        Mon, 07 Dec 2026 14:11:18 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm11751763a34.18.2026.12.07.14.11.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:11:17 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 15:11:05 -0700
Subject: [PATCH v4 5/7] nvmem: manage sysfs files per cell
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
Message-Id: <20261207-submit-nvmem-provider-lifetime-v1-v4-5-97f75ffaee6d@gmail.com>
References: <20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com>
In-Reply-To: <20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com>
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
index 97ce5b3f81c2..6fc1c7fd3394 100644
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
@@ -486,83 +489,80 @@ static void nvmem_sysfs_remove_compat(struct nvmem_device *nvmem)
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
@@ -575,7 +575,12 @@ static int nvmem_sysfs_setup_compat(struct nvmem_device *nvmem,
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
 
@@ -595,14 +600,18 @@ static void nvmem_cell_entry_put(struct nvmem_cell_entry *cell)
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
@@ -1200,8 +1209,8 @@ void nvmem_unregister(struct nvmem_device *nvmem)
 
 	nvmem_sysfs_remove_compat(nvmem);
 	nvmem_destroy_layout(nvmem);
-	nvmem_sysfs_remove_cells(nvmem);
 
+	nvmem_sysfs_remove_cells_dir(nvmem);
 	device_unregister(&nvmem->dev);
 }
 EXPORT_SYMBOL_GPL(nvmem_unregister);
diff --git a/drivers/nvmem/internals.h b/drivers/nvmem/internals.h
index 49ff44bd1b63..33159945f233 100644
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
 
 int nvmem_add_cells_from_dt(struct nvmem_device *nvmem, struct device_node *np);

-- 
2.53.0

