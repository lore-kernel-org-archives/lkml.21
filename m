Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796707803;
	b=E3yLNvdxG7UYP4FEm1r2fqdk1t9MCZadIoRYLiKuUt2Yy2OwtTeszKABaQbQa3o+1Wtu
	 eZsYn4EffdqWD9ow9oiEnAZxHPyIJP99COZOQjkKvqwo2KSEaEKaicyP0uLM6PRca5zE8
	 hf+xndJJCTLQWI4qUBHQ/hQbKMP/NHV+W0o/9kPzb1aGZrKBjZLshmW/Po3v1msQ0Ea7z
	 VxX+D806vWOrtAnfKUWiAeKhwltP8cLxEh7a2Bi3SSSlZYuvlK68ovVq/pHLv5VOZFsn/
	 KCuHTaZgZgkGzolh11dU6VQPnCIAFkFpm5E+4ngT/UbsBeKz0pLA4OeOBRgIsM7gDLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796707803;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HUXUif9xNFYUYzaOFeO4+UBTCmgWwDeGP4K0R9YA36g=;
	b=qu3AxaIjHdLO+fbId0O0Y56VEt7yAURJFSkdcmkxDWnuxBTS7KlhncgIXDxetO9KWlFK
	 YRFbBq2rnUnc57WJut3vDZFXxbLSYwjpU7REHGy3MQee/tRGXSM0ZFEyJXmxMTuegqa35
	 Ovm28T/DGbolbeKiOfqal/KD8n3CfhsR4r3mIzDXVY/7aNRw/bAT7Fknv3DdqFkUj9pX0
	 FcDImCQLOih/QPybPi4zHNeg7uZ14oz4q+zNnkfm7eWsIjF5IX+VsWpILqvmHB/Xp8Upg
	 bBzMExAc41MdUKnyov4fmJ/JOJnphWWqhfLdpb90vD2ydet0YgJy7fTLoohiHQjPTlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=aOvApkBN;
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD36606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 05:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CD36606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=aOvApkBN
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796707800; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=HUXUif9xNFYUYzaOFeO4+UBTCmgWwDeGP4K0R9YA36g=;
	b=aOvApkBNWmRLmlMpCiZjoVsUeXHgCQWBbHj7qOdBItcIJ5CTn6ToBUOpHbFkgUO0R1yG2LIxWuqZA06Qc+kOTjOId3YAhdxRcxqRfnc0/SbSF6VTM6iIT7A6wAX6r0Xd/3zRQRYQ6nFEmZ89JWQ0LIX2gBN50MEcRnxWzb+YvLg=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=12;SR=0;TI=SMTPD_---0XGfixNv_1796707798;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGfixNv_1796707798 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 13:29:59 +0800
From: Baolin Wang <baolin.wang@linux.alibaba.com>
To: akpm@linux-foundation.org,
	david@kernel.org,
	hughd@google.com
Cc: chrisl@kernel.org,
	kasong@tencent.com,
	nphamcs@gmail.com,
	baoquan.he@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	baolin.wang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] mm: shmem: exclude swapin-error markers from swap usage
Date: Tue,  8 Dec 2026 13:29:41 +0800
Message-ID: <d170c41d98620f40ccfdf7c59ac577eb520bcc94.1796703590.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796703590.git.baolin.wang@linux.alibaba.com>
References: <cover.1796703590.git.baolin.wang@linux.alibaba.com>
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

shmem_partial_swap_usage() counts all XArray value entries as swapped
pages. This includes swapin-error markers, whose swap slots have already
been freed, inflating the swap usage reported by smaps and smaps_rollup.

Count only values representing real swap entries with softleaf_is_swap().

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-4cc5f131-bf0e-4e62-ba50-77624c312f3b
Fixes: 6cec2b95dadf ("mm/shmem: fix infinite loop when swap in shmem error at swapoff time")
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
---
 mm/shmem.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index c1f6e330bb45..43950f087701 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -1286,7 +1286,8 @@ unsigned long shmem_partial_swap_usage(struct address_space *mapping,
 			continue;
 
 		/* Account only clamped range as swapped. */
-		if (xa_is_value(folio))
+		if (xa_is_value(folio) &&
+		    softleaf_is_swap(radix_to_swp_entry(folio)))
 			swapped += last - first + 1;
 		if (last == max)
 			break;
-- 
2.47.3

