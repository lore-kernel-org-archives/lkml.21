Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617410;
	b=P0IlV8cdHkc/0Ans9UcCOtTHZliMn7Dp/SCj4viG+3x6t567VN+EF1/xhji9KjW+UnR3
	 UdWaWZNyczHRVfbtJljJMWweiijReRKsYVLsq3wTJDWKk2hS04LhzVlM6JrwzsiWO4fys
	 iI9bcnE3C9n2dj/2j3X56KBBFnoHbZeBOJUQaHZ0A5gAjoNofhpu1Dr+PDSQ6M/49w+ny
	 A6kjrqydLb1FtNCQ0bTDf0WRCpcpIt0VLirHxsVtlFQ27rS7BydZTPncOeyRr/sfDP43J
	 zBNHW/3Sg0jTSWAzd8jURu8MF9SOvhmI+ZqU4t/7TVgYYWgDLzTj4D7YvoQwIeTFPgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gjHliXluKHeu9/fKtjTJ3j6ywKneC0gjfYjkDPIfCxE=;
	b=l5PLNcQksZxTIpTxBPmmFXO9AfXedfkm80PP2SZr2lywPGcYOLhg5eXmIvfSj1gYmhK4
	 asEAoirYYQkhPwbuQEvtvQ970/A5wiEpfYK8iF7p4Wlh2zNwdJNx3PzbbTZRiH+0dL4iJ
	 oIk4UZcOjABm0syOytBXyGqYy8+nEXKlj9WT16BtvKvd5IONOwwiZa6sjbjL2EYW+zHfH
	 NjAa7F8VdpSAKBHURQeBaU9ao3owLGLbM4SQyag1eOmQyJJPKV9JzzmTfpTuexzdhw6XQ
	 2AGrrNFgvud1+CkkSAcQImDGvKU+B9IImikDjtbQeuoXtX0DmgkzlCEvWlZab7NbmOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1y3LrQn;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B9D606A68A
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8B9D606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1y3LrQn
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94a7badcc59so212403285a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617409; x=1798222209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gjHliXluKHeu9/fKtjTJ3j6ywKneC0gjfYjkDPIfCxE=;
        b=H1y3LrQnB1CAFATIkiqhohgSRFH7aQTx0W9AO78uRZVQ3NUNRmPd0rYAX+aG3hVe7R
         Ke+9CHiqtT0CF2sq8wrSWWO3MyVokr9w43KQ5ukjWn1BkRBQ+d58/g2pFqzKLppjQV11
         i0G8EVsZ3asyyc35vvVbubHWnaTmOnh9JM0d0DkDf2Hq7xpkZ7WfJgfgFYpmEzc1LEnP
         CThNyczhbey839xS6070YiTGD1oB/gleo4rctI/wzuM8Z77bdmay/w3ARov9GEDq65+7
         ADyCVw7Zklxo1mu5kGibD/sqBqqDV6rSUNU0Y+DqVUo6VFZZ/U/7GoAmIA3Zq8NSMoTq
         eDrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617409; x=1798222209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gjHliXluKHeu9/fKtjTJ3j6ywKneC0gjfYjkDPIfCxE=;
        b=JfBlGTVZ8gPfIiFUXfKtWj34KFIOjUHHyZAyZLLQOETN/ZSfXD1crjZwZSrbojfH35
         IEjs0Jpou64Oi9JFws66GlxUlScfMiH2RUPxdXZqyVauOpdmMD9DbDN14RcOhkoFZbTk
         5PaTSjRYRi6W/BQjJEYSIZB4Jg1yVu4W6q/xVFbQQcb2BIG+K2dO/lJdXgwnSohF0uo7
         AC4Xujns1m/kY+annyR2FBY5pIcPJ5roPOVmDKj5+8hpEQXcyJEra9LdWgE9C2bXMN+a
         gfnLuvjLjwTpECi9zSJELItn25v975Gq03Bz+WdkR0rbtWI+i/Blebzz1BVDUc73jddq
         KZtA==
X-Forwarded-Encrypted: i=1; AL+hErGW9Cs/e0KlKMd7VC8CUAuzk3s2HWcBX626Wxkd5c+lvGG/cxYSUXlY49Vi5ihHfUnrG/WGGvR/OV6VEH0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTRjlQ+Xv3oJQ/cPyDdeDzqoaVjDXsM7VrnIRABKpyXFw4awxr
	99RtFYlJwPwdpJXwFZ9GXj3O1PNvgBUTBj46GDRFYjNG3ilq0oNs/Pwr
X-Gm-Gg: AZFdTZejxpajTXMrUhTCzAHfiXnXCT0WdCbFPgrx8CCV5fAn2edQ2oz7BzxfPfzTjdE
	KiwNGrQhAVw9nk/h4uDpjIDVQgXiNJZnUPH9ggKciR7MZbPZQKpYVev1TPw/VRuEngRUO2NSqlY
	a9YnX5XNPY9bd3tqQivy9NjFxTPEjInTKT5OUilcMLf2Jc0xxgV7jO+F5yi/iBDgDEQycyVIlZ1
	Xk2p1+JXuAnsbbo7AfYM7tFxXmEAy63Yo+G8E8O1HTRG7ihKb2qiYvN4/R+OhS1NNAJrNhiptzv
	XFqonXDRhP4qYDke7kBQeiTpBSJGV6BdFkiZNiHqVCEhnkO/24CDRnpFtuSXv6Xzh+rlIxMfFd2
	UxVeiNAAM6N5Bmu/BELIKWqheCX/C/DBjFrjYqDPGWae69j5ELs7VLVdkkLATFgxjRy4mBnDR2J
	9plb8bSSFcQnL1qYWuMJf98TwbG2PwtrC/DmDMmaa/aV8ycAyDdOTZwM3kvQd32L4aeEdfDo3dc
	H8756tAqsSy60XbuPF57AK/gXBk5udrAUA7t06DXx6LbV59L6Q5bUUBdUS5bZ2q8kRb2GM8J5a4
	o6gQrLECKoYZI9jjqfxcQcyGBuNTB6rOZEDhnzs1dllqIwlse/TQvkz/egPPYwKcRqx/vnIJmnq
	2bM5Ngpik//kBEfw78JvG9KJX6A==
X-Received: by 2002:a05:620a:a90c:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94f12e8bb3emr847511785a.51.1797617408730;
        Fri, 18 Dec 2026 10:10:08 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa986sm76541246d6.18.2026.12.18.10.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:10:08 -0800 (PST)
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
Subject: [PATCH 6/6] fs: fix 32-bit truncation of directory page count
Date: Fri, 18 Dec 2026 21:09:46 +0300
Message-ID: <20261218180946.77-7-ndokutovich@gmail.com>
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

dir_pages() computes the number of pages in a directory as:

    return (unsigned long)(inode->i_size + PAGE_SIZE - 1) >>
                           PAGE_SHIFT;

The cast to unsigned long is applied before the shift.  On 32-bit
kernels this truncates inode->i_size + PAGE_SIZE - 1 to 32 bits, so a
directory whose size exceeds 4 GiB - PAGE_SIZE reports a small wrong page
count.  On filesystems supporting large directories this can cause readdir
and lookup loops to terminate prematurely (UFS2 and nilfs2 support 64-bit
directory sizes and s_maxbytes above 4 GiB).  The preceding patches fix
the 32-bit page-index-to-byte arithmetic in ufs_last_byte(),
ufs_readdir(), nilfs_last_byte(), ext2_last_byte(), ext2_readdir() and
qnx6 last_entry()/qnx6_readdir(), and prevent ext2 directory growth past
its 32-bit on-disk size, so that those paths are correct end to end when
dir_pages() starts returning the real page count.  Keep the patches
together for stable backports so that this patch never exposes those
shifts.

At the 32-bit MAX_LFS_FILESIZE limit, the rounded page count still fits
in unsigned long.

Perform the arithmetic and shift in 64 bits before converting the result
to unsigned long.

Fixes: b57c2cb9ea1a ("pagemap.h: move dir_pages() over there")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/linux/pagemap.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
index 73af18a37367..76e826cfcbe4 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -1632,8 +1632,8 @@ static inline size_t readahead_batch_length(const struct readahead_control *rac)
 
 static inline unsigned long dir_pages(const struct inode *inode)
 {
-	return (unsigned long)(inode->i_size + PAGE_SIZE - 1) >>
-			       PAGE_SHIFT;
+	return (unsigned long)(((u64)inode->i_size + PAGE_SIZE - 1) >>
+			       PAGE_SHIFT);
 }
 
 /**
-- 
2.43.0

