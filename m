Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214787;
	b=H7RSRg9NsAecJXEIQoEQpmLxF9RNj2JidIXxPc+CGF4yY+KiOSD1dfyxtx36CUSwyh0Z
	 RChwMuIPv+/pymaUgLb5NtCc6zETg9jxAIsfHc4CIjg3v66+M/PUXxdyWqlloEK2vdfSY
	 VdeYwxKc/VI4ppIN43ce70ZjyPbt8NhWL6h9LUtlytYE07jbaxcC75XkHOjqa6pdmsDAA
	 6GjrOU1hfQeetraiRcdKoQRQbWwxsJ8iVHJ2DYUdyj6E1yryPsO/2Whga45vxniNMeooS
	 j/OP7iDMBVjE4vQeP1hD211lRQkg1iigfZLSTcitPl8XSkNszk0so9fBxbrgETobYEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=efcofG7wpTJ1rcOwTJIh9X9UbVBrA15uoPXVv/AVAdc=;
	b=48K3znc45dcC/rWifhhWZ63L7RazCBJ35eqVc2rRY4CBgL2K5RUzteSrWV1Z61u4jcoV
	 N38qVnkur/lccfZFFdagMIe8Y+wO3LHc5hSvhWoENOnp5PdxbPpiF7VimO1kKNwkw/mHd
	 U+mgThHsH3nfnG2FYGQQcLZl/M8FdoiEc0zse9oKyC1UaT6/1047rIJSy2LcAtvKBAPy2
	 Q8UrJlSEMrZ63uceQRYUSnxi8qJyVHJsqa8HDb5WcpFB0hSw8bDlK589sfwOgDHGXkOGw
	 OO3RFWGJMiF2ixxPMKn904EZ/bbp/MURt1KTg9rGQKz6ov8SQFu6fTNC9StXSOcflog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qe3OhVSn;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E18606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63E18606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qe3OhVSn
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387609bc451so2579362eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214786; x=1797819586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=efcofG7wpTJ1rcOwTJIh9X9UbVBrA15uoPXVv/AVAdc=;
        b=qe3OhVSnPdBfElZlqBdFOn/O4C7FhjNWnYDDKZSsGk40+406OqhNjJUyNF5z6gLgaM
         0ENXodULnic242Wd7S0b9LIJ9sVHG7OqjKyL11ZWGGSzkXyELWUTOUVfjbIWpOdRDYxn
         aZniqftZxLy4/5fHRSQLfFN4HR0BImUB+KM764WVlkh7nfthmCsBd3kll9VL3tEIRGbW
         am1qOHf/pZT4lweDNonECNpru92X0C737jSqTYSWMaVlRHGHw1xDLWzXgxuCsayKsIxV
         9w2NAc2Q9VvQqgHfpb90CBj8nPpJSuJC1+P0M2s0qBTNXdcaw8u7Vs7q92NEaDAUxGo2
         7ukA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214786; x=1797819586;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=efcofG7wpTJ1rcOwTJIh9X9UbVBrA15uoPXVv/AVAdc=;
        b=23BAGmVet58g1CT4wBxIRAkM5VUyyQpNiU0Ik6lkmFji5GW4ASGw3mkAsREX/0sqcR
         m1bMdr5EjRnIkRJzmtiMMUvZthcQsKoQ6iBMWdemY4mHTZ90Zfw/WhJVhT1X4nbXLCh/
         YTvbbF5skAsR2HsqoKbjBkEdoB2/EBc2aoC7txFeJ6OmdLDSzDALVe2tfhjfyzJaMeiL
         GGTAha0CGDwp0j+yjZ85LgLoNxzjc7e9ZDu6Qpj0TA+HRpAIJIGq/aq8KHtQVsthwqrm
         z85KTvDCAt5zOFx6RYg0G53E013IjF73QVn5Np20nqqSR/v5Wrm55O/PtLmqR/kyLmGd
         +x9A==
X-Forwarded-Encrypted: i=1; AL+hErH865i7bX2MPIEgS9BUd5uCPLLJPusu8O+5CkNexJgYGXvIx3ggCis4JDz9llW6gPK8HcNTwjhmAFQ2dwM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uZaKpDFQWiHIp984lKG/VkNCsiwnbQagoAH4FSdrNUSWSNeIh
	4xI/5aG63JzwMkYlbZmq2MVkJ7bopjk04E7FACkTiz08wX99uHyPA35t2JWpzw==
X-Gm-Gg: AZFdTZf5Iisa1Wc1yh2IclSw+6lqRSRt5mEjqZrNYOk7qRhVucEBuFWmhrEwjSW49Hx
	cTItE4IF/h/gAIAQmyNlHI7JATRCJ9lh4QlY+x5pXUdC0n9pJlawv2s6/Hu+l6iSzXlKQ3wEE/3
	3p1z0lOqFxLvdr2VIMGmR/ZND9BT0noFHsVg+GKk9ReoIjo0WYp+/oUeusUQeixYSnBc5gcwcGp
	RxFJrCFJyqrjpm+hlvfWkFCvhsMmI4zapkp//PAVya6WJ8s0hHLTVFt/WevZBVB1T2S4jwu+sNX
	kwH0Jwq7MQEg1k5XRlJJc51D5Tcly/oSIcj9aoBP3qmVq2hC0rlstV3KhUmZ14aI+dRgbtzdDqD
	4Ra7YQi6o/kV4DvkBCuFoLVXzdEj3sSgceYvpRuIUxMdGWfGxJUnkG0ApznRW0usUzzH9gkj8Aw
	QSO/ytDW/sP1Pgr4qUEaL0L30uO5YiduuJMIL6VmrK8JPI/iEaHWT0Q1O2kw0PmmNKxr36xl8y6
	QkWZezuaErZUoUN+cz8EiKsWAmFdFT1tPOQBE6GvfOeQh6PvILCp4fUxcjp5DkeAvd9NhY9ENqZ
	j8icQQMPBJa/zlqMw8aoQ8bVwg39GNjeGeGe+9CeZmiAvkSGKlJdYZ3VnmoV2Q2M94+twEnnjx1
	uorEIE7SM1ECmMbdgyM047eEOhljlfYtd2Wlq5hoplq6PyQ==
X-Received: by 2002:a05:7300:f40c:b0:386:ab85:a011 with SMTP id 5a478bee46e88-389f49738cbmr5229742eec.27.1797214786363;
        Sun, 13 Dec 2026 18:19:46 -0800 (PST)
Received: from 135vml.. ([121.152.194.236])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7289021sm22807185eec.2.2026.12.13.18.19.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:19:45 -0800 (PST)
From: James Kim <james010kim@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Matt Porter <mporter@kernel.crashing.org>,
	Alexandre Bounine <alex.bou9@gmail.com>,
	Dan Carpenter <error27@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	James Kim <james010kim@gmail.com>
Subject: [PATCH] rapidio: mport_cdev: fix use-after-free on failed RIO_MAP_INBOUND
Date: Mon, 14 Dec 2026 11:19:35 +0900
Message-Id: <20261214021935.1451944-1-james010kim@gmail.com>
X-Mailer: git-send-email 2.34.1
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

rio_mport_get_inbound_mapping() returns 0 both when it creates a new
mapping and when it finds an existing one with the same RapidIO address
and size.  In the second case the existing mapping is returned without
taking a reference.

When copy_to_user() fails in rio_mport_map_inbound(), the error path
wants to delete the mapping "if it was created by this request", but it
tests mapping->filp == filp instead.  That is also true for an existing
mapping which the same file created earlier, so the error path drops the
owner's reference of a mapping that userspace still holds a handle for,
and leaves map->filp set.  A later RIO_UNMAP_INBOUND on that handle
still matches and drops a reference the caller no longer owns:

  RIO_MAP_INBOUND    kref_init()                      ref = 1
  mmap()             mport_mm_open() -> kref_get()    ref = 2
  RIO_MAP_INBOUND    same rio_addr/length,
                     copy_to_user() fails
                       kref_put()                     ref = 1
  RIO_UNMAP_INBOUND  kref_put()                       ref = 0
                       mport_release_mapping()
                         dma_free_coherent()
                         kfree(map)
  munmap()           mport_mm_close()
                       map->md                        <-- use-after-free

Userspace can make the second request fail on purpose by passing the
argument in a read-only page: copy_from_user() succeeds and
copy_to_user() does not.

Make rio_mport_get_inbound_mapping() return 1 when an existing mapping
is reused, and only undo the mapping in the error path when this request
created it.  Clear map->filp before dropping the owner's reference
there, as every other owner put in this driver does.

This is the same ownership pattern as the RIO_FREE_DMA fix [1].  It was
found by auditing the remaining kref_put() callers of the driver; the
analysis, the change and this description were drafted with the help of
the Claude coding assistant (Anthropic).

Compile-tested only (x86_64 defconfig with CONFIG_RAPIDIO_MPORT_CDEV=y,
W=1).  No RapidIO hardware was available, so the sequence above has not
been run against a live mport device.

Link: https://lore.kernel.org/20261207090027.619224-1-james010kim@gmail.com [1]
Fixes: e8de370188d0 ("rapidio: add mport char device driver")
Cc: stable@vger.kernel.org
Signed-off-by: James Kim <james010kim@gmail.com>
---
 drivers/rapidio/devices/rio_mport_cdev.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/rapidio/devices/rio_mport_cdev.c b/drivers/rapidio/devices/rio_mport_cdev.c
index 40d2953a9a7f..ae5187b2ddf4 100644
--- a/drivers/rapidio/devices/rio_mport_cdev.c
+++ b/drivers/rapidio/devices/rio_mport_cdev.c
@@ -1230,6 +1230,10 @@ rio_mport_create_inbound_mapping(struct mport_dev *md, struct file *filp,
 	return ret;
 }
 
+/*
+ * Returns 0 if a new mapping was created, 1 if an existing mapping with the
+ * same RapidIO address and size is reused, or a negative error code.
+ */
 static int
 rio_mport_get_inbound_mapping(struct mport_dev *md, struct file *filp,
 			      u64 raddr, u64 size,
@@ -1248,7 +1252,7 @@ rio_mport_get_inbound_mapping(struct mport_dev *md, struct file *filp,
 		if (raddr == map->rio_addr && size == map->size) {
 			/* allow exact match only */
 			*mapping = map;
-			err = 0;
+			err = 1;
 			break;
 		} else if (raddr < (map->rio_addr + map->size - 1) &&
 			   (raddr + size) > map->rio_addr) {
@@ -1282,7 +1286,7 @@ static int rio_mport_map_inbound(struct file *filp, void __user *arg)
 
 	ret = rio_mport_get_inbound_mapping(md, filp, map.rio_addr,
 					    map.length, &mapping);
-	if (ret)
+	if (ret < 0)
 		return ret;
 
 	map.handle = mapping->phys_addr;
@@ -1290,8 +1294,9 @@ static int rio_mport_map_inbound(struct file *filp, void __user *arg)
 
 	if (unlikely(copy_to_user(arg, &map, sizeof(map)))) {
 		/* Delete mapping if it was created by this request */
-		if (ret == 0 && mapping->filp == filp) {
+		if (ret == 0) {
 			mutex_lock(&md->buf_mutex);
+			mapping->filp = NULL;
 			kref_put(&mapping->ref, mport_release_mapping);
 			mutex_unlock(&md->buf_mutex);
 		}
-- 
2.34.1

