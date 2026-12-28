Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798445406;
	b=kVWrgx0o9XLlR8eQEYA1qdT4K56J8fdhCncwj0Hf4JlFw/Bk5+FTDZP5FA6FIgGS1Z2v
	 zHY47ET9skriQoSwKV+AedFwwl/iUt3L2nG8mpLRX8rd8Sg4c+pz7Ytr9Cy/O6en4SiXs
	 PQAcG9cduvbLfFMvFQUBOnfKfTHV5h/A9cGtMjhOscArfb2lgVMrkzWwXjO3418fCS0uG
	 DneGXrbXcWYhugnS3FbxeJjgkX4iz+AqddeGKNWrAbEs7NFfOI9AKVXhs5dm7sV5OSkFY
	 vePtKyQyz199poxSxRVPCDNtnEWswbJ9B76FJsWE6toh+oLHRFb45lNjs+dKrBVZ+Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IAnGGlaozPQvUGHJQlK7PjGKUsyNL57WYLwTk4O35Dg=;
	b=XtZa0acMVxQjuX7Ti8svgwh/ahrvr5w/xlWmPCTHf01yvX/CJitYTD1mX9AE+ppMZqsV
	 2u6AY+2q6cNGj7yHhOfvns5/7mF93MDc1Qrw99bUUq3fkzpsxzbBgmoSFYXGSvbW2m6VX
	 bm+ra3/hzO81mgcTanH0UlUIgtHNBswsW2UqNcI04WrdqhOIZIZxfW+Pe+8TzKjmiI2Iu
	 MaQ3J1LvzNsT+yMSHc1os0vc/v7XYFl99BJmMgHYSYLij3k0Eg3L6GfXvvGxUXckueWky
	 F8bdmN3RWgGfxqH6D2pICUQjSNnkaC0ABpt9sMERHrupxhqCI7gJn/QcSybaDCC7N+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgwzX0Lw;
	arc=none smtp.remote-ip=74.125.227.198
Received: from mail-pi2-f6.google.com (mail-pi2-f6.google.com [74.125.227.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08406606A684
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08406606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgwzX0Lw
Received: by mail-pi2-f6.google.com with SMTP id 41be03b00d2f7-ce3c846dcccso1362475a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:10:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798445405; x=1799050205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IAnGGlaozPQvUGHJQlK7PjGKUsyNL57WYLwTk4O35Dg=;
        b=rgwzX0LwQQCvCkSJIgqML+prgvdWjApBV1Dt7etY8BJ2nqnhsXps58NIJfHwrHphuK
         eeW5j6U6VwaWcX6D9o9rxXKOxy0/fW2qxXLK/rHEfNvamW/PV1Bqnn2EhJENdslLRvn4
         HSg7WO1AFopNsBzM4A6PLtENnYNYsXj85UvXZH2WgNj20YOfVTpNXzIxudoPYVEKrF9O
         7yBCpHhc1eqSTkhObOlczgxcoDvbKxd6gmbBP9MoXs0cYQQYR9/jsx4k9IsRbsC+DHB/
         stnq0CfdVLucewxoNwos/KB6ppWx69PKrlpwJjBlsIJWsa/n1ftfA8ufK46/CDDn/8xx
         I5Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798445405; x=1799050205;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IAnGGlaozPQvUGHJQlK7PjGKUsyNL57WYLwTk4O35Dg=;
        b=rxNhj6VgITuJVz3ES6KHzojcLqGwfmBPXIxqEiXT5C/4UWUY4LxVmJI1fXIZyGXT/4
         VMSu7rkOZ0xtnu2buAEmCUYcIQXKSCGIjzXLvHNorpu1jCO+mx4y19qkJtmVPgkxQV+m
         5m2ZiK+AH7D0oqbObqcsQV/owuuCOoa6KzefhDsfPHTGpIJv/NjYWhx5E+ITPJ6x9t3P
         VFIoLGOrnmH8Yt/hw7DBDQRX+iPxx+WeAYXwuP1sNM5qvnjQXRYDFAnAb0xFVqQDOJDq
         yPBn74iMrB32ziw7kPKrGtT7W2s0fw0AmygMMo9VYA/C66h8ynXOVGkfrbU7ktR3zlnB
         KZcg==
X-Forwarded-Encrypted: i=1; AL+hErE517Z/67WhsHtO0oJHZbLKooWbLipyLAvLaJgV0z9dKpr7kHkGfSITBXLzJUk4v0NFZqWNcwmtyj0gLvQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVcgj3sSOb9ClaoNZxc4ZOHv8NtElfn2dTeFT8TsMyrxZ5wkOd
	f6k8mbh+LlnYYsvQradYh0nCsJc8QeNR4ka3CM/MXbKugsWwu2K2nntv
X-Gm-Gg: AZFdTZdjQ5h0KcdI6tPihsa1HiFeFJwByS966g6Jz4zvjJhKXd4SvXlC0nhwK4yYjE6
	s5tpUt0NXOyXnWvf4I1oPDLmeXhsQ3/vTb1XG1tWquk0z6RiEkURzjE/4ETE1T7/A9sV9TN0kAz
	1HAIJh3b33xCoUBqddHJgR9V0Zpr/ejZvsaB4sfhUUkT41fXACwvZvNqS/rvWyQa9L87Q5w+tvv
	/XrJFqqGDnX/nls79Qi45xrcC6HIK/5wjMtALt10a89qmpvOldORT9pFUG9bGuxsfiwgh7WYMke
	ah2WWMbyAQxxNjQCWMRXQPaQAc8tPzEPp25WMMi03X67eco9e0I4SIrtPOWY8a8Ss581GPLHmIX
	9cNSfYvqlQeLMvbfI60Iaz9kUAcv6k3pM5anMYP+RScFCp18rmGrBnQo0BtvglkJLFJKtVoRdmN
	jhKf+XnHseXxw0SmcPyG77uVAmrqHvx+TJ1K1rlFdpX2t6uR9azW1HmP5pfO2kfbGMhpS7m1e4Z
	4SOjclzBGFkArYGhloFqKjVxiqGAv2pOVqu7Ma/RDFLACS+6EgRjci1zYPl5/5k9F3+j+xE8wIY
	cMyW0mkRCH38o5ad3uS9O1DWI3eXaZfbyPIRc/YsGOfucBDVyxYIERq9xOrV
X-Received: by 2002:a05:6a00:929f:b0:8e1:4716:937d with SMTP id d2e1a72fcca58-8f274e0254dmr15500425b3a.34.1798445405231;
        Mon, 28 Dec 2026 00:10:05 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm19529339b3a.30.2026.12.28.00.09.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:10:04 -0800 (PST)
From: l1za0.sec@gmail.com
To: joshwash@google.com,
	hramamurthy@google.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	martin.lau@linux.dev,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev
Cc: jordanrhee@google.com,
	nktgrg@google.com,
	maolson@google.com,
	eddiephillips@google.com,
	kees@kernel.org,
	jeroendb@google.com,
	pkaligineedi@google.com,
	willemb@google.com,
	liuhangbin@gmail.com,
	toke@redhat.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] gve: free XSK buffer when DQO redirect fails
Date: Mon, 28 Dec 2026 16:09:24 +0800
Message-Id: <20261228080926.1415359-2-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20261228080926.1415359-1-l1za0.sec@gmail.com>
References: <20261228080926.1415359-1-l1za0.sec@gmail.com>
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

From: Haocheng Yu <l1za0.sec@gmail.com>

On a DQO AF_XDP zero-copy queue, gve_xsk_done_dqo() records a failed
xdp_do_redirect() and returns to gve_rx_xsk_dqo(), which only returns
the buffer-state descriptor to the free list. When the core has left
the XSK buffer owned by the driver, the UMEM frame is leaked. This
happens when xdp_convert_buff_to_frame() cannot convert the buffer, and
when an XSKMAP redirect is rejected before the buffer is queued.
Repeated failures can exhaust the receive buffers.

Release the XSK buffer on redirect failure. A failed redirect does not
always leave the buffer with the driver: paths that converted the
buffer, or xsk_rcv_zc() failing because the XSK receive ring is full,
may already have returned it to the pool. xsk_buff_free() is safe in
that case because xp_free() ignores a buffer that is already on the
pool free list.

This change does not cover the page copied by
xdp_convert_zc_to_xdp_frame() for a non-XSKMAP redirect; that copy is
owned by the core and is handled separately.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index b4dbfb1ba..349b42d60 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -687,8 +687,10 @@ static void gve_xsk_done_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 			goto err;
 		break;
 	case XDP_REDIRECT:
-		if (unlikely(xdp_do_redirect(priv->dev, xdp, xprog)))
+		if (unlikely(xdp_do_redirect(priv->dev, xdp, xprog))) {
+			xsk_buff_free(xdp);
 			goto err;
+		}
 		break;
 	}
 
-- 
2.51.0

