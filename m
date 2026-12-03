Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796275496;
	b=i8w3o6984YDrB3VFhvQjv+nCdHLf0q+dDiIAKel9jHl6SprclZQ5NIWONIaRZgiIKaga
	 IgKt8SUgH9ysMndBVDKrs45Ikn0HU6BnUI0jlxFR4d+JnSBGX1XhwllcjjKj1PS6LRlyq
	 KC57NeY7CWY/isjWfAL7AJpSvvhRh8jyNdV17k1spFoT+UtcjTF072rEoAtWw0AL9kDMM
	 ra1HJw+oxMAJAeODRys3EBKldYG/m+TRZQBcLwg+IUtnWnmP84ksCWtqHibfKrj4j4/pa
	 rIqZgFzfDrmlns23frIuvDwUFFjQLRZCeG90i8rEEA6/c26h/bhTd+nOmOSZryvpDSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1ZMrKUT07XBMlO5yBHCsJx5Sfj8KaYSyJWLzhIs2m/U=;
	b=22vvQbIrM82w75At4NwUePgDkFCUUfZcxbhEER/uRSLNnCaZW6bXH4a6+NMUdkEPXW5o
	 R8oDQP37xtEFH9PR1+9QRlcxd+SKt4xy0jJj/yxJYepkUfEh7w1Jz9qqpQOgGR6VAobu8
	 NM2JwBNTO8jdJKE/+afGsHEW/B3jytAd2xbPvYiquB4TX+d16P4HNhHPYGSInG3edKXjE
	 wwoTmJ1A73LwL9JUjlx8so8GTtkv/dtBNF+pgotUZWE8GUmFhCnyQ7XhRfqMdbn4wl4ue
	 uYSi+8NeujWWABdoQWPCAvGgpn4HOiYif6LhtxxLGXYbgzbC8f0YvVV4YxZxqx3uYgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5Ybjbtk;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87FF2606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 05:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87FF2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5Ybjbtk
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b40d23e1adso9035948a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 21:24:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796275496; x=1796880296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1ZMrKUT07XBMlO5yBHCsJx5Sfj8KaYSyJWLzhIs2m/U=;
        b=t5Ybjbtk4Tg9Qo9mEhyN3u4Xz8qlPlIkm5Eh/xxQtsSUWSJRFD0dycC0LSa/breF3d
         LlwfXpfjmBhAyjF1NtCR3+ejg3fHvhSykAQBJnkh18yv4f+oeXdjkHy6mpAs4XmCIHS3
         2vc3xXYPFk90kyewohU93IN5nAYm+9LkWKnzINDctcrCrBwjrn7koai3PD5dqe195Rd1
         cX6+VjMy5tTxMFg/AP6yUzNxWfdaST+i+mCQKXjy/jJPzi2kcDISIlarpnKE5s3CkVIF
         ERukFERQybexZvFUuJEEs6gF/mWvGzURE7LHIYsI3l3YPu2cT2ivQR3e6phFEq08ls2C
         G8AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796275496; x=1796880296;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1ZMrKUT07XBMlO5yBHCsJx5Sfj8KaYSyJWLzhIs2m/U=;
        b=oTurZaN8QGj07dHyqJ74/jHxcBAfuANowvARqxv7mdnNtNM1kHc5oZEFafzvEPQPOj
         E93LvSCTh0m6bTLS7bG5sumMQW16idzh2ZCoX/1pnSb1oQg17k0XL+Brrj0XqS/3SMVb
         vxRnInryw3yhJcYD3bwgMSSo17c2Nx9zdSuR9CLR/Kj1NMtbpoyFTMYYFEZLgY7yA/cj
         rDYcUlUKp78Ow7zVsoCs3N/lxnD75cqKCJD//y7p5DHcjtXTWlyzMS7AGhT8k1WalElL
         Boylp1j94WVleSst24r1ZXxRSbxdFZ5IqpkCq6T6NJWV/bKF1oUinMmWGJCLLTCsRmBh
         /6EA==
X-Forwarded-Encrypted: i=1; AL+hErEJAPJSjIuQZEh4me/Lf27pcxU+x2joWiAAZE59rEXDh+uM1bODoOieguy3HAYmLX8S9G6ARRarkIi58f4=@vger.kernel.org
X-Gm-Message-State: APuU4Z82ZrW818ihX7foMrT5eW9r4ANQ+0qa+FZoHCYQsysB5f0lIUYD
	suLcbM71aaghMEWikk62t1ean3Wuh1+WGmxt31tjNUTnDWSN7B64hrea
X-Gm-Gg: AZFdTZeDrPL7H5YzIVKj/+NGEbYYh55rDXqnO8rzjAeyLUHSKK56D74x5MG1gxiYxUa
	w+goeenR4DnGSU1BZJj/gCudKv0XfcmW02Gv3fAi3Ut8pfV3j1jTy33CHAxGmMdnCLuVbgDlU7P
	SCAgd7tNxmsX/UP6IYwKM733kQUeA8LkIpRo2sm5udmC/edEGsYYIq2BRMc3TLznLEOD0c+NRO+
	zJsqYCvk5aTIi98RE+zRg0ygfmTNITZfcXybUSmHufnSIkUF0TQukOArwpiyzR0RL+YjJXw8BFa
	58y8hzKT3W300VP67KN/dzuo1DU65cR/5ufCML1v2W3XG8gf7M6fDCCdgGUZ633GLakETsekKKY
	UGlYxoHiQkUrGlno53ckvUrGHhpToB6Nsf0yTnEYIFQtN02x3xj3/nOE2X80bnMHNN7y4tiQoeD
	68uuq1fGKKFc9oHkceCcGlYISGFuepiEKFmDIfiBNne7N9XkVpYRW54ITn9DGnmufqpvxUOmzOl
	pb3cb1FtXgl8tvWxS+GY/Kd2+FC5dGhqBBJSL8IKyCEMfzfiuJmwXHZi9OlhFlvyigdifsiqZp2
	POoOk/lKJtm2nEti0waoK+HCZg==
X-Received: by 2002:a17:90b:5287:b0:3b4:d22:8601 with SMTP id 98e67ed59e1d1-3b41c8fa9c8mr40935872a91.23.1796275495711;
        Wed, 02 Dec 2026 21:24:55 -0800 (PST)
Received: from localhost.localdomain ([2404:c140:2100:6::1b:9648])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm2376754a91.12.2026.12.02.21.24.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 21:24:55 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: "Theodore Ts'o" <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>
Cc: Ding Feng <dingf3ng@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ext4: apply RLIMIT_FSIZE to FALLOC_FL_INSERT_RANGE
Date: Thu,  3 Dec 2026 13:24:48 +0800
Message-ID: <20261203052448.53714-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.55.0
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

ext4_insert_range() grows i_size by len but checks the new size only
against s_maxbytes, so an insert can take a file past the caller's
RLIMIT_FSIZE. On the same file, ftruncate() and an extending fallocate()
fail with EFBIG and SIGXFSZ, and XFS refuses the insert.

With a 4096-byte file and RLIMIT_FSIZE 4096, on v7.4-rc5 (x86_64, QEMU):

  ext4  FALLOC_FL_INSERT_RANGE(0, 4096)  ->  0, size 8192
  xfs   FALLOC_FL_INSERT_RANGE(0, 4096)  ->  EFBIG, size 4096

The same gap in the SMB client was fixed as CVE-2026-98127 ("smb/client:
validate new EOF for insert range").

Check the new size with inode_newsize_ok(), which sends SIGXFSZ and
returns -EFBIG when it exceeds RLIMIT_FSIZE.

Fixes: 331573febb6a ("ext4: Add support FALLOC_FL_INSERT_RANGE for fallocate")
Cc: stable@vger.kernel.org
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
Reproducer, run as ./insert_range /mnt/ext4/file. With this patch ext4
gives EFBIG and keeps the size at 4096, like XFS; an insert with no
limit still succeeds.

	/* A 4096-byte file under RLIMIT_FSIZE 4096: FALLOC_FL_INSERT_RANGE of 4096 bytes at 0. */
	#define _GNU_SOURCE
	#include <fcntl.h>
	#include <signal.h>
	#include <stdio.h>
	#include <string.h>
	#include <sys/resource.h>
	#include <sys/stat.h>
	#include <unistd.h>
	
	int main(int argc, char **argv)
	{
		struct rlimit rl = { 4096, RLIM_INFINITY };
		char buf[4096];
		struct stat st;
		int fd;
	
		fd = open(argc > 1 ? argv[1] : "file", O_CREAT | O_RDWR | O_TRUNC, 0644);
		memset(buf, 'a', sizeof(buf));
		pwrite(fd, buf, sizeof(buf), 0);
		signal(SIGXFSZ, SIG_IGN);
		setrlimit(RLIMIT_FSIZE, &rl);
		if (fallocate(fd, FALLOC_FL_INSERT_RANGE, 0, 4096))
			perror("INSERT_RANGE");
		fstat(fd, &st);
		printf("%s: size %lld\n", argv[1], (long long)st.st_size);
		return 0;
	}

 fs/ext4/extents.c | 4 ++++
 1 file changed, 4 insertions(+)

--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -5875,6 +5875,10 @@ static int ext4_insert_range(struct file
 	/* Check whether the maximum file size would be exceeded */
 	if (len > inode->i_sb->s_maxbytes - inode->i_size)
 		return -EFBIG;
+	/* The insert grows the file by len, so RLIMIT_FSIZE applies */
+	ret = inode_newsize_ok(inode, inode->i_size + len);
+	if (ret)
+		return ret;
 
 	/*
 	 * Persist the pending zeroed EOF block to ensure i_disksize
