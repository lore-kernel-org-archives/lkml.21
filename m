Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899069;
	b=m96UyVbziuYq+TQ7QdMoLTEFIjSjxNvtrlErzvWGGeVg5+NPmvhnZuSbbmk0pyVU/lqL
	 YZfQ58CsbfvGVOAQtKlnWAyWp+Q2bjky+UwtEVtzz8yFScs3jdHX68UdArzlgBgEAieSA
	 qvbVW8Npu9FYdHaU6o1iTNQNiGxH7zHGjx/wsgXQ5Jk9t69C/QKXy8DtK/3+hEMZJwzag
	 hfM0jcc+PONyfEi0WEuEIs4U/sBvrP8qVKVbxbPpMdQLu8O/abTaq5J0luavD8ZtJNqzZ
	 W88g+bQRwMI6pyPrM8gEzNpfy4pDPzDRijPhRbA/p+v/wsnDaWosqCLQvED7n+xhaoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=CJKDpTxZlw+ONRPGH+K3vy99wuYQdZ5E+yWzE9Jj2OM=;
	b=nLhSEqEBQ/aZ2KZkp66Qdw5lLEz1N9YCxJnLASb02o/0sA8jME+lRt7Jj2XnW0i5cnny
	 7sjVJ20/42ms9scartPvgfprrXdgT28F4BlgWLFhg5jOmAEyGpza658ujfFyfPKpJIQOg
	 XZ48dp5kOnw9tgxnGIGjW1vhH/aPDheZ/5zPcBffe7jgMW8N9b7wEuOphs1c0CCtElihG
	 aN+zWcZXHOnMprzY7/OVrWxXZMk5Gff2iGMsDGZ/lSUYDeiNkE7myYWKMA+ybdnwwAlIi
	 4CUGPjEJNqkWX8t6sqnfX16BvgvvgVSuYGAWc/jEFZlMarypSdn1mWD2tbE+7bxCitA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FaU3h2jl;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8586606A686
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:37:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8586606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FaU3h2jl
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-86288992de5so527042a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:37:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899066; x=1797503866; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CJKDpTxZlw+ONRPGH+K3vy99wuYQdZ5E+yWzE9Jj2OM=;
        b=FaU3h2jlqYtOccic/kiuF1migXxQkScEZ78TtYb5p78RRhmave4qEaCV4bbKxDbG9h
         h8DSdS6m4dKhwNhij3J6mgcbPmJru+82rMXX2G6NpQRwTjkYAg//4sxN6TWVxpHksy0b
         KN6KtX12Gr0l9h8gyuTjbDCjjsOp322aB7J188svL+5Nf38O0tLbmZLe2nwxk/qQtRRI
         EtfIeod/MHKxIHhCcuzBhPeT8OsDk10ILZGSZX2HDIu0mcYTSCt3Pus+govBrBQE9CIw
         SGRnRPhASqj5E2b4DrB/umKMQZAloQJT+wfu+bqwJqPcdk710wyRXhYk0ZGb1xyFBy7Y
         n62A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899066; x=1797503866;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CJKDpTxZlw+ONRPGH+K3vy99wuYQdZ5E+yWzE9Jj2OM=;
        b=thCWlEXeTTbtQZnXJ2Crfw9b72m2w5i4Bn604PHeL+FzdBC4QoD+k68KL85PxG2a+k
         B7REJVF8QBh2ShZfaQ99RGqbzIbFX+DAPmx1vbCJuB0Z8yWdpoMPnbhetqOp5HGlF7H3
         terzpl3tywO0jZgTwvciGtyJnVFTDrQ97tG8d+c5aS42AzrS1jXHUOaXVl1ezcYek0UV
         Hiv/Oa5VQoumyml9ji2/ZGdjUVdSGntMJ/uL1GtsqII46dGhsfAlm/D5+43KQ2H7XH0K
         M08T8skDnP1/w6DNOXGFIz3aY7TgEcFNKt7LOnNVjPQd+rlUdhyVjccpLwJg3csbWjTc
         wIaA==
X-Forwarded-Encrypted: i=1; AL+hErFA6nybqqHIT13OL2xEIXgcy35c7H0vs3M9tKdG0ELVXpBcmc8ENT9/OsAQAzXetgnAislVJ9Qwmx1TNOU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/YI3L75gnldw5s/V+Yp8gMHa6UXhBjo47pAO5ytcrnOK29wp+V
	JsBYfzsx1yAdvaY4dO2oc+97zXrKBuDuSOxRjnxtczVDa5N+covRabAy
X-Gm-Gg: AZFdTZdg/RgADS07qS8osh0Bpeacs2yxF/u8x9RI45jeLYUVa4pfB8lss9KP7t/Tu2I
	fZ9tSLxRb/5UPu/PvpT0v9g9qzz+OYyJCsqROiMa0c2AiMO3v+bvMpBi4pEvNk6CpalM0mqjoD9
	9RJLnlD2vHrcxs2oOEvlrVzyatsgWn34UXCySxQbzAB5hbbL0l6XCuBZ+iomGPS+3vH8tVcGkyX
	hNsI937NbHfFC2vDj0AgN0AGvgnSnAT0qXwCQFXNk5dSMFALXWYGhKygLKOpJomchLwGB9Ny9j3
	HCAH7wfoT35UF0McUqJeruKO1+NXAZWtkpnJaRptJjePRLTOoTGvEe6Zpzd5pTVUTEYGaxcFRlC
	ZHQZpqRTRpjPaIUli5GL4XUytEgjcNm4Zr9tMHpzB1ODW9mB9TGbat657mC4phBW9HIeg701DEs
	7GrzUnQSv1IaFkiSdoPbXL/Su5mJGYjxODrw2T3wJzVCTfp3mExk6ICFWdN5Hw0bUp6GIX+tjwF
	EKR/T/Ya6yq0iaWtODeSADftV143tMeKAaiJVeCeVjOqnLXZV2feGYQhpq1Z4sm+jf54OpUsg1s
	dRFpCHxHxCLPFmr4wt8aDpDkarrmMJU/iJ4J3AV2xk2RKspv3mcoyMbKbO1zHm1gxtUvneWqNEU
	8v6d8R1sHPw48eergpbENxx8V8tWfZsPlJ651OPdlCMh9ayrBkRO/Nq30iYkfk2OG3MkRmZmHA6
	hSjPVYGIoqMi5WIKvThYqFhkRiHmj1wDqZ0CegDBSpaZadiZJ4yut5OdCBILMmRx8MzNEGU38BD
	QPAHEgwLJ6Kqcn2pYRxs9zh
X-Received: by 2002:a05:6830:6768:b0:861:5b28:236 with SMTP id 46e09a7af769-8644c0e75bemr1462484a34.21.1796899065716;
        Thu, 10 Dec 2026 02:37:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86450c4c6cesm1270269a34.6.2026.12.10.02.37.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:37:45 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 03:37:37 -0700
Subject: [PATCH v5 3/7] nvmem: reference cell entries independently of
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
Message-Id: <20261210-submit-nvmem-provider-lifetime-v1-v5-3-6cf034d74f35@gmail.com>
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
 drivers/nvmem/core.c | 33 +++++++++++++++++++++++++--------
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index df1dbfc6d08c..a6fcb83cb7a8 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -29,6 +29,7 @@
 #define FLAG_COMPAT		BIT(0)
 #define FLAG_REGISTERED		BIT(1)
 struct nvmem_cell_entry {
+	struct kref		refcnt;
 	const char		*name;
 	int			offset;
 	size_t			raw_len;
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

