Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751975;
	b=oxif5UKeRPda7e53iePR6Uoi4y4uxggn7CYgDpx6+AKMpMu8VCI/PEiszQmEOnGwWema
	 cL/B8vPgDKSXuo5tp46G33jQlncLMHynnSyEdqrI9tTF9R4LPU0HWoo3KdWRUlov+lO49
	 omXPyEbDuPrEzuw+S4vaZkgTgaEjfyX7y7llKWGM/pM6VFjIlsdz5tHvg+NSaZfu2veC4
	 oLEdrH5UL+9BwpuUYVSkMUaQvFFkN/nuuDGaW7JbXzouFYoEf6+fmLziO+X3f0OSVmI6d
	 qfpmXEQGT/cgAEhVBmkFEWjoDYAd52vp/RcmOEiHUfkc8PCHbPgcD+oDsE04epJUU1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
	b=zug+eUd7Z0eGlZWdS5tNtVHCCEH73oANza+WGvOfheElsh+9BnIqkkvEECpz7WaaPQDW
	 BgHd2l+7CgLh5Z+ZjqQLDY49CFTYgqkNdcFjcSl4WalXtV4bzvQ+OJMVM4HumJfHqsdjH
	 RDLcvWSM69tzWQbHTMa4puhAxwPGCsUFL3J5+te3VjU7FFymNq/tZnnLtIbaj4pvkK7QD
	 k2JedspSGmKPeb37bkv9zWGJ/MrE4PQsZTw0ktsNO6/tdgFd/EcNuTY62/D8UXDvFEGyw
	 W3x52wPMFGSgz1C/rOUnWCx1dLZq7P0wIDmbRF4jYPDhsIzILTjJxViRcSeZcMt6S9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pE5+DJk0;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B7360A2627
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08B7360A2627
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pE5+DJk0
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso97304f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751973; x=1797356773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=pE5+DJk0BQMo24t3kXj2Jc+TOTzYmvKsnudeTuGik0BAhRObb75YTVUl7mqroMfLGj
         hS/VYt2FdEpMfxybV/FXooRyOx70tSQQ0MIw84x+hYO9Tlfq6BIkWVuQji8Cw4v04CnR
         Z0EIxqEdyw1PLcJ5pj4y8lRdfB1vrPWTwENU0N7DII26yXdFhTxrXilDeo/JgR4e9fj7
         F6O4idCsMK1AZG2PyGqX2zSxWV0dmdz48yNCAotwFtKvRMchQ06jtkCcree79+CuKZYJ
         6KHF3FiQy9unHJVyjKxlIX7PY+gks4TzPxrHqxzH80rbAY0s7rFSPXCoe95LmubPgDmD
         L6+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751973; x=1797356773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=Q9YHTTLyWXey8gcalKa1wkX+8O6i728yq0j78cMqjhq5n5zk92oJSRJVF9WJuHgLFQ
         k3R1JTLutD979DKHcJk8In8Xo+MZWFzzSJkGehQN463/XH9rwuCx/OrcW4KMMe2dAhjQ
         gpsGSiHoSd4wVaaWscimaB77pW+bE42jq2hd61o67A5uflygXdnaKBypU+YBB6eg0tVP
         /6nqPNe/mv4bH0xdIszXV5zLujvJbUy5fOrQzI2eOqVwh39Ec43S8lhKln1SWEPoXoes
         epYHyevv+rk4oy8Ugg+CIlO3/9OqssOcODHCn+B8Jo7QAdghiTl2BD+rEYUtLCdbVTZA
         +2sg==
X-Forwarded-Encrypted: i=1; AL+hErEYkHrlzCDKB9gkpNj4luufEDZ33/wZ5qU0HzRzdU1V9lkkqEh5oMD54p3NOj/fjK27lkVemdgm1eJt208=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHiKI1UiswL6NX80lcAH7d//ERyetaB1HsSJ/qwIQPo/UfRpM6
	ZUUIIWxjLlukXSWvvFUXHpjoDCSq9B/H7k1fmZcmnTzthcNvf0mq8rvw
X-Gm-Gg: AZFdTZdxUJWN1YPbgS79B5e+OlOQ0/qXPlPuEITUsK+bKOwxhsFfUgswt0PABiDmR+9
	c4DPi6VXy5UM/a2XuY63+yqBjipt1x3x7Owwmz8afmnBf9gfkT+BytdYTGTYjelhGh5M03pBBlh
	Y2CZqTpEmJI7HbAXdXfXiGDMPuQEtgY8wEm/fV5F5mTxdp5SYHUMcmxOg9utGYRJwO+fCbnes2R
	XbSfkoBJrefWM+sbvx5j3XqEUiD9rhKCMgZmazAqhilT8Oz5ITvq/XOBTOH0BNTT8oh4UjR4DIH
	sFktxMBXYrCWOGT8N/pgZ8AabhSQaD5M5NHZJKAtl2WJe3ukf/Vb8uIZBsVL7qG+sHos97I2jh9
	4pwKjFvPRdgP0ziz3NFjZ8+8DIBhjbZ8CrQYseQ4XtAMjr1OEKLhLEeigt2p9K1DPRaAl8gcZFT
	GM6CJ+bIsZYSbqUPdUkjuz3wew5CNKNZuVXafi2Aro3ktoofbFR93ZjIzxUF3bVMAIui2j0peE3
	wOcuFSeTUbVGSdpEzIrvaHDumNXZYAhgJ87vA6cCNoJvTfhorMhBxugSFmQn06FPQ8xDie2Nrt8
	IhaWDfYPEIVAMjMpHBDcLcCJzmmkSKK9hGQ8DGHbvVgW6Q==
X-Received: by 2002:a05:6000:290c:b0:4aa:874c:a1c7 with SMTP id ffacd0b85a97d-4e04aa15cafmr105722f8f.43.1796751973383;
        Tue, 08 Dec 2026 09:46:13 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:13 -0800 (PST)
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
Subject: [PATCH v7 03/12] fs: switch fileattr_set_prepare() to xflags and refactor projid check
Date: Tue,  8 Dec 2026 18:45:48 +0100
Message-ID: <20261208174557.468649-4-koray.fra@gmail.com>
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

In preparation for the addition of masks to the fileattr API, switch
fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
xflags and refactor project ID value check to be cleaner.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- reorder before fileattr_set_preserve() patch;
- restore fscrypt_prepare_setflags() flags usage and add TODO comment;
- move xflags_to_flags() addition to the VFS masks patch.

 fs/file_attr.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index cc1621d3b710..a9a9b1c0f1de 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -185,16 +185,18 @@ static int fileattr_set_prepare(struct inode *inode,
 			      const struct file_kattr *old_ma,
 			      struct file_kattr *fa)
 {
+	u32 changed = (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FSXATTR_MASK;
 	int err;
 
 	/*
 	 * The IMMUTABLE and APPEND_ONLY flags can only be changed by
 	 * the relevant capability.
 	 */
-	if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE_FL) &&
+	if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
 	    !capable(CAP_LINUX_IMMUTABLE))
 		return -EPERM;
 
+	/* TODO: change this function and its signature to xflags */
 	err = fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags);
 	if (err)
 		return err;
@@ -204,21 +206,20 @@ static int fileattr_set_prepare(struct inode *inode,
 	 * namespace. Enforce that restriction only if we are trying to change
 	 * the quota ID state. Everything else is allowed in user namespaces.
 	 */
-	if (current_user_ns() != &init_user_ns) {
-		if (old_ma->fsx_projid != fa->fsx_projid)
+	if (old_ma->fsx_projid != fa->fsx_projid) {
+		/* Caller is not allowed to change the project ID. */
+		if (current_user_ns() != &init_user_ns)
 			return -EINVAL;
-		if ((old_ma->fsx_xflags ^ fa->fsx_xflags) &
-				FS_XFLAG_PROJINHERIT)
-			return -EINVAL;
-	} else {
 		/*
 		 * Caller is allowed to change the project ID. If it is being
 		 * changed, make sure that the new value is valid.
 		 */
-		if (old_ma->fsx_projid != fa->fsx_projid &&
-		    !projid_valid(make_kprojid(&init_user_ns, fa->fsx_projid)))
+		if (!projid_valid(make_kprojid(&init_user_ns, fa->fsx_projid)))
 			return -EINVAL;
 	}
+	if ((changed & FS_XFLAG_PROJINHERIT) &&
+	    current_user_ns() != &init_user_ns)
+		return -EINVAL;
 
 	/* Check extent size hints. */
 	if ((fa->fsx_xflags & FS_XFLAG_EXTSIZE) && !S_ISREG(inode->i_mode))
-- 
2.56.1.dirty

