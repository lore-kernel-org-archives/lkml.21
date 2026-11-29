Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795987366;
	b=BVatmkZZoBSPpBt3TakPSlKaGG2hwsN8O7ehNjWlh9nB6NL8xWAX8N5heQNzNhcpp8bt
	 QqwxplZQpUOFkNXu5ZVqMf7PT9ccPZqyMvLZhtfYLq0zd2Qfaevb5FdOlRf7dGc02GINu
	 /YHvuoflvLl3j7lTO9sRnBQMkExQz3cft5Dh0tirgUYcN2vcLRRUmm3phwHc07fAKDkR9
	 LvaLEH1ofxi123m6wbJTyh30qkxVTx03aPoPxmvVXkDmsu9n0bObcbThyB7SfCcMxCPJQ
	 0U7ZBZqSlpUvlDclEQuNPjazf4V2HkIhQco1Nt41IWa+WfecJ0pFbGGGWPUf7WvndoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XBOD70DkDsqjJCrdSA5y5tXHdBATNKntCu8omzPhsgo=;
	b=PxhkAjStT55k5Gwf45ep7Y1MxvTzNS2yeX5zrzhWqbYeVolGVIUFpQJGbmis4dfyXznL
	 AjuzKl61baaDWqJDCaswH4CyMC1Qe8z67us83E2K1c3eeqmBVI+AzHF2Ezg7sUTvmtQLv
	 NR92X7BoNNr0j3daRH6AKKFBOq+DW54aWs5V2d2D2OBeQPQ3jw6IN94Jnj2c960Q+O1c8
	 OwtdlEBJoA/cSJ2QYhGD0tzj8bAQLSEiqOdJbKiP5ofWC0ni3Q06kgW6JW4OJkZMlcRcq
	 76g8Aq+9Y3hLSsBvUuiMjWa1+xXfRgpKUyyFd8G7X7UwlZWTmUzlP8TGRv0JbWuEuUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xB9EEpZK;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E86A606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E86A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xB9EEpZK
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5127c7abd5so1492452366b.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:22:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795987364; x=1796592164; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XBOD70DkDsqjJCrdSA5y5tXHdBATNKntCu8omzPhsgo=;
        b=xB9EEpZKtF+tffAIgyCqe7fwkrLQz0WbWSZDlyAjbWzvYhbV0PbIzY4FZEG2VY1gro
         ale8rp/OJrcC5iwns2TJP3bWfz2Q2x8Xy9WGEZurLYd1Qf+UIvTtLvsd9JfT3qnO13k3
         YKgrFki2T+wC7gXdWtIycK66V3Q7fJmbaHCIApnCTLTpyRkGeQvPTN0gkWuNDN4eUriT
         GChCu9/zK2razQN5MKrr6fEZdEUFdHKEQY1ro/F4sgNUr2njCIwto5f+7Fkb2UOcyAc+
         PohritDbqljBJFSKyfQenYxOaMm9Cey9OY0krTPUvECXBDpxgkM7jOqSLLpTLDywQ5cm
         DewA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987364; x=1796592164;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XBOD70DkDsqjJCrdSA5y5tXHdBATNKntCu8omzPhsgo=;
        b=ojsIgwdHpN+XpmQV37nDtm0E8KGt7Uu2tYqyPYLCiibkQcJtPJQ0YCKNiR8Risuild
         u0YUODXHhYcBzYPe/KI70uX5ZcZbseCzDKCq05sIGaSehDpC41TCQ9lzTFbMubmw9F3V
         IErrnWaaCSrBBrL20LIa5bYOQAAQPcNX1t9Cboubs+85JY5O9+wHann4vsZhOfN94mUS
         WXJ+R/9dQ0n5Ak5FupPyvtKxdv22XbqRhz6h5bP6J42pZGnVDmusTz+FsT3/vxKTz4yB
         wiNPCSehz6O4CNlJzn9wK3jdwiVaWc60lN81PKQOqHg2/Ihupmw+yuy0KH9AfUeWNL4U
         cHUg==
X-Forwarded-Encrypted: i=1; AL+hErGpm3n8d3RfayV/8m6dkOCbfNS6hQvAA6yhXl2QbILAz+QNbhRsVofZb7KSPS9kaHk6h0huOEJpji5et1U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dN4HKIL9ciF0Ntoiw3lCurX5yv/byf0OTuGdqo4PhAi85mA1X
	t52PIUu/SeWUNYtTh6FaeC99XXamEMXRUqGuusq6CvEq3j2wb9wSu/Z/dI7hFWPX5Q==
X-Gm-Gg: AZFdTZcBepCflyvT/+2kTIHN5RrIVWsNo0tKDij+wjYkldjUWjsg6cnA9aiEUVL/jH3
	WqrTG+D+Pq6wL70lj0t5iSWD9OL8NbqqCxDisqomOQxJP9QrueWSt+OMU6pqqGCI6qxVVIWhcN/
	H4ajVEg/tg91ld0xMAGVa/pMeG1tfzjEkUmlo3Gzrnl3LDXsKtgsztSueYs8FFAOmUvpJBariVp
	4gugnUrfHD3dnQI9ntRRoHCGgxYeaXWMhDMQOvA8t9Ft1qzp8kvw6vfsfl8XRUMPyehofxc2pgh
	KwIPBmZa+Gy12j7vFcbVi3pBdGXCybAIAhhRpovLSE6WeAs8vdJKmwJh/9hkKWjAmIrgPeOnJkA
	Vt71ssAjejKoYs4LgKl/nLn3t4s1BG/0KVUTa5NZKAgjDa9j1lhNqzMw/r9q3hicA5mXWwPEvWc
	jZocUUFEmKrPcLeOgaxb6IsqUl8/8mzFcogHWK1anmEHtqLu+6KiQs+r9jZl36GdkIc4hzvS6we
	cZPMpLNnXCLSI8F688nhenntEiPj0qKrgb18piAfGD32074CIodzy0lFBR/Z3UR49vqoZ/huhzB
	ELlWFfnA23d5O7YGAT8iv2My354kmEXV1ayJwqs3WPwUl2Q3A87LyAqdepKmhisPubH++Op3J4C
	UiGIKkM0s6XhUYRSdeoSMbCTI29697vn+fpkE+spxZAutKtj5QbDOAb2ZhInBZX5e6n8cW6cF6M
	ct7BlT4/5FXi/3bGT0d90KiRRBc1bWH+n63BuKwcfOQlG/d3/PunSGM4jDPHA990f0EihMLStgR
	sm/CSjogQn90YTMSosu9ZiTE1+TfJbf9hx302la1Bvva4syzonxbdMtrT9jYHn4tc0RKYCX2Amh
	ZnmR1Gi+5dxm
X-Received: by 2002:a17:906:688a:b0:c41:4d5:e97c with SMTP id a640c23a62f3a-c513aaad0b5mr1877574866b.37.1795987363504;
        Sun, 29 Nov 2026 13:22:43 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1085343866b.11.2026.11.29.13.22.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 13:22:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mtd: concat: include <linux/mtd/mtd.h>
Date: Sun, 29 Nov 2026 22:22:42 +0100
Message-ID: <20261129212242.3471386-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

Since commit 59509da0cb51 ("mtd: Move struct mtd_concat definition to
header file"), <linux/mtd/concat.h> embeds a struct mtd_info in struct
mtd_concat, and its declarations use bool, but the header includes
nothing. It builds only after <linux/mtd/mtd.h> has been included; a
file that includes concat.h first fails with

  include/linux/mtd/concat.h:19:25: error: field 'mtd' has incomplete type

Include <linux/mtd/mtd.h> in the header so it can be included on its
own.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---

Notes:
    Found when OpenWrt's out-of-tree mtd-concat driver, which includes
    concat.h before mtd.h, stopped building on v7.4. All six in-tree users
    include <linux/mtd/mtd.h> first, so no in-tree build fails, and the
    patch carries no Fixes tag. A file that includes only
    <linux/mtd/concat.h> fails to build on mtd/next with the error above
    and "unknown type name 'bool'". With this patch it builds without
    warnings at W=1 for arm64 and for UML x86_64, and so do mtdconcat.c,
    mtd_virt_concat.c, mtdcore.c and mtdpart.c for arm64.
    I used Claude (Anthropic) to help write these patches.

 include/linux/mtd/concat.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/linux/mtd/concat.h b/include/linux/mtd/concat.h
index f8d4d6ac1..337769b4f 100644
--- a/include/linux/mtd/concat.h
+++ b/include/linux/mtd/concat.h
@@ -8,6 +8,7 @@
 #ifndef MTD_CONCAT_H
 #define MTD_CONCAT_H
 
+#include <linux/mtd/mtd.h>
 
 /*
  * Our storage structure:

base-commit: b3b86fbd14b98c6a1786308ba0ecd666827dcb0e
-- 
2.53.0

