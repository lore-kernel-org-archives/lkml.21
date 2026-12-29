Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798523930;
	b=Ct3rcHLfMN7VzbOHpGLUeWtxMsr+tFujeQg2DvvDr/JBUKzWw2LuDELmYNV0IgkgsI+x
	 rnTCVAG1BhvED3zqL912zsMEPgOB1+Pxfbzbe1vWyChAvF34bKcSnyq/91WZlqvew/Gsc
	 G/R4mCbcNWsJyjskQEyjFbt+DZL1tuCeP3gcPla7A1DCYYij0YF/yzAjEQD+z1Ok/SrHF
	 XCzqMbhSbfmyzoHKuM5TU2z9gtBeHBkAZ4ju5ra9wOXFfPNelgW/kWGAzj1dBfdxCTVB6
	 ZgnufxwwaRxMceTsKCMvtOkQcp+VYC5JzQFgbde8ZpsUFeDz0dm3j4Yfb8U6rV7Kq1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798523930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lfzis1bLT++cMLFySsXwMR0pG+w206lOkbysh9yhqoE=;
	b=CLKGBpEK3ZFjsQp1j3OxlLPVzXgRcVkYCUajsHax10PfyD2CZ2El87vjUiRnvYSkZvuW
	 BSrlQ1qWC5kL6BKT9I4WGr+Y515Bk0isJIv/n4iM/CqLBqftvCgaDbE9HSZ7Nkq+5dxcv
	 F9IyDv1OWM65/vaKV5AdJ9DMsS0SPn2Bj4Wk9SE4LN3Ab0hPrDfqoc7CszaUGllBtThcj
	 jEs9fa0OXMQAgMfEJYlaqeFdB8ltdt33UclRwLJ9+7m+piYp/159ulg7SD0ZPNB4t/plX
	 hHVNT4Wcc6WFz7dhIKm6UvzZ3QM4F02lBUnJMcy9vJp+IN+WzRQVvCTv8a3OsjzqH7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKOLYzHk;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56514606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 05:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56514606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKOLYzHk
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so2782891a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798523930; x=1799128730; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lfzis1bLT++cMLFySsXwMR0pG+w206lOkbysh9yhqoE=;
        b=yKOLYzHkXEiaauq2cgsUib/drAPFCnPkKW7koutU8K0NXDSEtHaMKUgbs75KYjQ2oV
         MMsGqqbhWcWJmpjYY58pJeC6Z70PQI2hclBNqCChXC2wbX23DJUZDuYkQ+gl4y2x0l4y
         2GyXCHGQXkesDF1URctmWWntj+EYfDcb0DHEGXpwYubE5ZVOBed61ngo8aZI4IlLbE0k
         JOe8Ppa3z3I6YLiVM2ZrVR3YiDG6GIEzMfGQ5q+umpiTzI2w22VfyM+475OygpE6FsNG
         1Cq550pBg1aXnrd1NB6+PcEftn7pevSgzsJi06gCAwJt6TDaQfFO+wMMiKSVgSaMdIgs
         Nu6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798523930; x=1799128730;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lfzis1bLT++cMLFySsXwMR0pG+w206lOkbysh9yhqoE=;
        b=hOqLsHolG6sn/8MRtgthyi1KbcOMaBnT2KiUImCPOyoZAb5Du1BRkpRz+s8BXLXEhW
         HjSjr7j0aoVbGnMbQDCKCFHfyWqxVhsX/Ff8LntTh6gAyFLchx0rGP+tzZypwIoOPcIN
         QQVDHGT4wd+w6+iuB/VqUbsFytF0SBgjLOFlpwBCHPjM9EtzEUfSrfOSR4leSg5K0myP
         DT62TvFvTQBrNRjdgobR2vezshpSvNaJo++ZHbCxG5uqtkruVgqw8mZC/XW20ph7HlHR
         l1SMDs4oWBrmXx8+JFmM2x18v0iwX5dfnFXDYGyYg1hlyzrqH/UD1zK1rue4jWIAvSk/
         zeLA==
X-Forwarded-Encrypted: i=1; AL+hErHUBx3H6wb65shuIkTjSj1PlcXoi8Eje1B5LrY8ckJxkWzNUuG6RqWelWNAwmTjevNLrwQmTCyjePzQDJs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdtg5hoVTZCrCau8JJ9nbH5tFkMzI/v7hdswG0kmuELvE7Ytv0
	qArFgcsqJVnA+RApPzjBP0ls0a7IBVQ4D42eAO1PQkcAh9fUdJ2pr+bR
X-Gm-Gg: AZFdTZeBw3eUsmNLHlKHZQoat2kHwjKXK/8noCiev5rWGvdtTCKNaGwCMc6YWBdd8Qj
	vMOw64bqJHz+Pij1Ui7yKbdJCHFdUG0sSFM0MiwkxbahUZy6VI08hC7jwCInrEP7L2HFbY5TLWw
	czJwwGXoduPQCWYG8cqMVjX9++0yK7JU+rcr6rJ29cn8XgObe7sS/3S4E0pf2xRQLFkHce0v40F
	ANY7y7cmFv8W+DKCLpWZyu9Ydey8DFlRyiU/XgA+8So+SxFstyG4liD4dmioLPxlALLd7mZNsXF
	KqOKgf+xszoQYlrGuzqwKmfInbJ21v5/083mDB6MHiJgUjoKr2WLAQTnIku260zsYJKSIzrHCUO
	4ICJZOMM89qtygatCbkRKAjh/EJwoYzoHYGfBmfzjRmHAxLKWfZuRn7aoe/zKrukHYfR/UiAZ9P
	jCp67jy7gd/ywvYYsSb6H86KY1HtgXFDrxugo4kIXsGR05WIEDlT2iZBlKCaZFT4MN2ITZqvcQA
	VXvlunj/RpM8oAhftVzvffgPxZRReJgRbNxGAmmPFSLySYOVWAIFTC0fQQX0P/gCoN+WG52vSaZ
	Yx6846/k/TyYlb0GPAOYBKlMeV+/hNBVmZw1rrxGdeJ8ixHEt27gu81Xi+Y=
X-Received: by 2002:a17:90b:1cc5:b0:3bb:f927:d8c1 with SMTP id 98e67ed59e1d1-3bbf927da62mr12805427a91.7.1798523929234;
        Mon, 28 Dec 2026 21:58:49 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm52158464a91.0.2026.12.28.21.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:58:48 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Stefano Garzarella <sgarzare@osdev.it>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	linux-hyperv@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] hv_sock: release sock lock before sock_put() in hvs_open_connection()
Date: Tue, 29 Dec 2026 13:58:41 +0800
Message-Id: <20261229055841.218990-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

In hvs_open_connection(), vsock_find_bound_socket() takes a reference on
sk before lock_sock(sk), but the out: path calls sock_put(sk) before
release_sock(sk).

If the socket is closed via __vsock_release() between
vsock_find_bound_socket() and lock_sock(sk), it is removed from the
bound table and its other references are dropped, leaving
hvs_open_connection() with the last reference on sk. When jumping to
out: (for example on a state mismatch or vmbus_open() failure),
sock_put(sk) can free sk before release_sock(sk), causing a
use-after-free.

Call release_sock(sk) before sock_put(sk), matching
hvs_close_connection() and hvs_close_timeout().

Found by static analysis and manual code inspection. The race was not
reproduced at runtime. Built hyperv_transport.o with W=1 and tested the
patched kernel with KASAN enabled on Hyper-V (WSL2, VMBus 6.0) across
20 concurrent hv_sock sessions.

Fixes: b4562ca7925a ("hv_sock: add locking in the open/close/release code paths")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 net/vmw_vsock/hyperv_transport.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/vmw_vsock/hyperv_transport.c b/net/vmw_vsock/hyperv_transport.c
index 551eabe..7746807 100644
--- a/net/vmw_vsock/hyperv_transport.c
+++ b/net/vmw_vsock/hyperv_transport.c
@@ -427,10 +427,10 @@ static void hvs_open_connection(struct vmbus_channel *chan)
 	sk->sk_state_change(sk);
 
 out:
+	release_sock(sk);
+
 	/* Release refcnt obtained when we called vsock_find_bound_socket() */
 	sock_put(sk);
-
-	release_sock(sk);
 }
 
 static u32 hvs_get_local_cid(void)
-- 
2.34.1


