Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652035;
	b=vW9RXcxStqp6d5OJKH+MAP1LwYJSVDwCM5JuUfNLF1VOftDO1wFFRBcOaTrYE8D7XBaX
	 V2XEutmUEzgLSgRks9JOdw9mFwDh186LP46MbIwuhCL3GGcLAUPhn+IBfj7UyJWNsjcd/
	 nos96QWmLr6qCfdYmMZD6ZoF6vOFL3bPzbdZWORWpWUiVeCE20fd7JdUxwGlePnFLr9kR
	 Pz6uI/4Ir08seu1oxVFiRPKyHfXjIvKrVlMnQwBG3YkeoZOB3qLyycaewDiDuzx4B1umj
	 D44TQIqKPnGC2TWtqMoM9NclLIpIAzphQNmPdPNJiuWd0BUIYJPCl9BwfZq+QxU3o7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UUB8V0/8MwY2iJmCMpsBnBNugdjrZ8aC3pFdM0bUdeI=;
	b=A6IQphuFmUtPdWBoxFnU9IzxnTLZwWZN9VhHseDdBHqf4pmA/gGwpxS49+tDKcytkNge
	 pnF2haYWkpvTdJyBUNwTOMDjzmRWgQxYrnc49MRFmfgPQWwe58dKqCDtgk4gZpBvz3zfK
	 ie+jPYnU8QDGIvMBTBBJ3kCFyEsr5/DM+SNsjLjjU/3FsV7fn/tEZdziFXb85aj+reOym
	 CxCRA3a2a7FDxqHUHMP4RLEZiu7VFIYi+yExTI9besXngJ/iWoow1r5b2T5CKmTDQ3DHK
	 xG1XSUtFjZmNOkQri8WYlQE+g6NkAdY30msfAFEFGXHaqeK+KuM+dga0Fqzx2prmPQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=YiwW3oVX;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F522606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F522606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=YiwW3oVX
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso1773897a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796652034; x=1797256834; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UUB8V0/8MwY2iJmCMpsBnBNugdjrZ8aC3pFdM0bUdeI=;
        b=YiwW3oVXz0n8ccenG1VmpgF0WzaS9CF71If5S3VsNNuCz0juR9m+oxGqUUijJdgNOq
         jsoxzkjZp1LLBBWGYA/kjFXl60lOlJi6ufnsz5k1vHoBC36BMLSCmnWEw1w8/ee6rXHs
         nby5Fp5cd/Cy0SOaIxsLi4ouPNS1AQ3hLkGGM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652034; x=1797256834;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UUB8V0/8MwY2iJmCMpsBnBNugdjrZ8aC3pFdM0bUdeI=;
        b=tJKVlA5SaN3oyb1eF/77+9FJbin7QnSXeWinukCeuqxt93WerWRSMiPeUwC0XiPjCm
         VFEEtSQdFQX11lKQS/qZ2hBtNS27m7/RIfRFXDuIrAczAnmG/R70cberNEqggxoRdDUi
         yXeBmIaCYdIfPROKYgQPGqNk9BLMb2NCmklMwhMExMhiouI8L2oVvllsfznOrMcDRbTW
         0DPhVS7QVgzwbkaNbWy3bLzeuWLTsXDqYXctqBSHKVPn0vo/xWJ4qiHDzfWV8zYrzD0n
         G8c54B+Q2XxDH/C52/kKgnxfpQ/TzPgoX7WFUAf7lxCShH265WV9sG9zEmOoiWxi+Whr
         tjzw==
X-Forwarded-Encrypted: i=1; AL+hErFsXpaV1nUt8wVlBOZFzuelRHJ/Udx2iX+RH7/15bKEkwMpqTQNexJBiAITS4m7MHaDC9Q16541f8PlkFo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqpnRofsswB/ZXLkUxjkitpNs1cUtO68GXhvrfI9Eb43ah8wDh
	peRLc0bwasB8HRpGXeP3CCFUF5MC2ZDtDX+Vce6iArd3VoRQZtbX7Q3roUb/FEPcyyw=
X-Gm-Gg: AZFdTZdVG6B4FLa3aeqy4Ry2l+ZtkGSEAWpFX9Ca25PyJg2uTDLjqPoQxfiMcd/2ZvX
	k4Tx7gPkfP1qlPHg4Nvs2qdFaNq/V42hqLM3HDa4nTuUZ+WMGTUlbK/0sgetPuoireI54BHpB4O
	kzhIp94xZO5haYoYQvidBx5KTdP7wH7pjfEQcHAu9v9ckPJaQ6SEs9oc1GAYQQUZD84YsK6aa6o
	Ww9Ml2WtSdmzH2HHGvkb+tTZNTVPmYiGv+N/0dm8KZngwEjkCU4p7d4IN7buU9jsRJmzOdWwpYv
	9BiGAYV06SDyQXe8d/y9FOXnn/xaPbQjrjU8/Hh1vZCMD2BBY6GGYdmBs1QowYkMSLYwYjkj1bC
	VnyFhvKHAQpvf99jMdLq36MaC3Lk7FzSgFT+pJFMacCYuUKZKaerjYdVAkFiaSi3yrtRdKnfNqL
	mp6GD5uZpalgxrwnY0P6P+6gG+v5yNjFGn3oKiLf+H3waooezisoknUXo6h53YZq9Y+iDvmsTrb
	fW+1uJpLaLDZtNj1j9YsYkInJVuKrp7CcE0pxwZSkGbxczdbBUjBhipKXeODBKYvmIkceAqu0Ap
	ORUQxNCmI4NYJABiUHOOT/Dzeq718kTbE5Irv8g30m5gLD59YIXE/3MxtiFiW48LTxV+R2hOfUu
	T0iQz/Ortp+5UujC64SuExx7WI/29VxGvfKaWu1lqDiPD8s5upkbGxg2sfJXskaIK
X-Received: by 2002:a17:90b:17d1:b0:3b4:a7b8:7d97 with SMTP id 98e67ed59e1d1-3b5e0567a99mr9832994a91.9.1796652033841;
        Mon, 07 Dec 2026 06:00:33 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1235ac4d5sm4958566a12.15.2026.12.07.06.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:00:33 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: "Theodore Ts'o" <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] ext4: don't casefold a directory before the encoding is loaded
Date: Mon,  7 Dec 2026 19:30:27 +0530
Message-Id: <20261207140027.2577907-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

EXT4_IOC_SET_TUNE_SB_PARAM can set the casefold feature on a mounted
filesystem.  It writes s_encoding to the on-disk superblock, but the
unicode map, sb->s_encoding, is only loaded by ext4_encoding_init() at
mount time and stays NULL.  ext4_ioctl_setflags() checks only the
feature, so FS_IOC_SETFLAGS then sets the casefold flag on an empty
directory, and the first lookup in it passes the NULL map to
utf8_casefold():

  BUG: KASAN: null-ptr-deref in utf8nlookup (fs/unicode/utf8-norm.c:306)
  Read of size 8 at addr 0000000000000018 by task x/9441
   utf8nlookup (fs/unicode/utf8-norm.c:306)
   utf8byte (fs/unicode/utf8-norm.c:502)
   utf8_casefold (fs/unicode/utf8-core.c:110)
   ext4_fname_setup_ci_filename (fs/ext4/namei.c:1226)
   ext4_fname_prepare_lookup (fs/ext4/crypto.c:54)
   ext4_lookup (fs/ext4/namei.c:1547 fs/ext4/namei.c:1619)

The filesystem is a plain one from mkfs.ext4.  The tune ioctl needs
CAP_SYS_ADMIN; after it, an unprivileged user can set the flag on an
empty directory of their own and do the lookup.

Refuse the casefold flag with EOPNOTSUPP until the encoding is loaded
at the next mount.  Loading it in the ioctl would not be enough: the
casefolding dentry operations are also only set up at mount time.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 04a91570ac67 ("ext4: implemet new ioctls to set and get superblock parameters")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested with KASAN on d70570cf8003 (fs/ext4/ioctl.c as in master and
ext4/dev; linux-next differs only in ext4_force_shutdown()): 7 of 7
boots hit this before, as root and as an unprivileged owner of the
directory; none of 7 after, where FS_IOC_SETFLAGS fails with EOPNOTSUPP
until the next mount and casefolding then works.  Reproducer available
on request.

 fs/ext4/ioctl.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
index 83630cd40712..f3870d84cd26 100644
--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -629,7 +629,12 @@ static int ext4_ioctl_setflags(struct inode *inode,
 		migrate = 1;
 
 	if ((flags ^ oldflags) & EXT4_CASEFOLD_FL) {
-		if (!ext4_has_feature_casefold(sb)) {
+		/*
+		 * EXT4_IOC_SET_TUNE_SB_PARAM can set the casefold feature on
+		 * a mounted filesystem, but the encoding is only loaded at
+		 * mount time.
+		 */
+		if (!ext4_has_feature_casefold(sb) || !sb_has_encoding(sb)) {
 			err = -EOPNOTSUPP;
 			goto flags_out;
 		}
-- 
2.34.1

