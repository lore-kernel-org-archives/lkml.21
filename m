Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634059;
	b=0CQaUP8Y+szufOzudtgqDp4Pt7BJ2+OWS7PnuvL5F1EiscTIU885Y0+8BO+CiK6r8RHD
	 CSwgGVWPFiLhQOEJIHS/66k1sGUoei+Nvi0SuuImjjxDuSamsYMjMANAtsbChyC4KCd2R
	 QeX0CAPHuSjtFbBRICHtN5gqNHyQpRyp2W2tXDC6tmo8RoZydOHaXEKKVjJiW7UxZFBx6
	 lVUa3ft9G8nTY7Q489pgzYfw4HPkN7pWAlILUdc1ajmOfEFLFmstXKYJHdodERFZyhLfQ
	 mfCDpda2Wp85Bv/Nfsf3VboVZ0MGadmMTY1JbYZq8hJWMhn5MRoRMmipSoxEv+Gpi/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=INlLCdyixkBSxsqPS75gMAGVzpEqbGbxcI1TH4g0/MA=;
	b=PGqgj55hHc4mcJq2wb5QyM/T48N9cBfQFQa3WTKIwLEx9pXomMAMF5S2oON9R4KtFeVx
	 HbvLe6qblfIGd05LObNh7VVfxJ6/WC/NVh/MF59DyMMrzv5Gj4Sa2v0XPMcXgPJ6qAogy
	 FJL+EWbLu9eKHSPkDbEpMNOuHXQpmr5dukWXiJO7iEb6pv4XTgb5pMIGqu5E04xOIxAOZ
	 mqw1b3iUXGKz961yozoshIJ0aMsFONPF2tad604IbFnMYxIWP0RmZjayvXhd9thgNk+Td
	 vDCrnW47I8b9t+Zu8uFaCCzxyCxt9O640HhyKCYxVBCnKS2iE1Iu2jqYZdRNVZE/EIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jt7gnl+i;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 925A9606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 925A9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jt7gnl+i
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-170135e43c7so7459396c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796634058; x=1797238858; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=INlLCdyixkBSxsqPS75gMAGVzpEqbGbxcI1TH4g0/MA=;
        b=jt7gnl+iFdr9L7w+TSFeZ2A+1hC3w7V6Eza30ToT12oQ8/wCz4ea79RRHNKhslrxTy
         ygJSAHZHIOnggR/GDEnYAdTYOCzKZgTXtFQPC0iTd84AZ+Z6mnDmJr0HlVXmxQireugd
         RPd+/uC76Xoiv3Hw6EcQkfMXlg/y05FEMskR56zZB/d4x9rBoACqsfbmsCzBnxxWYpLU
         7woBqXEn3oIYiEEDSl2PJbhiBW9jEy0TIW5zJtI/JD5tKazZ3e7X4uzxVPGxl5jjtdc1
         AiFijhzIzJe+CdzNJnG+SfoatLd3opNdbZNkHvs3sLsPEKQeyO0XREIwbR2luwqFSn80
         K1zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634058; x=1797238858;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=INlLCdyixkBSxsqPS75gMAGVzpEqbGbxcI1TH4g0/MA=;
        b=L5vfbLAF9Q9yyoi04ES6/YuHy7EeWOobm3IbKb114pXSgWfEiP+JlsG9dgxtIVm9bB
         IBQvQrHQIxRnPX1cujZOf36dbyXMkL6YrrMgOAxvN4x0WWAXCuxHpp/E2cMZMRN7YJOj
         1G6chM4zGkdNUuj9p/FajY+gR7CTGc3KT988KPd0RoH5mvDwnbxBce1o8VSXXbmVsf9/
         lGLkwuXI5DG0obVePBITs69K2mQ9j79MW1t4DVefbsqdvktgaXvEYfQoEv2tKNBfO9FA
         f27QnatyrWFQMMGqaYrf15dQaiA2F5coUaofaOaJKR42j29bvEUTxP/D3lKTtFNqK/A5
         PL2g==
X-Forwarded-Encrypted: i=1; AL+hErEkaDhDyNaPJccxjwuJ8yBjFhQaVFGlZq/3WfcrPHZo/zW61XKltQcXzaTE5/FhhpRr6/+Vf9mtn/cG7vo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF26/Jc0ZS/5V7291pAyB6yJaVS3I6IxmwQZSD7uTCKDw4jEejQ
	ObOaJoYrM4v1fOrvFi33SUh8cLF4PcP4ex92O2nILzMYq9s6fGjqjkVp
X-Gm-Gg: AZFdTZdIo/+QUF5779Y+12KJP3D0zqAIiss4dUBiea8f2QklafqiknTqpyo0PDcMcuU
	rTaEn8Vv3FIJreAsePdDrlCsftzTUaYPmpSSfa4jmNwSB1PoqY8GTfrxy1VPW4X0VAHI1OrrlG6
	7nyT5VzdSDxw2QD8yFVWtrs8JKdIptXKtSLirfajbWyxfYEJhJjZXBayDuczKgjsqtznE1iFmBb
	sTIapE96bV6XAUXUoYFk+m9+w7/yt+T0X56PZQj63cbL0DosRghlmZ0tV3wmopy2AKkhBu6TL7P
	gVY0x/YfqLbmXm+l9MSSc6D5AULH8bi5S1CH0fkSe8zrCcZ+86sa2bajwEJJ7lqQHkI5xk3uCGm
	8KB1+C9e02aYHD2iMRPRFMsjUXRyjq5x8R1mHlZVotw3kZfEeLsBlya7uhWSc8eR3/4kWk4LOph
	LtIU05ILBlKCNdByBm0kLEZRlxht9dpICe3Dj6dEn9VzWf+cnbIPU7YfcQKmIoSSAPr9sgRTkxf
	iJhqZwnFvwGWdJLH/DKBCcgLG8o9lWzXx3L5WeF0WdCGmkSWpKZEu3k3cxl/XPEoSuYAb5WZllT
	7rIJNNvyPZPSG4K3MkmCZn/9pHjBC9VTAo1NUNrMKimXrYaQLEOuBEbSBHBMGMPtuOQp9fKffj9
	O9k3Zga56+GNGYW2lCsDCHb20
X-Received: by 2002:a05:693c:638e:10b0:378:314:4042 with SMTP id 5a478bee46e88-387520d0588mr10391122eec.14.1796634057567;
        Mon, 07 Dec 2026 01:00:57 -0800 (PST)
Received: from 135vml.. ([121.152.194.236])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm36496431eec.16.2026.12.07.01.00.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:00:57 -0800 (PST)
From: james <james010kim@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Matt Porter <mporter@kernel.crashing.org>,
	Alexandre Bounine <alex.bou9@gmail.com>,
	Dan Carpenter <error27@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	James Kim <james010kim@gmail.com>
Subject: [PATCH] rapidio: mport_cdev: fix use-after-free on repeated RIO_FREE_DMA
Date: Mon,  7 Dec 2026 18:00:27 +0900
Message-Id: <20261207090027.619224-1-james010kim@gmail.com>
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

From: James Kim <james010kim@gmail.com>

rio_mport_free_dma() drops the owner's reference on a DMA mapping but,
unlike rio_mport_obw_free() and rio_mport_inbound_free(), leaves
map->filp set.

The initial reference taken by kref_init() belongs to the file that
created the mapping, and map->filp is the only record that this
reference is still held.  When something else also holds a reference (a
vma set up by mmap(), or a DMA transfer that is still in flight), the
mapping survives the first RIO_FREE_DMA, stays on md->mappings and still
matches the caller's filp.  A second RIO_FREE_DMA on the same handle
then drops a reference the caller does not own:

  RIO_ALLOC_DMA    kref_init()                      ref = 1
  mmap()           mport_mm_open() -> kref_get()    ref = 2
  RIO_FREE_DMA     kref_put()                       ref = 1
  RIO_FREE_DMA     kref_put()                       ref = 0
                     mport_release_mapping()
                       dma_free_coherent()
                       kfree(map)
  munmap()         mport_mm_close()
                     map->md                        <-- use-after-free

The coherent buffer is released while it is still mapped into the
process, and mport_mm_close() later reads map->md and drops map->ref on
the freed object.  With a DMA transfer holding the extra reference, the
same happens in dma_req_free().

Fix this by clearing map->filp before dropping the owner's reference, as
the outbound and inbound free paths already do.  A repeated
RIO_FREE_DMA then no longer matches and returns -EFAULT, and
mport_cdev_release() skips mappings whose owner reference is already
gone.

The bug is reachable from userspace via the RapidIO mport character
device interface.

This was reported as a pre-existing issue by the Sashiko AI review of
the dma_req_free() fix [1].

Link: https://lore.kernel.org/20260723235220.588424-1-james010kim@gmail.com [1]
Fixes: e8de370188d0 ("rapidio: add mport char device driver")
Cc: stable@vger.kernel.org
Signed-off-by: James Kim <james010kim@gmail.com>
---
 drivers/rapidio/devices/rio_mport_cdev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/rapidio/devices/rio_mport_cdev.c b/drivers/rapidio/devices/rio_mport_cdev.c
index 40d2953a9..90f037060 100644
--- a/drivers/rapidio/devices/rio_mport_cdev.c
+++ b/drivers/rapidio/devices/rio_mport_cdev.c
@@ -1140,6 +1140,7 @@ static int rio_mport_free_dma(struct file *filp, void __user *arg)
 	list_for_each_entry_safe(map, _map, &md->mappings, node) {
 		if (map->dir == MAP_DMA && map->phys_addr == handle &&
 		    map->filp == filp) {
+			map->filp = NULL;
 			kref_put(&map->ref, mport_release_mapping);
 			ret = 0;
 			break;
-- 
2.34.1

