Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372518;
	b=yiJ+9WHiW0KjMaHszDG/hrvqICwrlwxbbNMjEOCzRZKPrgnKhDDL06k1AnXpOl/rcaY3
	 0bUxdnwZeyZ6+ARhuEC75/dqzFk16rRV2YaVbIsZBeNbJYBmTOzp33bRHmLXKygMYSzVZ
	 mtj+Hmyz4oOdq4ugq7XqOMjBPLrVOxgNkfEO92CkGkVG3nxwZ40t2mXDxqQBH1S2+Pknp
	 ktROmVGeJj4rSMRSS3X99CWIA6EBl3ZCjAp1X6mecyUa2XEdNtIA+QAVh1nkjgLiGOXQs
	 bNXj6RHW54NDPxG6qT1RfFFLX3RBfL1mjaAjk3fLnXCDNBgnpiVX9GDgEEtuEBJ6ZFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cz1jSJXEM9LNGz9uIox/TaMqDTPzBLDO4CP04/M2kPk=;
	b=DsqSqPuopCCry2bk/nVxfH+t0+QPxN18pYQ3JCg8MUMVSK4jPs5sHm1EDGUaL+AyPb0d
	 lw1N+BteacUKHoHkR0txdm+5oDT68vxCqE8dRXDYknp+cwRa5UDX9G21knVICvcnlihes
	 gsyja0hdhddPEukWoFMJ/FU29s5whjWUhjUNxW2Vo7NCy8uJTCPmsc8kED1GQge/cj+qu
	 0wQrfV/6ZOq56KMnfpmwaBvh9gTPq0KC/s8NP5oJqsJQu59RWqwPPeFpZDL8kpxHFhYc9
	 DLpj2oacWCJ+GNHhkJV4CxtPBG1vB0TIbSN9Ofk4ZipKakac/G9kssbySroBjWWMtMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yC3uCOhi;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B9E4606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B9E4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yC3uCOhi
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b4be95e0aeso141779a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796372517; x=1796977317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cz1jSJXEM9LNGz9uIox/TaMqDTPzBLDO4CP04/M2kPk=;
        b=yC3uCOhiTTwN2vyb91Zwp/6xKekjKUIRkeVZPI4rqncA9PG0IsYg76dYgYvhBKBc1d
         h/X8pBqTfN/HSZQ9bStapo5Gh6JPzu2LVmZ0D0DXp4TLAeuAGO141mqOV0Z1wd7HDDbW
         /AWLQUa+8BKZfJEkXMg738izWb4XdVwbqE+3ohcF58texNVa12Vp92sXaXrtgAnFOH5m
         KIK3BuFKuyM0A0456Br2xfBC4uxMOmvORpLf0BVRjmVApoZYIK5ZrjI+4Yf4ewe5Ltvi
         PjuCT1Cb48LlcH41Hph5PwT+r8WnfyELonIwK6OfVwwFezGNzQRW8ShY4p5k3n1fAh+J
         RShA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372517; x=1796977317;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cz1jSJXEM9LNGz9uIox/TaMqDTPzBLDO4CP04/M2kPk=;
        b=Hg2xeGzVtdfdcPzBtGQRgu7Eyx//FBQW0xO+Aa8nHnJaoQqG5gNCoLkTZWsgtt7HvZ
         uv92IjRUS7ghu8UHo1UF2WMjzQOlFEzbNKVFVeRqbBGTa1Dy/3cfSGkdJdgOLfXkWW9o
         QosrVjKDSd0Ghgs/0lLBwsh1SW6xR8zpZkJpg+r+o8b3hSK02kxk6whMS+3L4tAziZzh
         yetWLKkrS6CaHY2CzPnGAKKU3K6Jckr07qXsqKVf3g/IfGATUixsLJ7FSnJ1u/vgmRsV
         cd1hOzLYw99nC6TgU0wp5hGSkZQirWoKwzCXH2hTO0ZtnM2qQKGbZIsCi0vSJaR4ily7
         ggAg==
X-Forwarded-Encrypted: i=1; AL+hErE6D+s7efcKXLSsaeARY05WegFSVLIiAMcLxSVi3PwvtyW/46JjeIArAS1GL7BH6hTemyDRsvexwil924w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MbsG2s1O81XjGQoFSu5qGRHATXKr4lggyEPP+G8wm7aNYlZQ+
	6LoCF9h8sMVEAKx2dozspEGDivgn0hON7He1Gn1Y+3cqNKSJDQ3Wx+TW
X-Gm-Gg: AZFdTZddGB3b/RxF7uypDxRk9HORlN2RQA23KhZEQkoqQ6dumGJ25gx53k05KohjyRX
	arBSCwMnLXLwyy+K+fuFAIpFneHBx/0Rpxde78KuZ4ZP5rLlJVn359AShjDvFvDKbkBGodwJ3S/
	uUggVEZ93HSFHo3H25qzxD76lkpWUr/taa3Ji3lIEZWhQuKQoyeUKDkycsX6nt8Msx1xzynlu4i
	nShLbPDDqAdv4tf+VCqRbk7cRCeKU9ndhtDYW+C2jXi8kGNteouyVohNsTrtkmlqS7YZ011FYHA
	/TpUCTSNSeMPe40+DE/c8sTqRFULHbvUU/5hSEE61uA+R4W44T/mWpePo0y2iy07316Xb5TV8u1
	6p2XTQUDOKOV+puv54a+wQ4jQJxixZOawKhrfnKcMLjPY7TN5MWYvR/U68J5WNraV2anB78RgWV
	nVLAx8msDlQJDZSRJe7b0WiB7Ohx+i0Dmp2NxBM1/Ii8dWaVsK/JCDeqEw+VYZ+z5KSSbObDFqy
	p3yp8GbuLdano6OUBWihFPlP6l2U2hCknSzlEqmE4fHfZpQ+MRkN/8a4yZIohAXa/5pD4la/cwZ
	WlU+qdurqMvKmxCid2HLjNfb0SJ/yGbVLtDt1mpwIWEQv29ISDLvzsoXmKzPG6RqtwBz4pyrdus
	5kP8KpFlESgbjL8+VixjaNnMtHsKvnpVzNc7NuerQ
X-Received: by 2002:a17:90b:3990:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b5e0687e3cmr1144444a91.63.1796372517252;
        Fri, 04 Dec 2026 00:21:57 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13393cc5sm1012504b3a.42.2026.12.04.00.21.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:21:56 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	cel@kernel.org,
	liubaolin@kylinos.cn,
	dennylin0707@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2] fs/ntfs3: accept unchanged read-only fileattr flags
Date: Fri,  4 Dec 2026 08:21:33 +0000
Message-ID: <20261204082133.58562-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

ntfs_fileattr_get() reports FS_CASEFOLD_FL on nocase mounts and
FS_COMPR_FL or FS_ENCRYPT_FL on compressed or encrypted files, but
ntfs_fileattr_set() only accepts FS_IMMUTABLE_FL, FS_APPEND_FL and
FS_NODUMP_FL.

chattr reads the flags, changes one bit and writes them all back, so
chattr +d, -d, +i, -i, +a and -a all fail with EOPNOTSUPP on a nocase
mount and on compressed or encrypted files. FS_IOC_FSSETXATTR fails
there even when nothing changes, because vfs_fileattr_set() adds the
reported flags back before calling ntfs_fileattr_set().

Fix this by also accepting these flags when ntfs_fileattr_get() would
report them, as hfsplus does for FS_CASEFOLD_FL. They are not changed,
and setting one that is not already reported still fails with
EOPNOTSUPP.

Fixes: 33f29fc7c67e ("fs/ntfs3: add fileattr support")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
v2: Describe the full impact, and build an allowed mask the way hfsplus
    does instead of calling ntfs_fileattr_get() from ntfs_fileattr_set().
v1: https://lore.kernel.org/all/20261029220203.80532-1-dennylin0707@gmail.com/

 fs/ntfs3/file.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index a02244e3b532..54d02684f420 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -134,8 +134,10 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 		      struct file_kattr *fa)
 {
 	struct inode *inode = d_inode(dentry);
+	struct ntfs_sb_info *sbi = inode->i_sb->s_fs_info;
 	struct ntfs_inode *ni = ntfs_i(inode);
 	u32 flags = fa->flags;
+	u32 allowed = FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL;
 	unsigned int new_fl = 0;
 
 	/* Avoid any operation if inode is bad. */
@@ -145,7 +147,16 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (fileattr_has_fsx(fa))
 		return -EOPNOTSUPP;
 
-	if (flags & ~(FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL))
+	if (sbi->options->nocase)
+		allowed |= FS_CASEFOLD_FL;
+
+	if (is_compressed(ni))
+		allowed |= FS_COMPR_FL;
+
+	if (is_encrypted(ni))
+		allowed |= FS_ENCRYPT_FL;
+
+	if (flags & ~allowed)
 		return -EOPNOTSUPP;
 
 	if (flags & FS_IMMUTABLE_FL)
-- 
2.43.0

