Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681477;
	b=fZ+gGRe7JxWbm6objl6LVjChe7aGN5HC+4AaytQOjP3L5JNGwNKwsGC1oDRreRDbpvVe
	 YV3/XN5Tv2hHKCbtSPI/KCp5daY8L0TdIFcFLWcECOyEdWx3kBgzOOsjiYGk+1DT4Pk8X
	 19aOE+BcMsjwyR7IpGE2Y52USNyJIkOj96g8M6JtrsOpApdCqGnnUF+DYD7rWqXne1QS9
	 K6TlLBb7FOfQ7peozT7DPL1n1hQdLUNQXJ9vuLzyY0elSBanjyBct7+pGllr8H9FDeiuL
	 4gW0xfF/dly4hLXev1CpTTqngYQwEzDEg8rOPWzsw5uoSiWcolsJGc7yDHm/FYRhXGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dwBklAeSADh9QEnJmqP1RGLWM9HfpekJuK7jAQZmSrY=;
	b=0ks3P2thxof18XC52D1r5bg6DtzUfHACmVvTyxudZ2Qt2vkEfwKSZQCMe6IQmbImVenS
	 shAFgHiLjqaypPwXPzjq7IXTtIIfc58sEq0K2h7vxmLKa6UtVZ6KffzxuUpkr0/i08/nd
	 SUhx4XlbtSPJ2HMHAw/R+zwrMNlW+tV35RD2DOsgIX0r8aCiP1VJc5Gjh0rTzh6YuF5ip
	 oG+wNoSsVcd5hMtA5a+8Kc4SDJfOSM3+Huv6yWJx7SOfYZnppAoCowGW0PLT6fOjMrO72
	 bIC86zL4Sgj8szSfmUu1YqhHhcxT2KlhmEfkJmXfAVGcE+FmVzKrX3bXWcPTftjDdWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RX76X1mK;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 384FC606A6B9
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 384FC606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RX76X1mK
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8629c7cc36eso2361701a34.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:11:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681476; x=1797286276; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dwBklAeSADh9QEnJmqP1RGLWM9HfpekJuK7jAQZmSrY=;
        b=RX76X1mKiNaiYl2faxmPlA90oqGqQYWxmUdCLdbHK82UELy6E2kFi1XMnuS1F2LRxc
         2wx8LSa+VMWmw2ZZXIgjqLubtA+ffhMKTR+Y2+fBIR9UKBHBwFgcZH4OMyM0vxBWcX9z
         ob9V7eNevoU0igqMua79g00vNbmyP5vWGUNybaOcYI640d3Bpd+QGYvf/aKc1qpx+vfp
         6VcFdnrtB2gbUwzbZI7cvyuTkKFn6fD8MKAcQJj5mkjxc4vhI5m01n2tf4FkRKvegSLS
         TZWVIIYgsRrC03R6LcFk5APgFUugrq35Gk6JGmD17PBrKuS9RaLK25B6QTjLO0nqQa2D
         rfKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681476; x=1797286276;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dwBklAeSADh9QEnJmqP1RGLWM9HfpekJuK7jAQZmSrY=;
        b=2aEIuvKDr84Ja0005bba2I5WzW5Duu40qu3JzXIyVh7L7fklE8U4yzA6VrVTgNqBZ2
         CcdXBb+KTYuBrjG7DbS502MDAwJkzOPNOtGIeMCXVLroAdjU1v3F4EoLmquZyi3SDK3G
         QwG78KfWHDkuFcjAMpWVsXrvc6ODxwLHp5K8R7ZNoQgSXjVEqK3eqhxc9ZApAYr63CZd
         OFlDZ8fRe8U8vEaLE7YCo/mpGzPYuXNArFrVcd/VfWCLdgl8n6AXtwPZ+by0UJcjTc4K
         5KQr3Nr+vv+6ZB7aqICioy4tl8EJL7qlq3Z2CLGnMj/DpcQQgWgRJui7nfO0ChXcpmVD
         GeAg==
X-Forwarded-Encrypted: i=1; AL+hErGk90v+SGTJd6iRk2NPUBRns8CZIzMVopwAeO5pwhnhJQ9FWaJMBK1GaKqTnUnUpwREH1Bx/jjC9moZCpk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9u1yQiszaUo6F9CzJBdGV5jYTL38dOVD5vGtIQ3m3AIC+svRZE
	TXiBvFNQNjPEkiDbDH7f3nzz7Fej0oixVt58p3lMw5i4tomEJ78qui0M
X-Gm-Gg: AZFdTZe6g89HQwSq/cZXWSFETOktv+YNUwAD0QH4dsFOvkl7cOV2zAXkO4bUjyuIS2u
	JdtFB/HP3Tdr2JBFagpdNafx78zOuXe/vqRn+UPinNhttR+uuEFlJ2w3PdHXq2B35oVUU2cmMLw
	ovS3XHFzXCCE65LQwxMAnvWTHwfOkRErGHRWlkn+baz7YfCFQfsoHDYa2hvkCiVtzJb2eXO2Dwo
	8FQg9rSVN15xTk1VrhOUt60WUkXRfOXf66XqvKP+lmOsOl1DyU/5u8K95C1UgCNfNbBFHeiHWha
	Dh/JqRqYazcwW/wW32Yg+YjMka1fifK1S6gAl2r8JLg748NFJFKYWUcGPm+ArxXd0Q0tYnQ3Pap
	Ygvlplt5Jsi3coi8ACMKG+rmnKC7tvv6Eu4o7ujxrKRcGhK2YKY7v3VhAEKU0aiOpdpk46DAzOI
	Y35aSFTEhL6N6h8v/iXPMBRad9eDGxAjU1wBNGKTWojU/eZlBIz5mKgJ0l+f/EpTulaTihVxx1l
	xg2uL2Hqf/D52HEHk1ZtPTvg5hM6Xl3zs3SfuBFETOQdtLUQ9wm0ED+rAo6SpAZnNpFjJqHmLWp
	+uy5R51VMMbyXBj5ZCBClQDhmVKe0+99xiLwLbOcJAnIIaanOErXogg9rmStMo72eXFh5e3Aeo0
	bY/tkWki7l8NiNdwDeqaDP0mjA7xDna0obCY+AaiKOJ4nKIzz2iUau6JgRZWFmSQdAwKhC3woO7
	LACS5xTVLkHJlzcp9oQZ3mQGxIz8iCzNSXh6voPBJDNWy0rnd5i+QoPE+ZSz28/1of6ElhCZKFs
	m73
X-Received: by 2002:a05:6830:90b:b0:819:1804:d208 with SMTP id 46e09a7af769-863f89eb5cemr10858521a34.13.1796681476092;
        Mon, 07 Dec 2026 14:11:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm11751763a34.18.2026.12.07.14.11.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:11:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 15:11:03 -0700
Subject: [PATCH v4 3/7] nvmem: reference cell entries independently of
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
Message-Id: <20261207-submit-nvmem-provider-lifetime-v1-v4-3-97f75ffaee6d@gmail.com>
References: <20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com>
In-Reply-To: <20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com>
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
 drivers/nvmem/core.c | 35 +++++++++++++++++++++++++++--------
 1 file changed, 27 insertions(+), 8 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index fa00a03f6534..0f35795e7b4c 100644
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
@@ -56,6 +57,8 @@ static LIST_HEAD(nvmem_lookup_list);
 
 SRCU_NOTIFIER_HEAD_STATIC(nvmem_notifier);
 
+static void nvmem_cell_entry_put(struct nvmem_cell_entry *cell);
+
 static int nvmem_access_chunk(struct nvmem_device *nvmem,
 			      const struct nvmem_operations *ops,
 			      unsigned int offset, void *val, size_t bytes, bool write)
@@ -577,22 +580,30 @@ static void nvmem_sysfs_remove_cells(struct nvmem_device *nvmem)
 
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
@@ -619,6 +630,7 @@ static int nvmem_cell_entry_add(struct nvmem_cell_entry *cell)
 	scoped_guard(mutex, &nvmem_mutex) {
 		if (!rcu_access_pointer(cell->nvmem->ops))
 			return -ENODEV;
+		kref_init(&cell->refcnt);
 		list_add_tail(&cell->node, &cell->nvmem->cells);
 	}
 	srcu_notifier_call_chain(&nvmem_notifier, NVMEM_CELL_ADD, cell);
@@ -786,6 +798,7 @@ nvmem_find_cell_entry_by_name(struct nvmem_device *nvmem, const char *cell_id)
 	list_for_each_entry(iter, &nvmem->cells, node) {
 		if (strcmp(cell_id, iter->name) == 0) {
 			cell = iter;
+			kref_get(&cell->refcnt);
 			break;
 		}
 	}
@@ -1437,8 +1450,10 @@ nvmem_cell_get_from_lookup(struct device *dev, const char *con_id)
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
@@ -1462,8 +1477,10 @@ nvmem_find_cell_entry_by_node(struct nvmem_device *nvmem, struct device_node *np
 	guard(mutex)(&nvmem_mutex);
 
 	list_for_each_entry(cell, &nvmem->cells, node) {
-		if (np == cell->np)
+		if (np == cell->np) {
+			kref_get(&cell->refcnt);
 			return cell;
+		}
 	}
 
 	return NULL;
@@ -1562,6 +1579,7 @@ struct nvmem_cell *of_nvmem_cell_get(struct device_node *np, const char *id)
 	cell = nvmem_create_cell(cell_entry, id, cell_index);
 	if (IS_ERR(cell)) {
 		nvmem_layout_module_put(nvmem);
+		nvmem_cell_entry_put(cell_entry);
 		nvmem_device_put(nvmem);
 	}
 
@@ -1675,6 +1693,7 @@ void nvmem_cell_put(struct nvmem_cell *cell)
 	if (cell->id)
 		kfree_const(cell->id);
 
+	nvmem_cell_entry_put(cell->entry);
 	kfree(cell);
 	nvmem_layout_module_put(nvmem);
 	nvmem_device_put(nvmem);

-- 
2.53.0

