Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786007;
	b=MIT3pRz/MxP5SjNlVkDzWHI0tFwqWLx+Bfi0AQLd9VxE1jaxJKVQ1PRnULTieFA6gDXD
	 BhNFGh50cH0brS1yvh/hdUCygkBErJSn9b+3qBG17hxgfUZP4IXfJuhMOVaRbiLqFsiim
	 9gyHbYzUynFoM27dGKWjLFfO/RSbdH25BHGwQVGC3QEAe2O8r94I42AqL18ugt49aZkCC
	 RCf535g8e7/iXpiMzj76pinQEAuv9pQuG5veNiPv/a2sbckdFwjYYMdARifKb7M46jXY7
	 FO4lLDYT4sMVDKXrg41vWGIB1qguIDTXBGfWfu5zCmM8stAiubluk/sCzqgE4enaBJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nRxsoD5YjhJnmimS+nI3KrLWYhN6o+YfHsQQqexFgZg=;
	b=UBCHWAiIBxHF3mOTcuOPi/LB1GwIDkj/X0TRiQHkd5u4WecdeGf4hnCMqczQ6a/uF/JP
	 rG/ZWhkjeyLNmHKyOyKwOGhfF10+oWsOssih9xiwEPgHhlNQcG5JEDa7JbZckU6kIL3Mn
	 LR+g1Pz64Z/XedvbHXfjZkDcglBRqJ+PJAZaPxig9/IKfe6pHj0zljbFaM+yqWR+R6LqG
	 TWoN2nKM35YPuaJOqux4N6XfbsaG5t6AW+VXyCmn6FmcfzFtzvx+FVKxbe9nob3hNPn5Q
	 BUYZ+ght7yi/mieYiuT6ei0NHDZs0cD0fGLDAshceTI4+6Vi3/8x1dt6BBhhlhqXkfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AAR3bTAi;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D8B606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D8B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AAR3bTAi
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-7324cbf47c8so281878eaf.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:00:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786006; x=1798390806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nRxsoD5YjhJnmimS+nI3KrLWYhN6o+YfHsQQqexFgZg=;
        b=AAR3bTAivuMIjaww4baxFKiMThnFWMtbFZ20NOynom/o4FByoX0Z4SZxv7i93JOsj5
         5OXPZAX7MfUF/5WQ6WXZrZJ4OyxYTAS8ujRg+y4h9sBCD9VNq3j4ebSF/o1TdEPv8HlP
         u0Y5RDFXJu8+9wSq/Z4uISHR635Pl3BR+bIsBp0GzfcT0Gg9KRSMAwhoX7huNL3e/FAE
         H2sbXIkA2+su/rn+Bj/QpAbI/zgv+o4mnT5ZI3yuFxKmQBAOICRK8zXLAFD7qhhhluPJ
         nt3AHwVAQ3tKq1+0gUHZzkuwnN91LnN/wbvK0tfXqVxFWGYT8xkbYtGHcbdANhZap3PF
         zwuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786006; x=1798390806;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nRxsoD5YjhJnmimS+nI3KrLWYhN6o+YfHsQQqexFgZg=;
        b=f5kqISlGYXQiJi7DtmpaDj5wMeznLGez9ihfgaq+xHIV9/nJLmSnTF424ftksHSoOU
         hnrmsBvIZJIuAR1zz1al2nkFQwrprVK3+Vta5JglwLKCA/4qtYgJ2PaUeczrhNFE3hui
         PDokOedGANmrZVKoTVYJwDSHK/B48p7qBTw4Aaogn8AZmAMK1V7m5y5yrtG/+mjY9thi
         1Bs5pqI2A9PLbNRSJXW9D5Q1fCi8KEa11tgig/e2Av+nHL1aWLJY3TKyDL95dNoxo2R6
         DCrPBKY6Au59CV0Fe11q2wumNE0/peBvfx+xrAwHN3cESPzv88pS9IyoFf4JOZSSL3Qg
         3fSA==
X-Forwarded-Encrypted: i=1; AL+hErFZhoMz3qayOydrSlVRMG7qOjXVqXNpfGv7eiYa1tTRdAVb0iN1uUeazqZbt5GK8Ox+Ektl7u9/EEn+tt4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWuArKePm0rw62lDfvvUTTvRG3kmDsXFDI1TVcthyHkc/Ijsu1
	0DW5r20Zg4jUDaxJy05oIBvaqJuqEus1XPminz17HM5lE88fUzNrPlozUQANqPg8
X-Gm-Gg: AZFdTZdi7lb6Emyac5wjASbafcxVoEcq+b1KZwKTsE3Z/EoXMtiF5Rlx8MubnzvnWfI
	/Raf8kGJclm3S70QD+eMkLvCti5+PHkxfLoqTqPZCj1P+iCpUf33wrbw5gsSbn10pwF9kLG6N3+
	vKOEsKiMUkvbUIT8DYujEYqqmyjE+MV5STWur7I8jDi+1mvp/avc+gAJq1z9y3StCqZye6p2wCe
	M+DpMBfr66+ep333ch32Qu+1jBlZXmQm0eWbm4nHOwpagULVTFO86xQFfGRwmP/W/pGWXjLXpBw
	V9ViVwLeJJi/PkSeOj9JLJtlOLIZcKS9pmNV2qCOEuH+KOcyHfuyIwstTT15O8ANU4z+QEIdJRw
	HNpbJDf0O6HyUvBXHfrTlHuoI3uT2Iz3MAGmjEtDAGgsuliu+H1nGXKGNU77pHVUuwGl1sX9wo+
	90HSo6zofAQ+bXosSY+0CyOt+e8l68hLroFdCQPVsuW0ZqB3k2cxsB19ZEF/YXjvTET6PXnZKey
	yzbTNYRqxC/I4Z7XUpM/BFo9nAsd333aCueZ+37k7c6Y4a6Vnqqn6a/HxoGA5nlTKv/Vkrm8UsW
	TKlICP6RRinGJtJUk/uAjvXlUGvcTGWUOglzfzd1lD68TwvotXM1em0YK55LtcFmUULo2Y0aZPs
	nUglyaoLOc4ZIlYTvcR4SsrNgajj3Ea19EUod/1k=
X-Received: by 2002:a05:6820:2004:b0:71a:f583:67e2 with SMTP id 006d021491bc7-72ec6f0f0fdmr3083336eaf.18.1797786006390;
        Sun, 20 Dec 2026 09:00:06 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-73248da9b32sm1642581eaf.9.2026.12.20.09.00.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:00:05 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Jan Kara <jack@suse.com>,
	Junxiao Bi <junxiao.bi@oracle.com>
Cc: Heming Zhao <heming.zhao@suse.com>,
	ocfs2-devel@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ocfs2: fix unlock of unheld dir lock in ocfs2_symlink() error path
Date: Sun, 20 Dec 2026 16:59:59 +0000
Message-ID: <20261220165959.3834244-1-bailuyao1997@gmail.com>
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

When dquot_initialize(dir) fails, ocfs2_symlink() jumps to bail. The
bail path always calls ocfs2_inode_unlock(dir, 1), but the parent
directory cluster lock is only taken later with ocfs2_inode_lock().

On a cluster mount this drops an EX holder that was never taken: it
hits BUG_ON(!lockres->l_ex_holders) in ocfs2_dec_holders(), or, if
another task holds the lock, steals its holder count.

Return the error directly, as ocfs2_mknod(), ocfs2_link() and
ocfs2_unlink() do for the same failure, and as ocfs2_symlink() itself
does when taking the lock fails.

This was found with an experimental script that looks for error gotos
whose cleanup chain releases something the function has not acquired
yet. We wrote it for a research project that turns review feedback on
earlier kernel patches into search rules. The hit was then checked by an
AI code review agent, and I confirmed it by reading the code.

The bug was then reproduced in a QEMU guest on
v7.4-rc7-58-gdb76e4b3b62c: an ocfs2 volume with usrquota and grpquota on
a one-node o2cb cluster, and symlink(2) in a directory whose owner has
no quota structure in memory yet, with the allocation in
dquot_initialize() made to fail by fault injection (fail-nth):

  (p43_symlink,514,1):ocfs2_symlink:1846 ERROR: status = -12
  kernel BUG at fs/ocfs2/dlmglue.c:857!
  RIP: 0010:__ocfs2_cluster_unlock+0x108/0x110 [ocfs2]
  Call Trace:
   ocfs2_symlink+0x174/0x1910 [ocfs2]
   vfs_symlink+0x86/0x180

With this patch the same test gets -ENOMEM from symlink(2) each time
the allocation fails there, and the kernel keeps running.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 9c89fe0af826 ("ocfs2: Handle error from dquot_initialize()")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 fs/ocfs2/namei.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test program and guest setup used for the reproduction above are not
part of this patch; I can send them if that is useful.

diff --git a/fs/ocfs2/namei.c b/fs/ocfs2/namei.c
index d8759605786c..a2f3a6a40f60 100644
--- a/fs/ocfs2/namei.c
+++ b/fs/ocfs2/namei.c
@@ -1844,7 +1844,7 @@ static int ocfs2_symlink(const struct mnt_idmap *idmap,
 	status = dquot_initialize(dir);
 	if (status) {
 		mlog_errno(status);
-		goto bail;
+		return status;
 	}
 
 	sb = dir->i_sb;

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

