Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687561;
	b=kMekTuniWzoxhOJqpySBZPvTZy7afHjVLGK/0cGVBMtJDTPbQKUDuU6J+9No6EjIieHo
	 /pO6ADdt5wqA6CO/dmVz+KwQaVSZJj8lupg4y7f7GpiDMGS79RTn99Z0n/qfPIJ1jOwqg
	 ZmsJXwQHMh4RZE2/j7sDL3uvrjTUgpACrL/0QiuwZQHL5v/hXHy0u8vsjGHTF6kBQoEu4
	 jNX8GFd4jIaomHD4YmtmgUKSJJzviaUtCnqeFGnKmNfifFMm7Iqqyexa2z7pJpD8Nc4Bo
	 sHHISFHlk66ofL4bldfxOwz3EN07+aKswF9Srv75G/B9SJIVh9dXqgBaAdv1F6m5/Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZSQhod2pawDGF1AcACfrBtSG1POugLRSJPXGc3hPHBA=;
	b=5E+4gSDuB6rzF+CbjfTHacy7EoThwMBEU6vVXUpVLFH9Z16zbmFs/U+uX7eoZm8Dez6H
	 vpZorTVo7tE3rx4y/xJsH+sfaqJiuyUsnw6ZLbvHRnr7Db/RLRSurDqvE5lJfgaq37dWJ
	 w+h2Km/i2ZP5f6MfFOrR5D9E6eUShHcA9wn8PLtkeXyag0GEPMDsKEIDFMbYRMHz8yfuO
	 tElzkDGYJZi+FeoLmVsCRBz/etY7hUVYeSdeChmamqoK4qYQYVz2wmIzesqnGmQrxSQ8H
	 Fn5RctAy+ON3bEgKFpktEKCP1v0sly/frSYoRClHlZL4ZTRZUsfB7e65AxH4BQ+8hSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NdtCPuAg;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56FB9606B69D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56FB9606B69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NdtCPuAg
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso4013014f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:52:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687560; x=1797292360; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZSQhod2pawDGF1AcACfrBtSG1POugLRSJPXGc3hPHBA=;
        b=NdtCPuAgFWDRM0nfdkGL5pw1LAOd7r1IshQx+GbdxnRReu9KHuXWDaUv5Ilkj2CvmC
         +e2toZeIX8Q08XOWd2jLPYR9wtaJbHO+sTreu6QdQNuoszPr7GV8X7h6Yd0Mp3aVmsx2
         GLs7VTDZ5Xw9+KlHMXyBidPhCe8xee0tTC84SKWu+ZB2r4HVeVyPhTfJ9GkEGAz6Z3Cu
         T8r6DQOw9cwN/x+a3InuVDDJ/p/VcPKCZf4j8YGgMZir92ejXFK3QX8GNmLxJMwlUiHz
         mOkRvQqsktk8XcAUTCsQ7C0WI3/x81lIbhX/WdphVG8fszYV4NUavvE13OdD+IK5ThJh
         H8Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687560; x=1797292360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZSQhod2pawDGF1AcACfrBtSG1POugLRSJPXGc3hPHBA=;
        b=ptZePMJI0fr/JUdQR62BsMzxOxRBlFVrIqMBMXHHCWyLxWSnkga277gW+STpf2cjqu
         OC17oCqUirnHYFs6HPl8uoNxX48++CX+eWZMg5vK/ZLdHDIel/TbjCdOhOjZECLBkybm
         eZRnRqkBep5iOFwfZqT0ILgeO5x0y9lGx4Jvilog17JV69aOcQtVrlvto3VaagN2CGWQ
         lxbQhEbuZRUg1ooNE2AIoECQPDyuOsX2XSh6yZBaAl3dcVsLR44PZkyNR1dQfM9+kvBV
         Nyi/v7BO95yOPMxOeFI1mctV+8T735mffuhJr2/u6zzxwxUb0HXGEzEXVTOLgK7xhx7m
         vp2Q==
X-Forwarded-Encrypted: i=1; AL+hErFL4Fy4rXV3MZKZsa6pyh9yTYUXp00cCIDHhiBNIENc27xFjT7SX5IqtsqaWbsBJkq3mYq4lsqzSJZkSlI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqMiZC3DQKC4WeRcBFIUc7n28rMm51BefL3ePpwLaWEcZwIF32
	EIZEPm+meSANMZMidrZF7MvYBPkVDKZqB1+vyhLYT7rs1XnZrP6Zs8kv
X-Gm-Gg: AZFdTZcf+p6874nLdOp9Pq/LgqbmpxEa2GBEvd7YZ8tjNfKEjgIpMtW0Qe6v6LfgSRR
	NuJDcEp61UTwU+jHGb793gJkkuGaGw7j5T4R24sS366D0R8RJh6bbGf0mEZI6+4Lko0qtZDHrZL
	tfR92X/UYjGqq3091oRTiY95ioX92hHeHXfqZLpee14hzWrFGwY/QqpFOqVwV4cyJBhr6iu5j/a
	42RT2wyUL2PvIcaEoG6YugiD9bV4324C+hdfZgxXhALNy5XVQDeowGC04YKPH/z9TDep7dQgxC+
	jcs1FIHrHIoXhchj+TaTHxomdsKgB3oEOP6xz83wa+IZjni0X8G5tmvO8at0fLXzyXnepGm49Me
	EKrwSiUa9n6bB+U1Xy0Y1Yd+MD9KkZPe0Poi/QX5oNW/j3VNA+ZlWL18C544/UxOLQ73BHTJxQX
	MG74L6CxC5QpoX0/xQW0LXO3phbFhmh2s5/qyuR6dq6UQl1ZR+35/8bpBn0TTljoSB0Q/If0M/1
	UEqtkPZe7oUzo0ICLGC77+h+UwHiE/lj3dEcQie0Dvexi/xR+8nsv42RuC3ddG1q0YwbjBADHrL
	48NKk/niHwxCOI/AO83GKkAKVzWkQBuVAVDgMOB/P/i3KA==
X-Received: by 2002:adf:e183:0:b0:4a7:9630:7b5a with SMTP id ffacd0b85a97d-4d1ec6343admr23508429f8f.47.1796687559763;
        Mon, 07 Dec 2026 15:52:39 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:39 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lauri Gates <lauri.gates@gmail.com>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v6 11/12] ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
Date: Tue,  8 Dec 2026 00:52:04 +0100
Message-ID: <20261207235205.2180813-12-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261207235205.2180813-1-koray.fra@gmail.com>
References: <20261207235205.2180813-1-koray.fra@gmail.com>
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

Add support for the new fileattr API with masks in ntfs_fileattr_get()
and ntfs_fileattr_set().

To check for unsupported xflags in the masks, add fileattr_fsx_masks_ok()
helper and use it in place of the previous checks in ntfs_fileattr_set().

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/ntfs/file.c           | 67 +++++++++++++++++++++-------------------
 include/linux/fileattr.h | 31 +++++++++++++++++++
 2 files changed, 67 insertions(+), 31 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 68e66e7912ca..f20fa46c0d61 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -185,6 +185,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 		xflags |= FS_XFLAG_CASEFOLD;
 
 	fileattr_fill_xflags(fa, xflags);
+	fa->fsx_xflags_ro_mask = NTFS_RO_XFLAGS;
+	fa->fsx_xflags_rw_mask = NTFS_RW_XFLAGS;
+	fa->has_masks = true;
 	return 0;
 }
 
@@ -212,65 +215,67 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 {
 	struct inode *vi = d_inode(dentry);
 	struct ntfs_inode *ni = NTFS_I(vi);
-	u32 allowed = NTFS_RW_XFLAGS;
-	u32 readonly = 0;
-	u32 linuxflags = ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
-	unsigned int new_fl = 0;
-	bool forced_immutable;
+	u32 linuxflags = ni->linuxflags;
+	u32 rw_user_mask = fa->fsx_xflags_rw_mask;
+	unsigned int new_fl = 0, mask_fl = 0;
+	unsigned int new_linuxflags = 0, mask_linuxflags = 0;
+	bool forced_immutable = false;
 	int err;
 
 	err = ntfs_emergency_state(ni->vol);
 	if (err)
 		return err;
 
-	if (!fileattr_fsx_ok(fa, NTFS_RW_XFLAGS | NTFS_RO_XFLAGS))
+	if (!fileattr_fsx_masks_ok(fa, NTFS_RW_XFLAGS, NTFS_RO_XFLAGS))
 		return -EOPNOTSUPP;
 
-	/* chattr passes the unchanged read-only flags back to us too. */
-	if (NInoCompressed(ni) || NInoWofCompressed(ni))
-		readonly |= FS_XFLAG_COMPR;
-	if (NInoEncrypted(ni))
-		readonly |= FS_XFLAG_ENCRYPT;
-	if (fa->flags_valid &&
-	    ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT)))
-		return -EOPNOTSUPP;
-	allowed |= readonly;
-
-	/* Case folding is a read-only, mount-wide property. */
-	if (!NVolCaseSensitive(ni->vol))
-		allowed |= FS_XFLAG_CASEFOLD;
-	if (fa->fsx_xflags & ~allowed)
-		return -EOPNOTSUPP;
-
-	forced_immutable = ntfs_is_forced_immutable(vi);
-	if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
-		return -EPERM;
+	if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
+		forced_immutable = ntfs_is_forced_immutable(vi);
+		if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
+			return -EPERM;
 
+		mask_fl |= S_IMMUTABLE;
+		mask_linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
+	}
 	if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
 		new_fl |= S_IMMUTABLE;
 		/* Do not persist an immutable bit derived from the mount. */
 		if (!forced_immutable ||
 		    (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
-			linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
+			new_linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
+	}
+
+	if (rw_user_mask & FS_XFLAG_APPEND) {
+		mask_fl |= S_APPEND;
+		mask_linuxflags |= NTFS_LINUXFLAGS_APPEND;
 	}
 	if (fa->fsx_xflags & FS_XFLAG_APPEND) {
 		new_fl |= S_APPEND;
-		linuxflags |= NTFS_LINUXFLAGS_APPEND;
+		new_linuxflags |= NTFS_LINUXFLAGS_APPEND;
 	}
+
+	if (rw_user_mask & FS_XFLAG_NODUMP)
+		mask_linuxflags |= NTFS_LINUXFLAGS_NODUMP;
 	if (fa->fsx_xflags & FS_XFLAG_NODUMP)
-		linuxflags |= NTFS_LINUXFLAGS_NODUMP;
+		new_linuxflags |= NTFS_LINUXFLAGS_NODUMP;
+
+	if (rw_user_mask & FS_XFLAG_NOATIME) {
+		mask_fl |= S_NOATIME;
+		mask_linuxflags |= NTFS_LINUXFLAGS_NOATIME;
+	}
 	if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
 		new_fl |= S_NOATIME;
-		linuxflags |= NTFS_LINUXFLAGS_NOATIME;
+		new_linuxflags |= NTFS_LINUXFLAGS_NOATIME;
 	}
 
 	mutex_lock(&ni->mrec_lock);
-	err = ntfs_ea_set_linuxflags(vi, linuxflags);
+	new_linuxflags |= linuxflags & ~mask_linuxflags;
+	err = ntfs_ea_set_linuxflags(vi, new_linuxflags);
 	mutex_unlock(&ni->mrec_lock);
 	if (err)
 		return err;
 
-	inode_set_flags(vi, new_fl, S_IMMUTABLE | S_APPEND | S_NOATIME);
+	inode_set_flags(vi, new_fl, mask_fl);
 	inode_set_ctime_current(vi);
 	mark_inode_dirty(vi);
 	return 0;
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index c57b0482fb07..c25ff99708ee 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -131,6 +131,37 @@ static inline bool fileattr_fsx_ok(const struct file_kattr *fa,
 	return true;
 }
 
+/**
+ * fileattr_fsx_masks_ok - check if fileattr masks and values are valid and
+ * supported
+ * @fa:		pointer to the input request
+ * @allowed_rw:	bitmask of supported writable FS_XFLAG_* flags
+ * @allowed_ro:	bitmask of supported read-only FS_XFLAG_* flags
+ *
+ * Used in ->fileattr_set() by filesystems that support masks on set, instead
+ * of fileattr_fsx_ok().
+ * See Documentation/filesystems/fileattr.rst for the full filesystem contract.
+ *
+ * Return: true if @fa satisfies mask invariants, only requests modifying flags
+ * in @allowed_rw and only contains supported xflags/values, false otherwise.
+ */
+static inline bool fileattr_fsx_masks_ok(const struct file_kattr *fa,
+					 const u32 allowed_rw,
+					 const u32 allowed_ro)
+{
+	if (WARN_ON_ONCE(!fa->fsx_valid || !fa->has_masks))
+		return false;
+
+	if (WARN_ON_ONCE((fa->fsx_xflags & allowed_rw) &
+			 ~fa->fsx_xflags_rw_mask))
+		return false;
+
+	if (fa->fsx_xflags_rw_mask & ~allowed_rw)
+		return false;
+
+	return fileattr_fsx_ok(fa, allowed_rw | allowed_ro);
+}
+
 /**
  * fileattr_has_fsx - check for extended flags/attributes
  * @fa:		fileattr pointer
-- 
2.56.1.dirty

