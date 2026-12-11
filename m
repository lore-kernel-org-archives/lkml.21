Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993304;
	b=i7GDzmKWp32SCFlXQbNqIMqnVP4cBoiXITNi1mEi7RKYofdMruey3EdAOGUk9TSalxjQ
	 zgLATlputQGysL+BySt82ILJBh+WxDI/Mtj2oDNgwIf2H2S1WGX97vNEIwk+pTjMuCk0W
	 nJXidb/q++bj0fkPEtnQeZ6UAKtA6WXe4lUbTjZVD/2DpATOcLxRTaE05gwhLezcgv9fI
	 b1mwCuXfA9697+1c5KgTw4SrIo/AN9Je1bu8em06dzgEB2b15B+k57l5Mrz/Apdt0Jb8x
	 abInTZJh+yi2OIbGTGfj63aSsZmZXCy1VkLntFprJa0DDuIgV6AZiAeseI0jwIoETlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AeBUba3Ry8aTshJlwsc5SKTOodLR3E+RLfegvziNOGg=;
	b=h8mVGb+ry8mLZlR8H2Q4XyKt28XiFnJzdD8VfnwWsAwgcCmxUe+h7UgaNzh2YAy3iBeK
	 uXYjGj9DwEMDuNH6Gl8lpoyQnlITFYrsdHP4RArY7bxuqIyJVdlo17oUA/ePv7RgQ1Byv
	 G9q2+MrWTDqwDULmUABctk1ZNb5VtcjOfBdJA6QpvGB1PPVxnPy6LTJafv6VG1GYLXi/A
	 NlTggXfqIHEKw9ta18mWFw/zyBEDjVe0yiiOaXYCFmCru7MR43+6dGUg2fLpGpeIptyxZ
	 s5KFfYBb868C+ea9m71bGp2I9o4IgqDt4WBd7PzRcYa5Is9C9UqXh6SJWLhP+F8Sj6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpB9jYjo;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E078B606A338
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E078B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpB9jYjo
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-cdd9779aac8so209067a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993303; x=1797598103; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AeBUba3Ry8aTshJlwsc5SKTOodLR3E+RLfegvziNOGg=;
        b=UpB9jYjo/tcO8r6ESp9Sce9B94BMOqI/PoOsJdKDxMfUn+SSmboRjJmLO+yEMRoibn
         u4Dq+3qXfrCuGtJM/sRseojo7LwIYOr7D09vgWP8oSUKgphsgMRqYvkKhEflTt0GJ30A
         tT7IL+N+kX/xTzFen9Bbv2Zt8goZf9vgJ9ti/WLQS+4dK047rIOFJfSA7k8K1iWwhkug
         GFBAhiJp7t5dHqS4TxduOJzbZO8RYt3ohOzHzHG5Ru5q6SvGvwAla9v6fXH9QGQFTitO
         7KD8RKZV1HPKwIuaQxkCne4yYZcxXYbceXrw5AYJe+FDCvdUfqvlIJgQV8w0LDJ5Iloe
         GBKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993303; x=1797598103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AeBUba3Ry8aTshJlwsc5SKTOodLR3E+RLfegvziNOGg=;
        b=ydLVbSWerldAdp7P8hZftnRvl9lP48Ne5G9n+NH4Lt85L97bKcgobXzvLnNCDB2cZc
         XLxcn0KH0V/Un5YNtCGpNwUc+TKazXzMu0/drK7NUOgm2ZAZ8RtzcmgeSUhWSoElAEPK
         DT6Rx9uXsd0j/93tGPn+1l6d48aKaviq0zzy4iR0gEFt2AGQu0ZrajrT7pk17cwwJaFw
         AyL0oM4FItWsbYRv0SAKGBWiDL54ntWL+PgkKBz3vlMc1ybqp7eawsgHJ1/Zv5k6iTR5
         FYE8ttwiZpUUhCg1x4EsfNNYNTJ32iI8FLBuKY0qxy14GV2QyVDNDz+Yibzd/wc60tWb
         bAfA==
X-Forwarded-Encrypted: i=1; AL+hErF4d6VT9kawSxDdHqTjgKwurQFeHNW2mH25+SiPleQbSCQiYyDyDvYVyBKQc4jujaguCMimvUApVBQh5mU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Cg/T8eU/c1nRjdaVk7kONq0uD++XbTMOauYUdmTYONnQkYfvk
	U7PISS+IrSg9QpJ8+nK057Z7cPkQ0h5cJXysDApOJ314zsqA9FD/dE12
X-Gm-Gg: AZFdTZdEYwzmlhoP6/QqeNjbSwHlHZAOeVLO7H93vJez7rACmtDTnvcs0AgEl0xa3LG
	N3RPRG2AIGbvEotecfFCFWOlKzSIwH9o/bqE9JKoGnBke7cQUgkfvew7hHR4Rijx193LdHDknb6
	9BvVV1PE8qzBryx4jCx/RfT85AqleP7z9IMFC8+Hdcl4HkqNL1oo+bnx64RheL/FhkRK61lxg7A
	DYtKTWenonL9Zr1b1Zo3dQCffctNpAdbka7faO7p9+8R4RZUW8UspDsoI9MvJlVSRgEYQl7dLsA
	FOk2/4eD2LGZQXvJFNBjvOU+HaLkQObimRxKMnqnq9rjIjNBb2oqVOTLEFLDXlWhyVSiAzvO1vM
	mQp/X1FbS0pRpdY6gINixEeNoLP4l63PXNR2zK8GEVlj+irdgCiZQcRginfqho9W0GqQ/UkC1/M
	m89GoDuYLT+8n+WaqJ13rQKMLv5DqJiWV1Y+JhkZR0810FXtTFU9LAMYuA+mP41XziefWKAvCPE
	A3EE5dZnuJXrgpWNUAJWqi4fZ5YO4eW+SKfaCghkq/PFze414A9PVTUSCXyYqYPxsDuNIcTj2d8
	HADkFKqE7GOmMyD3zJhabEQWgvOgbXTVudpi7EtITg==
X-Received: by 2002:a05:6a00:14d3:b0:8e4:342b:5f12 with SMTP id d2e1a72fcca58-8e7c3fb2dcdmr2562328b3a.1.1796993303270;
        Fri, 11 Dec 2026 04:48:23 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e8be0859casm551981b3a.27.2026.12.11.04.48.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:48:22 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-f2fs-devel@lists.sourceforge.net
Cc: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-kernel@vger.kernel.org,
	Yifei Chu <yifeichu24@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] f2fs: don't hide a failed symlink rollback
Date: Fri, 11 Dec 2026 12:48:13 +0000
Message-Id: <20261211124813.719943-3-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211124813.719943-1-yifeichu24@gmail.com>
References: <20261211124813.719943-1-yifeichu24@gmail.com>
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

When page_symlink() or fscrypt_encrypt_symlink() fails, the inode is
already linked and the dentry instantiated, so f2fs_symlink() calls
f2fs_unlink() to take the name back.  The return value is discarded.

f2fs_unlink() can fail on that path: f2fs_cp_error() (-EIO),
f2fs_dquot_initialize(), a failing f2fs_find_entry(), or
f2fs_acquire_orphan_inode() running out of orphan inode slots (-ENOSPC).
When it does, the directory entry may stay behind, pointing at an inode
whose symlink body was never written, and nothing tells the caller that a
name was left over.

Observed on 7.2.4 with the f2fs fault injection points FAULT_PAGE_GET and
FAULT_ORPHAN set so that page_symlink() fails with -ENOMEM and
f2fs_acquire_orphan_inode() fails with -ENOSPC: symlink(2) failed with
-ENOMEM, the entry was still present after a remount, and readlink(2) on
it failed.

Keep the error of the operation that failed -- that is what the caller
asked about -- and log the failed rollback.  d_drop() runs for both
outcomes on purpose: d_instantiate_new() binds the inode to the dentry
before the rollback, which makes it a positive dentry, so even a
successful rollback leaves a dentry that no longer matches the directory.
d_drop() makes the next lookup look the entry up again.

Fixes: a6be014e1d28 ("f2fs: fix error path of ->symlink")
Cc: stable@vger.kernel.org
Signed-off-by: Yifei Chu <yifeichu24@gmail.com>
---
 fs/f2fs/namei.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
index 4f93e1e..451a0ed 100644
--- a/fs/f2fs/namei.c
+++ b/fs/f2fs/namei.c
@@ -717,7 +717,18 @@ err_out:
 		if (IS_DIRSYNC(dir))
 			f2fs_sync_fs(sbi->sb, 1);
 	} else {
-		f2fs_unlink(dir, dentry);
+		int unlink_err = f2fs_unlink(dir, dentry);
+
+		/*
+		 * The dentry is positive after d_instantiate_new().  Drop it so
+		 * the next lookup rechecks the directory entry after the
+		 * rollback attempt.
+		 */
+		if (unlink_err)
+			f2fs_warn(sbi,
+				  "%s: failed to roll back symlink (ino=%llx, err=%d)",
+				  __func__, inode->i_ino, unlink_err);
+		d_drop(dentry);
 	}
 
 	f2fs_balance_fs(sbi, true);
