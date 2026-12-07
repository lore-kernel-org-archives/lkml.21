Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653825;
	b=08IDQHlcVSMNsOwQ1FcNdKWMWUWqEi/mdYOtvDcFmvqmqlFS/QDvJ8la3LcCBeGipqQm
	 /Kj339k0lWDEydyboHFgfv6xwaC286ZDP+5EN2iIupWNPUIFGR+uwHsIQX4YFPee1VnBS
	 jkqn1++bPWKx9kgVVcjtahSVZ/LK9CmXl98J4fZU9jKQlgR3H2h5SRP0xhxFdx9Ywimu2
	 pn8wljr07MAlsoXakTPYPdl3V2pdlEeJoZTFjj2/mkmPV2bX7OEDTRay2irgI4YLNI9zI
	 lb8ddGzM3GEA0XCITle3+pcuqn5fV3FKNZJyEQ8iWO4wya5p8e9vX352J7RPFGgZRrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Fr0t/m0NFxRDbeKODoJXGHpEeRQObVVr7a0GpYUVhJ8=;
	b=PthdBuihkmRZdN7ySu9aihEIu5C0tHjD5WBTGWuurooxoJp+D0GupmyUQIeaAO/eLW2d
	 ydW18lDQAalTO6GW1NkovipuRK1++VFlM4v5VTgVgr6NzRW4fpVwW/ONIcWgejfIsDlsn
	 CD47di/1iwKv2lgFvrKNzYCS+EwdgjA/a8xlKnA2WyqpHW66CfC41RDkaIy3chiYtueGC
	 d1lpeLBRdRlQXSl+nBM/ABXYcSALyMJIKFyCM9dcW44O/mjDpUuOjDPrnpAwsNVxUK3sc
	 FLB0MWzBh9l/e0GGQE9yZePKqCFA1plF8Lu86enoYMwg1DrsZuU05U9Kv7wq47xXEPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=PUZNzEXa;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E596606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E596606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=PUZNzEXa
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f1d18fbb98so20805045ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:30:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796653825; x=1797258625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fr0t/m0NFxRDbeKODoJXGHpEeRQObVVr7a0GpYUVhJ8=;
        b=PUZNzEXa9D5NyZLLiSIXww2tyucYhyX9M337wBB/RNEeVZpKYNdLe0+LprPXQJlGW2
         GA0bsoej4muBvfIaaBgIMmdPQombOHB+yIXYCDu3UoZYW6ZHcaSBjCOLtZve49veX2Xk
         G2M+UaZVq1s88PN0s8d8npBGL25K2WIQYqpAM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653825; x=1797258625;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fr0t/m0NFxRDbeKODoJXGHpEeRQObVVr7a0GpYUVhJ8=;
        b=seCf6YI0vapDJko//SihXOnDIx6Gpfm+afXcv/fzqqH8Ks0PqLTX9lXJNL68ZLui2j
         ppOsynsiRmS2kilLMcOVR2aiUudG9d3GGW/41fWfjFfjS7QgpUU+vhBphTnG08o94oIv
         eJPabuureUnMiKmAUFnlLqCD6VCtFIPPoc+eQuPzYmF7B28eeClEzAdFa9erOdxdTZhC
         +Y0mAbdV5ZObVutpS8vf5pNV/II5/hzjAjjRtnyNAXyOzU5ioMxcNUygMihQFzEAcs2f
         ZBK/Ar198i+e67h4GV71VlNm0Ca6z+cpDb6eJoBI/vPgM5OAKYvRqn2/T1JVV/aIdQy/
         0hKg==
X-Gm-Message-State: AB4q+uFY145WS1wmVaNNF1qr9zlIgs9sbn0suw3npgYQXLdtljfSJRXB
	OBpu7OnA0/k4BRRyXoQ8itkS0nG9PkVeCdgxNdZQ0yQw8saPLetwccBDajQAR9dbaP9ASWPeJbO
	t0PDh5bo=
X-Gm-Gg: AZFdTZfsCt1d9BNkuU9t5Y0X6I2gzSjlHSJUFWXR6m29zg+5QcN2rp8zyEwj+5CCSPz
	+Zpaaa7a9GfK4RJ09zQydOZbabhj32SAM37owOkfQV3F27csfk/Tw8Rn252serKQasjLpvugp/u
	h/BX9zovRD61nV6PLM7cmv8p5ws/10z7XFDPTi44ZATYk78wTjKCDJuFAKeVrXC21ttybgCR3B4
	Pn/SjTZC5itvTFGVomayIsW+nmujqmVu4rA3SjGt3D4JY5S8OJY2csZdvpyh4N0ADXpBeY6B680
	lg9/dnbrhpCumKoPEmTefRiaYNvflQfIr/AOX6M/ZSFeRFx1pcoqcjNF8bPSYaApNjPT4vKDQIE
	/lNShcqyAxVmeu8onQwKXYCHfMurzRJgQ/v84J9+gjol7EpundOmUxOmjneC7pt34qtpguYQUEC
	rYXcQ6XTzr378xlPkKNmO0aoSrSPLP5xDMFhhRIY0Mxz6A3uTZOF7RzAL8/yJ/69XUk2vZQou1t
	JpN4JMSVs0kkztgzyLN52+27H1pIH3jsvqAB7t0zKbh1Y9VVg6Y0moPOQXe1yIDwY60WjVie8By
	ooFqo0x0GF2egRFslqcxS/BEJRFzpj3Z97MfeEnwu5dpR4NqI54byPUy44tpfo5CuaVsYrwI+gG
	2y2+s3JNl8+5PkMJ6FhhHgYYV70KpLhW+Ttum8jgaKDM7M/p0jqkgE+1pNEu7UBCW
X-Received: by 2002:a17:90b:394c:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b5e0554149mr10523955a91.5.1796653824582;
        Mon, 07 Dec 2026 06:30:24 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm17311374a91.16.2026.12.07.06.30.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:30:24 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] fs/ntfs3: stop ni_query_ads() at a short copy to user space
Date: Mon,  7 Dec 2026 20:00:19 +0530
Message-Id: <20261207143019.2691260-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

Reading "file:query_streams" returns the names of the file's streams
through ni_query_ads().  When copy_to_iter() copies less than asked,
because the user buffer faults, the loop still advances vbo by the
whole name while *pos moves only by what was copied.  For the next
stream off = *pos - vbo is negative, and the name is copied from before
the start of buf.  No crafted image is needed: a read(2) of
file:query_streams into a buffer that faults part way, on a file with
two streams, does it:

  BUG: KASAN: slab-out-of-bounds in _copy_to_iter+0x292/0xf10
  Read of size 74 at addr ffff888022bb5ffd by task h/9449
   _copy_to_iter (lib/iov_iter.c:197)
   ni_query_ads (include/linux/uio.h:228 fs/ntfs3/frecord.c:3438)
   ntfs_file_read_iter (fs/ntfs3/file.c:851)
   vfs_read (fs/read_write.c:554)
   ksys_read (fs/read_write.c:696)

There 2 of the 5 bytes of "aaaa\n" were copied, so the next copy
started 3 bytes before buf.  With hardened_usercopy=1 the same read
hits the BUG() in usercopy_abort() instead.

Stop at a short copy and return what was copied, or -EFAULT if
nothing was, as other read paths do.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested with KASAN on d70570cf8003 (fs/ntfs3 identical to mainline
c3500c5ef648; the patch also applies to next-20261204): the read above
reported 15 of 15 times before, 0 of 15 after.  A read into a buffer
that faults at its first byte now returns -EFAULT instead of 0; a read
into a normal buffer returns the same list.  Reproducer available on
request.

 fs/ntfs3/frecord.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index 16ac847de48d..d9dd05aba4bd 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -3438,6 +3438,7 @@ ssize_t ni_query_ads(struct ntfs_inode *ni, loff_t *pos, struct iov_iter *iter)
 			done = copy_to_iter(Add2Ptr(buf, off), min(used, bytes),
 					    iter);
 		} else {
+			used = 0;
 			done = 0;
 		}
 
@@ -3445,6 +3446,12 @@ ssize_t ni_query_ads(struct ntfs_inode *ni, loff_t *pos, struct iov_iter *iter)
 		*pos += done;
 		if (done >= bytes)
 			break;
+		if (done < used) {
+			/* Short copy: *pos is now behind vbo + err. */
+			if (!ret)
+				ret = -EFAULT;
+			break;
+		}
 		bytes -= done;
 		vbo += err;
 	}
-- 
2.34.1

