Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382212;
	b=U7HJo7IRZXmOllWlPuKAabvPNJONzhkb7LSTlWretD1uXDxL2aDLGiNdCnCY3agrBdE2
	 sL5mu8+4TkqAiSyuY3Ype/hH0yXgBIV2oBLTbNje3GS7i06KweOGZ66UAeiiSKZmgPS3J
	 ojALDiSdpq/zBr9q0S5IsqDaKJSaaFEDi+ajaNU0A2iIRjlWkPKZ7Xd5pHnS+M5QHlapu
	 sMEE7vJ/9Fc2VJTa5uCrhYAM253hjPqzZLrFn7+CAX7FgzI1YM/bebWfAoYGyVz9hgWCX
	 PRWW/MeLfMbY2jjfviLTdhJnVilmrdr9gLxFfytAwP8L4yAJetLbFi+PiOSXdVFpHOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=H0oyKcTtqAQeUYT2HlleGw5bxwtcSfENTvAxOAkkBok=;
	b=v81EWcZRUHZ15Liw+I3c/az7kSr8D3abfDohETdu5tsBvjKNNRg7FgOw9w4qVq3O7lMe
	 soJHvogdZZWVStZxwpsMIuEttkR+rgYfHAfwjjWBJ8fRr1qh4ODxXMym8Shb//0y5lfye
	 UB0Lkj/tbdAH4LTUKZONa83uxAbY8QHslKmmKQFQow1UWosFpDo5JBg3gmz+1BLK0ENDd
	 5EeZxRVdGo/xomvTyYqaUF1Fr3FxSvTcL9D5nl1oyOzx7EvHU0Xrxzn/Pv5YpzXvBQ9ID
	 aXLhUEzwAbApiOlSxf+6T11mLvigGufjth1UhRXj5isL0T9Lbe9dg1OmZA2OMlKrSLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VhlB4QPq;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ACA7606A332
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ACA7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VhlB4QPq
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-4a85c656c58so850549fac.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:50:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797382211; x=1797987011; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H0oyKcTtqAQeUYT2HlleGw5bxwtcSfENTvAxOAkkBok=;
        b=VhlB4QPqrRoXL9Oaxz8Olnnjl6uXYDicJ5dRtoTlkGQw1jEwFMAvNpQlI7Y/qNpCRr
         aCa10PgLig4U7I1uYTkhm+dTZUh5nPLAX3sH65/iBp8rJW/K5oy01yCVJMUfFrOB8ERA
         36jxbXdGIbXbBF6o0a2ihZiCbmj10FWtdemnxd2CF3oUht7I+DYausOSiDDjhcgaFtgz
         GaSDyISHqzsSk/QkHv+Up882kd4/i9hIytJQljLpeS5jz88dC3HrAR3PUnhP2GUoPJYo
         3e7hQbxZIeEdfBOvM7IM9k7xQY0g87MfJ/4yOlhPUgIVM7if28pdFfbUEgw1OnJGK+AT
         gFNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797382211; x=1797987011;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H0oyKcTtqAQeUYT2HlleGw5bxwtcSfENTvAxOAkkBok=;
        b=FufI7BP3vUut9nv3HPa0/FEOsf2kUaXzIa2UBxm8TVOSlhYpfyVxuehvzJeOG448hZ
         Cr8cIjdztqsDMnZtj0EjE0FdtQcgGG5GiOSQ56kq99PijRaug63KnvGXKJq09kk4tSsH
         kHDKG2j5K4ijHWlRKEHO7St9RPyDeqPTZLoOq6BpFWtwyrUc4TNhNe0VIoGbsPJnHhGa
         cDt1Ta9AQfFWSJY+KJorbby+xUauVmd8OBGkLTRADUxnOAvHHBh7j4HAQzAmeyLz8GQ4
         GvtmUY1sCY3yMotRM0aC9v8U8LSHIvonXkBKRHXpN8sGT+hk/n8V/jtl6Fvx+IybCYOj
         RGuA==
X-Forwarded-Encrypted: i=1; AL+hErHRDtckWqnQvnUk9u/IGaVcQHvLQtVBMgIAk+W2ohZ49hKsgpq8TneR+KnjYiHU1aGWEsYYAkDmQins4i0=@vger.kernel.org
X-Gm-Message-State: AB4q+uELqXRXfDq0nw8yYS+brwGue3ZSBiQmx95tAF1dCDq8KNmxDhWF
	jkJ5LbPF0Q+LShqfrtm6CGCTLHcQSQr2cHwnecOwdYHkBd/iAgdxXNNAPzZ+MlhJIfU=
X-Gm-Gg: AZFdTZdnz7oMKQzADIAKuL6bee8YY1TrS6uY5OK/VEO0plPBOVCTTwHBUSBO9c1zJCg
	f5WDmASocLhng3t7YtE61BSI4JocR7Q3GIkMGp/PdJ308SX76irTJCq1D9VD4oM8YIDc0TYY02R
	4VKYeXkxoyraaFB14I6Cp2dT0W5OmjtjdQLxxcV5gJDuFn+D8i4L2Ta/+YhHtK+we4i+newXtWC
	sIXcWEkvTBMBV4SX1ayhNolwDeU9PEeaYHxjrGsKADXszQD8kENK/k1ylHUwwGAUN8NEQBtV1Lz
	roEJr2UKNm1KZ/3ON53tMWyx3p2jJez1YGIusfX2HsEN16PPAzPVswjlkJVWelWNQCdb7oAl4gg
	XQX6obxQ/EBorOE8wGa/yHSTzjIbYe8EZvKj44Pz+TmvC60KO080Ftx1i7t/qp6TbJYVhaiD0sI
	xPdjyKGoI0z4CxclQymkcyShkdHNkYymgZ9EzFavrODCNN8KbALrdtY+UBSBp+d05LwpoHQlOuT
	WkFAxoSRligNp6CLJKS+GDbeWxDqjVEIP+n2hMCQEckGQgaxrKGA/o1p98H5lS7FjdGCmxRthfs
	ZojRtq3/fANDPbN1YYhnU53KmqiNx5O+7FVkpIVDAjPn1x9Ze0mu5bUBVKk012Ji3a2jWWj4ZOg
	ZlXy/DYyV2OG+HnAfyJT9pw6bGj6MfC85YB6CMFiPzTBuvv16isYx89aKPiUjcfLnCkCvZWcpp1
	5cWBAKJk6cg0qEEdnAIvXQOhiaYTRFl0plsoGOaXB2hM881rxdSYJ9UcpQaCJkjn8HxBD8rLzsX
	UfcqkANHI/QDLBuZtlQf0J9lw==
X-Received: by 2002:a05:6871:431b:b0:503:f0f5:fd12 with SMTP id 586e51a60fabf-508c217fbd2mr1417882fac.21.1797382211464;
        Tue, 15 Dec 2026 16:50:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc013686sm3045723fac.11.2026.12.15.16.50.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:50:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:50:03 -0700
Subject: [PATCH v7 2/6] nvmem: reference cell entries independently of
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
Message-Id: <20261215-submit-nvmem-provider-lifetime-v1-v7-2-091482ce6831@gmail.com>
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
index a6b558f22231..1f093c5815a8 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -28,8 +28,9 @@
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

