Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939954;
	b=o8SnSOYrFgM3dHygxtnWKLdvxtdh4Cwlbr3s2GTwAVtkaZtdMfSRuF+/b8lLG3Dz4h1E
	 cYzSj8BGP0TywrePJqX/TYBL8/JwRjDLauDz94TFWBBe2KtrkibVqqJas2HInxbsva6q/
	 JB3aGILqznfJ3sJpjww1Bt7yhXfhg8yS7TTwTNVGvlfunGrSSJMy/PzoqKVLAGnDIT3IE
	 5wfAsZIY+IWwNLS/n6iyxfppk0kZEr4b/PVSezHUsjWYzi/y1bdEVWxgi8OFYVi2pGgfg
	 HPgnh0Q42V86AQfVtRF/SVHRolMVCMzk2xPQbR8BlzaP9RwBpNtgmR+UvLPpOYLtofA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6Y/wgqWF73bNFg2EV9C5HqFIR3ZwFEojbjKeVQJvOtU=;
	b=h/dBSxM/NgKmx1D6uY5+Gs664Bk119ESLL+YdyeCrFczW1X06sKnqJ8dO/6I9Zn/2Y9n
	 s88Wlpe1l6JCOlsjG2Met8rcR9Epawk/kzFVq7KbggcImSdGz8VBqcCjuctH6flweqoG4
	 fZvLk0x9uK3n7SSC/hzD8mMFlimRyKW+W/lITBLRLDxEGHzhHMTS2pQZqyrx03PYnfkkU
	 u5or6ECR3UCRP752wf+gJYtpBEAc8m1pygEpG7piDMTpDKfl16cB5CMkFrgaeQj3c7vlG
	 Jj0GvDeAPeHTXLm3iRoY2kIid6UrR07mX1/m3cS8Vc66vq76Ld2zetM4EEORSdUROzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zdh1z7Es;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F91606A687
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88F91606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zdh1z7Es
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso1346971eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:45:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797939951; x=1798544751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Y/wgqWF73bNFg2EV9C5HqFIR3ZwFEojbjKeVQJvOtU=;
        b=zdh1z7EsKYNjxf4JXmEnLiPRa6A3Kysz8uP/RVZBmeRH7J41ou+a5wEmSIdLqOpttJ
         UBvqJ7WkxW1YhiVZMdsUbt8GWsj4dXxOaDbPm53j0spf52lFlRiXZHO/hy3S6OD8BxCS
         bii91ldSaHaalqdmFrmTl4AjgamUrf6yUtPEunOD9mSMI85ZLOkXnqaLn27/Hfq690+m
         7nIOh7JLMaClgSPyrdMnvXyfu4ReDyThFDmHXbtwhPb+7dX7VQyzx4jwW92sTMNbxpzs
         7sm1dhKh47QU6aobayFN4NUc+utMgIUHKI1oRM9/2Fc3AXA4YpdhH0uZLyl7LClooh95
         SNYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939951; x=1798544751;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Y/wgqWF73bNFg2EV9C5HqFIR3ZwFEojbjKeVQJvOtU=;
        b=laIfV026La7OQI4beS5wpE9ifSpWUQGzvoPWFeVNEM7d3BF0POewfp8Bj5kv93dGCh
         QmJDy5p7iEBdBZ+ArVRs3nHN8ghZpci17Mss/Lrjr2FdrQb+smgBUEY8kD5JeTWntFPn
         TonTAGljeqyv01ADUBgDD7dZ9fptndjiAR15nuFnbsVSL0PyECEpL6YdJoxCohR6H7GB
         OnXA3VTN/TS2+ajl+nShhLs7oby5YlLbq1JpYKHIXQup7V0CY3iWKsnEBQeey9Lw9vgv
         UM9UMNv8RGczzzKjYIHSTv+jpbZbDxszcoJfc2uJ5BaELvjvNyFiNHCRpgoslZ70xlLc
         53/g==
X-Forwarded-Encrypted: i=1; AL+hErHdg9x7PkXrRLNZMM+SO5286uTLBZ3JxOoBGHXuQ9f8Sh4m59FZB4PII1+pH7kn6nAz0he86QT6cQDUNcc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVNOBpaJjHZCAgv0DTrz5jK3y6EquxZCnXcS57KLHYNwpTdPuF
	atKk6TlIL07jbqkJ5kD05tlKsxQIMxtiwrt3jSPdyLHvn44y0dwvET9t
X-Gm-Gg: AZFdTZe2VCH8kFdFOwLG3zxn/zOp/KxHpCDnH4A+TiHaLDZLO3/QkU667rWcJ5lBt5B
	RRYqpqJKyq4+2og56AcQ7OmPgfRT36tjQQKsWXII6pKHA39O+uoUPJ733+NkvgCr4VOZzOSRA64
	oefRHhU9s9KevErbT7LU8DPhj87RC+7W2u5ZbMbgw/SBULGew356wJMXme5m4UTX/PJKvNnCHOE
	ekO0By0T+uacJXTJ5MPD95OXRjVETq4+GgnK1bRDR5vMf7o1ctJNNRCRg0sw5ctZl8GqTPhrrNP
	PiOrZc3zu6AP6Zy9S4Jhw1hbqcHXMH+ZKOCU5Jw7QlmISSuji53E8ZmEZcG0rVpndWtFLX1LzVX
	mcZItyTFT9rA1Ufb1xrmY5oR+0M35kDUBnb7m294ojh83xA9Wb8Qb4VAAL29/FaqTWoo/kcou+E
	TuRUa0hzH+/WyPI5tyQU/fYpPkdGhaD2lJOTNjzR/tB6fqof0Iofef9tMM6VXhqBYnvtPVSpI6d
	d2jnSODs7KQTYoaPfEprY2Ww/0yHHzs0WQULgHwaqwOt/cyj18sY1XLhI3vX/u9V01UdM5f5n4k
	duPMyHYxMRaSLh9bxtCwYWgXjJs/2PCGF1SA0keePL+AvqI=
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr2392489eec.0.1797939951379;
        Tue, 22 Dec 2026 03:45:51 -0800 (PST)
Received: from minseopkk ([183.109.0.156])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm1099051eec.29.2026.12.22.03.45.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:45:51 -0800 (PST)
From: Minseop Kim <kimmins2003@gmail.com>
To: Dave Kleikamp <shaggy@kernel.org>
Cc: jfs-discussion@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+29eda1328acf6cf2dbfb@syzkaller.appspotmail.com,
	Minseop Kim <kimmins2003@gmail.com>
Subject: [PATCH] jfs: validate db_agfree in dbMount()
Date: Tue, 22 Dec 2026 20:45:15 +0900
Message-Id: <20261222114515.191966-1-kimmins2003@gmail.com>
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

syzbot reported a general protection fault in dbDiscardAG().

A corrupted image can store a negative per-AG free block count in
dn_agfree[]. dbMount() copies it into db_agfree[] without any
validation. With the reproducer, db_agfree[0] is -1.

dbDiscardAG() assigns this value to the u64 max_ranges, so
max_ranges + 1 overflows to 0 and range_cnt becomes 0. Allocating
zero objects returns ZERO_SIZE_PTR, which passes the NULL check, and
the write to tt->nblocks faults.

dbMount() already sanity checks the other AG fields. Also reject the
mount if a per-AG free count is negative or larger than the AG size.

Reported-by: syzbot+29eda1328acf6cf2dbfb@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=29eda1328acf6cf2dbfb
Signed-off-by: Minseop Kim <kimmins2003@gmail.com>
---
Tested locally with the syzbot C reproducer: the GPF in dbDiscardAG()
no longer occurs and the mount now fails with -EINVAL. Freshly created
jfs images (mkfs.jfs, 32M/64M/70M) still mount, accept writes and
fstrim works. I could not use #syz test because it is currently
disabled for email.

 fs/jfs/jfs_dmap.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/jfs/jfs_dmap.c b/fs/jfs/jfs_dmap.c
index a841cf21d..14b3c1e41 100644
--- a/fs/jfs/jfs_dmap.c
+++ b/fs/jfs/jfs_dmap.c
@@ -298,6 +298,14 @@ int dbMount(struct inode *ipbmap)
 	bmp->db_agsize = le64_to_cpu(dbmp_le->dn_agsize);
 	bmp->db_maxfreebud = dbmp_le->dn_maxfreebud;
 
+	for (i = 0; i < bmp->db_numag; i++) {
+		if (bmp->db_agfree[i] < 0 ||
+		    bmp->db_agfree[i] > bmp->db_agsize) {
+			err = -EINVAL;
+			goto err_release_metapage;
+		}
+	}
+
 	/* release the buffer. */
 	release_metapage(mp);
 
-- 
2.34.1

