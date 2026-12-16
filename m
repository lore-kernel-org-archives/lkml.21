Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382216;
	b=Q0abwaWpWNeJpcIJwjZaA8j1+br8Cz8O9bZ6K96v1hSUy6GfUZnhdPXf0qfXPS2RsLyh
	 oYia7CyrisNsEPNw3M0NtkchyEsySWYfON14TecqIQjr4xXO5QGNftAHpDmFqjh+tZppz
	 Jx6XUGkgJ5MAKm2o64fMu6Tbt3kjol78aR4vygughY/kZwjTnVv/l0pKWNJeq3OTHfLWX
	 OWj3uwlhurvNo4Ok8VCU+pS0W8iRmk6Fo5aoceyJ+wdQvDemBzS3lO5rfTjQiP1qYPnhv
	 fKmCJCUz7i4pcXmij0m/8twry4L4mdtz+78Anvae28e63J6xWT6KEIP0jKsZ3N2oL1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=WDO6q76DWinNBrgo7f94xWEtEsuf7xOyMxkqFgE9hfE=;
	b=F77gC34DA9pZbsFHUGop1iXW1y10eWC1wCxRLQH9dnXbiBm2JZ80INUsMaFvtB6tg9LM
	 18+r8yYrkwSkgJqhkdIwgWFcjMRad6jN7uQE/7wcQ8bx7DGtvZpoBydUNm4B/BZkLdToz
	 AKcmE7nLkr6rqMkdw2nCLQN/EkeVti1kmY+po0C8FDuslTQTAd52lxxUCBG0foLNqDLO5
	 5t2BzlqWtYvJmh5zqzq2SEvsVUCeT3ZCZvJeV8plFo+5bMOtzN6VZFw8b372X5odWf43J
	 nfEo8JVWLv/D1jozRIKzRVq41RWqaPcFEebT5JzQaWNzto1EKw9lrLrxmOnW++GlNtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owTHlZB7;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B3B5606A338
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B3B5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owTHlZB7
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-48ed188ee81so734017fac.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797382214; x=1797987014; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WDO6q76DWinNBrgo7f94xWEtEsuf7xOyMxkqFgE9hfE=;
        b=owTHlZB7QlptbWRW1MqAkNjJsHcgSpelokiXxJ9XxQlJy/RPwbzweqdGjRK0h2MGSG
         oIxae+gzWde4qP82BlicjXgQqxZwSlS1myJNhG+JL/LiV6GgYhLYRcnyNq1EO7W/FcRO
         Aud205F9ZcgXkAdco8X/3Ka/VQzUBN1Es9VB5tLe3HFvnBGucSRqQAMvb0we4tOMcP0f
         iojjflfk/DmVZWH7QKEc5WUhwr36oTeN39V/PKRFnefAfZ0Lkxegytea7t/XaoHuPxIp
         KRse4SZD8aKT1Ai+rsOwfbt0RGVHIh0zM6ubcEPW7KqfB766XTLQWjusZewBZWQ1IzVV
         xAzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797382214; x=1797987014;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WDO6q76DWinNBrgo7f94xWEtEsuf7xOyMxkqFgE9hfE=;
        b=MNd+0A7KnwibH59gZfecBUNNC2G3bMf7Cni2r+iaUe0IKEiJWFS/TCVid7VgLeHqCp
         pmWAaKIrt8RUFqj0uyWS27wSmnmAhg4N+MIF+LwvYmfnoa4kRO0dKhTzXsEcSHTuwLDE
         XyZt/p1/desDt5Z8AKmdbQ3aDA70fmLRPit9cLlofakzJmBMi/0jYTsRoobGF1hSp+TS
         v1PZGjoqf+F1TNWAekbaeUnHKOCQ3mfeVLcnC4+uGUksWE4awOTKuggaov5SdC1JoAnV
         dovwNbAKaVCOuPff5XoqVhwcLSkPkCiI4wg4R0+8dH4YWE7+0rS8CJDWjwrOE6TgSWpH
         hdGA==
X-Forwarded-Encrypted: i=1; AL+hErEt3SofS7+dr78yfMh34DZ38O3+3yyLsrNenxD3lnSeyuyYLU/VfnSGiXGRitcrBYezLouK6O1SttcdOGk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0o8qdbspwKb2gd68fM39OnG3EbJIALCGrNxI6JRv/w/ffqSeq
	tsURrgzKfSiJ/s1P7HPlwtEEBIfywLT9v7IhCuYFcl9CnVzsFBPp7kzU
X-Gm-Gg: AZFdTZeB3G6Q0mtzv6qTqrOtHOkyoc5LNtGOwLh7U3wH92W+kirfMrV0Jt5rk7FoLR2
	2Ds3vJdNerGILYHW+v201Qj1zIF/b39yrxNc31sAZUrq1CFAfHBomf+F/FGN5tRCWFwnniqKcX9
	sJGkeJHV0tU3mdGyY+T+ad0zAs6qV1GE6gcs2JPE5ZNCKDL8mVONaNDhxUbH5O0CEwUEZvLlyTk
	5KupxvO/+lqwjTouLJKZX9S+XOtEKhFn+W/zsXtq8QGRdk+AVzj8y8ZjT64D7jM447JUMpP/8yn
	+0QooMXVSMsih5tdOFxmvqyaIy6z7gF0CewWr3hxZYF5qXm5igV8J0QFuBH39uQjewmQQKAbrI2
	gPg4le3hGbrIHOHsPHtY5+V4AlCx+Qj0XlxR1rHMoEsL7wvRY6l9c3YlKInyY2b7/wUDAmXGYfY
	sc6nDe0dJLUXv9F69bgl0NqP5DVKLltYLFJL4x/xVG6sqPRmz/TepINFnPsYYAZI6byEN18sH/i
	T19tmiK+jyskj5mc2khxBMPB25hnoOP2JPLF9YU9cENzbIpk7ovwT8v2yuMB5GwSbKWAelkny9T
	w2PFqZw6PY4p4uF1+ZjJmDB8wJ0nWGcOKHwlSggGwHfZSVVMyRtXhufMj80If6mAuTAl/lyZKUr
	wY2nIrs2Hu+nKxlwt0bvJT3f6RaD5E+vJIRQk65YK91i24TE5C/ZXi8GgXbICGCHIG1demzW0We
	op5QIf5d179MLccqRO1VSGLPGR/BVSM964sdBNPl5zdzg+/pSqkMWr1AG4cPa8n/ijL2MmwvZdz
	itK
X-Received: by 2002:a05:6871:d215:b0:4a7:5eb7:ab97 with SMTP id 586e51a60fabf-509230151d8mr811050fac.32.1797382214544;
        Tue, 15 Dec 2026 16:50:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc013686sm3045723fac.11.2026.12.15.16.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:50:14 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:50:06 -0700
Subject: [PATCH v7 5/6] nvmem: disconnect cells before removing their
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
Message-Id: <20261215-submit-nvmem-provider-lifetime-v1-v7-5-091482ce6831@gmail.com>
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

