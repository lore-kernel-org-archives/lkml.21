Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494086;
	b=qm6PMhq7t+xy2NMhEtxgYvqh40vgQ+CbQrZ63iRL/zl6aYGiRbkFUDzwmBa5sfnaJBFK
	 dJ1LTfK7n44Tqc7MnfX6RoYoNYJbfah2Y/I+c+lHbFR+8FEQJZXmMjJcZAVtQN09+cSYW
	 5NkIhSbfeq2BzJj/QE6fvQ+CAk4lqCHcuSqPckGArGq1inIsxlisx/lVYWnby2O9+grJM
	 LR2CPe5Z5/1pczYKOxW7s1hWbfM9SJ/HOTDH55+WbMVcUzIx6IvL9LufMB7S1Q2jjMMvC
	 kAAHhdRifkFmg6WmfVUkx4t23//XnD1fi9vj1wjBlbSxUp3CMvnshTDsirnpEGanrSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xk1iY2bBM7eTYTHjZp4v3o+Bd1wxhA31no2CStIrSJY=;
	b=NIT6l1eXxWDv6uJi9jUwTHXhTmEy5J+s8JgO+Z6m1JUpR2SuitpfPIRIRYgIZpiQhYQ8
	 ImqMJG/d4G9v75ccJJwDZE3nTQGxw1s68Fg1vXz1yxs/LrxSJQo6ZUqtpuBrED5MWj7GA
	 l15b3mNsGTe75dtH1AF0b4R2J2N/ia+gtLaxoaDG0UXyJ4H92eXM5mCfetIaWyfyNzsH1
	 p29hORAm6nFyoHXW5pH10sjM/br8sYSa3u06nao+X/KrfqhB8Sr1ed2MILFG0qJym/yLX
	 dNp9Dam115h+gm+U/gWOF4VsVexErqep41yz+WB8DpHSwMUdnWHnhChCrwSeymLA8vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=go6osGHl;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96430606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:54:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96430606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=go6osGHl
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c344258d79so919309e87.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:54:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797494084; x=1798098884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xk1iY2bBM7eTYTHjZp4v3o+Bd1wxhA31no2CStIrSJY=;
        b=go6osGHllXCogUq8v6b6sDptMc3soWJZrCudutzgCDz7ZRcpZS1wwb3S+JjcXfJeAP
         et124M6rlJQhj50a8RqNc5SIX0VKUzOedjPTPgfWl416GVxNqzqTFuDX/lMI6Row6AQ/
         Bb+c/d0257Cz9dbNk90qAdR8KKB5KULOKGrSEIa/3+q87GfbsxyggFkK5LOTY4EaNx/w
         6HsU/n/IlrE/d5zSsqPg0BV+0CN35puuD9jIBa3EoS8c8FlI72pn65mYBgsKRNxOHcAj
         J8L3U3Y286naZ77gKPXErGtpxO1CAvaUL+9lifbiRCsVAGDi7EimlhRJISjCIFYTaqJO
         yqPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797494084; x=1798098884;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xk1iY2bBM7eTYTHjZp4v3o+Bd1wxhA31no2CStIrSJY=;
        b=Jedt7SvLXtBuFAIdr7u3Sc34rtX+96VGsu6ogHOluvs2f7HsGFK/r3KsxQJMn/w3j7
         Iy8vrXZZcEUPdD6mOhUdY93TsWx7Zoch35oBgp8/fup6l4yros6pRAyFUkUbp577hKog
         whziNub2AQImMrOnTc89mPrTnDC8qWLD1mKHOd/jcoawPrJyn9k5ihwJG/jeLGwb4Bi6
         gNTMrru/NbqTR6vXqLZ/hN/8EwKUUSRa3l28zLAWVnAKSHAYE8LZajJrgHc+/vwQZ7IV
         sV3gEv23E3cHL1KIoHNpJj8G9jWPYOk+5d3TB7ST9dc2jdc71PypPs27A7+Wt88b5tQi
         MtZg==
X-Forwarded-Encrypted: i=1; AL+hErFwt7BL4b4FAlWhyIrfSRhii4KWPj5+na8kUhpft/qjRmaQv2ZlAKtPa3+YJTj/WqScq39oS4MULLQdrOo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH28tL9qXPb+C3j9VrAh+9dnlpPExtdnB+ES6X+9Oed7tCaxEBd
	98Mp7sike9PqnR9s/QTOjr0Z4NRwC117FQzGZaWup5MHy54yCUStr8JF
X-Gm-Gg: AZFdTZfKhF4YJb/oD/Y1sJFBQ/sF0xXOXhLdxpain/hu3HiyEedQ6Xh5RZdGK/AvHN2
	0RaFFHQ9K2MUKs/3Ywnk4hXBJfX+M826SmvID4iC6Qqg1wct9z/2I6Q0qBhP+BRcnUnMiTuaOFX
	82LcjZBQfHmt32QH5hIt1U5ErlSKKbiJcT9T1wdQGtRP3VHuf2Uwf0kMNKRFLqRw7VjEwEOBKRm
	1zIzhP8C/ajsqoE7aHZ1xfzinEWwJXa3/j9FC7IZV0GrRnS5AJGqw5Z3ZfuDvm5zpGELcQgpSEU
	81UnlE97RqVscBfmjF+ePPphMgFnbFtaHGAmBATZ5OeKxrfBncNCrkhrpL39PufEoiLuyWYHIbR
	5kc+ZrnXmKZysOKmOh/1P+1QIvk8BIA3Ok8ReVLVhHFpm+5rS9wY/CVYjjZc0mlVZpcbRRwMa3g
	bDqAJdpfd5GQKuD5eEw2jLUja0Z5/nNWUoWTg0rmBhQrOB/dB/9947EVKzZ7k6ZzasBV0SHttVj
	bEp0jTOkvJrTdgUiWare88rSptLgGhMj6y3V8wsGVWDUSOrBDwottCu/cZi/CLyHPD4cNbI7ywY
	4rqjIup/4p6itYMLsv9kRGx5i6BEhrnef9xyGJpopD3TyAH6CKz+EXkKsGibYG6otHrVtJqtA3i
	M2ywP
X-Received: by 2002:a05:6512:1086:b0:5c3:a4f1:2528 with SMTP id 2adb3069b0e04-5c55ac86a7cmr242442e87.10.1797494083453;
        Wed, 16 Dec 2026 23:54:43 -0800 (PST)
Received: from xen ([2a03:ec00:b989:e414:8e0:afff:fea1:4b57])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm1608664e87.78.2026.12.16.23.54.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:54:42 -0800 (PST)
From: Mark Shishlov <marks.sislovs@gmail.com>
To: Dave Kleikamp <shaggy@kernel.org>
Cc: jfs-discussion@lists.sourceforge.net,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mark Shishlov <marks.sislovs@gmail.com>
Subject: [PATCH RESEND 0/2] jfs: fix two crashes around read-write remount
Date: Thu, 17 Dec 2026 09:54:39 +0200
Message-ID: <20261217075441.3360398-1-marks.sislovs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi Dave,

This is a resend of the series I posted on 2 December.  The first
posting went only to you and jfs-discussion, which lore does not
archive, so I have added linux-kernel and linux-fsdevel this time.
The code is unchanged and still applies cleanly to current master;
the only change is the spelling of my name in the author and
Signed-off-by lines, which I had misspelled as "Shislov" before.

This series fixes two syzbot crashes that both come from remounting a
read-only JFS volume read-write.

Patch 1 fixes "general protection fault in diRead (2)".  jfs_mount_rw()
frees and re-reads the block map without holding any lock, and since
commit f73f969b2eb3 diRead() uses the block map via BLKTOAG(), so a
concurrent lookup can dereference a NULL sbi->bmap.  The new maps are
now read before the old ones are dropped and swapped under the imap
write lock, the same approach a60dca73a1a8 took for the inode map.

Patch 2 fixes "general protection fault in txEnd".  jfs_reconfigure()
clears SB_RDONLY even when jfs_mount_rw() fails, which leaves a
writable filesystem with no log; the next create crashes in txEnd().
A failed remount now leaves the filesystem read-only.

The two patches are independent and can be applied separately.

Testing
-------
Both bugs were reproduced on this base with syzbot's C reproducers, in
QEMU on a KASAN + PROVE_LOCKING + PREEMPT_RT kernel with
CONFIG_JFS_DEBUG=y:

- diRead: the crash only shows up when a lookup races with the
  remount, so I widened the window with a temporary msleep() between
  dbUnmount() and dbMount() (not part of the patch).  Without the fix
  it crashes at jfs_imap.c:342 as in the syzbot report.  With the fix,
  and the same msleep() moved inside the locked section, 76
  iterations pass with no KASAN or lockdep reports.  A single-threaded
  version of the reproducer does not crash, which matches a race.
- txEnd: without patch 2 it crashes in txEnd() from jfs_create() on
  the first iteration; with it, 28 iterations pass.
- Both patches build cleanly with W=1.

Not tested: the path in patch 1 where dbMount() fails during remount
and the old maps are restored; the reproducer never makes dbMount()
fail there.

Not addressed: the "nointegrity" option change in jfs_reconfigure()
also closes and reopens the log on a read-write filesystem and can
leave it without a log if jfs_mount_rw() fails.  I kept that out of
this series.  That branch was also unreachable since the mount API
conversion; I sent a separate patch for that, "jfs: make remounting
with a changed nointegrity option work again".

Related patches
---------------
- syzbot has an AI-generated patch for the diRead bug that has not
  been sent upstream:
  https://syzkaller.appspot.com/ai_job?id=4a947787-2a28-4919-858f-c3b11d2d0dbc
  Patch 1 takes the same overall approach but does not change locking
  in jfs_statfs().
- An earlier patch for the txEnd bug made jfs_create() return -EROFS
  when txBegin() fails:
  https://lore.kernel.org/all/acsvgUNIqZiVb1R-@tradnomic.core/
  Patch 2 instead fixes the remount path, so no write path can run on
  a filesystem without a log.

Tool use
--------
I used Claude Code (claude-opus-5-5) as a coding assistant, as noted
by the Assisted-by tags.  I asked it to pick a syzbot JFS bug with a
reproducer, find the root cause, reproduce it in QEMU, and write and
test a fix; the second patch came from a problem it noticed while
testing the first.  It wrote the code and the changelogs and ran the
tests above.  I have reviewed both patches and the test results and
can answer questions about them.

Thanks,
Mark

Mark Shishlov (2):
  jfs: fix NULL bmap dereference in diRead() during remount
  jfs: don't mark the fs read-write when a rw remount fails

 fs/jfs/jfs_imap.c  | 10 ++++++++--
 fs/jfs/jfs_mount.c | 29 ++++++++++++++++++++++++-----
 fs/jfs/super.c     |  4 +++-
 3 files changed, 35 insertions(+), 8 deletions(-)


base-commit: 0df89587a56e0f0392a9d5380334fb87ec4f2690
-- 
2.56.1

