Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989736;
	b=vHmoiLW5rhwVyh3p3tzS5R9Uaxf5GMa5Hh+YtxgbkZbF8Md5GWqAzc0XnGXrwUFGbjfc
	 /Zr5R33pdGSjzdkvSZlKaDZFdrUeBkTV4+CroryH5AsrGmAg3YXNLSaMRa99k//Coea7h
	 0978PQ3JU+E9HmHJfmlxyfyjVkDTzMrcWTnnWHh9eojA2c+LY3JbTylKhi3sNLt+buMGZ
	 K4YOmh4HyqurAYqvi+1g0R4Vz2oEsb1CqO+rRZiYl7/3MJCGX2R49y325a8Uzu3C9B7Bv
	 zkixAV70xC6Ag17U8X+EPwT5+FNdIyQohNwZw0xNN1PPFp2C94UuEGdk2krUCUnEMpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=arWsuOROKbX7m8rXUofw2bVqmOivYDvj2+lsBPeD7oo=;
	b=l+HPymPyAtTySIuUoZq9PcvyLiow8m6S8mAnFV6fpqUNsMsYc4ERnw9prUpXb8qaEVW1
	 QyHRsq/tBU+MyS1R4mVp5/wDpOjTXYWpnGUCuBv1Jz/rzrSU9Vz+PEbkrfR16P/UQXmrp
	 8EY1PEuMuGFkwdRnj635XBNAxIOeAU7ZaXaxP9f1LHIN6J28iUJAVe7MgJzaEbxTQVnGe
	 4kvkwYmvdtB2O958U/gmr5cx7Sz2mCyGUPseBVLEqdpQLdyV3NgKduUq9eXW7BGRszXH0
	 iYE5NK445aijylY5aEEl1uUcLL5s8VqEmg0XkgU7v5QfgipLGWj4EWsfAbu4GqaFuDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZfI0bQz;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB88606A331
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:48:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CB88606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZfI0bQz
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso466186f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:48:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796989734; x=1797594534; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=arWsuOROKbX7m8rXUofw2bVqmOivYDvj2+lsBPeD7oo=;
        b=BZfI0bQzh9BNzlRXMA9eA+SRH8MfDPwJU3pzk+aIjSSTMdQQqdgJJQdHfHbcUIiRaF
         oGfyIsISqzeRls1Q0mWoJrzcMCoAPiYguOTNt85SaAwneJLpI4tfkk+2Ef27uL6Tr45P
         1fS3P3e2QfCcLp81hLhvDywguo5+qcu8/sxWdykKbrj5Bj/w8Q0jQtNrTL24zC46D8S6
         j21u68GSzHV+xfTlKjOoUMNDXSqs0vbrXeGSmIuYpz1M41v/RnahvkrWOec7nhQveWx5
         hAF//UefERZAd8u1ZJIaXN9jyVOe4yJ8hWKH7IWSd3czEs9KHz83VhbGZHNLEWeGcf5P
         GzgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989734; x=1797594534;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=arWsuOROKbX7m8rXUofw2bVqmOivYDvj2+lsBPeD7oo=;
        b=HEIRGEI+kffjvAnzBLzZQIScBWukrqTOn4+eiUSLbfjM3iJondazhTndqp5zNzZRke
         njhDyI3wqsJcexWZE0lvcchN+WKEput/TgfpTLX1CKkmq+MAtf3+ZnRXOVQxPSrZ62OU
         3LTOVt+IYpx3Uu0yioQr9+WMaSu7utKmqg/CUIW+Xv+7iIxlldHX4iU+PQjM9uj7nAtx
         cGdPFAwUa0JKHOj4P+DQoQBuXu5bm5cgB2HxST23PKJG3ESpQDVm5sW3GRLiBmXUIPjN
         NVJHdGBNfcltVah87YTveWleOKzELsBTpz3H42ol72ZiaffTflaX4qrFtZoPReimNbUy
         ZMGA==
X-Forwarded-Encrypted: i=1; AL+hErGZoU5n4BmGEVWwnV4o2haYSX6oLDAEXgoLPeVHJEOxfjBpcYfbawJEmWZBRB8n5FRWL1M5XSOStljCACI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMFArbSQO1lc6urP7uZ7/78ahp8oJmZn/+eVYcoXxTrQLtavdb
	tjsdvlAxuVttwJP/lOITZ0aWw7u2AWR2y0O4nzvh2osmxN7/Rqp3KKFH
X-Gm-Gg: AZFdTZclJluzRVcpnQHeVnP/U/SUhq6X0dFtUISvQQpno5rLnzxCkUAV8UnBxj7fkE+
	Slxmaf5LI3UKC3czDF+pndgB6KvYe1S8fCSnLf4baVg8pyAB3qx7PiFfBt+kF/6f31/U+qW6KUF
	DiVFQRwEgONbFLG4Pzk94tzupErIkIr0epZNQ7IYj/wBebRCRKspEE0tOJqj+veGXWu5TT2LZUi
	lGeoE6tFxQaGTT/SWon1JlJ8hmSuRreAw+x2I8W71BkrDldpn+xgIV3R3f4URoWfRU+5lYc5eR+
	fFfgAZv8CeQH6Jm/qvHG/qEUuZEW2E16bLmNXuBw3u4CcdJ9J+rGBHDIx4kI1bf6V/1KzP/4dhk
	KSz9oyXJc0KbO8dkIEbPLGPrMbyOmhQjT8LAnMsPza9GMx2WUqsZV5zMJVOTuSHvssAHtbuVefO
	+3sSFrl+K/9PG045EJxSijY6yVK+F6s61hWuCFlXqmxgEdG4dyvN7YT2u1d+wdauC3tVpLVEvwR
	nuEoSPCZKPakN/tfPDTSpQxluyPZHLXSH25tRSo4rMWHKuR9UwiM9D8nT8ZhU4BFDSSvNQw7kEL
	HqyhlW3J2XnPJ3lePAnYp/JIvzSSxYTCPezXZdZ4dmqM8ICygmbsPA==
X-Received: by 2002:a05:6000:420c:b0:4aa:d196:f329 with SMTP id ffacd0b85a97d-4e33ea6c37dmr3556337f8f.27.1796989734199;
        Fri, 11 Dec 2026 03:48:54 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f8b85sm4809992f8f.2.2026.12.11.03.48.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:48:53 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: richard@nod.at,
	miquel.raynal@bootlin.com,
	dwmw2@infradead.org
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH v2] jffs2: reschedule between the data CRC checks of an inode
Date: Fri, 11 Dec 2026 11:48:52 +0000
Message-ID: <20261211114852.3803169-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The first read of an inode checks the data CRC of each of its unchecked
nodes, all in one call. On an Octeon board with an 8-bit NOR, a
46.6 MB file takes 13.8 s of kernel time there. Without kernel
preemption, nothing else ran on that CPU in the meantime: an RT
watchdog thread missed its deadline and the board rebooted. With
this, the lookup takes as long, but the watchdog, the per-CPU
workqueue and the other tasks of that CPU keep running.

The data checks used to run in a loop of jffs2_do_read_inode_internal()
that called cond_resched() per node; commit df8e96f39103 moved them into
jffs2_build_inode_fragtree() without it. jffs2_get_inode_nodes() still
reschedules per node while it reads the headers. Reschedule before each
data check again.

Fixes: df8e96f39103 ("[JFFS2] Improve read_inode memory usage, v2.")
Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
v2: Fixes tag; the message names the commit that dropped the per-node
    cond_resched() (sashiko). Sent on its own: it does not depend on
    "jffs2: check the data CRC of a node in RAM, not through point()",
    the former 1/2.
v1: https://lore.kernel.org/all/20261118214045.107562-2-orgads@gmail.com/

 fs/jffs2/readinode.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/jffs2/readinode.c b/fs/jffs2/readinode.c
index 1caabff9d..724b3a585 100644
--- a/fs/jffs2/readinode.c
+++ b/fs/jffs2/readinode.c
@@ -39,6 +39,13 @@ static int check_node_data(struct jffs2_sb_info *c, struct jffs2_tmp_dnode_info
 
 	BUG_ON(tn->csize == 0);
 
+	/*
+	 * A large inode has thousands of data nodes to check on its first
+	 * read, and a slow flash takes seconds over them; give the CPU
+	 * away between nodes.
+	 */
+	cond_resched();
+
 	/* Calculate how many bytes were already checked */
 	ofs = ref_offset(ref) + sizeof(struct jffs2_raw_inode);
 	len = tn->csize;
-- 
2.53.0

