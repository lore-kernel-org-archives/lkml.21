Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798445417;
	b=Qz8KDhZTQTUOrbiaIwTOIq2On3jvyAjQogHV2nHsWgBZBtGWE8B1EHt6LuR9ZOHYEt8I
	 KPavfzzOU7YhT5mBCuqJfApM6BtEK9ukOUyzAhi5Zg3b1SoHYUWCVYBfdmdIVfK0Ykw0I
	 561MrAyS0CZXAhqKGkU0lvFsuH3eALWuLBOOCKRXWJryQiy0oixFYtBSRFYyPT6E6gflA
	 l1KrDT08a7C4K69OzaBJxGa4PT0GEwKI0qCoiybX5jSrBUmq7UdVwRuc9v8MtbVYCyMO8
	 WiGZTLVG7neRX05GjY5SoSClkcvYOvyJ0ctln01mtDybvZkRP7kVef0rd3QLXQvjk8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jXi/hA6uk5tip7ZXfrAmePzPBSa4KTO7RL2ccqufDxk=;
	b=mlkIhF3eshgphnm8eJDbTydveJXEI8TRZvSH4/N+/cSYBC9QAUXluClAKNq+R1jmlJyv
	 +j5mFwIe9jRMWuVv2Q/DYTdr90v656EeXj3XZljWvLqWa83U6Msb2GSbO1J+WICKjhEsR
	 cy5ySuiWMn6U0Eppn0+wEYjNY/wcsgbX3oqwOx2muTUWV6IR0hUIyiWQFdBjXR65AJjYK
	 KYoZLTxXEB1xDup+QMEEYj3/MuC2BcmmuLdvpdnwTRtnonVPgMZb07Uzc4VLphFNSFP59
	 sZPrezdcs/chIjdQMDM2KA10fvKKfngw5zxu7Ix8nHZNQtkWQ+cxHQO4ikXjRPvAz2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+QlpAuO;
	arc=none smtp.remote-ip=74.125.227.203
Received: from mail-pi2-f11.google.com (mail-pi2-f11.google.com [74.125.227.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90135606A684
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90135606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+QlpAuO
Received: by mail-pi2-f11.google.com with SMTP id 41be03b00d2f7-ce17beaecd3so1467194a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798445417; x=1799050217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jXi/hA6uk5tip7ZXfrAmePzPBSa4KTO7RL2ccqufDxk=;
        b=t+QlpAuOmzzvJz7B8oQSkqAaDIBiX2YZtE1KJaFiaEB3TqVfO0iqPU0p34IfyBlnyh
         DcsCOHzONh8351ErK1G+0YY7LW2yb8omvmbQ4mUqD4+17W/eiD35EX9Tzk2GACite96C
         gs23/6yjYmtKMqKKJx7KoRdhV4dG2DXMH5jZvPmINTaDUAzhVc1Z2oCoVCi3ernRpct2
         gEFYOsOkIiIafnulOC1CzglQjdEVRMgdF69YEdGN/mg8UfoJNH2ZQh0iCIJnVVGQ95mn
         VE+TIRm0mJMAhFHMOJZ5DMv1OMrO8yQFB4dUHeaMcyikiVODvrW/VW3yzJXudo6Ji/aN
         yOug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798445417; x=1799050217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jXi/hA6uk5tip7ZXfrAmePzPBSa4KTO7RL2ccqufDxk=;
        b=YumFI6QcsnBXAaMM0gSQj9PR9N+ViBXW/WSqEofs3CfQMk8kaCQWQjkGytf7LKwTm4
         invfSgcO/8Lc1jYWyi3Y8GjHtbWVdkOsGT9ox0xnQB70+PiPiqbDAaAn/xZm/GcTSD6F
         AA1AQJdcI26wmlN132/xv6Zw2wXT2qhBq43Ai7HL/5Yrwtw4v2sKuq0a6CbHJ9+zjQ7N
         Gwo88kAJ7lnoVdYZoOljDYgBMgaWHGgUgfJnbRIV3U6/fAnWXoTrYdhWC7flOAITivJQ
         s/hTMP1zB8nmhkbpz/Esk50Lu3n8YBtvopFXqet+Ipg4SuQLIYAd2GiBpCHJ81CUtWUC
         iypA==
X-Forwarded-Encrypted: i=1; AL+hErFr7vsRHa6c82MRcwFzoc14uomHhuFYBXmkerunxx01u5CwSnO9K5mWpp5qK0PUu2db7J4wdlHwWVNbLAA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFq+kdwWWqZoKc0L+jNt0kWHs9DteMyc/91Jvs5eAymUWAQTTRW
	asvTNb4U5XpmgVErK62bsbvLe2wmLuVF/FrqIwY6tgab7aCoGJgNO080
X-Gm-Gg: AZFdTZfcPWV17RUOp6h2t7rgHr1NRUBruyWe58u7845Qyj/KTSzqJ8/CH7SYaO8mUae
	L0o0LmJAxVmgRqR5ouFYJ95uiBq0E26vYflvEAhSpgFUhm9QXT5wwPaaDl5S3LoHuzsvelpxKcP
	0ZnCFeWUbTIeu5I33g8D0n76tQD8Y1vH7xNXBemWzfv7Cn6nw94n+PY1NNd7IfWtCNwd5iPBDLB
	+NryvFPnZZEoFe7tBgPRkri2SzUflrpfHYMnFNPgtNpo3XqES+wwkj0rmvDQ/mVb1HE7mcssfbk
	EyxhBugRSiMWuAPQIgH/TPZLY+A6dEdw0vsMrMHOQx9xMs4zj1tioArEtXbWluGfz6hxChuKjM0
	TGye7ZEZW9GD4IX6yezwlZID+1iZCKtzAGHyXfO/0M7PFAXHCOXaaLv8OzG3oOOU6wvcC5OgO+B
	KwFOWQSE4ye7lqY8iRHYlqF9jtWmYQReuKlAyIGD1J0H5sG5W3l1UuqkpumADk1mGtdAFjU/i5P
	5KvmADm5CTIVR0+idOqwhoTvsaE/qS7fGVGGghrGz5YjN5qI8c/Ugb/aNEwmlbpbi2Gq1fm0uGw
	455SVhwjXGoA1L53SpiLB5blKqWVOfti+P35CIhpdxO7hDGWXMBOl+P4p4s=
X-Received: by 2002:a05:6a00:1709:b0:8e0:2018:145a with SMTP id d2e1a72fcca58-8f274e070eemr14490238b3a.40.1798445416908;
        Mon, 28 Dec 2026 00:10:16 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm19529339b3a.30.2026.12.28.00.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:10:16 -0800 (PST)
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
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] gve: free converted XDP frame when DQO XDP_TX fails
Date: Mon, 28 Dec 2026 16:09:25 +0800
Message-Id: <20261228080926.1415359-3-l1za0.sec@gmail.com>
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

For a zero-copy DQO queue, xdp_convert_buff_to_frame() allocates a new
PAGE_ORDER0 page, copies the packet into it and releases the original
XSK buffer. gve_xdp_tx_dqo() then passes this new xdp_frame to
gve_xdp_xmit_one_dqo(). If the XDP TX ring has no free slot, or a
pending packet or DMA mapping cannot be obtained, the transmit returns
an error without taking ownership of the frame. gve_xsk_done_dqo()
only records the error, so the copied page is leaked.

Return the converted frame with xdp_return_frame() when transmission
fails on a zero-copy queue. On a non-zero-copy queue the xdp_frame is
stored in the receive buffer, which gve_xdp_done_dqo() already frees on
the error path, so it must not be returned here.

Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index 349b42d60..b566a2e72 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -669,6 +669,9 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 	err = gve_xdp_xmit_one_dqo(priv, tx, xdpf);
 	spin_unlock(&tx->dqo_tx.xdp_lock);
 
+	if (unlikely(err) && rx->xsk_pool)
+		xdp_return_frame(xdpf);
+
 	return err;
 }
 
-- 
2.51.0

