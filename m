Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751972;
	b=IZBhmHhefYQvfqSnQ6ThQm+IHtDgGoYDHx13VYfexyV1EQ+FDqkxz86UhJApv+F3ppzL
	 7JDZqZVIp/9ipkHW+8cV9z1G88uwVBf4b6su8xD+65h02T2WkObrc/WdmxUlCxudPh+pF
	 Y9XY054xkq9SmiaDwqsRgbjZzAlyzfKjSflLK9Pz7gjcFQUbh1mLtTTaqtee/N9JIr/K0
	 sjYzRahfCH4j5Jw0/sYQ3Invf17j9mOj8F652MeDfaGosB1uUxuKlhzNUAzOg8PlIoZ38
	 ESkL0jI/DK53/81SPA8AzK9Goap/605pynMvZvD/RWoo6l2HI7+P2BKI1hL5vKgDIVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=zmkLs7y/yN8NQkkjWTL1HWAs3OuI0PTn+mi0TqYEr8WYojfekigZj9E+qG2d9dLiHKi1
	 3nPrl9Z6JX+m1KwrD7Fjd9HcRu+HeebXpqu2YAhAA2zXnOGJ7Gx4kUu70juapIGiLO3cH
	 f04+VHWhMXPNMD2w1ixH1L38z28gNVASKMWhJ0uWAQeg629ddDH/bdV95K5BnWDGRiuxm
	 3enAg6jQ9WHUGTqg703xqacOzHCai5gZCwMo9G29n/MvTcjlfdvZcB3oynSe38p9yUh48
	 /NhrM6tathvn4R2YTLtmNNxsaN7LK3L0hn+nd7TrZ0st6bq2Xn1U5DQ3GG7uQm96TZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yO+KkTvF;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAAA6606A69C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAAA6606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yO+KkTvF
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a358881793so83488f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751970; x=1797356770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=yO+KkTvFKhSm86vap6UgVGnn9orOSO6btrddtaF/ACZfNE5PXAGrrPhOkmlMstae5d
         XYt/Dj5iWl/AmoNO9AtH4paUnG4g1v1dN3OJUa599AQA9m9Pm+2yB2vdSnICfpTmykZF
         HZqS5DqQ+BB299Tgs3XDvBxT9I7cFeE6Gq+0KFJizUl4M4YPpZl0ovP1nL6ccYtciDUp
         GbnHGbnhCiu0xhefJlMSjOisCIlNwfIuhazUdmsjSUZkbxgEAcPlKUJ6/wLH9N93ziQl
         6iM0+oZIvW5C8+HbdgU366HKqjLyxybfV/498rGrfkbhNqUTHmzv27pMZglUdMa5iYTE
         0Zeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751970; x=1797356770;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=PHtLQxI6AXJ5TEZ80Zb+UR+gna+/qX6K82cpG3uxjnrWhF9YPwn/sk/rWSSB4Jvr8t
         /trqkoVXg3BIWTWo8D7hTOOOLoQSuj1YzhG9jwLss9eO8jq72h+67u0HoNhUzd89aYmt
         gxSwWCk7LIZ5bXOj8gBhKX2+cbpftDJdnRFhxZKZGprngy5c2sdPYv+A/5iKOLC8ezRe
         9r9JNunMx2UF6FgglQMeZivnknjoKdr5p8EOLIlayrxRr/x3qExISw/TzB5jO5NvhiAD
         SRXpncLn9OkESyCP5tzJa7dos6KkHw4P0i9zAN/UOBwmcvo0OtrRHtHds8BgE2H9Zfea
         moeg==
X-Forwarded-Encrypted: i=1; AL+hErFTxQpIskIz8xzul1GgijmnIke1LIrukD9ygmSYe+bkTFZyS5sQmYknrb2IssgLeMKvKZKaM00Rwqwc6eg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWEYMrDdladv8wYFDhF/UGBin3JSHH6x391q2AS/+w3DoQ7oaK
	SZ0htZu1THQEYPg9R114UxLQUuPay7lsxXpfykQ7pMExAoAcBS4nsSja
X-Gm-Gg: AZFdTZebQSWD2jx/GOo1rIJl/vw3eOscxtBrdkdRlbO/GT7uhzPE49cwH+4SB2+zYQg
	VH3+HKILLDowWvNquihTQe7i+Jaf6k/uSRt7WU9JjdA+87ehierAC952VU2Vus42nM8GPrz26Sc
	3K+NtCL3EzHFGo6GFFVVP0EZpIFX1ZCvUDot239EZQvQHl/baSt2IxU1Q5RMV41uOu6ZoNX+fyf
	k1eQ7AG7VJmfE57e6uV+YXUZeICgsNubqsZ7OFmPJlkNqB0YA1kCdHI5VXodlodrCUBqsasVdtq
	/qI0uaqmx6DASwq7+qtosqa12v53V3KXgwfKOSVJSMaeksrsS1vieVDgSoZlt3xttXTVoUxk4vi
	7TFkX/7kfKJZHFIHd2G9mb+OxRp61RR92G35Qvv7gpoDevnOdfJEi/XLN+nk6eMoaS5wEPkzG9E
	rYAaGTd4xl65ZlXbwqQ3/TKPNkIXiEACY8wzzcu4/t545vEmqsm8J9W0yd5mMZ7wonLYSm+0dQJ
	rkP+SFISkEAg6w1DyTcN3i0I+BjN4eBYtjIlhh/UfjRX7HppJMBl4RMPVMKLkY7pWoXPDIxUoQo
	DOyDdZU402ZYjCFZM77mbJjI
X-Received: by 2002:a05:6000:2997:20b0:492:b1c5:6db4 with SMTP id ffacd0b85a97d-4e04c020eddmr83806f8f.26.1796751969981;
        Tue, 08 Dec 2026 09:46:09 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:09 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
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
	linux-cifs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v7 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Tue,  8 Dec 2026 18:45:46 +0100
Message-ID: <20261208174557.468649-2-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261208174557.468649-1-koray.fra@gmail.com>
References: <20261208174557.468649-1-koray.fra@gmail.com>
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

Switch from using if (!err) { ... } to the cleaner if (err) goto out;
in the main body of vfs_fileattr_set().

Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 3b249a0a6b36..0f2975c9b7bc 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -285,30 +285,31 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 	inode_lock(inode);
 	err = vfs_fileattr_get(dentry, &old_ma);
-	if (!err) {
-		/* initialize missing bits from old_ma */
-		if (fa->flags_valid) {
-			fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
-			fa->fsx_extsize = old_ma.fsx_extsize;
-			fa->fsx_nextents = old_ma.fsx_nextents;
-			fa->fsx_projid = old_ma.fsx_projid;
-			fa->fsx_cowextsize = old_ma.fsx_cowextsize;
-		} else {
-			fa->flags |= old_ma.flags & ~FS_COMMON_FL;
-		}
-
-		err = fileattr_set_prepare(inode, &old_ma, fa);
-		if (err)
-			goto out;
-		err = security_inode_file_setattr(dentry, fa);
-		if (err)
-			goto out;
-		err = inode->i_op->fileattr_set(idmap, dentry, fa);
-		if (err)
-			goto out;
-		fsnotify_xattr(dentry);
+	if (err)
+		goto out;
+
+	/* initialize missing bits from old_ma */
+	if (fa->flags_valid) {
+		fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
+		fa->fsx_extsize = old_ma.fsx_extsize;
+		fa->fsx_nextents = old_ma.fsx_nextents;
+		fa->fsx_projid = old_ma.fsx_projid;
+		fa->fsx_cowextsize = old_ma.fsx_cowextsize;
+	} else {
+		fa->flags |= old_ma.flags & ~FS_COMMON_FL;
 	}
 
+	err = fileattr_set_prepare(inode, &old_ma, fa);
+	if (err)
+		goto out;
+	err = security_inode_file_setattr(dentry, fa);
+	if (err)
+		goto out;
+	err = inode->i_op->fileattr_set(idmap, dentry, fa);
+	if (err)
+		goto out;
+	fsnotify_xattr(dentry);
+
 out:
 	inode_unlock(inode);
 	return err;
-- 
2.56.1.dirty

