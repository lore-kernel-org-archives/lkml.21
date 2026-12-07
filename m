Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687549;
	b=APKCOVfaXKRxORiMTasUKKsWwNRrzcRDV3Ot/v8y2Mu2xiGRNRoYty6N9XOSSOl2PiDh
	 DJ1zS0jkz+hZDksLVIOMJpiwWmdL8ho3Sd5Pz7i7EW0aYIpQUNhgR0EdpM3Y6FRGo+Fwy
	 VUP9D+qzhtXT5eIMmoSnmIix6yHZtXd1xl2BxhN1SZtT6di0wI3lIGd+PuzTGv+C1LsrR
	 s9hQCuy84+TKk4jdn1okJbrunqfiYeU2z2i9FgMJSg5lTt3mGjSxzILX9B0mjiFBtmUQ9
	 ksNsUgEnyURola188dlY3Z6sDBgptBzPJYk5/7LZdsbUHz4d1SNKVzrQMBvDNWLgKdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
	b=IGWvoBrtn7QqWnF4SpL9VhQgnHAxcpptcaJtGjgRiRPFH5ga/rJHSMSXIC3PAPW08K2D
	 1hdR+W/md89O9oodkPfSA5ZqCXbkpKjcCh9qHWgp5gx3WrU/ZnyRwTQpIvFt+7IN2RZki
	 qQdWjseg8ayho/7XUacsbQ7X2BrkRLHP02FkKzZGK3kWdU+cafcRMcPpWcYqhi7eFTh+q
	 mYwVtbLLwpuHZ16AULRW0EHaHPo7YJ71vb6A4Bzj40+VQANUD/kdPzvij2JNs4ACcMxpo
	 ACCN39hWOdzosm59p71FbIJ7M6ZcJ7/xog3HBamsJAcQCnfL0nGn3PYY62/vMH0PR5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmnkAw0s;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E2FF60A263B
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E2FF60A263B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmnkAw0s
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso2730985f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:52:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687548; x=1797292348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=nmnkAw0sc84TmUXzIB5F2oqaOe9by838raqOptigHswPstAinZHHSt/B9q2fdLHNsn
         x4HCMrYKS4WS4zdUzmI+I88CTV87B226TOWVXL1yqVN2tpO9HZ+VXfYECXPchXc2SZID
         Q5arCvyCGJKcqU1qRlnwl6Uk0vxsgx6MDujPc8tSGUL2WSSW2FR4hLVyzrUTiqRyLZRT
         HIfswyOFLn76Jb3YtunB5jGXREOFOmSk5i2jqj6fqST85L9Xii0K2QLFNwj6yYa4moZn
         lMhFg0WaZ8BjOZVuMhWZUzHV7NeeYKWiwjcoBou2cIctL5KyrGaA3mDp9Fo0aDzy4whm
         kQZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687548; x=1797292348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=XRszDXW2EHqQiXcWyfZegPkNiNIHWuYMJptkcxUga1IiARDE9xV6bY9BlwqygG7IzO
         hBhd+IVH9xSOcqjBUteCgHOSNRJfFGN/kfvRnIMWturgMtSyt9/kZj6swkikpdyrSCGs
         Els2FN5AKRb8+YLlghcDQpzcV8vDlc4oqTGrm/sZ9JeQM3k8wktPG2ZIWYc8tAzbdx8j
         Z5094brq4Ho68WUr7pNdl2LtpRFGEhFKkQq0tX6D5xm+KYiadO+Umr92OzLBFTHm57t1
         s0K1lXAwkqvzDGYfmr+8kb5osKOgwmVMo50v0Mqw0XlguuwGEbZjTa1T1r3NxqSAuve9
         oTPQ==
X-Forwarded-Encrypted: i=1; AL+hErFdBz+j6UG8O+sC4MqzKGl9AsL/H2K38oQJ2DneFKMOzFueFsdGGopknsUpdPjWCSeyS4xFI3Nu4RcdMWs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEolzf4CYDsWNCu+Ns28Lcky2/bTwfLETmcO5AhqWHHwggJrDMl
	P1++OMLm77zGas4AsB162l+9vDrnpvgtOhdSrIqJp57HpHILpBJ+7l/9
X-Gm-Gg: AZFdTZfPkKiFkVnJaRYNVThVowMQ8e64IvSYdjPjijbesXY2SG0kGDD78XmruLUhTb2
	NP1b+M6FULQaAF6Xd8tV97mlBbo0JJpHtFdC8lT/gcN56YsdLkWPEiXvLnr4QdEIVvH0RPmGICC
	WeMH7T54I35UqbLLtk9o4nxRpP33IxjoE1CTyWZYW5SCGHOQsRv+z5CCaUyoSRLo7wZCbw5He05
	vaQyJteWPaIJSMrxEqCQsqfVykJUYxKGrjjrnZ650cih3k1aje0sGzev/j2WQBWUni0YkDugikS
	+zxeOmUXEbB6AAjrOpWbxlb+aQYUdUaVOeQ+p6fN+LZEJNY1ViyxuIWBm4SfHZS1G7fN76hNd0x
	TunIQ0yue0uAroaoHjYsxeDIGlks7OyZEuzynVsb19e0s1xMyVkVKYd48OslRwL8l/pDp4TeMKt
	nETYVzc5ihu2M4kMKJYxeLImZ9W0sdQae0SzCwjOhay8a+UKgltXGH/10jywncjSy6koJhqgbz5
	a70r9IqBldR3cchShxieUITW3CMpXJkk21NwrtTfD5taxXxuWcaPgTx0TO3CSzI1uCq/jFknuqT
	NHUQmxaj75QvQjxTWmDnl/f4
X-Received: by 2002:a05:6000:455a:b0:4c8:802e:4300 with SMTP id ffacd0b85a97d-4d1eab661fdmr16544403f8f.33.1796687547583;
        Mon, 07 Dec 2026 15:52:27 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:27 -0800 (PST)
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
Subject: [PATCH v6 04/12] fs: factor out fileattr_set_preserve()
Date: Tue,  8 Dec 2026 00:51:57 +0100
Message-ID: <20261207235205.2180813-5-koray.fra@gmail.com>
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

Move old flags preservation from vfs_fileattr_set() to a dedicated
helper in preparation for the addition of masks to the fileattr API.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- move size macros move to the UAPI masks patch and update subject;
- add explanatory comment above fileattr_set_preserve().

 fs/file_attr.c | 31 ++++++++++++++++++++++---------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index a9a9b1c0f1de..f814aed6668b 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -175,6 +175,27 @@ static int copy_fsxattr_from_user(struct file_kattr *fa,
 	return 0;
 }
 
+/*
+ * Preserve flag bits/xflags values already present on the inode that can't be
+ * set by each ioctl, thus they wouldn't be preserved during each ioctl's RMW
+ * cycle.
+ */
+static void fileattr_set_preserve(struct file_kattr *fa,
+				  const struct file_kattr *old_ma)
+{
+	if (fa->flags_valid) {
+		/* FS_IOC_SETFLAGS */
+		fa->fsx_xflags |= old_ma->fsx_xflags & ~FSX_COMMON;
+		fa->fsx_extsize = old_ma->fsx_extsize;
+		fa->fsx_nextents = old_ma->fsx_nextents;
+		fa->fsx_projid = old_ma->fsx_projid;
+		fa->fsx_cowextsize = old_ma->fsx_cowextsize;
+	} else {
+		/* FS_IOC_FSSETXATTR or file_setattr */
+		fa->flags |= old_ma->flags & ~FS_COMMON_FL;
+	}
+}
+
 /*
  * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values and reject
  * any invalid configurations.
@@ -290,15 +311,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 		goto out;
 
 	/* initialize missing bits from old_ma */
-	if (fa->flags_valid) {
-		fa->fsx_xflags |= old_ma.fsx_xflags & ~FSX_COMMON;
-		fa->fsx_extsize = old_ma.fsx_extsize;
-		fa->fsx_nextents = old_ma.fsx_nextents;
-		fa->fsx_projid = old_ma.fsx_projid;
-		fa->fsx_cowextsize = old_ma.fsx_cowextsize;
-	} else {
-		fa->flags |= old_ma.flags & ~FS_COMMON_FL;
-	}
+	fileattr_set_preserve(fa, &old_ma);
 
 	err = fileattr_set_prepare(inode, &old_ma, fa);
 	if (err)
-- 
2.56.1.dirty

