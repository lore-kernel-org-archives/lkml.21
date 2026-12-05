Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467747;
	b=YOLx/2qVYxdyllKBW1cgoNyuhwoMwH86bXTxMxiPYSvNuKpUrk3kELWt74RF/bvu8szc
	 bI71bAtNukCzXQm5IDvRn2sEFWuQdjdfmYTtIkmKDtHLiI3yUk4V7QxtEgRYkyddw1Pp3
	 bGhLiXhqmjWVqd0Nl/uLUCO8takFMjIYZNTfik5YeyDjE+buTAyEkYQaX9q9fy5FYS22r
	 MNzsVU8wrS439f1haJMBr1sUNIoixML5rj7fwuN9MspTs/SXOhg3P8WG5NUizBdW3vzl0
	 nggFa5eyNAtZHf9HfEfQp3DyYybmNudcX/TGaUFinJoB0xAo4lCcJdLsyRPUNyTNAlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/Q8MCCH9X/Vz+e9pi7yIIRGt3yEdh4YV2k7Y/eHT3iM=;
	b=H4Gj/KehuOTq0IiZurc42RdSDxO4w2+ll2P5osvqHDZ0N+MiX0y+MZfBt8UVm2yYgVuq
	 xL72wcaaNKeSXBped9b0CgcbRSh5RbRiRKtH/T6YzfsEoVkKYj9+jgqS7UAJoAoKMeqIY
	 HBGnZEkQsJWOPnzlxE4o/cR0dtQw0YTwDGWPMf1gGE3+iIWZpA+u7CvkmBTi/UMAETn81
	 i2d6X9bZJfP5SUJjcNffTjSZVuhhfI5HAd3UCQtPXs49uRt1M+DlZfAZN+iY8XNAZpY2y
	 YhE7EEotUeSevAacbJbNlKGvpNqSa5Y1ELY+XrA0wLy1MENTtvVVs1AlCYKqdh/jbIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4cXvRra;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0935606A68F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 10:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0935606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4cXvRra
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38699cf08dfso2443899eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 02:49:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796467746; x=1797072546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Q8MCCH9X/Vz+e9pi7yIIRGt3yEdh4YV2k7Y/eHT3iM=;
        b=P4cXvRra9hmhtiGqbZZCNiRQ6kSX/eFXYYGq2vVglhBN3zb0s91M0J9JNSQBXvsDLI
         xjh6P0Imf42dx800a29+hZg3GWZSPyWlEYEocFdzQZ21WkuoK0IjtTf9Mq5mnPs5B+3f
         yExZNSADs3wj+nD1HNaKoEbtQtAQ4VR9uMndzG93SDWU1FjfV/QJjtTBGK/qEvo70BwZ
         qFi7H2OaWIR0grgL995HDR6IYOPjY+NY3vEcdT9JVjxUgQzQqj+UxPZL9ySOBci3cKQJ
         FKa+RqKf6/vEsWVnS1vM8l6QBarbp13hShhcyEhbblogamciYCV5aJtL3dSX3qxWlLn/
         bXjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796467746; x=1797072546;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Q8MCCH9X/Vz+e9pi7yIIRGt3yEdh4YV2k7Y/eHT3iM=;
        b=oudfeq3p1/d9jF49uxkcSZdeZuoiCdrHiGz927UzPPg6m2g+jwL5MskGny4UAauzML
         KgvmNqIuvxRkQj2RRhq7zJAHTUkpB4NenaIiLpcFV5hhd5H+B7I29oCmvX7Fm7Ang610
         CabEmKu8/Xu4hlNeWQO8SdKEIWn/5CVOhLn/z5WACECKyVLe0VHMahcb9QHW+8OUbSL1
         sUutJhs2Vcedj6UEFpDRoQZmAmqexOueipOkdlKPM6JZJDIJSb8wiBZrppsoWW/esiO9
         PS/yp+hLfTTpnINOcGTW6O/Z6xOlDwAfMDygfucKgsHHTqwipOuRxVO2WznwcEsLwAWA
         M/6Q==
X-Forwarded-Encrypted: i=1; AL+hErG1p+xezmIGneD3hOeklhmY5BKRMb/oF7WOarQuWtW0H4Hlogtf4rhtZ2JpQL3HD0q4/TFxxOxd23RpWvY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdKJXKnrMemS4jC+WuNdkoa3ay//7+dZ8iaBJJH/fxaIfKsw6Q
	6+mZdrZstOODfzeIdBI3bHcuKY06NnWLLzw5hA84b8JFIYIT8DXnGi6J
X-Gm-Gg: AZFdTZeJ32/FU9iWcq5cSialOlhG7tNxWjQr9JQuJeyzlrxF0kaBi5Tmg9jIQ8ycGS0
	pPUkvqXvmEcHAOOuFQuUCLsQHA5sX8GudCGox5l9DKj2OLuO+RjjcC08+/X3fqcovxV1kdBphpN
	fOHaa446fIxwocCkEhysS+MDyhX+EyGXel+iZLv2YZP0EjjQcvr8XPWsayopMlExExrGd7ootZd
	nKjSpnUad1H6h19CJbY4uu047GTKJEZfD3yvzZi7RSSUXSrYd/FR+6VK60wji/l4366nsMQAxJh
	WASlEhvc2UXczOkAoNomqn7Y9SMa0BQ7V6qgIjq1RB3piJVstMyuTmyX+MbS57BdEcSDUcYbzNh
	jPugGhbC66X/DBJodPxJ6RAJHAidSbkIa9lEp7BQukPueAql8OcPT6zAWAmdiaagTBeleaIGryV
	W196DilWYUa2ponDDLK9QWU/rfS7AMdHJh3un1k4PTV3VnzfMgZ67q4/Oy3Z36NQQkTCPEU6/j1
	v9TVLxx5pXjkA2CDz0g/29jXEd5huGh4UtNdmCEZbFWKEeBsnlpr65wKuoeZcBr5wyWaYJ5rMMI
	dJ0jvmmRC/56mVr5ydWWQjRZP7B+J8kecnlbJqyzgMRRNOu2/bS8KqEZZ3VOP7Y/FA==
X-Received: by 2002:a05:7301:da01:b0:36e:800a:71fe with SMTP id 5a478bee46e88-38751fe5000mr4662141eec.1.1796467745867;
        Sat, 05 Dec 2026 02:49:05 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm16908941eec.9.2026.12.05.02.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:49:05 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Pavel Begunkov <asml.silence@gmail.com>,
	Keith Busch <kbusch@kernel.org>,
	Nicholas Carlini <nicholas@carlini.com>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] io_uring/fdinfo: don't skip the SQE after a 128-byte one
Date: Sat,  5 Dec 2026 10:48:54 +0000
Message-ID: <20261205104854.1207958-3-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205104854.1207958-1-hang.zhengyang1010@gmail.com>
References: <20261205104854.1207958-1-hang.zhengyang1010@gmail.com>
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

For a 128-byte SQE on an IORING_SETUP_SQE_MIXED ring, the SQ dump in
fdinfo increments both i and sq_head, so it moves on three slots instead
of two. It then skips the next SQE, and the dump goes past the SQ tail.

The i++ was added to stop the dump at the tail, but the sq_head++ that
skipped the second half was kept. Drop it.

Fixes: 101e596e7404 ("io_uring/fdinfo: cap SQ iteration at max SQ entries")
Fixes: b59efde9e6c1 ("io_uring/fdinfo: fix SQE_MIXED SQE displaying")
Cc: stable@vger.kernel.org # v7.0+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 io_uring/fdinfo.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/io_uring/fdinfo.c b/io_uring/fdinfo.c
index 46e64b041360..bd7f80474144 100644
--- a/io_uring/fdinfo.c
+++ b/io_uring/fdinfo.c
@@ -125,7 +125,6 @@ static void __io_uring_show_fdinfo(struct io_ring_ctx *ctx, struct seq_file *m)
 					sq_idx);
 				break;
 			}
-			sq_head++;
 			i++;
 			sqe128 = true;
 		}
-- 
2.53.0

