Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243301;
	b=KlsA7YA7oFCwHjEdFWVDXz3QgOZkejfI/4Y2dWyWno/E/1QtE8vVJnp0SxdB9V/AXoHH
	 mWzLHQw47x5NyhBSjRQ3weEWEZVwXz+NmBydLQ1Tfrh+FA7nj025vlEjdfLowGQ3XFFAZ
	 k57dxPBxkLQylJghptFOngvCihgQlErVshGX2oXHZ4AQq0h//3/vzyj3NvkagAEaVfQTq
	 Hdk8tGHg4TI8JjWOGtQzyBfp4fdOJ8pkPkl74R9vKuYFe3NPP0h6TMihlwmzVNRQodk5s
	 WeiUM7IZhtaNhvLJAn9GEUDQZ5L/6S0ztwSEyOkMf1RBGWAH88yKHjuGsRwLTRNpvbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=UN3DAvkIWMjHdTvc6ndTMKvaw0qAVsf7ptTdjYmqf0g=;
	b=R3TbQpXjPzvTyTOUbhK3BIOwGJixieQTS9CPVDw1ms56zrqj2HK6hK3FA3afRRjG3Svx
	 IAQ9vWi+TKIV0MEYxr9Amy7Mzw9IC6bV+Pz+PK+9YPKXUSU2gr5qaSpMDIZwoh1ncUFlf
	 1dYC/px3EA9+zpKVWniqUpK4WChdorV6t/8At5p1f2u0sZ8lGCqv9P7+j/fNv3hWsWZXM
	 mfhTXKoySt6Rq+BQzmdKVgNFcPXbQVc9Zx0OkRWtkSAe4E8zWxVqkqFuFWUCA3ps4mrpO
	 sonq21hwk9pfWMb/ObGal5eeG83DgYsvXkuPVe1+cSANfxHTBIdKoS3kVEqjioT4wsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nul7+q9N;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9729C606A6A4
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9729C606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nul7+q9N
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8629ef48703so1666154a34.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243299; x=1797848099; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UN3DAvkIWMjHdTvc6ndTMKvaw0qAVsf7ptTdjYmqf0g=;
        b=nul7+q9Nlgc8U6LTvq4LzSwHayHijO/IwFNoa16IV4UZe54S/sj8mw6P0deo5eSGcb
         i80BD2IfO182B+OVM/3YnJxYRo/W7ixw2Aq/8BGPe29I2/aaLhWNpkAn9AJfOlwQRpoh
         RwAyn6KLRKkoJWlVpp5qIxqDm2y1RjhgbQIP6yTO9dVtYQUG+v5nY6b82df1vTd2yJS7
         dFzoRceD+3l83+LkyaZCKi67ruWyxUr4W+EByzR9wEXTrsXGiCpuhyEnnqjTuaIAFzec
         a0M/mUdicpwA/9XIwza37YzK+q1uVt8Xi/8CRHCGBPbaU5huJs7i7Tt7rZzgzb77hL5O
         qoFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243299; x=1797848099;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UN3DAvkIWMjHdTvc6ndTMKvaw0qAVsf7ptTdjYmqf0g=;
        b=W8++duHBjkvfnsFuHhAcp/FV85DFQTezGg7PYn08/AaLj4+uY8aC9fcJ/Xbwel5uQP
         JIz8DNop5/0goteJNnDJB9pvNRakFAlR5dbzzqAdSlnTgh2vHzGfP/AyQ0E1ekE4oAHg
         8aBei9zQ28HTSdHDI5Jc2mzjee69Q/6R69VCNCk/YmFSozXp6jvgEt7AtLn3j0LErDf+
         uo5ABf2Q8t9ub5r7H44Ild9lrx6z0JwnugNRMdmwDwqYWFKDmOnbt6/AwyfMczZCFiEP
         UTcwr2y1S2YFE8gxPg9BJuMxLNMeOjNOfgv3gmvBG5Bnft6ieKkJp74nxOGNhIQQgH3P
         a8+Q==
X-Forwarded-Encrypted: i=1; AL+hErEPM1i3OnpZU0L8bL9pfgqeILG+ww6JcEHpjzLS9pRpmboOCjTiPw4cL5E7ZeyVGg7b/gwrQUnxzSNWY98=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5ZVisLW8ozjzsI2ioy0bUKX2NfLm73lX4nqLXvoNUfTxUWlTC
	VqbX+3foxnVNiOvWGj/y3hmHavM1AVimc/L8RV51D+InjPJ2QStGx061
X-Gm-Gg: AZFdTZdupklSfAgNf6fmgzk7cw7YRCEPsWN4byL3YbU6wTGqg1y3m/we5D8DACPSsOy
	To7bX1A0y44keplDtWrrexO3Q+Oy4qNpUHmCe8Eh5nM9GXcwtCfDm3uK795hTl983yc0DPww6yJ
	cIsLutYpXE83hdPNJEHbupUAfnoSvuR2OkWzIW/hxcjAh0eATO4VxtE257h0MuB63RMkqDbKSBQ
	XSapON7OvvBLtXs3zksPM2+2Q7/Gud+lawxagNciGbb7SwKqun38um82ReHZ0SF9cbHS44iS1Ig
	DljTdlQ5EsKvoQSqEtVrmqpLSwcd2PW4uezZ09++3RU+5zDr0dXOXyN4r1DifjzX5cuDmAIoZRO
	k3M8y3gUmWmOE/0A0c2AMvJGyClaVNwzmEF2usv/7j4fPJhSfxL9PHao6xcGGQEnQpcfwyq69D/
	vQeZ861yw54fV2gW3oXOhzLjRevM2WzjUv/tuQi7fszNQMet6O3pO29NV6Ldq/OewqqZX9xGvEA
	RLZObuaqUAi1gXj4URAlvqU5JyELanaLIL2ObFNHhh0WFK5rfQ3Y8YDgYRW2yt7F9aH1AT3wNql
	0/i5c+RnzLNPMcVQ2P/U+BZFXsfSnXHXUwOLtr4U5duGXGvhYaBeCTCyMr8FcqdiTE884n3h+3o
	9tXasINeHYCcjEJsUibPnvwmcPBqfZoCm6qrI89NBwQrMsUQUw6h6OkyuNug/QOVPvipZK+j23b
	S6vaj5n8rerhTEgjN1vbVrzGZraWrHtZUJrdCsgucer0Xl5mRYOjBPLtpfeiusDzeREtPTv2h5R
	HQ=
X-Received: by 2002:a05:6830:903:b0:862:c4ae:7ff4 with SMTP id 46e09a7af769-86474e76fd3mr6716245a34.3.1797243299590;
        Mon, 14 Dec 2026 02:14:59 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd383bbsm4999495a34.11.2026.12.14.02.14.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:14:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 03:14:50 -0700
Subject: [PATCH v6 3/7] nvmem: reference cell entries independently of
 their provider list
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
Message-Id: <20261214-submit-nvmem-provider-lifetime-v1-v6-3-6d0b64fc971f@gmail.com>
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

Cell handles currently borrow entries from the provider list. Give each
list entry a reference and acquire another during lookup, before releasing
nvmem_mutex. Return that reference when the consumer releases its handle
or handle allocation fails.

This separates cell metadata lifetime from list membership, so a cell can
be unpublished while existing consumers retain its description.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/nvmem/core.c | 35 ++++++++++++++++++++++++++---------
 1 file changed, 26 insertions(+), 9 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index df1dbfc6d08c..541af6d7bff1 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -29,8 +29,9 @@
 #define FLAG_COMPAT		BIT(0)
 #define FLAG_REGISTERED		BIT(1)
 struct nvmem_cell_entry {
-	const char		*name;
+	struct kref		refcnt;
 	int			offset;
+	const char		*name;
 	size_t			raw_len;
 	int			bytes;
 	int			bit_offset;
@@ -577,22 +578,30 @@ static void nvmem_sysfs_remove_cells(struct nvmem_device *nvmem)
 
 #endif /* CONFIG_NVMEM_SYSFS */
 
-static void nvmem_cell_entry_drop(struct nvmem_cell_entry *cell)
+static void nvmem_cell_entry_release(struct kref *ref)
 {
-	srcu_notifier_call_chain(&nvmem_notifier, NVMEM_CELL_REMOVE, cell);
-	scoped_guard(mutex, &nvmem_mutex)
-		list_del(&cell->node);
+	struct nvmem_cell_entry *cell = container_of(ref, struct nvmem_cell_entry, refcnt);
+
 	of_node_put(cell->np);
 	kfree_const(cell->name);
 	kfree(cell);
 }
 
+static void nvmem_cell_entry_put(struct nvmem_cell_entry *cell)
+{
+	kref_put(&cell->refcnt, nvmem_cell_entry_release);
+}
+
 static void nvmem_device_remove_all_cells(const struct nvmem_device *nvmem)
 {
 	struct nvmem_cell_entry *cell, *p;
 
-	list_for_each_entry_safe(cell, p, &nvmem->cells, node)
-		nvmem_cell_entry_drop(cell);
+	list_for_each_entry_safe(cell, p, &nvmem->cells, node) {
+		srcu_notifier_call_chain(&nvmem_notifier, NVMEM_CELL_REMOVE, cell);
+		scoped_guard(mutex, &nvmem_mutex)
+			list_del(&cell->node);
+		nvmem_cell_entry_put(cell);
+	}
 }
 
 static void nvmem_release(struct device *dev)
@@ -619,6 +628,7 @@ static int nvmem_cell_entry_add(struct nvmem_cell_entry *cell)
 	scoped_guard(mutex, &nvmem_mutex) {
 		if (!rcu_access_pointer(cell->nvmem->ops))
 			return -ENODEV;
+		kref_init(&cell->refcnt);
 		list_add_tail(&cell->node, &cell->nvmem->cells);
 	}
 	srcu_notifier_call_chain(&nvmem_notifier, NVMEM_CELL_ADD, cell);
@@ -786,6 +796,7 @@ nvmem_find_cell_entry_by_name(struct nvmem_device *nvmem, const char *cell_id)
 	list_for_each_entry(iter, &nvmem->cells, node) {
 		if (strcmp(cell_id, iter->name) == 0) {
 			cell = iter;
+			kref_get(&cell->refcnt);
 			break;
 		}
 	}
@@ -1437,8 +1448,10 @@ nvmem_cell_get_from_lookup(struct device *dev, const char *con_id)
 				cell = ERR_PTR(-ENOENT);
 			} else {
 				cell = nvmem_create_cell(cell_entry, con_id, 0);
-				if (IS_ERR(cell))
+				if (IS_ERR(cell)) {
+					nvmem_cell_entry_put(cell_entry);
 					nvmem_device_put(nvmem);
+				}
 			}
 			break;
 		}
@@ -1462,8 +1475,10 @@ nvmem_find_cell_entry_by_node(struct nvmem_device *nvmem, struct device_node *np
 	guard(mutex)(&nvmem_mutex);
 
 	list_for_each_entry(cell, &nvmem->cells, node) {
-		if (np == cell->np)
+		if (np == cell->np) {
+			kref_get(&cell->refcnt);
 			return cell;
+		}
 	}
 
 	return NULL;
@@ -1562,6 +1577,7 @@ struct nvmem_cell *of_nvmem_cell_get(struct device_node *np, const char *id)
 	cell = nvmem_create_cell(cell_entry, id, cell_index);
 	if (IS_ERR(cell)) {
 		nvmem_layout_module_put(nvmem);
+		nvmem_cell_entry_put(cell_entry);
 		nvmem_device_put(nvmem);
 	}
 
@@ -1675,6 +1691,7 @@ void nvmem_cell_put(struct nvmem_cell *cell)
 	if (cell->id)
 		kfree_const(cell->id);
 
+	nvmem_cell_entry_put(cell->entry);
 	kfree(cell);
 	nvmem_layout_module_put(nvmem);
 	nvmem_device_put(nvmem);

-- 
2.53.0

