Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798275122;
	b=jwcQZZGRl1E49i6XWLDQAdXYZaFa4WfWHVb2e6G/kEewZTyXGsZT2oNGyyTPy/DxXOOs
	 LB/iNYZPLn5C3NcCgmW4ljSAX5t0nnU43lP/hQtglYHTEiPud9+hoii+hxbZgEeFozmKQ
	 UZlXhTOeXzcI0/SRwqhFseqbEEwj6vhnxeV7gRgBPIACiTeRullIjrLuiyssdRI2k9kzf
	 i6zITR1MTW5cx0CSyHWevD1gDXUTkvm/r5xJK8PpWQDd5vZ+FHvbxazx02cZGWN6s9Lvq
	 CNeYymYXAv5D6KX5VbWN/6hhlFJBswb+ITczbhLVoxmiN5j/rL7vNDrxhW0DWd8EwWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798275122;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XurKa17qvqOWUmDEQ3novjWf4u35zWu3cFSiZxDLILM=;
	b=zsgvUFMb8fojo3DFupfFR3LW0py/XXRMDwMo/JrK8yh+PXmqmkKqDsu7JmnEBZDlrLLI
	 rp61xbMPCL1UCSaP5R/ImI6CYYMVL0Kim81DaCzkyqFDs/aTVHa/k95vpA8jL3dKxPBMF
	 hTVeRUaWPeB+9ZgVOPH1m3uWvSoxYO1K/IAYFIEBnUNk2AhwCnLZ+GeW8gAKky9SHisiz
	 gieBPD3+Na+fMhUrBUjN7kS0UeLeyO1Fl93LTILDVlj+J5cNQC4SKCQOyCsILcefYwyo5
	 XBDzpjWPSQObVH6O2j2z+Ujrcot066VbU2aDlV3qeUJvgpz7yFOANCeNhWzaTvez9TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.229.2
Received: from mail-dy2-f2.google.com (mail-dy2-f2.google.com [74.125.229.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5797606A683
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5797606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy2-f2.google.com with SMTP id 5a478bee46e88-327b1d5824fso3201979eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:52:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798275121; x=1798879921;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XurKa17qvqOWUmDEQ3novjWf4u35zWu3cFSiZxDLILM=;
        b=rUQJt+asmyJn3cjD1L7mHU61K+r0hzmQZbhI5VqCu83n/wY7eKhPv8e32AqQqPxBzI
         UdfLBYvUz53ZP0MAbLNXRvFGrBD4nWXj4ONBCLyOYMJ7tFrDWqtkeCdw1pQdE0qzu0vc
         7B3eH6ztjVe1nSbft3Cp80s943Jf+XmDOcnLgl23HFSYTCxvLPUXJtjuQlUhhiFjSzUj
         7/+lAes9uyfueDJa5V5z29PP8bLDUaD4GuwwylkbGHBl5ly0pgGrkmwG16OwjIAXR5bK
         wiEk2pi09aWIK0J8ElrVOTPa+pxHXmtjnZBLrNnVKUPi5wSTSoOv1OyZ46mF08aQ9JLu
         5Dcw==
X-Forwarded-Encrypted: i=1; AL+hErFavhLIIWbyU0gdD9//y6RK1pxXFVRk9gmsd+UYeC6ML7w7a3vRSmlucgae+QYkMeHUIXKG2+rd5Jo/MXc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIcbtX7xGtEH8be1yzGSHiK+i36cIVhVdiL2hA3RDw7bps7dbM
	e+Tx5vAd49eHqTrWQ2ZG8Ts8mTNnVqQuprZ0f6y3Fub6tT0ztXhQXvvfOC4Jp1hH6z9wWA==
X-Gm-Gg: AZFdTZfn3F0MpSXYoT3OVYo7D1beaMOPMMfGjSnJRZLCAARjadq3b2rJ+8XfOnCk2kE
	pfZSc1e3rjWm4cadwK2jLncTCsEszo/lv82hA93iLQfHHkfGz7H+60CootXXgqYts+6ZcE6E3/4
	VxAbYt0w+X9F14mjqjBJ2bTPV0W7gkALvcsqpgybuGAHpzhowMXOheZEZQji6Wa/CRnUoxtRn5y
	pXU7grUa8sETZ68gsOrWMwhKX3jO2qHpjuTLimEoNwDUtQQUi5O5qNfPGsIGeJU1VFff7eNz2OG
	OKzBtx5NZNI04yxCtW45gN++5+1FCBaEWpM7m3/YtWxDojddwRiZHviXjFviKEV6/ySyKHTPW2/
	iN8hH9Pr+Jc9biAi3XoXeJA+ieY0aIOq2cIqQ/sL6nIZhTZNymCwzBK+7EnVgcHH4R7XOa/5M+F
	RJJJzjROQgLrbMwSpgeFu7ZzHNJGqSEZh0a7sJftESQ/7f5Lar8DNMr9hRQlWNykDcJA7t39igG
	Y1a9Ll/f6/QKNBDXuBUF2SUwTOaNq2fWjggJKY0cUBn5GPnCHgKJLkZgDsygk/p4Kj0DyPiRG6f
	PqFdO9EcVkKjyY/WoNxEK4kG5MTBcXpoCC5XWd9OPIB+eTylVVg=
X-Received: by 2002:a05:7300:d0c:b0:38a:59bd:592d with SMTP id 5a478bee46e88-38b1429a18emr21372377eec.0.1798275120595;
        Sat, 26 Dec 2026 00:52:00 -0800 (PST)
Received: from [127.0.1.1] ([103.142.140.133])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm7202543eec.10.2026.12.26.00.51.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:52:00 -0800 (PST)
From: Y.f Chu <yifeichu24@gmail.com>
To: jaegeuk@kernel.org, chao@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Subject: [PATCH] f2fs: fix casefolding of long filenames
Date: Sat, 26 Dec 2026 16:51:56 +0800
Message-ID: <20261226085156.2926933-1-yifeichu24@gmail.com>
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

f2fs_init_casefolded_name() allocates a F2FS_NAME_LEN-byte buffer and
passes that size to utf8_casefold().  The Unicode helper needs room for
a trailing NUL as well as the folded name, so it rejects names whose
folded representation is at least F2FS_NAME_LEN bytes.  This includes
valid 255-byte ASCII names and shorter UTF-8 names that expand during
normalization.

In strict-encoding mode, this makes otherwise valid names unusable.  In
non-strict mode, F2FS falls back to hashing the unfolded name, and
f2fs_match_name() performs a case-sensitive comparison.  The VFS
casefolded dentry operations still consider equivalent names identical,
so the filesystem and dcache can disagree about which file a name
references.

Use a PATH_MAX-sized cache object for the temporary folded name, as
ext4 does when hashing casefolded names.  This leaves the on-disk
F2FS_NAME_LEN limit unchanged while allowing the normalized form and its
terminator to fit.  Also use generic_ci_match() for casefolded
directories when the encryption key is available, even if no folded
name was cached.

For names that previously failed to fold, the on-disk directory hash
was computed from the original spelling.  Since the corrected code uses
the folded spelling, a hash-only search would miss those existing
entries.  Retry such lookups linearly when the folded name is at least
F2FS_NAME_LEN bytes, including in LOOKUP_PERF mode.  This is limited to
the names affected by the old buffer limit and preserves access across
upgrades without changing directory entries or the on-disk format.

Fixes: 950d47f23352 ("f2fs: optimize case-insensitive lookups")
Cc: stable@vger.kernel.org
Signed-off-by: Y.f Chu <yifeichu24@gmail.com>
---
 fs/f2fs/dir.c   | 10 ++++++----
 fs/f2fs/super.c | 2 +-
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/fs/f2fs/dir.c b/fs/f2fs/dir.c
--- a/fs/f2fs/dir.c
+++ b/fs/f2fs/dir.c
@@ -76,7 +76,7 @@
 			return -ENOMEM;
 
 		len = utf8_casefold(sb->s_encoding, fname->usr_fname,
-				    buf, F2FS_NAME_LEN);
+				    buf, PATH_MAX);
 		if (len <= 0) {
 			kmem_cache_free(f2fs_cf_name_slab, buf);
 			if (sb_has_strict_encoding(sb))
@@ -211,7 +211,8 @@
 	struct fscrypt_name f;
 
 #if IS_ENABLED(CONFIG_UNICODE)
-	if (fname->cf_name.name)
+	if (IS_CASEFOLDED(dir) &&
+	    (!IS_ENCRYPTED(dir) || fscrypt_has_encryption_key(dir)))
 		return generic_ci_match(dir, fname->usr_fname,
 					&fname->cf_name,
 					de_name, de_name_len);
@@ -389,8 +390,9 @@
 
 out:
 #if IS_ENABLED(CONFIG_UNICODE)
-	if (f2fs_should_fallback_to_linear(dir) &&
-		IS_CASEFOLDED(dir) && !de && use_hash) {
+	if ((f2fs_should_fallback_to_linear(dir) ||
+	     fname->cf_name.len >= F2FS_NAME_LEN) &&
+	    IS_CASEFOLDED(dir) && !de && use_hash) {
 		use_hash = false;
 		goto start_find_entry;
 	}
diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -505,7 +505,7 @@
 static int __init f2fs_create_casefold_cache(void)
 {
 	f2fs_cf_name_slab = f2fs_kmem_cache_create("f2fs_casefolded_name",
-						   F2FS_NAME_LEN);
+						   PATH_MAX);
 	return f2fs_cf_name_slab ? 0 : -ENOMEM;
 }
 
-- 
2.47.0
