Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382215;
	b=MuXt1NNXkOuzuBSoAf1NmhYwF0jaiPX6n1M6DEvW5kThS9Uv3xlJFs8PYoodGFGsi7Ze
	 eFL7fle+dUnaX6gj5/Ph7cfCruLd+gQe3Ydtyhy/1Z9VrPFnbGSbcQAgmn9vtOFjW2CvP
	 mhfrSLezOsEGo8xH8S8zUQ1CaBykJcT9sdLtSLNdf7HHG7qhqpveP5+VRAKEa1QE5IMS3
	 jCDOGV4cKfig2sjJnTtjsi6Yi2Z8tU9wqA3BUd8SH7N+3bvqmP13XkeZBLwlOyTqn36Kj
	 +uSUt+6M44ePwNzN9nwg/c1WhaHX9IDh5PASt0mj/a+AykvfF67HqFpE94uwG0yHt6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7WjpiNDyELyuILRt+2TRDvaOqCXefQaPteDeyulZXa8=;
	b=1XuCDte38FdRSnDsC2poKAV0VUtazD+CIGDpGqQC85ck16EDCCvoN/29hBsfCIXQ6fjH
	 gL9upk3bJ9sXN0HX6fz4XCWebhBgWYWokcSun1A2DDKRz5eRBWGqXogyJLH9zwsjxmgqM
	 l3GERagZocncnJibLZQ4em0Ljn9bvVBfFjBuksu7osdAOWXjcZu3TIQ5uzCDjS3bxXOOw
	 uBR7TvzKofqZrEk9MByYYZbrt4d+uKDL+kN7P1M6fRxUT1WDLIG2AbkeREmJHgN8aOvij
	 AWwmnK38pLBL1lKfmFrZ97dLHko6Rl9N6Adku/2JDCVxa9P3uMWmmZeZ2HTIZsAd+Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D6iKDnv2;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D4B606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88D4B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D6iKDnv2
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86448194350so787513a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797382213; x=1797987013; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7WjpiNDyELyuILRt+2TRDvaOqCXefQaPteDeyulZXa8=;
        b=D6iKDnv2dvUfD3hMAlqtJj4O0dDw1q8979CfQ5Ii//hsdfdh5v9AG2ACQhTGDW6WQU
         26SKBA5S20JLDKQ03ZrIcSk3AAaQtwuDimih0V0AhGV8RJLqO5eO/pdjRvV78vkSArUD
         XkShWNwQ+eeTSQHwfzKFXHNJs4TF/kKRWgGaB2lfmH8UYR3CMHvwK9/vkAZKlmBsRbZV
         6rdVLeyCKm28KHdm3Hl2afBRUYg+qAgME6zMnnAVjTQM+w8wzXyd97M2Ahw+9NBabSA0
         gmxC7oin7EPTphJjiGzy0S/GDEvNSP9osA4MBm92kzSUQAxcKyQ/zk59L1uSd6AfPK+W
         YB9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797382213; x=1797987013;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7WjpiNDyELyuILRt+2TRDvaOqCXefQaPteDeyulZXa8=;
        b=bH51laUyN1tNtp/dhJOVPCbCHg+SxPHOYd2F/SHfDhSFSZCKur7EGx4YR9lNLPlZtN
         ZlNT9V9ReNijcvrbJPHQiw/wAlLnbAZM5ql5Zg4QO/tXMOnofJ8+O5pS+lZKZoRs3ZZI
         MMELTulG3vpFEEkYlNi8cCLD0L6YZM5jj+No2/1/KedrxaXPCAkbUmfT2OacLxZ+84UP
         5ddHVXJEGl624rUgcsjUVl4kkpfURTPtRsx9+lbjrmQRXNHkp6Sc/e7joSWwOg9JZ32+
         INa1gAf6iduWLegoFsu+KQtiUUd6j4JxvonWL47xNhStN81gBWkJttMAXS7pcLB+vNDd
         DfHw==
X-Forwarded-Encrypted: i=1; AL+hErFsMhn3gdcQsWlizrD6SXdOFUljo93kISprTqB/Sg1YoWoAkKSBmXqpRtRWySg2D4AqXxcwSJHiQT6gryA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsmBSjKen/8TVSJvSfXKbwQrdoAPZOwNcaAz1TUrlUB5mJGpy7
	kuo7JIe/qhguzqheol6sAuFrZYb0kSaEpcjGSnq5LwvvpLjDJzb0+l+c
X-Gm-Gg: AZFdTZcwe5ZuXq1goAw2rvcShPWIwdKNlLCjfhdmy4R3Z7Uy7LdQgFpp3SoR+57G/wQ
	TJrDzsEtqUDjNu5Z3l010wzC2/nbauD/GSiy9wviyGqAf8e2mxVwV54/4HMTU2TL+9/zOGsRrEi
	yh6fYeNLfAt8fN7nSfD6/46HkpycE8RBJmx24HBpO1103WkdLgzbs0iuM6Hu7VLihffv6Q69xfV
	jHmYxibKyzw4EZwsCK9XCLVnY2h3Dx3nRFeFBCi0jbckGv4Vx6IkmmtoCAMvpapqZFgawmh5bqI
	hiS5huUcgCq04YvYvg86p6X7Y95lL30qUMebJDzc4tIluVHBoPT4ZbwnVz4XcuxZxebTWudeOI0
	hBOH1Io5UUNQa7uPiMNaLrG5Lk9f2SnWlRxddhLbP95E9LYjp/jPz6RJtpy5hY/teZJDpGKLbtq
	8OP7bHBVc+/7MIvFubpkQfVK++E9/iKip8xnushiAwGWLITFEzHit/zemDO1A9sGpOpoYJN5kXE
	tVO26gcm/+TObmwpUKaNYIeM+3mA0SdCFnYpTcNEzdKuxug4rrUs8w98ZilkbYhyVYBBkTJKZ7O
	LRyaQr9aXotGZKFP/nbL5MQoCIWGyUmJiOO/m+EOIBC454UTpXtKzz4p/f8lNnKpfsHEn+52QY0
	oK2wSBqLV/btbOKDuvkJnvfeO0I2yph+qkH15W7el81MqH1SxfvnBwcYYOXaiK3Jdl7oEW3Ri4C
	XrW1QjmC1r3T5qWr1VN4dmJiY82vnsq6S4E55wLRELvHsuM7H+Jy5+RjjJ9/pfmijKhmr02ojaZ
	/MesuVDui7zSg70WYNlr1PfBQ==
X-Received: by 2002:a05:6820:1627:b0:6e7:9606:6c07 with SMTP id 006d021491bc7-71ff3e0e9cfmr513078eaf.74.1797382213499;
        Tue, 15 Dec 2026 16:50:13 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc013686sm3045723fac.11.2026.12.15.16.50.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:50:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:50:05 -0700
Subject: [PATCH v7 4/6] nvmem: manage sysfs files per cell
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
Message-Id: <20261215-submit-nvmem-provider-lifetime-v1-v7-4-091482ce6831@gmail.com>
References: <20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com>
In-Reply-To: <20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com>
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
 drivers/nvmem/internals.h |   8 ++-
 2 files changed, 74 insertions(+), 67 deletions(-)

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

