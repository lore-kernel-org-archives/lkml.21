Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652798;
	b=GjVCkLPYJ+kK2Pb+WfpfWvZHjt4DnNFgYlpTbkrh201hBWslfjyHni2kBjYk64FZBvSd
	 Uyz2q1ItgmJcHVeOPt0qst0Z8NxgIU7O6ktqQO+1CAz2qGoPFlNzjvzo/L5/lsYcX2JXu
	 efeBD0VK31udzWpKt44DoMsnryjgcVmM2C2LOEOxmTYofnULB+f3znonTeVApTFdA24y8
	 io3N8df9vr0IVdUpyXMOtn2zp8t0ULCe42rtgjst3dzr4sxo8dRF83zX+RFees5kw3rwL
	 Qp6Ao8TT97dGAn6sn7LWPzGMaqS/CY0WLAUGZ4KXc1+87q8tbXZiuDQD4d5JW6XJILQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hb/dBXxx8Jd7I33lzcXqJmIPheKCcvVYsG1ZsbXytzo=;
	b=KrwQMTjZ2ooOgL/Te461AZMTaBVH6HeApumD2cI9eAaUf1qDXHSLuk21+p9FaAO8xLdL
	 Gn0uN2h8fd/8IYX8wbBq20DHvAtfF+QlPaM2Ncz1HaCEisMfIycu9wnZnk4r+t98TQDdi
	 1OmJZwXtLfasaeVxdWZKxQvdOxaLJbPFQakreiUXEvg4yg34AdHuMYSLi9iiOVJiUKzCl
	 saz5FGguY3glhB5mM1eeiSA6yeywknw5455l1M5RJT9qFwYEWfTZCcU1rEWE/gWQbD+12
	 9VLUtUzM+vYnPjJuWZ0BAGOWzhG7hNdkJ+vFTUAXgi6/1i1G6FsdRLQ5fCHqssR7YYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WiP2kVh9;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41242606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41242606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WiP2kVh9
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c5269b18f50so40336666b.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:13:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796652797; x=1797257597; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hb/dBXxx8Jd7I33lzcXqJmIPheKCcvVYsG1ZsbXytzo=;
        b=WiP2kVh9w4FzDUlq5hg9papAvESpzyXFulylA0kWtw/OgUtDeD6TxcrNPLrrD/1+f8
         LEAydRt6KAM7OH2PLEf0BA2LEi2P/oYWQkt210RLzQI18MDmJdYeHD1ghEqKby6y9ifS
         wW/AuYR4iHCKH24BEzjbpl5GNsPjvvZ8IqcoKGX0GJhCYxSEJ4ScpQ2OQHN3RIb37ndl
         pYeQGy4QtiM6hs/epA7t1sPMXY0FN3kE8CO9XgaXw000sMCH8d0fv5JoOT+GgXJg4Mnu
         x71pD+ufW6iJYJOo9PwqLMV2GyoB6YTnJ1nk5COayePrc1qBYVZEBe9vrQ9jbd5CBY65
         h51A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652797; x=1797257597;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hb/dBXxx8Jd7I33lzcXqJmIPheKCcvVYsG1ZsbXytzo=;
        b=UeMBeQbuZQ0N+691NHsJAgoA0FNTgk9G1PX5sPuB27kRltgE8hFkI6YJpxXbU5xSt8
         QqVxjT+gvhnSIXFRD46pN/tUL53RdOG+hLl9i50eyYv5W4wdKDBF09yGpCRIrU7kaLs5
         QA9bmrhGSHhyjaZeRpuBqe21xia4fqh0SFbrMw7b9jnmT9JMqq+74KNeyK9rU5WEsjEu
         m3ut7rBD+xhzXVH8I+vFqmfIh1QsCwb9iog/gohXe8WGM5cIejHHuIE2w8HArcJgKuzW
         gofmiubO/HgpRkDmE7NYzlQreD1O/c94xH/f+D3DEP/N0Jc01hoFnQFRWU0bBbwnI0jG
         UciQ==
X-Forwarded-Encrypted: i=1; AL+hErGf/Ac6oopjQfHo4CKuXV+X0uu2xlNDzVaPzoSIX2CXg2s7HNtdv/vQdRjD9nG/r7zg46bX5wzaZOs6Hz0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/Mx7y+LlZHYU2D1wS0dYkMMspBq7AEdYVd0P6AoTnreZMheSW
	RA09bi3clAJMQtKwmYpj73UO7J5H4eLFQVGnt3VbK4PX2sUG0Gisom16ppJ1d0Y36zrZx9SwBkk
	sfbi1IKeILwEixqz8X3l1VFJ9NLe+Bw==
X-Received: from ejblz5.prod.google.com ([2002:a17:906:fb05:b0:c50:acd2:1dde])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:60c9:b0:c51:c6e1:3cf4 with SMTP id a640c23a62f3a-c5261ecb436mr676115666b.6.1796652796319;
 Mon, 07 Dec 2026 06:13:16 -0800 (PST)
Date: Mon,  7 Dec 2026 14:12:54 +0000
In-Reply-To: <20261207141258.4085122-1-jprusakowski@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207141258.4085122-1-jprusakowski@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207141258.4085122-2-jprusakowski@google.com>
Subject: [PATCH 1/5] f2fs: compress: avoid sleeping in atomic context in f2fs_decompress_cluster()
From: Jan Prusakowski <jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: Eric Biggers <ebiggers@google.com>, Daeho Jeong <daehojeong@google.com>, 
	Hans Holmberg <hans.holmberg@wdc.com>, Yonggil Song <yonggil.song@samsung.com>, 
	linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

f2fs_decompress_cluster() can be invoked directly from bio completion
(softirq/IRQ context) when in_task is false. Passing GFP_NOFS to
fserror_report_file_metadata() in that context can sleep and trigger a
scheduling-while-atomic bug.

Use GFP_NOWAIT when !in_task, matching f2fs_sanity_check_node_footer().

Fixes: ccc6436abb84 ("f2fs: support to report fserror")
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/compress.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/compress.c b/fs/f2fs/compress.c
index d0e989254ffe..ecaabc19a98c 100644
--- a/fs/f2fs/compress.c
+++ b/fs/f2fs/compress.c
@@ -792,7 +792,8 @@ void f2fs_decompress_cluster(struct decompress_io_ctx *dic, bool in_task)
 
 		/* Avoid f2fs_commit_super in irq context */
 		f2fs_handle_error(sbi, ERROR_FAIL_DECOMPRESSION);
-		fserror_report_file_metadata(dic->inode, ret, GFP_NOFS);
+		fserror_report_file_metadata(dic->inode, ret,
+					     in_task ? GFP_NOFS : GFP_NOWAIT);
 		goto out_release;
 	}
 
-- 
2.56.1.915.g69d5ec7298-goog

