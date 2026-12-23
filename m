Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045299;
	b=L2iBpAXSTAb3eJXMMkk/zOYhfTPd/it4AOQZXgHvkCUSZEUMj6Kk+sdG7L4dXiQ5htXg
	 fj1vD6+R+hsFYoegXBtZpJAiyfGin/xbkSgGes60A2VFMTkD4k8kUGbgtfcCUgYpP6wRZ
	 l8CEE8NgWqnvu/P2aD9KbRqlcOhx+tSkgW1kWLDPlDR9eoOxlR89fnlAGL5uWDpuZrmWs
	 9vWSCGEy7HUrNO7BCRpqQjjrFMxogzxkq7gpjJH6yEwKCoBxJLwCJkBpAT02SFHKW07ul
	 oj/X3rY7Bd0wDhlXXB3VwbUANKY3G8AqUG4UCOmothFMks8C4GhGb6idP81zU7EsusA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7qMEAkzWfwv2Xwcle0CJg4nrsDbWXfIjR8rK+rXQPDg=;
	b=rQ435SxinuDhL9UuDPGr+gd/xwUMQvWS2u9LruUTNeYz9E1+m+C6PZjmE0N5emfBHC3A
	 1chd0H/l62IseBPG0G1xGRFn9sxEYgKribvGk79gTuvYwZS5F1zYscmRlLO6NhkHaSxP2
	 G1S+Wq0lTBEGo724pk30iS6eeJziNUHg4KOwaTkPF7lxEWj72ckO+iOSVWLyyrtymj2jD
	 KUtNXIS1oT81Eq2YZRm6DXjQmHVT64UcDxLXhBB0F7NpMyL9LIe4ZL5Kv3j+d824u9+HZ
	 wcarYv+96swFSS4Mpxu+EdkDr4f8nTZyiLVCDdQ2sWTq096rYIjyy6qbZizpOQFRXeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jwb4LvH0;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A83606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5A83606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jwb4LvH0
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab8092b33so3291482eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:01:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045298; x=1798650098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7qMEAkzWfwv2Xwcle0CJg4nrsDbWXfIjR8rK+rXQPDg=;
        b=Jwb4LvH0O8z5zEnuHDpIOUSyVyeFRxvgZqa6qvt98KfHnuliNFz7MAaRXM7zlE/t6p
         12p4rUy/q6tf+VRvCNIxaICExCr4NLYsHR4iZjrzWjNEJc8SBrAH98wEFp7Oc2LsA6A+
         LXp0txhYkbQucODaT2/jV54STGxRb62yxuxr4m/ZqazkSBMvd1JxsxnUDwInfSIhSBnV
         i1WVyivZE9+thtscxlrpZa+zxoaEqnvEI8j9XVkjsywNS3h0hwXEHSOHhAcgXOGhyqqv
         jRxFWAt9oX9FLgWUawemIONXnuTbSDym0t2njnRVUJIkqqzsn5woXwT57Fqo8BS3PC31
         0Nsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045298; x=1798650098;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7qMEAkzWfwv2Xwcle0CJg4nrsDbWXfIjR8rK+rXQPDg=;
        b=NjjGRqT36twvh7XZxM4CyUBEDCaqxR6DEc5rDOcxRGZaaDo4QJ3YeJRqV2WSZKAMM5
         AksWhB2GvcgVyVINwHIP9x1sWxflj2b3bt9D1jfHJdbnZ6kqfeFzSzyljFJJTiuqAN4t
         5kvw7/crq13phwKGJZszVTh31aw1DziTFgDm4rhfPbF7ifI1QjLPgfUCmB204ygmGXZO
         E9K3UUeI1+ELUaXNFduSEYMg5yNFedxeMl/oE3v9g+7wO93p0O5NfMenAQLF0szd+HoX
         eNG1stLpmojGVOqfIcZyMmK5qBYfaVxFeaMh7RavXeLn9wqn7NreJ2A4Qrzk9j+tx3/I
         W4Lw==
X-Forwarded-Encrypted: i=1; AL+hErF9frNO7YGsH6JPZ532NPsz9t4CbDOmP+YPUcd+4FsrJomTu1WZy2QZBXKJUGQMidJszS+kQgZoAdt7rQs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyPlkVqDzREs8DxVhbRdne0SmPXRK5BOMjrSOmNat3w1urwDAc
	llVWJ4WI4Fu9CVhTIykRbFXGTl4iDqtMVd955eyKNx3pgfnOZ5fLcotc
X-Gm-Gg: AZFdTZcF1nukdE1EvTZ3sqdH8P9+BuhxUTamJc6wdS2xsrMZz8Zfgjmp+OPtGp0+Q+N
	2ObyBVZvlZW/smipeIcnk0hp6ZrqpwzaOUjw5cGdCAU90bLiRgKvkdJ+nngKKCKd6vYowsnrMDG
	nux2uTmpGLxLxv70s0gbk9MR5GE79Nb9WsMWAwJXnOTlyTabTlVXvaKtEZKuUzVqgUjL2Kkyf2U
	0QTjeJVSAAWyBj8W45G0LJbUGAPQl8MQD08b371fpSWSCqJE2ZRJTJrXbESJ6V/Gxj5TcyKoNFf
	sqU3ulWxP/2QIm1FOXZG2OWbEmLXlfIk9vFdUkdXpl3ac7/6NoDZ4PRR21Kd4t/F6tUw/RDJe7v
	k+sAJoVii/BLCVT2/9isKPDcUNaWichizcmxf2c5LTCnNQrqY8GQupGzvGa9WwwiQeD4uuT5Zum
	tKRqnIhXbqwJMmK1lf2CbmRv6illo2DFx8y4PxMmOcsKiXpTe7W1vzgphzKp8ySibrUnkoZVr7l
	w8WN8fYTD9aCz+hNgbT0kJIG1fwQVMqItoVl1/Er3ktOxwKjeOzhIwZ7ILVZa0M9uqWQvf61ipb
	tmjYBuUJM6z481l6AjUDFvFJpVXxwif+OKg4qQzJt6cGxVebbS/hhE2DiUX6F/jGEaFal/M0r+4
	psTw7KddZiyXgHXQ=
X-Received: by 2002:a05:7301:685:b0:387:4ec4:82ab with SMTP id 5a478bee46e88-38b181e792emr8590717eec.3.1798045297836;
        Wed, 23 Dec 2026 09:01:37 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm43025960c88.7.2026.12.23.09.01.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:01:37 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	ntfs@lists.linux.dev
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ntfs: validate collation rule of view indexes
Date: Thu, 24 Dec 2026 01:01:34 +0800
Message-ID: <20261223170134.74310-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

The $Reparse and $ObjId view indexes are expected to use
COLLATION_NTOFS_ULONGS.  A corrupted index root with another collation
rule makes the lookup path call the collation function with a key whose
size does not match, leading to a stack-out-of-bounds read in
ntfs_file_compare_values().

Validate that extend_sys view indexes use COLLATION_NTOFS_ULONGS when
loading the inode.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/ntfs/inode.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index fb84328..bbefc63 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -1097,6 +1097,11 @@ view_index_meta:
 				ntfs_error(vi->i_sb, "Indexed attribute is not zero.");
 				goto unm_err_out;
 			}
+			if (ir->collation_rule != COLLATION_NTOFS_ULONGS) {
+				ntfs_error(vi->i_sb,
+					   "View index has invalid collation rule.");
+				goto unm_err_out;
+			}
 		} else {
 			if (ir->type != AT_FILE_NAME) {
 				ntfs_error(vi->i_sb, "Indexed attribute is not $FILE_NAME.");
-- 
2.50.1 (Apple Git-155)

