Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795964820;
	b=xmkO0UsisAv5R1/hpvbk5ruPR+aToii0iaZcjRCAyZg06NcyzCNWPiXxIFJoXOfYM+vz
	 53XngC/IY08e8SS8Jb2Sa7xv4VhSqgmdWPWkWx7Aaau2QHttIoExLJkutKQw1zLKsjGG8
	 JWmKA4O0be0NUTD5OiNqB9PzCCbxT8akpyMA9hXWXQKfNURmvoVOZdIeLLqk6klHDCh1j
	 y9Rmo4b+vRpK9ngZPNKJZiPF9q5DjFNM/zyItu/3IgSDTNSFLFG++f2ANL/iViysZJZM0
	 eOTKPGkonDkFT0wzJyan9DCi5uB7UxUauIWI/aQtX0y9GWjRv5q7Ec4n5+vFyQi9R0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795964820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=uZd13IGUb6VYblkQkxbBGkYYHKT2sAu63UpUy4G4esg=;
	b=ARZ+s1zoTCy9m1vnS6Ql8q6Laom2nR7cf5zc3WHE281+QE7eFjLD8I4V4gAfSiVz7oAw
	 ABRdRavb3GXST1KMTZDiKSRkz5du0kEGrKGAUAVbN7d/wza2ZhL40BOSqX/+vXaFGjbXY
	 ofj1uoy8y+7kwz4GD9sLs/W/9jcjlJ3BoVbnYevKlcCjvm22SyZDCEXjXqpklWNuEDFg5
	 oGxqv7T/Em3yvjphN73HneCxSmK5XOvquwfP2SqCHIxogGgfPqhbrWstQ45TTPM691dGs
	 9rB4i32f3CZcV3Dn++PLvE2VG8nDF+b0m9x88Yohzijtt3nSLipkgZ7w8mh04/ozkUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wn0oWzxb;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B62B4606A32A
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B62B4606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wn0oWzxb
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4e2fcc300so82535627b3.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 07:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795964819; x=1796569619; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uZd13IGUb6VYblkQkxbBGkYYHKT2sAu63UpUy4G4esg=;
        b=wn0oWzxb39y8DwcxohUkmZ+RkF6XtPJKZ+FKhDozN7up0SSo5F5rBoKR+IqOcn/BV4
         AQKgFiXs3TVzwFYgTO8Awph1YpPLc2QB/fdG/QQGMuwBxoISEEDwQrmrpZFekxC1z6N5
         kFCCR/tzoEJzJ7uip8l6goEF5kHoErxTLn+/0iUv6N48feEFhWXQaYEA/lZGfqFnkKgZ
         wv6RBRcqxjJBzjMOF0ZXly9CQWA80JaEV+jFbqhsyYc3g2WSk26cEp+0/vd9JWAzWJc7
         9buybM3xyG/g32ls0wzb4wXll1rek9cKy49xccxFVBviYRLihuBJITvla2edOMED3Zfh
         8qXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795964819; x=1796569619;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uZd13IGUb6VYblkQkxbBGkYYHKT2sAu63UpUy4G4esg=;
        b=fW+9xn2qlV42HJbo4FCAjQJeT87OBgS5hSPK9FbLmvTjZJZ/iIWwa/bnpmR3J9UQYS
         vuHJ+9Urmxx5szAhSMV5qO4nroCDrdn6wUQRu5ylC02X9KY2abOPJ6UOTBvElsXmrVkR
         DGqPLcicevqzuFw3QFz3bNk/47cNAGoszzYv53N8zZCCqtpgn5sRc6J0GfAXSPI5yY/x
         p9Il64AVjMESt+EXc+Nvp7kouUYIAtcZnAijbTR9wIQDuk+SUlWln51Gw4I2kU28LmmL
         JSr2vny2j1q9W+99L1O3xbWU9S/C/sXbN+Ht+9vFoYfkK6hcUu8uIsquBxx36JDZ0e1E
         c+Rw==
X-Forwarded-Encrypted: i=1; AL+hErHX5bJHpiCcIeNlI+fLDeOtQRvbn89Dr5TpSxHDBj521XerKNFJ4rKyznA5u7nCw7VEFruYB4d4/rrJlss=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4fWrEcot00cyADLpn7rhM4gbkDSSsEjkLi7NRXbAhnLziAVJf
	nBmiJ+Nl/CnN507t4iimBlVdhBrEOPu+MvygYcheAdB61v4Bo/0KY9BiFnHlvkOTieE=
X-Gm-Gg: AZFdTZccm44qkN3SC55479pxByFtHXZJDAmqDe3+fucUZ6cTS9c9lm3uj3vC5VJrfQu
	oklji/CbagTaM0p14Gxkytw5rmQxLEu9+4mbRTp+M/zIcatFyEmqAbOcdDwCxM5MMHb2no/gyd9
	QH8lIr4hU7DnrhH/zMPrBBf5LS8GUA4VFHBGLxSyWW39qzkNhDBJ3m5yQ9Ki3HS/0zrumG4nJlA
	umsTt9ixeK3Nk19rqpXBJXonog1bJjgZQEnhYDBs7aDYo0B6X7TQXEuKouMCZsYx7vwDE+hp845
	13G0qOegErGxcH5tAFWR9ENW/l6JnCmUF6wPlHWjjqn5czDEuc9OnFzdtkCkOiZKZaiUaN5DuI3
	J0dZCYfjED6t98co6FVe6PgN05APkCLL9cl0LoCjrEnJubyNrGqK+aCEvBXKxb4xTTQPOSiweS1
	w09n+K/cy8Cj2NwgjIwzSRHsjM6ppG0/mBp+bUV1IYtwJxCyhNnmuzbaieWFNKK1v5idVSPIsLR
	54MykjGK9UYwD59knitCm+ZAaU2W7poN9yEmK6PcEsxWf9BhU6E3xP/IJyn+/lqUloicHCIuc1O
	LIjbGpxqoffOPGY=
X-Received: by 2002:a05:690c:650c:b0:8b5:341:a109 with SMTP id 00721157ae682-8b52049cda8mr115418917b3.52.1795964818690;
        Sun, 29 Nov 2026 07:06:58 -0800 (PST)
Received: from [192.168.56.1] (104.244.89.145.16clouds.com. [104.244.89.145])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm270930086d6.37.2026.11.29.07.06.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 07:06:58 -0800 (PST)
Message-ID: <6b0c3f92.edd7c018.6fd88.e89b@mx.google.com>
Date: Sun, 29 Nov 2026 07:06:58 -0800 (PST)
From: zhengzongmin <zhengzongmin8@gmail.com>
To: shaggy@kernel.org, jfs-discussion@lists.sourceforge.net
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [PATCH] jfs: skip BTROOT tlocks when releasing metapage pins in txAbort
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

From: zhengzongmin <zhengzongmin8@gmail.com>
Date: Sun, 29 Nov 2026 23:03:24 +0800
Subject: [PATCH] jfs: skip BTROOT tlocks when releasing metapage pins in
 txAbort

syzbot reported a slab-use-after-free read in txUnlock() on an aborted
transaction (extid 706dff62c3dd6a366ff9).

diWrite() rebinds an inode's inline B+tree root locks (xtlid/blid,
marked tlckBTROOT) to the on-disk inode-extent metapage without taking a
metapage_nohomeok() pin. txUnlock() correctly skips such locks with a
tlckBTROOT check, but txAbort() does not: on abort it calls
LogSyncRelease(mp) for every COMMIT_PAGE metapage with mp->lsn set,
over-decrementing mp->nohomeok to zero. That lets writeback free the
metapage before an earlier lazy transaction reaches txUnlock(), which
then reads freed memory.

Skip tlckBTROOT tlocks in txAbort(), matching txUnlock().

Reported-by: syzbot+706dff62c3dd6a366ff9@syzkaller.appspotmail.com
Signed-off-by: zhengzongmin <zhengzongmin8@gmail.com>
---
 fs/jfs/jfs_txnmgr.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/jfs/jfs_txnmgr.c b/fs/jfs/jfs_txnmgr.c
index 083dbbb..a5f1ed3 100644
--- a/fs/jfs/jfs_txnmgr.c
+++ b/fs/jfs/jfs_txnmgr.c
@@ -2618,8 +2618,15 @@ void txAbort(tid_t tid, int dirty)
 			 * transaction(s) but has not been paged, i.e.,
 			 * it may be on logsync list even though it has not
 			 * been logged for the current tx.)
+			 *
+			 * A tlckBTROOT tlock only rebinds an inode's inline
+			 * B+tree root to the dinode metapage in diWrite() and
+			 * never took a metapage_nohomeok() pin, so releasing it
+			 * here would drop a reference we never acquired. Match
+			 * txUnlock() and skip these locks.
 			 */
-			if (mp->xflag & COMMIT_PAGE && mp->lsn)
+			if (!(tlck->type & tlckBTROOT) &&
+			    (mp->xflag & COMMIT_PAGE) && mp->lsn)
 				LogSyncRelease(mp);
 		}
 		/* insert tlock at head of freelist */
-- 
2.55.0.windows.3
