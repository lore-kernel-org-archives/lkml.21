Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243302;
	b=T8F0L83o+0h3CAMQwuscW5JvACP1j/uQM5+KWiPJOnHlTsinahlKQ+SK5Sg8Hce79Rtn
	 280bPN/fPZfXuTp6/rR7DqWMMdtvu4gy3rPNtWZs/jBj96m+t5gUQZRQoW001z9Mgt1Yc
	 NvR8l6ACeHPGASAuqhXYxIK4WGOWynYkdN0iTLoBah33Nr4n1dKOSQxE5ajPE24jTd5CZ
	 ddT3/Kl7RAOcC7dkVkL6EmTgsFT1lUjIc5Q6Kp8ymM42wJsg/DhPwSyqKOq6oH2XxJ7P6
	 /97LOzf9p24373QPbN9k6WvhW0XXtZhfaUVcSX0PMRNIZL9L+eucgbBawbRicHPapbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=tEHxr2JeSV7aCpw281KlPTdFoF3ypGmKKwWeCmjrTYg=;
	b=L0BAavMYRjkgH/FArmaTtMz4NlPHRV/n/nKdMhKPIbiH6/ZaO4LZvq0OXD1txk1jibrL
	 XHZTqdjEC9MPmardMWjlZEIrOcqnjEgsQP0lz8+sVmPE86meyvxkmV9T1RkASSEEBJycT
	 q7wFRQoQ2zqeBr0PFEWAnJxG3I0uJJY01h3MkyHwya6v65FFaHmPJB9ZkwR1TSIG3e5Pp
	 SrXHvCvHqM624Fyhiluqlt5AHm4IF7LaT5qyThP1o/OZms1mmAzTVzwsUisXWWbdQqzW8
	 8oPx2PL/3ga7xJufj3lK+gS+HEA0I7cBbfiOOIdaExhfWepQL7Fj7SPnp7wTi82HRug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltlRDi2D;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B3060A2608
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13B3060A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltlRDi2D
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-844a8bf7e25so1680051a34.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:15:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243301; x=1797848101; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tEHxr2JeSV7aCpw281KlPTdFoF3ypGmKKwWeCmjrTYg=;
        b=ltlRDi2D0ljoNEuRhWySArA6TjvZVQjRFuJxZdrxpsQVByNmz4Yg+nXClKkjkk/xcS
         XIp53dvpx2ahr157hqQKAnbFw1Dl7JmKKE4APnIpi8ejNYMvxRyrmB8fGg+iccgCmxRi
         9tsiGv1Xg7MpaIAvElX9XQ+mpaZ1GrJh7kJUoWQwOeJsi01vV3lgKiD+AzRFIfn3EZmN
         A1Jkso6l9KCX7PQ7RD1vyrmhzWoGD6DE21ewfhsM7K8AApLJbsiuCbvslRhtXH4k56Bf
         nMTrI95AdgGAKzJFy68DflqxogK4ijtOtcvinSJiglnHT8SAouUD/5yfwzJ69p2wRkzV
         5X8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243301; x=1797848101;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tEHxr2JeSV7aCpw281KlPTdFoF3ypGmKKwWeCmjrTYg=;
        b=EUeZETtpRBMV6jziIa2tRPWRiD4lXRXXspQNpBule+Sx2an9nS79S02h6tr2fZ25NJ
         XoYeWIw28e9lklPE0f3BtIrZAhd2CJDQ7SSuTkAef598ltTTmjwRI4o7wP3oAfsRNRjd
         NhGGFMIYTiCfLVpNhcO96NvRJkLZTkSK7Q37DgjH1q29kjOKeqHGVFFbCY/YQQ6B9j3k
         IcD1a49jLnbPMoivG2jASCa1QKjrHEBZqhbumHEmWfwRl9Xh5gJHFMGt1KB+b+2QFMl2
         jmY3By4kPDku/KvTRRzFhrqpIxeAoN7DEUu8u/BsiyoOqekFSHpM4rhxHaeU+cN0XAzU
         lngQ==
X-Forwarded-Encrypted: i=1; AL+hErHphxkw6X9/l54S5zXeUYXJwjFRdhRTeqDRP9BK5RPDZUonJIalWoQSnZWEPGj0qa/bHiYn2vIjfLer48E=@vger.kernel.org
X-Gm-Message-State: APuU4Z8okwMOosTCMouPGpmt5D06/FczwDqJA1iqdAuv/mX0lDYPW6nY
	1idOOcBhbQY9zqP9AmZkYWyFXwNsFEE3ogsZa+qUrAGrhRBLU17D9Hm6
X-Gm-Gg: AZFdTZcX8nW0Hpf/mYlcFcJxGrEUK09YZsgy8Vlm/C7c7EL/BsLbZUvw69uJE1mENzy
	1mRFpjJjY0it+sNxMnykjFqfezdzv1BPS71e+lLsKSTt/guutQkxGdSv8DVwP3Ncs+g28zWqpn0
	c4XPWhWQc3egUDiFp4LjilqjrOr25X2I1Flp25I5d49JuUiC4UJclLQyxuQZeJYjVRthiENZb6C
	x0GPJGIQgh6T33HKe4VRFm6hmfgtku+4xzS+DOC3HshctDithMPhRCu/QuPg575rt5dwB8oPN0w
	8p0PmrRaVQEWmvrKDG63QOgNTLhrgM0WFqjuGKYrycFVuaQlzytyExbr/T7/4ti452JtOiMvtPz
	4EbJnUCszXi8xMA6jkBFE1dE/1NWCIhsn8nC1YfI2QsXNktjDfLoHgf3ccwADdKioWYhJ8t+sVo
	SxqmnN6tetIQYgYDnxCdd/cchSwZqTeJI3d3CmD5HI1yeLlOsy5XGGdorIwQPVSaLI6/xDtLtU1
	fCrd9zKU9KXkqp5iWKu7JiF46C+cFI5Sk6SvHRXPgxW0LO86NqEHYvU5bDzCY2+PzTAxjoLrOrh
	K8/e9Rt7S0C6fbSyDRtwypJH8ueWxmK67Tnux3XHl3tC+lASL6BVqV/k1LuDOEeY840WGlFT5Bt
	+Zw2ZzURkb7bPYqMA13CjgnX2vZwr/MX2b144WXZO6/SHYrOgki1r0sb06m521Qx2I/PgH814IB
	lJLvgdEkfg50G13izH2RdsTaHrZduudbhjfeh3+TJdR9/WfJ58CMbdauyftl8HsKZKcbjKq/rDy
	YQ=
X-Received: by 2002:a05:6830:2e05:b0:863:7bc2:478 with SMTP id 46e09a7af769-8646f55284bmr10654111a34.3.1797243301031;
        Mon, 14 Dec 2026 02:15:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd383bbsm4999495a34.11.2026.12.14.02.14.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:15:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 03:14:51 -0700
Subject: [PATCH v6 4/7] nvmem: distinguish layout cells from provider cells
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
Message-Id: <20261214-submit-nvmem-provider-lifetime-v1-v6-4-6d0b64fc971f@gmail.com>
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

Layouts and providers currently add cells through the same interface.
Record the owner when a layout adds a cell so removing that layout can
leave independently registered provider cells intact.

Add layout-specific registration helpers and convert all layout drivers.
The fixed-layout driver was the only user of nvmem_add_cells_from_dt()
outside the core, so remove that exported wrapper. Keep the shared
U-Boot environment parser usable by both its layout driver and the
legacy provider, recording layout ownership only for the layout caller.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/nvmem/core.c                 | 62 ++++++++++++++++++++++++++++--------
 drivers/nvmem/internals.h            |  2 +-
 drivers/nvmem/layouts/fixed-layout.c |  2 +-
 drivers/nvmem/layouts/onie-tlv.c     | 19 +++++------
 drivers/nvmem/layouts/sl28vpd.c      |  2 +-
 drivers/nvmem/layouts/u-boot-env.c   | 22 +++++++++----
 include/linux/nvmem-provider.h       |  8 +++--
 7 files changed, 82 insertions(+), 35 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 541af6d7bff1..000fa31e2201 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -31,6 +31,7 @@
 struct nvmem_cell_entry {
 	struct kref		refcnt;
 	int			offset;
+	struct nvmem_layout	*layout;
 	const char		*name;
 	size_t			raw_len;
 	int			bytes;
@@ -696,16 +697,9 @@ static int nvmem_cell_info_to_nvmem_cell_entry(struct nvmem_device *nvmem,
 	return 0;
 }
 
-/**
- * nvmem_add_one_cell() - Add one cell information to an nvmem device
- *
- * @nvmem: nvmem device to add cells to.
- * @info: nvmem cell info to add to the device
- *
- * Return: 0 or negative error code on failure.
- */
-int nvmem_add_one_cell(struct nvmem_device *nvmem,
-		       const struct nvmem_cell_info *info)
+static int __nvmem_add_one_cell(struct nvmem_device *nvmem,
+				const struct nvmem_cell_info *info,
+				struct nvmem_layout *layout)
 {
 	struct nvmem_cell_entry *cell;
 	int rval;
@@ -724,6 +718,7 @@ int nvmem_add_one_cell(struct nvmem_device *nvmem,
 		return rval;
 	}
 
+	cell->layout = layout;
 	rval = nvmem_cell_entry_add(cell);
 	if (rval) {
 		kfree_const(cell->name);
@@ -731,8 +726,41 @@ int nvmem_add_one_cell(struct nvmem_device *nvmem,
 	}
 	return rval;
 }
+
+/**
+ * nvmem_add_one_cell() - Add one cell information to an nvmem device
+ *
+ * @nvmem: nvmem device to add cells to.
+ * @info: nvmem cell info to add to the device
+ *
+ * Return: 0 or negative error code on failure.
+ */
+int nvmem_add_one_cell(struct nvmem_device *nvmem,
+		       const struct nvmem_cell_info *info)
+{
+	return __nvmem_add_one_cell(nvmem, info, NULL);
+}
 EXPORT_SYMBOL_GPL(nvmem_add_one_cell);
 
+/**
+ * nvmem_layout_add_cell() - Add a cell owned by an NVMEM layout
+ * @layout: Layout registering the cell from its add_cells callback.
+ * @info: Cell description.
+ *
+ * On success the cell takes ownership of the reference to @info->np,
+ * if present. On failure the caller must put that reference.
+ *
+ * Context: Process context. May sleep.
+ *
+ * Return: 0 or a negative error code.
+ */
+int nvmem_layout_add_cell(struct nvmem_layout *layout,
+			  const struct nvmem_cell_info *info)
+{
+	return __nvmem_add_one_cell(layout->nvmem, info, layout);
+}
+EXPORT_SYMBOL_GPL(nvmem_layout_add_cell);
+
 /**
  * nvmem_add_cells() - Add cell information to an nvmem device
  *
@@ -857,7 +885,8 @@ static int nvmem_validate_keepouts(struct nvmem_device *nvmem)
 	return 0;
 }
 
-int nvmem_add_cells_from_dt(struct nvmem_device *nvmem, struct device_node *np)
+static int __nvmem_add_cells_from_dt(struct nvmem_device *nvmem, struct device_node *np,
+				     struct nvmem_layout *layout)
 {
 	struct device *dev = &nvmem->dev;
 	const __be32 *addr;
@@ -901,7 +930,7 @@ int nvmem_add_cells_from_dt(struct nvmem_device *nvmem, struct device_node *np)
 		if (nvmem->fixup_dt_cell_info)
 			nvmem->fixup_dt_cell_info(nvmem, &info);
 
-		ret = nvmem_add_one_cell(nvmem, &info);
+		ret = __nvmem_add_one_cell(nvmem, &info, layout);
 		kfree(info.name);
 		if (ret) {
 			of_node_put(info.np);
@@ -911,11 +940,16 @@ int nvmem_add_cells_from_dt(struct nvmem_device *nvmem, struct device_node *np)
 
 	return 0;
 }
-EXPORT_SYMBOL_GPL(nvmem_add_cells_from_dt);
+
+int nvmem_layout_add_cells_from_dt(struct nvmem_layout *layout, struct device_node *np)
+{
+	return __nvmem_add_cells_from_dt(layout->nvmem, np, layout);
+}
+EXPORT_SYMBOL_GPL(nvmem_layout_add_cells_from_dt);
 
 static int nvmem_add_cells_from_legacy_of(struct nvmem_device *nvmem)
 {
-	return nvmem_add_cells_from_dt(nvmem, nvmem->dev.of_node);
+	return __nvmem_add_cells_from_dt(nvmem, nvmem->dev.of_node, NULL);
 }
 
 int nvmem_layout_register(struct nvmem_layout *layout)
diff --git a/drivers/nvmem/internals.h b/drivers/nvmem/internals.h
index b461ec6a0e86..8dfc992cbf8f 100644
--- a/drivers/nvmem/internals.h
+++ b/drivers/nvmem/internals.h
@@ -46,7 +46,7 @@ struct nvmem_device {
 #endif /* CONFIG_NVMEM_SYSFS */
 };
 
-int nvmem_add_cells_from_dt(struct nvmem_device *nvmem, struct device_node *np);
+int nvmem_layout_add_cells_from_dt(struct nvmem_layout *layout, struct device_node *np);
 
 #if IS_ENABLED(CONFIG_OF)
 int nvmem_layout_bus_register(void);
diff --git a/drivers/nvmem/layouts/fixed-layout.c b/drivers/nvmem/layouts/fixed-layout.c
index 635d448b3dd2..b97f39897a75 100644
--- a/drivers/nvmem/layouts/fixed-layout.c
+++ b/drivers/nvmem/layouts/fixed-layout.c
@@ -19,7 +19,7 @@ static int fixed_layout_add_cells(struct nvmem_layout *layout)
 	if (!np)
 		return -ENOENT;
 
-	ret = nvmem_add_cells_from_dt(layout->nvmem, np);
+	ret = nvmem_layout_add_cells_from_dt(layout, np);
 	of_node_put(np);
 
 	return ret;
diff --git a/drivers/nvmem/layouts/onie-tlv.c b/drivers/nvmem/layouts/onie-tlv.c
index 1e397565b928..c41aff7cbf0d 100644
--- a/drivers/nvmem/layouts/onie-tlv.c
+++ b/drivers/nvmem/layouts/onie-tlv.c
@@ -95,18 +95,19 @@ static nvmem_cell_post_process_t onie_tlv_read_cb(u8 type, u8 *buf)
 	return NULL;
 }
 
-static int onie_tlv_add_cells(struct device *dev, struct nvmem_device *nvmem,
+static int onie_tlv_add_cells(struct nvmem_layout *layout,
 			      size_t data_len, u8 *data)
 {
+	struct device *dev = &layout->dev;
 	struct nvmem_cell_info cell = {};
-	struct device_node *layout;
+	struct device_node *layout_np;
 	struct onie_tlv tlv;
 	unsigned int hdr_len = sizeof(struct onie_tlv_hdr);
 	unsigned int offset = 0;
 	int ret;
 
-	layout = of_nvmem_layout_get_container(nvmem);
-	if (!layout)
+	layout_np = of_nvmem_layout_get_container(layout->nvmem);
+	if (!layout_np)
 		return -ENOENT;
 
 	while (offset < data_len) {
@@ -130,13 +131,13 @@ static int onie_tlv_add_cells(struct device *dev, struct nvmem_device *nvmem,
 
 		cell.offset = hdr_len + offset + sizeof(tlv.type) + sizeof(tlv.len);
 		cell.bytes = tlv.len;
-		cell.np = of_get_child_by_name(layout, cell.name);
+		cell.np = of_get_child_by_name(layout_np, cell.name);
 		cell.read_post_process = onie_tlv_read_cb(tlv.type, data + offset + sizeof(tlv));
 
-		ret = nvmem_add_one_cell(nvmem, &cell);
+		ret = nvmem_layout_add_cell(layout, &cell);
 		if (ret) {
 			of_node_put(cell.np);
-			of_node_put(layout);
+			of_node_put(layout_np);
 			return ret;
 		}
 
@@ -144,7 +145,7 @@ static int onie_tlv_add_cells(struct device *dev, struct nvmem_device *nvmem,
 		offset += sizeof(tlv) + tlv.len;
 	}
 
-	of_node_put(layout);
+	of_node_put(layout_np);
 
 	return 0;
 }
@@ -229,7 +230,7 @@ static int onie_tlv_parse_table(struct nvmem_layout *layout)
 		return -EINVAL;
 
 	data = table + hdr_len;
-	ret = onie_tlv_add_cells(dev, nvmem, data_len, data);
+	ret = onie_tlv_add_cells(layout, data_len, data);
 	if (ret)
 		return ret;
 
diff --git a/drivers/nvmem/layouts/sl28vpd.c b/drivers/nvmem/layouts/sl28vpd.c
index 79de1e6947d0..1e65a0b6c61f 100644
--- a/drivers/nvmem/layouts/sl28vpd.c
+++ b/drivers/nvmem/layouts/sl28vpd.c
@@ -124,7 +124,7 @@ static int sl28vpd_add_cells(struct nvmem_layout *layout)
 		info.read_post_process = pinfo->read_post_process;
 		info.np = of_get_child_by_name(layout_np, pinfo->name);
 
-		ret = nvmem_add_one_cell(nvmem, &info);
+		ret = nvmem_layout_add_cell(layout, &info);
 		if (ret) {
 			of_node_put(info.np);
 			of_node_put(layout_np);
diff --git a/drivers/nvmem/layouts/u-boot-env.c b/drivers/nvmem/layouts/u-boot-env.c
index 33ec2350386f..f1fb206846ff 100644
--- a/drivers/nvmem/layouts/u-boot-env.c
+++ b/drivers/nvmem/layouts/u-boot-env.c
@@ -49,7 +49,8 @@ static int u_boot_env_read_post_process_ethaddr(void *context, const char *id, i
 	return 0;
 }
 
-static int u_boot_env_parse_cells(struct device *dev, struct nvmem_device *nvmem, uint8_t *buf,
+static int u_boot_env_parse_cells(struct device *dev, struct nvmem_device *nvmem,
+				  struct nvmem_layout *layout, uint8_t *buf,
 				  size_t data_offset, size_t data_len)
 {
 	char *data = buf + data_offset;
@@ -78,14 +79,17 @@ static int u_boot_env_parse_cells(struct device *dev, struct nvmem_device *nvmem
 			info.read_post_process = u_boot_env_read_post_process_ethaddr;
 		}
 
-		nvmem_add_one_cell(nvmem, &info);
+		if (layout)
+			nvmem_layout_add_cell(layout, &info);
+		else
+			nvmem_add_one_cell(nvmem, &info);
 	}
 
 	return 0;
 }
 
-int u_boot_env_parse(struct device *dev, struct nvmem_device *nvmem,
-		     enum u_boot_env_format format)
+static int __u_boot_env_parse(struct device *dev, struct nvmem_device *nvmem,
+			      struct nvmem_layout *layout, enum u_boot_env_format format)
 {
 	size_t crc32_data_offset;
 	size_t crc32_data_len;
@@ -156,13 +160,19 @@ int u_boot_env_parse(struct device *dev, struct nvmem_device *nvmem,
 	}
 
 	buf[dev_size - 1] = '\0';
-	err = u_boot_env_parse_cells(dev, nvmem, buf, data_offset, data_len);
+	err = u_boot_env_parse_cells(dev, nvmem, layout, buf, data_offset, data_len);
 
 err_kfree:
 	kfree(buf);
 err_out:
 	return err;
 }
+
+int u_boot_env_parse(struct device *dev, struct nvmem_device *nvmem,
+		     enum u_boot_env_format format)
+{
+	return __u_boot_env_parse(dev, nvmem, NULL, format);
+}
 EXPORT_SYMBOL_GPL(u_boot_env_parse);
 
 static int u_boot_env_add_cells(struct nvmem_layout *layout)
@@ -172,7 +182,7 @@ static int u_boot_env_add_cells(struct nvmem_layout *layout)
 
 	format = (uintptr_t)device_get_match_data(dev);
 
-	return u_boot_env_parse(dev, layout->nvmem, format);
+	return __u_boot_env_parse(dev, layout->nvmem, layout, format);
 }
 
 static int u_boot_env_probe(struct nvmem_layout *layout)
diff --git a/include/linux/nvmem-provider.h b/include/linux/nvmem-provider.h
index dcf4c52b62c6..d52e83143eab 100644
--- a/include/linux/nvmem-provider.h
+++ b/include/linux/nvmem-provider.h
@@ -147,7 +147,7 @@ struct nvmem_config {
  * @nvmem:		The underlying NVMEM device
  * @add_cells:		Will be called if a nvmem device is found which
  *			has this layout. The function will add layout
- *			specific cells with nvmem_add_one_cell().
+ *			specific cells with nvmem_layout_add_cell().
  *
  * A nvmem device can hold a well defined structure which can just be
  * evaluated during runtime. For example a TLV list, or a list of "name=val"
@@ -176,6 +176,8 @@ struct nvmem_device *devm_nvmem_register(struct device *dev,
 
 int nvmem_add_one_cell(struct nvmem_device *nvmem,
 		       const struct nvmem_cell_info *info);
+int nvmem_layout_add_cell(struct nvmem_layout *layout,
+			  const struct nvmem_cell_info *info);
 
 int nvmem_layout_register(struct nvmem_layout *layout);
 void nvmem_layout_unregister(struct nvmem_layout *layout);
@@ -217,8 +219,8 @@ static inline int nvmem_layout_register(struct nvmem_layout *layout)
 
 static inline void nvmem_layout_unregister(struct nvmem_layout *layout) {}
 
-static inline int nvmem_add_cells_from_dt(struct nvmem_device *nvmem,
-					  struct device_node *np)
+static inline int nvmem_layout_add_cell(struct nvmem_layout *layout,
+					const struct nvmem_cell_info *info)
 {
 	return -EOPNOTSUPP;
 }

-- 
2.53.0

