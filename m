Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201772;
	b=V6fnauhj0fmxc9Y6SmcyZofJgKPxuilAnTv1XaOdZ1N4GydXyTeZ1aF7FA8kKC71d7gA
	 g78aGGKTow+KDs3zfhA9liMQkp9Q9tYJaq4f6A6x/FVzJwHge+QXDis+ctfxdihzvCay3
	 nprdMr5YgBu1dNcMzdt+l1oZ8hYWC8kxfW1WF35BoiVRVtftQeZLC1uRf4tfAols2MJL1
	 4O9NGxXVIFoRDfcvtKUcshPMtM+nmnWX398LlQRsTOlSA7Fsp2p/+J1oQBGdyFn4U1YMN
	 MaDeOe6gFtWXMw3peqesk8dWveEsKtPYUQ3mp/pvCRHS/rxcg5pZP2q7plNqj9aEirg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yGGCTQx15uDEtz7DDtK6PECL/9Llrxmnetm13VipjcU=;
	b=JUFO02nwkw21e1bTc4sR5Ua10A0aEzAKp7R+glpVY22YDtHem3dWGJS+Td8LP/Klm2iE
	 7S7eIJKVyTru17MvVrSW7JPVE8sBzBtZNUuRp+/G8fR7AHI3X3UN6xuftGykLC9kfK8bu
	 6a5PLKNBTC7CMXjQ5jqP1qx2ofTuszaDcGjK5TlhQ6FuU8O1FFJCKbY0rmVALo8QtuZ1F
	 QywZFeOzqFfGAYsJpuYhkfGqkjLD7Nww8vqb6zf/te8tmuPZAB0IeV4PJIi9WEYAA8OYC
	 XNoIFJkHzD+WMfvptTDpLIHiFSOJ3jtNOpCvHyFr1WS5aOCRdqOLY/TcvVrnaBOIteg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4FIbqXo;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 771B8606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 771B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4FIbqXo
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38747f42472so4236385eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201772; x=1797806572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yGGCTQx15uDEtz7DDtK6PECL/9Llrxmnetm13VipjcU=;
        b=N4FIbqXoR9JZf7o7/qn/NQLi29u2iz492I/TOp3sCSv1Zfa4xsNugYZ+qLu9Esq8h1
         QESDqzp9v5D6pQhaECHVcAPiWp0gEfqFFmHznefqyOdq3pO26EmZT1avZ8+aCYMXuCth
         TNSPSxPaaYbLE8s5HWpT5hCXszauiTj3sNTtR8CacNol5CkrbC1IEIVe5GXt3myuvXIQ
         BTq0F1fxfWTk66sIqI4ErNgE1GRmsJiiP/dXXQ1zHRyZBI5M5xYUTdxrYoNqTm5Z0lWD
         uyRNB4LlZlv/CgHJrB2DMA4E7xnfVCuaMgybL2ZBAuwvEoJrWcLe8RrERMxcgugFwC1R
         ybcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201772; x=1797806572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yGGCTQx15uDEtz7DDtK6PECL/9Llrxmnetm13VipjcU=;
        b=VBK4x9oIvERK+DB0hi0N59UEY1VepEQSvMSoS41OZAg1yctXpO69Q6eaLlmcVZNNSW
         9OJYMQNzrYbDb0TbGJuk3EiE3t977K0nfy+OLRF/gXJJkWv2vqqfBZnFS+By70F+us7D
         VfP4KI7FdOhS/ngLhKYnX1IWENt4csttmGRq7h4XikVSRPFbMR4bZNuOJHXAHe+hYpV5
         H7Pt64r2UGHwb4CLQvNTRTAxbNqbJhEE0IWLGzm5krum8LTDMtnvkp7v+S7JHjF/RHvv
         eVwAxQ1fW7g8gJg1OtdpSPxNDUfvNsgklI59WxG5V+AUf7RsgqFSJswJ5wD+uAS57qHq
         rdcg==
X-Forwarded-Encrypted: i=1; AL+hErHqk2EsvjVY8w2l8m8H/nKp9nsqXzdBh6ltQOXxSbn7JaNI5E2hSD3OeUUXK38qWX4lTYQUZHrmp5qH2Z4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTUel3umcAuJckVicy09d71cQ6TtX1AqXqCXIfCY2/mJ4HL+i+
	0iLiqE6yyhNoSUbnFeIm+nL+j3HEuWcH1punVceobmDJsQlQOqQ3z/rx
X-Gm-Gg: AZFdTZdEKeLbCD5GYAC1mOZZdemBAL67w/XkwDFxU+UNWSiXHK4Xh9FBwLMfDOLOKKS
	tsri5rGgwG5Pow9pid0SrkJm5zQMW471x23XgdVmwQjeYiMppMyVGNJQAmljhhIUEzxuaA0nBjZ
	vgokW/IYUNrcILgVL3t/bPfW/bOfTZqXp50UHk1RMrP9b9ITpHbNLa/tLek+b93gavlhV26HRzP
	qP74kCNXd/h1DromqhzDrB0nNaQiip2Vc0VdIRor8+HiP7QbwZZHXE7R+7Q9U/TfGwj9pWgQorA
	zwusYLQnRTIGraEM6OH8rYj8PMISu4+5XRjjulw3eHEApucnqlctc/Z2DcSIeCSFos7iNB+/2pA
	QDVzw4YOrOQe1zIqCv4Fl3+r2UzJ2X2Et+q4QW77bBZWgXa4B6beFI7BgecdMXSfqNMH8kfWV/s
	vgyYoxjbXN6ZEG9xW1A4tv1bWOpWbQXZ7Itjv9lET4fZ4sPBUuCeHTymIebj3Zzp9xAHtDpXy8k
	p9bMgszjPIZbSIqxDsttCA85QrRT4uop5iBCUh9Sl0yBa5KRwbwbrCIgxYpOsubkdF0EeAk0MjH
	kVG6fB8g3nME9/pldMzbSd48drp5/oU6390q+Mk=
X-Received: by 2002:a05:7300:2215:b0:376:6aea:ab with SMTP id 5a478bee46e88-389fc803b01mr5855557eec.3.1797201771506;
        Sun, 13 Dec 2026 14:42:51 -0800 (PST)
Received: from kq.cs.ucr.edu (kq.cs.ucr.edu. [169.235.27.223])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm32700268eec.15.2026.12.13.14.42.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:42:51 -0800 (PST)
From: Zhengchuan Liang <zcliangcn@gmail.com>
To: "David S . Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhengchuan Liang <zcliangcn@gmail.com>
Subject: [PATCH net-next] net: stop exposing device base address to userspace
Date: Sun, 13 Dec 2026 14:42:42 -0800
Message-Id: <20261213224242.1492582-1-zcliangcn@gmail.com>
X-Mailer: git-send-email 2.25.1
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

net_device::base_addr is a legacy field for device I/O addresses. Some
drivers still use it internally, but many MMIO drivers store a kernel
virtual address in it.

Unprivileged RTM_GETLINK requests expose the complete value through
IFLA_MAP, while SIOCGIFMAP exposes its low 16 bits. The generic code
cannot distinguish an I/O address from a kernel pointer.

Preserve the UAPI layouts and drivers' internal values, but report
base_addr as zero through both read paths. Leave the other map fields and
SIOCSIFMAP unchanged.

The issue was discovered using an LLM.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Zhengchuan Liang <zcliangcn@gmail.com>
---
 net/core/dev_ioctl.c | 5 +++--
 net/core/rtnetlink.c | 2 +-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/net/core/dev_ioctl.c b/net/core/dev_ioctl.c
index f6029f60c1dc..64b36cef22a8 100644
--- a/net/core/dev_ioctl.c
+++ b/net/core/dev_ioctl.c
@@ -88,12 +88,13 @@ static int dev_getifmap(struct net_device *dev, struct ifreq *ifr)
 {
 	struct ifmap *ifmap = &ifr->ifr_map;
 
+	/* Do not expose base_addr because drivers may store a kernel pointer. */
 	if (in_compat_syscall()) {
 		struct compat_ifmap *cifmap = (struct compat_ifmap *)ifmap;
 
 		cifmap->mem_start = dev->mem_start;
 		cifmap->mem_end   = dev->mem_end;
-		cifmap->base_addr = dev->base_addr;
+		cifmap->base_addr = 0;
 		cifmap->irq       = dev->irq;
 		cifmap->dma       = dev->dma;
 		cifmap->port      = dev->if_port;
@@ -103,7 +104,7 @@ static int dev_getifmap(struct net_device *dev, struct ifreq *ifr)
 
 	ifmap->mem_start  = dev->mem_start;
 	ifmap->mem_end    = dev->mem_end;
-	ifmap->base_addr  = dev->base_addr;
+	ifmap->base_addr  = 0;
 	ifmap->irq        = dev->irq;
 	ifmap->dma        = dev->dma;
 	ifmap->port       = dev->if_port;
diff --git a/net/core/rtnetlink.c b/net/core/rtnetlink.c
index c32612840ad3..9ce85498763f 100644
--- a/net/core/rtnetlink.c
+++ b/net/core/rtnetlink.c
@@ -1764,10 +1764,10 @@ static int rtnl_fill_link_ifmap(struct sk_buff *skb,
 {
 	struct rtnl_link_ifmap map;
 
+	/* Do not expose base_addr because drivers may store a kernel pointer. */
 	memset(&map, 0, sizeof(map));
 	map.mem_start = READ_ONCE(dev->mem_start);
 	map.mem_end   = READ_ONCE(dev->mem_end);
-	map.base_addr = READ_ONCE(dev->base_addr);
 	map.irq       = READ_ONCE(dev->irq);
 	map.dma       = READ_ONCE(dev->dma);
 	map.port      = READ_ONCE(dev->if_port);

base-commit: a53bed0517b24acc34c90244e81c675f9afa6056
-- 
2.34.1

