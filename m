Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270782;
	b=4OEY8pwZ7C4IzeON1wX6mjTnEsq9Kyu/Gqeb1kM1eXmQwcLNWkxbL0tJHnP7JwZxdlFq
	 0kLb8YrVovISjc0G1zhN/9o6ca+F1tIzZZIY98elGA2KNr9Aa0q2jCUFXDthpUgLf8oFb
	 Kbjo3HKToI2mbFYyKlUsLUSB2HN5t2VKOhJ03dBnD8JHGCPXWcwzW76UGLZljXQGgXdkD
	 PyQBysca+Ha1IFP2+R2hfirVKVOqdI/R9oCAW0Bt8qkCRxbcxNUbXsiUZcMIpK+IZ96v5
	 tG1f7M1+WKmc2AMDsmMXQv59up8CjftF8F7JZwSHq5nZVePqaPO804cK82GS6zvXkCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270782;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=M5ZARDI8VH+KhT7N1rVD11Vs2naXbAQohahKN+baT70=;
	b=wLit/+ILn+YoZuUDGiijEyWQR2ZfO8MVR7UP1Wwz1RdA4FB1EufqPgLVVBKporuVR+6y
	 y2Q/ghuIMG7gtOKjLJo+LtiTFxu7pG1FuVO82gMdlzdJCUdT0UeLE/SlLBZ7NGHzcr8HA
	 dlDlp4X7/TQR33U9H1pZtks83ExBN/dg79fCdrnsiMK0ZeSpo2406jrRTgUD2UkAkicxk
	 F/ZBEWuWEf3h5PJcRcj04LnBaEldnkKmyDvXs7D2Wys9+n43I0i7wBvXT5RaFSyqXnsF4
	 al7xBJxMhV1fdnCB53tJ3oc+rkVG8eBEPIWLH6HGEUo3gacoXTtPNU+qGszV6x4qNrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="Sa/Lej6k";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 696A9606A33E
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 04:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 696A9606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Sa/Lej6k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=M5
	ZARDI8VH+KhT7N1rVD11Vs2naXbAQohahKN+baT70=; b=Sa/Lej6k1VqVnnAlbj
	Zv1PdL1/KMV3NNY8YBZS7hM8ArJTonFQXWV1wfEtAhErpFSnjPLyghEOS0prrUGa
	39punGgEGw1c8sXMGE8ZqIkBHEQ3O7x6ReqclH5HKySagU22n3aDBeUJUcr5anKQ
	Cli8UOeHGzWZxD/Cc1Co2YQjM=
Received: from liubaolin-ROG-Strix-G713PV-G713PV (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgC3F7Cp6hBr4BFFJg--.15232S5;
	Thu, 03 Dec 2026 12:06:05 +0800 (CST)
From: Baolin Liu <liubaolin12138@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 03/13] ntfs: snapshot resident data for direct reads
Date: Thu,  3 Dec 2026 12:03:42 +0800
Message-ID: <20261203040352.1161120-4-liubaolin12138@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203040352.1161120-1-liubaolin12138@163.com>
References: <20261203040352.1161120-1-liubaolin12138@163.com>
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
X-CM-TRANSID:QCgvCgC3F7Cp6hBr4BFFJg--.15232S5
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF4UWryDKFWfXr43WF4xtFb_yoW8tFykpF
	Z2kFy5GF4xXr17Wrs3KrW5ZrWF93WxKa1UWr13Gw13u3WUtw12gFWvka4Y9F1Fq3s7Aw10
	qr1Utr1xuw1UZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jW9a9UUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6Q3Ej2sQ6q1A2AAA3L

From: Baolin Liu <liubaolin@kylinos.cn>

Resident direct reads copy data to userspace while holding mrec_lock.
A user fault can acquire mmap_lock, reversing the mmap_lock ->
invalidate_lock -> mrec_lock order used by mmap and attribute operations.
Running generic/075 followed by generic/210 or generic/418 exposes this
lockdep cycle.

Copy the resident data into a temporary buffer under mrec_lock, then
release the lock before returning the direct-read mapping to iomap.
Free the snapshot in the end callback, including after failed or partial
user copies. Buffered reads retain their existing locking.

Fixes: d9e00c457d4a ("ntfs: serialize resident iomap reads with mrec_lock")
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/iomap.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index 8970cadcd31e..8d4dc339b436 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -280,8 +280,22 @@ static int __ntfs_read_iomap_begin(struct inode *inode, loff_t offset, loff_t le
 static int ntfs_read_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 		unsigned int flags, struct iomap *iomap, struct iomap *srcmap)
 {
-	return __ntfs_read_iomap_begin(inode, offset, length, flags, iomap,
-			srcmap, true, true);
+	struct ntfs_inode *base_ni;
+	void *data;
+	int err;
+
+	err = __ntfs_read_iomap_begin(inode, offset, length, flags, iomap,
+				      srcmap, true, true);
+	if (err || !(flags & IOMAP_DIRECT) || iomap->type != IOMAP_INLINE)
+		return err;
+
+	/* Direct reads may fault on user memory; do not hold mrec_lock. */
+	base_ni = iomap->private;
+	data = kmemdup(iomap->inline_data, iomap->length, GFP_NOFS);
+	mutex_unlock(&base_ni->mrec_lock);
+	iomap->private = NULL;
+	iomap->inline_data = data;
+	return data ? 0 : -ENOMEM;
 }
 
 static int ntfs_read_iomap_end(struct inode *inode, loff_t pos, loff_t length,
@@ -291,6 +305,8 @@ static int ntfs_read_iomap_end(struct inode *inode, loff_t pos, loff_t length,
 
 	if (base_ni)
 		mutex_unlock(&base_ni->mrec_lock);
+	else if ((flags & IOMAP_DIRECT) && iomap->type == IOMAP_INLINE)
+		kfree(iomap->inline_data);
 	return written;
 }
 

