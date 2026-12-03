Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281204;
	b=pqnwwdfaPYv8vAwvp8mge5jx5l7jXkXTOVJR5mRo6H0qxBpXtdil78ScR8pHe8YJYRC7
	 YSQ5e2fWc0JzmNAg3WB2Cggb87J5J1YLEoXXjqAsbzt0k+yf7xAGXvL/vgcK6Mo/AnW9a
	 FMChHZx3UsKqUX+De7nwnNqHCNrQcs+tkVjHqU3+Ief5Z9w1a3GF0P6OX3Usr+vyq85E9
	 UpM3qRuVlI777g3HzMfLbEsiqQluWLcaG9FaFH+GTZdcMj6ZfljnhRkv6YWes3xIAv49r
	 tH8C/74FO6qj2RixHr4R+Qfx0/6p6mGJ+QCB4aV75yIxGUA48Yqn/+C3LOaq8tKE0Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281204;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=iRGSCJe75zpcWYp2frS9fFk+TkfUIio2efclXmbSnNg=;
	b=U4IKzG+GSRbEo3SQiwUpROUFLWKbZE1jYeIMYg20zZFA1Tb0+QhVHcul+QArPmg7ON2/
	 B9tFc0KKIbMFxcW7p0T5ul6P14hRTrCjzHbg0AQ6W2pFGFHIjkk0cr6n9dhO2Gpo/ODFJ
	 poV0SnXgpKDMFiqr25Z9l2oMFF6gDvToKv3wvBM0jKD8VDqN3kiLYsNS6yKhW2byVCsX4
	 +OsqqHGW+Ntopj6vVHkaDHU7oAiW5BrW07kqvmJ9aoWBKZb8FtntRpPVNAh3KYAuYp+de
	 3OXSS9uJmI79+Mij+n4pDHKZ3AKnoIHLHCdEXUPwjjgFvxgrNr4S6pPH7etXvhVl/Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ACDC606A333
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ACDC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71be386bb53so178796eaf.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 23:00:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281203; x=1796886003;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iRGSCJe75zpcWYp2frS9fFk+TkfUIio2efclXmbSnNg=;
        b=RDVziLW1A48LznV5FzzFTaShGwqnAW64H8J80LlH+HEBg4nNMZ7UI8IZhRwDue/Ix2
         zkiaVtrh3lg8D3URRzlohsZLx/F5okzJf0/XU3fca48UbcdoHceuauCXzD4YUYG5kdEG
         iV1eFCl+q2vxo2329dnzgrqnxfwLnSMUUuN15r1vt1jsogVe3ckJF/Xe9c9pL7udJ70I
         CYHoib4LkTrxKjgxP7hiB3tbdQVAairCIwba/aKXE4YaQmlK2Yp9S9d/tLPJBse11TIn
         aLiPrSomMIzB6GJe725UbHkn1zSteW+YToxIMZgX53GdK/vkU16k8ipktjWQVubPrAr0
         6D+Q==
X-Forwarded-Encrypted: i=1; AL+hErHrokTAg7EMN2ejDWSto5XV1VQAozSgFPXjN32zE7TIPLym+joInVg3gnQrqS+Ig2FI7YsRtlj8FQkZqP4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eGTOfko0LB4mE5P3gFm0nZ7mrka/OFu2GS8miIuygcJ3C3War
	995H/3WCKvG64s6TkBBrF1OriNvXdA8ZA9yd5qZ9O+idd2CFgQ0SLvVcm7c3CIzAQqH+EHe/gE1
	cjHuikahwFtZx4SH4spxQ/MwQL/T2gjLC/CuLJiMPioUucP9M9Jr6tdbEO1w=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:1387:b0:71b:1d8c:af83 with SMTP id
 006d021491bc7-71b39038c51mr34885042eaf.0.1796281203019; Wed, 02 Dec 2026
 23:00:03 -0800 (PST)
Date: Wed, 02 Dec 2026 23:00:03 -0800
In-Reply-To: <20261126190847.3064508-1-heyheyco@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b111373.3ba11d86.1c9c77.0048.GAE@google.com>
Subject: [syzbot ci] Re: xarray: fix index jumping backwards in xas_find_marked()
From: syzbot ci <syzbot+cif1b1747c51179b79@syzkaller.appspotmail.com>
To: akpm@linux-foundation.org, heyheyco@gmail.com, 
	krystianmkaniewski@gmail.com, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, willy@infradead.org
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v2] xarray: fix index jumping backwards in xas_find_marked()
https://lore.kernel.org/all/20261126190847.3064508-1-heyheyco@gmail.com
* [PATCH v2] xarray: fix index jumping backwards in xas_find_marked()

and found the following issue:
UBSAN: shift-out-of-bounds in xa_find

Full report is available here:
https://ci.syzbot.org/series/c1effee3-f992-4c4c-a1f3-63e64e1fa823

***

UBSAN: shift-out-of-bounds in xa_find

tree:      mm-new
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/akpm/mm.git
base:      7903e5d4dcaa83ff649ac1573619e7dc35c84116
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/5a93f427-8e6a-4190-863a-de5526fa8d7c/config

------------[ cut here ]------------
UBSAN: shift-out-of-bounds in lib/xarray.c:1530:20
shift exponent 60 is too large for 32-bit type 'unsigned int'
CPU: 0 UID: 0 PID: 35 Comm: kworker/0:2 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Workqueue: events debugfs_reap_work
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 ubsan_epilogue+0xa/0x30
 __ubsan_handle_shift_out_of_bounds+0x36d/0x400
 xas_find_marked+0x106f/0x15b0
 xa_find+0x17a/0x2b0
 debugfs_reap_work+0x97/0x210
 process_scheduled_works+0xc5d/0x1650
 worker_thread+0xa47/0xfb0
 kthread+0x38b/0x480
 ret_from_fork+0x514/0xb70
 ret_from_fork_asm+0x1a/0x30
 </TASK>
---[ end trace ]---
Kernel panic - not syncing: UBSAN: panic_on_warn set ...
CPU: 0 UID: 0 PID: 35 Comm: kworker/0:2 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Workqueue: events debugfs_reap_work
Call Trace:
 <TASK>
 vpanic+0x26f/0x710
 panic+0xc5/0xd0
 check_panic_on_warn+0x89/0xb0
 __ubsan_handle_shift_out_of_bounds+0x36d/0x400
 xas_find_marked+0x106f/0x15b0
 xa_find+0x17a/0x2b0
 debugfs_reap_work+0x97/0x210
 process_scheduled_works+0xc5d/0x1650
 worker_thread+0xa47/0xfb0
 kthread+0x38b/0x480
 ret_from_fork+0x514/0xb70
 ret_from_fork_asm+0x1a/0x30
 </TASK>
Kernel Offset: disabled
Rebooting in 86400 seconds..


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.
