Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243303;
	b=FdAPJmmYBkB7Jqe9RKsD7Gm+nANz+Iv19gbimMu0H1hR88KouXYegjsDAYE1JaSAy/o+
	 fS5udAPbGzj/2qLHyJDNQQU+mwKyPEf46eW6sxJ4kBXzIhaq4jprzOHT3Ub6eDIvdCSsS
	 GFOHUbk6YJ9dVajjtfcn8ZWUCbV+Cgja+awmRro9smTMRilIIST0XeWpIw42eWq2DvCDa
	 4eTfyJr8yXR3fyOPzWvHZ/WjAiH57NV7cX6yBBNjne2LeMmhbHK0Z1I49upIUqcWEsb59
	 vmIpW2b0bwISsSKlNjT/tXRyamMF+RBkRt9MBDUguFgPmLIFcgc8vYvEKeMmhJ4A4Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=wQDTwCbbuncD1dzRRUadTVvHcBx5tfrZRHiVMLsYcyY=;
	b=YBE/LcUb9viUNjhGd1bdDh1rlaFXToNMxhaBtPinmEBDX3oOW0kD28cwmylo016MA35/
	 PmkkO0gCICWFLMFUUKM2CJT/EtfMkXQeG7WEfhJniFtbxtVAobOIhbtIuPLMK88w9728B
	 mTEt1XsehfJX0PuyFmM7XSfKF7fzNC+XTgQHNJQHh9S9F8caVSZr0PZc5P0yyfEjd9j3z
	 1DIlTgF2AM5tmX0cznwl0VqULKY12CObqtdqnvmMsKv67G13c8sa/pKsHoF0I2352Bzpn
	 5tv9OD4jE35+VUyzNOPK10V5fAb1eOX52SngLoqRWfzSfQE5znurRxwWXaxsOiQvYZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dfpGdz1Y;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A9F1606A699
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A9F1606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dfpGdz1Y
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-862b98b2e47so1387118a34.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243302; x=1797848102; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wQDTwCbbuncD1dzRRUadTVvHcBx5tfrZRHiVMLsYcyY=;
        b=dfpGdz1YfW9rX4Ro/wednQBjy8NrXX5q1Dz/ZngmSWPW4hXZHv87qHclq0AchZPjRy
         m3qMecl87rgVVAO//fVBRmRYzJU5Kq7GHHvjwyS75/ebl5trIBreONxHwkoYeszab7Yv
         pzEwneJQB8qr5MMWNfXEz8GHoUHeHZk62g0phqfrjLYnOgFjvjKNM+WvUUz8TmHiyg3+
         r6z2YsKstsJh/SRodwhwSHARPmdQ1jJVpI6aqLcrlgGh+f6bXyQfkodJ6OejlZvDZ4Yr
         b5JqYmNFLJR9VMRK+6pjLY4pjUPa5zVWb8o32LEVC2xF4AEqiZb56mYR1bId19FaZxa1
         eyKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243302; x=1797848102;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wQDTwCbbuncD1dzRRUadTVvHcBx5tfrZRHiVMLsYcyY=;
        b=IsoJMASEj8TKHhvqZgLIEBA4+Pv6FtzgHSdoLz3NDBF7abyMKLG0lMTsWLjj1/4oVz
         TZS1lUmFwqRQopuKFKKnN19sMU3kqlR6ba1xXkIrIB9kPKtbsjezkii3Bqf8lchKjp1s
         Gk0Kp9JGhHb/fTJjl3FCYER3fKC8a4YSHkVBYP0jsD6kVZWma3QHUS3zJkDvzrDtg2qB
         DRaMTGFmkwS66JtBladpPGoz9bCqwIJG9qe7yJebD/4gyXhy0V3HiiHTLYKpxqmUwKFc
         fctamJaIplzsr4NfrR0L3h1M6KmkNXK3tXkYJn6b52lKiSZY9RNZoMRT2UQETII2aU7v
         aB+Q==
X-Forwarded-Encrypted: i=1; AL+hErHMiA4ls3dsipcHJbEBUL4upDr2S8HyWj3F0UqlBJq1bohJOxx9SLY5oxlf9tLAL2sq8EDb7I/QauxNeHs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wQ5qr0MeffyMm2ZLBvstDPCJ/U0NetAI/ZBxdhZpcgxyPQBDM
	IuYGV/GO5m0Ce6emFl2F3EY9T1vERl0+gMP3xwUq/mu22z28R+qWdckA
X-Gm-Gg: AZFdTZfvZKrWBVGCo1ypoIDnfmUIul99c39aUW6FkEhMzXm02DVPXnZ/cI1MCJ7OdcT
	NcWkVYmwT+ql7AMJ7Nf0xkUXK+nfzs0xIMiuQ21eOT5+5xtKkcl6Dn61P9p7IJjbRd8SO2vBtjD
	AfJlt/eLYcb4ZZpyFJxZG2HZC5zz1xFYE9eFOw27bQZiAJSFKpTDupQ09XYSgHWcUDeKCvqUfZI
	B7eP2Z17EdPL45pY2TnTvveHPPIW49GpjYDNfapu3hRQtxj0j4sGF3tQ+Ii64bhmzfcUMQ5sPJ5
	6MmNmqwpXRoWW6QparqmexWypEQUB3C2e/elrsoOYnXSR0y5U+PyYBsTq935EBDX3zdrqOuNyd+
	WkbQ20f+qRiMgtnrphRZTWUVm0H+Swra9DiFhsFZQHJt+XGT2SowzV5xYN62ZhSz0bqgjG4WRFr
	TxJv64/nl7vTcNNAuRxe0N3oRlqtfdtS20fbfbb3DTzX5K6e9HfVVllPw1uZtwIkWGl7cB+WUcV
	QvfA1IjPmQEyLEqBi2cH/4hLocTAHIKN+Rzi00BPifPLG9MN8iVWfOYohifIH8kgQAVB0n5kZnr
	ipAiCyOO8iD2hmWSaId1M4s09CrrZicE90qecDauaq2w2Wq3D6S7Et2FTDE8hIYpmOISv8hGCkJ
	k6wVoaY6v1Gu5zvcHKmOnpvPmi/7VX1Gw+QdkuVDFQQTO3anTh1mG9z1xysEwz/m24gX9mXIYtA
	q+/VDsoyqWTpDROv1J0xzr4aKDNVPKhNJ65XzgnlX/Vl2oFxcdGBABYt4N4iPPklm021exLFAIv
	WY=
X-Received: by 2002:a05:6820:a09:b0:71b:ad61:fa56 with SMTP id 006d021491bc7-71c5fc54bbamr6415976eaf.78.1797243302101;
        Mon, 14 Dec 2026 02:15:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd383bbsm4999495a34.11.2026.12.14.02.15.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:15:01 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 03:14:52 -0700
Subject: [PATCH v6 5/7] nvmem: manage sysfs files per cell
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
Message-Id: <20261214-submit-nvmem-provider-lifetime-v1-v6-5-6d0b64fc971f@gmail.com>
References: <20261214-submit-nvmem-provider-lifetime-v1-v6-0-6d0b64fc971f@gmail.com>
In-Reply-To: <20261214-submit-nvmem-provider-lifetime-v1-v6-0-6d0b64fc971f@gmail.com>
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
index 000fa31e2201..e0dfbd05d05c 100644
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
@@ -1195,8 +1204,8 @@ void nvmem_unregister(struct nvmem_device *nvmem)
 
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

