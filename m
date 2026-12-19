Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685811;
	b=KiWyCsSHykXhMDAHUeV1H/SU4Ulddt5wJcWjzR0aU3XODLzTk72Cv9ThPPFCxNMg9M2l
	 VK/Bz6LrS/0m/NRYLC6XWuMv3KA8bPGabvqoWmyldNBDrH7kl0AMlKLdr3Gv0+89l9VU3
	 Q75dyvGxLA/YpaBMipNzhz2DD6/lZIcMIGrWnttnb9yFpv9t9rXdhMXaUMeWEpN1roC7r
	 DSY2INbMpAMjhH/C5egqOf5jP+tyfBFDJHEP/T/hffSnVVscOL+ERnBCXH+wQwzkIEe3H
	 kqEuyCcO00dO3La92nzCSOYdV81Arjc00yFdlqSzYlQd4cM/SZvFoD5S8OXE0KPBnAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685811;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Subject:Message-Id:Date:Cc:To:
	 X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=fGqBYoNIR9E5ZztYajGgjxRo/AsJAtd18fZ1nK2Nhao=;
	b=eBli/DOLnIdZ5sLCITJ9NdvExzSm5dBnaoJckBmZsnl0pQ/WTYpOJ+zrQ+Jk0xL7K62x
	 Y7AX2NZln7vrjdvXaXNXdy2V6O5KyLmkhG2DvaKbIWDZS6LNwoLJVIa3cFs0rrbqrqkpZ
	 04yb1sYKr5M8jR4+IM7Cc5ZyhlCXdzgRgwZUy1MZQ5Zqrb9G4w0cG0KNM4lKDvnSBH0nS
	 IAj8MixSDOJwxpdZ0psIu4R4lsowBiXNW6jAujaULddOdqyBUeJecbZRze2bvi2j8U4Lg
	 Y1v2xYuYb8U2YZy6Nc06W6AOgcULw/+Cg2knzUzx9JAeCcWaVkZwAVvM4a7Fr8HprJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=m.fudan.edu.cn;
	spf=pass smtp.mailfrom=m.fudan.edu.cn;
	dkim=pass header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=MeBZXacn;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D15606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76D15606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=MeBZXacn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=m.fudan.edu.cn;
	s=sorc2401; t=1797685785;
	bh=fGqBYoNIR9E5ZztYajGgjxRo/AsJAtd18fZ1nK2Nhao=;
	h=From:Mime-Version:Subject:Message-Id:Date:To;
	b=MeBZXacn86zgX+4sVM84/DoVX2gJzP9blmbSMu+d1JvPzofmYuHdPVdZArnUSdhjc
	 owPJWe6AXcyII9UOl351fxtIk7UC/6qkB58z652Wpy3A1hY7kvcP3leNiehpJf1SWR
	 7RuskK/0v4k6XWDaFvR/PlwpwRG9rsvmAH26He+w=
X-QQ-mid: esmtpgz12t1797685781td4236368
X-QQ-Originating-IP: XjhjJ6iDIdz/QGpgw4IaszKRDZVD3ZPcu8LH9GvXDNs=
Received: from smtpclient.apple ( [114.94.184.153])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 19 Dec 2026 21:09:39 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 130343353258622566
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
Subject: [BUG] jfs: slab-out-of-bounds read in ea_get() via print_hex_dump()
Message-Id: <1984324F-D739-4A3E-B978-35047A50C2AB@m.fudan.edu.cn>
Date: Sat, 19 Dec 2026 21:09:28 +0800
Cc: jfs-discussion@lists.sourceforge.net,
 linux-kernel@vger.kernel.org
To: Dave Kleikamp <shaggy@kernel.org>
X-Mailer: Apple Mail (2.3864.700.51.1.1)
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:m.fudan.edu.cn:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: N3RV6azs5cjDAyOn4Y+ELa20ihkjhxvnEDDaw/HsITmhTfdBWZB8WNpe
	l7SiLhL5mBhbZzzqy0oHn7G2WRPZGq3XPob536Is/JqSf8lTBh4HTylXb8+MzOM7GszA3r9
	ck7+JpAARCMj4Pm+OpMsEBi0rLXw0S2VMF6v40r1pc+VaQyqARqHyL3bVC/ctUQEeZDXMds
	EN7RSaV2B0GIXSVjbANXvxkpgJywIS+/gZRP2VTBeqPrzj4wqVqWSEnB/g2ZSbbYSZL0pzc
	d5bTEn+I5ID3LxlQfMsFvvjTXTXqFN2YshvYWYURIotwazVDaih+j7302ZREV9gKIrYLbvR
	BsNIqkbwoZLOAsONhLk1y7qGJgiRxHmIfEf0BtshO5MCx2CsnV2NQIaiNryifgUOIeS6GWg
	DEIco7XgpGqClvs/jLmXfRdnmqEAwq12SDAAJexOICXsISRQK7GWIHfJkJ5W3C+ZWI81ls1
	eFzbHZKS9K4UXJ+0uJ48fESUxde6DialoDefGZI+1tJUPrGSGP6jMg78OCv9oZRzb5QGaD3
	1P86SMYW/JcsI3qCp+1mL69mD+q0bVGUr+NAebvJZHR6rCIIbzWo3dDvMkbf/2vHi+9tx54
	MuUSeS3iMuccAYoSPrgxziFGV/7i7n71h5T5ejVKHifB0yseYTV+vqbg3IIfO0RYtTRC5cL
	ZDK//8ahmg36OH5uzr/3aboSo16Ck34HTNp5PGbgTXW4t3UeLm8SIJDE7Fc/2iWtaa7XwN1
	FnLxZRok6q6n66tb62vmynbo3hAy1t8nUCjamrPATElfbgJdHDqcY4nPfhWka679SDMlfGb
	4Pk6MedoNpBI+a8UmDkuo2Afibx+r8nVEyAlgKeGnceSXgWnslGcM01b/ewcItgh0hNl3Nm
	w+zRP3sj9Qxsxdc2kntfe4IfGpmZiXDVY9Vk9S80hPtnaErx5as+L7Czadgv1VhGpah78os
	7kziAdJ18zPwxY4d2Q3qGWempyivgvsx5QR6dHMhPyVa81Wiz8jCsdyf8DpgUC2yOg6AvHa
	SCw+qHOEHWdhnqEkBI
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

Hi Dave,

Running llistxattr() on a crafted JFS image triggers a 1-byte
slab-out-of-bounds read in hex_dump_to_buffer() called from ea_get()
on next-20261217 (4ec6bc80cce1).

In the stack below, jfs_lookup -> selinux_d_instantiate ->
__vfs_getxattr -> jfs_xattr_get -> __jfs_getxattr calls ea_get()
(fs/jfs/xattr.c:569), which invokes print_hex_dump() on the inline EA
buffer inside struct jfs_inode_info (allocated from jfs_ip, 1208 bytes).
The length passed to print_hex_dump() exceeds the end of the jfs_ip
slab object, causing hex_dump_to_buffer() (lib/hexdump.c:194) to read
past the 1208-byte allocation. This still reproduces with commit
fdf480da5837 ("jfs: fix slab-out-of-bounds read in ea_get()") applied.

Tested on:
  linux-next next-20261217 (4ec6bc80cce1534fe02ad10f031a47952b7affa7)
  x86_64 QEMU, gcc 11.5.0

Config & reproducer:
  =
https://raw.githubusercontent.com/pghk13/poc/main/configs/linux-next-20261=
217.config
  =
https://raw.githubusercontent.com/pghk13/poc/main/jfs-ea_get_hexdump/repro=
.c

  gcc -O2 -pthread repro.c -o repro && ./repro

KASAN report:

BUG: KASAN: slab-out-of-bounds in hex_dump_to_buffer (lib/hexdump.c:194)
Read of size 1 at addr ff110000249acf28 by task poc/249

CPU: 0 UID: 0 PID: 249 Comm: poc Not tainted 7.4.0-rc7-next-20261217 #1 =
PREEMPT(lazy)
Call Trace:
<TASK>
dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
print_address_description.constprop.0 (mm/kasan/report.c:378)
print_report (mm/kasan/report.c:482)
kasan_report (mm/kasan/report.c:595)
__asan_report_load1_noabort (mm/kasan/report_generic.c:378)
hex_dump_to_buffer (lib/hexdump.c:194)
print_hex_dump (lib/hexdump.c:277 (discriminator 6))
ea_get (fs/jfs/xattr.c:569 (discriminator 28))
__jfs_getxattr (fs/jfs/xattr.c:816)
jfs_xattr_get (fs/jfs/xattr.c:958)
__vfs_getxattr (fs/xattr.c:479)
inode_doinit_use_xattr (security/selinux/hooks.c:1419)
inode_doinit_with_dentry (security/selinux/hooks.c:1546)
selinux_d_instantiate (security/selinux/hooks.c:6938)
security_d_instantiate (security/security.c:3813)
d_splice_alias_ops (fs/dcache.c:3555)
d_splice_alias (fs/dcache.c:3626)
jfs_lookup (fs/jfs/namei.c:1477)
__lookup_slow (fs/namei.c:1941 fs/namei.c:1933 fs/namei.c:1977)
lookup_slow (fs/namei.c:1987)
path_lookupat (fs/namei.c:2332 fs/namei.c:2852 fs/namei.c:2877)
filename_lookup (fs/namei.c:2906)
path_listxattrat (fs/xattr.c:1043 fs/xattr.c:1073)
__x64_sys_llistxattr (fs/xattr.c:1092 fs/xattr.c:1089 fs/xattr.c:1089)
</TASK>

Allocated by task 249:
 __kasan_slab_alloc (mm/kasan/common.c:354 mm/kasan/common.c:380)
 kmem_cache_alloc_lru_noprof (include/linux/kasan.h:258 mm/slub.c:4769 =
mm/slub.c:5093 mm/slub.c:5126)
 jfs_alloc_inode (fs/jfs/super.c:106)
 alloc_inode (fs/inode.c:341)
 iget_locked (fs/inode.c:1497)
 jfs_iget (fs/jfs/inode.c:29)
 jfs_lookup (fs/jfs/namei.c:1472)
 __lookup_slow (fs/namei.c:1941 fs/namei.c:1933 fs/namei.c:1977)
 lookup_slow (fs/namei.c:1987)
 path_lookupat (fs/namei.c:2332 fs/namei.c:2852 fs/namei.c:2877)
 filename_lookup (fs/namei.c:2906)
 path_listxattrat (fs/xattr.c:1043 fs/xattr.c:1073)
 __x64_sys_llistxattr (fs/xattr.c:1092 fs/xattr.c:1089 fs/xattr.c:1089)

The buggy address belongs to the object at ff110000249aca70
which belongs to the cache jfs_ip of size 1208
The buggy address is located 0 bytes to the right of
allocated 1208-byte region [ff110000249aca70, ff110000249acf28)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 =
pfn:0x249ac

Memory state around the buggy address:
 ff110000249ace00: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
 ff110000249ace80: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
>ff110000249acf00: 00 00 00 00 00 fc fc fc fc fc fc fc fc fc fc fc
                                  ^
 ff110000249acf80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
 ff110000249ad000: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc

Best,
Kun=20=
