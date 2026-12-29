Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798517852;
	b=jLhlDc2rgBqvZjrPjtLuEPKwuOYHvGqoS+7oRBBjk6Burj46g2UBeQlGdva9FX4lkcD+
	 U9BPc5SIyBt/qV1GWFUe2P8d6EQMnEYHWIvVGJMLR09Z2OAO6O213x66H53ezhofcEV9R
	 PvwH0ByWS8NGRRunskMQNvvz/gCGul2o0C16Ow2A5ZwHIXmVC8Qz0Elo7IByrsFe8gw5A
	 rlIKdEl0ERmZLxAjMMankWgKpxHLqdhIOcSEPYj3IST0OZleqF3x7tiHv12mp2Z0EJ19r
	 wQv8C4vcmGRKiRWtV/LcVpz7rlndHOui92H2kejkBwdjRSbes9AWo1ElzWFPJy4bfHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4qU5HNzfxbH5gs4/KR6gubye3ROP1U992uFAZyD2mSc=;
	b=OGJGWxC7kpnXCyQHJOBsamd4W2fgwBvPX4f2nI+FC1LYxT0Nwjt4pSrsPVXZSH2LqRGt
	 yCO1UMc60imXR8pa5u5shq9AZJd6Ev+BMtmPT10NVZuD28vCLrxY3e24f8lFy1xSg/C+4
	 EkR9E8YSoTCzs+fnxGzduZ8lgjNJBY5uo4KxbbtEhOPYNwhE3plwYhUMr3AO0Iyy8dl6Q
	 q0O7S6boaBgweK/fcthdAefW819jzrm9dSYJf3c4R4dwIcn4luNC0QXbnluv6KinkcgDw
	 9BvfWSJSOxDTMGX0tyT2lmr7T0xJreSj+wcko5JGzG/jUi07wbVeFfEwfhiyV+7vFWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xU+rGp/H";
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF2E606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABF2E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xU+rGp/H
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b9b6a8629eso920393a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798517851; x=1799122651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4qU5HNzfxbH5gs4/KR6gubye3ROP1U992uFAZyD2mSc=;
        b=xU+rGp/HDnJkfPgsQy39A4f9x9yaykihpbUzSmR12E7SJyjPcqxeCwbhFOzV7Qitas
         lOxEgLrDi5Bm7ad8lMhQIsw4j0A8KObRVQwZBODV+qfWrTVjsV8mSX0DfXLZpoCuAEUX
         rTcoo8CjpoYsSQau07UybsnVkid6VufsbwoX8pMoocD6qzhvedwnGFRCUMmAYAxsmaJP
         uWdvESOHSRCysmG1sl4Y88ABq5j5ab+lcpcyC1nyf9ybvptn05h2yNMbBpovkIM3a7FL
         Ebz2nzNGskn9/jfS0Jw9S2y53rgpH+vHBoxwI1hWlpM279D6Ehl8B2Qh21gjGa0bIrKE
         5lgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517851; x=1799122651;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4qU5HNzfxbH5gs4/KR6gubye3ROP1U992uFAZyD2mSc=;
        b=l1eLwtKiCi1FEJvfI+bzkE9A2ADnT1WiaK0eUhgC0tEGQi166U8TWlZxuMNVllJYX1
         1+ntdWWhw2P15t+U+RgR3XpDJDJMh2Nj4LUc0j+1w2SAnawj+DvVrrLY2d+bqLYk8xp2
         QQfulEvj+0li2rWKjdO5DVpbp1PEeCDRsLRm43Nf+Qsz8fwIaFInIFYfVMA6e0HE4udU
         Ie/+bfSnFqcdQEu+eIg8AzVVGf0hlMFGhejAya0g+zBN1bKUXk7+a5lL090ZJ+cPyY0U
         t3W8VD4AvWWnv7ZxajlFcZdDLFn8iWSVWcVh0uvhLWJf+51BkDx3eEl+/NU6IjdzoOoP
         cbEA==
X-Forwarded-Encrypted: i=1; AL+hErH76nUDnH+lKgxKQWnWSUslgAdN6iHn4h/COuY5fUHL6ERvrwyUSUbVieDH24LhY+y/5zddp1BjFgZuhWA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1PbYnil8HuNxNb3eXL36ZUsmIbbT/G0CHGDkBRP/pEwSUKKlt
	7JqtFO4ulDNQPJxSVrVG12So5Q7RbO57MdB3eXrYGNj4upzjFBDrGrPE
X-Gm-Gg: AZFdTZcDwe2JEdu6QztPUye+DzN//O3PrCTXbswUeJiP641yTm1URu9x5u6HFIVJwvZ
	IO9iKNSBQzGfWub41SRtm+BUQ/nM0tuHd4xeQBn74rXGH/d49wODsGw4f8lWjv2BEGNHoTaMVEF
	pbYkHRTQ6gYqXluwTmwXzn6k49qrrnpaPq0S2hc9V5QrJI9yAn0jxgHIQGQ4O1rqK6PW8yeVWtJ
	vxYtaSYTZhpL3Pt/OA4Td+2TF2q2QtQeSlDmlof2hpkq0e3QCtk5ZHctIPOjEAffnuIlGh2nO2n
	VTRdwJHl7YbPFAVAprSnuN2nRz50/kwN6AFohU4BfuwSQhvE87BD6pv1sv9iSGTgxRXKzygAVIz
	5UHrnlHYMmZtJalgArNFkLQriDgtdLnvMZh+2UC75NwkUtCuwTIKO0se13Edb5o3co9UNWcl/wc
	bRzPSp/c+ayswsfNVFGR1tsfSGc3dJrr/8TI3R/3yjw1/QlkUqFpLWYxdszpfxfpD93/1NImMAI
	rOO0PuQPQEiPRcHlwg5GBHrlPyHcVh20KAa4kYk77FZT2NSA0kh1/FdqPw6FhHMJYvIspFhBsZX
	Li07Vup8rdvWj2FdX3y3Wb1yVQv+n+e5ct5qDhV4F/llJ/zIQAleZPGsrySl2f1m/1oA7vk=
X-Received: by 2002:a17:90b:1b0e:b0:3bb:c9da:5225 with SMTP id 98e67ed59e1d1-3bbc9da546cmr28920165a91.5.1798517850898;
        Mon, 28 Dec 2026 20:17:30 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c12aed8sm15277955a12.27.2026.12.28.20.17.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:17:30 -0800 (PST)
From: Junzhe Yu <junzheyu1@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junzhe Yu <junzheyu1@gmail.com>
Subject: [PATCH] fs/ntfs3: write only up to i_size when decompressing a WOF compressed file in place
Date: Tue, 29 Dec 2026 04:17:21 +0000
Message-ID: <20261229121720.305581220-1-junzheyu1@gmail.com>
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

ni_decompress_file() decompresses a WOF (system compressed) file in place
when it is opened for writing. It allocates clusters for the decompressed
data only up to bytes_to_cluster(i_size) (fs/ntfs3/frecord.c, the
`cend = bytes_to_cluster(sbi, i_size)` computation), but ni_read_frame()
is called with copy=1 and then writes a *full* compression frame:

    /* fs/ntfs3/frecord.c, ni_read_frame(), out1: */
    if (!err && copy) {
            /* We are called from 'ni_decompress_file' */
            /* Copy decompressed LZX or XPRESS data into new place. */
            down_read(&ni->file.run_lock);
            err = ntfs_write_run(sbi, &ni->file.run, frame_mem,
                                 frame_vbo, frame_size);
            up_read(&ni->file.run_lock);
    }

For the last frame of a file whose size is not a multiple of the frame
size (XPRESS4K/8K/16K: 4 KiB..16 KiB, LZX: 32 KiB), frame_vbo + frame_size
exceeds i_size, and with the usual 4 KiB clusters the write also reaches
past bytes_to_cluster(i_size). ntfs_read_write_run() then walks past the
last entry of ni->file.run and returns -ENOENT (fs/ntfs3/fsntfs.c:1584-1588).
ni_decompress_file() marks the inode bad and ntfs_file_open() fails, so
open(O_WRONLY) on such a file returns ENOENT and the file is left
partially decompressed on disk. No memory corruption is involved; the
oracle is functional.

Reproduce by loop-mounting an NTFS volume that holds a WOF-compressed
file (reparse tag 0x80000017, e.g. XPRESS8K) whose i_size is not a
multiple of the frame size, then opening it for writing. Reading the file
works (decompress-on-read); open(O_WRONLY) fails with ENOENT.

Tested on c44104f3642d (v7.4-rc3) with a hand-built volume image: the file
reads back correctly, open(O_WRONLY) fails, and with this change
open(O_WRONLY) succeeds, the WofCompressedData stream and the reparse
attribute are removed as designed, and the content reads back unchanged.
The code is the same on master ec4bfec84a86 (2026-12-28), after the ntfs3
updates for 7.5.

This clamps the copy to the remaining bytes of the file in the last frame.
A reproducer that builds the volume image is available on request.

Signed-off-by: Junzhe Yu <junzheyu1@gmail.com>
---
 fs/ntfs3/frecord.c | 13 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index 16ac847..146df16 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -2513,9 +2513,21 @@ out1:
 	if (!err && copy) {
 		/* We are called from 'ni_decompress_file' */
 		/* Copy decompressed LZX or XPRESS data into new place. */
+		/*
+		 * 'ni_decompress_file' allocates clusters for i_size bytes
+		 * only, so the last (partial) frame must not be written
+		 * past i_size: ntfs_read_write_run() would walk past the
+		 * end of the run and fail with -ENOENT.
+		 */
+		u64 to_copy = frame_size;
+		u64 end = frame_vbo + frame_size;
+		u64 isize = i_size_read(&ni->vfs_inode);
+
+		if (end > isize)
+			to_copy = isize - frame_vbo;
 		down_read(&ni->file.run_lock);
 		err = ntfs_write_run(sbi, &ni->file.run, frame_mem, frame_vbo,
-				     frame_size);
+				     (size_t)to_copy);
 		up_read(&ni->file.run_lock);
 	}
 #endif
