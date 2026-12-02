Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221361;
	b=TSJkyDTZcX0W8Pn5Au/pTUCc2FTBm4x5A2TP5wuVdttIMhSJGLmpxNKPPc1KSmRRyaeg
	 6edtFbZbZpfClL6cMhRdu+TIqpuJVoWI45sVJtCaiSDeUwHr6SbK52oOyINQO0vgv7ux4
	 QKZ+ULdxqJm2kEfib+nCETyQpZvhFqX5zf2rrZ1+GvET8HHCdpmjdKkmpmSDzKqidScES
	 /mQ/WFO2mjyykmZl2ZRI2n+47b18/ZDyrWhbtsHdZDUMMPoYaPaLn7TYvd2o7yhs2Cw2E
	 n10mjv7gtcL4eN4ToENHV8uX8PM+xp+Uqn+onrsPMQ2Bp6DrYiWzkEyfDFZfZ55JYCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2+VQ7M206y283A8e4gAA/CUE7nJaowcEgmRavJz8q+0=;
	b=DN8UKA4r/pbrzmWwWRTS5HSrww3Iw4S5UdtqPL2B1FUQYdhHrh69KSHzhR1IYCC1X8sk
	 nedWpmuR1pXMefrwe5fWk2bsImSQfSnY4V9LcNZww7o9O0+c0f6R9osyEFhjuH/Ty5bs/
	 8wBB2czNgUQ0xAez4UXBQCc+qPvy8cug+ab9lqBEopZghcdU8C3tQ07jVhSguKqhFZVQv
	 dD50T6cRBbUi9OPQqNWJU75ZCkHlgW6XVBeTFPQEQtRpZ21+EKsKwlJv1Q8S2eN0vhvoZ
	 PEr+u/FnbTYx9c/Hk9LjpSUbwzSq6Ih9+XYmIZJgKVknG323bNAdV3cpaAPniHNuGTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=daOhNXQU;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56178606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56178606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=daOhNXQU
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so9261037f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796221360; x=1796826160; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2+VQ7M206y283A8e4gAA/CUE7nJaowcEgmRavJz8q+0=;
        b=daOhNXQUxXqbcue2PgqoLizE7RBFLatMhUr/5fT58pAZkSDit3YUfNdgmkQWkaqoE5
         FCOLlyNGBKN0FHtoIs8WoKf7CbRY07/hqNdT67FdY3js+1sjrRdCxY6Qn1LuN1AJcHra
         B+EetuxxoQTK/MEFy/k7wnKCqoCUfsXcXU1xKzJs0OARfIxhQidEiEFEv1Z9g5lgIa6D
         REBw99tMunzDP22L5MFYO9zle+y3X4jSTMAEx5sglx4lS54LnuEu6xxjHKL93iR3TPTP
         e6vo9HeIlN65v4uauAeRqKwAGOKrX6eU2VB7QxBg5hVCn4SsGlXqedIPTLIkuvchfSRM
         JJtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221360; x=1796826160;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2+VQ7M206y283A8e4gAA/CUE7nJaowcEgmRavJz8q+0=;
        b=F0oAppmPnkUdLuHXTkSSxZLfT0JStslj0P/xMqRVDPgTHO1Qe+/bIcvxbGlWl4ODPE
         tiuYtGr/xkCprpP9xq/BuBc2tqM0gJYHd2H+VqDaD4Y3TEhfl+GFRYtT/6vRkC4HdmxN
         q3NZIcSBKAAD1tDo5WUBpHZQsFarjTetFDxvyHhTQMO0vtedWKhvC95CzJboKWtG2d6N
         1sYjn2ECLTqKGtxwcagszTugu9/t4k9EE3GP5hOxoa1qBEjNvf3jvXPxn8Jb/DScWB7n
         7Ww1p3/nIF5ht6Ssay0DZ8lKBIVMivud7wSkGNx1iMYNJE5UaWBDvB6Yh06+hEBwrPW4
         /T+A==
X-Forwarded-Encrypted: i=1; AL+hErFV+z0ED5liFzPutdnlHTVdppWsnLVwpH5rp/5vsE/Ilb1zMTxD6chYxeXw+I8uoZxWxExJKi4Bn3z/3Pg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pYqiSoZpSw5FH9hJehyqzrwC++mHVQ+Hy0ez42DUiwDqGNZZr
	f1R2ywRJhdbURSd1ouSMIA/DfmvAK/ALqNWd4v14/aSTYEsgapVkUXY=
X-Gm-Gg: AZFdTZe175u+wOJWfkGjDZs7IdE47GitGmdz1MpRSTPj6EYIW6k8WgzEFFwse2jwom2
	P35ocYfxRTBOajFcb7wyH2q5d8fJKv8TMPJ6wNb388KrCsLTBFB5jAG5Gmq/c68bl2eM0565wTz
	l5+t9Y4WSvz7XQICesv2DVFGtuaYg97J2lpNTuFcoCtbXZ2mVJUfwndRY3bq7hHo/6XOZV1BBMZ
	lpny3mmDnWT9RKTpY6mbxnv+k4YlV6e9HcKD34QGMoLYdd3S3VS3554SyUQpMpo4Eo+g9qYeYLs
	YDelzdQKfrDPp54Ldq1UoU9JtmQcMSIkbiQDUShCnmcpiKAEkjRxx+k9kuaWtDNDYofADXHDOZx
	yAL11nLpL/2584ZQe0Lq6l272O2+03AnLWbP8xEmc7NkDHGijY2cwEptGoYwAUxwbYjKKYi/EmL
	cLiIffcNpHvRaw0PtSHDH2HYi5hsXm2MbjEauVjXST2mct2VSggrS1gyUaMIJNuBlwpfXkVsH/L
	Gx9jx1Qj72S7bVhDP8iQF3qnOMFFFKXkejX8avggb/7HJU5rqPGR0xfPA+kijzC3+S8S1tuBEUb
	d54TinAECO1przdqQ66YQQXwch9cyJ9vGegv
X-Received: by 2002:a05:600c:8b83:b0:4a3:59c9:a747 with SMTP id 5b1f17b1804b1-4bb8880642cmr759544385e9.17.1796221359527;
        Wed, 02 Dec 2026 06:22:39 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm76528647f8f.1.2026.12.02.06.22.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:22:38 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: David Woodhouse <dwmw2@infradead.org>,
	Richard Weinberger <richard@nod.at>
Cc: Haris Iqbal <haris.iqbal@linux.dev>,
	KaiGai Kohei <kaigai@ak.jp.nec.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>,
	syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com
Subject: [PATCH v4] jffs2: free xattr refs before deleting inode cache in jffs2_do_clear_inode
Date: Wed,  2 Dec 2026 14:22:29 +0000
Message-ID: <20261202142230.2786265-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

jffs2_del_ino_cache() triggers BUG_ON(old->xref) when an inode cache
entry still has xattr references.  This can happen during unmount:
generic_shutdown_super() calls evict_inodes() before put_super(), but
jffs2_evict_inode -> jffs2_do_clear_inode -> jffs2_xattr_delete_inode
only clears xrefs when pino_nlink == 0.  For inodes with nlink > 0
at unmount time, xrefs survive past eviction, and the subsequent
jffs2_del_ino_cache() hits the BUG_ON.

Call jffs2_xattr_free_inode() just before jffs2_del_ino_cache() in
jffs2_do_clear_inode(), where no spinlock is held and the semaphore
in jffs2_xattr_free_inode() can safely sleep.  This cleans up the
remaining xrefs for inodes whose nlink was still positive at unmount.
The earlier jffs2_xattr_delete_inode() call at the top of
jffs2_do_clear_inode() already handles the nlink == 0 case by writing
delete markers to flash; jffs2_xattr_free_inode() handles the
remaining entries without writing to flash, which is appropriate
since the flash state is reconstructed by the next mount scan.

Reported-by: syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=44664704c1494ad5f7a0
Suggested-by: Haris Iqbal <haris.iqbal@linux.dev>
Fixes: aa98d7cf59b5 ("[JFFS2][XATTR] XATTR support on JFFS2 (version. 5)")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v4:
- Move jffs2_xattr_free_inode() call from jffs2_del_ino_cache() (which
  can be called under spinlock) to jffs2_do_clear_inode() (which holds
  only the inode mutex), avoiding sleeping-in-atomic (Richard Weinberger).
- Use Haris Iqbal's approach of placing the call just before
  jffs2_del_ino_cache() inside the nodes-exhausted check (Haris Iqbal).
- Dropped patches 1/3 and 3/3 from the original series; this v4 is a
  standalone single patch replacing the entire series.

Changes in v3:
- Replace BUG_ON with jffs2_xattr_free_inode() call (v2 downgrade to
  WARN still triggered syzbot).

Changes in v2:
- Downgrade BUG_ON to WARN_ON_ONCE (dropped in v3).

 fs/jffs2/readinode.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/jffs2/readinode.c b/fs/jffs2/readinode.c
index 1caabff9dc910..9ff780e5f65f1 100644
--- a/fs/jffs2/readinode.c
+++ b/fs/jffs2/readinode.c
@@ -1439,8 +1439,10 @@ void jffs2_do_clear_inode(struct jffs2_sb_info *c, struct jffs2_inode_info *f)
 
 	if (f->inocache && f->inocache->state != INO_STATE_CHECKING) {
 		jffs2_set_inocache_state(c, f->inocache, INO_STATE_CHECKEDABSENT);
-		if (f->inocache->nodes == (void *)f->inocache)
+		if (f->inocache->nodes == (void *)f->inocache) {
+			jffs2_xattr_free_inode(c, f->inocache);
 			jffs2_del_ino_cache(c, f->inocache);
+		}
 	}
 
 	mutex_unlock(&f->sem);
-- 
2.47.3

