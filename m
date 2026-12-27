Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798413289;
	b=PJxxUNSrqMRYTUpsAoGHVAxBeUlr/Zr5fBP5+yfhm87nuX2DdVBQ6xFvBLB41T93+MiZ
	 mDaSKYZfzcsSs3lhLNnavJllZvdgLHCXqZHLJ7NMWtcg+cWJhUHJesj1mNHG31fmWDaAb
	 sCbS2x6QDeyRWNGPo1Dvf93fmdbqrepLlXQnI9g7G87bt/VNCNw8x+Im3BusAhJCNccnP
	 Aglv0i4eJG9twN1lSpzAJ7pl8FCP/Yw7F0GkNHziIy7duhVxxkcIGWVvTkGIPqcl6mrWw
	 VUWMuGQGxzDOQpYcdVFtaQlK1E0zP0pN5a/6/h0mimFY2ImKwt8LL/TlGMu7p6SYCwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798413289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XHGrAggTFXsuKrq1BD8KuYbh9yleFnUz5DrEFGUGDlI=;
	b=IoXPjGb+JEcwse/cPgOgtJp0bkw12WSdK1lQJaT3lYvHbzSSvKiwq9fnZCMDsz/M4rLd
	 nAWkDMSk6F5ganhkqABFmeuFfuh4CDQhgwjWwcFH3tTPsLkraqKxmcUKQ4O10kRyLyoro
	 jXM9esxvRwNAkbNWalXx6BjRwCScdT0+Xss80SlOND45nFa9dEXsYm8yPypuxgKg9AXYR
	 z8SnLcQaAVp6v5Eebl5mFly1kX34sEHvbnUQOzCoYPjiwfjw84XmqFi7BNPxYiy7BpLai
	 7+WxysTKdOjrYsf7UOICLaPPV/pFzAQqU0mVLFpIgnD2vJOrdApxKbhwgAEzgmOs6HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k6vC96Ri;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84509606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84509606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k6vC96Ri
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ffcf1681so6262463c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:14:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798413288; x=1799018088; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XHGrAggTFXsuKrq1BD8KuYbh9yleFnUz5DrEFGUGDlI=;
        b=k6vC96Rik77Mw0CcCGL64a0V/t6X4Y2R1TcjNmAmNyPnI6gXP+1NCAXkCwM5qq/N/y
         za4ETvVsgcO9Us5VmwlMQEhHZd43fkvYgj0s2tXVx3215KIMNfm3x+w8p1W4cXL8K/rE
         egDG0S/SamNFfyP4wJCyXVe3EUDG6JDxhot3G5FS4mYf3P2gPkC2Z7aP4ZIb7Sk9jRmY
         TsW58ylTLZIeW+Qt2q8+BmLVdAowRT+vZ+Rwi/TM0V10dvmpaX663ql3ouru1eJcSLg0
         lXvoPLDiR+j96kK4mDz0yEd2KHvqt2kjr+gNBM4ChHZ7DHRgBQ/ABORogWKoqRMEsjVb
         WIQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798413288; x=1799018088;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XHGrAggTFXsuKrq1BD8KuYbh9yleFnUz5DrEFGUGDlI=;
        b=y463J6FUMGNgCRUJMLnPUf/pt1S2Ck4ExbbqFNvrOFKffzAVtMRTVOnM90bz8XOS0H
         FWCXB7/Dlu7u7G17Li3APgZgLUrPcNeBsfoS6dKgviIfgnIFqTuiOWELqZlkMuDDfF6+
         2gqWOv5/zqjSTcr02NUCs5U1KJmgNam/YpC4i5JKPNMZhDyk5Hj2QiC2gO76+sTALzh8
         rXZ3mGFkSiShBvwcldDwn/1/t8Bjk85nROC0xSJ8yxW2KCuayufMSdNKV1daFqoE1zXQ
         I5qhLQtLWOXtL3lAud23Tbnzm7wqKmUDdoT7Zr+Mjlof8SPIDCFGX2Suy4tC4WBrcTU4
         41NQ==
X-Forwarded-Encrypted: i=1; AL+hErGoAm4rNWQF/H4HgikFIq3sfvsOn0eo67Ii21k/fgPfR0Zny7x5l/TENdbX/LrrJJX1u9W4PQXSZ0oUvac=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXGzHoJuR+g/H3pAwUv6hYv45a9ed3QWm7NKZUeG9sKRvWl8LR
	6+3oFhL0yRHEraROHHvM7AphyR+nR2lFKspwwkUEmDaPCJW28m55BnOV
X-Gm-Gg: AZFdTZekkvVEoSFkPsXSOi7X7yL8S+JpbEsLl9FYmy3gPQFpDGJkZgPmVKky9exW2py
	6bJKDI3k/Tefxb0yNxtOtnZepm5xXzOpNI9Ls/e5SEI1mmE4UX6mgh7AA+GgedCNKq7d+s8SdDB
	zugGqgRi6qxi3Oc2y24/MK4/tATqhjnk/WV3RZj6oU3wUZjGn1f+a9+G5YraW7EwUqQP1Wd1l/2
	6AH4hPoWpNFLamhQFtMyTi3NH4UebrXSPmzKR+DR+lQcV+onWZ/4ZE2c++0YLGtKtiyiQ1Vste/
	04TnJhkIAB3x+T9SoTyVFjaDSYC5nPtZj1rBxWSJos0SRpNm6od+K0PyQYT5jUFIyLLp5MQdGzr
	u3BBEvrcps/kfQ+eypRKGyT19bQk4X8avuMX8Qu6jZbJTjTEw1Xigbq0vcybPdpirBhs7XDI6s7
	U9uzfQb66WT8ldKVsHn3KDLK0mX2bFo6aUuXv4HHuTEPDbY+0v8Ev29lkCt22xmO3fhZeue6jH4
	XrizURkOcMyL5sN+hToG7xz7rOLjGXSr2pahAbLf/lMXzmCybyQDMe7kOMVp+mrH5xHi5h1qgT5
	Mu/sVtbPrNU4664vEaV0cv+FD2ZYKcx/7uCyDz6kGbMa0udtmmWMb2qffn3bS0pU4GMsxcxKSbz
	nl/tx62dRR4tx
X-Received: by 2002:a05:7022:29c:10b0:1b7:721e:ebd0 with SMTP id a92af1059eb24-1c9b8f0d56dmr16957503c88.16.1798413288306;
        Sun, 27 Dec 2026 15:14:48 -0800 (PST)
Received: from anon-laptop ([2401:4900:8903:521b:2e71:6672:3c24:e06a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm81526873c88.0.2026.12.27.15.14.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:14:47 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin12138@163.com>,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: ntfs: rename() deadlocks against stream write and ftruncate() on named streams
Date: Mon, 28 Dec 2026 04:44:42 +0530
Message-ID: <20261227231442.1957353-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi,

With streams_interface=windows, an unprivileged user with write access
to a file and its directory can leave tasks stuck in D state on fs/ntfs.

A named stream operation holds the stream inode's i_rwsem and then takes
the base inode's i_rwsem. rename() between a file and its own stream
takes both through lock_two_nondirectories(), which orders them by
address, so it can take them the other way round.

Two paths reach it. Stream write (ioctl here):

  down_write_nested
  ntfs_stream_update_base_time+0x2a/0xf0
  ntfs_inode_attr_pwrite.cold
  ntfs_ioctl_stream

and ftruncate() on the stream:

  down_write_nested
  ntfs_stream_setattr+0x4d9/0x730
  notify_change
  do_truncate
  do_ftruncate

The other side in both cases:

  down_write_nested
  lock_two_nondirectories+0xcd/0x1c0
  vfs_rename
  filename_renameat2

To reproduce, run these two loops in parallel on one file, for a few
files at once:

  A: ioctl(fd_of_f, NTFS_IOC_STREAM_WRITE, name "s")
     or ftruncate(fd_of_"f:s", n)
  B: rename("f:s", "f")

On v7.4 the write variant hung in
6 of 6 runs and the ftruncate variant in 5 of 6, with the tasks still in
D state after SIGKILL. On ntfs-next (2e776dbff0f6) the write variant
hung in 1 of 6, I assume because of where the two inodes land.

Dropping the base inode lock from ntfs_stream_update_base_time() stops
the write variant (0 of 6 on v7.4), but the ftruncate variant still
hangs, because ntfs_stream_setattr() needs that lock for
notify_change(). So I have not sent a patch: the lock order between a
stream and its base looks like your call. I can test anything you
propose, and send the reproducer if useful.

Thanks,
Wahid
