Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796596590;
	b=2LwslY2Oi2umsOee/tys03EZu9Z4GpN9X5dCmSBCvd8wlcVpL0nvcssrWkJ4dY8BBdZ1
	 S1/mFMyr9uNWCOutN7BvBtbwu7RDhYFg7C4dSvga6wxaGmQHgBZZta7lhH+LsN30psbP9
	 OnVaLMMZuV5fwRzQYqU7L8hsDmRH2UNsKqXhEgc3Uf0KCQpddZeMYo9CQ9eY8dN00QJ2f
	 9c1dkWdE7sVbbqvWaDGPksDOXkOKG6CpeQVcINEAOih9AEhrRVC+UUoy2VHiAMi6MlaFo
	 v6oRYTut41hOGWGa9PZQFCFnxf6U8JcUVwz3szvoR0X2aXesENGROt72WiEbmDLAr4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=g/+CswSt+R8Ayvpgk5fqTIaxjVZE6V5V9EIcEN4Ch8I=;
	b=sqrygFkSOdCdhUIwGPO0EYhc+8VxBgqV4msT8JLXLha/8DSo/Mkx4nFQhNVFjTCnqrEI
	 Lhlmb6ECxZIy6zXnV4eCMLH7F+0mj8kzVozC85IPQt07EZLrK6T0K8QIav4Zb3w+WAGI2
	 PKTMVjMhIyckUX6zvz77edFkMk74oDsJr2L3swRoCdsTD4wfOAlUCkS8eU9+jnVNIzqZo
	 t8OwWXaHRIziyu0YC7YELZlFuSOmu22YXg4k6DS7Kbpp24pQo6PJuu91YhEx/7cNVARTy
	 BnFB9T7yf7ZaPEAmzRoeF/HRbHcFZbOWjVhIRxk7grPKimKVejMssTDPdt2e45oDMWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKu8djCW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A178F606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A178F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKu8djCW
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso3689022a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 14:36:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796596588; cv=none;
        d=google.com; s=arc-20260327;
        b=HWE7xAmKy0WXoof4xB322QYwMKHsFN24cJ0oqzMDJlNRSAj6uYZCfk/sQzbpO+bu+Q
         mQ/j3LNP155/5cvUQQaQRbsAfWV5cm1QjgAqqroeMvEx1vNa4iSxfvAKyVPWWwoszfE+
         CV2hLxHNgx6IkM2ihmJu/QR/rWGIp2rc+nGtoghKIugU/gX0IcXvcED2pmVeN2RbO+sP
         aAgyO75T9HchX4oe6hNGeeCja2/YIZu3UCJD9MvH4nLbb9R+oxu24VfqeHWT2WHViKhe
         CteE41F2wFvG+tcsG1Nfp9K0T5NM6cbICoZ0Skh6lEHFOFnOAaH7Rd157ToW8yQXMUPA
         hlHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=g/+CswSt+R8Ayvpgk5fqTIaxjVZE6V5V9EIcEN4Ch8I=;
        fh=XtQEplGjRyhEyX89WG/Qct2hzjtO7p0xSI+7n2XvwUw=;
        b=aHZswP9ma2l7w/wp/y/d6Q7db5jG/NW9vb0Jknb+ldpn4QpEpTT4yi/lhMo1euMY16
         g84ghFjzxuLcinQYRDQFVpw0kYndjRgFB2f0ckAOnZoWpkkWe+gGsDSsKP7QmaluYB3j
         MM04h6Tp0KboQomDNSaYrmbIN4lxVD71TgtE0r8i1lkReweRG6d+A8aT9bNNst6rfCJE
         lx5Y6rHNWHL33AJp4nqvaUeROOLv2x59IrwwXY57fcXb/PLfRdILfBxI0LPHyR5hwzAe
         6y6EXFAovj8YIIWz2OHNIPg+IcTO/E5W0D6kAVkhUWHID3guqsY/2vFe8vFgcOYTlDDz
         t/MA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796596588; x=1797201388; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=g/+CswSt+R8Ayvpgk5fqTIaxjVZE6V5V9EIcEN4Ch8I=;
        b=ZKu8djCW7jjusdglHdujHdb/QECDGbYyOdwGMJk6yoZ+VXUGKiOCme3DZJmj6Ot3aE
         WgYwcfL8IzNmGIx5PpWNnYGOXwOMr1/gXiwBs5PkdXipde0bLdVGMnvoCUkwe2BMZKB+
         iGueaeT4vycEaKc9ZtCxpFWqyF6maeprPQxfPKd0xVgmekIshPXIS7IbNGuI8B91qaoy
         QTWDmO+6vlQust7EtlqNAsaF8HveGoHgcUVp1wCiRxnlT3nSpVay/50u0GvoXTUM+Qzw
         ei1p5ADtBSlhJqdx87XZSwuoeOjkPWD4Rc+S6xxUXDplrpWXtLbpj87MritFzHAvMEux
         Nafw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596588; x=1797201388;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g/+CswSt+R8Ayvpgk5fqTIaxjVZE6V5V9EIcEN4Ch8I=;
        b=k03f5anMCRaaS5AjbFFOUpI20ghbCcRNhRTUL1ES/9dHxZe++fWOgBsDOzT8YT8hYX
         v+d3p5TL+TBuWt4cBlN28pUez4cGERj8CtJ/LE3W3p1t+xHO0Xq4qxDiM+q394zc//l0
         KyHSJHRAa6samslmD4+4yWa2uBor35izwhC9o5qaxgc5H3KYc3luatSS2IDq8zytev7T
         BW+3nRRAQZs+qc7v7gN/JuXCq6GV07o+SmDfJ4EMGDo7sDnQVLokLerPkmSrnmQK60ud
         6GBO0bocRDzDqwqWRM3FzrljQT5H74BP6qLo0fyUaM2lozgBnnvdNHwj/pDxYBqi+2kj
         YVzQ==
X-Forwarded-Encrypted: i=1; AL+hErGfxM8Z3mcKINeOStYICkk0Nk3Fp6389Mgn4xegmpfHV2GVja2l3zG3/oTjLLZUXHduhcCa8BOjUjYQ1qY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7I339WdJMTzj+PqQkNIMiaZrvn3ByEEGr4AvRXtDkElGL4Wud
	0+GAeKO9r0vaUqeMxNYGD5CMAIk+hI9OzD67umF/A5+f3UPsUX6lUA5AQIaDM6lOigtxteas7Ui
	LfgIzb6p+aQcNoQSvW1Cxs8b1R24Z11o=
X-Gm-Gg: AZFdTZcgeSf5OyGI1oVzzJySuklpF2o+/6GX6UE1oVMg3wl4ZpUVhUMBfxJ+xQ6ZmRF
	Cz3aA66WMCumxyGvDp5bUJWhVt9YarRiWlZ0R4dM/FcSQRlOuUty+O4y4lfACxf6cox8DFqVTXr
	8rKtUzE0QFDxDAAlf9DdSUR4nhYN/+MefXlMksj5uOI4wDGN8qBXm3jwU9UQbJygm4ABDB4U8Aj
	QWsIeg/czDJe++rWIW2ZIgvFk8JmumnYHw8LLwyveJD26DykZbJb6+D5YqowzFQr/mAmDpi6nNv
	t1S4zwCZNkojDCfg80KYD2AtRJ81U7/F4uJH9rhPCGXy7wVxAIJhr2uxIpamaIMuhFBq+ULI2vq
	E79c+rJM5LFZqCxY3lpYKrYpL++d3gO6u2JI8K1r+kLOjrToPDcRV389A3V0BTMA8X3Ol5MWl9A
	fSwxdjs+vNoIjveWb260Xq9eoAE8KACYpgFZX/ntRBTAjIgGQb
X-Received: by 2002:a05:6402:5d4:b0:6bd:37e2:d100 with SMTP id
 4fb4d7f45d1cf-6bd37e2e3d1mr354360a12.5.1796596587842; Sun, 06 Dec 2026
 14:36:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Herman Semenoff <germanaizek0@gmail.com>
Date: Mon, 7 Dec 2026 01:36:50 +0300
X-Gm-Features: Aa3M54pWZ1Qe2y21M-6N4UTmaRenKdCbpV3WpOjAuA2sod2SfYCVF3xLxzjBggw
Message-ID: <CAMnMt5boXSTna1yKWvapcAT1hTYnW0gRBcaoyUxqCspEntmkdw@mail.gmail.com>
Subject: [PATCH 0/4] netxen_nic: TX/RX data-path optimizations and helper cleanups
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	GR-Linux-NIC-Dev@marvell.com, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From 7f80b0e944138597791ff3f45a2fc3d530983dd0 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Sun, 6 Dec 2026 23:40:11 +0300
Subject: [PATCH 0/4] netxen_nic: TX/RX data-path optimizations and
helper cleanups

This series optimizes the netxen_nic TX/RX data paths (tested on a
4-port HP NC375T / NetXen NX3031 adapter) and modernizes legacy driver
helpers across 4 small, bisectable patches for easier review:

1. Add BQL accounting, netdev_xmit_more() doorbell batching,
   skb_tx_timestamp(), and napi_consume_skb() on TX completion.
2. Use napi_alloc_skb(), add tunable rx_copybreak with DMA buffer
   recycling, extract a shared netxen_rx_csum() helper, and prefetch
   the next RX status descriptor.
3. Add READ_ONCE() and dma_rmb()/dma_wmb() barriers on ring descriptors
   and doorbells, cacheline-align RX vs TX stats, and check
   napi_complete_done() before rearming interrupts.
4. Replace deprecated printk(), strcpy(), sprintf(), and split DMA mask
   calls with dev_*/netdev_*/pr_info(), strscpy(), sysfs_emit(), and
   dma_set_mask_and_coherent().

Benchmark results (HP NC375T / NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full,
peer: OpenWrt 24.10.4 (Kirkwood Checkpoint L-50) armv5tel Linux
6.6.110 at 192.168.10.1):

  Test (eth2 -> 192.168.10.1)    Stock                After (Patches 1-4)
  ------------------------------ -------------------- --------------------
  ping -c 40 -i 0.1 min/avg/max  0.134/0.163/0.451 ms 0.132/0.163/0.466 ms
  iperf3 TX 1 stream (6s)        321 Mbps (229 retr)  328 Mbps (240 retr)
  iperf3 RX 1 stream -R (6s)     479 Mbps             470 Mbps
  iperf3 TX 4 streams -P 4 (6s)  356 Mbps (534 retr)  364 Mbps (312 retr)

  (20-packet ping run: 0.148/0.175/0.233 ms -> 0.140/0.161/0.242 ms,
  -8.0% avg RTT; 4-stream TX retransmits reduced by 41.6%.)

Herman Semenoff (4):
  netxen_nic: add BQL, xmit_more doorbell batching, and napi_consume_skb
  netxen_nic: use napi_alloc_skb, rx_copybreak, and descriptor
    prefetching
  netxen_nic: add DMA barriers, cacheline-align stats, and fix NAPI
    rearm
  netxen_nic: convert printk, strcpy, and sprintf to modern helpers

 .../net/ethernet/qlogic/netxen/netxen_nic.h   |  12 +-
 .../ethernet/qlogic/netxen/netxen_nic_ctx.c   |  25 ++--
 .../qlogic/netxen/netxen_nic_ethtool.c        |  17 ++-
 .../ethernet/qlogic/netxen/netxen_nic_hw.c    |  28 ++--
 .../ethernet/qlogic/netxen/netxen_nic_init.c  | 131 +++++++++++++-----
 .../ethernet/qlogic/netxen/netxen_nic_main.c  |  97 +++++++------
 6 files changed, 188 insertions(+), 122 deletions(-)

-- 
2.55.0
