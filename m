Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798323161;
	b=dmsmETwfSx3ugUA9ryDQLqs4no7FQ8tC3ZVF8A8KID/QN3LzjWgYyTdrWciZxYasG2+d
	 hzb4mFJ0fc+JjlFjGAKDrOPotzgcGBuSjiSlfryMJ2SXqo4zD1seDQfZgBJ0WJcl4+5o2
	 VZ7ueTgPKh2UTKmZGqfi5BJIdGHFzcHPHxLz1KYldZuInAFyOhT7KQE7ptlDxjVxOA4LT
	 xxXBCtWOFMo+ObtvBWFWB3SX+kG47MyWW9vNG2nngdnlnoY3W3MxoYMHYvGNEUZbePbnU
	 s57USlLt9PmOzoVh1jZgPEZDYimc+3OiakA/H7eOHDwCw4iopIZwXuY8IVELmdR1MSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798323161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=j8vt3Y3M+TfZfYLfug8XxcOPfjY+3Sqr2HhDE/u9EBY=;
	b=AzcitZfxXPLSBuwiqZJyKxQt2TXwzTcq08uOPk/CLVIpAiQLZOX0rRGVniysL4+8aBKt
	 pWVaomvPhkpCFv6vnxWgRd5gtlwnxaNTF9vovF3JfXnzgg4ZfaTuHMrLHL6jNmoZRrjO2
	 KnEoKVZ2K7jOZV0OwZTfOSVfcRXoHAPk8XIj7BcKEIGfg06D2/uS4RGr3Uu6W7o2hywEJ
	 hw1PcVZ6gPjgTigq/TAINqJyw6DJ9WE4VtvJTV8YWq29oUX4JJ7WVCHcXZ4m0lc5FbXiF
	 vHjJlxLn9n8Y4Dmr8WfI4oYKZ/k3xtHlKdG8FvR4ZM1nfIIh4q9WJVH9zougtaK8KKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYHeUj5p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D04606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 22:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4D04606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYHeUj5p
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-866d2f23036so926764a34.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 14:12:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798323160; cv=none;
        d=google.com; s=arc-20260327;
        b=UzUWEcFugevKNr6t+8D2XONPJL+PcYv/crSsb7kGTQdcOX9QUNZiETkKWlzhI/UuVz
         hmppUBf/wG2flr40mk4zzRiEyqEZf2r7GC2Lulxk/cfkgUQO75BjN0HrmSpJEuFff8L6
         O6Eq2dOgJQbfoxMNcKe/pqhU0H3rKfY5XjnFJoTY1M4u8pTL7mHxb1sTEWAyBWB7j2Ez
         u9wDJoD5Xg1xqKUDSqGyXT8yDxBsRJbncoKqV920S+wAe0bD9Cs13DEK0hL7KcX1ciMN
         64XmDjL1N0kF53guRBm258h9cMNgQZtUKB0hZabSi87+6sfdwQFAmQbV4UpZSe10I/e8
         DoJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=j8vt3Y3M+TfZfYLfug8XxcOPfjY+3Sqr2HhDE/u9EBY=;
        fh=EAB8XtbzEjcT9yG+rlZAlyMJVQo4epvdYysjPgLSnOc=;
        b=E7dkS1s73G5Gry+0oP1VA9e7XkMZ8ka5PLtHdFX5lXJbbKwofZLcQ8v7cs7c1TZSZX
         0OW+lRBQfqGhxh1muxSYdcYfJ0ULoudsc0pCrAX8Btx1UyDIUoS0J6Qe4HGI5dEvNS1+
         G/WZRXXtNAXdXlXXD7dIj9XXgXLCIzIhDRpY3qfA3/4oIQ7figoofWAsHAhKMAOzB/MN
         pHURcq8V0d8VgDVCiHzL8FVl102WIaXEzMtw47mSCdC2nr/9hDUtepid/UwrztuBN5hh
         S1l7xo+VErBjjQJr8r57St6UCT1lgUSD/2txzR9wo/QWbKj6138NrQ5L8FsuUKnMvI91
         gyTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798323160; x=1798927960; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j8vt3Y3M+TfZfYLfug8XxcOPfjY+3Sqr2HhDE/u9EBY=;
        b=lYHeUj5p01VeMYKzXgkFRE36BT9zH41fCjP7pgMJ5oKFzq4/dHPxJCok+ci6j8nYmM
         22gCP7p1c9AF5rMXFrS1vMJmL+1+KlkmvmwUoeCXoifCsH1umJrt6IwbsPctSR76W0yN
         FRXoYY2AT5Ieu+BABYTqcL6UmfwAUuxhgi6b+bSLcCukcY6H7H6avKdBJat2ZC0tAlpn
         Wf3a7SZsTyCxjemG6dtTbo4EYNc8rUtA/Sqw3ByAxbHEf2GD+JDo29eYwPj6qJQhkfhJ
         kEwDXooFi3sGxkGJ4kwuLOaZmtsVF7/2EFDTWew6rTY9wsgtUnqTTLpdejxzirE/lAts
         FC2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798323160; x=1798927960;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j8vt3Y3M+TfZfYLfug8XxcOPfjY+3Sqr2HhDE/u9EBY=;
        b=FoT+D2VU0hBwa0EhgtzoFWLcZbpuCglbtLCqCcq5txGVfe65n3pfVnR9/o+ZwWKOSR
         vJtu1QQm2HAR2SmDaxXTWGLP6c8LfLR8LALeQM+qTRDQzmIHV98xah9rodS6JaZKH4Br
         Qu1chVvPjbIVE1Qs3s8sycTUhAjOIoBsrPahThCfETRhqtzxPdy07b9fxp0oIoRGSLR1
         cm9MRETsD9DOrxvVpGQOE2AHZ8J+6GFOPp58SveqkefQU4d+h0rTs9cgrfj78Ulyf0iu
         tnK9zx7Ezy9ZmueWdumx93MJOZ+WhwbjxFdlbMvkhVN9buZcY3K9m9fp5LOEfiH5PXR3
         JH3g==
X-Forwarded-Encrypted: i=1; AL+hErHLTYUQdvNH7tyPT5HDz17dSDkInHU4e/z4ZUct47VikL9tpFdLrsFMUBdPSR6UnCzNabh3SjRm5MIqPhU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHN7BymjuXyzkmNx3oR0dnxsaCuypn9HgYBWnl0NCLdOA3vbBe6
	U+QMlHoGJ5JnLNCp89neukRQbvdRDccI3opmufZa1Jfm8kpZYPipwGNjrANzqR4XEHNs7OBxUN/
	GcYsWhdqY+tqZYY6waD3rHBJB/jG/ncY=
X-Gm-Gg: AZFdTZdyPWE46VYRnsflmSAlAA3s1mMGffG+kXE9jzZSzZmZ2k189HA2hV6n5dZJjSJ
	InWSv4XvjLwhHWtbKvBSg0PHIHh6b7rwbFM3/k29MO9WRqEmuRxq7O9kWzHnDUHn4jFvjoqIYsB
	dQA8PnGsw4nE+JRiSuxheOoBaxkg8ptjVd3v3QVNae03RrCz7ESmNvNBf0fdqhBiQKQTOiUOx3/
	WQcCdj/tiYYxZX64c0Ovi9zGHh7QpaRdYoQ3CArD2xhhCX5wfHK1hPlUpv0Q7vD2Li7pPI5SC6B
	xFk5JRJccvI+QRxTQrNqTdNuddIT2Q2auxDuV3XLoLYkCDupspAiTh9E8+PFcutEZPGQs35Zo+A
	uN4BrmHwxVoMMIQV9CwYWrvI5vAxIzDLg00O68+Gfj/M/uIwrLTZXCSKPI7252TERD39KQ8ZaT+
	bxA4mesmuV+52cPLBYuzbMWhVHpgCQn6Y9Y1LBc90JG9c+6DydICbIY6dnERRGjRz3GueS+YkU7
	dlacLC4IVSG
X-Received: by 2002:a05:6830:680c:b0:85b:895:a015 with SMTP id
 46e09a7af769-8667b123eadmr12341889a34.4.1798323159692; Sat, 26 Dec 2026
 14:12:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: malcolm macdonald <malcmacd@gmail.com>
Date: Sun, 27 Dec 2026 09:12:03 +1100
X-Gm-Features: Aa3M54p2ylhATKrGWMt9cNr_bcGoL35SZEPIGAMRlQfTbRn_buTetp3dd8KfBtg
Message-ID: <CACmSc3idUVm1rm-EAoNO6PzWz0ugpX2F9MxeNiSHGBH9_ixnmA@mail.gmail.com>
Subject: Re: [PATCH] ext4: bound online discard scan and keep WAS_TRIMMED in FITRIM
To: maxing.lan@bytedance.com
Cc: tytso@mit.edu, jack@suse.cz, yi.zhang@huawei.com, 
	libaokun@linux.alibaba.com, ojaswin@linux.ibm.com, ritesh.list@gmail.com, 
	yebin10@huawei.com, linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This is a reply to the patch at
https://lore.kernel.org/all/20261222113355.1448910-1-maxing.lan@bytedance.com/
(Gmail's web client can't put it into the thread, sorry.)

On Tue, Dec 22, 2026 at 11:33:55AM +0800, Xing Ma wrote:
> Because ext4_discard_work() shares this helper, online discard scans
> past the freed extent into adjacent trailing free space, amplifying
> discard I/O and temporarily marking unrelated free clusters used while
> discard runs.

I hit this on real hardware, and your patch fixes it there. Thank you!

The machine is an iPad mini 1 (32-bit ARM) running v6.12 with
out-of-tree device support; its ext4 is unmodified. The root is ext4
with -o discard on raw NAND, and the block driver counts the blocks it
is told to discard. Deleting 26,655 files (4.5 GiB) at once made ext4
discard 850 GiB in total, on a 6 GiB filesystem.

To compare, I write 500 files of 16 KiB, delete every other one, and
then the rest. That last step frees 1000 blocks of 4 KiB. Blocks
discarded for it, in three runs each:

  v6.12              159040    313488   1650992
  v6.12 + patch        1000      1000      1000

I also tested the same tree on x86-64 in KVM, with lockdep and KASAN.
There ext4 is on a loop device on tmpfs, so a discard that hits live
data reads back as zeroes:

 - The same kind of test with 4 KiB blocks, 1 KiB blocks and 64 KiB
   clusters (bigalloc): without the patch ext4 discards 991, 244 and
   268 times what was freed, with it 1.00 times in all three.
 - Four threads creating, truncating, hole-punching and deleting files
   while discards run, 3 x 90 s: all contents are correct, also after a
   remount, e2fsck is clean, and lockdep and KASAN report nothing.
 - FITRIM: a second run has nothing left to trim, and a free extent
   that straddles two calls, with less than minlen on either side, is
   still trimmed in full.

The obvious one-line fix, max + 1 instead of last + 1 in
ext4_try_to_trim_range(), also bounds online discard, but then FITRIM
misses that straddling extent. So the separate limit is needed.

The patch applied to v6.12 with offsets only. I haven't tested it on
current mainline. I saw no difference in run time, but my tests are too
small to show one.

I used an AI coding assistant (Anthropic's Claude, run through Hermes
Agent): it traced the bug, found this patch, wrote and ran the tests
and drafted this mail.

Tested-by: Malcolm Macdonald <malcmacd@gmail.com> # v6.12, arm and
x86-64This is a reply to the patch at
https://lore.kernel.org/all/20261222113355.1448910-1-maxing.lan@bytedance.com/
(Gmail's web client can't put it into the thread, sorry.)

On Tue, Dec 22, 2026 at 11:33:55AM +0800, Xing Ma wrote:
> Because ext4_discard_work() shares this helper, online discard scans
> past the freed extent into adjacent trailing free space, amplifying
> discard I/O and temporarily marking unrelated free clusters used while
> discard runs.

I hit this on real hardware, and your patch fixes it there. Thank you!

The machine is an iPad mini 1 (32-bit ARM) running v6.12 with
out-of-tree device support; its ext4 is unmodified. The root is ext4
with -o discard on raw NAND, and the block driver counts the blocks it
is told to discard. Deleting 26,655 files (4.5 GiB) at once made ext4
discard 850 GiB in total, on a 6 GiB filesystem.

To compare, I write 500 files of 16 KiB, delete every other one, and
then the rest. That last step frees 1000 blocks of 4 KiB. Blocks
discarded for it, in three runs each:

  v6.12              159040    313488   1650992
  v6.12 + patch        1000      1000      1000

I also tested the same tree on x86-64 in KVM, with lockdep and KASAN.
There ext4 is on a loop device on tmpfs, so a discard that hits live
data reads back as zeroes:

 - The same kind of test with 4 KiB blocks, 1 KiB blocks and 64 KiB
   clusters (bigalloc): without the patch ext4 discards 991, 244 and
   268 times what was freed, with it 1.00 times in all three.
 - Four threads creating, truncating, hole-punching and deleting files
   while discards run, 3 x 90 s: all contents are correct, also after a
   remount, e2fsck is clean, and lockdep and KASAN report nothing.
 - FITRIM: a second run has nothing left to trim, and a free extent
   that straddles two calls, with less than minlen on either side, is
   still trimmed in full.

The obvious one-line fix, max + 1 instead of last + 1 in
ext4_try_to_trim_range(), also bounds online discard, but then FITRIM
misses that straddling extent. So the separate limit is needed.

The patch applied to v6.12 with offsets only. I haven't tested it on
current mainline. I saw no difference in run time, but my tests are too
small to show one.

I used an AI coding assistant (Anthropic's Claude, run through Hermes
Agent): it traced the bug, found this patch, wrote and ran the tests
and drafted this mail.

Tested-by: Malcolm Macdonald <malcmacd@gmail.com> # v6.12, arm and
x86-64This is a reply to the patch at
https://lore.kernel.org/all/20261222113355.1448910-1-maxing.lan@bytedance.com/
(Gmail's web client can't put it into the thread, sorry.)

On Tue, Dec 22, 2026 at 11:33:55AM +0800, Xing Ma wrote:
> Because ext4_discard_work() shares this helper, online discard scans
> past the freed extent into adjacent trailing free space, amplifying
> discard I/O and temporarily marking unrelated free clusters used while
> discard runs.

I hit this on real hardware, and your patch fixes it there. Thank you!

The machine is an iPad mini 1 (32-bit ARM) running v6.12 with
out-of-tree device support; its ext4 is unmodified. The root is ext4
with -o discard on raw NAND, and the block driver counts the blocks it
is told to discard. Deleting 26,655 files (4.5 GiB) at once made ext4
discard 850 GiB in total, on a 6 GiB filesystem.

To compare, I write 500 files of 16 KiB, delete every other one, and
then the rest. That last step frees 1000 blocks of 4 KiB. Blocks
discarded for it, in three runs each:

  v6.12              159040    313488   1650992
  v6.12 + patch        1000      1000      1000

I also tested the same tree on x86-64 in KVM, with lockdep and KASAN.
There ext4 is on a loop device on tmpfs, so a discard that hits live
data reads back as zeroes:

 - The same kind of test with 4 KiB blocks, 1 KiB blocks and 64 KiB
   clusters (bigalloc): without the patch ext4 discards 991, 244 and
   268 times what was freed, with it 1.00 times in all three.
 - Four threads creating, truncating, hole-punching and deleting files
   while discards run, 3 x 90 s: all contents are correct, also after a
   remount, e2fsck is clean, and lockdep and KASAN report nothing.
 - FITRIM: a second run has nothing left to trim, and a free extent
   that straddles two calls, with less than minlen on either side, is
   still trimmed in full.

The obvious one-line fix, max + 1 instead of last + 1 in
ext4_try_to_trim_range(), also bounds online discard, but then FITRIM
misses that straddling extent. So the separate limit is needed.

The patch applied to v6.12 with offsets only. I haven't tested it on
current mainline. I saw no difference in run time, but my tests are too
small to show one.

I used an AI coding assistant (Anthropic's Claude, run through Hermes
Agent): it traced the bug, found this patch, wrote and ran the tests
and drafted this mail.

Tested-by: Malcolm Macdonald <malcmacd@gmail.com> # v6.12, arm and
x86-64This is a reply to the patch at
https://lore.kernel.org/all/20261222113355.1448910-1-maxing.lan@bytedance.com/
(Gmail's web client can't put it into the thread, sorry.)

On Tue, Dec 22, 2026 at 11:33:55AM +0800, Xing Ma wrote:
> Because ext4_discard_work() shares this helper, online discard scans
> past the freed extent into adjacent trailing free space, amplifying
> discard I/O and temporarily marking unrelated free clusters used while
> discard runs.

I hit this on real hardware, and your patch fixes it there. Thank you!

The machine is an iPad mini 1 (32-bit ARM) running v6.12 with
out-of-tree device support; its ext4 is unmodified. The root is ext4
with -o discard on raw NAND, and the block driver counts the blocks it
is told to discard. Deleting 26,655 files (4.5 GiB) at once made ext4
discard 850 GiB in total, on a 6 GiB filesystem.

To compare, I write 500 files of 16 KiB, delete every other one, and
then the rest. That last step frees 1000 blocks of 4 KiB. Blocks
discarded for it, in three runs each:

  v6.12              159040    313488   1650992
  v6.12 + patch        1000      1000      1000

I also tested the same tree on x86-64 in KVM, with lockdep and KASAN.
There ext4 is on a loop device on tmpfs, so a discard that hits live
data reads back as zeroes:

 - The same kind of test with 4 KiB blocks, 1 KiB blocks and 64 KiB
   clusters (bigalloc): without the patch ext4 discards 991, 244 and
   268 times what was freed, with it 1.00 times in all three.
 - Four threads creating, truncating, hole-punching and deleting files
   while discards run, 3 x 90 s: all contents are correct, also after a
   remount, e2fsck is clean, and lockdep and KASAN report nothing.
 - FITRIM: a second run has nothing left to trim, and a free extent
   that straddles two calls, with less than minlen on either side, is
   still trimmed in full.

The obvious one-line fix, max + 1 instead of last + 1 in
ext4_try_to_trim_range(), also bounds online discard, but then FITRIM
misses that straddling extent. So the separate limit is needed.

The patch applied to v6.12 with offsets only. I haven't tested it on
current mainline. I saw no difference in run time, but my tests are too
small to show one.

I used an AI coding assistant (Anthropic's Claude, run through Hermes
Agent): it traced the bug, found this patch, wrote and ran the tests
and drafted this mail.

Tested-by: Malcolm Macdonald <malcmacd@gmail.com> # v6.12, arm and x86-64
