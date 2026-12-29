Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570612;
	b=sUn/Z3RPzBzmyAsqTcnA47ggYxJZgSbkJUK3sAXseJgiu5+1g+YCG37tZbFjjmdTvVuL
	 EOYPNyNJnilFkkTVlx7TcICFsY2dzmsvpOs0p+S9AeR6vWPc2K73m2r/9dzoN1YkOSybb
	 XorS8QJ+QcZuF9loLuVxAKnGQno21YGq+wOdeOwNnRgpntw9LzrxqHeShPGiRuaK7K64H
	 FP6Fqbm49e8lukiD3pI+R53qHuCNLT8PktP/T4uIu/D0OYut/GUnGaxq2y1Xu93IzmlE3
	 +q+cDiIR0amczXSDEYdchqa5IYWAgbdfzo9P5TfymLdtC72w0ManZ6xKcAlqzITuirg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9Mv1OB1FzdDdW99d2ZqO492SQ2BZYJbZ6FS3ziaXE2s=;
	b=YwUfXHRJGpapGPdOFkEqlTfVre7hcQ1hb6X1t+wjTCg8v7tlwDvkHmB+j76tw4B674F2
	 +uyxz5nRi67Kk1silS9UIcoNBjAaYOTRfGJqOXrbv8CGhvEMkNSJBVOZcyVheCrHKIL+H
	 Kfhd+Dx32gEDctS1q5Q5WQdu0JNCEhr9AWXpLXtFgrUxQRyQ3FHSNlEjr+8aqEuGS63Im
	 78lAYdQvRfLzx/BD14tKCqc8e4aXAcrZLhNAQT8pC5Ok/Qhzo11NhCD9f+6MvCmuwjPka
	 QtqIlzbu3cSP/Vm2JrMAlp1mOPRViIQlG9kGO4sh0Gx0SXkkzXs9f79Av8v+ZsAmYEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXiUJpGp;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC1D606A686
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 18:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC1D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXiUJpGp
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso42386705e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:56:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570610; x=1799175410; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9Mv1OB1FzdDdW99d2ZqO492SQ2BZYJbZ6FS3ziaXE2s=;
        b=oXiUJpGplCpdVakTYuhQSlCb+FlWhsigGPygv+5nq+Bwdv8+Pzyf0yrZ7AG2bYmXX9
         bINeuvIRyivFXPtFBBj4wj2M2sn21ZS4IVPy2hpHvBaowsIoNNzdxmGG3Bc90XFBF5Po
         OeL6k5pavEQ91xgV+oHQsbs3IVCk6XA2NVjegZ4VhFIzk7eOpq2hqxnH75Uf/cKT7nRJ
         ENjiZJgwtob+d40rBXdtYlk9yAwN2m31RrMzcqm0HwiJrqrZ6uhdXzAI72loZhijeGA6
         xsFnCYw2z3xIkR4dnRzpO+r/IpTET52nlOQk6b6cbWcitIaff0J9VBnGDdXCI0wNlX7+
         Ao+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570610; x=1799175410;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Mv1OB1FzdDdW99d2ZqO492SQ2BZYJbZ6FS3ziaXE2s=;
        b=qv3GEtuPG+MvulMAO/LpcB/EAS6f5DXbTmCkbiqeysRZQM2JUWWfkK/x8dSYePFk5i
         /syaRa/y96H512qHnTaVb6DtbJ4ALvJveiqg5qy9WbNZPfJXLPKCN/jMksbtbym+O0IT
         0KHo5/Gh/CM8y4fz++OM4RKmTpsL7eYVCgdhh2ZWFxQgfH1gpRo30kHZqiiQ+zrfE4f8
         VJImVxd1PAm8dvdcVFq2ThtSPWG6ER98dC/Jy+Fw7aTHbyLSN0GglZYE6gLU6wxRl8+S
         an/8wAWDlu75EovNTOwzyv9LjRbswF+ZQl0U5C/iDDfzb8nTrqBlhpx3162xbNQa2LC3
         xQ8w==
X-Forwarded-Encrypted: i=1; AL+hErGA+VdI2ndb2hiII3rkV/uBcsYHeHDpaHJ+LG94v7vZYWfHiQLYDFE983Q3sW/CrHah+mO3BouaMyRi8pk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGH6vkhLJRetJi6SfPW2f/jWIHkjCXBCXu09L4tGJhZ6oNegj2Z
	mtuSyZevx/94qqUMCW+ZB+rAOfUSGok1USq/8rIOMEX6Wa0rPvcItAY7
X-Gm-Gg: AZFdTZffBVfvxhvgw4xXPF7CkLDxCLdM+XSy2nfJS2eiOFRCbO1uVK+SGyXkPrO89/G
	KGQAr6mjIObUaAMbtrjBHrtMpnLuGGRlPfWpcythWm2bp7F6PxRgCHF6Auix/SOdHKHUZwvmv2W
	0WehtUubuh444pMihXUw+isF304vpXvLM38vkiKUzk7xKlnBnto3KRYL5PyROVp90LjBlo3BkD+
	cq9k0Y+sywZrOnzAlomrVmNKSV0s7T/tOqagZGyeuzcP9o074PBy+uu88TbJ0lrwXzr0qaWZUiE
	7/Lz86OPZ5Xuq/BCwIMOZ1NA9RVp4gV3yGRanvhfu6miVnSBwc5E7DdSUIJG8wlSwyxP/sjI3ft
	497WVJxp2lyjxDGeYYytzQLnHG1Rbi2qS1QoY4vvGcOakHn0V9uTo9UwlatO5b0PFXTDloFyFBq
	KgI3fWqyBP8cs5Hc4GqOa1sMGwGVteBQiKvG0b93XT1pOEjFUGM5kSEda6Mmey/kwZpfbJC8x8s
	STP81QCBWCl26EtC+UgGG9EayVawQUIZhS4hb7elG4ZfZFeZQ/iDH7Zj/+ogA9PVLAGbxloNXRv
	2LEuwNNiQX/pQBkl1RKxoqIrMT4yjkjkZ+2G+K9cpU2Id5e+nrRr7buR6EYqBEtXxYCUlwY38mI
	1HFlMXURpfNFHPQOjUC56BmvcWCk1acQl
X-Received: by 2002:a05:600c:a47:b0:4bd:b99b:cdc4 with SMTP id 5b1f17b1804b1-4bdcf85bd9cmr409953355e9.2.1798570609924;
        Tue, 29 Dec 2026 10:56:49 -0800 (PST)
Received: from localhost.localdomain ([88.239.134.139])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm860971655e9.13.2026.12.29.10.56.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 10:56:49 -0800 (PST)
From: =?UTF-8?q?Ey=C3=BCp=20Can=20Akman?= <eyupcanakman@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Showta Ishizaki <zakinko@snowrabbit.org>,
	sulamufor <sulamufor@proton.me>,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/5] fs/ntfs3: prefer the exact name on a nocase mount
Date: Tue, 29 Dec 2026 21:56:39 +0300
Message-ID: <20261229185643.78326-2-eyupcanakman@gmail.com>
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

A directory can hold names that differ only by case, for example Foo.TXT
and foo.txt created on a mount without nocase. On a nocase mount every
index search ignores case, so a lookup or a delete can stop at the wrong
one of the two.

If they are two files, "mv new.txt foo.txt" removes foo.txt and then
fails because the index already has "the same" name. If they are hard
links, "rm foo.txt" removes the $FILE_NAME attribute of foo.txt but the
index entry of Foo.TXT. The entry that is left points to a name the inode
no longer has.

Compare full on-disk keys with case again, as before nocase was added.
For a lookup by name, search for the exact name first and ignore case
only if there is none.

AI assistance: Claude Code (Claude Opus 5.6) found the bug and wrote the
patch, the tests and this text. I reviewed it.

Fixes: a3a956c78efa ("fs/ntfs3: Add option "nocase"")
Signed-off-by: Eyüp Can Akman <eyupcanakman@gmail.com>
---
 fs/ntfs3/dir.c     | 6 +++++-
 fs/ntfs3/index.c   | 6 +++---
 fs/ntfs3/ntfs_fs.h | 5 +++++
 3 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/fs/ntfs3/dir.c b/fs/ntfs3/dir.c
index 501fbdae7..bf00f91e8 100644
--- a/fs/ntfs3/dir.c
+++ b/fs/ntfs3/dir.c
@@ -305,7 +305,11 @@ struct inode *dir_search_flags(struct inode *dir, const struct cpu_str *uni,
 		fnd = fnd_a;
 	}
 
-	err = indx_find(&ni->dir, ni, NULL, uni, 0, sbi, &diff, &e, fnd);
+	err = indx_find(&ni->dir, ni, NULL, uni, INDEX_NAME_EXACT, sbi, &diff,
+			&e, fnd);
+	if (!err && diff && sbi->options->nocase)
+		err = indx_find(&ni->dir, ni, NULL, uni, INDEX_NAME_NOCASE, sbi,
+				&diff, &e, fnd);
 
 	if (err)
 		goto out;
diff --git a/fs/ntfs3/index.c b/fs/ntfs3/index.c
index 520e5a9ca..e09759ee3 100644
--- a/fs/ntfs3/index.c
+++ b/fs/ntfs3/index.c
@@ -27,7 +27,7 @@ static const struct INDEX_NAMES {
 /*
  * cmp_fnames - Compare two names in index.
  *
- * if l1 != 0
+ * if l1 > INDEX_NAME_NOCASE
  *   Both names are little endian on-disk ATTR_FILE_NAME structs.
  * else
  *   key1 - cpu_str, key2 - ATTR_FILE_NAME
@@ -48,8 +48,8 @@ static int cmp_fnames(const void *key1, size_t l1, const void *key2, size_t l2,
 	if (l2 < fsize2)
 		return -1;
 
-	both_case = f2->type != FILE_NAME_DOS && !sbi->options->nocase;
-	if (!l1) {
+	both_case = f2->type != FILE_NAME_DOS && l1 != INDEX_NAME_NOCASE;
+	if (l1 <= INDEX_NAME_NOCASE) {
 		const struct le_str *s2 = (struct le_str *)&f2->name_len;
 
 		/*
diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index 4bedb6684..41545a21a 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -792,6 +792,11 @@ static inline int indx_read(struct ntfs_index *idx, struct ntfs_inode *ni,
 {
 	return indx_read_ra(idx, ni, vbn, node, NULL);
 }
+
+/* KeyLen for a lookup by name, see cmp_fnames(). */
+#define INDEX_NAME_EXACT	0
+#define INDEX_NAME_NOCASE	1
+
 int indx_find(struct ntfs_index *indx, struct ntfs_inode *dir,
 	      const struct INDEX_ROOT *root, const void *Key, size_t KeyLen,
 	      const void *param, int *diff, struct NTFS_DE **entry,
-- 
2.47.3

