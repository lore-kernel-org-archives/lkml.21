Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480705;
	b=ri1UEwQQ2r06ZNuQfz+BGN8m6tRgJxCwZ8LNfTjLqdTHmI0Fs+8ofQR8ttxHBa+MWu9s
	 6qdKdcCDSSIpOyNY94lB+cWvKUHWSvKonsTz+D87GKbMdP119pUNYDJMmb6RgWrpVKQrf
	 fhBMbmHRmIrEc0HHJsQQ53uzUCvGB3lCO7l+htJChWp1BID0YaCiLWvZpeHhHIr5BGmLm
	 4sVbgCCv1qKPG7tuooF3jI9vngRe5UwJvei3UBlVfzWD1fI8+LGG9JvZgPdW9S5nqQCg2
	 mKUAV5sWGPYzAAArWLAKV1HDoKNN20Du9NqQ9z6IN2vsE+ox0grGFPkQ4/IARCaVDNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4nF5ALb5e67C1DcnGnG+4sXZI7QJswFHbhlEz1lQm3Q=;
	b=DuJW84Bo5FHkvTtKT+ZPP+LDm2NAWL/Bdqk94nckTdv+5GY2VfpBLkHwnYyXF2UgFOFH
	 EjjE3yf0Ep5xK0EECLjCNlu0LfeSydY3TBOrI0cHAF7DkSkl46YcBeyeiA5BjljLzA/6h
	 icIW9JdHb5+tnjxAqI0NeqxI00M5RgL4RLJGQWMkH067UT+yAlK7m1dbGFNp1iHYCRcmE
	 /lIatdaQJDBNYI0TvQw4oZsu1Kax+reqIz5FrT44j8uLS/zpi0NztpO9G2qHWZ/8eASxX
	 d7HFdDLgcKDuR1a7svrKvlHupAKdAVI7Z3hny2VXBbGDOhEsUryrSmRbzRf88xGfBvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NIARjmCX;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE55D60A6F57
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 14:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE55D60A6F57
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NIARjmCX
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1451926f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 06:25:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480703; x=1797085503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4nF5ALb5e67C1DcnGnG+4sXZI7QJswFHbhlEz1lQm3Q=;
        b=NIARjmCXy1kgkULZV7vTo10aNSpuYANoyNEBZpAhCGqqeTIWoO2J1d+4KGhTN3ixhz
         YWXPiRjVLCR1Lba1gi3tAE4wLuXCrQhbCbjyJ9n3PYcs9r0LPn30p+QMxfRr4+jkdcKk
         0jX1d/tS/a+r4KyWsu7LA28KiHxH4oWyykQsjApFPkUZ3HkaTgSkZybl3BkKuBnvq7Bq
         q6fGbenbpMvTGi3+nlWHNQ7aNPsuNcOazPinPO0xcIpao9WEkDmXfdiL+5qZo3kCaHo8
         ZhKQjMogXi2HCHFaS9vizzQp2pf6H9MMovG2st5F7+2Mkp3l+1VumIy1CN9rYrPihrvB
         tpSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480703; x=1797085503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4nF5ALb5e67C1DcnGnG+4sXZI7QJswFHbhlEz1lQm3Q=;
        b=ZUQT3zwaALz3NidbchgIiZUXz8s0+uiJizBXHMlxaNdzP05fZLh0iNwkP4p5FXKuYd
         lcXphCM+k89tjQv8T9AwqiZUCFYZvOG3NAsQ0PGCwdsCnl14Lm4NPVI8qgP0QMsEtqPA
         kG/ao8KSZfJfl7OqF8ijqIoCPbz/6n28Z59c3pK2HoRMhnPPHNKF0deFsVkXqPuubuvT
         7/LStj2oDanqLcEcaMFnQLYbcWOkDEPKL3+WqadOtjX5CNKrqfe/BIq/4nkBSNbbwGqC
         9dga54rcA1WraW3V7LIAGr8wectVT3KQRZriyrCNrRpvqHYQZHDPk5UW9+Ci+R7bFxlw
         TOOQ==
X-Forwarded-Encrypted: i=1; AL+hErEzpHT+gg+Pq5i5dCKaUB1Wl+hwBjPXbyzURYlTvtV9MrNTTfWCNvCXkiK3IQ1r0BV8Biq0cOgnJuHTQ4Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcDAMV+PPWU7pEjCY5LCpx0DGbTdzhRfGKE08pLwjn8CKKCF8c
	QkqQrsQPT0o84xe6NhsS6RxW4gqipXHGmzTdhUGOwLZBs9U/tNofBAe3
X-Gm-Gg: AZFdTZchqoi75aa+RNyeFxTh4ZQ871GB4kHHxUXkHV3rY9ugQ2wSL+tRJh46P7z/yOG
	/lZ0rQ0m8Gl0ADd48UgPHijqllAvCalWByX9yY7UyeBmsKTd6F4aH3X4hR0wOM5EMOssXN9EscQ
	meQfCTN1WYavgwCWsCViaIXEkyJSrHcoMkyacLo71gb5gKK1qlVDdNn9iBbz/p38ndQkb56bPja
	lDWQCnkt0YlTX24dMLTvw0YC3bITFVYbG9Gab9xfAP+HcyHX43n14tEqemh7LA5zQw9Llv66ZEv
	3bQ6CRmxvPpUZVcv7bVJZ2CIseOri4/uNXGt+RROeA7TBPlIYH1uuDDVhD6qVG9ptjivJGieTsl
	QlVbR3d+IljyR7QiK8wM3vWI9N6ap5rNkJfDIW9szES3xr0m2gB3gsy17hNrM2/wuQyw1Y4bckX
	f+6Go8y+ZHkTcExVO7+V6LSZK5r3wRDQXc8PiDZCzd5XVGPTiiiBGe19aRzJOQlbxMC40eXdn+7
	QRw/x3WALrFJrA2Rbo1cI3WATjHQKa5e7Qb6NiAbpx7b4p+PZiVC7V6OFtlEFviPcYxsp9/HjDw
	xxUQMrIPiHuI4pu+99Ie+x1G
X-Received: by 2002:a05:6000:4a13:b0:48e:3ebc:d242 with SMTP id ffacd0b85a97d-4d1eb7d7142mr9650701f8f.37.1796480703347;
        Sat, 05 Dec 2026 06:25:03 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:25:03 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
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
Subject: [PATCH v5 08/12] fs,overlayfs: add fileattr masks support on get
Date: Sat,  5 Dec 2026 15:24:07 +0100
Message-ID: <20261205142411.164484-9-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261205142411.164484-1-koray.fra@gmail.com>
References: <20261205142411.164484-1-koray.fra@gmail.com>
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

Add transitional get_only_masks selector in file_kattr for filesystems
that want to advertise their read-only mask on GET but don't want to
receive masked requests on SET.

Use it in ovl_fileattr_get() to ask the VFS for unmasked SET if the
underlying filesystem returns masks on GET, otherwise ovl_set_protattr()
treats fa->flags as the full set of flags and clears IMMUTABLE/APPEND.

Signed-off-by: koraynilay <koray.fra@gmail.com>
---

Amir, is this commit message correct?
This is what I understood, but I'm not 100% sure.

I wanted to mention the actual bugs fixed, but since I haven't
understood them that much I didn't want to just leave the robot's
explanation in the commit message :D

Thanks.

 fs/file_attr.c           | 2 +-
 fs/overlayfs/inode.c     | 3 +++
 include/linux/fileattr.h | 2 ++
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 7bfd7651d1d8..7ca19364d8c9 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -401,7 +401,7 @@ static int fileattr_set_from_masks(struct file_kattr *fa,
 static int fileattr_set_convert(struct file_kattr *fa,
 				const struct file_kattr *old_ma)
 {
-	bool fs_has_masks = old_ma->has_masks;
+	bool fs_has_masks = old_ma->has_masks && !old_ma->get_only_masks;
 
 	if (fa->has_masks) {
 		if (!fs_has_masks)
diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index 92df4f5c071e..8d4753fd2d92 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -747,6 +747,9 @@ int ovl_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 		err = ovl_real_fileattr_get(&realpath, fa);
 	ovl_fileattr_prot_flags(inode, fa);
 
+	if (!err && fa->has_masks)
+		fa->get_only_masks = true;
+
 	return err;
 }
 
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 8dcabbb294fa..3a8a00545686 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -89,6 +89,8 @@ struct file_kattr {
 	bool	has_masks:1;	/* struct has valid masks (get/set) */
 	bool	use_masks:1;	/* in-kernel callers need to set this to use
 				   masks (set) */
+	bool	get_only_masks:1;/* Transitional: filesystem doesn't support
+				    rw_mask for set, but supports ro_mask on get */
 };
 
 int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __user *ufa);
-- 
2.56.1.dirty

