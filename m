Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181379;
	b=dah4nJwMTHIPn2en1t7f3vLSNgQS483crr4M01cqjb4+GSmAkG8Oj+CqeKhPO9v8PgaP
	 h+PzqLYVbDN+KTsqDlUGv5ZSJdSVxALCXywjsfms2Ic9BxmQbsd0WEf7u4NNjyNQgAmFn
	 thYtCGhFA/tqIgx3ijd525E2j5RT8kUCIrS2O9WogXe8Fawu1oDxedWW0hQ3ildFdfB9W
	 3uFAIbf7lP8SZz8cDlgurJSHh4Tml+okBK5ovi8NIAAqqxUmcQP0s1Ef3V5I0rDSO4qCJ
	 MFrw6C6fATx5X55KqK/b43JsyZyJurCIdZrVf1VUwKO3CS0N9fah7pjUCJyN6TE67GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QhXYPrla0gLKrU4Edm04spYXsWAOl5XjBgm6i5fuGMc=;
	b=ZKwVhkLARH/Ie/S4Db9Y/WU7+yYOB3Hx2VaQ0ilQoK5c6EaK8ErH4xEqteyTZ7KdpZ80
	 ovHRCDH0BcxVq8ck9jNg826UjszMgTOmsnBLQzDYq/uHOgOmx+5EWwqAbyGkVobo6bbhc
	 9h5ZBOdhRTOF1iFcoXnFi4eb+V7uEbwrtJuNbrWCFF0lEa5EUwZksWFF9O4iEWjTehVn0
	 AQtysr6bUyAv2QQnlFQaah3GR2rCe6nlgwVwRjifB4lJEBSN9ZBcFwB9CYNMJWqvxhetc
	 KnWAbEc0crDFApwWfHDz4o1OLo64dJYj8QQgzk4L42HmlNKlHWmv3jzjy3iBEBL/hCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VC3wG7C2;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52586606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52586606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VC3wG7C2
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so8382436f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181378; x=1796786178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QhXYPrla0gLKrU4Edm04spYXsWAOl5XjBgm6i5fuGMc=;
        b=VC3wG7C2diZPTQxKvLE+heTuYo0p1uwpCHvjxEAdIi7/GzJ9JExtc2aVZ7u8Wx1mNt
         Amph482Kxb3aROgIEjD5zuAwkyPyO1/O2SDv0Uj+J4oWA7OHYvNUh9cjTrlmnCZqy0EE
         PxOF/Ov8+Lu0VExg6hM80uWwRdzyCjsaDpqAb1lLnoldsWz3aL655cWUUhundq3XJNub
         M+DAEoYG2LkEk5f2sEq6XMaEAIdtShrP5R60CmVOp5H5ss8f6CUIPp3wnF2KlOd7r4NV
         0FLDyDbO96RiACW/j+173jvezbJontanMqshF9XdHfM3vq7+yWubxRo53gsMG45+fRvt
         hCzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181378; x=1796786178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QhXYPrla0gLKrU4Edm04spYXsWAOl5XjBgm6i5fuGMc=;
        b=Nzh8DevVibOpLT2mw9MXMr0N14u7Y2hDxiZvWRVPJGelc5oNrDEaq7U0Al9QLJCSqd
         +7O/Z3CFjAOn1Vgu/y5BsESLiFEfqtH0vjnvB+Mp9r0SWJWUwpkVKrN2a3/20XgqPvHO
         AvQUdIkcej+uCBxrWHjs29ZcL+yZfCLBPHf5In7TIFp1SJMM3GjTbwYfLHXqIdWI+Wyt
         8d8GVmhThk7ustvwcppukig6xSnEqlpdd3bs6p7IMUs41Zrrix2ZijCqQaVRC/TjcOpQ
         JUTMQkviUaPfyF8T4JmL7UA8J63t5sNNB2iKXJq0VG52EcKXJn3KFI7TfQN1iDvRN+sU
         PYAg==
X-Gm-Message-State: APuU4Z/sHlL3e8kmgsA4bBklml6BPP5OqouIelCAt/YU96gxRLXHtYXo
	vfu6HbVZud2WUIjmrwkMhaPUd+lTgZbWzkA/9kyqef3JRnKd3B2njUlt+vvN7a8/k/BKGySJ
X-Gm-Gg: AZFdTZca2BuFXzab3FoBNrq9/ZqCJLWoQjeaaz0pekjFTeVe1bsNSzyORP2IQEPd6uY
	Uv5jdLmEDnFaQfDWr6uRiWcvBLTcUoMyVw6tXD39Z9F+M64WOTE1ubhEYN2dE0U+UMCuTvRNO2v
	A8RIwwlNJ8xPRpap2wf9OPokEDdP1UqLS8OcXiufFAvYwOE7ekMkOeF3gUCY5tPQFh1ZCBH3KZo
	AryxemXKw8+0wilbqex+7jcqcBKwPT5kkv8XFkMMJ0s7ebICm5vNTqHYDNsOaRfH+xjtiOVG/4z
	44T0/JqNWwW4mypka3D4a81wD6HZGK36J5K0wslalfk2eiDW9Jq/7eLLmJG6lnaMhCpXfKXOqNk
	SEJKVRuPZiIoNHlnwORV5R8D7LCGRjvPUYYrOT02+m869mDt2psOYDZywAEKrwZEaC20h43uls3
	G3eeTyjUs2dulJCk1ePltv5DNNq5YYKyBVHk8NaC8X5blXEj7bcTyGaSxc0i4aVilZ6ipc4e3nd
	r6YobE7ISl8hD2Uhk9/aXOwbf51MonkBrDKzhcqYkaz+K1BrXlyPRWtLMBeWAx8CvKL769x6P5q
	Vbqf9nmtqVYh0vQLgHOaM1P7kvWkJxuzeE6FwxJJULLSJpkEMX3L7MLmB08=
X-Received: by 2002:a5d:64c9:0:b0:488:88ec:59c3 with SMTP id ffacd0b85a97d-4abb0f3c071mr78488387f8f.14.1796181377793;
        Tue, 01 Dec 2026 19:16:17 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.16.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:16 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Nicolas Pitre <nico@fluxnic.net>
Subject: [RFC PATCH v2 14/22] cramfs: Allocate the read buffers at init time
Date: Wed,  2 Dec 2026 03:15:17 +0000
Message-ID: <20261202031533.1665444-15-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so the statically sized read_buffers[] array, whose size is
BLKS_PER_BUF * PAGE_SIZE, cannot be declared as before.

Make read_buffers[] an array of pointers and allocate each buffer with
kmalloc() in cramfs_alloc_read_buffers(), called from init_cramfs_fs().
The buffers are only needed when CONFIG_CRAMFS_BLOCKDEV is enabled, so
nothing is allocated otherwise. Free them on the init error paths and on
module exit.

The buffers are now allocated from the slab instead of living in .bss.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/cramfs/inode.c | 41 ++++++++++++++++++++++++++++++++++++++---
 1 file changed, 38 insertions(+), 3 deletions(-)

diff --git a/fs/cramfs/inode.c b/fs/cramfs/inode.c
index d4cd03f4f60d..49acb5afd6a4 100644
--- a/fs/cramfs/inode.c
+++ b/fs/cramfs/inode.c
@@ -181,7 +181,7 @@ static struct inode *get_cramfs_inode(struct super_block *sb,
 #define BLKS_PER_BUF		(1 << BLKS_PER_BUF_SHIFT)
 #define BUFFER_SIZE		(BLKS_PER_BUF*PAGE_SIZE)
 
-static unsigned char read_buffers[READ_BUFFERS][BUFFER_SIZE];
+static unsigned char *read_buffers[READ_BUFFERS];
 static unsigned buffer_blocknr[READ_BUFFERS];
 static struct super_block *buffer_dev[READ_BUFFERS];
 static int next_buffer;
@@ -987,16 +987,50 @@ static struct file_system_type cramfs_fs_type = {
 };
 MODULE_ALIAS_FS("cramfs");
 
+static void cramfs_free_read_buffers(void)
+{
+	int i;
+
+	for (i = 0; i < READ_BUFFERS; i++)
+		kfree(read_buffers[i]);
+}
+
+static int __init cramfs_alloc_read_buffers(void)
+{
+	int i;
+
+	if (!IS_ENABLED(CONFIG_CRAMFS_BLOCKDEV))
+		return 0;
+
+	for (i = 0; i < READ_BUFFERS; i++) {
+		read_buffers[i] = kmalloc(BUFFER_SIZE, GFP_KERNEL);
+		if (!read_buffers[i]) {
+			cramfs_free_read_buffers();
+			return -ENOMEM;
+		}
+	}
+	return 0;
+}
+
 static int __init init_cramfs_fs(void)
 {
 	int rv;
 
-	rv = cramfs_uncompress_init();
+	rv = cramfs_alloc_read_buffers();
 	if (rv < 0)
 		return rv;
+	rv = cramfs_uncompress_init();
+	if (rv < 0)
+		goto err_buffers;
 	rv = register_filesystem(&cramfs_fs_type);
 	if (rv < 0)
-		cramfs_uncompress_exit();
+		goto err_uncompress;
+	return 0;
+
+err_uncompress:
+	cramfs_uncompress_exit();
+err_buffers:
+	cramfs_free_read_buffers();
 	return rv;
 }
 
@@ -1004,6 +1038,7 @@ static void __exit exit_cramfs_fs(void)
 {
 	cramfs_uncompress_exit();
 	unregister_filesystem(&cramfs_fs_type);
+	cramfs_free_read_buffers();
 }
 
 module_init(init_cramfs_fs)
