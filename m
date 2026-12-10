Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899071;
	b=X1oEi9T4y/msU562fDRT1IVRoFNX6kumFk0WVxys7JZBmrbtEorrBRwMh4oBGowk+NwH
	 1LoYfJp5as/Y1qwHQuOgFBSN0WTdr/0DRuzaMQ+CYgomA9c/ubG3Jktwk5ZScdqZUO2WB
	 Z9A7meLd3+Qxvo5oFUqNdX96kQfU2GwRwKJeqSKk8JhsJBOFEAn2fXT9SBcDG7kzsQL1K
	 k1A+YjP9xpdDjlpFmXY5RqvNR3dw26NZm6kEj9y/tMqSqR8TZtdd5UeuEnnvb0HzHQ8O5
	 6g7fZPL6tga5h3j4aUtLkMNTtcLEQAmEnr0SuanGot9EoSYw7A7aFP4Lyuht7knr8zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=sjo2NgRkZJ3z7tOTO6ZJQ/QjWKhS2f67PhrDI8AtO4Y=;
	b=eUttIt6k87ZIKBpTEuWz2KXTZLtc6a+aO1HrIHNVVzF+Hs6TwqDNvHnUO1ygCyJvZX+f
	 HDUfMfcUcvW+VpAh7Lh4xoRVVlkREPWr2tT0iR4ebtQHtCXYXnBnzFMQrZBOgKfC27VMY
	 AXLOtl+9dbYg5yEZgoV0yahzOKS1hopm30UJ6hpzYZJBbVhEPW8dPYlTEnNPwgo+gAQpy
	 APaNtz+SSS3iyaQ+TZP63rKU3Itrqo6aX7Gb9vUBy6aCnSPvN1E1sSAKGGMKJLLj0vQkp
	 jF+r+1w0LHdEfji708+QHr6DFuYEdfHdod7QP8m1wa5bFD0Pdk8NCTIaQd2EMqu06Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bX81Ltp1;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9277606A33A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9277606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bX81Ltp1
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-864496f9cffso478217a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:37:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899070; x=1797503870; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sjo2NgRkZJ3z7tOTO6ZJQ/QjWKhS2f67PhrDI8AtO4Y=;
        b=bX81Ltp1aV/+QyvFGw37qQ/7Zt/A74QNtcDqGUtUnG8diNWxtSxXoUz+5fWqn2hGhw
         c73XEe6opG5LoyxzCoHPVZm+LjzqwR6okt0NoPvplacgcxG38IbeFUQvW1Qrmp+w6B7h
         TPi96rvNLFTCksAD81OqQACrCeCqKX9Bte3l6fuFpyzeBqsqrm674ffUVDytJF626Lwj
         BTcl9CkTP2JatcSFNi9AJ4j63hdzx2+SmSezTYWCik5D+kaTuPN07wnFbwGNOpbQwPpj
         0727AHSkMtq0Df4xfdjDYng7TtITXkwsUFNHiUQReyaitDM34T1rB+uwLASMycvUSkiA
         YfgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899070; x=1797503870;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sjo2NgRkZJ3z7tOTO6ZJQ/QjWKhS2f67PhrDI8AtO4Y=;
        b=Do065VWdNTtgjba1NE/pbodBaor47QrV9WsgwjdNopHaALVHbFGQ4UpHKhV2G9uwls
         xFfCrUyltYaVTanTZY9mo/m7cL7b+BREaEcysJ6/wvZx79f+CzoDpE+hGqvvpFrF58P2
         pbT9snPn90URQtyp1EpUczIJSQEghsn4aDwkp41gbBNy2yOffCj8UmtDpD9tvi3SQzRE
         pKsNV5wVzNYs3p5M9SLErrLAlFE+p5ohWlIS+Ua+gLRX2fiYgE4sVjiIqv92GpLW0zjt
         eWNbOWpn0AHEAGbLz5ofwiwikpGaYD+QsffvYrisKkfkvF5+CSem3FoF86F0CcRqA73W
         g91g==
X-Forwarded-Encrypted: i=1; AL+hErGDTkmf7SElacK6pYcg2BttfEP/X2sKwpjM8oAeaFPVgkQD0q7kQH/hoAfcpy8HWcWukTD8UGb4p636jNc=@vger.kernel.org
X-Gm-Message-State: APuU4Z90eNDodci4Z08hGAzTY9eT9gk/2JOMVvR6B3Z8qDWnBaDMdXo+
	9cgRbSWeE4nvtOl8lVouhrjk6yVU5oqwnDwI2Vyb9llEABVBBcQ+NjQ7
X-Gm-Gg: AZFdTZdYd2DCI4uv1qYyZ6NnpOnoROMP7Rg7JUrHQN0IR23iclgN34GeodJhntr7Gxo
	+7FXiatMrr1DJaAOKbpyXqtnicrdeoQywOA1wIxbj6KaDt0lfKrlydw2k/IxDt87jVaNqoBX7nw
	D/DZTxkLQzVURbyL6zmcUnKxwv2ZuQB3xKQrrGsR0OrDCIHXR51/1vD7RFMLP3fWvCy8lnXZyIb
	KYdYGNjEKxLjfEAUUBMo0jIop5Kqq4b2Y6k5+Cp4gxDgVAKg0/yXlvTUNMhw7bgENZ1lfI3C2b8
	jObVZrVP227kWMaebjL8J3N2oUXRMewZTEP4ydYMgDaeFVfdMe7mpbN8XOAQieP4NBFEBnCgw1n
	CWIJTOUdiCKy19MKnbh9dEUPW3VFTjaZsGradq7h//LxeEzXf22W5a3xONwbOEgKQSInW6WLP/3
	NZ8j1qdGY6THQbwARkAFFEfWEvxE3uZcxzjczbtrQRfxtuYRFrRmXgUb7NnziezVQ59//clMuyD
	jPj3O/zbgRAl3MKtC7uxNXiXL6rMeiJdyo0fdRq85MkZMDY2TaIomNZWF73mSsJ7yFlhuYhlXxZ
	RtQu7YlyQ4i7gFMqwIu45cmr6y7XSLI0wmtyA0vILPAunjdXEMplw3jbUrlJetfus8EYhPA7ilx
	2r31hlPcuc4qPNIqmLR7C4ujwZ+wZScU+QgoQl7vFjDDshSs7QpWLJ3qJsyHt7hM60bOFdvocTO
	ZRhAAuVv7Z4DLsvF946Z5yqtQ2x1z9INg8TSFWQLeLLS9edFYjbta4ncuCbYt4A0GnVGNgj5+Re
	GxO
X-Received: by 2002:a05:6830:719f:b0:863:43a6:244d with SMTP id 46e09a7af769-8644be66192mr1821299a34.5.1796899069844;
        Thu, 10 Dec 2026 02:37:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86450c4c6cesm1270269a34.6.2026.12.10.02.37.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:37:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 03:37:40 -0700
Subject: [PATCH v5 6/7] nvmem: disconnect cells before removing their
 layout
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
Message-Id: <20261210-submit-nvmem-provider-lifetime-v1-v5-6-6cf034d74f35@gmail.com>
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
 linux-mtd@lists.infradead.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev

A layout can be unbound while consumers retain its cells. Keeping its
module loaded does not retain the binding or its private data. A probe
that fails after registering its first cells also leaves those cells
behind, while a sysfs failure can remove the provider's own cells.

Remove the layout's cells from lookup, mark them disconnected, and drain
their callbacks and sysfs reads before releasing them. Use the same
cleanup on probe failure. Existing handles then return -ENODEV and a
later probe can register fresh cells. There is no longer a need to look
up the layout module again when releasing a cell. Once provider
disconnection has drained all readers, none can reach the layout's
callbacks, so layout removal skips its own SRCU grace period.

Publish the provider's files before binding the layout and publish any
later provider cells when they are added. Removing a layout file leaves
the provider's files and their open handles in place, without allocating
anything on the unbind path.

Fixes: fc29fd821d9a ("nvmem: core: Rework layouts to become regular devices")
Fixes: 0331c611949f ("nvmem: core: Expose cells through sysfs")
Cc: <stable+noautosel@kernel.org> # needs preceding cell-lifetime and sysfs patches
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/nvmem/core.c      | 148 ++++++++++++++++++++++++++--------------------
 drivers/nvmem/internals.h |   3 +-
 drivers/nvmem/layouts.c   |   5 +-
 3 files changed, 88 insertions(+), 68 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 606efe1ac51e..324fd01beec5 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -30,6 +30,7 @@
 #define FLAG_REGISTERED		BIT(1)
 struct nvmem_cell_entry {
 	struct kref		refcnt;
+	bool			disconnected;
 	struct nvmem_layout	*layout;
 	const char		*name;
 	int			offset;
@@ -496,6 +497,12 @@ static int nvmem_sysfs_add_cell(struct nvmem_cell_entry *cell)
 	if (attr->attr.name)
 		return 0;
 
+	if (!nvmem->cells_dir) {
+		nvmem->cells_dir = kobject_create_and_add("cells", &nvmem->dev.kobj);
+		if (!nvmem->cells_dir)
+			return -ENOMEM;
+	}
+
 	sysfs_bin_attr_init(attr);
 	attr->attr.name = kasprintf(GFP_KERNEL, "%s@%x,%x", cell->name,
 				    cell->offset, cell->bit_offset);
@@ -516,7 +523,16 @@ static int nvmem_sysfs_add_cell(struct nvmem_cell_entry *cell)
 	return ret;
 }
 
-static int nvmem_populate_sysfs_cells(struct nvmem_device *nvmem)
+static int nvmem_sysfs_add_provider_cell(struct nvmem_cell_entry *cell)
+{
+	if (cell->layout || !cell->nvmem->cell_sysfs_ready)
+		return 0;
+
+	return nvmem_sysfs_add_cell(cell);
+}
+
+static int nvmem_populate_sysfs_cells(struct nvmem_device *nvmem,
+				      struct nvmem_layout *layout)
 {
 	struct nvmem_cell_entry *cell;
 	int ret;
@@ -524,22 +540,19 @@ static int nvmem_populate_sysfs_cells(struct nvmem_device *nvmem)
 	guard(mutex)(&nvmem_mutex);
 	if (!rcu_access_pointer(nvmem->ops))
 		return -ENODEV;
-	if (nvmem->sysfs_cells_populated || list_empty(&nvmem->cells))
-		return 0;
-
-	if (!nvmem->cells_dir) {
-		nvmem->cells_dir = kobject_create_and_add("cells", &nvmem->dev.kobj);
-		if (!nvmem->cells_dir)
-			return -ENOMEM;
-	}
 
 	list_for_each_entry(cell, &nvmem->cells, node) {
+		if (cell->layout != layout)
+			continue;
+
 		ret = nvmem_sysfs_add_cell(cell);
 		if (ret)
 			return ret;
 	}
 
-	nvmem->sysfs_cells_populated = true;
+	if (!layout)
+		nvmem->cell_sysfs_ready = true;
+
 	return 0;
 }
 
@@ -574,6 +587,11 @@ static void nvmem_sysfs_remove_compat(struct nvmem_device *nvmem)
 {
 }
 
+static int nvmem_sysfs_add_provider_cell(struct nvmem_cell_entry *cell)
+{
+	return 0;
+}
+
 static void nvmem_sysfs_remove_cell(struct nvmem_cell_entry *cell)
 {
 }
@@ -598,15 +616,11 @@ static void nvmem_cell_entry_put(struct nvmem_cell_entry *cell)
 	kref_put(&cell->refcnt, nvmem_cell_entry_release);
 }
 
-static void nvmem_device_remove_all_cells(struct nvmem_device *nvmem)
+static void nvmem_remove_cell_list(struct list_head *cells)
 {
 	struct nvmem_cell_entry *cell, *p;
-	LIST_HEAD(cells);
 
-	scoped_guard(mutex, &nvmem_mutex)
-		list_splice_init(&nvmem->cells, &cells);
-
-	list_for_each_entry_safe(cell, p, &cells, node) {
+	list_for_each_entry_safe(cell, p, cells, node) {
 		nvmem_sysfs_remove_cell(cell);
 		srcu_notifier_call_chain(&nvmem_notifier, NVMEM_CELL_REMOVE, cell);
 		list_del(&cell->node);
@@ -617,8 +631,11 @@ static void nvmem_device_remove_all_cells(struct nvmem_device *nvmem)
 static void nvmem_release(struct device *dev)
 {
 	struct nvmem_device *nvmem = to_nvmem_device(dev);
+	LIST_HEAD(cells);
 
-	nvmem_device_remove_all_cells(nvmem);
+	scoped_guard(mutex, &nvmem_mutex)
+		list_splice_init(&nvmem->cells, &cells);
+	nvmem_remove_cell_list(&cells);
 	ida_free(&nvmem_ida, nvmem->id);
 	of_node_put(nvmem->dev.of_node);
 	cleanup_srcu_struct(&nvmem->srcu);
@@ -635,10 +652,17 @@ static const struct bus_type nvmem_bus_type = {
 
 static int nvmem_cell_entry_add(struct nvmem_cell_entry *cell)
 {
+	int ret;
+
 	scoped_guard(mutex, &nvmem_mutex) {
 		if (!rcu_access_pointer(cell->nvmem->ops))
 			return -ENODEV;
+
 		kref_init(&cell->refcnt);
+		ret = nvmem_sysfs_add_provider_cell(cell);
+		if (ret)
+			return ret;
+
 		list_add_tail(&cell->node, &cell->nvmem->cells);
 	}
 	srcu_notifier_call_chain(&nvmem_notifier, NVMEM_CELL_ADD, cell);
@@ -650,6 +674,7 @@ static int nvmem_cell_info_to_nvmem_cell_entry_nodup(struct nvmem_device *nvmem,
 						     struct nvmem_cell_entry *cell)
 {
 	cell->nvmem = nvmem;
+	cell->disconnected = false;
 	cell->offset = info->offset;
 	cell->raw_len = info->raw_len ?: info->bytes;
 	cell->bytes = info->bytes;
@@ -970,24 +995,43 @@ int nvmem_layout_register(struct nvmem_layout *layout)
 			return -ENODEV;
 		ret = layout->add_cells(layout);
 	}
-	if (ret)
-		return ret;
-
 #ifdef CONFIG_NVMEM_SYSFS
-	ret = nvmem_populate_sysfs_cells(layout->nvmem);
-	if (ret) {
-		nvmem_device_remove_all_cells(layout->nvmem);
-		return ret;
-	}
+	if (!ret)
+		ret = nvmem_populate_sysfs_cells(layout->nvmem, layout);
 #endif
-
-	return 0;
+	if (ret)
+		nvmem_layout_unregister(layout);
+	return ret;
 }
 EXPORT_SYMBOL_GPL(nvmem_layout_register);
 
 void nvmem_layout_unregister(struct nvmem_layout *layout)
 {
-	/* Keep the API even with an empty stub in case we need it later */
+	struct nvmem_device *nvmem = layout->nvmem;
+	struct nvmem_cell_entry *cell, *next;
+	LIST_HEAD(cells);
+	bool drained;
+
+	scoped_guard(mutex, &nvmem_mutex) {
+		list_for_each_entry_safe(cell, next, &nvmem->cells, node) {
+			if (cell->layout != layout)
+				continue;
+			WRITE_ONCE(cell->disconnected, true);
+			list_move_tail(&cell->node, &cells);
+		}
+		drained = nvmem->drained;
+	}
+
+	if (list_empty(&cells))
+		return;
+
+	/*
+	 * Old cell handles retain data, never a departing layout's callbacks.
+	 * A drained provider has already waited for every reader.
+	 */
+	if (!drained)
+		synchronize_srcu(&nvmem->srcu);
+	nvmem_remove_cell_list(&cells);
 }
 EXPORT_SYMBOL_GPL(nvmem_layout_unregister);
 
@@ -999,6 +1043,8 @@ static void nvmem_disconnect(struct nvmem_device *nvmem)
 		ops = rcu_replace_pointer(nvmem->ops, NULL,
 					 lockdep_is_held(&nvmem_mutex));
 	synchronize_srcu(&nvmem->srcu);
+	scoped_guard(mutex, &nvmem_mutex)
+		nvmem->drained = true;
 	gpiod_put(nvmem->wp_gpio);
 	nvmem->wp_gpio = NULL;
 	kfree(ops);
@@ -1150,6 +1196,12 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
 	if (rval)
 		goto err_remove_compat;
 
+#ifdef CONFIG_NVMEM_SYSFS
+	rval = nvmem_populate_sysfs_cells(nvmem, NULL);
+	if (rval)
+		goto err_unregister;
+#endif
+
 	rval = nvmem_populate_layout(nvmem);
 	if (rval)
 		goto err_unregister;
@@ -1158,12 +1210,6 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
 	if (nvmem->wp_gpio)
 		nvmem->read_only = true;
 
-#ifdef CONFIG_NVMEM_SYSFS
-	rval = nvmem_populate_sysfs_cells(nvmem);
-	if (rval)
-		goto err_unregister;
-#endif
-
 	nvmem->flags |= FLAG_REGISTERED;
 	srcu_notifier_call_chain(&nvmem_notifier, NVMEM_ADD, nvmem);
 
@@ -1500,12 +1546,6 @@ nvmem_cell_get_from_lookup(struct device *dev, const char *con_id)
 	return cell;
 }
 
-static void nvmem_layout_module_put(struct nvmem_device *nvmem)
-{
-	if (nvmem->layout && nvmem->layout->dev.driver)
-		module_put(nvmem->layout->dev.driver->owner);
-}
-
 #if IS_ENABLED(CONFIG_OF)
 static struct nvmem_cell_entry *
 nvmem_find_cell_entry_by_node(struct nvmem_device *nvmem, struct device_node *np)
@@ -1524,18 +1564,6 @@ nvmem_find_cell_entry_by_node(struct nvmem_device *nvmem, struct device_node *np
 	return NULL;
 }
 
-static int nvmem_layout_module_get_optional(struct nvmem_device *nvmem)
-{
-	if (!nvmem->layout)
-		return 0;
-
-	if (!nvmem->layout->dev.driver ||
-	    !try_module_get(nvmem->layout->dev.driver->owner))
-		return -EPROBE_DEFER;
-
-	return 0;
-}
-
 /**
  * of_nvmem_cell_get() - Get a nvmem cell from given device node and cell id
  *
@@ -1598,25 +1626,16 @@ struct nvmem_cell *of_nvmem_cell_get(struct device_node *np, const char *id)
 		return ERR_CAST(nvmem);
 	}
 
-	ret = nvmem_layout_module_get_optional(nvmem);
-	if (ret) {
-		of_node_put(cell_np);
-		nvmem_device_put(nvmem);
-		return ERR_PTR(ret);
-	}
-
 	cell_entry = nvmem_find_cell_entry_by_node(nvmem, cell_np);
 	of_node_put(cell_np);
 	if (!cell_entry) {
-		nvmem_layout_module_put(nvmem);
-		ret = nvmem->layout ? -EPROBE_DEFER : -ENOENT;
+		ret = READ_ONCE(nvmem->layout) ? -EPROBE_DEFER : -ENOENT;
 		nvmem_device_put(nvmem);
 		return ERR_PTR(ret);
 	}
 
 	cell = nvmem_create_cell(cell_entry, id, cell_index);
 	if (IS_ERR(cell)) {
-		nvmem_layout_module_put(nvmem);
 		nvmem_cell_entry_put(cell_entry);
 		nvmem_device_put(nvmem);
 	}
@@ -1733,7 +1752,6 @@ void nvmem_cell_put(struct nvmem_cell *cell)
 
 	nvmem_cell_entry_put(cell->entry);
 	kfree(cell);
-	nvmem_layout_module_put(nvmem);
 	nvmem_device_put(nvmem);
 }
 EXPORT_SYMBOL_GPL(nvmem_cell_put);
@@ -1790,7 +1808,7 @@ static int __nvmem_cell_read(struct nvmem_device *nvmem,
 
 	guard(srcu)(&nvmem->srcu);
 	ops = srcu_dereference(nvmem->ops, &nvmem->srcu);
-	if (!ops)
+	if (!ops || READ_ONCE(cell->disconnected))
 		return -ENODEV;
 
 	rc = nvmem_access_locked(nvmem, ops, cell->offset, buf, cell->raw_len, false);
@@ -1913,7 +1931,7 @@ static int __nvmem_cell_entry_write(struct nvmem_cell_entry *cell, void *buf, si
 
 	guard(srcu)(&nvmem->srcu);
 	ops = srcu_dereference(nvmem->ops, &nvmem->srcu);
-	if (!ops)
+	if (!ops || READ_ONCE(cell->disconnected))
 		return -ENODEV;
 
 	if (nvmem->read_only || (cell->bit_offset == 0 && len != cell->bytes))
diff --git a/drivers/nvmem/internals.h b/drivers/nvmem/internals.h
index af16acb06bf1..b1fc5a03f244 100644
--- a/drivers/nvmem/internals.h
+++ b/drivers/nvmem/internals.h
@@ -37,10 +37,11 @@ struct nvmem_device {
 	struct gpio_desc	*wp_gpio;
 	struct nvmem_layout	*layout;
 	struct nvmem_operations __rcu *ops;
+	bool			drained;
 	void *priv;
 #ifdef CONFIG_NVMEM_SYSFS
 	struct kobject		*cells_dir;
-	bool			sysfs_cells_populated;
+	bool			cell_sysfs_ready;
 #endif
 };
 
diff --git a/drivers/nvmem/layouts.c b/drivers/nvmem/layouts.c
index 74cb4e59760d..e79191a0e801 100644
--- a/drivers/nvmem/layouts.c
+++ b/drivers/nvmem/layouts.c
@@ -102,7 +102,7 @@ static int nvmem_layout_create_device(struct nvmem_device *nvmem,
 
 	/* Create a bidirectional link */
 	layout->nvmem = nvmem;
-	nvmem->layout = layout;
+	WRITE_ONCE(nvmem->layout, layout);
 
 	/* Device model registration */
 	dev = &layout->dev;
@@ -118,7 +118,7 @@ static int nvmem_layout_create_device(struct nvmem_device *nvmem,
 
 	ret = device_add(dev);
 	if (ret) {
-		nvmem->layout = NULL;
+		WRITE_ONCE(nvmem->layout, NULL);
 		put_device(dev);
 		return ret;
 	}
@@ -204,6 +204,7 @@ void nvmem_destroy_layout(struct nvmem_device *nvmem)
 	dev = &nvmem->layout->dev;
 	of_node_clear_flag(dev->of_node, OF_POPULATED_BUS);
 	device_unregister(dev);
+	WRITE_ONCE(nvmem->layout, NULL);
 }
 
 int nvmem_layout_bus_register(void)

-- 
2.53.0

