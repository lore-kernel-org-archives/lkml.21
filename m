Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.194.254.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614814;
	b=TIv8sPN3x8OJZsax80MhlPSBHPrroyDG0Gy1aFTavCKKSrf5CabTWkmsp2E7cEEIZubG
	 RPku/sReAvq9uJYXJ2Yyc7ZyYSOZpVo0f1qU5sviVgO58vTy4TE6/wunDUq39S/pr3pTr
	 S3rWu/HXuWveSG4BBb/k7aHDhha/HX1wGc7Ns8k1mkFwtEj373tCCeb6WtchTvesaIl0E
	 2a6acmZKE6lvxnwWv/CpU40dd5VlT2smtc8o3yU7Nvk71q53iO2lKU/3E6kVuejFndud3
	 j9ZYvgjirmgls/58+Fs8nHUF6ndKV0Y8zhVJ8qSPftvmOXsVSlPlDZMJiFPYcMYr5dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614814;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Subject:Message-Id:Date:Cc:To:
	 X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=tKyDOVBJwdvWbctGup5cN2vgle2OTzamtV/9S+MN8Bk=;
	b=t14Yup+Y+4P0SCeqrufZiRsJmUr+Y5GF5xY0rkcV6jAo3eBvo0MSbq4c4CN/BelhSOVe
	 rgeRIxnYRG6qn8TzYApo9kbhG5Ea6RwqUgXNEPz0/bu48jfFcKz0dmBU4iFEcVkUxh7P9
	 MsicJpcbpOIKPU9MAPDqdfc2KJ7QoftQvs6h9ATzQNsSJiqKtM2NNUCQPpZz3KesqcAVw
	 vr9D7Aj1AULFdxgO1lX34UM34x7wLAtGchLVN8q5VuME3BA8y0G31TdnaFxvB8WDDky0j
	 xyRT7y6NehQSGZfeJbfOLcDEwcBvHSXwsgUqWZX7qauoKf1wzmEPPxe9V6BjVmcDxQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=m.fudan.edu.cn;
	spf=pass smtp.mailfrom=m.fudan.edu.cn;
	dkim=pass header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=eTzeF03g;
	arc=none smtp.remote-ip=18.194.254.142
Received: from smtpbgeu2.qq.com (smtpbgeu2.qq.com [18.194.254.142])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E85606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9E85606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=eTzeF03g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=m.fudan.edu.cn;
	s=sorc2401; t=1797614765;
	bh=tKyDOVBJwdvWbctGup5cN2vgle2OTzamtV/9S+MN8Bk=;
	h=From:Mime-Version:Subject:Message-Id:Date:To;
	b=eTzeF03g3VJwwSw+QAlz1zyXQBh3LM0h6yA0bXXaEoOclFIaV5gV3SMR+/tGmw5Bg
	 SMb3exg1ZIsJpAhatgJeGIIF41QWeMtI026VgoRfyDUK23WF80A5sMtLrgkUNri38/
	 IJTG7F4ZBIiqLvYzvJCyfivZFfgk3Z1y/EV+nf+I=
X-QQ-mid: esmtpgz15t1797614761tb2150217
X-QQ-Originating-IP: qKKnSv6JtbK5RXSp5190JMl7ihkHmZteY7/lcQGenAk=
Received: from smtpclient.apple ( [202.120.234.212])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 19 Dec 2026 01:25:59 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 13898939369427844565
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
Subject: [BUG] f2fs: slab-out-of-bounds read in f2fs_get_node_info() during
 recovery
Message-Id: <F06B2C06-0538-4362-B836-B7034AFA5BA5@m.fudan.edu.cn>
Date: Sat, 19 Dec 2026 01:25:48 +0800
Cc: linux-f2fs-devel@lists.sourceforge.net,
 linux-kernel@vger.kernel.org
To: Jaegeuk Kim <jaegeuk@kernel.org>,
 Chao Yu <chao@kernel.org>
X-Mailer: Apple Mail (2.3864.700.51.1.1)
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:m.fudan.edu.cn:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: ObFHHlrAm440nQbUzormWtIsEdxxK5LJqRt5P6ZORH+8fvHS98Fjj4Ou
	oNr+nqZLcF7K5tHPu7LNWO/WPCALQ/tg1F0YCj9x3hbhfcm9um2BIJAm3qrD/8iOX6TYQOF
	rfyMxbT0aXhsY08E66+qqC17NKsSMMfBW4jpnmAHyVwiQ6L2PGypxfLuqVWPBw36VZGFoWc
	P30OKa/dgjU2F7lSkRzC+ITJhzj58B1UAlcUWr6uYGh+/sOK7nraVGq4r6m8FpB6DiiLxKk
	v/IhZ5eDZYGc+djZpPHA8gU4BaQi4aVAiY8zDBwORhgMQPrtHcYA0XYz02mdfQJf2TRdhc6
	G7RKT3qmsHj7uAY1Ng6zIurUYFNz2YJcGg8ZcpmxgXNG5nHdqK1D+V0UtEKfkLTvatzoHMq
	iwlXpTeT5C+6n0zQMYHL2JeXT4PerjwkUvWeYniU4mXbfuODCJ9175AJzSbdI1BC/ffasUe
	7lkdl9FXOiq7Bnvnriet43Ix9ovntIHie7CT9gxz98tgRrr7iMm8MYwdPECz/g1wGWksInv
	UBxR30hhlgrzfqJlCt0w9KMx4oRov7Gm3yDQ9p7ZEsvQ23gHcFgQCndEBRtJlYrW+xT5ahG
	jj5p0gf2sgTt0JSmskwus2yd0h9ZbIrs5wXH2NfozqlCnyzKusqgslR4X/i5SxeWxXDbbDf
	qOt9etnF+5l2T57jIebwAlpYAHvbaBKIorUXVhVSgK2DVWl/BGFBqDC001etmc2s6b1x3RT
	7KKSUpXvQsaVCkrddo8DIdTg3vAt7V5SDk9iAGzcG+VnUSLueaLqVzxbfpzBkZxWj8xIzH8
	03ZP6sAYjXpvuJ/Q4PJKMGK/HeKtOIlU9VSAIxd1sKsOxo8lkaUzrIPXUBp4KVn5Rf714h8
	K5yo0wkZk8TTHm35I9CBA/+bysBIAoaWN8teK4PPZj+KKMOL1W9L19+ZmbKGJaKSC7y3Oeq
	UNcccoOSvwg0KC3YNnILSpoZj/z8pzsnMyZo0qTOy/eS9jo1nouIi+NTZ35x7ykMNT/yDUu
	U/QgH+eWgnN9duks7/zrDLG9phOR5jiZmvzTr40g==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0

Hi Jaegeuk and Chao,

Mounting a crafted f2fs image triggers a 1-byte slab-out-of-bounds read
in f2fs_get_node_info() during roll-forward recovery on next-20261217
(4ec6bc80cce1).

In the recovery path (f2fs_recover_fsync_data -> find_fsync_dnodes ->
f2fs_recover_inode_cache -> f2fs_get_node_info), current_nat_addr()
calls f2fs_test_bit(block_off, nm_i->nat_bitmap) at fs/f2fs/node.h:226
(fs/f2fs/f2fs.h:3536) and reads 1 byte right past the end of the
64-byte nat_bitmap allocated in init_node_manager(). It looks like the
nid coming from the recovery dnode is not validated against max_nid
before querying NAT.

Tested on:
  linux-next next-20261217 (4ec6bc80cce1534fe02ad10f031a47952b7affa7)
  x86_64 QEMU, gcc 11.5.0

Config & reproducer:
  =
https://raw.githubusercontent.com/pghk13/poc/main/configs/linux-next-20261=
217.config
  =
https://raw.githubusercontent.com/pghk13/poc/main/f2fs-f2fs_get_node_info/=
repro.c

  gcc -O2 -pthread repro.c -o repro && ./repro

KASAN report:

BUG: KASAN: slab-out-of-bounds in f2fs_get_node_info =
(fs/f2fs/f2fs.h:3536 fs/f2fs/node.h:226 fs/f2fs/node.c:640)
Read of size 1 at addr ff1100000c822040 by task poc/247

CPU: 0 UID: 0 PID: 247 Comm: poc Not tainted 7.4.0-rc7-next-20261217 #1 =
PREEMPT(lazy)
Call Trace:
<TASK>
dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
print_address_description.constprop.0 (mm/kasan/report.c:378)
print_report (mm/kasan/report.c:482)
kasan_report (mm/kasan/report.c:595)
__asan_report_load1_noabort (mm/kasan/report_generic.c:378)
f2fs_get_node_info (fs/f2fs/f2fs.h:3536 fs/f2fs/node.h:226 =
fs/f2fs/node.c:640)
f2fs_recover_inode_cache (fs/f2fs/node.c:2956)
find_fsync_dnodes.constprop.0 (fs/f2fs/recovery.c:467)
f2fs_recover_fsync_data (fs/f2fs/recovery.c:929)
f2fs_fill_super (fs/f2fs/super.c:5629)
get_tree_bdev_flags (fs/super.c:2111)
get_tree_bdev (fs/super.c:2134)
f2fs_get_tree (fs/f2fs/super.c:5810)
vfs_get_tree (fs/super.c:2171)
fc_mount (fs/namespace.c:1295)
do_new_mount (fs/namespace.c:4081 fs/namespace.c:4157)
path_mount (fs/namespace.c:4508)
__x64_sys_mount (fs/namespace.c:4521 fs/namespace.c:4748 =
fs/namespace.c:4725 fs/namespace.c:4725)
</TASK>

Allocated by task 247:
 __kasan_kmalloc (mm/kasan/common.c:412 mm/kasan/common.c:429)
 __kmalloc_node_track_caller_noprof (include/linux/kasan.h:268 =
mm/slub.c:5601 mm/slub.c:5732)
 kmemdup_noprof (mm/util.c:138)
 init_node_manager (include/linux/fortify-string.h:713 =
fs/f2fs/node.c:3424)
 f2fs_build_node_manager (fs/f2fs/node.c:3488)
 f2fs_fill_super (fs/f2fs/super.c:5523)
 get_tree_bdev_flags (fs/super.c:2111)
 get_tree_bdev (fs/super.c:2134)
 f2fs_get_tree (fs/f2fs/super.c:5810)
 vfs_get_tree (fs/super.c:2171)
 fc_mount (fs/namespace.c:1295)
 do_new_mount (fs/namespace.c:4081 fs/namespace.c:4157)
 path_mount (fs/namespace.c:4508)
 __x64_sys_mount (fs/namespace.c:4521 fs/namespace.c:4748 =
fs/namespace.c:4725 fs/namespace.c:4725)

The buggy address belongs to the object at ff1100000c822000
which belongs to the cache kmalloc-part-08-64 of size 64
The buggy address is located 0 bytes to the right of
allocated 64-byte region [ff1100000c822000, ff1100000c822040)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 =
pfn:0xc822

Memory state around the buggy address:
 ff1100000c821f00: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
 ff1100000c821f80: fb fb fb fb fb fb fb fb fc fc fc fc fc fc fc fc
>ff1100000c822000: 00 00 00 00 00 00 00 00 fc fc fc fc fc fc fc fc
                                           ^
 ff1100000c822080: fa fb fb fb fb fb fb fb fc fc fc fc fc fc fc fc
 ff1100000c822100: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc

Note: this was found using automated testing with LLM assistance=20
and manually verified on next-20261217.

Best regards,
Kun Hu=
