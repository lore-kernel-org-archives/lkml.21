Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192822;
	b=sYKBj2GPALSwryQ2xh55V8K3emztWXaQ7sghNIOU6Tm9hdyS0F4X55BrK2mZZvD/YQXY
	 uDcOi2F4ZscD33G3YOEPy1KuYiVCmyDuCDn7uB45U2N/SMe73VR0uzheJbizzi6KFER3I
	 QlDf9wVP+fp4U/MnHw89llHX1MGB+iIHUEoBvQxwAJdo3KAdt80OByGWCJr45lWAOcvzm
	 Rxf64nOBg5ddoDFwC0u52p4rx30NailImHWKv8RcBI8QXCRgrtIcfZEQQ0AbkBTxV+Ofd
	 WlJ/y3yeSHbG/409/+MHZ9T/o+Pk322v41mpCDz5QoikWCQCpdgaFlCGLM4yY5H8VsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h5Z8aVw04C7+EEq3bcPtRnEQ5oIRojdYQqvDU3CanZc=;
	b=lTNO8Yup+KH1hWQO0AfI1N+a9LqTBz8LeK/9rfS1e2yg03WXflDY5s2cr+wk1UGBmNEJ
	 01yuZjJAGGZutkRqFLBBdpvmemWQyrD2C3HMWEOoDQGvqCm26TmEn7x5HFbhwVaNQhEjt
	 fvW+NvQdLO7PZigkAaYRqip/IbverdSMzcO5qd2TlRrW7Rt6bpxjsjJMkVpEfpThh5bkh
	 gqts4uHkPdB5dvwvc3UHhjRMY8Kuy0GITUxb5sfHd27f/yi+4ZTm5iuBnprO1b4Cgtf2/
	 cKrQirEFIt+4dJYr7e50ALudGWxNO4W/5VRbGDdNeGpFQkOTz4VXplDvG8Rd06FBNjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Le/+cpNm";
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C73ED606A322
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 10:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C73ED606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Le/+cpNm
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bb6841cc91so422259a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798192821; x=1798797621; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h5Z8aVw04C7+EEq3bcPtRnEQ5oIRojdYQqvDU3CanZc=;
        b=Le/+cpNmXdNjk6n60ZpW3ALgXQTLWltOKfG7YRvfDzHrMt5oUeuMYu1qGyPjwVsMPe
         SdSsomDgNn3oYpeooy4K02Jmn7umM7X2tHdVDQb4cpX2wNaMOkD2IedSKiDejSoOL9kA
         k/2zfxhTlJivRs+q8rlKKurp17BrExKV8b+uBKogEFje+ytkZ+1/HfoJUaHbol27pcEC
         u6k0/kXhRYwlixrIzzzzE6fNZ8Vlefr10S1CojO7688Nvked19ge0fvzZIlsnT8B4GPu
         XM7Azmhqf2HTd+vyHRJy8uoCEvpclBhJ1qyI7GmgRnQeXL69WBUSdFANBC4CE+Xnntbd
         e4Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798192821; x=1798797621;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h5Z8aVw04C7+EEq3bcPtRnEQ5oIRojdYQqvDU3CanZc=;
        b=jwaKYvZqd8m/33TlDYV5OjImWN1qvAPSf+UoodS+SkITG40/GebmK6fPxeDSNDgKpH
         q/OjssRjib0HWdCHKxKAWqZYkk+3l6umaDMyYEureIl6R+9d5tsLfk93R47UGI29jkWJ
         W1Fq9AuPgvVoDzGvko9IMYiAmjxXJPjYb/tEqc9dP48wBSnAPg150KGTVitSY1lBM//H
         jVBmk8/gb3pf4LhqMq+oiP0hhxM4GiSx+moGJw0OJlkC1K/VEDba8CRc+i0kGk/MAS9M
         273OrD5MMcdax/4lrd554tzLejH7gbAYT5tK4c0fUAFi8s5nowVFIsadQD5eQQ1xyRQ9
         6/5w==
X-Forwarded-Encrypted: i=1; AL+hErFtu0uakxse1a33gwjL/Dt1MQq+0clwEVmf96pDfa+by1pjjFd3mQxMn44vmqCU8NABhFmXI6J77pSmXDs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjbY+SHJOf3E+a844XUp7dH49QyzXiN8r2rnenrqdol0lKFhG4
	+YEiNnPI+K5hxRL6r0KuzwktvnJUjfzJbu6m6lZTVgqZ25zoW6aKgFSmaAXY5Pen
X-Gm-Gg: AZFdTZfPtdDZIAVPstORxFr+xDm+mxHOmyLAbnhCYwc8ESH+hzBvkdSN9CcCRvyctfV
	pRv6CcslOksfBwsRVUMXUEYaLIJBadcCF+iiFrotGg5TVGYAwyoIQ+pJ0hm1Mo/e181Nj04naRC
	O9tNLPKXEuLFng8lpwRrH4AKNi0f6YlT2uW6A5EQE7m5Wec6dR+NrpnH4udrSxBRztBKmsc0SUh
	6HjMz0TUXfLT7nSpBQlwZ+kXk0KfENZAVCR3JgCSwlqVjX3O2TY+K8QbjziE1CFseIzUkWZc6HY
	UlICxQ6v/KmeJO+p5yrR7TsFK6/l6Jv8ddrHxI527LTJUSbx/3xSSN9xaL4o/4dkJyRkWjtvidu
	c/YImru9Y8t9Ga7w8x5rfEb0GFdTIA/g+iYoAcHCUY8PBlTunJm7ax85sYgyBxQWbuBPfYTMqdu
	JNzzjcveubI05GyCTACib0qSTBfpFurlzNdJxekLpSU/txBu5v6wYknrp20XZ9uRsm5i6tgAf9D
	80486XL9CJmXHBy+na12sREonbj1kAOocmIgoxlLcB5M2UJ1SuBEus457bvW470s+cXLtGupqEQ
	V6NUJPjLA7SUljjbkuALcCGZFykGW6VrAcYXtxBkipdH06B/Aw24RBg0qDH5bVd7naWU96k=
X-Received: by 2002:a17:90a:e7d1:b0:3bb:9fce:68ec with SMTP id 98e67ed59e1d1-3bbbaeeb40fmr16991506a91.1.1798192820919;
        Fri, 25 Dec 2026 02:00:20 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm15797690a91.4.2026.12.25.02.00.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:00:20 -0800 (PST)
From: Junzhe Yu <junzheyu1@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [BUG] ntfs3: use-after-free of a file's $ATTRIBUTE_LIST cache with named data streams
Date: Fri, 25 Dec 2026 10:00:16 +0000
Message-ID: <20261225100007.244842674-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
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


Hello,

I am reporting memory-safety bugs in ntfs3 that show up when a file with
named streams and an $ATTRIBUTE_LIST is written while its stream inodes are
evicted and created. Only regular file operations on an ntfs3 mount are
involved; the test runs as root because it uses drop_caches. I do not claim
privilege escalation; the result we see is a KASAN report, in some runs
followed by a panic (local DoS).

Summary
=======

Two paths change the base file's attribute-list cache (ni->attr_list)
without holding the base inode's ni_lock. The writer path does take
ni_lock(ni), which locks ni->base, so it is not serialized against either.

1. Eviction of a stream inode. A stream (ADS) inode has ni->base pointing at
   the base file's inode, and al_destroy() follows that pointer before it
   frees anything:

     fs/ntfs3/attrlist.c
     void al_destroy(struct ntfs_inode *ni)
     {
             ni = ni->base;
             run_close(&ni->attr_list.run);
             kvfree(ni->attr_list.le);
             ni->attr_list.le = NULL;
             ni->attr_list.size = 0;

   ni_clear() calls al_destroy() for every inode it tears down, and
   ntfs_evict_inode() calls ni_clear() with no ntfs3 lock. So evicting one
   stream inode frees the cached $ATTRIBUTE_LIST of a base file that is
   still in use and whose on-disk $ATTRIBUTE_LIST and extension records
   still exist. From then on ni_enum_attr_ex() enumerates the base MFT
   record only.

2. Stream lookup. For a newly created stream inode ntfs_iget5_flags() calls
   ntfs_init_ads_node() without ni_lock. With LOOKUP_CREATE a stream that
   is not found is created with ni_insert_resident(), and when
   attr_list.size is 0 that ends in ni_create_attr_list(), which allocates
   and publishes a new list cache for the base file. A writer on another
   thread walks the same cache under ni_lock: ntfs_set_size() ->
   attr_set_size_ex() -> ni_find_attr() -> al_find_ex().

The KASAN report below is the second case: the list buffer is allocated
and freed by the lookup (task 472) and read by the writer (task 468).

Affected
========

- Confirmed on Linux 7.4-rc3, commit c44104f3642d (2026-11-21), x86_64 KASAN
  guest, CONFIG_NTFS3_FS=y, default mount options.
- The stream support and both paths came in with be310476e886 ("fs/ntfs3:
  Add basic support for alternative data streams", 2026-07-30).
- Source review of torvalds/linux master as of a79543c10b20 (2026-12-24):
  both paths are unchanged.
- Files: fs/ntfs3/attrlist.c, fs/ntfs3/frecord.c, fs/ntfs3/inode.c

Reproducer
==========

The volume needs 1 KiB MFT records (mkntfs with 512-byte sectors) so that a
file with a dozen non-resident streams gets an $ATTRIBUTE_LIST. Then, on
the mounted volume:

- create files f0..f7, each with 12 named streams of 8 KiB; keep f0 open
- thread A: open("f<i>:s07", O_CREAT) + unlink("f<i>:s07") in a loop
- thread B: open() a stream, ftruncate() it to 0, pwrite() 4 KiB at 64 KiB
  strides
- thread C: echo 2 > /proc/sys/vm/drop_caches every 100 ms
- thread D: re-open streams

Runs of the program on 7.4-rc3 have hit four different reports, each
within about two minutes of starting the threads: slab-use-after-free in
al_find_ex() (below), slab-use-after-free in memcmp() from
ntfs_test_inode(), double-free in al_destroy(), and a read with a bogus
length in mi_pack_runs() (reported as slab-use-after-free or
slab-out-of-bounds) that ends in an oops and a panic. I have not traced
which interleaving produces each of them. In one run the four writer
threads made no progress from the first seconds of the race on (357
successful pwrite()s in 120 s against 191,151 errors from open() or
pwrite(); the program does not record errno).

The memcmp() one is a different defect. The freed 8-byte object is the
stream name that ntfs_init_ads_node() kmemdup()s into ni->file.ads.name;
another run shows it freed by ni_clear() from evict(), reached from
sys_unlink, while a concurrent lookup still runs ntfs_test_inode() on
the evicting inode from find_inode(). It does not need an
$ATTRIBUTE_LIST and also shows on a volume with 4 KiB MFT records. I
can report that one separately.

Crash excerpt (7.4-rc3, KASAN)
==============================

BUG: KASAN: slab-use-after-free in al_find_ex+0x43c/0x4e0
Read of size 2 at addr ff110001029fd804 by task repro/468
CPU: 2 UID: 0 PID: 468 Comm: repro Not tainted 7.4.0-rc3 #2 PREEMPT(lazy)
Call Trace:
 al_find_ex+0x43c/0x4e0
 ni_find_attr+0x160/0x5e0
 attr_set_size_ex+0x332/0x2c60
 ntfs_set_size+0x1d4/0x320
 ntfs_file_write_iter+0xb3f/0x1b10
 vfs_write+0x634/0xff0
 ksys_pwrite64+0xea/0x1e0
 do_syscall_64+0x116/0x630

Allocated by task 472 (open with O_CREAT):
 __kmalloc_noprof+0x2df/0x790
 ni_create_attr_list+0x249/0x1300
 ni_ins_attr_ext.isra.0+0x6ad/0xa10
 ni_insert_attr.isra.0+0x2e4/0x880
 ni_insert_resident+0x147/0x490
 ntfs_iget5_flags+0xc86/0x4110
 dir_search_flags+0x49f/0x5c0
 ntfs_lookup+0x18f/0x430
 lookup_open+0x9dc/0x17a0
 path_openat+0xc6e/0x2010
 do_file_open+0x219/0x470
 do_sys_openat2+0x141/0x1b0
 __x64_sys_openat+0x131/0x1e0

Freed by task 472: same path, the top frames are kfree+0x33b/0x5b0 ->
ni_create_attr_list+0xb19/0x1300.

The freed object is a 1024-byte kmalloc buffer, read at offset 4 (the size
field of the first list entry).

A self-contained C reproducer and the full logs are available on request.
VM-only: the program triggers a guest KASAN report.

I am happy to send the reproducer or test patches.

Thanks,
Junzhe Yu
junzheyu1@gmail.com
