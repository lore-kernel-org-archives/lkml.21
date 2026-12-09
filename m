Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845844;
	b=4bly6egtUksRYyp5XocbLvl0Cnn9MrkQBdHlcRPLVzKJdd94rHD+oCWU+KuifqjsyyV6
	 ftgnAn5lmtpQGMwndktTfLGi2/uoZsF/xkbr3WN2Mv1xWnbWVcpeRfWR+p2RyVjzo4nar
	 W/DasLZtoQROfvPJ/WDmh+h3hqUMCfAEC3+U2LUieZGwLpLFkP50qZ/4c2iurNeiTAc+t
	 dl9YyNezGXYj77k1SHCgzwLvTY4oQWDyyBaaGg5LSSVCZAcFtY6NzotqUzUfks0sqYD/L
	 bTOXrbcvuBRgKqS10tE1Umv+cya/y+giPxVU8q3pc693vYdE0oIr0lOJqKMt8lcOD9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DrybwucdlH3Ljf94I5Ba7VnNHFkHG4x4binLWUVXWuc=;
	b=u0yTNqcRD3WDB+vOk5Vaxkm2IIYwfpxqImKvRzqux/s1G/6F0lVHS0i+67Yg68emc9PF
	 1d0s/MHkfWnomuEwpmpp2dUbPV+WN5lWdw4HfcuBDmGss2Bqs0pFx641W0ICJ8oFA4GUV
	 jlQK3aszwrtXrbi1rTMAcB8BGtq8J7OsPo+Dj5bDgeDvmcjb4ATJnY4u1eRTfW2whn1DN
	 ahvzOWix8m93EtrrRk5zPmLpQOz/xbSRGyCAXipmcbmzB+r9U4dlmeAaxj8PgEfzubXw6
	 HXK6NtunbqhKdYcyqf3InTumiUNuS+lW1JwEDePVaPE3ZyK/KVm3bbiXDXAkFQ+NoVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmenfZIP;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1526606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1526606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmenfZIP
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55d3563e50eso14629261cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796845843; x=1797450643; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DrybwucdlH3Ljf94I5Ba7VnNHFkHG4x4binLWUVXWuc=;
        b=GmenfZIPqcuhHoYDbYJd3G7NNrKRZapfZslJh4QLG8APTiJWrgPNsrWnxOrp1NNq8f
         RCebwOFrPqiij4MoZHsl+/y3Hm2l2ZA9bJUXoFbJkf6Mef1NEBHWC4To7JaMWjlmfKj8
         bHCQ2h38b6wC6Qp54yRgsc4pXEvAO0E7tc8R/GUkGBVWwYcG4EO1A4ZmgKMG5cNDbDHw
         EKTe46zUCxUP9Yu5oUwjjWSKk8p+GZlD+BHVRxYVFGspWr1LVYCa203Fr1ZIl52h26bY
         v854atAMuuHqgtfoNdBV4TxLv4x5B4MP5Sj7rbZepJIPk/wVk8UWeaMqvQvNYuG7qJb2
         cKYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796845843; x=1797450643;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DrybwucdlH3Ljf94I5Ba7VnNHFkHG4x4binLWUVXWuc=;
        b=0pcGAWN6E6pVFAxFKTDaRMAssK9vCFxON19AH0WyKRWjc4yWSc9WceUaFVEm+7ZfzP
         qytFs4COdavKbsGJRwLvmInkKsssSj8QsHTGVh1vi2Up10YTvOQ9kDJb3DjSHBxBOuvb
         yvdQGAhzWY1urChhpmzPm10pkIJQJGC6V0ORmEYplm54nAtp2ltCitj1h4vEGMjLvLtK
         UKLM9ujvrphcOgrgUfmGSjWTBAYoFXQFBG7mN1puBkkPOYNZJvF8OMjcNmmtjza+uoL1
         9FRyl7A36JGuLY4D0iT9p8geMKrYsRTeVsxAgXMKfHFf1gfC9y1vrFO27SfXGenEpntj
         jscA==
X-Forwarded-Encrypted: i=1; AL+hErFWz/fhyGCpkRgcTg2azxT4VQ/58hGcJwMvmXH0IIAZ4FjJMLf1IBMW9lrDMJuK5t85+fpQxr9rzZWrrBs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2K9jVwGNov+Ft4SLY/e9szW2y0aFVtGH365jGhJMa8LXT0Qra
	NnZnJHRu57/9xp5KchY8mNSnIkAzqzh0I3vKT0fwizOg1eJPso1WqfiQ
X-Gm-Gg: AZFdTZddI1+ekAU15my3+qGUimy0cfiN67xibbGjDq9TKPxckNSWBQJDm9RpPVXzwcj
	uNWYjKiVlpxXMU0Yso4iFRI9i7bNHmB1H/Uk/CPuezaj7zls+NXZi42mf+fWgBiRx0+dcRGqBdO
	QEXOZQIjCAXQEkQkhWjMnz1vjIm5iLyLyklhF0F/ZfQtgS+SeRMpVevc3R9JRMLNhE3GmBc9Dvl
	zA2oXKX2tgSWHL8i1YAnsumzGUyNttjgln+DfEUGhuDCUf/3vsd+Ymza4smaDq918m8+t/ZhEV5
	g/yLWtalDBq7BJc2J9qaW486gOipdwoRZUWy55x7CPXWAS2mkhKqriXaUoa7xza/uXxBqGyuF9W
	nssoLzjlC2oHkoxE7qrszu1oUmywXEktNZhr2ttLxXQcaY4dNr+QIDzi9OdO1f+8RYZYbVoROdX
	zTHg9Yj9fjY6NnLO89XH7UZb8ZOSFVn4ACFVvBrtBmF9CfzrYu/H5XcQS6oRFukKn2qLbSuKasL
	/OwT0HkO6dkxf1i6l4A0z2xlQQBpjD+S9r37I6ok680n0xVf2zyX/Tz3AQCFeI2nalfEB3lN2M4
	RRcVgXL13N4ZQz7hsxwP
X-Received: by 2002:a05:622a:4207:b0:536:93e0:4b46 with SMTP id d75a77b69052e-55e7da224f4mr56533751cf.25.1796845842790;
        Wed, 09 Dec 2026 11:50:42 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id d75a77b69052e-55e7c45c701sm29314161cf.17.2026.12.09.11.50.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 11:50:42 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Mark Fasheh" <mark@fasheh.com>, "Joel Becker" <jlbec@evilplan.org>,
 "Joseph Qi" <joseph.qi@linux.alibaba.com>
Cc: "Heming Zhao" <heming.zhao@suse.com>,
 "Andrew Morton" <akpm@linux-foundation.org>, <ocfs2-devel@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
Subject: [PATCH] ocfs2: check target superblock in ocfs2_reflink_ioctl()
Date: Wed, 09 Dec 2026 14:33:59 -0500
Message-ID: <20261209193359.c112a36fd1763c69@gmail.com>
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

ocfs2_reflink_ioctl() resolves the user-supplied oldname and newname
paths and checks only that both reside on the same mount, without
verifying that they belong to the OCFS2 superblock of the ioctl file
descriptor. On an OCFS2 mount with refcount support enabled, passing
paths on another filesystem causes ocfs2_reflink() to interpret the
foreign superblock's s_fs_info as struct ocfs2_super, resulting in a
slab-out-of-bounds read in ocfs2_refcount_tree() (or further
type-confused superblock and inode access if the refcount feature bit
happens to be set). Reject cross-superblock paths with -EXDEV by
checking old_path.dentry->d_sb != inode->i_sb alongside the mount check.

Fixes: bd50873dc725 ("ocfs2: Add ioctl for reflink.")
Cc: stable@vger.kernel.org
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
Tested in a QEMU x86_64 KASAN VM on mainline b83b037f934e (v7.4-rc6+):
cross-filesystem OCFS2_IOC_REFLINK calls now fail cleanly with -EXDEV
with no KASAN report, while same-filesystem OCFS2 reflinks still succeed.
A minimal reproducer is available privately to maintainers on request.

 fs/ocfs2/refcounttree.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
index 4f13b5a6f..56aa222b8 100644
--- a/fs/ocfs2/refcounttree.c
+++ b/fs/ocfs2/refcounttree.c
@@ -4485,7 +4485,8 @@ int ocfs2_reflink_ioctl(struct inode *inode,
 	}
 
 	error = -EXDEV;
-	if (old_path.mnt != new_path.mnt) {
+	if (old_path.mnt != new_path.mnt ||
+	    old_path.dentry->d_sb != inode->i_sb) {
 		mlog_errno(error);
 		goto out_dput;
 	}
-- 
2.53.0
