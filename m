Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.194.254.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615097;
	b=p0Pp7iXZMTYFv71M/1t+/AA9G8tx2YdA/OvRPH2Jb4Qn0EOIVPKfNfrCEllXV4yFv7ln
	 tJAtBxRLaoK0gB6/If8Gz+TxLeXDJ7yAd3LTxEyjCR/+MKi8ujVzfMyj99vXrqwC8flFi
	 UqHNFCej+G6dQnU4wPaWBRAcL40bcwVbIYzTRlgWPHrP8QBiOqRBM/mfejkkXAuvcy5po
	 A/reJII9+wt1SoxyDqy2UqwPyR6GB5fmqFkWwe50iDjv6IDzcOABoZNPaJ3JUBOoebT/S
	 nstZsTW7fYOl6d6egpKOGl5Y/8S/CcGb+8X2sk56e4bES02E22iQYRVvQfp0a3Eke2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615097;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Subject:Message-Id:Date:Cc:To:
	 X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=Y3C4kSM2X3/ySTqUhRag3vQTqPFLTpW16je7j46AyPo=;
	b=QH7XRQoL7YCis6FgSH3wWd3HBF7+riP8gu7st7aSnJ3mdsy8FuFd4+z2TSedLZsXYchm
	 Zm6ycogYjRO4Co/ozE9Ga0aDQdO7Uj0/rpKNeA+bOsRpzylsu1qD1CpPvs2rPWBwxLBqe
	 LIoWi7PtH7+E3ouRn2jAJhIbgJfnLkRaYNuJHCsuob4CVZjFx0VYM9FFnb3984+KxjAzd
	 XoleCCFW5+28xLiC1F9NGzatc0NKZEZOASBgIYMVOLS2F9796xufTqAeUoOU0BffOM1Fj
	 wrwxxZbGd+Uh8f/v3P1WPhU3/alHFk4X18k8N2ZA1Ik1oywNddVJ7TlLAVsmWx5iIfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=m.fudan.edu.cn;
	spf=pass smtp.mailfrom=m.fudan.edu.cn;
	dkim=pass header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=ToClmMYn;
	arc=none smtp.remote-ip=18.194.254.142
Received: from smtpbgeu2.qq.com (smtpbgeu2.qq.com [18.194.254.142])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F16B6606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F16B6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=ToClmMYn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=m.fudan.edu.cn;
	s=sorc2401; t=1797615081;
	bh=Y3C4kSM2X3/ySTqUhRag3vQTqPFLTpW16je7j46AyPo=;
	h=From:Mime-Version:Subject:Message-Id:Date:To;
	b=ToClmMYnky62biNwvvddsDWIGxqgu0blEt9JXk16Tyk1A0jfZXUcI3znpYoYc3ij4
	 n8pSknAPrpFH5sVlctxuBHn5J0WJpHAgS3yThhGS/K+w2HynCb812ndlA0w9zNbfu5
	 KJ8ZcG6HJNqCJU0dTo870n+T2P96Hok0DCeQZ+aM=
X-QQ-mid: esmtpsz21t1797615076t51266574
X-QQ-Originating-IP: NF1vGDVqk4UeL+aQTuVKZFY1gCMZg5oded7Mx9a43x4=
Received: from smtpclient.apple ( [114.94.184.153])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 19 Dec 2026 01:31:14 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10383007860438208499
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
Subject: [BUG] orangefs: slab-out-of-bounds read in debug_string_to_mask()
Message-Id: <72E52CB0-6860-424B-9DEE-23BA39235F2B@m.fudan.edu.cn>
Date: Sat, 19 Dec 2026 01:31:03 +0800
Cc: Martin Brandenburg <martin@omnibond.com>,
 devel@lists.orangefs.org,
 linux-kernel@vger.kernel.org
To: Mike Marshall <hubcap@omnibond.com>
X-Mailer: Apple Mail (2.3864.700.51.1.1)
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:m.fudan.edu.cn:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: MIAHdi1iQo+zKI1MFazFdDZYs4MRDq9fiRlUXBnCJk7yutujAYaVp5nS
	YLTxCm7LMPlGDUEMrObDDvo0SaYgLQd747AMolmypiBTCLD5oxEKY+S1muQVTwEHdJJDWAQ
	yHAXbxLSjsW9oRhsegSrprIqwi8cWtLdbNIUdajCKwS3V8eFAugbbke/K0gQaO5CpSbAOg3
	yJ3HrB6UufdjYrIRDe/LURn6kXWZcp0QCmXrzerHejMI7XfIWXIve+CNz4F/SbRk/AYkZnm
	hNBjG6KhGzWPuYVT81lJ1+BtUdDjjPadI9qMqZcN0gA/XeZG6/G1ELQWuoSvOi1kar3lbZY
	V6EfgBFiucnR8R0yQzATV1vb11xVXsx8Q2GAe2OD/e1pqvnWsrvRsNJYGeJDrbNFor64eDz
	0gtySeHoneNPHy1vH+tUZauIesv8WeI45kXIUtzLKEOWF3QkcHny/AmnUZyBX7JLeRSOmq8
	3XBz9dMYKGm+uCSBhZ8xROpASIPTzyDuFQe4CjEZfVQSr5rdzwfgRd4uVQ3GsIV9Xo9zfdr
	h7YdEy8MCgFXsFKsIOSM+FHdpgnAEWYdhF15UpSHeYet21H524eAv333349UCqTvvjJYHgu
	I3eEdF+sv+uloE7i/II77Si9k4sVxqHnviK7mmRszijCuwfpcnFv9y6g8Zrfi4gGNt2rDBZ
	xr+7P/KNGtW+Ylv5j41fakdzfxrjZIDbxatH8k4odxj0HvCZ+MxnuQBpAx6WDW38vAQJmOh
	zl6UA6kRkKgUWhPFLFhk/VFUY3cAEBbIk0JuGhNlo7IxQgl4yYNxvfjGuXPvKRkJK8Vkh/3
	ZlW74tpmARaN8qpLAJIhZqqYu5ntwe2PD67q4CR2vLL2Um/OH9SlQ16hVxD73P83/YscsTG
	7cIkQY1qO3a5yb3l19/eW0qMzK88f3ODtkjCLRzhw+84uA91u9OT7sy6MRdvWYJGxO26VB5
	BHKXY7pEDBkBeZzbKYVWg+d0jDkE5fxFTRtE3yaHuX5dZwFFWKmqktQsDhnqtqs6tCi8c3q
	bnujQuj7EWS7sirksy9aY9zSQ/IBHMt+X87udOS3PMgK/QvfXI
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

Hi Mike and Martin,

Racing writes to the orangefs client debugfs file against client debug
string updates via /dev/pvfs2-req ioctl triggers a slab-out-of-bounds
read (and occasionally a GPF on a concurrent thread) in
debug_string_to_mask() on next-20261217 (4ec6bc80cce1).

In orangefs_debug_write -> debug_string_to_mask(), element_count is
loaded from the global cdm_element_count and passed to do_c_mask(),
which dereferences cdm_array[i].keyword at
fs/orangefs/orangefs-debugfs.c:918. Concurrently, the ioctl path
(orangefs_debugfs_new_client_string -> orangefs_prepare_cdm_array)
reallocates cdm_array and updates cdm_element_count without
synchronizing against debug_string_to_mask(), causing an 8-byte read
past the end of the newly allocated 24-byte cdm_array.

Note that the interleaved GPF line in the log below comes from a
concurrent racing thread.

Tested on:
  linux-next next-20261217 (4ec6bc80cce1534fe02ad10f031a47952b7affa7)
  x86_64 QEMU, gcc 11.5.0

Config & reproducer:
  =
https://raw.githubusercontent.com/pghk13/poc/main/configs/linux-next-20261=
217.config
  =
https://raw.githubusercontent.com/pghk13/poc/main/orangefs-debug_string_to=
_mask/repro.c

  gcc -O2 -pthread repro.c -o repro && ./repro

KASAN report:

BUG: KASAN: slab-out-of-bounds in debug_string_to_mask =
(fs/orangefs/orangefs-debugfs.c:918 fs/orangefs/orangefs-debugfs.c:904)
Read of size 8 at addr ff11000018274d18 by task poc/309

CPU: 0 UID: 0 PID: 309 Comm: poc Not tainted 7.4.0-rc7-next-20261217 #1 =
PREEMPT(lazy)
Call Trace:
<TASK>
dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
print_address_description.constprop.0 (mm/kasan/report.c:378)
print_report (mm/kasan/report.c:482)
kasan_report (mm/kasan/report.c:595)
__asan_report_load8_noabort (mm/kasan/report_generic.c:381)
debug_string_to_mask (fs/orangefs/orangefs-debugfs.c:918 =
fs/orangefs/orangefs-debugfs.c:904)
orangefs_debug_write (fs/orangefs/orangefs-debugfs.c:480)
full_proxy_write (fs/debugfs/file.c:389 (discriminator 4))
vfs_write (fs/read_write.c:670)
Oops: general protection fault, probably for non-canonical address =
0xdffffc0000000000: 0000 [#1] SMP KASAN NOPTI
ksys_write (fs/read_write.c:724)
__x64_sys_write (fs/read_write.c:735 fs/read_write.c:732 =
fs/read_write.c:732)
</TASK>

Allocated by task 333:
 __kasan_kmalloc (mm/kasan/common.c:412 mm/kasan/common.c:429)
 __kmalloc_noprof (include/linux/kasan.h:268 mm/slub.c:5601 =
mm/slub.c:5626)
 orangefs_prepare_cdm_array.constprop.0 (include/linux/slab.h:988 =
include/linux/slab.h:1305 fs/orangefs/orangefs-debugfs.c:564)
 orangefs_prepare_debugfs_help_string =
(fs/orangefs/orangefs-debugfs.c:666)
 orangefs_debugfs_new_client_string (fs/orangefs/orangefs-debugfs.c:989)
 dispatch_ioctl_command (fs/orangefs/devorangefs-req.c:700)
 orangefs_devreq_ioctl (fs/orangefs/devorangefs-req.c:719)
 __x64_sys_ioctl (fs/ioctl.c:52 fs/ioctl.c:604 fs/ioctl.c:590 =
fs/ioctl.c:590)

The buggy address belongs to the object at ff11000018274d00
which belongs to the cache kmalloc-part-04-32 of size 32
The buggy address is located 0 bytes to the right of
allocated 24-byte region [ff11000018274d00, ff11000018274d18)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 =
index:0xff11000018274700 pfn:0x18274

Memory state around the buggy address:
 ff11000018274c00: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
 ff11000018274c80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
>ff11000018274d00: 00 00 00 fc fc fc fc fc fc fc fc fc fc fc fc fc
                            ^
 ff11000018274d80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
 ff11000018274e00: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc

Note: this was found using automated testing with LLM assistance=20
and manually verified on next-20261217.

Best regards,
Kun Hu=
