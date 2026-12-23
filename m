Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066301;
	b=iGLVs8yFFOHG/D9WyijXpL+KD/waGx/FQYwd2vKIOpw5CRlD1vUUOd6hcB/6hnHH2g1R
	 AMCl8B+y105IRPG0XGoAJJEoUorITnkbwtikT8zfEc4OBxsZByjudlLKjv/iafInvd87q
	 MnYk3HN47qicgSOkzpqJmRiwBWYqP9/+t3ot9ax1Ey0kbr1Cbonq0rkn+IB7RQgIaqbdI
	 zC1gz9xrB2T4GBC7m27naOcMSeVSjs7VImCFTs72/CWmqZCZEofFlZGD8v2Oht/2gpaT0
	 TNkxCBir5gRdH8eWgqVQeFtEOVuoBsFK04l01P1nY7LVjJB2vVDBUmkvOTMdDa723NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8MqV1MvLesxmN3/rfUDBWuo9q4DHWGVYLjI34L46saQ=;
	b=eNAJvuYsu5oUGhX6wzBZGAyruJ+mz6CXieJR3f+M4VeZ9i5HrEg/yGR+javSWZi4iBGH
	 HxhyKyikHVvQUhtcjotptS0sN1IYJSgxRv7/wPXwgRQ0kP6+OYHtPHbiwPmB0BoLq9/mn
	 pLGWh0Oml9/jcuTEKKSm67hHUV/V3/k63Hedp/rl3GCdxAdIHARprGls6pIfhghJ7rGuy
	 XCio8gUey8755wwwO5mtQKAes7wzC0nRkzA3eZIj935KJPQ+z94ZotNw0G34f4h7AsqXt
	 nnS6f06oAM6iqcPLQI5IGKFHh6qKR7tYC/np75q3mvfEHCr26tcCdPhq9xOQFLoZc3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGncg2Gs;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D72606A6A0
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D72606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGncg2Gs
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-560203069c7so21389861cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066300; x=1798671100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8MqV1MvLesxmN3/rfUDBWuo9q4DHWGVYLjI34L46saQ=;
        b=CGncg2GsJT4wE+JZ87hHxf6TYm8KlwQO2GXs6HIj1hUFuwuDZPIrrCID6r0CgRB3pK
         3+KZBU6Yx2xoaHEr0J90AFUBTNtrXKe2w+swS1m7IcgCpLmgU/G3EIJq6sEGVAFzMvNW
         5A+tIDBGJVTmP6gxzVZb3RDArplj2nqW7IqISgBA5dJ/nC1KiiLi93gXl9JfNs+Jb9Mz
         AekLRhPBYQPY8RRsn03iwq1ZR9soWZJOAuBYOYpU3ePgwoz5k767lOwZjXHV1GLg4WWm
         nvUaQxTfTEF/1NhFbUO8Vk5Z5eyM/PGGy0yfp/DUmvZa7WPqc/sFR2ccTXh343k19T7C
         gGCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066300; x=1798671100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8MqV1MvLesxmN3/rfUDBWuo9q4DHWGVYLjI34L46saQ=;
        b=NUItLrizsBxlFg1AIQ+jOPlocFG+zIypDnWisddnUng3v6BvlX6MMqHNbluMwQammU
         KsIIulXvWjidUmBQIKrSpYY1E0Bxt6GcOQcEX/c2PphfywCTOqX6GghCOwKWRrbiMmXR
         5BPDXYNEWzwKrOSsY9aZiTXi+THISXQ838coMak7GY7z7YleLqG3THVPodAYNGU5V2Nb
         2rEu5hs+7K/5Fkg5UD6QN8fgezLuQbr01RNvds5kL6FOU0ovp1OC8a9jq33yfnRgRVn4
         wtoWfbF9FdeRSL8kcngKMKbc7Z5sM8FO1APCMYCLfv42Yy7vaDQfoLk8wBP31G4QVrO0
         trvg==
X-Forwarded-Encrypted: i=1; AL+hErE8lcL3hedy4UqC0/QcuwpJHOFEVt6u1d1s4jTPu468196tQB+/CwrkRp9YDLFUymMDPUbBmv+PjSkOlWE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTzVXz94xHgnw1j1VmvWiDwjg88Pyrn7E3u7BILZ25wKbiYuJg
	mGxynVBeSBUUpD9C7dILFedf1ueOhSdLYnsChFvsPGg41wyoF525B6sjceZWcU4IimE=
X-Gm-Gg: AZFdTZeHXYPkwETF0bcCHoKeqQbM/HMhRkzc9jlxN0oXKoX/8Oa8dzwTMtJTC/V8xl7
	ogqGHt1KT4gUkpUHXJ4Zrox8YbrkT2z5zIMtbdfbW6Xqp9aFWgsCAF2so44r9SRNs5UIgJQZxfn
	a6IMi9mHR2EJswVHSRhA5sKEoOk59HM8voPce8lmPttCoSRvWxLFIqhx1Vt/VLcOECPf8C2KzNw
	df+UJtkooWKRPqhzE17FgpdAQOVKx9fEbEVZWoTOP1p9hgHofVhYEKZ15u5QGNtN2YfWeHy7OWi
	WVpjnN50N5Hm95U20MIL+zixOyEqzDAqv4CYi1GR6UGGk8seXJfpgj/iP0dnLM6F6EZZegucgTv
	0HAlgCn+wI5nW1J8zfsUOECOfDb74bR6nDlxNq313J0xR2F6I3/gEUHvLw121nJzH1iRRkXvWuj
	OBJSK1xzONuYMK8nNqMn8VxW3IaNab8R8xGhWpFHvkWXsApljcaR2kbhPs4XK586+/l+1a9PXLU
	OYOe9yUc1WDtg8pob/dqaPQsdeW/mpAx8cti7/X+ZYTWic8xiYmrfHdkOWj5W4EfZUQYH5F6fiE
	0kZg4q9LSex8WbCFN28eJooUChKHkawLx3+7wssje654zf4SsRbdtA+lOKUH4ev6Bi6UyOwq1/r
	dUb2G824Dr2KmGNM3SsQGDXNhPA==
X-Received: by 2002:ac8:5746:0:b0:55e:296a:d6df with SMTP id d75a77b69052e-5608f4a0964mr121278111cf.71.1798066299856;
        Wed, 23 Dec 2026 14:51:39 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f5e4sm120413896d6.27.2026.12.23.14.51.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:39 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: jack@suse.cz,
	konishi.ryusuke@gmail.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v2 06/10] ext2: reject directory growth beyond 32-bit size limit
Date: Thu, 24 Dec 2026 01:51:17 +0300
Message-ID: <20261223225121.304-7-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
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

ext2 directory inodes store i_size in the 32-bit raw_inode->i_size
field; the high 32 bits (i_size_high) are only used for regular files.
Growing a directory to 4 GiB sets the in-memory i_size to 4 GiB, but
writing the inode back stores zero and the directory appears empty after
eviction or remount.

This is already reachable on 64-bit kernels, and on 32-bit kernels with
page-sized blocks.  The fixed directory page arithmetic also lets 32-bit
kernels with sub-page blocks grow a directory up to 4 GiB.  Refuse to
append a new chunk when it would make the directory size exceed U32_MAX
and return -ENOSPC.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ext2/dir.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
index de6d95d8113e..55fc953782e8 100644
--- a/fs/ext2/dir.c
+++ b/fs/ext2/dir.c
@@ -556,6 +556,10 @@ int ext2_add_link (struct dentry *dentry, struct inode *inode)
 		kaddr += folio_size(folio) - reclen;
 		while ((char *)de <= kaddr) {
 			if ((char *)de == dir_end) {
+				if (dir->i_size > U32_MAX - chunk_size) {
+					err = -ENOSPC;
+					goto out_unlock;
+				}
 				/* We hit i_size */
 				name_len = 0;
 				rec_len = chunk_size;
-- 
2.43.0

