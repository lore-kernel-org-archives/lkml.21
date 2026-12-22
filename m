Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942623;
	b=bi7nUxDRkzvndxCf8Q6h5UCZI2uApBHhkNJwm2D6KM/1GX/NOqUJ8PPTBThxKCd33nBV
	 1YoMjeSQLTruTbwWoyr2pEeNHCE2emKe0MgZdj0V9IAxO+d5t52CnwNuIh7R0FdZTK4A0
	 jxC6pkFyW5tVhSXOPprARZMOu84m22UST1HFbXOrSNdSYI64tc6yOst6lYwPF46oXxjcy
	 KPslq2CDNqkYHB9aDaJ2LlphH0K7Og5UHkGL1B844TlFlz3nvC5pkBCn4pIHRRpLLdBTz
	 gym+L09g14/3gGU7Bor1jQPiaL4saFBDY3gCQJBEwv16FNl5Z09ovQa9bHI5bxVuNEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0vBFdPOlf6nem1BAz/C8ssLJJXgtz5FjyhnVi9MJ7JA=;
	b=lDOqFNw3uy3TTNDSNBze8gUtmiBvbY4doeDSR4iEJ/hXPyMKbBL0wXfeI2VHzC/Zz+3U
	 7zVz2nBMQMHX9xWs6nooxEChBkAMPkVfAy9yeWRgVbKVjGFeCqynn6kTdd3jKOUBBTMFv
	 +gnUEVKVgTYz/29yHgmeJwQyr388lrSIi59VG/WvSeioTAUtpKTPHEDl0N6SWreh4MouE
	 FVYBDLEMviLYsEX+9OoOX2Yg9Yxu57p4dMvX/UUd9DNzBAYR/qhJuChtf2Ca+qHK7y0pN
	 6rwgpiDsML9TZSpuGtXH/j7iVLzZXKi8Ys2SmEeqqmqHAFIinqIC2z7szG2IVUpAM0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXPlLBrb;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79972606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79972606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXPlLBrb
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c56ac34384bso132372266b.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:30:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942622; x=1798547422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0vBFdPOlf6nem1BAz/C8ssLJJXgtz5FjyhnVi9MJ7JA=;
        b=TXPlLBrbsax7vphjJszmKV0K3Ja5I0DHIm6TbJx62xN/+m2/NVTLXeE42SpitB5L1I
         TZPmWxi/JHJS0YSQ/dHj+hjSMtPJDroECeUwdeUhpF3HHPN+PfQVypAspD51VSKUo//r
         w+JIz3U3lPW/0XpOKjTNnwNeWTy6E11suj0k629WPMfTpPr7DDsnQCIuJ97z2cb4gQUS
         cBsa+MoVQsHPiJcpjB+0ZaQlhNWUYGc45V1IiaivcUe9BmwkiK/4ap0a06DhyEg+EI0p
         vCeJiqN0r80zeAs4c8NYxLfLJ8c+H1h9GwZtor7nh/VzOCWXj5s3euWuejMxuBGUX1v9
         e9Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942622; x=1798547422;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0vBFdPOlf6nem1BAz/C8ssLJJXgtz5FjyhnVi9MJ7JA=;
        b=11h5urOnRspkxbLUUJvQguJfumVrb6dUOjZonJH93uXGt+XfdsWBPHnZ9Lnj/jRvaR
         eZdypdf1YNAiWIIfLHR+kq589AsstYm02Kj29ZOXN4jfLg+wmUo+fQ+KYP5t3YC2Sell
         kD0QglmjejnRfydMLCuyO6XQtYnUM7uDtyyzCnlYcHkk54LRNm7073dD7ydFRjQ1ddEF
         YHVOxxjYGdI/vEz9ShESCxDnN4LsBNylfkBXJ9Nxn45F3cYe5nCFNZcSIgpYKHo01dbT
         ty4K0ZNHb/dN5iGPvmvQmGJVolCj7svjj4MuxwyZOMPQPvv7w9sbdAmN16mW2hI6df8T
         f9Rg==
X-Forwarded-Encrypted: i=1; AL+hErFBsba0MD7NeBKbluUjkyOu0ScKwY2B9Jpe9WRzYTw3dm8yxx9hD2XTgBIe8hgS35JzLNy0nYZnXNKCCRs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1BRuzqEJvg6ULm1lW21K5mgknoPcOhGOBTm0TvvlErdMko9hR
	htBLwgKEKlI/ZjtkWK+t8ZsFsE/6PLn40A0y133a/+OKnX43/pfdz3o6
X-Gm-Gg: AZFdTZfLO30If0T5Vc+lzkULVRDRN2Hs5ICxGfasEX628zU+lZTO6pbZ3XZ/Zqc+SS7
	Mrmjxg5420N3jOQtsUgvwfdsX+J/RQVYPU4WYSQ/C5NeAzNbOScjx0JmgNKANk0S0LDH5/IIF0t
	vVvWIrNp8u2EDa2PcoduN/BAOSR+gCzKLDpxHsIw/x5E9kWh4sUndE3+6rrvsf6AByJTyDRN+6t
	Q7153xGJ/nbf90RK4oqgcMv42eCCFQiWK2iMZre3+vFE4qoaXmtKhzuUuB61RzANyfSJ8eEcf7i
	W3bPh1MTEXWCBiGZCdLtSSGNq7JXCpO1kgBA8/itExd+QRztA132XM+n1aYPuNWbNTbP0HI3GI+
	ZFTddCYtZjQPNb6wKlLTDDro3zCKR2Mn3nrRjh//nJBuafk3EoS+SIYv4v0Uu2uwKUqd5Z0K/mG
	KIiotBaJJEW25ipgpqtguUdk7kDXLsXqpP/v4lla70rB6AL5x+HBAH1uVHP0uVHJtlKBfXcBdYh
	q01o3EYDA/ozEClEMtvgvOsAM6hA/1w4vPMp3buD7pd7JeVuPCOL1y7IRn6xnHJ+MEuuNWMPm2m
	/73ZDUJuxcxRG72wD/Y0MDkUQmEsJQZjKC6TNV8CXWiOnTsAO/fKbN/qTUGhvw==
X-Received: by 2002:a17:907:94d5:b0:c33:923b:ad51 with SMTP id a640c23a62f3a-c59ea934c87mr119638166b.45.1797942621596;
        Tue, 22 Dec 2026 04:30:21 -0800 (PST)
Received: from dev.Default ([2a0c:5a86:4d07:5000:3c0f:a5ff:fe86:2946])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ca89sm242218466b.68.2026.12.22.04.30.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:30:20 -0800 (PST)
From: Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>
To: Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	han.junyang@zte.com.cn,
	stefandoesinger@gmail.com,
	nbd@nbd.name,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH net-next 0/5] net: ethernet: zte: zx279128s: offload flows to and from WLAN interfaces
Date: Tue, 22 Dec 2026 13:30:18 +0100
Message-Id: <20261222123018.594250-1-isasmendi.agus@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20261215074111.741074-1-ghahramani.navid@gmail.com>
References: <20261111144426.1321237-1-isasmendi.agus@gmail.com> <20261215074111.741074-1-ghahramani.navid@gmail.com>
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

Hi Navid,

Thanks a lot for the review, the tests and the fix.

On Tue, Dec 15, 2026 at 07:41, Navid Ghahremani wrote:
> With the AP as a port of br-lan the stations send to br-lan's address,
> which is in the table, and your patches work as they are. I guess that
> is how you tested.

Yes, I tested with the AP in br-lan.  I'll fold your fix into patch 4
with your Co-developed-by and Signed-off-by.

> Towards the client it saves nothing I can measure: delivering from the
> ring to the AP seems to cost about what the software flowtable costs

My numbers were against the CPU path without a flowtable, I'll add the
software flowtable to the comparison.  In that direction the CPU still
does the whole WiFi transmit, and it runs in the NAPI poll of the ring,
so I would expect it all on the CPU that takes the ring interrupt.  That
may be the load you see on CPU0, but I have not measured it.

> in hw mode TCP from the client had 25 retransmissions in 15 s with one
> stream and 100 with four, against none in sw mode.

I have not measured retransmissions yet, I'll look at it on my side.  If
you run it again, does tx_busy in wlan_state go up?  That counts frames
dropped because the ring was full.  It was 0 in my runs.

> I think the reference has to be taken inside the RCU section, and
> netdev_hold() with a tracker would be nicer than dev_hold().

You are right, I'll do both.  I'll also refuse an interface that is
already being unregistered, or it could be bound after the notifier has
run.

> Maybe the WLAN part should get its own Kconfig symbol that depends on
> CFG80211 and NETFILTER_INGRESS, with stubs when it is off.

Agreed, I'll do that.

> The marker in skb->cb[40].

Agreed, I'll look for a way to do it without bytes in the cb.  My first
idea is to deliver those frames with netif_receive_skb_core() from the
poll, with a per-CPU flag that the hook checks.  I have not tried it
yet.

> It only checks that 20 bytes are there, not that ihl is at least 5 and
> that the whole header is inside the frame.

Will fix.

> Is there a bit in the descriptor that says which layout it is?

Not that I know of.  In my test about 100000 injected frames came back
and all of them parsed.  I'll count the two offsets separately, and if 2
never shows up I'll drop it and the guessing with it.

> Two small ones in zx_eth_rx().

Will fix both, the constant and the dma_rmb().

> a small hash table would do later.

OK, I'll leave that for later.

> did you ever see a tagged frame go through the ring?

No, I have not tested VLANs on the WiFi side.  The hook needs one more
check there: the stack removes the tag before the ingress hook runs, so
a tagged frame with the same addresses and ports as an offloaded flow
would be injected without its tag.  I'll make the hook skip frames with
a tag.

> When you have a version on top of the new series I will test it again
> on my unit.

Thanks, I'll rebase it when your series is out.

Agustin
