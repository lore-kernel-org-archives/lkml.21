Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751984;
	b=p7fkBKmqbhqygHO+wdyhWhkvAv+/YT93+QIsboKBS7xcYkX2PwQdiES/POgy4f0BjNkY
	 JGwE9mqu9NxyjNEXboIv7X+OUzrzdeYd1OVkABtjY6Gb3PWAoFIjtpCwofvm3tuUoTLJI
	 EeqUq+DRyHvvNc+s9oB193wLKpzfMuDTEkj0fXjyD+R0LsSnrP0YDOP73GqR9vbmJ0ZbQ
	 3Uhu+IG3lna7fNFnoAZnid2ev5BgAG5OhjDA5toWb5AhiQ4JDB9Ty6IJ1s/mmq8sOG8Ub
	 5qmgaiI/R3RHXKXXY1TktQQlCG4zLuQE7H2uZs+a4ROHeQBLmHkJ9bcnAPFrPYSfUYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nCKTBSThQuVrb/C5T2oQVYuBhK022pBOYBPHjxcf250=;
	b=LOl5LgEcKTfiFzdTL9EonWW9DqVHHPzXTmq/Nz8QGJwu3Y3qWRBGmP40FBOQ23300/af
	 Hq9YO+ZVEBQwa0I0ZSsX/uqLlmKynOOEI8FARvI6O6ZQW/jRw+K3JF2fQ76mEIc3j5LWV
	 8Ne720aO+BxnNN+P5fi7rnipkWl2wV2lHZE036CkyCq/uh4vVxL+IWXfgjVyDAmJXVcBS
	 ySvEUDbq1WaRLOLbdTSsNe3aljp7m3nIvqca/HL45rbNaSjIMfH5L9ksbbStiw5oEKeY6
	 4A7AE68VXXHwZQ10lmKoBTMjZqwl2TGX7q2prccdjprxGHFazGQ0gFG+8XbjDtswnmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0aWS5oA;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA8D860A6F60
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA8D860A6F60
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0aWS5oA
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso33975e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751982; x=1797356782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nCKTBSThQuVrb/C5T2oQVYuBhK022pBOYBPHjxcf250=;
        b=P0aWS5oAEGi47C7Q/Hpn0AxyhToFdULHC1+eE4c4vV0GOmAKmbdHBHmiUr9H866Tep
         ZC4c8NLuSNES1HtXSQjx1EZM3Oh7W9dUNs6pgx0LPTig5D4McNvNbBjOtnGL7PaJvFj6
         kfvgKxK1MQ5lKhG93ay0O8XVH/a3NKXgzlhoco0cQ14jLh0uiJYHtTtScPOPVQJeBSm8
         Np219OFlyBRwn4kTanIRPRx9/tqq+3YSysm4LROEGzzFmdKhVmn093u6PiGUzb1bkieH
         hNzsKemgMJ5ZfVSouOZI90LRE3rpQqePiYH0crf/CvWwlbIp/c4JUsa6IfHgeBAkuXcy
         oIHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751982; x=1797356782;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nCKTBSThQuVrb/C5T2oQVYuBhK022pBOYBPHjxcf250=;
        b=MRWRAbkfobQZnlo4S26n/4n8wkTjbu2uW69yi/VE2isSPywN2FGfv0IJJHdX5Y8zwB
         1jWJtuj+KUydqvBZRJwWb54DcyyxWmuK1aQgpXacYq0z/mmWBR3CAxkEfVdJg2VXSQ2/
         ivR0AnQpUEjzTaVC9PHPJDR5gzC+a64t3bJ/1AMtLVMmR5hCdsaor5/IL0xdo1vC4xJY
         pnkSVbZZC4CYniTk5xSjPRBazsv9uD8mLZ5hfdxMe6PQ+ZtN/QnjRM1rNkvzivNAUb8s
         9m9eyBz+dKpnGkuEVZx06MBDkVynkKmdeabrBUvhtJVC9RFDiwQqj6GU5MbtmD5Z+cpR
         eH2A==
X-Forwarded-Encrypted: i=1; AL+hErGnzWgujyJdXucTQYFhj9Nw2uykWFYK7CP0Lv3+uFfqJJ9rV5UkZWlcX9mC+ANukJEJgy0v64skTxJBkyo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ON9bpqTw2f4rs2n7+lcMi7f9HYn+PEoIENJiE6+UPRteJoK6v
	0tIkHABljvEc7siU0J8HoT2Q4n1Wm43nTZksREBMVN4sWbOYug4pWB1L
X-Gm-Gg: AZFdTZfvyXXjOPXgdTN3EDvWrg28WX/efcFWbU5o/C02ZgO+D8DfwRhUXQgoJuedn1Y
	JDPXDb1Lt4hISlEFx8YS626wr0zrhFFPlAKXl7I+BdVH/1tQYkHP9AEPBOmQz8XBLXM69ICmNQ6
	27J5606gY90NNO0nOEVP3HROFe/9UKNBC2ybaX6If9K1W7QmKpRPfc9ye/fvwaSJ9LBV90BWsnU
	qxMN1FgPUwVYIu2ydOTxgad5MlYLJ25IC97wlxywWwPZZU/OqwXq3CBwG5uumGl1TaERvUiayTm
	f0fi3PgihbS5Xtoo3Ywv5AjFUyAkP4L62OwxEc+3XMXYoHFysf/UXQHUUni0l+bR+RDrMHwWnc1
	UrvkDHMBG9IMW5VWZlaAIARwFE5Gik4Dkh2e2pFncfPsCNvW1e1jLR9F6l5MD+b2AHyuRWG3ktk
	P93lVe/jWsvpwIjsfvm0ACxfVRQs1zEYosLI+6r7nnVXz0gCKjHrcq/sEyv3yiP4nh0nhGyAp7I
	m20dMJ4nVJXdmP/kU+63c+SwvXF1KipKHOAIUFmccuhvqBikwoqoGLd/zs+WlZ5uL1k2nW0L5OA
	rZ68qo35ViqfHFKwKq8V7zaz
X-Received: by 2002:a05:600c:4f0c:b0:4bb:7007:4a5a with SMTP id 5b1f17b1804b1-4bc0ed341bfmr1314385e9.23.1796751982101;
        Tue, 08 Dec 2026 09:46:22 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:21 -0800 (PST)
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
Subject: [PATCH v7 08/12] fs: let filesystems report fileattr masks on get only
Date: Tue,  8 Dec 2026 18:45:53 +0100
Message-ID: <20261208174557.468649-9-koray.fra@gmail.com>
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

Add transitional get_only_masks selector in file_kattr for filesystems
that want to advertise their masks on GET but don't want to receive
masked requests on SET.

No user exists currently, but it will be needed for ocfs2 (see the
thread in Link:).
Because it's part of the VFS masks architecture, add it now.

Link: https://lore.kernel.org/DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- move overlayfs handling to the VFS masks patch and drop ",overlayfs"
  from title;
- reword commit message to reference future user ocfs2 with link;
- clarify get_only_masks explanation.

 fs/file_attr.c           | 2 +-
 include/linux/fileattr.h | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 1f335dec37c5..1ae4cf0bdea8 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -405,7 +405,7 @@ static int fileattr_set_from_masks(struct file_kattr *fa,
 static int fileattr_set_convert(struct file_kattr *fa,
 				const struct file_kattr *old_ma)
 {
-	bool fs_has_masks = old_ma->has_masks;
+	bool fs_has_masks = old_ma->has_masks && !old_ma->get_only_masks;
 
 	/* Pass a masked request as-is if the filesystem supports masks. */
 	if (fa->has_masks && fs_has_masks)
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 8dcabbb294fa..724a71287b74 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -89,6 +89,10 @@ struct file_kattr {
 	bool	has_masks:1;	/* struct has valid masks (get/set) */
 	bool	use_masks:1;	/* in-kernel callers need to set this to use
 				   masks (set) */
+	bool	get_only_masks:1;/* Transitional: filesystem doesn't support
+				    masked requests on set, but supports
+				    reporting its rw and/or ro masks on get so
+				    callers can use them if they want to */
 };
 
 int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __user *ufa);
-- 
2.56.1.dirty

