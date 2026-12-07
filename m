Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671276;
	b=RT3z4ckVHRaE2ps/w+YTVtjvQakCktq0pHil0deBQV9sF+/7jVaYwsP5Xq4oufj84H4L
	 KULndyGEKW2CyYIINwk/4NyoO/zHhL62qfY3mu+yO05vNjVqkJRoc0vWZx+D2AoIRDi38
	 H/GbsKOKXFkVaCe/tLFOAx6xz4JMtFDvwWfzZ6ngRzAky5mo4Kl4wKbqv/IvdiqVy9/8Z
	 3zJbIGy2ZErj++ObxKtUKQU7BXekmCsjMSpjMW9NnrGlzsUxwZuKidpLzv+lV1GkR4vkG
	 xFwGJAwZ/Cew0SRnFb0Zv941IQl3Efqf+WF6atVJNQD5lZ0N8o6lGUHraeQLIdbGx4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yq3V1E/SFwVpmnyvjpiehFUVU6hfx8qkR/Dyp7B6gK4=;
	b=DdQNn/1N5sHLjt6dBK/7PNkBv3t9uwvy2jq4Xz/VwTAmxM74xD4t3LFkFhjccjJuG5at
	 8lF3ghGBZQD1O+KEWmbKKoW5X/kdfYm+OsY/JOn/UgUFnGKYUv11PxEsmvlbA4I3o70rV
	 D6REr2108WyEJkDmOLkXxBAD00kN6CS6+J9EmaxgAlXgXEJfzgYVILfsqn0IwrGO9MEg6
	 YkhGmtFB7ME1fvnpErHIMO/zqT+44oHi9az7f5LBBUrOxRP9BDl9Sodeq8bgXqxxikrrQ
	 m3rUmfeNIzwgV9GuWfvtNrEtVbcP/U0wq/Y21FZouUFVpQIsh+PPknNHOFeBgIRq2Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aSkF+DOu;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D9C4606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D9C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aSkF+DOu
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so26537205e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:21:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796671274; x=1797276074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yq3V1E/SFwVpmnyvjpiehFUVU6hfx8qkR/Dyp7B6gK4=;
        b=aSkF+DOu2cq+sCXu5aNFBCIgASP9cFtJ7bQ8iJRG9lclUWSt/SyP0H65nMWduAVd+P
         JknFnVB+NLypU5qG3TSlPj88eod2CMscEP3uRdjww5kYNN9k4jDMwTBz+TeQPplXpaSK
         A7T5YtuzyEOYnHeJT66XElEKsyrYI3V/EOor8LGaBY5bAc4xYCubZ5KvMqLY1ZFhv2RV
         HW3m+e8K3SIvdkm7n+06I7Kp3Avev49bxGQDoRnwUbzlfq1/RJzhydvKEmoy8VA96zEH
         bwoxpm9haOBej8XfuDun5fDrQ+u9udX52A1m4Hu5uE5vpMcxvHa0PbXhD+mHicjXj9f0
         fjWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671274; x=1797276074;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yq3V1E/SFwVpmnyvjpiehFUVU6hfx8qkR/Dyp7B6gK4=;
        b=u1E7UaNlWtGF+LULJYHRyTkwJ/Yj0wFfp+cS9xO9ZWkVmDnscXjYD1qC4Jc7SjacWF
         OqG0l7AoueJ99Au1vOhdzyUw92Q7bfYZkc1s1uLETJUJAftPG1X9SF7p2OSEoBlU69Cj
         Vcy2iHGqA/ZiZJv4OOqiojtK+8AsWcxtiaCl7F3ocHQQDaRrT9OGPUXsZJDlz7/j9o9Q
         4CIolZw0dnVgB595pt2l3gHw3Xu0HwcuVa3fYzHi5OdjSFPK8LdOXH4GfYaXWAJ819Fz
         pw6WTbxzGO+1VqOEVhX02tsXol+BjIDtiZol0M1c5yLkIbyh+KnAaWOxdZf8qj6iBf7o
         H8/Q==
X-Forwarded-Encrypted: i=1; AL+hErHo2EU/GvJ4fxnvjfOb7s3UyCBOSbTVliumYwBf7cy53jNkX0lT00yFgiKVh0yPMvUZIvaWy3XHSfeNeb8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iukkQ5v3wMLsyK2J0fEtvtp8zpjsZSOGiMwFLrhGSj60/0ubn
	zFO0QwcVz0QVIvaRIH5e5+ZKDUr5H+vDtnRP7WO6gYHmFmFrDpN6vxz2
X-Gm-Gg: AZFdTZek8g9WmftdMPrFjR1HPhfcnvpvDRUO0BxiJIzH+5nS0TJlkiLPUY+7mAvdxGT
	SIsQKxXhY+2yRs96gZAS6MARd0UMcjOr5lJZ4LdnwKb1Rj1yQFjh9bEtF0+TgBGBcoXjJbmLFdL
	IREAk7MEMAvVHHQe/DvDzZtA18uDwX+OACK0I5IFe07j9Z5oYdo7PC15hHMH7oh1VTc4JGgnTds
	qOQuLavNskPyJJGM1cZtor/GDC0csZ+z3cvNUXM1y6lbstsnRtqnhwm3AMk/ih/E9pWviw/68Qr
	VojS9K47wDoKWMidBpXR3stmUy8H3tWu3GUNOtnx9RE3oWcQ3FUzycmF8PJQqjuQyh2pCDCHz9V
	ymiGn2P2bbImLh8HixoTL09UNr4ldEwEeomAiOrXs1hZt2GS6P80R43yhCDrV6lVUXn2hK3+nKa
	6LRWqnABy25/tmgHG9vHjWXKueX7FZxAgCR9geV+MA0KdB2YDTTkybAOF4WN7CoDQ3qY8lPgJNu
	6CY9C44vEAY3VqkcFOy2v4vrCBhgkvMmITw626vkCdiNqcAQLWTqWVV5j2loTBlSN5clhQws8bF
	+zfZJ45grscEE0um51lwQGo/8H+l0JSxMeRVMHde4eNap3TOth0OUA==
X-Received: by 2002:a05:600c:859a:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bc05e3b5b8mr19067805e9.33.1796671273880;
        Mon, 07 Dec 2026 11:21:13 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm27182850f8f.53.2026.12.07.11.21.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:21:13 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: tsbogend@alpha.franken.de
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	miquel.raynal@bootlin.com,
	linux-mtd@lists.infradead.org,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH v6 1/2] MIPS: Octeon: flash: allocate the map per device
Date: Mon,  7 Dec 2026 19:21:11 +0000
Message-ID: <20261207192112.1839696-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

octeon_flash_probe() fills in one static map_info for every "cfi-flash"
node it binds to, so a second chip select overwrites the phys, virt,
size and bank width of the first while that MTD device still uses the
map. A probe whose do_map_probe() finds no chip also keeps its
ioremap() mapping and still returns success.

Allocate the map with devm_kzalloc(), map it with devm_ioremap() and
fail the probe when no chip is found or the partitions cannot be
registered, so the mapping goes away with the device. mymtd was never
read; drop it.

The driver has no remove(), and the mapping is now device-managed: a
sysfs unbind would unmap the flash while its MTD device stays
registered. Set suppress_bind_attrs to rule that out.

Fixes: 7f481716bc90 ("MIPS: OCTEON: Use device tree to probe for flash chips.")
Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
v6: no change. Sent on its own for mips-next: Miquel took v5 1/4
    and 2/4 into mtd/next (916a23c3ce2d, 4e5457fcbc14).
    v5: https://lore.kernel.org/all/20261126085906.814373-1-orgads@gmail.com/
v5: add the Fixes tag (sashiko); join the split pr_notice() string.
v4: new. sashiko flagged the shared static flash_map against v2 and
    v3 of the next patch; v3 left it as it is in mainline, this fixes
    it first.


 arch/mips/cavium-octeon/flash_setup.c | 51 ++++++++++++++++-----------
 1 file changed, 31 insertions(+), 20 deletions(-)

diff --git a/arch/mips/cavium-octeon/flash_setup.c b/arch/mips/cavium-octeon/flash_setup.c
index 66d173b57..d69249acf 100644
--- a/arch/mips/cavium-octeon/flash_setup.c
+++ b/arch/mips/cavium-octeon/flash_setup.c
@@ -18,8 +18,6 @@
 
 #include <asm/octeon/octeon.h>
 
-static struct map_info flash_map;
-static struct mtd_info *mymtd;
 static const char *part_probe_types[] = {
 	"cmdlinepart",
 #if IS_ENABLED(CONFIG_MTD_REDBOOT_PARTS)
@@ -71,6 +69,8 @@ static void octeon_flash_map_copy_to(struct map_info *map, unsigned long to,
 static int octeon_flash_probe(struct platform_device *pdev)
 {
 	union cvmx_mio_boot_reg_cfgx region_cfg;
+	struct map_info *map;
+	struct mtd_info *mtd;
 	u32 cs;
 	int r;
 	struct device_node *np = pdev->dev.of_node;
@@ -85,6 +85,9 @@ static int octeon_flash_probe(struct platform_device *pdev)
 	 */
 	region_cfg.u64 = cvmx_read_csr(CVMX_MIO_BOOT_REG_CFGX(cs));
 	if (region_cfg.s.en) {
+		map = devm_kzalloc(&pdev->dev, sizeof(*map), GFP_KERNEL);
+		if (!map)
+			return -ENOMEM;
 		/*
 		 * The bootloader always takes the flash and sets its
 		 * address so the entire flash fits below
@@ -94,26 +97,32 @@ static int octeon_flash_probe(struct platform_device *pdev)
 		 * access 4MB.
 		 */
 		/* Use this name so old part lines work */
-		flash_map.name = "phys_mapped_flash";
-		flash_map.phys = region_cfg.s.base << 16;
-		flash_map.size = 0x1fc00000 - flash_map.phys;
+		map->name = "phys_mapped_flash";
+		map->phys = region_cfg.s.base << 16;
+		map->size = 0x1fc00000 - map->phys;
 		/* 8-bit bus (0 + 1) or 16-bit bus (1 + 1) */
-		flash_map.bankwidth = region_cfg.s.width + 1;
-		flash_map.virt = ioremap(flash_map.phys, flash_map.size);
-		pr_notice("Bootbus flash: Setting flash for %luMB flash at "
-			  "0x%08llx\n", flash_map.size >> 20, flash_map.phys);
-		WARN_ON(!map_bankwidth_supported(flash_map.bankwidth));
-		flash_map.read = octeon_flash_map_read;
-		flash_map.write = octeon_flash_map_write;
-		flash_map.copy_from = octeon_flash_map_copy_from;
-		flash_map.copy_to = octeon_flash_map_copy_to;
-		mymtd = do_map_probe("cfi_probe", &flash_map);
-		if (mymtd) {
-			mymtd->owner = THIS_MODULE;
-			mtd_device_parse_register(mymtd, part_probe_types,
-						  NULL, NULL, 0);
-		} else {
+		map->bankwidth = region_cfg.s.width + 1;
+		map->virt = devm_ioremap(&pdev->dev, map->phys, map->size);
+		if (!map->virt)
+			return -ENOMEM;
+		pr_notice("Bootbus flash: Setting flash for %luMB flash at 0x%08llx\n",
+			  map->size >> 20, map->phys);
+		WARN_ON(!map_bankwidth_supported(map->bankwidth));
+		map->read = octeon_flash_map_read;
+		map->write = octeon_flash_map_write;
+		map->copy_from = octeon_flash_map_copy_from;
+		map->copy_to = octeon_flash_map_copy_to;
+		mtd = do_map_probe("cfi_probe", map);
+		if (!mtd) {
 			pr_err("Failed to register MTD device for flash\n");
+			return -ENXIO;
+		}
+		mtd->owner = THIS_MODULE;
+		r = mtd_device_parse_register(mtd, part_probe_types,
+					      NULL, NULL, 0);
+		if (r) {
+			map_destroy(mtd);
+			return r;
 		}
 	}
 	return 0;
@@ -131,6 +140,8 @@ static struct platform_driver of_flash_driver = {
 	.driver = {
 		.name = "octeon-of-flash",
 		.of_match_table = of_flash_match,
+		/* No remove(): the map and the MTD device stay registered */
+		.suppress_bind_attrs = true,
 	},
 	.probe		= octeon_flash_probe,
 };
-- 
2.53.0

