Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661177;
	b=HPUFGS0SZ8xfFem05rOHjnTRtL68AOuwF13Drw8nrI5zZBETN/yLRTZkbZo1l44OAjrT
	 3zqvb4H3uEF2Iv7wEtpIfsH2CFQAQQ98ZKYcDtD7eiPEaolXIib1ri5+kDXoPfYNXDmHm
	 3xitNE0KRNMncCWOz1fOHblPXyi59x0fJzWRG3boTJmYUmYFD0d1lzwBgM7ssI7MGVWWw
	 xKnE0/6uqhRfo+GLuaJMF95g4XAapaPXfuyj3saoLjwATmZ51OJCeQPSDtaRLzoEl+L+I
	 90fLQB9oKtAA93AG8uqS7l6UIKGMsssRWkyXSnMEmrARpLNU4KXuvQT6XsCwcEM5vdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RB96TPa6wIuqipzbG57rZMqVqRTTSgNyef9tO6sbQf8=;
	b=Dbg0r5UdYiHH/858TLLzXCK6UCqUR/kuyryhsOULb3mhWR1L6QHHSH2xtx7fjUF+edKa
	 CrqQNVkdus54PDKBo4cdYxyRK+oileQzqttwFn2XnnShbObkZG/y9l29bqwqYeCbmZ84s
	 Fa31a/sIfip4q9hw1FkZ649d9d/fsCWtnqLRXCoJ+kp80miGmNKEtkR75edNxchckCb8U
	 sMbPxNpvRkuJSXODYKaEBxQRCJsJaR7GaGsUqLDMwFQlhxD908ACdBq8tteVH6OC8mgwF
	 Z+6gNtMNI5OeKwtTwoUckzIjQg6UYoq4zaL65pMoKPTjYslah97WGWYeBPg7MMNBoqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=ftno6rD7;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72103606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72103606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=ftno6rD7
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so4130796c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:32:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796661175; x=1797265975; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RB96TPa6wIuqipzbG57rZMqVqRTTSgNyef9tO6sbQf8=;
        b=ftno6rD7rNq/h/HfKFmxZXzOmy0PKK1LIjm+1IVZinZyLwFQcj6DnGETmPJtHdJ2nv
         2ruaPEKfMdD6oSuWQLOQQQSTHt098GII86jyXF/cIB11AvOABpwUgDjzhXG84JGsjDKF
         MCPxDoWzunfBDXgr9WFZ0onOtX21vKDtuRqm4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796661175; x=1797265975;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RB96TPa6wIuqipzbG57rZMqVqRTTSgNyef9tO6sbQf8=;
        b=2e6uvupr3m3eIA02gb1AehLtwP3FVRCumXGvVR003/drocAlSvGiIVuSuLxdn0UtsC
         3ts/C46xaSxQa0S+CoiJDKl/B/2hkH0Zv1iR0xJIipbj5mhPG6Of73JJdaD9SUgUxplA
         sXBn9oZ/AM096eMDKs9DIqNTZk/zfBMzRAwqfLcGDAw9eWjKSlH7rakzyMluEiGjoGVt
         VUR9iRUW6YUZ5X9vRD0NU7YJbNK5c2JJBUeK9lUj7w/WwgQJbXl2feNHHZIzzERslyDr
         h5TUkNU8KKkG5V6iGDdZ8VLww315igjI73EQkcEm+AVcI0CDEDu2KOZzu3Q7UWTvrZBc
         rHZQ==
X-Gm-Message-State: APuU4Z9c9XtN+HtYxAhFfv7ImMM1RcEXb4clOADl3H+lSSok2vVzHX0O
	soWJVOudf1KZQWTbD6KqoQeFL/PsSxJh+x4nb6C1/UFX2y0NgKh3xmx/yLtUiop/aMc=
X-Gm-Gg: AZFdTZcfWofZRZtO9iPVoUmpn1FnftrMcrUi0hEojwZ8YfKybAugT7E9IUpW5iNlWhg
	KNqkiXC/K5hX8CWBTsiCdcmNSqhnSQAzT2d4qWHcU932NP4lJTPMqhn8eJF4YOHvMmqMfix6ID+
	s3YOChQv7O4nVxwxr8RxS4XBTf+1awTs3PwHv5Ml4V6jwAMpepyoHbz2QsBn0H19ypo8KAUGe/F
	olgZLuPUN+3/FU9gm44k6OoSvTeCmRYjVdcpXWwYbOy2camIoS7Nqw3iCDAQAZ+Gl/LhuG3n4UI
	tdpYmu6/9HpxbRiEnO7q9zSy4k2RxbTHv5IpB9ZoK+P9IBY2gUvF/XZznioTNAkbB4cEfhUFfva
	v6TQN+UXcoxoalFlq408/TpoOTkBSwSGd/KJ/QbYTP+NgoqDo/KxctVHhY1oUJcHnx3xRXvwn0k
	F/8KwaZrIznR+I/8OfgTATA9SSbS1QkoHua5VHpOchpRT/Q5F2LHo7OxD3rgxa9dS2H00Z6VLuj
	up+pptMZGqxbBuZGqAIwghwwVuyd+npku0uvSwX37MQhBm3QSfmcl8pJuFGZ7HNu0QgkGyFNSVv
	oG8JSAr/UchPoqxBqx+4uH1MpXwT9lQJRtoJebjULhOtLSgbmOSUcj/Bduui6925a+R8klyaTV9
	RN8EMYeMtjPRwMvHgSgXjNfeQ/DFYsFuqM0aJgdy4ZU9+jdHVeUIArd4G+lFOcvjat32bdXvAek
	Oeq0CW/XD6v+M=
X-Received: by 2002:a05:701a:ccd6:20b0:1b5:595f:4236 with SMTP id a92af1059eb24-1b5d7234687mr9691831c88.35.1796661173834;
        Mon, 07 Dec 2026 08:32:53 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm42512956c88.0.2026.12.07.08.32.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:32:53 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] fs/ntfs3: check that a restart table header fits in its log record
Date: Mon,  7 Dec 2026 22:02:49 +0530
Message-Id: <20261207163249.2853014-1-piyus@iiitd.ac.in>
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

log_replay() takes the transaction, dirty page and open attribute
tables from log records, as rt = lrh + redo_off with rec_len - redo_off
bytes.  check_log_rec() only checks that redo_off is 8-byte aligned,
and check_rstbl() reads the 24-byte table header before it compares
anything with that size.  Mounting a crafted image whose table record
has redo_off at or past client_data_len reads past the record, and past
the end the u32 size wraps around:

  BUG: KASAN: slab-out-of-bounds in check_rstbl+0x24/0x330
  Read of size 2 at addr ffff888021f27970 by task poc/9493
   check_rstbl (fs/ntfs3/fslog.c:743)
   log_replay (fs/ntfs3/fslog.c:4464)
   ntfs_loadlog_and_replay (fs/ntfs3/fsntfs.c:330)
   ntfs_fill_super (fs/ntfs3/super.c:1470)
  The buggy address is located 8 bytes to the right of
   allocated 104-byte region (find_log_rec, fs/ntfs3/fslog.c:2472)

The transaction and dirty page tables fault the same way, from
fslog.c:4298 and fslog.c:4338.

Fail the replay unless the whole header lies within the record, at all
three places, before any of it is read.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Needs a crafted image.  Tested with KASAN on d70570cf8003, whose fs/ntfs3
is identical to mainline c3500c5ef648: redo_off 0x68 or 0x70 in a 0x68-byte
table record hit this in 13 of 13 mounts before (all three tables) and 0
of 16 after; the rw mount fails with EINVAL on both kernels, and the image
without the corruption mounts on both.  The hunt's redo_off 0x58 (header
partly inside) faulted at fslog.c:745 on our 7.4-rc5 build, not on this
one.  Reproducer available on request.

 fs/ntfs3/fslog.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index bb8d40bb5869..3986b4b1a4db 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -4290,6 +4290,10 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 	}
 
 	t16 = le16_to_cpu(lrh->redo_off);
+	if (t16 + sizeof(struct RESTART_TABLE) > rec_len) {
+		err = -EINVAL;
+		goto out;
+	}
 
 	rt = Add2Ptr(lrh, t16);
 	t32 = rec_len - t16;
@@ -4330,6 +4334,10 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 	}
 
 	t16 = le16_to_cpu(lrh->redo_off);
+	if (t16 + sizeof(struct RESTART_TABLE) > rec_len) {
+		err = -EINVAL;
+		goto out;
+	}
 
 	rt = Add2Ptr(lrh, t16);
 	t32 = rec_len - t16;
@@ -4457,6 +4465,10 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 	}
 
 	t16 = le16_to_cpu(lrh->redo_off);
+	if (t16 + sizeof(struct RESTART_TABLE) > rec_len) {
+		err = -EINVAL;
+		goto out;
+	}
 
 	rt = Add2Ptr(lrh, t16);
 	oatbl_bytes = rec_len - t16;
-- 
2.34.1

