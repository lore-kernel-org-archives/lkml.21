Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570617;
	b=oCaXzzRe7GAuo8HYvm2PyBluKR7Mv3ulX0XEm561UHa7D+kWWA20c3ifzcIgdU3AA/23
	 ln0wAaVdFr3nCla0t8FfbdUpUYnpHXWKzP0pyIuqNFLBZkRv8xAdq5TvNQc4wOd7sIQ/n
	 vjMl0lmOy2q1Gdk7Jzjb77eX0u+IJYAkzOzOudLF3Tdti54jbYXBg6X32BuWzbUfOvZEy
	 OJxNkjhZz3bFp0K+szh4Our3PVbWaqCzKt/VWmgbXisaG+q/ZGWtzxFkU3zdwJWgqga9g
	 J15+XGG+2vqtbRSe8a5Bn2jiOj6w3oWzp5qCuxD2uihmZfW+pZK2Xnd/TX8d6T9/2Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=a3PRpheTQz8KMn7X7kDgrrkZYWdoFmujASt0oZBemHA=;
	b=XI0NjC8ludTiqc8CJMt1GigQGdnU7PFbtIEAhmZbh6afu63eUhpTeZKbrLE7/dzhbyTs
	 OP425Po8ORJPaDM5+SCiCRkoYkt9FilMvmulveHJ3qt6qJOCZCA3FPT6U4vlKB6yz4okh
	 O/WpxjyzSWA0glzAl1nCIxB/jwO6iNM08PqUt+HokiXAG+f7CI73NQej3YiJCku+iuKiA
	 d9VQt4G+9iC6/i08Wag3qhFLGlJN9HeieduAGZ94I2+gODTIWNKExpILEQeJSq7vdKsts
	 QO1M+BTQdLoFywymQDLTkVbis4ddswzAl/SUdx3pXNgumO5S/rkUgiOfzlkUn9HGyIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YzoXUE3E;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE09606A690
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 18:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BE09606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YzoXUE3E
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso57088995e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570616; x=1799175416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a3PRpheTQz8KMn7X7kDgrrkZYWdoFmujASt0oZBemHA=;
        b=YzoXUE3EoZRmWkcKWTEeTXuy1YoG3db8ukbyx1dq7YjSSEAY58aPOUHj4NTfp3G9U7
         fhk1uO6yLnFbAtFVjM865R+hjPp1IEFGTffETre8pufuGiGHsdqu4ovJOi6mXCgJrAeu
         c4oqHZesh5IzCrVm7v+bDIpFcdFbSzvEEUNIDSDK0KsbQfqzm5RLh183/llYhZCBSb0w
         ++QJq5VsStR3NtJpF2CSMCMBr+6Ppx/h1EuJVjamx/Z1C8B1XiH2aWDdXvhAFRPN2ibe
         BL1MdXjAAhf/GOFbamvVS01jXNgFr5yBNeb/KvkTfz418Ja5SIjdOd+gJxzqO1oio3gi
         UmQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570616; x=1799175416;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a3PRpheTQz8KMn7X7kDgrrkZYWdoFmujASt0oZBemHA=;
        b=fE5U3avNRwMcsp23s6PMSQvcsMvIBN84fIJyKZTW7DMW9cZfhRkMiQYx0w+bBrvReT
         XYv7ShQMJcCohLINnJ0tq3b/aEbf7dlfTQAu1XH5fwTZuMcOCMNExxaYNI3qBeWBqvBY
         OKV7QPYoi+I/g10kNjMbQ8KIG8wz1zzYbZZeqRdhcN2G/tVoywZvLwpZNSqMvXPDBFQ9
         FTQ/35lNEluvJOWHID068lVfqajKCe8LjG5flYP+92OXSBenNT637flySG+VWWAuzn75
         6ZLz7StqX32beISDbG8xHNiUbU9D9XF2MFYEEmin0+qafOvdudV0zWBGElSqI6H1mvtv
         hlFA==
X-Forwarded-Encrypted: i=1; AL+hErESw9ZKcBQ6HbbrT2L8e4xBctHmbZXFYpq1aLgljRASnb/1FN3rzP/DOtm4nr7R+dQjcAxoXUjHC+AnMB0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqpf4Im7xLAlAwrYpO8AWEfk6pFGk+367MNu+a4JGd4m6fOLBB
	moyAZyWm4yVRvsz+QwzJwZvzIquGrdYcVwcNvOkXXqfsyqYwFX++kuHE
X-Gm-Gg: AZFdTZctlDpm4A21dsr/qTSa2bvlGshIkwnU58xmdOENYCcAoWBrwAfJfpVS7Sow1H3
	3nbdLit4dECppDRmdCz70zePiLLe1pbBAS72SfrPTOvD8GYLD2J089UbS7l9ZQLxvAhvc3CnAcF
	h2w3LP1dFiBWPrTk4XyR9jJnYrfcwBed60N2nSC7g4bFfcVg9e6N9VvoeYPH46mPDI3WDyDUxwL
	0aTdUs01sgDVlu4eHUaQbMOx/PchnN2ConhDvrhPwgpm1RMXb+jUOZ/7dEyjsqPqGJ10b6vn7uO
	tohA7Eu/YMkv8WhsJFWapH+s4Q4X2fhjIEOAlJIxzsqyCjMEJwBbediLdrXNinMEqtq/BHtAlPv
	+RUrCMO5zaTm/AYnc5n4aYUvxu8ULt36MHRyOrjWKESXXPG6zSPoFIuNn+PnuqxltctlJ9LnGpU
	HDTur10D7dyBSvVTQgqAoN4QMqoaSmWpcX75TZI0o42DwzNQFSXqZJc3CyDla7nluZ1rRwnZuy8
	XyzLQpgmpNXqP1BrjnfFvs2cW4hHmsQCT4EcpG8V34Fdb1hQl3qBET2XrcIDkfOgf5qVIIyogyt
	wv9/auHTp4W25Y6n5BSch0hFUrcRcvChcYcyLiVUCbEiEPn7ROMYVNGbVkjO1Y8gYnkQZMzMWhX
	Lee2NmZGs3A+ofnVlSYB+W+2687j5o1yX
X-Received: by 2002:a05:600c:83c8:b0:4bd:c650:f6c4 with SMTP id 5b1f17b1804b1-4bdcf8c6e6bmr390300425e9.14.1798570615716;
        Tue, 29 Dec 2026 10:56:55 -0800 (PST)
Received: from localhost.localdomain ([88.239.134.139])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm860971655e9.13.2026.12.29.10.56.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 10:56:55 -0800 (PST)
From: =?UTF-8?q?Ey=C3=BCp=20Can=20Akman?= <eyupcanakman@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Showta Ishizaki <zakinko@snowrabbit.org>,
	sulamufor <sulamufor@proton.me>,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/5] fs/ntfs3: find uncached files by their 8.3 name
Date: Tue, 29 Dec 2026 21:56:42 +0300
Message-ID: <20261229185643.78326-5-eyupcanakman@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261229185643.78326-1-eyupcanakman@gmail.com>
References: <20261229185643.78326-1-eyupcanakman@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opening a file by its 8.3 name, such as ALONGN~1.DAT, fails with ENOENT
unless the inode is already cached, with or without nocase. It also marks
the volume dirty, so the next read-write mount without the force option is
refused.

The directory index has an entry for the 8.3 name, so the lookup finds the
file. ntfs_read_mft() then skips FILE_NAME_DOS attributes before it
compares the names, finds no match and returns ENOENT. Compare them too,
but still leave them out of the link count.

cmp_fnames() ignores case for 8.3 names on every mount. Do the same here
and in ni_fname_name(). Without that, "rm alongn~1.dat" fails with ENOENT
on a mount without nocase, even if the inode is cached.

AI assistance: Claude Code (Claude Opus 5.6) found the bug and wrote the
patch, the tests and this text. I reviewed it.

Fixes: 82cae269cfa9 ("fs/ntfs3: Add initialization of super block")
Signed-off-by: Eyüp Can Akman <eyupcanakman@gmail.com>
---
 fs/ntfs3/frecord.c |  4 +++-
 fs/ntfs3/inode.c   | 10 ++++++----
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index 89be42459..dfcf60ece 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -1679,7 +1679,9 @@ struct ATTR_FILE_NAME *ni_fname_name(struct ntfs_inode *ni,
 	if (uni->len != fname->name_len)
 		goto next;
 
-	if (ntfs_cmp_names(uni->name, uni->len, fname->name, uni->len, upcase,
+	/* 8.3 names ignore case, see cmp_fnames(). */
+	if (ntfs_cmp_names(uni->name, uni->len, fname->name, uni->len,
+			   fname->type == FILE_NAME_DOS ? sbi->upcase : upcase,
 			   false))
 		goto next;
 	return fname;
diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 1f1fa108a..4257d9923 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -220,13 +220,15 @@ static int ntfs_read_mft(struct inode *inode, const struct cpu_str *name,
 		if (rsize < fname_full_size(fname))
 			goto out;
 
-		if (fname->type == FILE_NAME_DOS)
-			goto next_attr;
+		if (fname->type != FILE_NAME_DOS)
+			links += 1;
 
-		links += 1;
+		/* 8.3 names ignore case, see cmp_fnames(). */
 		if (name && name->len == fname->name_len &&
 		    !ntfs_cmp_names_cpu(name, (struct le_str *)&fname->name_len,
-					upcase, false))
+					fname->type == FILE_NAME_DOS ?
+						sbi->upcase : upcase,
+					false))
 			is_match = true;
 
 		goto next_attr;
-- 
2.47.3

