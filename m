Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798627724;
	b=Qyol0PPztFH9ue+MG739lFgNkU2AOF2PCxaNVieG5fuKKZLh+rEkhoXO6CdWdMGfUiu8
	 IROzlMfa4ctcQpiU3nWYE0gqFtvYQeRLfLLhxaDd/8/8XbxZ0OKgzFbmIHP48jI9zids5
	 H54hnSXSjXC2Tw3myDeyKkwoY3Nm1nwSmWADywdK+VdbbteXEYicxW4C0WuodygBERPcs
	 GSlv8TMGmZdMMO1xOvQWamEuAWLkFWt5gQx944D+6/1kNK42+7OMPTwa4Pf+HwQHAH4qu
	 anZYQxPfwaDYnWlqMrHDmAP7futnHFw9UX2Tc3sSUw5lSFEaibGzuNKeKVzcdoIO3uQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=dHuH/U/rLPshBqMOQRIdkvebUmnJYH82mhi2kCpQcb8=;
	b=Zd2flA0FkPCRDn7+DB3B48Sdi01iF2BUV80T5huc67MalEFOCac96c00/EIa/iGZG0tT
	 RgcUQzcc3VWKjNiyH9vhGSiXOLLv4/UO+1CR3/U8Nxloul1Mp9slmRgHArhSxV2RQc9V+
	 LvLRzR0IsCFi+X4qlw6CnvGlQdJPUQ2Hl3e2t9KlmTvVbM2qmGg2BAkJ0JIw0hp3qyXRb
	 qqiea3i6QUvSoOSEWu6c3pxwRaw1XEdto/0QZKM4Mjr5NNASfncTgZskBXDU+BRDZaadP
	 K4bEOG1P83/Sh67zlBUXDbLarm8AuA4kMbt4hLbxZmPe8xxKKSktgCKEFIBSfzK82lw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qe4/r709";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F25606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8F25606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qe4/r709
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f7a7d28898so44993185ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:48:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798627723; cv=none;
        d=google.com; s=arc-20260327;
        b=mQE03Dtg/ix/px8GylALJ1OFypMKNC5rmN+9OuX6uYdt52SK7C06udBbsO6D03f1aV
         sAeLmVSr3Zy2cLB7Ke9fEzcWt5VrX4LJzJC42YAGmjF5FAoVJYUJ8ezmgBq2ie7ednSR
         lPbVMAzTTiKoPZerH9vlawzNzO6D79GevWZSnR1To+2CnPHOx0gKhPfEsXWBpW6DFpVj
         iH0j+BYIM7UjQEbTFJUaH6Q7PisnNL9Sd52JzbD6CeM/GWPqOL1FiwrdITkqkNFKStBN
         gSFDoUjAOMJ/PSU+M5vB6D2lCFvbCbHvi9Y5qkXNuPtGE97V0BviM/7SKC8X2wPCirML
         uRhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=dHuH/U/rLPshBqMOQRIdkvebUmnJYH82mhi2kCpQcb8=;
        fh=3SqN65KKJlLPF51L56oEgopqspXc2//BULBgYcYil9Y=;
        b=S6iBrsLmuooUHG9VJBRQIQnlH8kw0uhVJqfN8TZWPDPIW2I8GFn1XUxISA/PCbULxU
         IGqYe9M06wA07G5Xm64Ryn1Y/jzST4W1y4MDD5+Y02wtlE8UaqS64jXkwqDbiPpo6KJk
         jzJmzKLmooQnIWxpDB2fAsqwYS8SwWgxvWKh+eXGJh4XK8Zlu+QvuWoF4IcBGIgjnAdp
         UVMh+7sH3qtzYNCTeI0SbeGOqO6LmqHphxRDMWv16PU7roj+i2xzfzxtDgvDbgaOzgPw
         jD3kKAIA//MjIkwkNswW9g6jkJ6LHhxsxklt/P5m5bcFAiXJHBGrK3022B3Z2JqlZSe7
         2VZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627723; x=1799232523; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dHuH/U/rLPshBqMOQRIdkvebUmnJYH82mhi2kCpQcb8=;
        b=qe4/r709BVmHtQnOUYnQFzRFH9Wj3rMrJbCL27QzCarBef5UDuITjitnYoPZukpmr7
         FTjMp+k5omUwImRaWXUPKdUxYmO1wwqH07rKwehKqSD4876oBCj1ETciez4ojhtfculI
         90X4X/EUT+4rxvhiALO/6GSo4vJ/CDDHX3jiMXUKeMiWs1euffWFbPc7Mc+Asn5jJGb8
         JoH5+e3WMI80shuAW8smg5WbeHsOFUWFg9a/K1/LNsN+gNInZJ+wV1QO1Z8vofeJQY6W
         cJEmFEwhYlpAL9ZV9m5x7xSaudFhnW+xz3b41LcColTMpP7QDTKtGYEaeG1XaIaHZOVL
         LJvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627723; x=1799232523;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dHuH/U/rLPshBqMOQRIdkvebUmnJYH82mhi2kCpQcb8=;
        b=sl950FCJ2ZFM6bDyiNBLcVfDKeqKuZ53hcBORVaocn0m9iOCI4CRO7y+8M2mdKYXug
         56wFbxT/PG+1UJCna/CK2ilLggbmrw6jznHTEf6SVvWrddMJ0ANxuabc84r7zrQ1FHZN
         yIYsyFLE5CP+xCJHy6i2K9Y2SEy7wVINk4HGnHcDzLvYTBaRx1429gdhepi1b8GD1qv8
         37apewza5N4lBXTV7wNrFK+AiR2kA5nkmYNFaKcreiQ/HRaFNG7j4dt5IsmkvcjuTi4Z
         ienXm0jl5/mr9rImar+qVceG8VkO3EeMO7MZ7LICrOZ0VCdi6ejDs9EtVpaYicMq4lPB
         LJCw==
X-Forwarded-Encrypted: i=1; AL+hErFHGOOWAtVLQI7IWHZSWIDa6uTW5xqPoO1sahW1Ad4VyfCXwXsVtxZLgkqQGVJ/miBkQoVdwkNmZklZRVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhi/q8RHTr7EMl6vfeQ5fSkTd6zBA5OAeLyortRNNlbDVsVkFf
	HHwAsT3KMUb+hVeuKnmaYnuOhp9rB8QcC/Ackz29/I6yHPMdRM4cFIr0rmbYduy0GeMYSdsb5q9
	r7KNyZdFr7MQSzE16EJEb1tqC4V7fXOc=
X-Gm-Gg: AZFdTZeM3pexaLeAbwg1lsGmdTkDLNoHfwni5FQVsmU3J/hZNOsrmF6HhaJPsENamFc
	jcIg7NhcpWpOo1WDNpY6uaub+9K2cOhEET0ZAcQPPtVZ1I3uPvEXuVSvRvfngba5qmhjrMrgOPh
	wF9p1Np0sHWmL9A0wAatCv7o/4d9Cgz1CJjwWRKCLqt0h4N0unxQh83IPADkrzCq1fuWOMdn/3w
	R5sDF/oYO8Cwdxgrv6hW/rFufZPB3mQ8ddGfKkEtHx58ZzpzsuZIHOSUOefmI7TbjbP+XYyq6+V
	sYr7BbzrzmI47riSlf02dt7cWmBJVgwBvJSuHikfNSnonGF4d7WqFkgdZClsbIQ3BOs+Mzpnm9Q
	a9YfLP74iNMqi8UpZaSB2qP/TPL/bYjzwtTCDjQYtlhuKD4UaDuj0VitdRSU=
X-Received: by 2002:a17:903:40d1:b0:2e9:8505:5471 with SMTP id
 d9443c01a7336-2f771d4aa44mr212854015ad.7.1798627722946; Wed, 30 Dec 2026
 02:48:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yi Wen <shicenci@gmail.com>
Date: Wed, 30 Dec 2026 18:48:32 +0800
X-Gm-Features: Aa3M54r4WYMAiN0TivQn7Y9V9vx1E4XB4DtAQ-mGlqzyKDZQ8QY_src23_DIG_A
Message-ID: <CAPHJ_V+eodEFqWm-REnYawN_0cji+COvycUbMAxB-OoAMPLxYg@mail.gmail.com>
Subject: [BUG] ns: KCSAN: data-race in free_mnt_ns / rb_erase
To: brauner@kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
	linux-fsdevel@vger.kernel.org
Cc: jack@suse.cz, ptikhomirov@virtuozzo.com, alexander@mihalicyn.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I am reporting a KCSAN data race between free_mnt_ns() and
rb_erase() during concurrent mount namespace teardown on Linux
mainline v7.4-22496-gf69035c81d743.

The issue was initially observed during testing on
Linux 7.2.6 and was subsequently reproduced on mainline using
a standalone C reproducer.

The reproducer creates multiple child processes, each of which
creates a new mount namespace and then exits concurrently.

KCSAN reports an 8-byte read in free_mnt_ns() racing with an
8-byte read-modify-write in rb_erase() through __ns_tree_remove().
Both accesses occur during mount namespace teardown on task exit.

The race appears to involve the namespace tree node's
__rb_parent_color field. The ns_tree_active() check in
mnt_ns_tree_remove() uses RB_EMPTY_NODE() before acquiring
ns_tree_lock, while concurrent namespace removal may update
the red-black tree node metadata.

Reproducer:

C reproducer: https://pastebin.com/raw/84ppBeQu
Console output: https://pastebin.com/raw/95dEn8mx
Kernel config: https://pastebin.com/raw/5U9cYPiN

Kernel:

HEAD commit: f69035c81d74357401522b7e4275fa6d7f482a85
Git tree: torvalds/linux
Kernel version: 7.4.0-22496-gf69035c81d74 #1 PREEMPT(full)
Architecture: x86_64
Environment: QEMU Ubuntu 24.10

KCSAN repro report:

==================================================================
BUG: KCSAN: data-race in free_mnt_ns / rb_erase

read-write to 0xffff88800b6d36a0 of 8 bytes by task 37666 on cpu 1:
 rb_erase+0x383/0x640
 __ns_tree_remove+0x88/0x280
 free_mnt_ns+0x7b/0xa0
 namespace_unlock+0x36f/0x390
 put_mnt_ns+0x135/0x170
 nsproxy_free+0x24/0x3a0
 switch_task_namespaces+0xa6/0xf0
 exit_nsproxy_namespaces+0x17/0x20
 do_exit+0x541/0x1570
 do_group_exit+0x15a/0x160
 __x64_sys_exit_group+0x1f/0x20
 x64_sys_call+0x254f/0x2550
 do_syscall_64+0x164/0x4a0
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

read to 0xffff88800b6d36a0 of 8 bytes by task 37664 on cpu 0:
 free_mnt_ns+0x49/0xa0
 namespace_unlock+0x36f/0x390
 put_mnt_ns+0x135/0x170
 nsproxy_free+0x24/0x3a0
 switch_task_namespaces+0xa6/0xf0
 exit_nsproxy_namespaces+0x17/0x20
 do_exit+0x541/0x1570
 do_group_exit+0x15a/0x160
 __x64_sys_exit_group+0x1f/0x20
 x64_sys_call+0x254f/0x2550
 do_syscall_64+0x164/0x4a0
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

value changed: 0x0000000000000001 -> 0xffff88800b74cea1

Reported by Kernel Concurrency Sanitizer on:
CPU: 0 UID: 0 PID: 37664 Comm: repro_017 Not tainted
7.4.0-22496-gf69035c81d74 #1 PREEMPT(full)
Hardware name: QEMU Ubuntu 24.10 PC (i440FX + PIIX, 1996),
BIOS 1.16.3-debian-1.16.3-2 04/01/2014
==================================================================

Please let me know if any additional information or testing
would be helpful.

Best regards
