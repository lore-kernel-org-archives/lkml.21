Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036276;
	b=rvI+sWBBuRZSL72TMBebHtPa5T6b1aHDX9k10/FivaOmn0CtGavu6lHGqBFEeFSOxFWO
	 TNfFNKe+XCCnDR1W0QK/W8QBeIJoMPtnb5MjZ19T5UPjlgcXHBju6K3s4a9UwuJmqLFJM
	 e3zCeY8w0yvrbY39kFlPmnMuMmc3BQxjSuoSTdypgpU+NdP0yKtnBnQieqUcQKg2MsR/a
	 0El7CVjJYcbhiV0FYccoGVn8+hIjoheGryGFMULdY1yB8cD+jRiKPrWUvc7aXj5pcI3dn
	 9KV2YeCo5h4Aa1tg3QvPe14LRfQ2l2tnQirQqeo4z792ZNwWbHooEPV3tAR/Wv/Lvqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R6YOyA3bko7LzZ7E38NnzJK+qzQobn6TYQNTWubRr08=;
	b=uUuWWeHxLZaZCUA5xnx6GtVUsJ/fJtXHuMDu069ELhGRGHFYRh/gtyhj01wwHeN7m/gZ
	 xGWysa7qPhrGYHn9UaGl4aXIKyCOcD0pz2n1uLE+DrFnkBdYkjWJ9xZeMuVHrvxH/HrC+
	 K3rMTRMidFloAasXrMdve6fjgrE0g3Df+S87/k4z2wF4jMeFD7kQCYX991XMIXRMGP9IJ
	 aj4eb/Q8JdAK7hZkK9zrGYIkeulSyA+V5yQjbtRYgkHs6On2S4ExP0ntYV/HZ+C36snsD
	 XqV0ft/xMu0ngdy9El66xed8n+ChFTbauvc3zn4DL4XbGK2qlNFbpOxrX4K9YlHyguw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wtu7PWTw;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34343606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:44:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34343606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wtu7PWTw
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e3b22e971so618920f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:44:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797036274; x=1797641074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R6YOyA3bko7LzZ7E38NnzJK+qzQobn6TYQNTWubRr08=;
        b=Wtu7PWTwW4nZs+rRknKaMVFpCpqO6u4uQ1bQ6ZOmIL8ayhTq2F65HUvBZvXx7Vcs4W
         I9df/y0pN8DQeG5X5CcdMfgG+e58ng0pGAobJTIXBYETh+rWcjmFx+aKKt83p/r6cxaB
         LLmd8H9JZbrVUhgZA2bm3eV3UBP34o87BPvi/uWhFPD8lXboeIHhKyWa9fw5zsnqUAc0
         EJSBTgDimh2nZ5E7HESGbRQ8xLIB3pIGtgscKoZlowfHzfFzJxoNVhUZ9cbaa0MrKw5a
         2XwNSjQjXKrRr6D9NKStHMusVcgwCwpkoCUUiQdeh9lSzkY3pzB9EV2a9T2S/3IBRms6
         PlYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036274; x=1797641074;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R6YOyA3bko7LzZ7E38NnzJK+qzQobn6TYQNTWubRr08=;
        b=pQv7aqN8LxX4rHw2kMhUIe16hJClDtqEQCmKgmj99XMEbK6iyA3EXPvie/Ujc50EVG
         b4Vx5L7oAHxRlvG4JgSC+nRLh6aLOJ24RI3KaKvtLPjFe7ZTsWx916T9UYcNjNN4YqbQ
         pbLmY6ZMkZNQS7MHzcKpqanurbSGvNVbqtK0UJak3arqeJvew7ji4zTE7O+g1g2CS+VR
         YkQFmxXHkFptCYYD7GfzQXCQUqCWorvLreK/1TBxf7cwIlt8aKNA9WlF3UrANBegR9wL
         EOsYbKwVloYJ7YhGjCLZjXKE6Nu9tC3gGFNZRd2lgcDLEL7gGGh10w64pwmwILT2gluL
         UQcg==
X-Forwarded-Encrypted: i=1; AL+hErEZPPFmYcHaQ+9O9o2lYMhNMyzVENv1wlAmvHjJ6N4q3FPnV76hyj12QOxyPR7skA3seloRoyL0N9vF63g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjXge/Pt3Sj6erJtP+kDmtUieqD61FczqdZwJySE8O8h/yWBQu
	cKT1S7CWtC+zN5jHdXNsDa8KjpA1etb2JIVKoSj0RFLIHj6jS6jwE6w=
X-Gm-Gg: AZFdTZc+IonrAMbefUE28lyWAbcc/UsBhJ0AxBzfPsZktVsDivj90hysQe4cnSf4LCc
	0oPrWc3YvM0M/VHiB8nja5JspecLRWF6B4bYazA5VM7PuQwAmi7iAXtynQ2kjXGbqgS+qJil8ZL
	oB5GpY5pLgMFGqM90COTt8/Tnh3osMZSHLjS5nqIfCKCzBR0K6Qyn/xEwhVJpQBfkDOdzPDvI9a
	cjI5mPAkBnXbQRcnuaPwUcI0shxArcNDYUUbIx+58NsxVHtuv+hJZdeT/w+BwuRjeOW+3fnsNzA
	4Y+TaGkJ9K8TRHFZlYFsWGg7w3OyI7sV55GptwQ5i8ebik4cUsDm0VOz8R1OvJaEzwXrVnVzQTQ
	76c9+LUubYCrqSlSo4DAUOb82Vgw2JawC/DKGGZsQ+o9xtsze2coKeacIc3cLpnfR/pXM0s/aa6
	YGik0+ATcdWhL9WUCxyP34Ram3hw8xqaJA3x5cYSWsscqWHtqt275IHzAsbTmCIxhv2biMnMkeg
	djR8olNGto7vdstDsIWrSS3NR1ek3YKSUOnJwDltZXM7ybdhIELflpC8BcUx8QH+FTpu+zIzfCn
	+b4guzv9z0Rjd6aHVB6NhtnwEMcKuPL/ew47tg55uqcg6AbM5OoeM50+9pzI9KEPrz54pfhA
X-Received: by 2002:adf:e00e:0:10b0:4a6:bc53:246c with SMTP id ffacd0b85a97d-4e4e837f047mr379604f8f.42.1797036274401;
        Fri, 11 Dec 2026 16:44:34 -0800 (PST)
Received: from gm-5411 ([193.207.133.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm9159988f8f.28.2026.12.11.16.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:44:33 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Qii Wang <qii.wang@mediatek.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 0/4] i2c: fix DMA teardown and bounce-buffer lifetime on transfer errors
Date: Sat, 12 Dec 2026 01:44:12 +0100
Message-ID: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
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

While debugging a boot-time SLUB kmalloc-32 freelist corruption triggered
by an I2C DMA read timeout on an arm64 platform (where small kmalloc
bounce buffers are bounced through SWIOTLB via
CONFIG_DMA_BOUNCE_UNALIGNED_KMALLOC, so dma_unmap_single(...,
DMA_FROM_DEVICE) copies data back into the buffer), an audit of
drivers/i2c/busses/ turned up the same class of DMA teardown and
i2c_put_dma_safe_msg_buf() ordering bugs in several other bus drivers:

1. i2c-sh_mobile: calls i2c_put_dma_safe_msg_buf() before
   sh_mobile_i2c_cleanup_dma() on timeout (and skips DMA cleanup if
   wait_event_timeout() wakes early on ICSR_TACK).
2. i2c-mxs: calls i2c_put_dma_safe_msg_buf() before unmapping sg_io or
   terminating DMA on timeout, calls complete() before mxs_i2c_dma_finish()
   in the DMA callback, and passes xferred = true unconditionally on error.
3. i2c-mt65xx: unmaps DMA and frees bounce buffers before mtk_i2c_init_hw()
   resets the active I2C and APDMA engines on timeout or ACK error, and
   passes xferred = true unconditionally on failed transfers.
4. i2c-imx: terminates DMA on timeout without unmapping dma->dma_buf,
   leaking the DMA mapping (and SWIOTLB slot).

Compile-tested on arm64 against linux-next (next-20261120) with -Werror.

Gianfranco Mariotti (4):
  i2c: sh_mobile: clean up DMA before releasing bounce buffer
  i2c: mxs: terminate and unmap DMA before releasing bounce buffer
  i2c: mediatek: reset hardware before unmapping and freeing DMA buffers
  i2c: imx: unmap DMA buffer on transfer timeout

 drivers/i2c/busses/i2c-imx.c       | 18 ++++++++-----
 drivers/i2c/busses/i2c-mt65xx.c    | 41 +++++++++++++++---------------
 drivers/i2c/busses/i2c-mxs.c       |  9 ++++---
 drivers/i2c/busses/i2c-sh_mobile.c |  6 ++---
 4 files changed, 41 insertions(+), 33 deletions(-)


base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
-- 
2.25.1

