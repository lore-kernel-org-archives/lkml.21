Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890109;
	b=k/zh1+H3j5eDC6qi6YjERleBUn6fLUoCld1JIB5kC2P8Yn3JLYbh5p+enDWiBFLxpK1u
	 iImfGonKwJouOEFB20F4bIsy6MH7qBoLWUnNOHog9Rl8kNITOTzvK0U4uEsOkYLjaKJtS
	 e/frjFT++Bp7xzgMvsyoWwDfP0OZic81vQ7bbxJr6GjZ2rrySofAfCJY+oMZnygbGfPDF
	 VRrJ9283TI2mbIvU7UudYIn2WwmCL3+neGJd06ZAJ3rFtgdMTi9yJWXAQ1ADvJfPhp2vk
	 qqnFhypZmlgWeZXgcAEEy2KJpxWZ6VrIRvr9bpMqyBwUvkUdLdY5kh9ej2gpa164Lsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H7Qnx8UaJO93twWX0BZHALvuAEszm7Vhcl1t5M1LyjE=;
	b=lm8INXQ4MrYRtxpel8oExVZlwFHcGhSfONgXuMGm15rOxXTCusoM2C5UTnyzBTSY3wRX
	 B0ahMNHIsAVWqYaafzToGSJm+qbGUN5WEF6g8haAXvydJrXuM/0OVuYBWzmv8DY1uzg/q
	 Am5Rusq+IINSLfIxbaSqUD3f3plkOgjSyHUiMVevYxBtCt3xU01YhjATB8OR70AY5r8dP
	 DM9I1hVFtfd0dtgdqroRbT891lSmEbXGZaYT6BzbGNtEuhNObwdtE1zMvaWonbW+y9tI2
	 pOK2njdRZCYZjGXPDl1814O4VPZllRtTG3h1+6Yh31JmTrrq5oeVNWa8tHs+3wDGn9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOKmJ8XZ;
	arc=none smtp.remote-ip=209.85.210.194
Received: from mail-pf1-f194.google.com (mail-pf1-f194.google.com [209.85.210.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99334606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99334606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOKmJ8XZ
Received: by mail-pf1-f194.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso376445b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:08:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890108; x=1797494908; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H7Qnx8UaJO93twWX0BZHALvuAEszm7Vhcl1t5M1LyjE=;
        b=pOKmJ8XZuzp9/DnEZtNtzmMPAQT9W/96xeelIxo7ssAao4uyEKzZC5gTGD+7f2A7Mv
         guU2U3scnUeJcUtxXJOtkoKghvmt11fJt6nq3el1q96mb1jyAgv5cTDgsJWZBKpZhltB
         rIqXPqwmvK6U9+T0st6vLQ7pI8eD8XSxNNXXVAzwE7mliRcc9Ij/ZDfsv0wDO+72kb1i
         lZpvPJs3BP+tYJgghngYqN3YjwnpI6zVS+XmvqU3IjCiYwM0G6YiYCiF++82Jv/COM9w
         pcV/IupeR7hhnaSydnY4zK0EXYT84EPI1nav+HSflfSkh9VaVZ7PmIzerdvUnYQ0AOID
         tm9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890108; x=1797494908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H7Qnx8UaJO93twWX0BZHALvuAEszm7Vhcl1t5M1LyjE=;
        b=GZmR33o5CYs0DDWBWuLR7fTrBBbyB8JotY99HwpSQn/YFFd4NpMxhcJgjW86FuVizJ
         ES4AvwESsyuH76Rso6SRhWdwxCEfPGYqR+SMjjV06yV/AKUL/myCq5RMIvZ9NCBkQtRn
         ilTXGj86e2BfK3vd9930SUZDiRhkBOUSqz+ASic87Jwh80XOIFOVgBviCUEurgo2IL3f
         ODX/KEb7XVJ6jd5eNLQYTikCP1i9JTLl0UbXbAkC6C9qlvILV4cAFWApkBq1XJgyScv3
         9Do80kL34trBbuPgzz/0kmLr5eSJQ0TEt5aV/YnoCnCDLm32pTfhEAr7V82JKEwwnbQ6
         UaQg==
X-Forwarded-Encrypted: i=1; AL+hErH71s/dKojSnxHhJhy/KfJYXmQOI2wUtmQZgNjarVsqHVQEwnsc+2eaX9VyCgGLOoQjFpsURbOzJBGdCpM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzA5DavDfgOK/kLHWVrAxr9UDb4Put9JI36Knp3yFcc9d0RLK3
	ayaxRnmRYy1sK1i15aZVH0PXI9JlAslE2YOcELcqsdmXGfzs9U31Q0Wg
X-Gm-Gg: AZFdTZcI7YNopgKJT+RsoW73C/0ARfY+AIZ0x0QZ6gkwg1W9XUWAwS0gUd0v9JGL7yW
	QJtOuVgEtYphrGXqu2zbUUuBbV651NQaF00apH29zbC8hofJr9//LAzDmwM6uH9vayiseKfKd2n
	YB4yR93w9sXlhgI+S5Qy1EMsxSkfk8UfNZ7te3MQF2npXpeLTdOtl2ovDGZM/g/fQBrsV5AntRy
	Msz1TbJn7IaE0oOCNpYn6SF4JrkkKK/GwhZe0QoCdE8oLYKlJnhaRc4wtYJ0mzFfP5IuETx03Ny
	JGi6GH/1SmX0X1GJVwsUluGADjtAFjTyJuQxSU7gktjd01FLy3pxkYr8/aU9h20+YzOsiH4HMYI
	7WTfpnku9iqHZUS6cMj37WCptYWotAouYeagqlGX58ZJC/iXmqcmDKoanaABvYflnTm9gTERbkM
	pcCID8eA2DE3cwAPX9Q96KQ2oZBtFTTHM8to90mOSXdfmJa8tUAHyjHGAWZgQ/4/ArWr5zdOJxL
	ITLna99MN8ky7FZzupcw5x43EkD60bII26ehsKuYzy4oVvc3W5Egj2NjuXVzaTu77Za+HiRLU4Q
	rYguGYyjnut6dTOYEFoKq+MlNw3VmCxfTR9Ay/r+Lw==
X-Received: by 2002:a17:90b:33cc:b0:3b4:1d3e:3d5b with SMTP id 98e67ed59e1d1-3b89d1eeffamr1475245a91.28.1796890107987;
        Thu, 10 Dec 2026 00:08:27 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e65a03b286sm1382704b3a.6.2026.12.10.00.08.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:08:27 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-f2fs-devel@lists.sourceforge.net
Cc: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-kernel@vger.kernel.org,
	Yifei Chu <yifeichu24@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/3] f2fs: don't hide a failed symlink rollback
Date: Thu, 10 Dec 2026 08:08:19 +0000
Message-Id: <20261210080820.538533-3-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210080820.538533-1-yifeichu24@gmail.com>
References: <20261210080820.538533-1-yifeichu24@gmail.com>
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
