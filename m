Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611492;
	b=3LIn111aiE9GdSDas5kblROH6TDhXyMEjsdmAipEBUxNnw6YG7u7UEIgcNcB5gFyOkkm
	 tBEAzpK0527+jepe8YC//o48cxfxIqBgwodd6ZMjFUIAngihT3A3sPwT3nBraf1ScVT8y
	 YdUpdnrfD7LAcjO1OUs2Z0HxB3fj8CPRwBiQpsDW1HNhxFUBxDKYmcz8o6TRRJhsGiVBi
	 vZFCdXqBs9HYHGEn8gTZdkOHr+F9FL3IDP+F+R0MB/jDFpRBxUQfKTia3zadR/BglQh7y
	 b7QcLQdbDOizR5KcPPmp3V+Hac2O/gtEzZgxf54k5bflBbpBSc8HK901jMoQVuiH7vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rJB31BDGotHIbWtfc5MQ7HVyvfaLJxv+A/VJTQg47Xk=;
	b=xU+lK2iJsvI7gjmBqVEIKSxCTRy+ZJp8sUGLjJNSBQQ0RPdRvi6yoC5KMa96Xd6PKFbB
	 Ugi5PzLoc/CBry4BqrPIemg9Qni71mNnfYh+8geeroUYJ1nvsjaVzRAGxDLc5HBXAfaLN
	 WbzxgQcAVQzI4jKF80kNmTTAcsjXaXYAJIwkUQ+lccqXKsHxt3UyxWEHMqW430uzp4mT3
	 YjSENXgZk2v21EBCzmJX781CdPZJc5bAidLvxWB3FgI0dz9ScGFT27vaqjdvDkOaLWOMQ
	 C48mUVpqXuXRuTOwwomPms6mNv2RbIacwr0x8wiak7swfsnXT/ljpQ+jGwBA12AfghQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7qUbiMz;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8BC9606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8BC9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7qUbiMz
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce3cb325425so2745038a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798611491; x=1799216291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJB31BDGotHIbWtfc5MQ7HVyvfaLJxv+A/VJTQg47Xk=;
        b=H7qUbiMzXMJM9W8z/z2L48l1A9cbQUkNw267M3Vbwobh+hhF2G31igIp52pzvifqcQ
         Z9hqWLJqUQ1JShc0MsbfGC7FnNOtPT5d1HhPeTQcSNG3E1bwKTBzsx/a43RdcvPiM4Id
         +wjOlCtZuYZmHZKKPGWWE3Z8/3K+cEr1xKp5XfLHaL3V+XWOfavvvrDB3D8/L8cE2N3z
         n6kfdiU0K7gbf+V/ICXTSDhJWew0maCJ1tPegDK0rd0AceaHXZtR8rYHmWGeIiZD0zLi
         ts5/O2nGUo5DFMb8O6Ehg+8ckQT7g+4Nc4ksXNH9gpI+Gri2RmYSA9GtFMQ3uqOb41Ck
         /ntA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611491; x=1799216291;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJB31BDGotHIbWtfc5MQ7HVyvfaLJxv+A/VJTQg47Xk=;
        b=0e/IUePcmhkD4Tl7UUU9BcwauB8dm636zCvZSAfekatgWCwcqyXZ9V6SJTgrqPq0CP
         igzZrFdwzPIQdD4VX1MxQF2TSxNlLO1beVcie5MVOccq7niTlPN1q1FbMySeAXKyQzPu
         7BSWTN2lgnWF3pa7qhBzs/1jChTDI25EPPC7KwcJdmhk09lGRVrEWeLLG7WwV0yZ2eaD
         qOcm8tN9vYxveB7m1XxvG6N1ZcwAp/WEU7QXIpSDYLYxbnSpc59O9xF0Oomqo8/paHUE
         Dw654d4Io+V4T4DBbMMATQayFfkS/OKg605vKt8x9/+P3/m0cOjggbfQudZdjqMaMEu8
         gv3A==
X-Forwarded-Encrypted: i=1; AL+hErEaPrGilsajKLDvWh0ALb1/O+GBF5lyneleonMIUvHhLEFLHV32iXaErr90RPyU6ABA4lblVSt8U0XVyqo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcsMPQXsZiGmI3QOV9nn2fFvKdqzbpkuAqOQTynBIbkfkBBvG/
	yZedHXALyKPmIcQZxjiVHnZgBekpxpgt/l19g/xDoT6BM21t2JzPXPaYIVC6uvTGUhnT
X-Gm-Gg: AZFdTZcT2Pjpo5bEble7fyRB071Cs61IK6DaUZuOHxSVsp7h3P2M/wzIiyqIbq+BY7z
	MZ6/RJZ+S5R9KpeZCj9Sh6dSAu0SnIuBuuWj8DuOMG6xnM0CfxOHDIWk5c5N8NGGPrb1ZqOr31d
	a6u0PU007CL/c/lUuJkPidj5xDvjTyGQePSf5aTMSHBYXHLnE1RSCzVpoRUVJXUSfTK38vKtlDP
	MX7ATJeH77qrCl5NOS6DnXzHf6fRG+pgHaP/jTKSSUl03om89HeCyto5mzesnMSa0yOh7o4M7NC
	QOKXudW80Nbh7l/JkOMk6EKGZ9FIkjQ/Usgoa4yDa0qCsJdnrGxaDC3OBG7F///WlmTCSdnPqR1
	DjqIGVlslQzE2bOR5/mbLEWw3/IZJWXERyP3xy1dUxXP0uT5hrd8CnaKZmE5mfqkMV6e5ber1Dz
	yLY9h2GkHLNRA8jR5/ugd84jH1IM/787PeRdb7/z5s3rgl9NGQs6wT2VB46XCFmKaAfBY1zi8+E
	yUGp3fbN1olO25qAKXmx0MAdqdciCIvVSmZGx8OFdSk2RiWqq2sywBwBqUTxpbZlAj2qLAA2hy/
	X4zR7BM/QUPadKKDuhkW54CI4j4pOaTqizEYi6VeMC2lmdSjPbC/ef/nGNKKdje7MBc8Cxr6+5C
	4DcsZE0DGI6jz+p/P
X-Received: by 2002:a05:6a21:2c03:b0:42f:cdd0:a002 with SMTP id adf61e73a8af0-430dd31ee2fmr20897818637.18.1798611490883;
        Tue, 29 Dec 2026 22:18:10 -0800 (PST)
Received: from localhost.localdomain ([103.175.98.14])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4533f8d57sm13719727a12.25.2026.12.29.22.18.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:18:10 -0800 (PST)
From: Yuyan Dang <dangyuyan0427@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuyan Dang <dangyuyan0427@gmail.com>
Subject: [BUG] fs/ntfs3: NULL pointer dereference in run_len() and missing ni_lock() in ntfs_fallocate()
Date: Wed, 30 Dec 2026 14:17:55 +0800
Message-Id: <20261230061755.438-1-dangyuyan0427@gmail.com>
X-Mailer: git-send-email 2.39.2.windows.1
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

Hi Konstantin and ntfs3 maintainers,

While testing and auditing linux-next (next-20261229, 7.4.0-next-20261229)
containing commit 45ebf3c460d9 ("fs/ntfs3: account for delayed reservations
in the cluster allocator"), we found two related bugs in the delalloc path:

1. Deterministic NULL pointer dereference in run_len() from attr_set_size_ex()
==============================================================================

In fs/ntfs3/attrib.c:410-414, attr_set_size_ex() initializes run_da based on
sbi->options->delalloc and ni->disable_delalloc:

  struct runs_tree *run_da = !is_mft && sbi->options->delalloc &&
                             !ni->disable_delalloc &&
                             run == &ni->file.run ?
                             &ni->file.run_da :
                             NULL;

Then at lines 466-468, when use_da == true, it unconditionally passes run_da
to run_len():

  if (use_da) {
          /* Request to allocate all delayed clusters. */
          vcn = run_len(run_da);

However, run_len() in fs/ntfs3/run.c:1483-1493 dereferences run->runs and
run->count directly without checking for NULL.

This can be triggered deterministically in a single thread:

  1) Mount an ntfs3 volume with -o delalloc.
  2) Create/open a normal (non-sparse) file and extend it with
     ftruncate(fd, 65536), which populates ni->file.run_da with delayed
     clusters without dirtying page cache pages.
  3) Remount with -o remount,delalloc=0 while fd is still open.
     ntfs_fs_reconfigure() calls sync_filesystem(sb), which does not flush
     ni->file.run_da when there are no dirty pages, and switches
     sbi->options->delalloc to 0.
  4) close(fd) -> ntfs_file_release() -> ni_allocate_da_blocks() ->
     ni_allocate_da_blocks_locked() sees ni->file.run_da.count != 0 and
     calls attr_set_size_ex(..., use_da = true). Because
     sbi->options->delalloc is now 0, run_da evaluates to NULL and
     run_len(NULL) immediately oopses.

It can also be reached concurrently when ntfs_fallocate() sets
ni->disable_delalloc = true while another thread enters ntfs_file_release()
(which does not hold inode_lock) and calls ni_allocate_da_blocks().

Kernel log (7.4.0-next-20261229, KASAN):
----------------------------------------

[  181.375600][ T9438] Oops: general protection fault, probably for non-canonical address 0xdffffc0000000000: 0000 [#1] SMP KASAN NOPTI
[  181.378332][ T9438] KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
[  181.379984][ T9438] CPU: 1 UID: 0 PID: 9438 Comm: test_bug2_remou Not tainted 7.4.0-next-20261229 #1 PREEMPT(full)
[  181.381922][ T9438] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[  181.383619][ T9438] RIP: 0010:run_len+0x23/0xd0
[  181.395140][ T9438] Call Trace:
[  181.395140][ T9438]  <TASK>
[  181.395140][ T9438]  attr_set_size_ex+0x14ff/0x3250
[  181.395140][ T9438]  ni_allocate_da_blocks_locked.part.0+0x25f/0x2d0
[  181.395140][ T9438]  ni_allocate_da_blocks+0xa5/0x110
[  181.395140][ T9438]  ntfs_file_release+0xfd/0x130
[  181.395140][ T9438]  __fput+0x3fe/0xb50
[  181.395140][ T9438]  fput_close_sync+0x10f/0x210
[  181.425210][ T9438]  filp_close_sync+0x76/0xa0
[  181.425210][ T9438]  __x64_sys_close+0x84/0x110
[  181.425210][ T9438]  do_syscall_64+0x112/0x740
[  181.425210][ T9438]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[  181.449119][ T9438]  </TASK>
[  181.462719][ T9438] Kernel panic - not syncing: Fatal exception

2. Missing ni_lock(ni) and unsynchronized ni->disable_delalloc in ntfs_fallocate()
==================================================================================

In fs/ntfs3/file.c:693-711, on the -ENOSPC fallback path under delalloc:

  if (err == -ENOSPC && sbi->options->delalloc) {
          down_write(&ni->file.run_lock);
          err = ni_allocate_da_blocks_locked(ni);
          up_write(&ni->file.run_lock);
          if (!err) {
                  ni->disable_delalloc = true;
                  err = attr_data_get_block(ni, vcn, cend - vcn,
                                            &lcn, &clen, &new, true,
                                            NULL, false);
                  ni->disable_delalloc = false;
          }
  }

ni_allocate_da_blocks() (fs/ntfs3/frecord.c:3299-3310) requires holding both
ni_lock(ni) and down_write(&ni->file.run_lock) before calling
ni_allocate_da_blocks_locked(), since the latter invokes
attr_data_get_block_locked() / attr_set_size_ex() to modify MFT records and
attribute lists. In ntfs_fallocate(), ni_lock(ni) is not held here, which
can race with paths that rely on ni_lock(ni) without inode_lock (such as
ntfs3_write_inode() or ntfs_file_release()). In addition, mutating the shared
ni->disable_delalloc field without locking can race with concurrent callers
and trigger issue #1 above.

Suggested fix direction
=======================

- In attr_set_size_ex(), ensure run_da points to &ni->file.run_da whenever
  use_da is true (regardless of sbi->options->delalloc / ni->disable_delalloc),
  and guard against NULL in run_len() or before calling it.
- In ntfs_fallocate(), call ni_allocate_da_blocks(ni) instead of taking only
  run_lock around ni_allocate_da_blocks_locked(ni), and consider passing
  disable_delalloc as a parameter rather than mutating a shared field on ni.

Best regards,
Yuyan Dang
