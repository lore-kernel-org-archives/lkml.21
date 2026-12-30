Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798665503;
	b=Dwgv8IY6NoJLjmM5yRCuJg/ftmDEy5QRwJih/Ai+9NyC6NmdlQ66QrfhrKe+hdxvrVEs
	 oflrY7OtFQNRFX1KcAMbjn0K9SCf/D+rQBKzbuDXN97hJSpQLO99e8X1e+D1J/qQqkXpM
	 2zMWxgJQ66r7OjPjQhLg144875sE5W28fWUStAiZjKQGwfiTUhLseAJab83wiORG3KI5r
	 o7g1W8MnXXCiiTIJeS2gxpP6fVxq9ji5p59KyT5afjf+s1qoJ5l+zSjYUMwCkjDjAfcPr
	 KYNQ62Mmgpn5UmNDcxf+w25jFTfixU4OleXRFPjtFdJOrFvYyTLZisXjTq0MIYJxpPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vGP5wCKwTW29QS/UZX8XKCc08eJNzSgXnujnQn8MnDo=;
	b=ghmJP1RmY5Tlz9uXTEHxG+puKYunW5Y+fRGBCAajmKSO6KdA5lK5Ky2UFqMt2bl38V8L
	 EC9tgI9CGt3oqAgChSn6aS+qbfbdJzqWWA0kSed3L/rHIMcWSWIP711iiXCA6+j6Vv68X
	 VIa9HgWOOUnOWISiaKC2VOGfDZmhFx5dnq3MnE3GzO9+wtJ6FkSNQ0LUNQx32y7HQpgYk
	 ZimIMmtnkmxt+unJ7NeWXpwsych10kyBUgQXZrY78g0bKvCEZ+MXewMtToxi53PDRyqKy
	 O3xp4X7qFJm7n4CzeyBAAo2LlckKGGmvBL79Fd8Dz3x/DeYTUBzNtoYeP/9utu0IonA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=edera.dev;
	spf=pass smtp.mailfrom=edera.dev;
	dkim=pass header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=as84WS7A;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50560606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50560606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=edera.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=edera.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=as84WS7A
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-952a565e2b2so508067985a.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:18:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=edera.dev; s=google; t=1798665502; x=1799270302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vGP5wCKwTW29QS/UZX8XKCc08eJNzSgXnujnQn8MnDo=;
        b=as84WS7Aap30QC/c94AGGAUONLHUv2ZKEmhMjn5WPebYPUVBOoVD6DYjROGYiBhvZR
         f6CnBSIIU3G6/Rb/e2CU4O1RIZ+737lYFQPcMylITpk70gK9epHhJZWsHczSy2+OzoJX
         4275wHFlxzZ0irrh6D8nc23qQEQPplYpypJ1ISy6Azq/QGWkg60+z+p4xW2psY6bIxG5
         W6qOxBu0hV/O1r9bhlMolIj0yCjT1d38TMyAuyGYCYjIPXo5pBIXbjJXoXDyAbqEF+bq
         y2LWqMVgEVdajDAuv9/DhtxNk9gza2Gx0s0dA5cEuqF+byHXyncYBQyF3QzQEVbtD7Y6
         0rpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798665502; x=1799270302;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vGP5wCKwTW29QS/UZX8XKCc08eJNzSgXnujnQn8MnDo=;
        b=P0RkvBPCs0CPU7Gx4/W4HervokFxqohOpWeH0OKaaQz1egaWzSn1wD1vGlu300OBus
         yobHHsoQwOdL0ewdSuy23IqGxK9bGGge5Xr7MLCJb9/M51Yvxi0wUnDAZMDHz1rdYcpQ
         liW4y5sw1oGXyuiGchToMklpWMASUCRvjhWoU22CcEO4wRRp9FD08cwPVA38rjW/mN/y
         QOkLfsu3sXlJC0Y3cOKT3eCbWsuuYMCDHaDeQNCaB3LxmjzNcJVl7h4LpVLtf+yDRNoC
         2MDYEpmY7jzO3+N6AwdMTK7WS7Ato/jRWViv4g++XYKZBzp9TcuA0h54X1y+hVv03NFO
         Tb3Q==
X-Forwarded-Encrypted: i=1; AL+hErHSysPjfS48HGB3vQj/TL8SrNls0sOeEG4uDIhYV5FvmaEh54QMJoYdkOGHPFKNH8567mz0uUs06Y7cGy4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjZH9GvJQbklHOv9hpYGfwD+6YEBysdnP0H4VLERMw3WkHsk+r
	vgQw6+23LvC33bhePvUWRy3kE4Wxj36J9NNIQ8a9ha+YMA4pImbx0xFnUx3AqCHQIhA=
X-Gm-Gg: AZFdTZfFWndl3+S1JBaWqZrinu5Kp069GVDTjAxSHe//+cxg8wR3E+jE72n6bSWE8+Q
	jx2Wic8TZXMVMv3xnlihRXemJ+mDTSXJZmZ55O1H61WROM4KFliuqwscKX0Gp+YN20j4A3/LInk
	sQQWdzER/daC1ZUYNNH6Twd4g/T8sNn3dAah60X91CXkU9vJ8+CfsigqSOTxpac9toyDXfRSFN5
	gu77xDDqPyzTrfBNvOR9hvZMGzUS2xeQvFq5MZ35thv/2lSI1PuJ9+ATn9FTG5el8v/sHUGUu4r
	jWngBKqML6lyXgL+VE8eq0Dqt7OmABxDfJX63G7DULP347W/vOOeSgu+6CgP3C8I/GSyqcKRsn+
	fU+EHdqG6mjaH/nVfNPGrkb6bMtRLZmZXW43TCs7UEOlOBQmOW6zWdkI7SOeegvRiIWkufTcF+Q
	j5UgmBYCxTTg4t8w6spCJGxIeIj5FeWXt+RnWyW6OE5pja6KwzSZ5uwF/mdr+ccMn/dkKfcrSUS
	NEC31xM3kimfkEuAr1pmpQ5xCAz89KITzWVk4sHp0lUG2WGNBnNYSirns2QlVwLYeA5L/jd1IBr
	M2m3b3fDZKi6s1KCfwND7VD3d1snsLm+P91Ikg9XimAb4IYeb8R4kequpAOrZyKkfvUNem/zYwn
	e3xu2djQiU5lIjlvkb/4L+NBfSDzZFqGVJA==
X-Received: by 2002:a05:620a:171f:b0:96d:d01b:9b8c with SMTP id af79cd13be357-96dd03ab39fmr19170685a.72.1798665501977;
        Wed, 30 Dec 2026 13:18:21 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4040:2e8e:1200:1186:5e5a:69b5:2d93])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9529c19192dsm2576379685a.33.2026.12.30.13.18.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 13:18:21 -0800 (PST)
From: Kavitha Daula <kavi@edera.dev>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Kavitha Daula <kavi@edera.dev>,
	stable@vger.kernel.org
Subject: [PATCH] xen/gntdev: track which pages of a copy batch are written
Date: Wed, 30 Dec 2026 16:18:17 -0500
Message-ID: <20261230211817.52087-1-kavi@edera.dev>
X-Mailer: git-send-email 2.50.1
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

A batch of grant copies has a single writeable flag, which is set for each
page that gets pinned. When the pages are unpinned, the value for the last
page is applied to all of them.

If a segment that copies to local memory is followed by one that copies
from local memory, the page that was written isn't marked dirty. Reclaim
can then drop it, and the copied data is lost without any error. This can
be seen with a clean page of a shared tmpfs mapping, or with MADV_FREE. In
the opposite order, a page that was only read is marked dirty.

Store the flag per page instead. It is then only read for pages that have
been pinned. The single flag was read even if there were none, and was
uninitialized if the first segment of a new batch was rejected.

Fixes: 779055842da5 ("xen/gntdev.c: Mark pages as dirty")
Cc: stable@vger.kernel.org
Signed-off-by: Kavitha Daula <kavi@edera.dev>
---

Notes:
    This replaces "xen/gntdev: initialize the writeable flag of a copy batch"
    (20261230210101.51389-1-kavi@edera.dev), please ignore that one.
    
    Tested on f69035c81d74 as a PV dom0 under Edera's Xen 4.22 tree (in QEMU).
    Each IOCTL_GNTDEV_GRANT_COPY call copied from a grant to a local page and
    then from another local page to a grant. After MADV_PAGEOUT, the copied
    data was lost in 64 of 64 pages without this patch, and in none with it.
    This was the same for MADV_FREE and tmpfs pages. Pages that were only read
    are no longer marked dirty. UBSAN no longer reports an invalid load if the
    first segment is rejected.

 drivers/xen/gntdev.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/xen/gntdev.c b/drivers/xen/gntdev.c
index 385ba47d0..e141ab846 100644
--- a/drivers/xen/gntdev.c
+++ b/drivers/xen/gntdev.c
@@ -64,7 +64,7 @@ struct gntdev_copy_batch {
 	s16 __user *status[GNTDEV_COPY_BATCH];
 	unsigned int nr_ops;
 	unsigned int nr_pages;
-	bool writeable;
+	bool writeable[GNTDEV_COPY_BATCH];
 	struct gntdev_copy_batch *next;
 };
 
@@ -809,17 +809,18 @@ static long gntdev_ioctl_notify(struct gntdev_priv *priv, void __user *u)
 }
 
 static int gntdev_get_page(struct gntdev_copy_batch *batch, void __user *virt,
-				unsigned long *gfn)
+			   bool writeable, unsigned long *gfn)
 {
 	unsigned long addr = (unsigned long)virt;
 	struct page *page;
 	unsigned long xen_pfn;
 	int ret;
 
-	ret = pin_user_pages_fast(addr, 1, batch->writeable ? FOLL_WRITE : 0, &page);
+	ret = pin_user_pages_fast(addr, 1, writeable ? FOLL_WRITE : 0, &page);
 	if (ret < 0)
 		return ret;
 
+	batch->writeable[batch->nr_pages] = writeable;
 	batch->pages[batch->nr_pages++] = page;
 
 	xen_pfn = page_to_xen_pfn(page) + XEN_PFN_DOWN(addr & ~PAGE_MASK);
@@ -830,9 +831,12 @@ static int gntdev_get_page(struct gntdev_copy_batch *batch, void __user *virt,
 
 static void gntdev_put_pages(struct gntdev_copy_batch *batch)
 {
-	unpin_user_pages_dirty_lock(batch->pages, batch->nr_pages, batch->writeable);
+	unsigned int i;
+
+	for (i = 0; i < batch->nr_pages; i++)
+		unpin_user_pages_dirty_lock(&batch->pages[i], 1,
+					    batch->writeable[i]);
 	batch->nr_pages = 0;
-	batch->writeable = false;
 }
 
 static int gntdev_copy(struct gntdev_copy_batch *batch)
@@ -921,9 +925,8 @@ static int gntdev_grant_copy_seg(struct gntdev_copy_batch *batch,
 			virt = seg->source.virt + copied;
 			off = (unsigned long)virt & ~XEN_PAGE_MASK;
 			len = min(len, (size_t)XEN_PAGE_SIZE - off);
-			batch->writeable = false;
 
-			ret = gntdev_get_page(batch, virt, &gfn);
+			ret = gntdev_get_page(batch, virt, false, &gfn);
 			if (ret < 0)
 				return ret;
 
@@ -941,9 +944,8 @@ static int gntdev_grant_copy_seg(struct gntdev_copy_batch *batch,
 			virt = seg->dest.virt + copied;
 			off = (unsigned long)virt & ~XEN_PAGE_MASK;
 			len = min(len, (size_t)XEN_PAGE_SIZE - off);
-			batch->writeable = true;
 
-			ret = gntdev_get_page(batch, virt, &gfn);
+			ret = gntdev_get_page(batch, virt, true, &gfn);
 			if (ret < 0)
 				return ret;
 

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.50.1 (Apple Git-155)

