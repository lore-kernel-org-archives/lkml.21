Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631087;
	b=JZVruYRtmhJiDN8CkDx4Qqc5LuPsTssyyeF6K4/BaVf/PrbZcEfWGKYuXla0LiLQDimx
	 wL3gV4vLC1LhfY5joYw6yMFEUCnEB/0yvB8VtDj/2ywi9Ht3KonAEOIdWlhJ+Ugsh6CeW
	 5lP9mFuEQ787ARxb2Ztr3ri9irEbAqayMBkbEO4DcY5Hb1l5ixin10IVbnZyPvGbCNkBQ
	 IVptizhlWs4JoDRjxQMDgsHZ87cdBC1vfUfavdGkfHhOzMO0orkUw7K0u6hV8lalmvLua
	 sDjp0Ue4oGIGbZ5R5Qanbth7JF2oRTiNE12ozOYR06WnDlqr0qZSy8GGQp3XglM31pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C3r2CqGtR5Q6rmllWJkAKPi11hNgggwlwETMKmSllVE=;
	b=YbMagmXEd0UBd1GipraF+ATdPCSVZZuoelM9Kit2Sw4kal/LEqLcw9g+bSiZFckOrFKe
	 mBbLI4mDn57l5/iGlRPyTpMM4wajghzQPziv4e9ln82QGkrkiQeAX7Z+j09vQ29Es/uH4
	 wfNFFT/7ScWI/Q8nDz77lLunNnuZ5j0MR3shUeUeeBApL5wZ0G7brv7nuZ4woRk6vXXz/
	 MSwAQG3ygk8xaMInBS9RLXWeKmgE2+rlAvoX3g4QJ7IIXAflkH3Bt0cq5yG/k27EwFtFw
	 w30iO2e6l1Oj5IZIaZHk1sy5YK328ssUw37u+LSNZdc2SpRWKDprotj1XJRiGZwVQRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1HAvYcL;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F70B606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F70B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1HAvYcL
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-49412eb1474so1612656f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 00:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796631085; x=1797235885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C3r2CqGtR5Q6rmllWJkAKPi11hNgggwlwETMKmSllVE=;
        b=X1HAvYcL8AKyR0xlgS4MS7f6sjTijTqh9r3smyd+GGBYejZZeYr5+Pfukq538pRtl/
         zIH8BPFftNayuio4gThGk1dcLSjIjK/oRzI5Pt7SQDW/UwDsxE/NfVlifzXDdm90ZgJX
         OuiPUyVZCCGU94JMGJrP9U50TdFJt9epsK/NLBBLeMjfupbL231nhpweTX7ORyRmnScf
         UeoCXERRD3Ue2Pg9eFn4dAyBlcMufar7Fd500I/zms8+hpFOtQYmnL8YPFlPkb6LXlxO
         QNqNp4+S4A4GaTzKpMTnV1WVb5Uh7WHwJ96yhjIVwk+PP+NJFTF1Y+FRFZCumZqS0huY
         /JDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796631085; x=1797235885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C3r2CqGtR5Q6rmllWJkAKPi11hNgggwlwETMKmSllVE=;
        b=gCNqk0t4KQg1LkKe4RlVGIoP4zRU3bUZYQmRc1vP4/fzVNPO31JwD3t5fOwk61yMi5
         iE94FYNzJHnELgKI/5VdGU1COKQBPkt9B7hmSmvoHEigvpobq6qsyyPaiYt7SGrtMVT9
         b6Klf0L/DwwNv4Dbl1Dq9LrCkf4ElEhZvwXzVMfa/Zgmpop1u3GrTlQcrZEbWUrhs7Di
         BJCY3FFuQ8rfMZQ1Br5xE/Do/v9UtlB/SlBdUnGOYcho+mUO4YWxHzsqqtJ7jLsCdIKT
         sPT4xPGFj/zH158Xjx/J4yIWHf03z9rJRwPRWhZ8q3XPOF0QGMKbLVMNn9juh83jleF4
         jyqQ==
X-Forwarded-Encrypted: i=1; AL+hErFbwJaSunS6/eOP711eQEd2tOuNbWNIMFSp2VBQUH8+35S0tDn7Gt1w5fo8V0gDiGcZ/OsQ4ql9yDZT1Hk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO9E9WIRgQDttUEQwkDF+3owJaKcyc/8g1uGASbNC7rxoVkcC5
	Q2klGWYjkXM9tH0yZzibGS4abCHp4HMC+2HA09gI0II0nbb/zLIQMjmk
X-Gm-Gg: AZFdTZfAegUPWZljZzSe5EoluY4ZQUfCMczGVGh8nizIfvCel2va02fcEajDt1fVzYp
	rgiQzQmCqSgy6icz7XeCkmA00utiO6MatDNfRuxmKWZFNaWLjL+ncxXDz1rxTXTJ/kn2unU88Gv
	3jg1ym+ZaSYpb6x1M9GC3Vx1GyHVz4DaFRrZBeUhDjRYgX7MfxLY7bYpMBbTTGKksndOH+qqHLx
	vwTbIZQfCnwhObj1rkH+UlKDBsMaPxFrhp5+DjZbtm/itddRGfLakPYJRb3jvoK7/cEaPvQQoWi
	X8HTlYgfQCyZQf1pGhz+V4PKOMDaFGb0BJ2g/UhrkBF0baQo8kbdxMJpHWGOsh9fJ9uJae4gvk7
	sxTK2RAV1nw6qfvplifzkMHjg8688WSkLj06aidnS+DLlMi4rUZqC9raq30mybENOyOR2wNIowz
	kawsVBpK0RXD9ZwU50OaDL4pyc1sHxnazWa9hq6h8d9kjQW/wS3d9aPYMeKm2IQ3+KX+hQYtXYZ
	smSTOcHIf5WiFlchLJ5S2VlNPLinLwFFgI6SCjximFL0JhYZTTjgWx0R2RvyG/a2chKIJB+QL/9
	q/tIZtMdgAql9Jej0Bur54bGPbNlyztXBJpC0R2PVtrbvRckvRRCbXn7l3Nl/ZQLE2ieC0z465A
	=
X-Received: by 2002:a05:6000:2f87:b0:4a7:ed95:7ca2 with SMTP id ffacd0b85a97d-4d1ecb04467mr19380887f8f.52.1796631084863;
        Mon, 07 Dec 2026 00:11:24 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e021sm21962730f8f.50.2026.12.07.00.11.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:11:24 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	lkp@intel.com,
	oe-kbuild-all@lists.linux.dev,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH] mtd: cfi_cmdset_0002: cast away __iomem in cfi_amdstd_point()
Date: Mon,  7 Dec 2026 08:11:22 +0000
Message-ID: <20261207081122.1626801-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205041615.AeQIjiTP-lkp@intel.com>
References: <20261205041615.AeQIjiTP-lkp@intel.com>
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

cfi_amdstd_point() hands the mapping to its caller as a plain pointer,
and sparse complains that map->virt is __iomem:

  cfi_cmdset_0002.c:1290:15: sparse: incorrect type in assignment
  (different address spaces)
     expected void *
     got void [noderef] __iomem *

point() is only offered for maps that are linear and read through the
simple accessors, so the mapping can be read as memory. Say so with a
__force cast.

Fixes: 4e5457fcbc14 ("mtd: cfi_cmdset_0002: implement point() for simple linear maps")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261205041615.AeQIjiTP-lkp@intel.com/
Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
The commit is in mtd/next only, so squashing this into it is fine too.

cfi_cmdset_0001.c, map_ram.c and map_rom.c assign map->virt in point()
the same way and draw the same warning. They are not touched here.

 drivers/mtd/chips/cfi_cmdset_0002.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/chips/cfi_cmdset_0002.c b/drivers/mtd/chips/cfi_cmdset_0002.c
index 5b5a7811e457..8f39fafaffdd 100644
--- a/drivers/mtd/chips/cfi_cmdset_0002.c
+++ b/drivers/mtd/chips/cfi_cmdset_0002.c
@@ -1287,7 +1287,7 @@ static int cfi_amdstd_point(struct mtd_info *mtd, loff_t from, size_t len,
 	chipnum = (from >> cfi->chipshift);
 	ofs = from - (chipnum << cfi->chipshift);
 
-	*virt = map->virt + cfi->chips[chipnum].start + ofs;
+	*virt = (void __force *)map->virt + cfi->chips[chipnum].start + ofs;
 	if (phys)
 		*phys = map->phys + cfi->chips[chipnum].start + ofs;
 
-- 
2.53.0

