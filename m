Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720892;
	b=SK3ToaxBOnL/8uilpM1q0Eix7PzF3/TlLHgTCXhRmWFhUo+9ExnWllf32KTEAO0G/sGX
	 bmoOZClB0diBKx39k7g3+I/5+tSgIuNbKT7xC/g3/jo8qVUcZBhjf3+2GwTtR6KLMs2oh
	 Q2tDvG5dM3ICqmxV8A1FlLGrN3m9jmFWOxbwiNgh03w1Vzt3VcPrvy99F5gVlVE4/afrK
	 5rVLxds2n89/qpQu13nQGERaIj5g5wLFvTDq0tzYd1EEn6lFRRvquPTV48VS0NGrqa+SH
	 Wz138tXGvVfRcF59dPqQJMf66GElMy+bfrAv73x79ZIPFFzEiP/VdE1fDEAHm6iY5Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=H0oyKcTtqAQeUYT2HlleGw5bxwtcSfENTvAxOAkkBok=;
	b=lp/yr8JWSk+KJmvQoXZAygE2isrH5ile+2ZgjJgh2YpTbVHPXmIxyGsLXwmf5hYFADSq
	 kTT/cNoS3uF7Xhyb80xuF7nXMv3dgNl3m11ZPp4MgmY4PIZAjjfSMl/vZFs2Z+iZvofGx
	 Tm5hLyKYCfIhImILS5v9ICVb7mKrwwQfqzhw0ZtTteo1k5SDb/GfmzM+fH73B4HeQ8Nnd
	 YtepbJKZKYm5eRY5bjRvOtNiXU0oE0KVswY0YAvrg7Pf+2yWK46aEfMBlMVyzBONzC9VQ
	 uzPLCsxw9kU4vXJTLcD81lAx1PSXhqpKqq75UlD4NJBu0Z3sr3K5uYErTjeWOPwciwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JmfOjI4G;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6534C606A33D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6534C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JmfOjI4G
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8479f46ecd8so1360976a34.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:54:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720891; x=1798325691; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H0oyKcTtqAQeUYT2HlleGw5bxwtcSfENTvAxOAkkBok=;
        b=JmfOjI4G9RqmLB3nn3u1ls3HWoqCTywjlrezDz7EvrTSKfp68BVRmUvf6yTWzyTYiV
         9ZIZGzUYT/6diwR4C2lE0FCxysW4QAaxh5bvaiBwjiS7Oz81dvdR/eWSTRnquyoTHNZl
         N9qFsuu0pzS0zGEatC6W479kxEgTlgQpEZU/AMFfodsIxuWLqVbOvoJsyfxonwzu7uJs
         0w7DpQA4WzWdYFVzFSwPISHgidQqSBeCBHD+1aUDDtCHrUatrLgDGu8ZG9gEjhFVSVd5
         oeK1A4tt8nPjcI33yjWdy3+OrXMXz6bB6hBMu7Fa1V96X++Un6UwmINCx4/AwfpXUeL9
         Ob0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720891; x=1798325691;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H0oyKcTtqAQeUYT2HlleGw5bxwtcSfENTvAxOAkkBok=;
        b=ePnUzJPZoRWmO1RCvt+deX8/7dMGFo9M+wa+jRGXoR9uU2dx7CjqvXyRSpCxghJ/PZ
         ny95sGZO2yi462JR6rj6qN4EjlDJ2SQNCR8iKOa9VyJS8He38Zym/SV2IERmlvNoZq+5
         NcI1N/1DegVFH6VXZBDnBBLZBtX9yWdVaSTGheQjWuoThJSBz6YK2zbeaVE2yx7tRmt4
         05/xRxXVMiOYoPPkJ5qAyx7+eLRhzxYoFMLMW+GoPLepssr5aRFm1PG7CqU0w85I+s7o
         3BRHU8OXwRP6iJAhQH5TtVYGXxZuUhj85t141m9DRswMpAfZ1tfPpKccflEUiPJIr/rb
         Lhqg==
X-Forwarded-Encrypted: i=1; AL+hErFw8XTUZs3qWSZgqvCUo3N0LBZ+T8Rc9EG+KbPk2bqpW3vwUv92Zn48MLLEj1HBWpRf2rlqxf7SAVtV5VI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpGs/sNAW3lUSN3U3Mve87HZ5QnXBQ6BoHlrjnRDxJsUCZqub/
	npelkytDVAzjupASYQfUPZ+/e/ndZh1eTAN27ecGjrMjssjQ/wyMQqUo
X-Gm-Gg: AZFdTZfStRB3cqymKBihCD/Vs1CqXEb+FuB6O0U/pCkxQvug9YGazIePYJaEvNC6lqJ
	jx44ZlRo2OE6R2M8dYz0aE0uf4rpacBAgx3SpCAeL4U9BPa7smspVfeRf36fqIseIM9qKVZiXNh
	yciDHCdNgk/8kRYA0LXSRj0o5YzJ30gmQrWW6KIJcGEqB/BxWVZrrqkvD7wr7NOhUstHXlCGL0T
	Hm54pFsquoUMmKBk5wGBzroR3Z2kqhaiYMJ39SFYvyckQp1TiPY5D1qBPR6PPMJOVM9zAE1aE8n
	JZVWulbLUjq6Wpctt66DHO823SJ16jSkEmErx6y//X9ZC6uoLp1TWNWtCj41u71WGmRLjYamQpu
	2zX7po4Vs7jNbU3Qujn7M1GvXwN6R4dd86m28rCc6EfrMYsyttr0DbLTS/v4R8ketOOh/1gxdSd
	eHYi62rZNzYOVjCIxq7/kbnOJW4VsnYh9H/qXdIF0DkRot8mgZNCGq/nQCUYYQD2hJIVUDcjMWX
	2gM4bL+CH4pBEOIsRyPx1WqFCidS0OgDtL/aweuGE75w038yaysd93eiji8pgBruT49MXoUjpbw
	lme2mAX7+1Y5KAMC7ZD1FrCjDHoElsYKBEifRRs430ca4k6Nh9zRj2Rk/HynWhb4KCq5mkTNGf5
	4QMyM1Gk/vKFn4Jz0uAGdoJ9dJbVskBPEJKoA0pdKMsCZx96YAejxOHVXeBGqtREYnEcj9K49ra
	X4Zey1JW4nsvLgP7/Q7YwG+zhXbQk8SQpgODRXNFzHr4u7bR/T20pWa4RK+MMWLZ9IDdSapbGY5
	p0=
X-Received: by 2002:a05:6830:719c:b0:816:b03e:f9dc with SMTP id 46e09a7af769-8664e5a2aebmr1736298a34.5.1797720891410;
        Sat, 19 Dec 2026 14:54:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe76sm3278501a34.3.2026.12.19.14.54.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:54:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:54:42 -0700
Subject: [PATCH v8 2/6] nvmem: reference cell entries independently of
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
Message-Id: <20261219-submit-nvmem-provider-lifetime-v1-v8-2-fefead5f6833@gmail.com>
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

