Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671278;
	b=wGbS7ESO6eJjFy4eRaFnjTqmERoEnZuIihK6vlIP/0J4F0a5hIEI9SVvsJ9q9BiP2jPC
	 2cwWDuXlVdwO90UeF2dXzahWKeHYRSm83c2wGyJ88ZKW9ScaOmgjElWf41OBq0CItfpL5
	 nYI/KhGLNFtl4Jb22myY1yNwRjm69vj7RAg1RzoNA3p+eeH5X2wHKRsRbA6snI3m4eF/o
	 5JcQQlnxlIzRGGHGuQv+hVjh9whGrY8cNWVEYkXe+VirzxeboV1KOSCpaqGTj39xQ5YRS
	 KPkt9Vp/uFgv2/M+2Oh4b33F03EMrtO3gzmS0sx0HMi4XQbBAQbNcNrkoUbdRGF01Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U3/GL4sXhnuWCWEKArJSvuqt8ewBCkt7x9lLuTwr/Dg=;
	b=3NFjnnPevWIgOM83VNriK+uge9iDxtaB2efm5mFQNmDD2vzaLmb+oUm0o1YuQVn4RrUP
	 GC6FNHpGL4h5oxROQs/v/tXjBwv7hK50wD+2AvQGpm1sy/7no6yxjDXx7y0EIRlakbBYf
	 pRPpBsotega0lklL8KFEhI3kgpoQpryLLjh5M7IAaDlzGvFXhIrlln3ND3Op3aifGlY1S
	 96mvX5PtKO8OUp3+jb58MtvyoOcQ2PNcYjpU7MnrVmdf1gHHhDpHLdpLjH58qBw/zR5bI
	 1VMCd6qFPnNbHVUniBr/0cBIRrfNmH5iIxtNN2DvYSksbG8sDibzMomgDZDDrJEvY4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F1qjKsok;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4DB1606A68E
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4DB1606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F1qjKsok
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4aa5833c263so2756116f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:21:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796671276; x=1797276076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U3/GL4sXhnuWCWEKArJSvuqt8ewBCkt7x9lLuTwr/Dg=;
        b=F1qjKsokUGpH8GXE53ioSkKyDbOdXUs7T/WZ5fy7Z8CLg4/tpz8eAHm8oOs0HjPw6f
         sKtfQhCZlq6KbWz3Xijwzrw7diLtNvM49alqd4eSdxdktW2JLsVJ/IqREqnIKY8f1JFY
         /zuv88s6FPjGUGn4+i9TX3jka3gPj+d038X0sOLPuH/KkKTeiwIfTWcaRzDbsCDQeAEd
         Ye7q8qRAz+6YjueVSFgei6C0qgN7qlgT9BYjcNJ0IU0b063i89QC6R966aqxpQquj5ev
         yXu4fyD/8+uenYT6YX79jD8PeCUqF1jaJDotGcHiVMfQKRMwOEUkN3LEMGZtJDop8MmO
         7T+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671276; x=1797276076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U3/GL4sXhnuWCWEKArJSvuqt8ewBCkt7x9lLuTwr/Dg=;
        b=EOSVnNG1c+tWOPLr76Nsl2IHQSdzrQCpVZ4jfAbLGBQE5LOYHWbrMn7aLqg7pJt0Hc
         4TbAR+okaBCDfe+YM30eShadG93LIp1gAkJF9BjGUHGED1duYlIx/JN96K31AD3SecMO
         a/Ss+IUVTJjWHWEjvBmzdRf4qTP1FMQBrLa1odsLQOzMHYX/vYuIYk2CWpwhbKC1koGn
         2GBsiu4EEf4jvXFWWdKxa0qEP94L+39JKx2cRp0nOX428csNxbmvWCSWCs1KV+/pKgAu
         85dj58JBSBhA0mqnnrixFe7Tczf3BtBEIM9+rp7/4YVSdlzbGbs9cQDaCUodDwLwOspx
         qTDw==
X-Forwarded-Encrypted: i=1; AL+hErE/1ylf4kxjXm/Sp1Fjp6xlFmCwtoOS4Sgdnlni36s+42HeaimCChtojbUEye9/lZn2/GmIGowHcpmxqyU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEs6n40YZLFOirhxrsGsRkcU1fpB+ckJ2vsAa2snz/6WxwQJEcc
	7kWMoNxg2RNkpG2Z/JVL/jmnN7y/p0777My6MFmFg47AnzaMFp38WWYBReHjtAb34BE=
X-Gm-Gg: AZFdTZd9h8ZKgGTwduqT3kpyoT15yyJ/L/LLoQxQXcF8WkXFJSVd/eLCiRH31PPrGds
	hsBtPqVUE2omzDGbbEZCf0fQ/UuS078a+35alNaOLZZrwz5p0bcfy81ZXd+66rXWDpRq5XkTFJA
	IF6+nwh1037ZJ2LOOirWLewZ28o8YSeRtsgSp2kfRGYSW4Iza7v0y+/Wx4z6/DcEVQhBWMI8g/X
	5mOSC13igTEtUWqnWmtq1wgx7YU+AnkOuqcffINhGS1cZg6CLhIoWv/JqoJeHhvwL9nJSRP+z+i
	o/RskIt+yBkS5AZGfH8PToVvbp2gmmoKENSeRCyidFvQY72ZbYgqiSMcXvSRErG/WFhF2PXkvOz
	4dkIy15XC6iSKeRCjxO3S9Q9IRuzfKczVJwWfUEv4464T02QORs44EfGUig4d1cBEEIMv4d/J3J
	x/vJXsujMzuWevIwCcszdEKQnR47oejw7g52CbnrqC7sfhQ7eDvN9pTCUUdsvO6JI3y6P8GKdv6
	GVN7QHTp34UpBt7G6oClfrhNXhOVfYx/40JHrs+J0mkWVdc54Wq58w8KW9L0YL7GQQfZ9lkAnxv
	pdcn8uiyq2KR1cCgW/ayq1k4sbXFYA6ACSqOZbq0SIGz6XelS/3jvg==
X-Received: by 2002:adf:e008:0:20b0:48d:ee35:b3fe with SMTP id ffacd0b85a97d-4d1e291e0e9mr16905872f8f.8.1796671275784;
        Mon, 07 Dec 2026 11:21:15 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm27182850f8f.53.2026.12.07.11.21.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:21:15 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: tsbogend@alpha.franken.de
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	miquel.raynal@bootlin.com,
	linux-mtd@lists.infradead.org,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH v6 2/2] MIPS: Octeon: flash: use the simple map accessors without a shared eMMC
Date: Mon,  7 Dec 2026 19:21:12 +0000
Message-ID: <20261207192112.1839696-2-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207192112.1839696-1-orgads@gmail.com>
References: <20261207192112.1839696-1-orgads@gmail.com>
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

CAVIUM_OCTEON_SOC selects MTD_COMPLEX_MAPPINGS, and since
commit 8c1e6b14e27d ("MIPS: OCTEON: Protect accesses to bootbus flash
with octeon_bootbus_sem.") the flash map accessors take the semaphore
around every access; that commit gives no reason beyond "Without this,
we get bus errors." The semaphore's only other user is the eMMC host
of the older parts ("cavium,octeon-6130-mmc" in
drivers/mmc/host/cavium-octeon.c), which shares the boot bus; the CIU3
parts serialize their eMMC with a lock of their own.

On boards without that host the semaphore guards nothing, but the
custom accessors make the map non-simple, so MTD will not let jffs2
point at it and its mount copies every used eraseblock. Use
simple_map_init() there. The test is for the node, not the driver, so
a disabled mmc node keeps the semaphore.

simple_map_init() BUG()s on an unsupported bank width; the old code
warned and then hit the BUG() in the inline map accessors on the first
probe command. Check the width before mapping anything and fail the
probe instead.

On an Octeon CN6635 board (no eMMC) with a 100 MB jffs2 partition on
an 8-bit NOR the mount drops from 15-30 s to under 1 s together with
point() support in cfi_cmdset_0002.

A little-endian kernel keeps the semaphore accessors: the boot bus
there needs the address swizzle of the I/O accessors, and a pointed
address would be read with plain loads.

With the simple accessors the map also sets map->cached to its
mapping, uncached XKPHYS, which plain loads may read: cfi_cmdset_0002
points only through map->cached. mtd_read() then copies with memcpy()
instead of the generic memcpy_fromio() loop; jffs2 already reads the
flash with plain loads through point().

Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
v6: set map->cached, which cfi_cmdset_0002 requires for point()
    with this mtd fix (sashiko):
    https://lore.kernel.org/all/20261207192032.1839464-1-orgads@gmail.com/
    Works on mtd/next with or without that fix.
v5: keep the old accessors on little-endian kernels (sashiko);
    quote the reason 8c1e6b14e27d gives, and drop a duplicated
    bank width comment.
v4: rebased onto v7.4-rc1; the Assisted-by tag is dropped (an LLM
    helped write this series).
    On top of the new 3/4: simple_map_init() gets the per-device
    map, and the bank width check runs before the allocation.
v3: Assisted-by in the documented form.
v2: check the bank width before ioremap() and drop the added
    iounmap() calls: flash_map was one static instance, so they could
    unmap a mapping that an earlier probe registered (sashiko).


 arch/mips/cavium-octeon/flash_setup.c | 44 ++++++++++++++++++++++++---
 1 file changed, 39 insertions(+), 5 deletions(-)

diff --git a/arch/mips/cavium-octeon/flash_setup.c b/arch/mips/cavium-octeon/flash_setup.c
index d69249a..058fbf5 100644
--- a/arch/mips/cavium-octeon/flash_setup.c
+++ b/arch/mips/cavium-octeon/flash_setup.c
@@ -61,6 +61,17 @@ static void octeon_flash_map_copy_to(struct map_info *map, unsigned long to,
 	up(&octeon_bootbus_sem);
 }
 
+static bool octeon_flash_bus_shared(void)
+{
+	struct device_node *np;
+	bool shared;
+
+	np = of_find_compatible_node(NULL, NULL, "cavium,octeon-6130-mmc");
+	shared = !!np;
+	of_node_put(np);
+	return shared;
+}
+
 /*
  * Module/ driver initialization.
  *
@@ -85,6 +96,11 @@ static int octeon_flash_probe(struct platform_device *pdev)
 	 */
 	region_cfg.u64 = cvmx_read_csr(CVMX_MIO_BOOT_REG_CFGX(cs));
 	if (region_cfg.s.en) {
+		if (!map_bankwidth_supported(region_cfg.s.width + 1)) {
+			pr_err("Unsupported flash bank width %d\n",
+			       region_cfg.s.width + 1);
+			return -EINVAL;
+		}
 		map = devm_kzalloc(&pdev->dev, sizeof(*map), GFP_KERNEL);
 		if (!map)
 			return -ENOMEM;
@@ -107,11 +123,29 @@ static int octeon_flash_probe(struct platform_device *pdev)
 			return -ENOMEM;
 		pr_notice("Bootbus flash: Setting flash for %luMB flash at 0x%08llx\n",
 			  map->size >> 20, map->phys);
-		WARN_ON(!map_bankwidth_supported(map->bankwidth));
-		map->read = octeon_flash_map_read;
-		map->write = octeon_flash_map_write;
-		map->copy_from = octeon_flash_map_copy_from;
-		map->copy_to = octeon_flash_map_copy_to;
+		/*
+		 * The boot bus semaphore only serializes the flash against
+		 * an eMMC host that shares the bus (the CIU3 parts have
+		 * their own). Without one, use the simple accessors: they
+		 * let MTD point at the flash, so jffs2 scans it in place.
+		 * Not on little-endian: the boot bus needs the address
+		 * swizzle of the I/O accessors, which a plain load through
+		 * a pointed address does not get.
+		 */
+		if (octeon_flash_bus_shared() ||
+		    IS_ENABLED(CONFIG_CPU_LITTLE_ENDIAN)) {
+			map->read = octeon_flash_map_read;
+			map->write = octeon_flash_map_write;
+			map->copy_from = octeon_flash_map_copy_from;
+			map->copy_to = octeon_flash_map_copy_to;
+		} else {
+			simple_map_init(map);
+			/*
+			 * The mapping is uncached XKPHYS, which plain loads
+			 * may read, so MTD may point into it.
+			 */
+			map->cached = (void __force *)map->virt;
+		}
 		mtd = do_map_probe("cfi_probe", map);
 		if (!mtd) {
 			pr_err("Failed to register MTD device for flash\n");
-- 
2.53.0

