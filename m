Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446992;
	b=EB6IVFeNxIugxNvFrkRk3ZtMkfps/M1tV3fmB1HU5p5rn6qUdiNOV0j2gxRXuMmKNSR0
	 rxpx0yI5Dr2yl3f9Fzyjleap9B9wxBkoYoFZB6qLxwfePIgM2C/nzMKV+Sx101/BOGMLT
	 PelJuNUexSqPRvU28prnw+El3evzKXgS5jiC0tLNbVndfFbP9lSUNNZXT+VeHdW3fGeHX
	 CSDnsLwyHeXgLxTOUWjYwljFn0klWGRe72KhqQVTT6/s49fDNJsYJ0U71iAj/jrYHhOHM
	 wMUZBPYYdnFTe2RXwrJ+5/6DzLqmluSeUeUQLcS8OVpPOTgk3Fbx1Ja2+BGw97ku7XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CgfjJEwIVVh/BAf2qNW3W4b74xE4409P0B2z9oVSQ+k=;
	b=kndTn1ooXcoh80O/v3Hr2nVQ1n0nWC6X3Q4ImiIFM/lODrNaSkOQIPAHnGXJlXkdCA/i
	 Wqytwj/OpTrDZnJXJZbAhaufuSNbI06fT5uofRNxBLTlcqjvHLTi5LwHgsnnqBF/Yf+1I
	 3q3Zu40ZgjBBQ9DX+3FDZzZI/UUa9FaUxB32GA0TjmpLD3W16huMKSgPjC4v24fMG1mZ+
	 IlOYUMjuMFzhV4wDPn5LaAjX92udVpj/juzsp6yq182cjr3bSpJvppp4/EAmnxrDcIDhs
	 VgQLA9JYN0SoXxFgADi4QlEwpJlFtWDQR8Uiq4D95crtNaowVUGEWDI6sl8KPyMpn8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=LlLNwUJu;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 479AE606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 479AE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=LlLNwUJu
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so3235792a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:36:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1798446990; x=1799051790; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CgfjJEwIVVh/BAf2qNW3W4b74xE4409P0B2z9oVSQ+k=;
        b=LlLNwUJuGqg+Y3rQjIKV266T5vkohrd5UoLuS1HGAj15Oq5jZXhFpFilWo7SMF6AXC
         2f/Zg8+iHjl54calQobuNaIwoIw1IpXg1tkBPKmQBysZL3Dx1wg69FYKWxFtZh4lavxx
         EuT1C+fpMkLDXrxPrGeXtZpM7Cok4XAef/I00=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798446990; x=1799051790;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CgfjJEwIVVh/BAf2qNW3W4b74xE4409P0B2z9oVSQ+k=;
        b=gGtHfyb4UXlALd2s8yuzsWj8ladTo3M5IWM/pR2zKyoEQxVVMYNgaVnyHm3JWlvWY8
         WrOHB2ngnw6tuUm7nPWa8W7oh+QGnMkX13BCrkCyjkmRbbKEneIX10i2HTkyzJ8ZX8XG
         Xjlj+VT6/Fw+94ryQ1P1vD8ceEOsX1GMf+ECUZD7lzTVq0zIupmVrIGYRYvCxMgTu3OP
         Wp1sHLAn+2Pzgo0OJ+Ss/E3wlQf4/yKVqa3RlvZ3ONe48nHFKspFgFCiZlHHhvSaq+XA
         hxqImpc9qMcxeMTBWfricxUs0mwVAGL1+xAqYKHQJFH/XukPQahNCO+bO+uftKlG2qqC
         CBTg==
X-Forwarded-Encrypted: i=1; AL+hErH+BfMGgEfM0oNte6vGe0VLS3Sv5/fP6tdHd6NsS9BhJjKrZXie/iy+rclCGVrQ/d1AQGE3uMmo0LLilGI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2vMeWlanafvkU2sjHMrWlnZAKPVgjT/Zf9eQH0887FSEYw1/w
	N1LwOheZkCdC8hrlz0pw2KuzX0kmbUym5Cs1MKwce/t9w/leL2M9sBrXFe56JkgA6k4=
X-Gm-Gg: AZFdTZcjmjHHQLv7i7Foc4p6Hern84iEAQMTZ57Or+msGIXMM63W6K+45QO5Gy8HVtM
	7YkNOD2fzuEyitwhnOmXqLEe5dGYgDgrTXQDah6aUqVjz0bwcX/T7zgr1razW4gG785GAJXZK6L
	UVa5nfkfxClBkq8SXLm21A6GOsTMosa1a6Og4gF+gU3g0t9yMZdhL5ij+dqyr2sr3AUaUI+RnEm
	KfRnAOsbRWJkkgvyTGTiw5lkhltRCUQRyHcwy5i38fLcvUWhL0zf5XqPkIAHqwLTFlc5JKlcQ3E
	Ms/YMfjIuMasYbvOcDpnTX94XanoG4BhPRM9FFzRyAZKQzzo6StZJQkjS15DhgbA1DkOnGOo26x
	fz7wxmdTM0GM04s6wfmAp2jmehAasJczKruSH1vbuTrEQfEpP4hyuiRAmvv+86m9RhdbUKv9XPP
	+Kz2CxuBDaztOUYL9R6uqzXpEztkjoBETbnZf8DMF6JAl6A7/6a1GYn76PXOttI8Q3UHlR0q1jp
	lqb4aRLmRdhUzDzipcUe2z8JOTr9w5yfa7en5V1znnT3t8lN5PLnUWvjoTqAxUZ+6SuOZuVok96
	xBk3Iwt6iyYY67FwVILbHmOFhpTwwhVNl5q5Xcl6jb10eVpiEaKSN1M4DGhTkR5iLh8EqKSE2s0
	LkjJNuJfD
X-Received: by 2002:a17:90a:d88b:b0:3bb:b46f:3421 with SMTP id 98e67ed59e1d1-3bbbb7c3679mr15863653a91.36.1798446990542;
        Mon, 28 Dec 2026 00:36:30 -0800 (PST)
Received: from fedora-up-w-life ([146.196.32.77])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm20139921b3a.37.2026.12.28.00.36.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:36:30 -0800 (PST)
From: Kanishk Rathoria <kanishk25249@iiitd.ac.in>
To: Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Mina Almasry <almasrymina@google.com>,
	Alexander Potapenko <glider@google.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kasan-dev@googlegroups.com,
	syzbot+0be490756ab5ac6cbbb2@syzkaller.appspotmail.com,
	Kanishk Rathoria <kanishk25249@iiitd.ac.in>
Subject: [PATCH net] page_pool: fix wrong KMSAN warning for new pages
Date: Mon, 28 Dec 2026 14:05:32 +0530
Message-ID: <20261228083532.666909-1-kanishk25249@iiitd.ac.in>
X-Mailer: git-send-email 2.98.0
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

page_pool maps new pages while they are still blank. For
DMA_BIDIRECTIONAL mappings, KMSAN checks them and warns, although
their contents are not being sent to the device.

Mark the pages initialized before mapping them. KMSAN already does
this after its check, so only the warning goes away.

Tested with netdevsim pp_hold on a KMSAN kernel.

This change was developed with help from an AI assistant (Claude).

Reported-by: syzbot+0be490756ab5ac6cbbb2@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0be490756ab5ac6cbbb2
Fixes: c153da399354 ("netdevsim: support devmem RX and TX bindings")
Signed-off-by: Kanishk Rathoria <kanishk25249@iiitd.ac.in>
---
 net/core/page_pool.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/core/page_pool.c b/net/core/page_pool.c
index 1d97e1028..8827a4ca6 100644
--- a/net/core/page_pool.c
+++ b/net/core/page_pool.c
@@ -19,6 +19,7 @@
 
 #include <linux/dma-direction.h>
 #include <linux/dma-mapping.h>
+#include <linux/kmsan-checks.h>
 #include <linux/page-flags.h>
 #include <linux/mm.h> /* for put_page() */
 #include <linux/poison.h>
@@ -553,6 +554,11 @@ static bool page_pool_dma_map(struct page_pool *pool, netmem_ref netmem, gfp_t g
 	 * into page private data (i.e 32bit cpu with 64bit DMA caps)
 	 * This mapping is kept for lifetime of page, until leaving pool.
 	 */
+
+	/* New pages are blank on purpose: the device fills them later. */
+	kmsan_unpoison_memory(page_address(netmem_to_page(netmem)),
+			      PAGE_SIZE << pool->p.order);
+
 	dma = dma_map_page_attrs(pool->p.dev, netmem_to_page(netmem), 0,
 				 (PAGE_SIZE << pool->p.order), pool->p.dma_dir,
 				 DMA_ATTR_SKIP_CPU_SYNC |
-- 
2.56.1

