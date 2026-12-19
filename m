Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720894;
	b=AwGzt+ZIgUOOA2rKvVIfR0rD22qAHQ6xq0xzbChGwtNK/Akd8rDNphaj2GMCGloUJqcS
	 xAkH8uNbDLEil7Wn760KlOUome2UAz2+vHF2N65bceKNr8u2NZ0N46bl/vem+ai2WH+bU
	 lWOXBUkLQK2VXYYm9deFtgfYGWl6bq8YYswg+/4twVgrl+OpGBB6sNhSipP8x90sZGFGg
	 UpcF3ff1m7Lq7Cf2mNJnIRTtaS6mKiRo2JbvXzWJ0dnkcmy65rCdBsvJnvoYN9mLKALbr
	 spl0ueg/3AbHMD1OxKDNJ3+xpJwtXh0aBLwfgv8La2IEA0n2BfFbSw8v/mTF5q9kguQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=uwg4egYXSvJ9WBc6FZ85uevTCZBje1bxf2ES5B0bXg8=;
	b=0+XpNHVqXEY8/7nRTYlFAQdjdkDfA3Q01CuvLK2p1fDsYmqzV0vbb+uBWyz8novW4soK
	 JUsBQxpseb+JqO9fM1zUQAalhj46XPUpLm3Z/dwPpEE18i0F/5t1r+1T89CgH+et549+7
	 tbRcZrNAgr8TVelWGO8vqNhesJUkB0W+JTMLs3ZAmohbWmY6pAuaeTM5VL+MetjYz2yJS
	 zx5+caxCiUNADRBVb8bvK2BUo96Dl3S4CT2fOhn4h86EfTEEjSZVPm6NNQ8tVCOSzN4a8
	 KFvAscUuYvCMWK7QVZc2+j9g7ZA1g9tCMAomVIE1FDdZQkLDlXcUsAeGsZ4iAASaXPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGZXMmuJ;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E20EC606A68F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E20EC606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGZXMmuJ
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-7309ee564feso290289eaf.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720893; x=1798325693; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uwg4egYXSvJ9WBc6FZ85uevTCZBje1bxf2ES5B0bXg8=;
        b=lGZXMmuJ3Cw/qZ2Ls2ZXxVMvPD7mEHuKH4wlWOje2/migyh1YPWjYaT6MEgjPDg2Mu
         nwRQhWRsDYqG7TzF/+7iaEpXxOczkMgip1op3rQfzVY0jVMOeYSSAjn/Nz7k6zUEL3ye
         elx0LwM/AQ8+uJKUU2XX/St21RwEBLmpZVn9VzWqUktV6P32p/d4TVerF6kwnzJoqVq/
         1ulPnPFOZiTGoQs3LDlbCs1NTVMJlDeNOWGAfvstgBLzJehaH0dbhXST9AsNl51cnIXA
         xHJK9IN5XIJTPEpuvFJ8a6fRUJ6my4trKL8TFu/H9xn/Iu09G9RRn/YN+YX07ZB/Nh3y
         NskQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720893; x=1798325693;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uwg4egYXSvJ9WBc6FZ85uevTCZBje1bxf2ES5B0bXg8=;
        b=cxrqfN+BOjCgsZfdBq6vN3OdlvHGe6hDvluv/u6uBNHe9XFO2LbuX98YuVU6le74Ld
         KuDySryliDdJoJSV+hu3Y5Zg5DFl025SJZQLTfL5VXPO1aEjH7LGJAoSxlNz31e4Ix4G
         ycyhb21VnJhMp9qyXthudOAIHfbO8O33rjPFJ8Zwv7X8fSHFbWbjYoe2KoB5yr+h2dOm
         7ewEU0NT4GThksBOXVs6lwDTIGocve+FXu9Mq1KtJ2wwogKkYQgfIvwOpKePjI2PO7w2
         /1KcR4R/wpAPFbwdk1tQ3Ghi9HDXmryu2cQVzaLcHO3V+UYb1fndYQej5ihwkgHYcTVL
         eg2A==
X-Forwarded-Encrypted: i=1; AL+hErGSv+wXugyO1E2YSvRbyeZCscRgfVOSn+/QVQYNNIymaCuRHhEJNRBpVE06AJenCCqChWK2mtceUOQVwAs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHL5q4U4QsLBy5wY/t8aNX8ZfFOt0QDaNlwJukQ44eZLQ41nF6k
	CoXrXo3A+B/fTSW1TB7vyLYE+oiZ5YSVqhkeYD1Oe05fqU2Xhm4slRtd
X-Gm-Gg: AZFdTZeTenw/PXWc8FJrmQg3tw92GYZMks2QVvWsiiUUfO8NZxHsnLgBsvHOVqd218A
	sqJ9Fs5BHO78A60rnNiOWPZaJ7x5eHE81gd/PVAtQlBFEveDfQBKDJ/Hhmnu/CZ9dA0ev7ujLvQ
	LQ56w1fUFBWVHn+D5Mde3kfdLQKjFB5wuDkAOZ4myoOeIIwrrqJQJFUJX7HLPdERoVqfMfCEHGz
	AHIXhazJxR6L6xznBWRU5S6cv1EQQuIOqKQOakgAUZY3XgT5SmqxhSTL0lU34Sz4/m5iDzJkVmE
	zLng3nuon4cakerr+4wlZyxAOitYReF0XKbGMh+MgCmizVN4oAcN5zch8p+V/4cRXkL7VJ1NGuP
	y0Fusw6lUHbrtyPAisvgZ8qgOOGlo+j6DBxtrVBsD9puwr5jyUHy6Y1bCbSpbxcKRs884XRrPD5
	zV82Q6YubtkAzNu2otIyScCzm2inDApaSTBKyCzYLcMVPcS1OiTXzx+QRD9fg71DIBqV9d0DoBr
	qqpYzYvWc7vM8/pkG371LYZeX0trWZcY7t3w/CRpDgwkebvzbPmBPyiM0I8axIxjKr9/bSPnhBg
	XzSJzteg6ASwdDket51dySVmUe7ZH1bl5w4o/m9YP9GAEUgCwllLcnCPgQGhLDoAUC+YGpgmT8h
	/mz89K1ikusCh4HwmPBICxWd6uKjk+xpoAdC3Xoepm6HaHFy7vJ7CO3yzjXqv973/ImisyyfNUl
	goIB+gh7iZ8p7KXxLx0dgC+yNWHCVR0mFnC70a+0L5Y1H2ghnhgKA/4WXsGfMTexB1qy4DnjQZb
	+o=
X-Received: by 2002:a05:6820:1344:b0:725:34f5:39b8 with SMTP id 006d021491bc7-72d10cccce0mr2401316eaf.69.1797720892918;
        Sat, 19 Dec 2026 14:54:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe76sm3278501a34.3.2026.12.19.14.54.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:54:52 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:54:43 -0700
Subject: [PATCH v8 3/6] nvmem: distinguish layout cells from provider cells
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
Message-Id: <20261219-submit-nvmem-provider-lifetime-v1-v8-3-fefead5f6833@gmail.com>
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

Layouts and providers currently add cells through the same interface.
Record the owner when a layout adds a cell so removing that layout can
leave independently registered provider cells intact.

Add layout-specific registration helpers and convert all layout drivers.
The fixed-layout driver was the only user of nvmem_add_cells_from_dt()
outside the core, so remove that exported wrapper. Keep the shared
U-Boot environment parser usable by both its layout driver and the
legacy provider, recording layout ownership only for the layout caller.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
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
index 1f093c5815a8..4b2eaf6aea50 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -30,6 +30,7 @@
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

