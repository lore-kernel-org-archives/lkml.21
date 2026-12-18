Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617400;
	b=Ej+VMb4LbI7ui04gk0Cx78cjgze+VAb6U2sTvbHFhFrUztB16azkD1lkjxqk9jCc2DSF
	 r9OLrhGdyOmcqtGbw8Q9/e0c5e3PvEmmFDd+PPBINPXdG4ctXqMZGuLRJE8+vlMN7aJJm
	 1uP/B2Dmg+pNCL4HjyOYvZ6QoBhC11iFhGZwXd2HF/+Ev2g4vll+6ksSdI4hyApqUyyQa
	 r1ExRsxygvqdkCcAdWSuErzLnAQ5e+dRLAYaTwc45REovbTNiZvBD24BdIT8/4K2zP2uA
	 JlVEolScuYugyt4n+OiWUmFqK+oCWYvSpqUt9hDfn/BHU1Iij77MqisG3uTd3OLtgmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=go+3+CwteY12dU4Da/1nbeyawYT8M01IA3PlguOClb0=;
	b=Fu0jMFhdu8RBlk3FFUFBoZfKLE1WHuZNskbELSv1wwLu/Y6X1E0GfZ0h5URa49Trvh29
	 dzzigInamjND5dbMv8wXNvX8AfzWulAnZE8Tp2hc29UiNwbCSuEa7T65DmRIQnZbdELdU
	 BaLYk/UHm+Ilazn/19sL9oUx7YdA3A+MkQjSqo1YbcBkJ3im7oZvxGaD8qZEGjI43maB4
	 b7+aE6uwoUNvEUbF6sKbf7bpbQH+w6t3KKW+zFvFMm+N46k1LxJo+X6RWfM11xPiECXMR
	 icsfql4oLp9Qix4dTo5qpBQJJdJLfCzoTtxLjyP0G8QzOTIGFCHh5UhnL0n4jn4eUKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RI3jzmmU;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7781F606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7781F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RI3jzmmU
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-56030093250so32462751cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:10:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617399; x=1798222199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=go+3+CwteY12dU4Da/1nbeyawYT8M01IA3PlguOClb0=;
        b=RI3jzmmUeUntTHOlIupEU2+P1+oh1CsgpkF4hWX0DYgGKJu4fExT/v+KZlx7RFN8Nj
         jYvGCUi3Ni9n5cQgQ38ph0jvFfjfCIpCXISDhRNhI15mQR0G9RrrsXZCJsmKn+jM9SLE
         1Px1IUroMQt2FDT3ejqV3pjIiPp2txrANNnSV8goEVBZIklX40vKrIdn3G/NqZ7E45GT
         gCdQGmFOWyD2YwisIiHQPSbtnfvULyZtGwInRqiqRXnePPxjFR7qYIIEBvtslnzvBDPr
         dQRuqnQqHLnhl3+t3RK1vSVBf5ljXoucT/j65r0rY5/6JHE+VA9Oe5ZJoCabo7PoPHSM
         dG2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617399; x=1798222199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=go+3+CwteY12dU4Da/1nbeyawYT8M01IA3PlguOClb0=;
        b=bq3Cg+Um1nd9uyCwSR2TsUIS/wFNBUlwJh9hI4EL25qgGJJr0zbPuD2gneSjOX3W5R
         /iVTc7tusi42DHtelglYzw6uj4HxD4EpO1O4GS49gPg82ohE0CCOZMXxg9sRHU9rT8iB
         dqHzsWhp8hizVK2UcQRrt6qSjYewPBkorpszsGNq8wGe4ZvWPWvwwg+673Woaw7sYsLs
         MzjJfUX7H80tGHH7ri8+vhnha34YvfRT4m9UCyXUbH8+iGZTu2AIvkuJS8PJTduKkVzY
         vguDE9CZjPhFC58nfx94uGEVOi4lPyDH7FIFvNAK+zRukb3iBiWzY1HH29NJGYhuWatD
         BQWA==
X-Forwarded-Encrypted: i=1; AL+hErHbHWCqpLaof7DcLq9wiNqlQmww0GegwA3UT8lNOp2XijfkV0wn3CgPBCxkW7F3dY4G5DMTYd4j0NuOEQM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyTS59JzZM5nl6/tBf+EXsOl95jUfGD37yTrAvM6MD4V+gbk/f
	VhNmq5OeCrta26ECjJh2THffLMq2ZDcp7jppIFL2TZlfpY6KbOFvQvby
X-Gm-Gg: AZFdTZeCoSFDvUUge3iU/1psLoUvjaWYdkwCSmi6fvtCVCT5jGDmX7ff4rWwFf0Q2+c
	ELviKAUvFHizH0Nj2j2r+OJexNuFQcEq3C72+TZXRmySlkvCR3kPeA7R5xhKENdZ520ifwVYiJC
	Xd2H0LdKezBkwsJDdu3FJuwH+CPjY88565KGafvRKDIKyUjIhPc+O8m0Gi3e1Mzz0wIUQmmw/pC
	5BwJB47O60hLbeBj51qFsuTf+UCA0ABF++gCSYw96J2v96sts9rW93rsaVtM4MDtD5zJgHT6uKr
	UvtbCttjpB3qaR7xDbv9N13d5MaU0obWhTOV37kRVkznbt/VuNU8yFYwPYAMN0jGSFp5YWA6SjU
	7D4eAqMFYyE0m/4XgDvRO0Ah1xK0yDxB+d6Mree0npGxiJ+Nw68ckhK2xVoigQ3TEn3YgyP2D0u
	8D6Ysi9mBhfIDKXij+GBCXDk4RD1Yz6kCHwZ/QN1ncixhvv7KCuH5miWQx/9fpobsN9zPr2a1eE
	wMAWcn0C4ZPu6iamygXBNOWP/lcPwVD8isZKBeri5vrBSO10P10WxOClXD2Wwh+kn83VpZMhRAZ
	d8ajL08yN/QS5lvLqczcHRRCfXFILxf4iwybh92rASiIpj8ofMUnfC21gDHr5l/xvYuRdwH9rwE
	hNd3AEh7F4B5S3B7vunt2JmXZ+Q==
X-Received: by 2002:ac8:5e4d:0:b0:55d:876:8691 with SMTP id d75a77b69052e-56050865ec4mr121394021cf.4.1797617399232;
        Fri, 18 Dec 2026 10:09:59 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e4dsm74671441cf.19.2026.12.18.10.09.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:09:58 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jan Kara <jack@suse.cz>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>,
	Matthew Wilcox <willy@infradead.org>
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 3/6] ext2: fix 32-bit directory page offset arithmetic
Date: Fri, 18 Dec 2026 21:09:43 +0300
Message-ID: <20261218180946.77-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218180946.77-1-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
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

ext2_last_byte() stores inode->i_size in an unsigned int and subtracts
page_nr << PAGE_SHIFT in 32-bit arithmetic, so the byte count truncates
at the 4 GiB boundary.  ext2_readdir() computes ctx->pos as
(n << PAGE_SHIFT) + offset, which also truncates on 32-bit kernels for
page indices at or above 2^(32 - PAGE_SHIFT).

Use loff_t for the last-byte calculation with a 64-bit page offset and
use folio_pos(folio) + offset for the readdir position.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ext2/dir.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
index 5de32c221a83..7bb97035a895 100644
--- a/fs/ext2/dir.c
+++ b/fs/ext2/dir.c
@@ -74,9 +74,11 @@ static inline unsigned ext2_chunk_size(struct inode *inode)
 static unsigned
 ext2_last_byte(struct inode *inode, unsigned long page_nr)
 {
-	unsigned last_byte = inode->i_size;
+	loff_t last_byte = inode->i_size;
 
-	last_byte -= page_nr << PAGE_SHIFT;
+	last_byte -= (loff_t)page_nr << PAGE_SHIFT;
+	if (last_byte <= 0)
+		return 0;
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte;
@@ -289,7 +291,7 @@ ext2_readdir(struct file *file, struct dir_context *ctx)
 		if (unlikely(need_revalidate)) {
 			if (offset) {
 				offset = ext2_validate_entry(kaddr, offset, chunk_mask);
-				ctx->pos = (n<<PAGE_SHIFT) + offset;
+				ctx->pos = folio_pos(folio) + offset;
 			}
 			*(u64 *)file->private_data = inode_query_iversion(inode);
 			need_revalidate = false;
-- 
2.43.0

