Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.92.39.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505420;
	b=4WUFIEJA6eV4HOtXKxemDV1d/JJlZ0j3QRWtjN+1BnhMo29AEx6Il8/icDmAdaw66dny
	 xv63ed5WDc9EVbGahrJmHi+iDYx6FI/oc2vcSUmSLbLz4Gt0icr3TDs+o/PQPZ0wiAUbA
	 7R8Wg7ObyHlPBTcGo1sDu+Ao87qL+FRP9dpqC/1u0I6G1yeE5wppDdCHYPP9RZctQrS7Y
	 ooUmOjkbDGTOC3WPEF7p7OYArAyLTWRwYHzMgO3ZB8uuGxqMOBXZBsAl71qBDlLdThiAZ
	 RGMH3y+8izqX8QxCJIHtJLw0vVPBmz3+ocXe0oQAif1bamZO9B6U4KPRib2Gw6uTyuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505420;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Subject:Message-Id:Date:Cc:To:
	 X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=HThkCtjR+bjf/Vhi9vrFUqo3LCFDl1kS94n5SrPkeV4=;
	b=bhM7hYD5jk4a1NwPCQmnzhdJhGzuZQbrvdXHaZ1R9JEXcdR2bxsEGWr3dAJGRqfUtKAa
	 5KMylKBTogdoDypfMMZ8qZJp9jsfDLcohiyK/7FXyhrgLh3f3ArkgWJusJHaHlNp8fyfd
	 oQbCCjZBiuDqsEfTaMQAborxRYqIzNOPw9zgus9aySiNq3WNSUzhviZF1zAfy3lsn79rd
	 qS7XKiW2AjMjk2G9BkC8qdyrh6bJxGyxz8QZ93I2XEDjn3rW6GvtRuuAN71dTuDlY3Qv/
	 80WgNsPHqNdtQKd8UFMIXYg7UXEwyq1/gVwnBZOHEG2jsoov978rtp63CZBkFty9P/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=m.fudan.edu.cn;
	spf=pass smtp.mailfrom=m.fudan.edu.cn;
	dkim=pass header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=uSjh6KIh;
	arc=none smtp.remote-ip=54.92.39.34
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A73606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47A73606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=uSjh6KIh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=m.fudan.edu.cn;
	s=sorc2401; t=1797505365;
	bh=HThkCtjR+bjf/Vhi9vrFUqo3LCFDl1kS94n5SrPkeV4=;
	h=From:Mime-Version:Subject:Message-Id:Date:To;
	b=uSjh6KIhmlDqQkDe/hWBLabnweohXj4X+iyHdMZKOKkrzcb2W5G9zWM1qZIAockXe
	 ltlu/MKR4agejuDS9ioEeZS5kb2Jqaa3vr8t/0SwD26JZpZ/m1WJpBylR+z0pozhu0
	 TsG/jSbvqg2J1JVJ5WeMk/yl/otT0V6+IYakI1dc=
X-QQ-mid: esmtpsz21t1797505360t12e7fe2d
X-QQ-Originating-IP: 7QXxvNne+Z04YnM3vNxgnDJCjKHWqEDv+ObMjRnVjDA=
Received: from smtpclient.apple ( [202.120.234.212])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 17 Dec 2026 19:02:38 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 11478865340582935318
From: =?utf-8?B?6IOh54Sc?= <huk23@m.fudan.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.1\))
Subject: [BUG] jfs: slab-use-after-free in dbFreeBits() via
 jfs_truncate_nolock() racing with jfs_reconfigure()
Message-Id: <4B47E878-B379-4AD0-B6B9-AE0A6A18C9A2@m.fudan.edu.cn>
Date: Thu, 17 Dec 2026 19:02:26 +0800
Cc: jfs-discussion@lists.sourceforge.net,
 linux-kernel@vger.kernel.org
To: Dave Kleikamp <shaggy@kernel.org>
X-Mailer: Apple Mail (2.3864.700.51.1.1)
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:m.fudan.edu.cn:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: NDgMZBR9sMmak5g1Y0VYMCSh1wiphkLBpyjMsmC5HqjiDuoBNV/a4Xjk
	bYRrmoS+FWa1NnI5lRzvmrDdHDFIaNH0RCom6wD0nPqYYrqs1mAgvXMEPssegfhkvoFsk3g
	gfcDDH6BFqLnWFgkplEmUY7h2CrEPb6gi4ty4k00S2asED1eTbL95lgGx0V8iryrOjRGQBE
	lEfGP/SgIQXpI4wu0JUawuJfL5sIISfQRsARxPtUeftrwPTMq5P14dZvDNJLMU1yJUg8VSH
	u9+zF3deYpsWsIxOclxkznrZFqPGk2xIDmrroM3XaSn9Uoj9ktS2qZHhV6uBpZ35OC48HHt
	b9qm1BhT4hOqx/4gvHihe7sdkACnHT1ZhApPMo7tURmedJABEC4mP8xaIunJ++MskjLWSPr
	H0ejzihY2gtMdQy8fOun8iNLHhYzAe3NF4mUScAYN5kJV74WH0NGfLiom9gVUf9OXQi0v5h
	XAJxELstW3AOXmbJb+HoTooqaBwqaRSvz8XGdmK/qdS+UGvTxvbddP1Zrk4gnhHhX8+O8WT
	KZYRr+300WB1CxaaUEqd0kLdhWhtTbXfMcyN+NvB8NxI2tzKiKrk6Z2Y3+CJ+bpLMnRg+uB
	d/W9R5Sd1bBiWQGhlRMM638vHyOxI9RC43oGQLMMFJVaht0ktHCO2BveXrg6+OECQNcOaWF
	Gzm5THisL/MtZPS/zmRxw/VARo6/65INnUeR7PGPbNJ7xFLy+sNndKNnQ7QLcmVfHjzCbhk
	MZaW6JZ2gq7MKrSOWlDMk0O1yTwUZaVZpPkPNVA56vLSi7nWBvtYpbkSu7Exr1SLGRGId5A
	+etpPqnoqxZ/WK54jBAvp0GwzkzD5RjlBUzA225jsZJ5Nd7oFomIuZTvsQ/cYgYqqXvQ1Oh
	bM2FhjpGIIsqOMWjqGm9dLC0MaGUqL3doIkCRYr5pYkZpt6xTvF6SCdIT5C9o/6DsRF+Qwu
	lP4dSdw335WUZ8ZGJchOb7g4PPN7eor9XM0MEo6HVp6GM+W1uHj/+OsJt4Wn4cUe08mTdP/
	ylHA4gh5Unt/aMqP4O
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

Hi Dave,

While auditing the completeness of commit d6c1b3599b2f ("jfs: Fix uaf
in dbFreeBits"), we found a remaining slab-use-after-free on struct
bmap that still reproduces on linux-next (next-20261216, commit
7689e5ba871e9f586cf016f475187f3a31f645bd).

Root cause
----------
Commit d6c1b3599b2f serialized jfs_ioc_trim() against remount by taking
down_read(&sb->s_umount). However, another caller of dbFree() reaches
JFS_SBI(sb)->bmap without holding sb->s_umount:

  do_ftruncate() -> jfs_truncate() -> jfs_truncate_nolock()
    -> [COMMIT_Nolink / isReadOnly branch at fs/jfs/inode.c:393]
    -> xtTruncate(0, ip, length, COMMIT_WMAP) -> txFreeMap()
    -> dbFree() -> dbFreeDmap() -> dbFreeBits()

When an open unlinked inode (COMMIT_Nolink) undergoes ftruncate()
concurrently with a ro->rw remount (jfs_reconfigure() ->
jfs_mount_rw(sb, 1)), dbUnmount() at fs/jfs/jfs_dmap.c:354 frees
JFS_SBI(sb)->bmap while dbFreeBits() is locking BMAP_LOCK(bmp) at
fs/jfs/jfs_dmap.c:2477.

Environment
-----------
- Tree: linux-next next-20261216 =
(7689e5ba871e9f586cf016f475187f3a31f645bd)
- Arch: x86_64 (QEMU)
- Relevant config: CONFIG_JFS_FS=3Dy, CONFIG_KASAN=3Dy,
  CONFIG_BLK_DEV_LOOP=3Dy, CONFIG_MAGIC_SYSRQ=3Dy

Decoded KASAN report
--------------------
BUG: KASAN: slab-use-after-free in mutex_lock =
(include/linux/instrumented.h:112 =
include/linux/atomic/atomic-instrumented.h:4456 =
kernel/locking/mutex.c:161 kernel/locking/mutex.c:318)
Write of size 8 at addr ff1100000b817450 by task poc/252

CPU: 1 UID: 0 PID: 252 Comm: poc Not tainted 7.4.0-rc7-next-20261216 #1 =
PREEMPT(lazy)
Call Trace:
 <TASK>
 dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
 print_address_description.constprop.0 (mm/kasan/report.c:378)
 print_report (mm/kasan/report.c:482)
 kasan_report (mm/kasan/report.c:595)
 kasan_check_range (mm/kasan/generic.c:194 mm/kasan/generic.c:200)
 __kasan_check_write (mm/kasan/shadow.c:37)
 mutex_lock (include/linux/instrumented.h:112 =
include/linux/atomic/atomic-instrumented.h:4456 =
kernel/locking/mutex.c:161 kernel/locking/mutex.c:318)
 dbFreeBits (fs/jfs/jfs_dmap.c:2477)
 dbFreeDmap (fs/jfs/jfs_dmap.c:2176)
 dbFree (fs/jfs/jfs_dmap.c:485)
 txFreeMap (fs/jfs/jfs_txnmgr.c:2517)
 xtTruncate (fs/jfs/jfs_xtree.c:2481)
 jfs_truncate_nolock (fs/jfs/inode.c:394)
 jfs_truncate (fs/jfs/inode.c:433)
 jfs_setattr (fs/jfs/file.c:122)
 notify_change (fs/attr.c:560)
 do_truncate (fs/open.c:68)
 do_ftruncate (fs/open.c:194)
 ksys_ftruncate (fs/open.c:206)
 __x64_sys_ftruncate (fs/open.c:211)
 </TASK>

Allocated by task 249:
 dbMount (include/linux/slab.h:984 fs/jfs/jfs_dmap.c:251)
 jfs_mount_rw (fs/jfs/jfs_mount.c:248)
 jfs_reconfigure (fs/jfs/super.c:415)
 reconfigure_super (fs/super.c:1275)
 path_mount (fs/namespace.c:3709 fs/namespace.c:4500)
 __x64_sys_mount (fs/namespace.c:4521)

Freed by task 254:
 dbUnmount (fs/jfs/jfs_dmap.c:354)
 jfs_mount_rw (fs/jfs/jfs_mount.c:247)
 jfs_reconfigure (fs/jfs/super.c:415)
 reconfigure_super (fs/super.c:1275)
 path_mount (fs/namespace.c:3709 fs/namespace.c:4500)
 __x64_sys_mount (fs/namespace.c:4521)

The buggy address belongs to the object at ff1100000b817000
 which belongs to the cache kmalloc-part-06-2k of size 2048
The buggy address is located 1104 bytes inside of
 freed 2048-byte region [ff1100000b817000, ff1100000b817800)

Notes
-----
This issue was found with the assistance of automated testing / LLM
analysis, and has been manually verified on linux-next. A standalone C
reproducer and full .config are ready and can be shared privately with
the maintainer upon request (or posted on-list if preferred).

Best regards,
Kun Hu=
