Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720896;
	b=q5r5GAt0boa2sHLBnJXcChxHH/O14EMQiMAcJTE5ZDyjSdQrCJmexE5Bp5m5hFIejode
	 zESTWl1vY83STSEKUhsv91u2kV61nZBOv3QifOSV4rajRULVVEODhD5P3g0XTSOKhoZrU
	 +CDg0T+jU//kh2WtSaOkHv2zxgwqAX0OZlulRoR/NeEfu0FIAzBOrx/tUSKs3I1mgwRGb
	 dMmLcYsvyGUGsfe92jD4p+RpiVIJhEmG+CrJ/ynlgvjtW+Auy5GtSGs/XSe3p7OAagUvj
	 hfVFHx4ycfYpkeXTCbyhADvSwnqGKhB7J23UcGWlLR62gPa2bc6+SyXy4SUGvCPlKvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=q1ynzj6UF04fZeLu2vezjFs5twretzLuKvZcbFl4Pk8=;
	b=T+qcAID7frVaBMnu9uoRaf3F6pAykYgjr1I3wQt0wYw7/ZA0f+gPiG+5PmvVm430ZQDr
	 e2m5IxR5WZ3bX7MIYP+TVqfXVMbI1kAm5aCrdS19rcLiLIMFBsZuCXVF8FJygMjxAOJmt
	 eF6FmVNOtwTDQFGaZYlbq9vg40UYhhTEEq5s0qoreq48VXbILh14nk5EvMM1v1+2y4izz
	 7moT0h1m5XoXO1U3EptFt4HTqM6WARsTcoyCv5uq7KQL4oUTLXegY5JZlgjVACvbyujxj
	 WNVYN3d5XHceUltW9gSLdiKBt4QADqC5Zt01naurLbJ1/qF0Uk1Uvwb9+5yjp29sAAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xeCWk26Y;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E105606A69D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E105606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xeCWk26Y
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8479f46ecd8so1360991a34.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:54:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720895; x=1798325695; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q1ynzj6UF04fZeLu2vezjFs5twretzLuKvZcbFl4Pk8=;
        b=xeCWk26YyotPQHH+pWzc9kK5DA0Dei9RhNoVCJwwvL0/+bi+It4pXp2HgiUI68dPlx
         nMKf38w+0Gl8C/o4aRgc5L7flCSj1/wSxfb86sKZ9acIuoc27D92qOFYsF0VcTwIV7p0
         HcqNGbFn+kJxqHUfN/pAyH2ApoWMsZTsbv4y0m8SnG856dDL0VEOR2Tr0sMDncdJOK9S
         7qKcRy24NiImBZMXbnnY8A6qnDuDYQcXL7MBRZ6SA9/FAl7QPF5Gm/+xt6XNdcvgBEBo
         4qap1qzgvntOonWaVU+tf2JnjyYuwfq/iAgJNCok98ldJG0HiA67BbR0C25kltKCL2Co
         7QeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720895; x=1798325695;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q1ynzj6UF04fZeLu2vezjFs5twretzLuKvZcbFl4Pk8=;
        b=uMjeY67ymI2MTOtjTQeCcUizLXbJVin0GNirFYXtbEDaxzdvSUjLEaqOEkml7alpf0
         8kbkw95f7dGfz1M0gFD4mVOeKN/gGdNp0Mght17W3EeJKANEo7P+Q7K36yPjjoIE9puG
         k973mGGOCDu7WPzTHGvjhMQETQlt0KFGCcBnXc6xGYRQg5n+M3goZEJ3Wsc7k6JR5jO1
         1phRvJca7P1uNYoLXvZA6uGPnMg6tFhFWOY90+z/gEWxc+aBZ9SQy1wUC0yuJa0UZ2lp
         zc5rnhWYXLP7cJI7WCLG7Yl3CYwpFEsI5qbyCT9HKUp3xIZt+7DB38DmxUp2kWJeGUiG
         RQig==
X-Forwarded-Encrypted: i=1; AL+hErHHdBCsNYuO4Qp8SXYVUJ/SM9sXRIVapkOLacMpQDZ1TR+u9PHx1tj6ljsod4xn6VcdPAicrTZRI55qaXs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzYHqy/KqkcIA2wZQNb4SNbNH74fAJ3hHRGVjf8BTBJFWfehF7
	yoycY07dkMTBIb+X+Rs6nWWFaVbmktoxtr/0DWkViFghGdiD7BrHdIMm
X-Gm-Gg: AZFdTZf8SL4WF8GBGEnVq6CaIlJ7NqtOxyn6fwyo4L2ThH8VwWZOXClSIMzxGCsW5Of
	pggEG4MENd1YS7tCVUbKg+gNK8teKecy9DfWRnUYlOm3S6CCc+Vn0WrdCg2G3ovaOGPkEr66FMA
	p6JjhzQIz8vEZZKrx75XqSOcqkUp9pf0WLtyqe8MX9AkNZZgaXu++jck3r6l34VY8leBTwtPJWo
	kAh0VV0dFk70ipSwiCswIDcLWcpchCfFU674Cs2qjr88oRVdl1zgFyj4w2v7dgLld4yf0AMhbfx
	8L15Vm87lnpnWY/O2ZRPZjcLMjJSDatL2aFRxqnvknBrlA0u2qWr8BKBCVSj5dQjCXD1sTHen3N
	VYpAs4uyWBnWjrwBFW+dSEAFOUJVdI4C4Ha9OrYKl1hXVktWMMCH2PypeS26+3lEh6ye2CaoAyv
	ZpGiMk7NfZSf/WTnZxVRd5wyu5r2IyHS3XeBrWynCU+9xqf+x1FlMbwYvj9XhjLrxIzxPDDN/7o
	DflAa9rC5Cwp5EuDtGpEb4pDGTBXrPVs/Yo+AkY9bqrrpWycYgC9r75Plgv4/6afjhPcZGBFSU9
	J43EBCu6i4NvUyT2OA+jaoZW+ILYe/Aa+3v3n9TLuERqt/yotd429ltJiTw2Dk7Gf69C8VMt8By
	noTutVTsdJnV2PZkKHa4WPUUUIdcbSIayXFEDnBto4w/habVXxC8UFs++BnNNwpJDQREzdYvw4T
	vHNJB50xuZQfw2vlbd8LLCENtoyYrVMibqAQo+XI/oCfKsPYCYzpX3Brj6bASs/R+qhj6wc/LxT
	eGeuhtkhsKnIS+aewA+DJUK
X-Received: by 2002:a05:6830:3915:b0:862:9f13:2530 with SMTP id 46e09a7af769-8664e5cd4dbmr1662516a34.16.1797720895330;
        Sat, 19 Dec 2026 14:54:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe76sm3278501a34.3.2026.12.19.14.54.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:54:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:54:45 -0700
Subject: [PATCH v8 5/6] nvmem: disconnect cells before removing their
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
Message-Id: <20261219-submit-nvmem-provider-lifetime-v1-v8-5-fefead5f6833@gmail.com>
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
later probe can register fresh cells. Releasing a cell no longer needs
to look up the layout module.

Cell reads already hold the provider's SRCU lock across post-processing.
Reuse that protection instead of adding a second lock to every read.
Unbinding a layout or rolling back a failed probe can therefore wait for
unrelated I/O on the same provider. Skip the extra grace period if
provider disconnection has already drained all readers.

An OF or lookup-table consumer can match a provider just before it
disconnects. Removal can then unlink cells before the cell lookup.
Recheck the provider under nvmem_mutex in both lookup paths and defer
instead of returning a stale handle or an apparent missing cell. The
provider is also discoverable between device_add() and completion of
registration. A failed layout device_add() can clear the layout pointer
in that interval; defer missing-cell lookups until registration
completes rather than reporting -ENOENT.

Publish the provider's files before binding the layout and publish any
later provider cells when they are added. Removing a layout file leaves
the provider's files and their open handles in place, without allocating
anything on the unbind path.

Fixes: fc29fd821d9a ("nvmem: core: Rework layouts to become regular devices")
Fixes: 0331c611949f ("nvmem: core: Expose cells through sysfs")
Cc: <stable+noautosel@kernel.org> # needs preceding cell-lifetime and sysfs patches
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/nvmem/core.c      | 190 +++++++++++++++++++++++++++-------------------
 drivers/nvmem/internals.h |   3 +-
 drivers/nvmem/layouts.c   |   5 +-
 3 files changed, 118 insertions(+), 80 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index b91c18b50b52..4f220f487278 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -36,6 +36,7 @@ struct nvmem_cell_entry {
 	int			bytes;
 	int			bit_offset;
 	int			nbits;
+	bool			disconnected;
 	nvmem_cell_post_process_t read_post_process;
 	void			*priv;
 	struct device_node	*np;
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
-
-	scoped_guard(mutex, &nvmem_mutex)
-		list_splice_init(&nvmem->cells, &cells);
 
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
@@ -823,22 +848,36 @@ int nvmem_unregister_notifier(struct notifier_block *nb)
 }
 EXPORT_SYMBOL_GPL(nvmem_unregister_notifier);
 
+static int nvmem_cell_entry_missing_error(struct nvmem_device *nvmem)
+{
+	lockdep_assert_held(&nvmem_mutex);
+
+	/* device_add() makes the provider visible before registration completes. */
+	if (!(nvmem->flags & FLAG_REGISTERED) || READ_ONCE(nvmem->layout))
+		return -EPROBE_DEFER;
+
+	return -ENOENT;
+}
+
 static struct nvmem_cell_entry *
 nvmem_find_cell_entry_by_name(struct nvmem_device *nvmem, const char *cell_id)
 {
-	struct nvmem_cell_entry *iter, *cell = NULL;
+	struct nvmem_cell_entry *cell;
 
 	guard(mutex)(&nvmem_mutex);
 
-	list_for_each_entry(iter, &nvmem->cells, node) {
-		if (strcmp(cell_id, iter->name) == 0) {
-			cell = iter;
+	/* The provider may have disconnected since nvmem_device_match(). */
+	if (!rcu_access_pointer(nvmem->ops))
+		return ERR_PTR(-EPROBE_DEFER);
+
+	list_for_each_entry(cell, &nvmem->cells, node) {
+		if (strcmp(cell_id, cell->name) == 0) {
 			kref_get(&cell->refcnt);
-			break;
+			return cell;
 		}
 	}
 
-	return cell;
+	return ERR_PTR(nvmem_cell_entry_missing_error(nvmem));
 }
 
 static int nvmem_validate_keepouts(struct nvmem_device *nvmem)
@@ -973,24 +1012,43 @@ int nvmem_layout_register(struct nvmem_layout *layout)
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
 
@@ -1002,6 +1060,8 @@ static void nvmem_disconnect(struct nvmem_device *nvmem)
 		ops = rcu_replace_pointer(nvmem->ops, NULL,
 					 lockdep_is_held(&nvmem_mutex));
 	synchronize_srcu(&nvmem->srcu);
+	scoped_guard(mutex, &nvmem_mutex)
+		nvmem->drained = true;
 	gpiod_put(nvmem->wp_gpio);
 	nvmem->wp_gpio = NULL;
 	kfree(ops);
@@ -1153,6 +1213,12 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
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
@@ -1161,13 +1227,8 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
 	if (nvmem->wp_gpio)
 		nvmem->read_only = true;
 
-#ifdef CONFIG_NVMEM_SYSFS
-	rval = nvmem_populate_sysfs_cells(nvmem);
-	if (rval)
-		goto err_unregister;
-#endif
-
-	nvmem->flags |= FLAG_REGISTERED;
+	scoped_guard(mutex, &nvmem_mutex)
+		nvmem->flags |= FLAG_REGISTERED;
 	srcu_notifier_call_chain(&nvmem_notifier, NVMEM_ADD, nvmem);
 
 	return nvmem;
@@ -1486,9 +1547,9 @@ nvmem_cell_get_from_lookup(struct device *dev, const char *con_id)
 
 			cell_entry = nvmem_find_cell_entry_by_name(nvmem,
 								   lookup->cell_name);
-			if (!cell_entry) {
+			if (IS_ERR(cell_entry)) {
 				nvmem_device_put(nvmem);
-				cell = ERR_PTR(-ENOENT);
+				cell = ERR_CAST(cell_entry);
 			} else {
 				cell = nvmem_create_cell(cell_entry, con_id, 0);
 				if (IS_ERR(cell)) {
@@ -1503,12 +1564,6 @@ nvmem_cell_get_from_lookup(struct device *dev, const char *con_id)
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
@@ -1517,6 +1572,10 @@ nvmem_find_cell_entry_by_node(struct nvmem_device *nvmem, struct device_node *np
 
 	guard(mutex)(&nvmem_mutex);
 
+	/* The provider may have disconnected since nvmem_device_match(). */
+	if (!rcu_access_pointer(nvmem->ops))
+		return ERR_PTR(-EPROBE_DEFER);
+
 	list_for_each_entry(cell, &nvmem->cells, node) {
 		if (np == cell->np) {
 			kref_get(&cell->refcnt);
@@ -1524,19 +1583,7 @@ nvmem_find_cell_entry_by_node(struct nvmem_device *nvmem, struct device_node *np
 		}
 	}
 
-	return NULL;
-}
-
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
+	return ERR_PTR(nvmem_cell_entry_missing_error(nvmem));
 }
 
 /**
@@ -1601,25 +1648,15 @@ struct nvmem_cell *of_nvmem_cell_get(struct device_node *np, const char *id)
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
-	if (!cell_entry) {
-		nvmem_layout_module_put(nvmem);
-		ret = nvmem->layout ? -EPROBE_DEFER : -ENOENT;
+	if (IS_ERR(cell_entry)) {
 		nvmem_device_put(nvmem);
-		return ERR_PTR(ret);
+		return ERR_CAST(cell_entry);
 	}
 
 	cell = nvmem_create_cell(cell_entry, id, cell_index);
 	if (IS_ERR(cell)) {
-		nvmem_layout_module_put(nvmem);
 		nvmem_cell_entry_put(cell_entry);
 		nvmem_device_put(nvmem);
 	}
@@ -1736,7 +1773,6 @@ void nvmem_cell_put(struct nvmem_cell *cell)
 
 	nvmem_cell_entry_put(cell->entry);
 	kfree(cell);
-	nvmem_layout_module_put(nvmem);
 	nvmem_device_put(nvmem);
 }
 EXPORT_SYMBOL_GPL(nvmem_cell_put);
@@ -1793,7 +1829,7 @@ static int __nvmem_cell_read(struct nvmem_device *nvmem,
 
 	guard(srcu)(&nvmem->srcu);
 	ops = srcu_dereference(nvmem->ops, &nvmem->srcu);
-	if (!ops)
+	if (!ops || READ_ONCE(cell->disconnected))
 		return -ENODEV;
 
 	rc = nvmem_access_locked(nvmem, ops, cell->offset, buf, cell->raw_len, false);
@@ -1933,7 +1969,7 @@ static int __nvmem_cell_entry_write(struct nvmem_cell_entry *cell, void *buf, si
 
 	guard(srcu)(&nvmem->srcu);
 	ops = srcu_dereference(nvmem->ops, &nvmem->srcu);
-	if (!ops)
+	if (!ops || READ_ONCE(cell->disconnected))
 		return -ENODEV;
 
 	if (nvmem->read_only || (cell->bit_offset == 0 && len != cell->bytes))
diff --git a/drivers/nvmem/internals.h b/drivers/nvmem/internals.h
index 31c39f8830d3..cad1973accc4 100644
--- a/drivers/nvmem/internals.h
+++ b/drivers/nvmem/internals.h
@@ -37,10 +37,11 @@ struct nvmem_device {
 	struct gpio_desc	*wp_gpio;
 	struct nvmem_layout	*layout;
 	struct nvmem_operations __rcu *ops;
+	bool			drained;
 	void *priv;
 #if IS_ENABLED(CONFIG_NVMEM_SYSFS)
 	struct kobject		*cells_dir;
-	bool			sysfs_cells_populated;
+	bool			cell_sysfs_ready;
 #endif /* CONFIG_NVMEM_SYSFS */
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

