Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023751;
	b=T0DlNsVL/gboAjM6Y7rVeWT8mas3cyWxEuYcjMQ4hLkoZ1pmHf47qJMnGoSwGaIp4Xm6
	 ViiuleSUD5SU55P3YVk4CqU9TnAiaOyJXKZUKWE6IqsoSRqaCVVdYGK5kDdfJIKzmzH4+
	 hJCV/n9v4p+SMhEyHLA1ZVQI1vSBAe58H8yChcOgMlu9gaSuBLmlUU1onyKmXoESjxDPv
	 uRZWDAjVTv5KT21db4j7SLDNuxjHDMgVi+ai2N0Q0pbhPzuIYhPwDyFPpI28zbe61WBEC
	 XiVQuhbuY5evo71CqXrBeyhb/EyOIDi+xj0iBrYS4fbeDcmLKi5VUhaNt+CK4kNZUhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=itDnT2AufSzDRAbWQLuHNrYEQhUapYEjGJNFGixX3vE=;
	b=4j8x2JNkysD9QMjVgY502X0zCX/n1VOF7LOXj/rbGCkTrC0dFD3Xkwu2nkjyzf3FTn98
	 WyVw7X2HeygXvHZnxdNa4pdBTuHN/C98hiKcPU9M2xOr5je4T2dYHyX69KtrDVfJnR4OF
	 ovWyuHX4ik2MIk/bUucGdK+LkzRmA1Q5XYQ1l3Df0NrTDhLovm9qDlnaNBUXXy8N0zdD3
	 4tzsq2MYcc0upUMW/3oIcQy2jrqmQ0pq2YGDrbRn0PLN+iyZETBdXhu3NO4s7UGBbtLYw
	 XLe+OZmV0xoWXC4LofUQxcbhAtNKECu70rhF4OvltmaufHhweTPknyujlxMLSpbwyKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osqoe31X;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A524D606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A524D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osqoe31X
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0621eec70so72650125ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796023750; x=1796628550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=itDnT2AufSzDRAbWQLuHNrYEQhUapYEjGJNFGixX3vE=;
        b=osqoe31XmAhHJ58aDT8m2XmAJcxsu+wXkUPM+c/uYrA6ZhBav2Vkg5+EFfGabaqaMb
         TTkdnYyUCLt9B0PlX6nVMdr9pFwPjW86zYqrxbE/rOA56VOpTP4fN5JVqQrWSG+JdriC
         tQ5jhTokBI7CPvN4SHDC86xHe32qSw3TxeAAq+w/hxIS4TdcHtJ0WRsHAlHBu7rjDL7d
         icxKy+YvY0WbddHs/+sLw/W7cTunhseC/nZOvTOqqIVbsga+lnhJJ2b5Hxz1hoqLxBQQ
         +UK0uLakmLLc9+1F5bDc1evxS/U64KFK9VzYv3TfJ7502BuLw+X0ScwafKdftslHVEV6
         cw6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796023750; x=1796628550;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=itDnT2AufSzDRAbWQLuHNrYEQhUapYEjGJNFGixX3vE=;
        b=oA906gbkW9PO5Xw+hMZsfbJep8hfNpStJwcgZrqDMjJNSH7zYhwJ45U+8EvumhQ8c4
         +kLBR8Xw5DIE1YzmYZbQlRXro0jEeE7zjnBj/VH1nk1uPanDG6fTs1ppK0xeLE32XDT0
         USUs228OwYWP/sRPmxRrLvOaDT2vlPZDgIO4mi/U1TllYUf6bDpCUwXwlrjDfOx/PgkS
         UC2W56BDcRJtqWzgR9x2YIunDJ6q1yyRzUXgWQheHCH2MyJO9K+xnTj3NpyJgLfIL6MI
         qdyH6imgJ/Zv6XDAARebDJjOOxuyOObKnLIkkh4SH0Y7qRI6DKU4Axqo0ASoncIknrFK
         caJw==
X-Forwarded-Encrypted: i=1; AL+hErG20q9rNqrnUtP7DXhVQdbEp4RkKtxiD/7lJZEtXbRO3+pwAM1B8kqbJ3TVJx57v/Lz197x5LVEag43oGs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NWUr0akihEl036y8Thv/Dk07xxW84cqp0hZ0zPYKJd2R8HWk/
	aWJGh2nlZ6rrd0RH8O3BIjlSaho7QNSW509/HA9FvsO0iDPvniUcA5zv
X-Gm-Gg: AZFdTZdIHVaQf5d+yKnf93KfqtIlw4Dod9xqfkm+6jLYFtbVJXpDLST0Kw9O4yJATs6
	vA6C1DT8PmSzi6du5wjltJoYdABT41pZExOS6uL6AYWGRQWRmynNb0FQ2ZeWa1GWcjGmI92YBry
	QS8a+zZiss2p0PlRuz6UKup24krx6eC3P5/4pdCOj9X3JlwxcrCyiauXFGwoBKhS8pksHWG6lJY
	l8/xyH7YrzyMFiGks0fE6CPig6WyirfgPLQi3yOJP4DECBBLG6hrLu+SCCqFGXIOM0dhVXyUuJn
	9tmpcOdDqBpJyCq7yQBov3w+9VKs8bqWuXYq0+53nc/ubJ3HXnBiixEQ0+yYeKkbzkV+8JYXd5u
	+6l2NZ4wN5E0Fpbt8Yf+Fggsi+VK5/bm8QF5mH0OE2jzAwMkFvreIY2c2Mbiz1GreM/DGB3OPF+
	QoNdOXMae6IsRNq8Irg4fLegihsQk1v5WTvwBZqWzCmzTEQpMyEGltynanWu2uxg+BACHo4tZzS
	sj6ViyLYAfq7OQt5l+VggUeghszd7yGF8UaZPi1S6015LBhb+alHI9uMDBHvp9enZWc4CeS+X3L
	DHa07GVPXSPtramaUTlBnJoRUU+Pz+mDVVpAMv20YIjyVTG3B1So
X-Received: by 2002:a17:903:a8b:b0:2f0:42b6:eba8 with SMTP id d9443c01a7336-2f042b6ef73mr330952395ad.27.1796023749929;
        Sun, 29 Nov 2026 23:29:09 -0800 (PST)
Received: from n37-098-250 ([121.30.196.194])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04ed9620esm155304885ad.26.2026.11.29.23.29.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:29:09 -0800 (PST)
From: Diangang Li <diangangli@gmail.com>
To: axboe@kernel.dk,
	asml.silence@gmail.com
Cc: io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Diangang Li <lidiangang@bytedance.com>
Subject: [PATCH 2/2] io_uring/rw: honour RWF_NOWAIT when a dma-buf map is missing
Date: Mon, 30 Nov 2026 15:28:37 +0800
Message-Id: <20261130072837.4191677-2-diangangli@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261130072837.4191677-1-diangangli@gmail.com>
References: <20261130072837.4191677-1-diangangli@gmail.com>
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

From: Diangang Li <lidiangang@bytedance.com>

On nonblocking issue, io_attach_dmabuf_map() returns -EAGAIN if no map is
available. This happens before io_rw_init_file() sets REQ_F_NOWAIT, so
an RWF_NOWAIT request is punted to io-wq and can block instead of
completing with -EAGAIN.

Set REQ_F_NOWAIT on this path to prevent the retry. Requests issued
directly from io-wq can still create the map in blocking mode.

Fixes: 62e4bf5b25d4 ("io_uring/rsrc: add dmabuf backed registered buffers")
Assisted-by: LLM
Signed-off-by: Diangang Li <lidiangang@bytedance.com>
---
 io_uring/rw.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/io_uring/rw.c b/io_uring/rw.c
index 3ecb842147a4..6e4e8fbc9ff1 100644
--- a/io_uring/rw.c
+++ b/io_uring/rw.c
@@ -368,8 +368,16 @@ static int io_init_rw_fixed(struct io_kiocb *req, unsigned int issue_flags,
 	}
 
 	ret = io_attach_dmabuf_map(req, &io->iter, issue_flags);
-	if (ret)
+	if (unlikely(ret)) {
+		/*
+		 * This runs before io_rw_init_file() sets REQ_F_NOWAIT. Set it
+		 * here for RWF_NOWAIT, or -EAGAIN for a map that doesn't exist
+		 * yet punts the request to io-wq, where it will block.
+		 */
+		if (ret == -EAGAIN && (rw->flags & RWF_NOWAIT))
+			io_req_set_flags(req, REQ_F_NOWAIT);
 		return ret;
+	}
 	return 0;
 }
 
-- 
2.39.5


