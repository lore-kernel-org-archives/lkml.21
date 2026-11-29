Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795957838;
	b=BQjY7j9xXJ6OcIzQ0TpowQzR8KWwOPHsLhPpYeN6jaOBGpc0uuCZfaP4KvR/cZgiPL7S
	 OMz8kenTX6rl2fwA/J2NHZWBQY+10wZyQEJwALBrGJsGt4ymBgm+3NDizoKUFxbxZunkl
	 /hYY80DKzrR681/dlB/IDDuLzFL8Ro6yRgesfKy9xrBokDHzqMNDNgmZ+Cpgtlam1KFIC
	 I3Mdbt3nCoXgefshpYbmXUvho64P9ww4FzW1JrQTScJzCYnI+smM6DdP9ylQ7QTGHqhoS
	 GsK6L7xkOXEofFYEfbtbQI/SYsjBl4PP7StU8QPVPxRYA8mmR3LqZqe5gofl9XcQQsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795957838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=40SoilEFJD1KLyo0u6fuFjRTobROX8sdbcMWh/KVnyU=;
	b=vcjJ8IB7oB6RXYlt24ow2ZN/045Ecj8nlppPwA2zpGwk49iaEviL//bMF51GwSpuexMD
	 45fCQQFPTUV9nPSGvWLUeaVjHEnIgomnlGFgOpKwvj1lqlBkRGd+//aRkwhCPIyIvnRCB
	 58Z6wVWZCKhGCNWuc5VfXACiY5lJvK2Mcu+/9YnWgyfu+ZJcA3+oysVmxaG5Xbmocp3VB
	 oNyXLSos1gHbhWwWgx1eqOWvlsGkwot8+lwK95dvA29j74V6/2Q2ujHlPUXfE9kI8v+NV
	 /Kx+93ggG6kmifN18wlOiOSUQvqBW716wg5KwGl1Nddh0fTpFCTugP9Bd3J8roXZJZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q2f9UMwH;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB0B606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:10:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BB0B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q2f9UMwH
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ae85add4ceso69224051fa.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:10:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795957837; x=1796562637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=40SoilEFJD1KLyo0u6fuFjRTobROX8sdbcMWh/KVnyU=;
        b=q2f9UMwH0PYqycAYAj27HNkv10Mv/8pkPhTpxhgaM2guXNxhajrE8n83Yu+Y/19Zb+
         jhxWP4qifxcquuJtVf9Pc3mwXD/tflmNPxE7Jje9RPZzdEQvFl4ZCMPyUDdkCjWtUGch
         AE+ZGdpGZL80na3dxFgMAe0D1YK4bQ9axJgqWQ1RrISDd/QeDMyvXKSdxLrN0Iay4Y5C
         pAobbN89q2TcxdlQQQoPWXpirJCR+Yu0IP7vXHjVnyWSzvydmiweUpEzIEZl5q4lbmzz
         MBbpJsyNO2WtE9ybqtPDeFfsMUxcvi7WVWDB1wxqCb6GeqbqfrtYw1uwUBev44Uy+of5
         NZFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795957837; x=1796562637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=40SoilEFJD1KLyo0u6fuFjRTobROX8sdbcMWh/KVnyU=;
        b=Gd3SjZpk2rRFFwnIAXnMLbudEYjUZT0Tk1N8l+M3rnKGGpJ5OgbTFH1zV91WkwFpTD
         xZsyXmgvX+l6wLiyFppKzUT4grXWcTs1KyB3YDwR52rQsOnFxVJTreeCNKJnQvOHyZ5J
         P9RETjduOJ+bnM/gLojnnLpX1hXZZiXaeWdr2bDbz0d1Pu3epSRwaXiK9sj1vrP/1LRQ
         W4eJRZea6LflSdJWqJgcMYXTCP9S0qWZTxFBsf3vc6h2EFcMXGRtM5aBA86pgWR3Gj1E
         uWD19dJQ+F2pUYwghARxtA6drK5WZqtW86Q2p6UyFtBiCshVQy1tPSp2oA3CUgzDTELU
         ps8Q==
X-Forwarded-Encrypted: i=1; AL+hErHy68qbx+sUKB9VodFTlRqPKD5LZh2rdo8VsfExxBoxlaKOBzTZIpLZtRjRl//7MrliMVC8/kVlpui2/4o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MPYA9dU8U+UGNnCRGdvAunK3tkEcXq6mQp3m1yCo2lc0jr8g8
	sz0Z3TonDd2yJf3NMa0BKyKJPAtvzBN51YKqfLjVJUzgt59hzNhpSvMk
X-Gm-Gg: AZFdTZeARETmAC0kZ/SanYB1iy0SAu5+BO+IIVj3EGdR2xn4u51eC2fvmcIj41yKIUz
	y/Ntmd41xpZOEKpoBBmc6CoSYFr5vTNI8pWieAkouGWKepxlWQQQb2x6+plSzSkRWtuwKs70vLN
	nVAvyKEeaMbuuNHWPggpAVSgWrT/axrXlWb+hs974QHKvCm/zt/hlamZRjk3CGcfBIi5JMW17UH
	A5t2fB8KkN+Le8qYT8XfCg+jwWC7JqR2NLVor9+nWBXNyj02dEdItqBTDsbesvqAGrdM2LerxVZ
	szyMwA2d/AAwGc1TLvRd1lJMxDjCdfZFrd0NA17EGfrkz+J13xXz5nf4dDHlnLxabLPUpeTG2dl
	2IssQBaXJWjRN81D6sbgJVyw/nny1q8ELkaQ6rbsbEDYwm2KJO/QseHUbipysdLaBrdpJqnflqC
	LJ7fBek75NxIClOI1fhpgBodW78EcauEBPSVe7n8O0veWtRDZDh9UC+ZxKkWe9fLMcEQBkRvm9k
	nhzDvnwGrgqUKrQjuQ/+sTEiRHmjo0dmLn8fSeK7uzSlAYWiv+1aQRrLezdS4OF8fL3Qm9/8bg6
	RjdZscbyEO9SwMvwpOzO7pNm4yv1JHIZSq0P2C3CRSFqdIvrtgwbmviNlzE0nmgGocOcX9U9Gjc
	MNM/l+pRIApOHGQZ/ZVJl6Y9/RcH0AaOawwg0cGZpzz1/r551u2gGQW6m6ek=
X-Received: by 2002:a05:6512:401d:b0:5c3:38ba:937b with SMTP id 2adb3069b0e04-5c338ba94bamr2805257e87.36.1795957836439;
        Sun, 29 Nov 2026 05:10:36 -0800 (PST)
Received: from Lauri-G-Pro-14-M4.intra.lakuz.com (n2vuxeelhjcjzleaeka-1.v6.elisa-laajakaista.fi. [2001:99a:2ab:bb00:297d:e668:90c3:9a3a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae8050fdeasm80640031fa.15.2026.11.29.05.10.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 05:10:36 -0800 (PST)
From: Lauri Gates <lauri.gates@gmail.com>
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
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
	linux-unionfs@vger.kernel.org
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
Date: Sun, 29 Nov 2026 15:10:24 +0200
Message-ID: <20261129131024.92875-1-lauri.gates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129024233.2361718-3-koray.fra@gmail.com>
References: <20261129024233.2361718-3-koray.fra@gmail.com>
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

On Sun, Nov 29, 2026 at 03:42:30AM +0100, koraynilay wrote:
> +	if (fa->flags_valid) {
> +		/*
> +		 * Assume that if the filesystem supports masks it supports its
> +		 * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_rw_mask.
> +		 */
> +		changed = fa->flags ^ old_ma->flags;
> +		if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask))
> +			return -EOPNOTSUPP;

I would like to ask for a change here before v4: let FS_IOC_SETFLAGS
keep working for flags that the rw mask cannot express, instead of
failing with EOPNOTSUPP. A sketch and the reason follow; would you take
something like it?

I ran into this assumption while putting the may-share flag from the
FIEMAP thread [1] on top of v3, in a series I have not posted yet. The
flag is read-only, so it is reported through fa_xflags_ro_mask, which
the VFS fills only when the filesystem sets has_masks. My series
therefore sets has_masks for ocfs2 as well as xfs. On ocfs2 that broke
FS_IOC_SETFLAGS for six flags it accepts today. Five have no FS_XFLAG_*
counterpart: SECRM, UNRM and NOTAIL on files, DIRSYNC and TOPDIR on
directories. The sixth is COMPR, whose xflag from 3/5 is read-only, so
it can never be in fsx_xflags_rw_mask. Each set failed with EOPNOTSUPP
(QEMU, v7.4-rc1 plus v3 1-3 and my series); without my series all six
work.

ocfs2 is only the first case. Of the filesystems in v3 only ntfs sets
has_masks, but ext4 (DIRSYNC, TOPDIR, JOURNAL_DATA, EXTENTS) and btrfs
(DIRSYNC, NOCOW) have the same kind of flags, so neither could set it
without losing chattr for them. COMPR on btrfs is the case Amir asked to
footnote in 5/5 as "RW only via SETFLAGS": with masks, chattr +c would
fail the same way, and the footnote would no longer be true. With the
fallback below it stays true. FS_IOC_FSSETXATTR is not affected, since
it has never been able to set these flags.

The sketch, against v3 2/5: when an FS_IOC_SETFLAGS call changes a flag
that the rw mask cannot express, give the filesystem the full
read-modify-write request it got before masks. The check quoted above
can then never fire, so the sketch removes it:

--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ static int fileattr_set_rmw_to_mask(struct file_kattr *fa,
 	if (fa->flags_valid) {
-		/*
-		 * Assume that if the filesystem supports masks it supports its
-		 * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_rw_mask.
-		 */
-		changed = fa->flags ^ old_ma->flags;
-		if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask))
-			return -EOPNOTSUPP;
-
-		changed = flags_to_xflags(changed);
+		changed = flags_to_xflags(fa->flags ^ old_ma->flags);
 	} else { /* if (fa->fsx_valid) */
@@ static int fileattr_set_convert(struct file_kattr *fa,
-	if (old_ma->has_masks)
+	/*
+	 * A masked request names only flags with an FS_XFLAG_* counterpart.
+	 * FS_IOC_SETFLAGS changing any other flag (e.g. FS_DIRSYNC_FL) gets
+	 * the full request below, which the filesystem handled before masks.
+	 */
+	if (old_ma->has_masks &&
+	    !(fa->flags_valid && ((fa->flags ^ old_ma->flags) &
+				  ~xflags_to_flags(old_ma->fsx_xflags_rw_mask))))
 		return fileattr_set_rmw_to_mask(fa, old_ma);

With it, all six ocfs2 flags set and clear again, and nothing else in my
xfs, ocfs2 and overlayfs checks changes. The cost is in the contract: a
filesystem that sets has_masks must still accept a full, unmasked
request from FS_IOC_SETFLAGS. Every ->fileattr_set() does today, because
has_masks on set is new in this series, but the documentation in 5/5
would need to say so. The other way I can see is to keep the masked
request and pass the unmapped FS_*_FL changes beside it, which needs a
second mask. That seems like more API than the case needs, so I would go
with the fallback.

[1] https://lore.kernel.org/linux-xfs/20261102193533.93690-1-lauri.gates@gmail.com/

Lauri
