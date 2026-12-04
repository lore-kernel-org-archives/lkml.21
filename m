Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370602;
	b=2KXhuZgqNBb+wiPW0VodcGiCpGhBXGIbeeAovr4ffuH15VZvtecYQlydLBWo3h6j3oLQ
	 8s5b6s8MH1s9HHzwmu3JtH9FD/sID01EqalsBnpFZOYB7yoqxTK1q56qC6/k8HTlkd0Lb
	 kgZo9EqAtlPx3R/r4/gntt6E3r2krSLw3ez3KjqHP97uqPn4M0RwU86KPE6ntQyZ7Vv3w
	 whaoiNC3+iHYrT3Awcv9gUfbMCPV+AbVzHT9cnon4VXtzchaxex1Z1PUnllhMAKNhZzTY
	 9jltgb55TWL5KwPehmgravkCUJMxO3Sz/zWSste2HM3zh55RBhHQDUih/0hUpif5wSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370602;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=MWaSOh/sCiAY40JdPTk90GkDHYPLtNdn+ary0OUsPPk=;
	b=PaLpwWSrpBxg4KJKNeXkN1HZ/w7xZsJ7VpH5NO1aui2Su2678DcnINxLeRrradH8z/HJ
	 SfIK+aaCDbqVSg5N4fVFIG7ZS6qqJsvNIdHqQdTi+X3fgEGmJc3uAfGsutNBWThrr/NWm
	 9S4/YnTZCoGnJa5Lv2ETUi8IYrNIdmKlCZ/Db6q8qAJJtnBllx1BxB5snJC1UrBueVwCB
	 R0wQwuYgaGzT7F9RykNjyqmCs618u3zI+7WeC1G/C+05m6GKQVvqtf4w+kKZwkjw25+XM
	 IHu72TWw9mOogbOuycDF/B7cl9GQEf3U7W298hADJInLuq6SdEgH60/9qrpqpv38cmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DkLceXn9;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB21606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 07:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB21606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DkLceXn9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=MW
	aSOh/sCiAY40JdPTk90GkDHYPLtNdn+ary0OUsPPk=; b=DkLceXn9pMJboXKGw+
	CUIcQXNIV30f9gPScKt/cmRg0S13cdxN4Ve7enhp6dVkkB/ArJ8Di/zVsPLbTaMd
	y2QFP8IEuJByNmRPYLqRftqpMYf/NNP+C/+kE46hOuhrkqnU1ZHTCjpzKPl+IPj6
	2eMkNsuMxkfUt9epvVi6xuLKM=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDHQ4GUcBJrYj1wJw--.8797S3;
	Fri, 04 Dec 2026 15:49:42 +0800 (CST)
From: Xuewen Wang <wangxuewen_ky@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Xuewen Wang <wangxuewen@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v7 01/31] ntfs: preserve synchronous buffered read errors
Date: Fri,  4 Dec 2026 15:48:54 +0800
Message-Id: <20261204074924.3927421-2-wangxuewen_ky@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261204074924.3927421-1-wangxuewen_ky@163.com>
References: <20261204074924.3927421-1-wangxuewen_ky@163.com>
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
X-CM-TRANSID:PygvCgDHQ4GUcBJrYj1wJw--.8797S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cr18Cr1kWryDGw4kAw4UCFg_yoW8ZFy5pF
	Z8Cas8Ka1xGr47uFn3tFZ8A3WS9ry8JayUXFW09w1ak3WYy3s0gas5K3WYyF1rKa4UGw1r
	Wr4rtrWqgF15AFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zZjgJJUUUUU=
X-CM-SenderInfo: pzdqw5pxhzv0xbn1qiywtou0bp/xtbCzhagiWsScJYeRQAA31

From: Xuewen Wang <wangxuewen@kylinos.cn>

iomap_read_folio() discards errors from the mapping callback. Returning
success from ntfs_read_folio() then makes the page-cache reader report EIO
instead of the original allocation or metadata lookup error.

Capture a negative mapping result through the iomap iterator's private
pointer and return it from read_folio. Keep asynchronous completion and
partial-read handling unchanged.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Xuewen Wang <wangxuewen@kylinos.cn>
---
Changes in v7:
Rebase onto ntfs-next 660cb7022966; retain the v6 logical change.

 fs/ntfs/aops.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
index d0d1a8402bc4..d02d8dde833e 100644
--- a/fs/ntfs/aops.c
+++ b/fs/ntfs/aops.c
@@ -49,6 +49,18 @@ static const struct iomap_read_ops ntfs_iomap_bio_read_ops = {
 	.submit_read		= ntfs_iomap_bio_submit_read,
 };
 
+static int ntfs_read_folio_iomap_next(const struct iomap_iter *iter,
+				      struct iomap *iomap, struct iomap *srcmap)
+{
+	int *error = iter->private;
+	int ret;
+
+	ret = ntfs_read_iomap_next(iter, iomap, srcmap);
+	if (ret < 0)
+		*error = ret;
+	return ret;
+}
+
 /*
  * ntfs_read_folio - Read data for a folio from the device
  * @file:	open file to which the folio @folio belongs or NULL
@@ -73,6 +85,7 @@ static int ntfs_read_folio(struct file *file, struct folio *folio)
 		.cur_folio = folio,
 		.ops = &ntfs_iomap_bio_read_ops,
 	};
+	int err = 0;
 
 	/*
 	 * Only $DATA attributes can be encrypted and only unnamed $DATA
@@ -104,8 +117,9 @@ static int ntfs_read_folio(struct file *file, struct folio *folio)
 			return ntfs_read_compressed_block(folio);
 	}
 
-	iomap_read_folio(ntfs_read_iomap_next, &ctx, NULL);
-	return 0;
+	/* iomap_read_folio() otherwise discards synchronous mapping errors. */
+	iomap_read_folio(ntfs_read_folio_iomap_next, &ctx, &err);
+	return err;
 }
 
 /*
-- 
2.51.0

