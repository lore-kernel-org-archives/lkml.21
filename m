Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622520;
	b=ibN3i244oZ4Bhw8sBcIvxJzMIZ8hOxQH/LRywcHDYTyHHMALw7rez/mRJ6RlGRCRGIU4
	 cHs2zhmWCapk3cC/zS9FnfXqbVzt6YZmhaNhrw6u/SfWrClX30yb2LaByIJ/LjwuUrELW
	 eHXglmb7DUqCyY06hNjJifR5YXK6Irai5QLr+2+yuyqelFHhChaqrISjj2yMcz7WGAY+D
	 uk/hQCHuxuJy78vuYEeDopsw1WOuRrdBFs3wHYAiXovfUyFRrjmLjMJ2sUhFaJqiBnhhT
	 A6kD0xaWguU8XBMyUdDya+2KWOr8zBvjSbxuAlHkNfUraUbGdGw6lgDGMcqPnR/Ecvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jSMpC4nT1771QLd5jQ2XYCb+g1HACFOCHu1jVbAOGRQ=;
	b=Ao4NBng7/JjjJUsVqHE5OUOa9JMYqAIKMN8C39OaKobMkkWPkSaTmZixzqaBeIjD4a8O
	 5aqfLGwTXGRN0DWl4zge1v5JFv0EydHeAaLKAO2sVPtTv+ACh/3fe9icTmgmxuae2ws5N
	 wbt5Ujac9OI7Lt9lJRjYrIr9ygLfsA8dAfX/h5075YiTXyRdjFgydrPGAkJuMyXtV7GEx
	 3yvv882Rf8XNSGnaydBc1JpxdH4nqFQmIoMrKtJ2yF5qfav+hoVfcdl1RMeB6n4F+g/hZ
	 gPwa6wonDlq+/NJkPIM1wuJ6B42bGZys6TjT7y9joKW8fm/y3PfqESuEXZAg91VE0yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=eF5VB7nl;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C0F606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11C0F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=eF5VB7nl
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a2dca7d39so3760363eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:35:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797622518; x=1798227318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jSMpC4nT1771QLd5jQ2XYCb+g1HACFOCHu1jVbAOGRQ=;
        b=eF5VB7nlqNMFctRg4+Kj95EFRWuPZnS5GHl8OK9DaU0ALrcpkWtQ91CaUKGVjJw/4U
         Nx+6vg9z4BpSW2lG3B6Rop9FK1VISz+VluSNV9w7ZXqdPBd0E/7spcRcEhvahqqEmB7+
         Q+rrtabVFso7Vzl1Fq2QI9YYTlxtSt9Hm9MNbf8VfWkUdJgXARbzG+/c/tvEo5ZSkZCE
         h4OSeKMl4WhwApAloAQdHsuGGjuF+YM9M0wIy0tU5eQ6rS+6XESUdZnHyLrazeMFuTLj
         dq7SJ86YiT3cCGdgtRJwWQHGHnM7bR8OvnvX21fF93xWaVL3FxfE573L1rcbDZeGcs3e
         0Uug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622518; x=1798227318;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jSMpC4nT1771QLd5jQ2XYCb+g1HACFOCHu1jVbAOGRQ=;
        b=hStKDWUHx0wIULGv0/dcX3uvLzs5BmTfEHQ+pTMR6/MpKZ91S4GWkLXwzQK3fgSxca
         dfOKcEqVbR12+5pNESJBattLwgM1Y6Ld8CFZj67CVWEvO5Hb2pGasvY8AlfN56n8XXGn
         7FmKfHzbAtLZROuB+OWbXmAcwz1PuhlbsTN4SUqyx4NbIOvfrZqVVEcWLfroecOBGzHa
         t0t/q1Rxawoa64OOZbzEOcWonBuIArUpiXKObYotn5y2OtHE9Ap10RlrxbeUo+VYhPJm
         wHYgAi15osgw+avWnV7Q/p398imlpdeIbwnKIT45oHe0mtgbjBxMRPXa9Ny7+K1Qvy7F
         y/dg==
X-Forwarded-Encrypted: i=1; AL+hErGD0mJHxSCK3tPQGNY81SK1PEMwQSuIf5NEKf+j5U6BIWpq8AlzrRkjvJUU8ILONOILI/wnWKMQGEH20E4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4o83xhCRl2C5rKWPkA6qgpKy4mcFJfgEoBegsyjsNEQ8R7p7n
	3A5bSVUEVP7e5KTY3yZeNsyV3EfdzSBH2jeUlpsurHRfAqe5toU9qfIBV7xlHGjUoh3jmTQjYJE
	+myVzWg==
X-Gm-Gg: AZFdTZfCCT7QACuGA1kX/hYwmdeKDqsLRrHkqq0BjeB7cnvOfkd/4//aGYQ3R8YDNCB
	NOy11COaWVecUSkOtmvmCrAdBNwl/lV2jTuoZ33/hzNHNhvfej7Dm1BifwS5UgdMIUVVUuDDk4w
	qMp7p09grVVV7lh9pOX7MGE+/P6dnxOAIrDnmMYnS+SNXyR1rLp9WpA+2jIB7kztLBvaYnrdQCl
	YasZXLFEEISNN9iMbU1K8zqouSUbAbHnB0IypD76OVQfjHOj8z2LUntHSBrDLH6eY/DJcBusB8/
	jY+Jv+VyA4xAxNjSBt8Ouk4hqxHmjNyHknvJ1o+CVWn0MOrxFQZiUCD2bm7zYBuTIl+yOoe33Hm
	9CwPNx4yZ1vqCmhlgH9iVUNAhr7a4XsHtFkov5qHTo5NbF1U8GEMxx4KzPe0irYiH9xfWfixJbo
	BVLeEvMS0lTW+yi/ntQ/Je565xhxIG0LMajxl0KB27gxc1d7Uo6dlgTC8tqSu2yfvON9Oi4jLwT
	tk1bUrwNoiWapMJ0MGkBSm2hKrjZfp3mqh2PWJXCJgbOc7OG+pSVefGoYj0NZelT7rB/pRHdRN7
	+Iij7NMgVlfxH54xMT773DzgfZYwRfmE96KR3XJnmobIM0MEH56ODW7gt/yOZ7ZlxxgI3o2PT4t
	DeCc1lz3r55M=
X-Received: by 2002:a05:693c:2d97:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38a7221518emr8253068eec.1.1797622518010;
        Fri, 18 Dec 2026 11:35:18 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm28542986c88.1.2026.12.18.11.35.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:35:17 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Thangaraj Samynathan <Thangaraj.S@microchip.com>,
	UNGLinuxDriver@microchip.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+aeef9ea503bbb0ee@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net v2] net: usb: lan78xx: reject RX frames shorter than an ethernet header
Date: Fri, 18 Dec 2026 12:35:14 -0700
Message-ID: <20261218193514.1371508-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

lan78xx_rx() splits one URB into frames and rejects a frame shorter than
the FCS, but never checks that it can also hold an ethernet header.  A
device reporting ETH_FCS_LEN <= size < ETH_HLEN + ETH_FCS_LEN yields
frame_len = 0..13, and eth_type_trans() then reads a full 14-byte header
out of that skb: eth_skb_pull_mac() takes its ethhdr pointer before the
pull, which skb_pull_inline() refuses.  The head comes from
net_hotdata.skb_small_head_cache, so the bytes past the frame are
uninitialised slab memory inside the object - an in-bounds read KASAN
cannot see.  They reach userspace as sockaddr_ll.sll_addr and
sll_protocol, eight bytes per frame to any AF_PACKET listener, and the USB
core probes VID 0x0424/PID 0x7801 with no capability check.

Reject the frame, as usbnet's own rx_process() does for the drivers that
use it; no conforming device emits one this short.

A 420 s run with a crafted gadget leaked 66266 distinct kernel addresses,
including kallsyms-resolvable pointers:

  [!] KERNEL ADDRESS LEAKED to userspace: 0xffffffff8bf0c340
  [!] KERNEL ADDRESS LEAKED to userspace: 0xffff888020b63200
        kallsyms: shmem_file_operations+0
        kallsyms: ext4_file_vm_ops+0

With the patch the same reproducer leaks nothing.

Cc: stable@vger.kernel.org
Fixes: ec4c7e12396b ("lan78xx: Introduce NAPI polling support")
Reported-by: co+aeef9ea503bbb0ee@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
v2: Correct the Fixes tag; no code change 

 drivers/net/usb/lan78xx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/usb/lan78xx.c b/drivers/net/usb/lan78xx.c
index f7126d802b4b..18284d487006 100644
--- a/drivers/net/usb/lan78xx.c
+++ b/drivers/net/usb/lan78xx.c
@@ -3962,7 +3962,7 @@ static int lan78xx_rx(struct lan78xx_net *dev, struct sk_buff *skb,
 			u32 frame_len;
 			struct sk_buff *skb2;
 
-			if (unlikely(size < ETH_FCS_LEN)) {
+			if (unlikely(size < ETH_HLEN + ETH_FCS_LEN)) {
 				netif_dbg(dev, rx_err, dev->net,
 					  "size err rx_cmd_a=0x%08x\n",
 					  rx_cmd_a);
-- 
2.43.0

