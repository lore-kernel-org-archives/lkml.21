Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578180;
	b=aeeNTr0h7sgcVwhmVBXt+4bfaaNXxcoxwAp2qPrOA7O7qC4Gfpu1MpUFbXeYb0XxwHfH
	 5LU7L7Bsa9hw1cnbTS9Cdie0Y9GZ3jGSnKXJhwrhpb8cCKi/URZl4CTB5DHyEQwAZUlV/
	 k+Mz4uHEj6J8StiBKFJPcXFXjiaB1LRUDBT4sDBwI0LNkiaEVsLp7vXGzhbo3xoeWNFLF
	 U6X+B1uBsWwl7AzeG1PeXs4UMuWm/VzOem7mvhPRKG/d0OL8Ei1Jj9xL1nP1SyGUOieK1
	 OuKZH4QjA8TOTYU7MeAYBVX3QGq/saJKV377e6JtGDENknh/HFhzjYpoHraJx9Oct4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gg61ive3SkLhCbezOgJtK6wG6xRu9FYc/bHfrgEHVNY=;
	b=JCih+lmy79Z5vzLpeCzG6hQyh795QZmAgS7A/Ec9qYXU8WmZP9q+xvOrDO9oWWmFfl0U
	 mIMAwHPF7qgyC7TniG3pv5rVymqYF99goVgLHiqGVemR5alka9tGCoAQy5w+ZzkfFlnKg
	 pChSGpNj8oNe4naPzwqzYUou+42w/5RfGTHFdsT+3/KTHXxgZSXI8dDQpwbwEa2PsK4HP
	 Riu2sqOlwFWyrSbiEeWhW69wtn6H0tW+b54RrLSCeD3R762I6GgQJBVLSFU/i8+3Ca+k1
	 5krNFrvyYm3QF2TTp6bD9VxaRPpnSco+jVzy48QnsZoBBzwOuA5aNwVIKDYgfbC1i5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=L5QFdC9H;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3427606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3427606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=L5QFdC9H
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-389abda70cbso2310727eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797578179; x=1798182979; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gg61ive3SkLhCbezOgJtK6wG6xRu9FYc/bHfrgEHVNY=;
        b=L5QFdC9HeQ2dkaPmQlEEIGdZFRehy69Mw+ywEEpfzODb0SyFogs+DD+o8Ldi4l4UzP
         NnLC542mOtQmvoKYPfZNdXZt0kY2emP+Y4IdohrmCUE53nhzcQo/NYNCEk1nSQYgvIjB
         VufxKPHjsaSQRDq6Tj7ji9YP2qkTZX+H9QI/7ou9mM/Sbiq9/cnUv4e+6bo4rA+afJx8
         zH2ZZmpN/zscabtkl899dHZXhhPXK1RTiF7bTmqwuwgMJBHGZRbgEiXEcBTVQYgz4cQm
         k5R65qlXynVSk1hjpSG/4zTL5feFTy5nK+A14jn416bccPifzysckbkSkoPpOK1Q4J+i
         KJDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578179; x=1798182979;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gg61ive3SkLhCbezOgJtK6wG6xRu9FYc/bHfrgEHVNY=;
        b=GlV7+UXQmj1gjgNJ8fke7Pdo98HjiweeJ2h1FEuDYArmfxIH2hstJXRciEKzn0Gz8e
         7iQJ80OV3apzDKgbhWAVswSGIbJCwTxCPVDHbSHoIgCfDYIvbFqoxAC+EcavT0c/3DgP
         VNA9tf9lhhtEgC6UJC9c4rAyBJC/MVUVW4KYUmAchEjkxOm94QZ5UPeSWC6r0j9LxzX4
         +h2rH0fTNWD8Tz33DdH8lCl0kd9cuvAyNfHmElgUP9eE567RnFh5x0s+nRhg/QiQ28uG
         /7yFk143akZQi4pdp4is2y9owaOMA5ph4sEiKJw5RMcbAsKa7QZTnyBFzwGi+ugZU3jS
         OAug==
X-Forwarded-Encrypted: i=1; AL+hErG3Yq6TYkk6KKH8qcPgz6Vj0NrhP0vWAX5K9Pt7SegEWpwJQz8wB4TM7EpRzSEWb1ajt1IMNRX15nxKRGI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGju0uUgnZRamENsSuosdj2zM1rU3WwrdJHdrpatz3TAJXJdpoh
	0PILAY762BvmwalvwdcBLabeZun3gZga1yIWOv9CXPuIF5pve2Ew44pZLBrmzL4LHw==
X-Gm-Gg: AZFdTZdRkZMhBcHPa0IQ2lqSY4Y4T8BuV2BEQXsYAN3DiZwU/L4ioE79/0ZxBHslZpr
	I60j+WAkvT1mIKcR091C8XyKFk59ry0CB8w9m1lRhxfoXCsFgiAI04e7R+Gj9+eERbijq7Ac65L
	CXdlQs8pU42LdPHrd8IAq+gg7/hHtecr2RxzrsGXrNiBYUpgjTTH4226MlDBVG67nsdAYBW2AYj
	pQ45g4FZHCES8MJc/189BeKqEdn7XirRrr4kwBj/pUEZXoag5W8zkaGrM5p2LB388AfE9y7e1iv
	7ONqars8KX1qv3qFu9XQ4b6DIfJVDiiRLE+OWHN84DwpK/CPI+nfumuP4g3EuhWhXF51C1kWa3L
	V+sXmWWU+OkLnQZqb0Ga2CQ3HQ8iyitFKNmCv1FbOu89Vae2BeLbEZXIEFPYcusX3UtBV3jY5ua
	PRtBgn/2Rj9xSC9fHF3GTFZY4SrRvOMWxAw94AgigI4ZzAYqrYUT1+qKDWLKNR3MPL/QxV2tnWQ
	xNj9OQLeV+3ZAnuwV57U2A3KUXgXNZPlgDbtMp3l5GTQTc2euuDirORQMx2bSqNAIEdLRSaqcO2
	gfjXrGEFV2RcbNHdg/etcI1sYLwwwR+YywEm1WNCPBy/Rod2E9RYI6hQ7wZgO1Xgu5Zliwyb6W/
	YQQCBc3UwYho=
X-Received: by 2002:a05:7300:50e:b0:387:58bf:9f57 with SMTP id 5a478bee46e88-38a84d79479mr1489474eec.17.1797578178998;
        Thu, 17 Dec 2026 23:16:18 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm13391143eec.25.2026.12.17.23.16.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:16:18 -0800 (PST)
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
Subject: [PATCH net] net: usb: lan78xx: reject RX frames shorter than an ethernet header
Date: Fri, 18 Dec 2026 00:16:13 -0700
Message-ID: <20261218071613.496639-1-xmei5@asu.edu>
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
Fixes: 55d7de9de6c3 ("Microchip's LAN7800 family USB 2/3 to 10/100/1000 Ethernet device driver")
Reported-by: co+aeef9ea503bbb0ee@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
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

