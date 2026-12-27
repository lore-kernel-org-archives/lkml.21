Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383122;
	b=owi412cmKVLhmLt48QlHl+V4amoxDk4d8hC+ca5S+nhqMt3360dU9g6NBF2TDfVIkZbO
	 mzC6zOwng2xWsd/iIqYuvJ/liKJE8rwhyiw6xU8g6LT14D/1koqwDoklveeoTZgaA+DrC
	 25P1vFlCkYdEeEjHjzUAcm6InqDcpRJ3P32Mh91Z/UyIrmO36xrK6DAxlC1XZ40kwI6ko
	 eu5qbWwdmo9opSMf2GY314djnEg32ABhxmjIwFpMGtpp9qvzQ5ccIU4q3Djsslv0iUlfU
	 U7zZvyNEEZaO07eE0uLXvRsA23zhXcHL1eTcNh61EJ1hEvXPkoT0FK7GHh5VpjoCP/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IEw4dbgoCApwoPssvVICYMvsedowJftJhEk2Rv5wj2E=;
	b=rDpI2pr1tQw+EicxDJe9efM1y312QLPo3artma4eMgZqNMSKnC/dXKBxiv/0y38d8kEv
	 uahIeHkhcPSoMiRGUhPvw+Q0Ss43M7/eS5NBZE3ZXt4KJah8qgzbtNdcoYpA23p7W2i5A
	 lbM4GAJ+DW2Te8Pa2MNG9V51xW/QPSKJ6g+ABuukEO0RCs5y6Cuqqn0PPBN3WGu3EDqWr
	 pKguCHmar35otuQxMLTe5+z/hI5+J4z7Yat2NtRdvziHqIn0Fs241j84A+cRRQKL4S87t
	 hD2HsJSbKfOcdahy5rpSx1M1B1Nt19kcriC+zSUJh1tff8UsZfIJ2QMAGO1nbP/faQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WAzpRd2B;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 301B1606A683
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 301B1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WAzpRd2B
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9247e3ea98cso42120446d6.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:52:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383120; x=1798987920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IEw4dbgoCApwoPssvVICYMvsedowJftJhEk2Rv5wj2E=;
        b=WAzpRd2Bewn/yUGtOSOXYUiTfN5z1O5FoQeVzGgtej2Kpi/JGbS10nVpGXi1PiirTX
         wPOJc2ERP31PzhP7bdMc9bFFU+IVzMjrgbKOQtIYnrb85q1jTI5nPwW+3b460Gt8LqRV
         tU37MLw6SOtGK1gpH6uxjHTYuza4gOMxmQklMXfhr0Yvka5V+lI9AQ2KHtajc5AEIJs3
         TLjkMHzyL00k7m5e8DfU/dYqyTD68byXcHAF0yPFwStUhGbPof8i5j1KpB1XVLB67jaE
         YUhm9KhrckqcUW62VF4WvepNU3jDMZ+R3OsdGwcDBFCBofq7XWLGWeJKFvI3vmQL6ulE
         Ci8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383120; x=1798987920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IEw4dbgoCApwoPssvVICYMvsedowJftJhEk2Rv5wj2E=;
        b=e6l/hxPpawHRQHF5Lnf92vA7sC5xEa+MMDVUXGjdeY5hvw40Q92KkpcBhf84wnMxPj
         VpIQBMMmJeIJQeoJHoAWIqgu1h69VWoH1vzQwnjjrQ76IZsfpgJN8x91zUcKsBZyYcHX
         MScJ2Xx2uKzRCyt3beAnzZoB4oJbArkNxf7j/QRjrGJknFYPhA+t5Mr/y+6KP43FvnEq
         9xIlnuRCTtXHoUQQX1oolx2FGklp4txo97+ouX5CS+ppifx820EQwM/PVUBpIa/5K/JP
         aives9DUSjK+ZuXiESTMtZYOiLR+YkEh6X8nL22mllPFSh4+cUi6fgn4oPwAdBo9jNO+
         C1BQ==
X-Forwarded-Encrypted: i=1; AL+hErFiJ7frNCniZu7kOzv5Ms/t+h0XlVply1uzu/ak7VB1XpDe1LNFRSfT7lilFC6qI7F7ek9uklUzhZYAVYg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGooz8baXmI8WIdMBfm4J91/g1qKLqceRDpOZRjRYIzW/Rcatpb
	vV/Jm6KZYFALIBfzFfUg9zTtlAmZ0pc3w0sLiMW3V/l8COJAX/d4kVeS
X-Gm-Gg: AZFdTZetpuy4WQjhI18gzlrBrgicvm5m3lJV2GkMw87CsDAO1Xb21NVL+jUZjslYspV
	v3PRDsZ/s/e7hRkKaLXGECFpTgP2p25Hk9/dMZEiGZ8p5otjVAJUME9yrIeCqVcwW6t0yXCqe/K
	PuTnkPfkuZiKdqz7Pv1JfuCP+YNEqe/zvFEcxxXLXHTdMp8IFNr8YRPCZ+LEJKQLLvwk5PKrjZs
	lOKfQyGkCOIqiN/oqNYUMGztw8YbHxhCWHnud3NTPh6Wp006FEraPD7JU8+u7HS9IZ5edztmX3N
	mJNfQjLwECnZRGAD1FMo/5UeWyqaGDvd91h0/XpXxUgDU7+eohHWb5KLPxep9EM6vURfJXIJSBK
	LCfQvDSrQvLcJRQEXr07HB4cjFDKPB7Nk5X6QuqvSY9JL5b55vw68O+SmPS+OTxVvzFOTQxVnsl
	t3wtSZ8LN9xKq5oGqeZNUP0Lr2WrYbzQmsCx+lSsv+2ytJipehEv6OBg9sOAOvR/x3SwWjLzeJd
	eOhnyRZcgzbHNpfLEyyeSolBWEQqDLg+7NHS+Zz/5B+lSwUOjhbvnt28v1C/CFLcMeL/f+Xk+/P
	tvGDs1v4JvSJWp2KnIYWnsk6Jbi/obLxspehK9dXqZi6B8HLevtYRdj88OCLWZ37KfQDHl2jXTn
	aviFiCSETvuwbnaVq73Y3qqAQdmcPq0xG7wvggajvBq1aoTkyJKc=
X-Received: by 2002:ad4:5dcb:0:b0:926:5ae5:6828 with SMTP id 6a1803df08f44-9265ae56987mr185291456d6.10.1798383120236;
        Sun, 27 Dec 2026 06:52:00 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247ca269d3sm199071306d6.19.2026.12.27.06.51.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:51:59 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [PATCH 3/6] of: Fix refcount underflow in __of_detach_node_sysfs()
Date: Sun, 27 Dec 2026 09:51:52 -0500
Message-ID: <20261227145155.70808-4-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261227145155.70808-1-zhangfeionline@gmail.com>
References: <20261227145155.70808-1-zhangfeionline@gmail.com>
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

__of_attach_node_sysfs() takes a reference on the node for its
directory in sysfs, and __of_detach_node_sysfs() drops it. But
__of_attach_node_sysfs() returns without the reference when safe_name()
or kobject_add() fail, and __of_attach_node() ignores that.
__of_detach_node_sysfs() then drops a reference that was never taken,
and the node is freed under its owner:

  BUG: KASAN: slab-use-after-free in of_find_property+0x13c/0x160
  Read of size 8 at addr ffff0000cb626a58 by task python3/371
  Call trace:
   of_find_property+0x13c/0x160
   of_reconfig_get_state_change+0x60/0x298
   of_platform_notify+0x84/0x2fc
   notifier_call_chain+0x100/0x3a0
   blocking_notifier_call_chain+0x68/0x9c
   of_detach_node+0xc4/0x108

  Freed by task 371:
   kfree+0x1ec/0x580
   of_node_release+0x1cc/0x440
   kobject_put+0x140/0x240
   of_node_put+0x1c/0x2c
   __of_detach_node_sysfs+0x100/0x15c
   __of_detach_node+0x164/0x214
   of_detach_node+0xa8/0x108

This was seen on arm64 with failslab failing the allocation in
safe_name() when a node is attached with of_attach_node(), and
detaching the node afterwards.

Only drop the reference of a node that is in sysfs.

Fixes: 5b2c2f5a0ea3 ("of: overlay: add missing of_node_get() in __of_attach_node_sysfs")
Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
 drivers/of/kobj.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/of/kobj.c b/drivers/of/kobj.c
index a7386ddd3..8ffa0c61a 100644
--- a/drivers/of/kobj.c
+++ b/drivers/of/kobj.c
@@ -170,7 +170,6 @@ void __of_detach_node_sysfs(struct device_node *np)
 		for_each_property_of_node(np, pp)
 			__of_sysfs_remove_bin_file(np, pp);
 		kobject_del(&np->kobj);
+		of_node_put(np);
 	}
-
-	of_node_put(np);
 }
-- 
2.47.3

