Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798821824;
	b=QkQQLi9wmCsVgI9xOqvoY0tOYgPWqizs+IWw09OhOLJpn4Ebr2vpfVpE8oXGE/JrTP7R
	 EypnrvgO0KmJrR7VRWXiAsoCtv3jDWQ+MxZoCo04efANwChOy76frr/SKeWUD9gDMbqIh
	 yGEwkA4wTJU1GMhugBtWbEudNWmV6IQQT1JBusLf7u1PF1/nx0thv0Q9TNzVFX71Iw/vb
	 UIiCq8YHfPuD7SOgbHDd2zNm40TlyeqJ1lufc2TE0ze3Bwu/0hUyNi5fESCvGgSacXxot
	 AtgIMh//7HwCUbePXnSiOofCWSxBRL4gRs41UMSbBquIcn6wfaNFL1ezHZt+hF3E+MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O8lacNLk2V46a6keQvyOV930R8LILO1HzR3ywGD3UwM=;
	b=gXC/eendDSmpJBo/MMPx2O4iHLveCqFQC5GV21C2STpeUyAy9JnyK+Av7jIABY1QyuuG
	 shId+Ag2kvUfH7ooi6fCyh76GFfc9JjHgy3Z8iq8hLDkeZb8Bqud4610v7lf5Ha1Sb1CL
	 gI702Q7dovMziVWrwkm8PhKMnDNPIwfv4WzEDwfQCScmIIgR8U7kb6ndQ64x2bT5RG+v4
	 S6meoiTMHDr6rmBY9CM+mQBYC0GV7hthjsNH/UbVucxpWwjPA6kuVc1hCRMPkJr3Ow3hO
	 VSsoWdqs0T2mEtACnfNaCPw9zvnVvT1g5SQgjoIyjUEGhHKnsePx8BlBowx9JaBJOfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OCqBP0Uu;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 783E1606A68B
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 16:43:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 783E1606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OCqBP0Uu
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f1507310a7so4044831f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 08:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798821823; x=1799426623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8lacNLk2V46a6keQvyOV930R8LILO1HzR3ywGD3UwM=;
        b=OCqBP0UuMyEJPgf851pO/TMX9MqpGodT6LDXhH5Qp18Bf93juVZNo5rJ1pPu2/Qeyu
         fhJYq8+kl8BqVGlmgInqBrhMmsI8YeKAQgRH1N5WBk2obKYvryat23fX4yT+b/oxSpHx
         NUzQ4hgy9oZIp/eglJM0WpKCGOfJO9cd/UEuGSe8fXScLSoNfwUXtUtMcy2DElsm+E1O
         G6SKEGAgJge+oY6Ux77wDVYvqnSX5YpT/hG9lBXwFjVv8R4slNVrSkIGQ8dHUaGSThT9
         GJhosbuXzAWJ6gDp6yrPS3LY/xqV7wA/5qYQXmrQ5wBugfNCm4uvyaEHe88CDu/QK7Be
         bH+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798821823; x=1799426623;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O8lacNLk2V46a6keQvyOV930R8LILO1HzR3ywGD3UwM=;
        b=KGgGpt71xyzepj/j92HEGcXaNFy9B9oPQEj48Z4FUJ4928W+o9A2WuctxC6wGzWyo5
         FnS2JqP0SGLcsWxlGdatJGM9xRFuYaNnQX4661hNLo+tmjE3rAXZX531YYaDSJl0eI5j
         abxU9i1RVFQQEt+vUttfI0oMgZABPBJ0OgfNDvHP/c8F0RwxID1VdBPp7g6Ch3kLv4xw
         segJ8W8B1BogMWsTOQjMsRnuqSWkPF5BVCOfjJbOm11+4MOR4Fl2QXtbo0M5ugay6Xay
         tgtBXRZh62MkbbHsDswg/Y8/tf0OLQY9sagWCaPTc6R9EARZ9f+5ePvgMFWWSH8vLtBN
         STpw==
X-Forwarded-Encrypted: i=1; AL+hErGmhwXQ42TYFk88NZshgcdY7bEmAgeDv9RIiSmRYZ3dWkD3VZ5MV2PsP8Jbuf6ioumtI1Dwt8aaR/Pt6m0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGxrArs1zHWiuhrD8c18QzZviF7OAL8+RE2DOKY2bZA14Ufc7O
	mlGiqb3WkniW/OmAa4SeBD/vwFvBF2G+ef9HLthXqKETbdUTV7OLqnKD
X-Gm-Gg: AZFdTZeSJub1ul1zHoIl9LJSQP11wYdyP7MShl1QKZ7cDrK19CQcCXi3YdnAz/hC8Cu
	BqfNIyvitvRn7rZwHgTemRUb8bZHOpzynzQak6TNLNq6NHZYINm9UZnnKjFofjWBZ/QBlaPDbI1
	6Gg/N9NhAI3HTmK9AA1j2QmgfNPi1C3v4Hddf3S0TDzxtFRlyCQy8hmrbzFXhCvhGj5/COxi134
	SB9hr9SnIpYsSc/ZSVs70+ENfVINyECRTsLi8YG+Z1E2HL/XcgqY0DSbBK+SrZIlfhiwruqI7aG
	GyXHYLKStFB1bQeCWn/6m3FU2Gs460IJJRIiaThtk2LhdWkeo+CRMUz0/0jbEIt0Mj9fcW7+JVj
	XkCEXFAcrXpT5/qqxSXVzuWRBuBmdXv9cG1jNEBr9h61SkP3bv3DZGMaYdcECEXVeK9P76JSdVH
	nufG78BPixaB/7DmsZFJ9cZl+nAk5qhHNTJkwjOsp6f0BFMMZBwQJPixZeGjcN1o1iZsh2WqjE/
	lZBprh90rCkEd1muL3nSeKzSGrKObDeS2SlNBZVo1r1K+fXqNG3uu5txFCDuEK7el8AH1TYoR6H
	0uV+XhZTAhfgcPV6daKACaqYwDLQxdRe1oPIJsj51JPswPGpoH+rK8atVVCnFo0=
X-Received: by 2002:a5d:5c03:0:b0:4f1:43f3:7956 with SMTP id ffacd0b85a97d-4f143f379f5mr44992379f8f.16.1798821822799;
        Fri, 01 Jan 2027 08:43:42 -0800 (PST)
Received: from LENOVO.localdomain ([185.81.140.122])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm80906173f8f.23.2027.01.01.08.43.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:43:42 -0800 (PST)
From: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
To: Hengyu Liang <hengyul@cs.unc.edu>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix data loss when zeroing post-EOF data of a compressed file
Date: Fri,  1 Jan 2027 18:43:39 +0200
Message-ID: <20270101164339.472348-1-karimjobeily@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261117023917.1583819-1-hengyul@cs.unc.edu>
References: <20261117023917.1583819-1-hengyul@cs.unc.edu>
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

Hi Hengyu, Jaegeuk, Chao,

I ran into the same corruption independently and found this patch when I
went to report it. Three things that may help it along:

1. It is now in mainline with default mount options. fda0c0dcefc2 ("f2fs:
   do f2fs_zero_post_eof_page for all the time") came in with the
   f2fs-for-7.5-rc1 pull (merge 29cdc8230e13), so on f69035c81d74 a
   compressed file loses data on extension without fsync_mode=strict:

     mkfs.f2fs -q -f -O extra_attr,compression /dev/vdb
     mount -o compress_extension=txt /dev/vdb /mnt
     yes | head -c 16000 > /mnt/a.txt
     umount /mnt; mount -o compress_extension=txt /dev/vdb /mnt
     md5sum < /mnt/a.txt; echo end >> /mnt/a.txt
     head -c 16000 /mnt/a.txt | md5sum          # differs

   5eced87b7d19 itself is in v7.3 and v7.4 and was also picked up by
   6.6.y, 6.12.y and 6.18.y (6882d458d2e4, 32c7f11a2426, 91ec55ddc097),
   where fsync_mode=strict is still needed to hit it.

2. The damage is not always zeros. fill_zero() reads the block the slot
   points to. When the old EOF is in the last block of a cluster and that
   slot holds one of the cluster's compressed blocks (easy to get with
   lz4), the page is filled with those raw compressed bytes and written
   back as file data. When the slot is NULL_ADDR it is zeros, as in your
   report. fsck.f2fs finds nothing wrong in either case.

3. The patch no longer applies to mainline, but only because of context:
   "index" is now "bidx" in do_zero_post_eof_page(). With that renamed it
   builds without warnings. (I also wrote sbi->log_blocksize instead of
   PAGE_SHIFT for the cluster start; same value on my 4k setup, your
   call which is right.)

Tested the rebased patch on f69035c81d74 (User Mode Linux, x86-64, 4k
blocks, lz4 and zstd):

 - 37 scripted sequences that extend a compressed file by write,
   O_DIRECT write, truncate and fallocate, with cached and uncached
   tails, each followed by a full compare: 19 fail before, 0 fail
   after, the same with lz4 and with zstd.
 - a randomized single-file exerciser that compares every read with an
   in-memory model (buffered, direct and mmap I/O, truncate, fallocate
   modes, remounts): 75 runs of 2500 operations, lz4 and zstd, no
   mismatch. One of 40 runs fails without the patch.

Not tested: real hardware, xfstests, the stable trees.

Tested-by: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>

For transparency: I used an AI coding assistant (Claude) to write the
test programs and to analyse the failures. The results above are from
runs made with it on my machine, and I can share the test programs.

#regzbot ^introduced: 5eced87b7d19

Thanks,
Karim
