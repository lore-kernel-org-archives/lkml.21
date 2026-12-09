Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797045;
	b=W7iEZMdcnpxbwSgg1V7kkv94X6mGewcVg1+a4XT8o0dBYp0aTD1dEnxrG/XB0dyDdrqW
	 UQqeJeezdYdRhYTStP4o8vhJGt6HEX7xdCiIcZlgZxGwpUMYsElBVssKZqIL5PjVAt4g4
	 MXYgMdxa/epncpEPD6Cj19KmNIdOVGE+hkFC1gmvfQLDmCtZgBbIVIVkIk9oelirfw1B7
	 R91XbAiEMKe8loGrS38KWF6KiIwHGyrO+c3DPaMB12Ik8YJLl0YECf2q8szEmuNjzjXKy
	 C64d6l2vzc+wf5XwoNrvJnoOS+3Xzm+v5fK+SX32EYuPaQadavwc+dXT6quKY0hL7kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797045;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=Wczy7PGC0srQU2mAfLAEY9WE1OHaJYvaX/LCe6Dmbsc=;
	b=STEaAgEYF07OGml4Xy8zqMH/ThjDz+aSpXvDuLs2S5oDvQE9vxyJoTxDPzeVSQIoQYeu
	 fcgAFljY8zbqRMzHZEZwRjvyXdpefZLJFXNdPpejPZ2e/k9gMV4MDccdJ6XxagMFIbpg7
	 GnuDrNTc/9HS5l2+h2Pu7beRAr1Kd/mGuV/xjGELiS6IABs4nbKVsR2wDtsqbs/VBjEhU
	 sndxuH0yGtmlNSjdDLU0UmmXcKENyr79CtOKm9A7tT94ZwHmHRqTMkh5+oumszatNPLSZ
	 iq3kzBgxtCQwDQLPz1QW98P6rdYzgSZZZtKlDo2gyjLS19GLvpc4PN0bbC5krirSDSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=RKY1ZHNF;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C96F9606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C96F9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=RKY1ZHNF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796796985;
	bh=Wczy7PGC0srQU2mAfLAEY9WE1OHaJYvaX/LCe6Dmbsc=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=RKY1ZHNFyB3uozDUOMmOHWYY3Z/0DkPfL9woPOgsjoJGiTA0JgJ9U3EI4BrKx485+
	 9hW31BcUzK4AUsAGHcb1Io/yDv9cwX9wWGcrUeTFqcVgVFOH0p/Q3d5M6phtE9cWx+
	 7j7v9SpPuI7f8J6d26JrN0r8bybq8cXD5HW3CgXc=
X-QQ-mid: zesmtpsz5t1796796971t7f6a1f20
X-QQ-Originating-IP: XNcwQV6LJdU6tTmEyL9XSPv6Ec+qlXzOlYJLLzJPBiY=
Received: from PECI2040 ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 09 Dec 2026 14:16:09 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 16429937170705911638
EX-QQ-RecipientCnt: 5
From: wangyu <wangyu6@uniontech.com>
To: Dave Kleikamp <shaggy@kernel.org>
Cc: jfs-discussion@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Wang Yu <wangyu6@uniontech.com>,
	syzbot+53c28c012d7d8835d4c6@syzkaller.appspotmail.com
Subject: [PATCH] jfs: fix deadlock when using a discarded metapage
Date: Wed,  9 Dec 2026 13:38:58 +0800
Message-ID: <149DB1568EE0BC52+20261209061608.474571-1-wangyu6@uniontech.com>
X-Mailer: git-send-email 2.50.1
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: Mom5ezI3X1cDihpzkztyIRzHHEE/Bngaf4gKnfeBbVGYO8pPk2WFRDGp
	BJUnr5Hs+u72g6pYHc0sQ2EH38ShxWWI1MA1iun+OwhaOATk87+SPxQF+Zaht18B1ervySj
	EGStJKDNFsqBkJk+jctHYmdPtV5Xzm3ARSlkWw60yi1Ck/Eapwwp0krqkjYbCJQPk1Ns4Xl
	rnjYG+QPaQmRd/bJQ/c1wJdue30Zw3YfL8sbUYeBHobpZwJQmmNuSWbaq+fhV+fVgZqSmLa
	Cl+OVFIzF9/jaXqi9tI7yQyYAz51nrmIj9ZowLN546loN6IRyhdAW401iha/TdlyybmE/Hy
	+ZJrCauMt2y3bkLkHUz5phOzvCiBpgb3SLQ2XzGvfThzbIYNZrZOiU/U8rtti0JPq80z1Np
	I2RnLq4SzIjH/0YnDR0MNBiGeaDtwLEP9YLWoL6TT5iwiZTKlgj+iHR2jN401W1rbvCNHGP
	2HJSqa9Qw/w5lL4qlKmZaqivLvtJAUsUgafah1z+KvHJxYDZocqLuBvqi0p0Fl6vFzw6ynY
	SxHsDYr5tHZyRqzLNOPaucFzKe5oViN02not9G/wqJzNUu8NWy3p0UlFMGgLcyNWWHAmC6n
	G+A1mRiKPbnRLvrGJiNpfUftzZHsnDr/dOZ6XtIJyXf3/ldhISn+FWBbvXuDvfC14+7EL8Y
	/8cK/fjh88ufJ2fh7klI4KPgve9476lJeVdvncUsJB3VgNSjuNkc8Ix9R/QAE8G+mdtmBB9
	Bj0uJ52gMNCMt3CHRASXSx+fglYjKmBPjmEWAzevT9Js8DvN8zWRySSMyL4tZFriSiQ2L40
	4VabnaxTGEObxzEzqo8yVEIZYJPf+SWNLcnnvYVe9zEEuFWwK4iIMfjJMJ+jPcz8skaMJm7
	ypBerx0oCAtQELFZctSfDVN/LJchJ+QnZ2kgE+2NvPcwxLoFLzrFEmYZBnKIh0n9zF3NCos
	2Hd7yu9T/CtZf8MjGQdkhPUQjwfTN1b2NqKXWlxRUUnDrK6Hqd/xU959gwAP4D0pTd6Klc0
	2OMuvxBM6LN04oqt95+0IZbekzkBNdnGx2xWGwNAbUQsBWY3oFS5ji3gX44GIXdPFwqh1bE
	Q==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

From: Wang Yu <wangyu6@uniontech.com>

__get_metapage() keeps the folio locked and then calls discard_metapage()
on a discarded metapage in the !new case.  discard_metapage() calls
release_metapage(), which tries to lock the same folio again and deadlocks.
The folio then stays locked forever, and any other task that needs it, such
as the transaction manager in txUnlock(), hangs as well.

Fix this by dropping the extra metapage reference and releasing the folio
directly instead of going through release_metapage().

Reported-by: syzbot+53c28c012d7d8835d4c6@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=53c28c012d7d8835d4c6
Signed-off-by: Wang Yu <wangyu6@uniontech.com>
---
Note: syzbot's "#syz test" patch testing is currently disabled
(https://github.com/google/syzkaller/issues/8122), so this change was
validated locally instead:

  base commit: 23cb64fb76257309e396ea4cec8396d4a1dbae68
  - before the patch: the syzbot C reproducer triggers
    "INFO: task hung in txUnlock"
  - after the patch:  the same reproducer no longer triggers the hang

 fs/jfs/jfs_metapage.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/jfs/jfs_metapage.c b/fs/jfs/jfs_metapage.c
index 41fe12e641ce..42b4c04a2f1c 100644
--- a/fs/jfs/jfs_metapage.c
+++ b/fs/jfs/jfs_metapage.c
@@ -751,8 +751,11 @@ struct metapage *__get_metapage(struct inode *inode, unsigned long lblock,
 			if (!new) {
 				jfs_error(inode->i_sb,
 					  "using a discarded metapage\n");
-				discard_metapage(mp);
-				goto unlock;
+				mp->count--;
+				unlock_metapage(mp);
+				folio_unlock(folio);
+				folio_put(folio);
+				return NULL;
 			}
 			clear_bit(META_discard, &mp->flag);
 		}
-- 
2.50.1

