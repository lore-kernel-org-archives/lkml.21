Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881767;
	b=ZvxqrsptX7a0lM6fWjIGH545Sv3uYot3SpHzj44GOQa60wu0+cdHNi7Xcp4kbc/FEFBr
	 b8JuxQzUUc9kn2NQIIWAiKNrO5tA/Z1P2LVIoXKb6FzMXTHMwvYwRaYnQ/hjI9pqPeCX4
	 IhNk3WKkANFH65aZkmBrq7d6Um1sitzf3WGHAUXoLnMn5dYidGD14d2HHlevoiWblEHSY
	 JwbcYjswTk0Iq6uccFTkIJHadXpfQFN+bDOmympMYngWzmn757CAcc2ylIsQoP5yHp29b
	 aJMzSHdCiOIE8dnoIsukAY6wb+IB7h+K1eUgJ4/ab3q2ZbzLDb2ak0gaW0VYNlNN8lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4kXNuObVFYSRQvUetTfYy3Tck0EZFV3bKi35/t6SPX4=;
	b=Xb/cPBqg4lnxVdVkTUo4lLkpV2eTLtshQnRQQETy2cfcep+PV6ae8pCnXZhOphTV1eHp
	 rUPnTYsb2CkHRI6paWZdyKEPKQ9dfIrEfVngx+oSBxjdxGcA0PCGDmDSYbsyqOFXiMRXR
	 Lwqh6H+ezLLlJqqIrDXbPaZo716p9PMCJ36FYYbTVQVuR2qxm5+9X9vyxNw6Bo/BdLUIw
	 tteV7TRW38KWaef4Zx6D6tXmw+KMZ34k4bE6SueYSKSsN94jzYq/jiU0s2tXA7R4nl3rD
	 4p9PfUha10YEVPOmbTbagfqIIb5Ju1n48zeG4vgK9qmjVUmi83oZMufkHdWiuTsbcXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6jAYt73;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03305606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03305606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6jAYt73
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389b4de3b08so14121eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:36:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797881766; x=1798486566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4kXNuObVFYSRQvUetTfYy3Tck0EZFV3bKi35/t6SPX4=;
        b=u6jAYt73lz8d+qfXZWzgMZ3EiU1uX42ipX76/QTU3wpFUPcrBHZWqEMLtYnWUurLHs
         IwhrOFB/Weo+YW1GtMF34JtLBLlvLytepItL8G6AaPK6FCNGjzRiGuA2DaAHFZe/R0ie
         csjpTK1kMIdiZpcLg/axNKT+MMjixYIIycVFm/3UVEkyKoQnS/F3ZhZjqV95fdpIhQHF
         MR2CH6IYfXkBXCTwbBnlUCa5xeP8lXKrOsqGe4OVMhd+Rx45Ssmsk4QyUMariwF1ZO5V
         GqgHIvCDYlJeCCZui7XxqosvhERg8CLbdmo6IIzXRnmq6Hd/l2BTQbDR2VltGQ9DaTpT
         /q0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881766; x=1798486566;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4kXNuObVFYSRQvUetTfYy3Tck0EZFV3bKi35/t6SPX4=;
        b=oqsaW4aIq3lKhcqEBp8fg/aUPMjk8kU2Z58nmKPNgrqgr3BZR15AoaB/DBp/BrUUn6
         CUUFvCHxkNebfk+IKtphE3bbvJS1Ey/mITKtPTMoBA0vqC9XgADyCtbCuQj3KFjNbiDW
         zuEsLP0pa4zMq8FlBKGsVqkVmRiWRWkxIsojTPEs2s45A4o2aOpC2p0r9X6Zo+JEGiNm
         ZXV4DlJ5kYSv49Vj5yocQaNHcJ3NSSYtnz3M6izeARxdAY1jdldtBUB5Q3J1yyrAJeJS
         2fQMgqV0noFzGwbzUuPSZk3GrOnqHvNzV2sQzYVycqtbYLTkry4gBzuMNWZ5Pm7MdULj
         GtJA==
X-Forwarded-Encrypted: i=1; AL+hErFikgWt8fxPtQs3xI2dCgURaLTGt+1mMlyiSYKIKD4l+n8AX936SxTdf0PqBDAr2XpF4OxeYaRMZyJNXxU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDtIFor5i9PTW2OS3AcaVeP6DEP/jAhgeFl9Ms8qRaxnZTHXFY
	77DTvnOM+tDCFCXaA1nW0D44Vwcu8sb66cIGNfUHnMF3Elp6WQzHDds1
X-Gm-Gg: AZFdTZdYm+oK/W1cRunXVqwLTHm8T81vgKWFXxc21TMLDPFUXRuFBYSnUzGR3txz3xX
	RWtD8TfrzfRttuKAm+j2Y6VJTlR4j8MhHmyV/Cxd+H0opqnnCY+nvns8yJbKfUZDQpT+uggSm97
	xc2kv+MoJwi8n+2eMVUSG6XZ5oQu4hNNbnUEydTLBu/jReeRImyU8ITOa34WsE2SItJKg0mOjMg
	in45EtSePQCDdUouleezg6KF3mPz0w0u131z76BXcrncJq2oU6DCl8UUQRpfoS6CtbEOILc8WS3
	WUcNO2PDM4/4kC9joAgTcw/C5w8bACJzX0slla+mGEhprMwvymCyTx6UjJJq1FkiZkaUkwpFCH3
	mqRy8skT+CcJR6ettTMd1A3exw6R29SwKhyg97UrXGXMnwxTPZoapCfXLPLLtU7/Q0yxy1ESlu1
	nAuaI68PiNNzDdvnHm3QNWFg+YyKEdRrz6L894t6YSHOCfTxEh/wUXfh4Bak3kPa0onxtgTCM1s
	Ckpx0W2kImXaggx2j2M56D/0HUGj2UBplF2AaliVY79djXgEoaZCp9vwa9cNgBbYaT1L4B9yQA5
	hmbuVKQLtA3VGbITwAadJlPJ0BPU4kg4ImObaY8sT0ei4VKYtSDTcLXpWpfPf0+wTvig9PuRDJF
	rTA==
X-Received: by 2002:a05:7301:e04:b0:386:b5ce:4627 with SMTP id 5a478bee46e88-38a9a4d2628mr11969578eec.30.1797881765903;
        Mon, 21 Dec 2026 11:36:05 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm26917441eec.18.2026.12.21.11.36.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:36:05 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Hugh Dickins <hughd@google.com>,
	David Hildenbrand <david@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Zhu Jun <zhujun2@cmss.chinamobile.com>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	syzbot+aae8bd56cc1c38d50ec4@syzkaller.appspotmail.com
Subject: [PATCH] mm/shmem: mark lockless accesses to struct shmem_falloc
Date: Mon, 21 Dec 2026 19:35:53 +0000
Message-ID: <20261221193553.2875942-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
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

shmem_fallocate() publishes a struct shmem_falloc through
inode->i_private, so that shmem_writeout() can see how far the
allocation has got. shmem_writeout() reads next and updates
nr_unswapped under inode->i_lock. shmem_fallocate() updates next and
reads nr_unswapped without that lock. KCSAN reports both pairs under
one title, for example:

  BUG: KCSAN: data-race in shmem_fallocate / shmem_writeout
  read to 0xffffc90005897e20 of 8 bytes by task 8505 on cpu 0:
   shmem_writeout+0x307/0x9b0
  write to 0xffffc90005897e20 of 8 bytes by task 8506 on cpu 1:
   shmem_fallocate+0x764/0x910

The race has no functional effect. shmem_fallocate() advances next
only across the folio it holds locked. shmem_writeout() holds the lock
of the folio it checks, so its range check gives the same result with
the old or the new value. nr_unswapped is only updated under i_lock. A
stale read of it has the same effect as a writeout that comes just
after the check, which taking the lock would not prevent.

Mark the accesses with READ_ONCE() and WRITE_ONCE(), as commit
5af3f83dcf2e ("mm/shmem: fix data-race in shmem_fault") did for
inode->i_private. Zhu Jun's earlier patch took inode->i_lock instead
[1], and Baolin Wang suggested this marking in his review. No
functional change.

Suggested-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reported-by: syzbot+aae8bd56cc1c38d50ec4@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=aae8bd56cc1c38d50ec4
Link: https://lore.kernel.org/all/20261111084155.80971-1-zhujun2@cmss.chinamobile.com/ [1]
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
Zhu Jun said on 11-12 that he would switch to READ_ONCE()/WRITE_ONCE();
no new version followed, so this picks it up.

Tested in QEMU on v7.4-rc6 (292ac9b693fa) with KCSAN (strict mode,
reports limited to shmem_fallocate and shmem_writeout) and lockdep,
using syzbot's C reproducer and a swap disk (shmem_writeout() needs
swap to reach the check). Unpatched: 123 KCSAN reports in two runs of
the reproducer (about 14 minutes), 58 on next and 65 on nr_unswapped.
Patched: no KCSAN or lockdep reports in three runs (about 14 minutes).
Built with GCC 8.5 and W=1 without new warnings. The patch applies to
mm/core for-next.

AI tools assisted with the analysis, the code and the changelog.

 mm/shmem.c |   10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index a571310..0c0a1de 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -1941,8 +1941,9 @@ try_split:
 			if (shmem_falloc &&
 			    !shmem_falloc->waitq &&
 			    index >= shmem_falloc->start &&
-			    index < shmem_falloc->next)
-				shmem_falloc->nr_unswapped += nr_pages;
+			    index < READ_ONCE(shmem_falloc->next))
+				WRITE_ONCE(shmem_falloc->nr_unswapped,
+					   shmem_falloc->nr_unswapped + nr_pages);
 			else
 				shmem_falloc = NULL;
 			spin_unlock(&inode->i_lock);
@@ -4012,7 +4013,8 @@ static long shmem_fallocate(struct file *file, int mode, loff_t offset,
 		 */
 		if (fatal_signal_pending(current))
 			error = -EINTR;
-		else if (shmem_falloc.nr_unswapped > shmem_falloc.nr_falloced)
+		else if (READ_ONCE(shmem_falloc.nr_unswapped) >
+			 shmem_falloc.nr_falloced)
 			error = -ENOMEM;
 		else
 			error = shmem_get_folio(inode, index, offset + len,
@@ -4044,7 +4046,7 @@ static long shmem_fallocate(struct file *file, int mode, loff_t offset,
 		 */
 		if (!folio_test_uptodate(folio))
 			shmem_falloc.nr_falloced += index - shmem_falloc.next;
-		shmem_falloc.next = index;
+		WRITE_ONCE(shmem_falloc.next, index);
 
 		/*
 		 * If !uptodate, leave it that way so that freeable folios
-- 
2.53.0

