Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720895;
	b=n3rpqyGqIs4sgJENR0D896BUoZex2lnM3wIoOfxL+LLCaEsr/Faw9xgv4sQdaJL4sJgn
	 yGC9n4kpd3XheQgcaLloSlKkvbO1x+FoyrhhZL8+nZMNozTI4QbU+H2qRb/8VfE3xIg+Y
	 RRW25l0IeqQNnnuetV+0DZ265A5H+QUdNHIV+NdYYC6nCoJ9ofBx2gjLDy19UEqhMrAtv
	 cg6dLWSUuGPY/rxsiNRLor+PKKpUT45CqK6gBKhSpa1TZGstPfcpZQAef3JMV6uWhqQVv
	 tOVjnHK8X31jeI2WVYKV+edmwxjaN7Iz2sSsoTMEmvWACEP/2xfCFEC173LT4OZubXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XVU51kqGFUqmdTfx44CWxR1wmlockkRf7QEuj2fEQW0=;
	b=V+gBQKCqr8lMXXbKGY4wDty6w0AlpGOntEWGnPLKbk9qXTQ/FC3uPxxZm2sxo91Mrl6U
	 nFEBK/2alvPp61MUCAeMkjsP/KXZsVqpqOp6+Z842jm8/QYlKmkleuCFkv4prhpWbboYW
	 xgs5sMjNM+icDpC5erbxJF0YlyqtXJku7zZEld1g6m7gAtSGWJ/YEGX8MsuQGrM9rCtgh
	 jMmjW6Y1Waf7ZQxL9MPhMTurUaM7Z9SG6X5CfW5DWpQ3cF6ySaMgxipWU3X4VC4VKYqCI
	 ++XED41GPkdj8wDE1r9Df1m+UGOkZJslSVbWLoH/5NKN6Ii+4oRzPArAUyWHUGAUtEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LAfGNQYT;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE14606A695
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:54:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AE14606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LAfGNQYT
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8643e92736eso2068139a34.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:54:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720894; x=1798325694; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XVU51kqGFUqmdTfx44CWxR1wmlockkRf7QEuj2fEQW0=;
        b=LAfGNQYTP5C7+luZ0j4qOnLalrsWx18xhzYWsbcVlkKLjQtbtO5Tts055krcfdaGuQ
         rbbzwRI0wmxPuTdmj1RT1kH6E8w24QfPKbW86CrJsIDTJykJ6gW3EEdT3JsLlqCCH5H/
         exLJl2Sy+jrJK/sGZcEP4Ks6baGO7RhoZ4Rx24w6bgMS1yV3aDxTGHn4XPOYAZEtQxHb
         i8L1QuPIglAG4rtro0IuCrPWq6MPhs+vefb1gqOq0914DWL4KkDxOQairTPWH3Q2ogzP
         GFEtlKdS/5p1XRDIiGH1acXTO22/O0wCyitwBMnnAFWujX+DIIt1SbOT2RvH4WRqW6Kt
         WIwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720894; x=1798325694;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XVU51kqGFUqmdTfx44CWxR1wmlockkRf7QEuj2fEQW0=;
        b=NC0w1IShmaeDyKiLXvt7u5BNHumwlygJUFeGBys5alpVIFP7OiFDvgomuWwYKw95NQ
         9X59UhTQzEolPwazTJSJle3WjoiPvJsxm9A9kKgAJ73giWFXGeqyH6A11URxs9+a+gW4
         Gr4AmWFA7WRJFvLXUU8dcL0maRUnCIuEhRv8LKQm0XdEackNUb3JaotJiA9Wv2xPTLKd
         fRVngYLJXkZKhrkkKK0mvHj0pvgpOg+Zy2NsXsFFbI0wbXluXEBWaedH1pgH2Ukwa+Nt
         itnZlyXcgi5hhtnJKbulRazg5Sk/JSVYzpTSPVY8cpnRP9UrK0kcWP4y+Kdu+A2KZcQw
         y6Vg==
X-Forwarded-Encrypted: i=1; AL+hErEFBE1S/cc9boRoXyCW7Y/aj5eUrrQIaGb4WOG7opTmp+aaVzHtAR6aohlpoEZwUTxpwpHc3D0FPKKniro=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdaRLtVDgxBnboEtVzur0HiMw8zm+9Bdt48bp8RGn4fwHPx2wW
	az4zk86yM/tsM+NU8T8zTh+DD5vXE5FuYS8J1llo4iAUJ07Ri0oynoFC
X-Gm-Gg: AZFdTZcL5x3D8HbpohpXsG8/sCJAMG46nhTxKPmqICxHHqIl1eF361NH83nHmST4rPS
	s8jTVWfzT2vGXoan5KRVicM1nc0Jt88IHVQU9ol0rZg3fdYksJ9f5qBDNBB1SZx/3j9xXq6EAVG
	8Y+t7BItixBdo5tlPrjgpfL5tSftzaTwlgZXRzSdd2QZ5x2ID2U2t+tFOu9WF8E4UTGSR6NTxWw
	FXXLOOxOYHKJXrbXnAoMNwHQN3/V2V5aXhhyZYpiRFUR/SPRMjN38m1vWs0zr37KW75VnnKATHG
	0muuYU6EgqKS/FCOqPSLw4d05tHHFP1EmE4jL78uZt04ZPuWL25usAJslLTBEa4BqICDzrftzo8
	uO2wvRMOoIq+ShX3lmYnfstJtLf3EHpRHQSCL3e/lmWc6w8Vit1QWl8biABYQ1MTyLPeAYayEnU
	mkZbEE77gS28u39PiYtKu7t+aqQFcolPXYsqL9a7qNbitQTt8C1xzhg8ag8uuOuv2Z3C5tmuMs4
	Kaw3r10S+njtA2agPLPF50eekUA7E0oTewVQtUEvcVPwmnffQ09G0MYnKfIM7AXNrf9US5Us0gh
	X9MuQJAx8+eX3LlEHDVJkuFKCCGHLL90H6CzB4Q5V2nQ2eT3ETjd0gNYOGBQzaIlg8+ssvuDkOa
	TrqNmFxAYinu+ZY9KgEu+QYRt7D7ODBO2XCi3wnYvX9u2N5v9BRs2zCLCMu8Zq8M1rB4ley7BxX
	A+lxakHm1lUplPsoTcbBQQXp3Q0+6kNmRY1x+JmJMh9yaw3DfO5ok5O3vvqxNiYCrVPeQHDy7Au
	mE=
X-Received: by 2002:a05:6830:2012:b0:866:5447:78e5 with SMTP id 46e09a7af769-86654477952mr1044628a34.6.1797720894040;
        Sat, 19 Dec 2026 14:54:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe76sm3278501a34.3.2026.12.19.14.54.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:54:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:54:44 -0700
Subject: [PATCH v8 4/6] nvmem: manage sysfs files per cell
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
Message-Id: <20261219-submit-nvmem-provider-lifetime-v1-v8-4-fefead5f6833@gmail.com>
References: <20261219-submit-nvmem-provider-lifetime-v1-v8-0-fefead5f6833@gmail.com>
In-Reply-To: <20261219-submit-nvmem-provider-lifetime-v1-v8-0-fefead5f6833@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michael Walle <mwalle@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Michael Walle <michael@walle.cc>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>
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
 drivers/nvmem/internals.h |   4 +-
 2 files changed, 72 insertions(+), 65 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 4b2eaf6aea50..b91c18b50b52 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -41,6 +41,9 @@ struct nvmem_cell_entry {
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
@@ -1195,8 +1204,8 @@ void nvmem_unregister(struct nvmem_device *nvmem)
 
 	nvmem_sysfs_remove_compat(nvmem);
 	nvmem_destroy_layout(nvmem);
-	nvmem_sysfs_remove_cells(nvmem);
 
+	nvmem_sysfs_remove_cells_dir(nvmem);
 	device_unregister(&nvmem->dev);
 }
 EXPORT_SYMBOL_GPL(nvmem_unregister);
diff --git a/drivers/nvmem/internals.h b/drivers/nvmem/internals.h
index 8dfc992cbf8f..31c39f8830d3 100644
--- a/drivers/nvmem/internals.h
+++ b/drivers/nvmem/internals.h
@@ -39,10 +39,8 @@ struct nvmem_device {
 	struct nvmem_operations __rcu *ops;
 	void *priv;
 #if IS_ENABLED(CONFIG_NVMEM_SYSFS)
+	struct kobject		*cells_dir;
 	bool			sysfs_cells_populated;
-	struct attribute_group	sysfs_group;
-	struct bin_attribute	*sysfs_attrs;
-	const struct bin_attribute **sysfs_pattrs;
 #endif /* CONFIG_NVMEM_SYSFS */
 };
 

-- 
2.53.0

