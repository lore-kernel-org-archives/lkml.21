Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611097;
	b=S7P/3ThoyPKuVuTh703uAbCvr36UMmPD477iAVCqvBSHWuqv2uiLQMekE3pei/WAazjD
	 MQnyW+QCAtU0kiQF93kIykP7CjJ2B5UjaA50Tcl18kAV1DMYViGs4ztrbyzQs+PYNxifY
	 WfwaVJQWl9GcaOt23ggN1fIjqmJqy2B9JyiMol3doXFwQxvEbGjNvxQS5Gshq7Ndm8q+l
	 v6+0pWvoEXLkg8K10iJmrwV8zacsv9G087FwFRUUerhbK3keow/8Shk+J/DymgiBA2TNu
	 zK1iKT+922mMm2yGCRMSyHTqZYx4qx3e8UG63x4hr1ycETzZvhxJjnyJPwXurxM596A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V5e3kNDR9UbObQE4ufQRimg+KzdPbz2wJvyUbw+ku6s=;
	b=lOnz7OKvQjkoNN8FopMyMuu/k5m9BqVXzRcwOjIlr7Vy/BPZQH7LsUYD4Da623Gd4irr
	 ZDhmY51dsq8Vs7fpZDuFnula7YE+oB0Qa8KtNdAAvuPDz0ub0E8YsXU4ML5o+NYbpjQ6q
	 M74wNX3RFI553sc4M7vMvtolLThWfzShvjqrL8BQvkK2EzNN1QLpN4wa6Kf6w2V9tPpP2
	 T8L9FuCwkT5PTlpPTUsMg05mze8WEM8HKynlIY3xDC56I97CRr/yQLKZEpUHbX82yrcU7
	 GRoBUiCIqsfFG4DpgH64IplMSfk6EkHit5sNH97nGb9PP6J+z4b9pMwv+O+aDPiIKOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dgh7czjJ;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47383606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47383606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dgh7czjJ
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0918f9e6cso10788565ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:38:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796611096; x=1797215896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V5e3kNDR9UbObQE4ufQRimg+KzdPbz2wJvyUbw+ku6s=;
        b=Dgh7czjJZCQ7/oYG4JRTAOpR0izvA8Hk5/+AhGVGAb3kpQ1zYxDg9y1B6c78JukXOL
         D0YXHlluVltcRhJO5zGfnsFxIGve7OTb+rJAtuxBmQh3tAwo2JxG5RqfuJ8jACyngj6S
         2J1zToRuTxAhLrc1clETefEMUfgHQbriOJpf6+jK2enmVw89v0BH0YivNVbCZaJ2bYN9
         G6SdL3pUcDj/I5AHwKrRqso/+U91u+z76IsHYZt28sKSUvBNZ2BB5MNSZboPWxhWprDd
         p6781DimYNbsqtDe5NZh5kOl7wcWlg8ZXAOvZvlEyFgCAathCqXsJJnrknJhDty3+vc3
         S2pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611096; x=1797215896;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V5e3kNDR9UbObQE4ufQRimg+KzdPbz2wJvyUbw+ku6s=;
        b=rQEtbv/Fe0CERnkyP+wnVpqAbSouRGn60KQfH3VaZLanPn0XFoFMmDmOPvAsMnci8S
         zlBxcDFHgb6nzT6Rn2xnNdvGM0Tnsywnzh7LvWQ44TTk181qbZbI9sJ4bgC5+DOb0U8g
         2gk2g9TpU2HrnTj9jcUOwukGw8HG4NBORBaENWVM99GXken2s2zpGG5nkWYC9FZdndF/
         asnFFaUDkeYYp71U+IhlZovmsbbjFi0TKoh1iS8PXCu0/eOYhbRN5QZAOl5tT04natRj
         7xnAY+aFCrhCrt8wbABRUdiq6W7sq7OjjrtkU3d2jpqWER0CzezZTPmKM8fHvkBCAQGq
         +TUw==
X-Forwarded-Encrypted: i=1; AL+hErF+k/cMR75TspNkgnNpc2tMQlITjMd8BV6clQUp1uzmfkdBdIWMg1KIaEJ0WhcDLm74tEVqraRmLKqlAUk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE418IQ+PgCYX8wxFKep/KDxbCbW/2CTsg/E7peqfockDN6hTHQ
	QlqgtCZRP57ajYbUddALtr8dKktG0zZ1Ug5WpWBDmGxujZf0N3d9Md68
X-Gm-Gg: AZFdTZdZ3GddjwqfF/InDdGqIefPEeOWFpbQv+yyzPzw5IEV8DMWB/vf93/HQrd/6sU
	bw2mLMQD75CccQmRLDXAiyF/0vAO9OmgWRig6UurSrdjGEcy8cMCLNxO9uf+mPqzYvimid2ebbi
	Lr03uOvGYXr1jePnXw8PSFZuPHYf1iw2NhNuURA93wX5nI7oLbJdx5spwRwUN4QxlLZLB+/wj4X
	fkP/uKMD/RVpbspHOnIHU7e+fOkdupkHBfK6W72/WoZNTwA9qvHXqLvzQI3mFjSnn29/+PrNKlY
	Bw7Ft01aKARgiQZxWsQpxpJQ+gEqDfQiNRK+H4xlwehoEHUyVqHojQ8K6lYM+LNn8dChUufSaTE
	Vbcy59YZXfHP/3qOf3tyKoi3nFN2f3BkFhMRt6Z8pEYvv4aaAuQ5KSqQVuJ7q7TXJrpaqok9czN
	NdBC0JyN6PiAUVmty5Gudi0vL3Y8msya+zunurLrp4dJa5DzqJqjkrdE+RJl1a7ijziorgehylS
	N4Eda6BwVAYAjE/dQHbpW3Nv18ljXaL3WY61lMTunGLXZ9f0iYFonue/nDPKw7KrIXK/1i9I8wN
	v+gMPlnJF3BCdI4bwPGVZilXzqcFgNtb8Q==
X-Received: by 2002:a17:90b:2d4e:b0:3ab:5832:72af with SMTP id 98e67ed59e1d1-3b5e0622a67mr7235625a91.32.1796611096539;
        Sun, 06 Dec 2026 18:38:16 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm5019935a91.0.2026.12.06.18.38.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:38:16 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 2/4] mtd: mtdchar: clamp bounce buffer size to the remaining transfer
Date: Mon,  7 Dec 2026 10:37:59 +0800
Message-Id: <20261207023801.1784434-3-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207023801.1784434-1-leeonion.muyu@gmail.com>
References: <20261207023801.1784434-1-leeonion.muyu@gmail.com>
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

mtdchar_read() and mtdchar_write() initialize the bounce buffer
size with the raw count from userspace, then clamp count to what
actually remains in the device.  The bounce buffer therefore gets
allocated with the unclamped size: a read() of a few MiB near the
end of a small device allocates a few MiB of bounce buffer to
carry only a few KiB, which wastes memory and may even fail with
-ENOMEM for a trivially small transfer.

Set the bounce buffer size after count has been clamped.

Fixes: 3e45cf5e85a4 ("mtd: mtdchar: retry large buffer allocations")
Cc: stable@vger.kernel.org
Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/mtd/mtdchar.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index bf01e6ac72931..2b6e70864bfbb 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -133,7 +133,7 @@ static ssize_t mtdchar_read(struct file *file, char __user *buf, size_t count,
 	size_t total_retlen=0;
 	int ret=0;
 	int len;
-	size_t size = count;
+	size_t size;
 	char *kbuf;
 
 	pr_debug("MTD_read\n");
@@ -148,6 +148,7 @@ static ssize_t mtdchar_read(struct file *file, char __user *buf, size_t count,
 	if (!count)
 		return 0;
 
+	size = count;
 	kbuf = mtd_kmalloc_up_to(mtd, &size);
 	if (!kbuf)
 		return -ENOMEM;
@@ -219,7 +220,7 @@ static ssize_t mtdchar_write(struct file *file, const char __user *buf, size_t c
 {
 	struct mtd_file_info *mfi = file->private_data;
 	struct mtd_info *mtd = mfi->mtd;
-	size_t size = count;
+	size_t size;
 	char *kbuf;
 	size_t retlen;
 	size_t total_retlen=0;
@@ -237,6 +238,7 @@ static ssize_t mtdchar_write(struct file *file, const char __user *buf, size_t c
 	if (!count)
 		return 0;
 
+	size = count;
 	kbuf = mtd_kmalloc_up_to(mtd, &size);
 	if (!kbuf)
 		return -ENOMEM;
-- 
2.34.1

