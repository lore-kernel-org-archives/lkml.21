Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754202;
	b=A2UAxWyi1jy+p9ZuVtKMu1kX/+6cNNZpKH6d1EUb93SQFTvALNFn7oDJhWOTb5Xhne7Y
	 fi2atYf+RJK/iq7GbIxTHpMn21CrFqWLQ5k58Sl7kil0i/90a717Tyr/bEKy2jdxkzmGJ
	 Lejf5oeGs4Peony7FQ1q0jEe74kYime5Jt5ozqUqWlubU3LPaoMjVKiSaRENEvpHY2B9b
	 ipDjyie92PxYhivvM6tNUxny81Az5BnIi44Sk8k1aDMItvIJrqpGnuYxN8mpCQDd8WcCK
	 LqEpyBE3txWG40dsNG+YiisuCOzJERLAEnW6TIz1uVrr+XWx51U163MoT3ZUh1Sudug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=Y2R2Xqtpsy+QEWIoQSvw2ZyLpl9d8Dp1TRjo3GUXQSA=;
	b=F9HL7aIgElUF2oQ4XHZTKo6dYKYU6peuMPKr4KLHjcLjQHsOMUuOp74ZlyPu593JaFtw
	 wPIOsSZ/59ldCcY7vnIehNnJuDaucQ04soHj/mxgcNwzzeaYAhFHdXoRPNgvPpFyp4o0c
	 hxn+d7ghjbNm2S0JdkdJAdytH2KumTwMBc2ttVBvlObkFJm4H8ywZJnLoMx9BW7QgK09p
	 ZcC3F83wvF1ZFvbTfz14CT61V+dOepMseWbxgBuDOBYdZ7mEKCNzVVL55SjioXYyAHPqz
	 ar2IyUCZVgRgC+5vBe273ZSGmjC/AmiFkRFt7eZWzvYPWYlCFqKw0S6Ss0nnmrZDxjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ojb0e7I5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A29606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75A29606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ojb0e7I5
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso103374a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:23:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796754201; cv=none;
        d=google.com; s=arc-20260327;
        b=qIzhVuQVCq5TKqPt9xZxJZXk4MQEcZPzTE1i6NT2CTggkxQal4+xhqQH0J8IuRJYwP
         wMsxjo2w9wfFfPti4eFVYVHr/MvCqXj+/YUUIqQChwdq9vD13Opm5NmumN2LD0BPZLNC
         Z3KPMPxixUho1ZJFGdiWbus5H93g0RnrxrCZ/XKa69OxrfWURqLUUBhC8Sdqrg79cWtd
         ZYFgJzYEq+eQJx//3315MtDoQdL6t/VgClI+maTsqaK4FIOx1Xi1z38q9LFtZRERZzmd
         1PWM/yNTSRP1qo/OAAvg1h8uOoMlQaWavBaKa6Jfp+AAHmKRn+x94z6c515y0HUsg07r
         gC/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Y2R2Xqtpsy+QEWIoQSvw2ZyLpl9d8Dp1TRjo3GUXQSA=;
        fh=z1UlqjXmhAJAsdrJr0Hj99nbTmb34noFnTfD2HpjZtM=;
        b=IrgXVlZaUJgr0OGPLLXpSyjXW+2cP7fMvHULDVTmSPNouJP9F1G/Gxgh9mQ+Lx31ra
         ObM1tzcvkQMV0I4kfzaqmMjKqHNeNLWW0qUaGimaE4CIp6ReVM95eL28LZ5AlrYVOFyQ
         yZJPIQfkxYEBuzsQoX6jQdOuBWcLPip2a0Yrdj5uhtKGG5SAvf4p+iz6aLQ6k8J0uYm4
         YRbON1Vvzbgzad0wavy0QAeEdkpwuM1kyVXnljL4k8tsS9ybYoXr5+RQmV4yD/OzwZ7b
         /JNbhMmMZHA355EdNw3KzAipEm4iYDBr+I48WYJTSMQNDsfQsu0391MWBBrxEAlld5Fc
         VoIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796754201; x=1797359001; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Y2R2Xqtpsy+QEWIoQSvw2ZyLpl9d8Dp1TRjo3GUXQSA=;
        b=ojb0e7I53BPRJfTVdmix2rJi+YQPX6ane8yaWbEDO8htcf/Kyqi5jujzX/CU+vgXEz
         l1uI25Xc372oZorRMU4ltSpSbS66QyQZXhkMmm2K9a8w9DG3c2th2iwE9RDJJVZHmX7c
         LxjSA/9EW0i12VzybAue/2mZgdKs7xK5iBRGw7NmJpIEqNBriHkEc6Xgdpql5fiM3lE9
         lxgY9wfTq/cNWypOqu2xEv6CQidB/tRdYANApqzoi/yivcI7f8RYgo9y7ikQuVk06I0L
         KG/01bu8lwNq+UxNTUxHq3R3Ef+bh9u9wbE7yAYVj4PjL2vTQJT0ExU8Mseo+Siq5NKy
         DeIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754201; x=1797359001;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y2R2Xqtpsy+QEWIoQSvw2ZyLpl9d8Dp1TRjo3GUXQSA=;
        b=CDucUTH9j6z+8dkSS/9404h+A5peFyXnhRSeBKHtBLCVSxuueXlB+ZwqAHHei778s/
         nG9m1NdbER0l3fcPQ3pPmeq/WFP80q7wTXvctf3oDBm+p8pEeZIH/cuNd/OAKoe2ALpG
         Y5Qq3JLiwQmlggReMtSE5V7/exidu5QqjBg12+VvqtCPOdaCDR39OV7c67JPAWDvtlQm
         r4hLW0aB1A7Lbyzi+TqGXXkB4b/nMgJaVDEO66XniFchEoi1jH17Edi8zP+yy3MXNzkE
         07PxFXfUvhY8KBhUvFOrXBnCS82s08BvvwgBe1mn+bbdGtAXRR8Fy9EtRqkyKg0ed42f
         yn4g==
X-Forwarded-Encrypted: i=1; AL+hErGVohF+zq4OMYdDSnDQ1xrzNlGANaNDW+Xz5fgZshoaewc6A/+EikN80oSacYsuoC+orT8ZteBjOsq+qss=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6CaLO1DPbrMJJAyBYYkyX2Deji6B7UNO6V/ypd8A+83OrQemV
	AoTFDtb9Yq7P6Yc6tdwcG/nVI7805+huBmQ8isXWj+b0jWqOnQpmGYzHLcOXSiRrZOpERDZDFf/
	IFI/qCMQkrtoEOP9YlKXjnT4NXe2goAg=
X-Gm-Gg: AZFdTZegOmb+m+fL7WqQ9Xpu3mPIybTv5ZN/2mZmbgXamlxe2Z63sMLCHWHBPKKXUF8
	RZfrCUzn5CRvE+x5+AXTxzFj5r4BaVd0D9Wjv2sHouYl68NDL6Fwe834BptYVVXWsVYyQElowbz
	B1llbpRMbImKYY/WsLf85zGLmhFWPH7n7tqQLWVaNN9YTDDR/GU4FQcJM6lFzduUI1WfdISiCUK
	NnU2noz0AfFLOSucK+Qn0VSNXGlbL7+NgjVVrwFk6+uyZeNm+4l4cpTL6X3R54auG+nbdyK3r2I
	AYSC7Tcn1JlVCDhf6aC6E5rleJhxRmzymyzD+2G2r6/1p2+6GR/No9edmWcjHYPH7tezhUs3duj
	/FiKi0rG5/wkugvlWYWAYYe5W1pC5pCzQv3RwKhGGJXiOCOVoe7Wf3hBFkXUjfb3C4A/PGn9p01
	4CwCXNxSeSgicPoL/bilC1pEupaHKE9y84TXpI10kH3fIgn4kNEQ==
X-Received: by 2002:a05:6402:3716:b0:6b6:eefc:ae7a with SMTP id
 4fb4d7f45d1cf-6be5d6e7bc7mr10889a12.4.1796754200735; Tue, 08 Dec 2026
 10:23:20 -0800 (PST)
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
Date: Tue, 8 Dec 2026 21:23:44 +0300
X-Gm-Features: Aa3M54pJtJLQf1FEjuMP4uDcJamplGp-dezZWCD8jj8W3xny2HZOdea9WavyfpI
Message-ID: <CAMnMt5bGq1UOhFruA_9obEEy3JfK=A3hvk4PXEA+r8v7FYjc4w@mail.gmail.com>
Subject: [PATCH 1/6] netxen_nic: use RX-only NAPI poll for secondary MSI-X rings
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From be01738003578b8517877f4e7562bcc18986137a Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Tue, 8 Dec 2026 19:07:31 +0300
Subject: [PATCH 1/6] netxen_nic: use RX-only NAPI poll for secondary MSI-X
 rings

nx_fw_cmd_create_tx_ctx() always binds TX completion interrupts to
msi_index 0 (sds_rings[0]). Registering netxen_nic_poll() on every
RSS status ring caused secondary CPUs to contend on tx_clean_lock and
bounce tx_ring cache lines on every RX interrupt.

Add netxen_nic_rx_poll() that processes only the receive status ring
and register it for sds_rings[1..] in netxen_napi_add().

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS, Linux 6.6.119) at
192.168.5.1 (10s runs + 40-packet ping):

  Test (eth2 -> 192.168.5.1)    Stock                After (Patches 1-5)
  ------------------------------ -------------------- --------------------
  ping -c 40 -i 0.1 min/avg/max  0.461/0.602/0.701 ms 0.452/0.531/0.720 ms
  ping mdev                      0.068 ms             0.040 ms
  iperf3 TX 4 streams -P 4 (10s) 905 Mbps (318 retr)  902 Mbps (485 retr)
  iperf3 RX 4 streams -R -P 4    649 Mbps (9 retr)    656 Mbps (12 retr)

Back-to-back 6s single-stream comparison in the same router window:
  Stock: TX1 619 Mbps, RX1 389 Mbps, ping avg 0.627 ms (mdev 0.135 ms)
  Patched: TX1 650 Mbps (+5.0%), ping avg 0.527 ms (-15.9%, mdev 0.041 ms)

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 .../ethernet/qlogic/netxen/netxen_nic_main.c  | 23 ++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
index 67d9bf69f8f2..bea714563a07 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
@@ -55,6 +55,7 @@ static void netxen_schedule_work(struct
netxen_adapter *adapter,
  work_func_t func, int delay);
 static void netxen_cancel_fw_work(struct netxen_adapter *adapter);
 static int netxen_nic_poll(struct napi_struct *napi, int budget);
+static int netxen_nic_rx_poll(struct napi_struct *napi, int budget);

 static void netxen_create_sysfs_entries(struct netxen_adapter *adapter);
 static void netxen_remove_sysfs_entries(struct netxen_adapter *adapter);
@@ -172,7 +173,9 @@ netxen_napi_add(struct netxen_adapter *adapter,
struct net_device *netdev)

  for (ring = 0; ring < adapter->max_sds_rings; ring++) {
  sds_ring = &recv_ctx->sds_rings[ring];
- netif_napi_add(netdev, &sds_ring->napi, netxen_nic_poll);
+ /* TX completions are bound to msi_index 0 (sds_rings[0]). */
+ netif_napi_add(netdev, &sds_ring->napi,
+       ring == 0 ? netxen_nic_poll : netxen_nic_rx_poll);
  }

  return 0;
@@ -2359,6 +2362,24 @@ static int netxen_nic_poll(struct napi_struct
*napi, int budget)
  return work_done;
 }

+static int netxen_nic_rx_poll(struct napi_struct *napi, int budget)
+{
+ struct nx_host_sds_ring *sds_ring =
+ container_of(napi, struct nx_host_sds_ring, napi);
+ struct netxen_adapter *adapter = sds_ring->adapter;
+ int work_done;
+
+ work_done = netxen_process_rcv_ring(sds_ring, budget);
+
+ if (work_done < budget) {
+ napi_complete_done(&sds_ring->napi, work_done);
+ if (test_bit(__NX_DEV_UP, &adapter->state))
+ netxen_nic_enable_int(sds_ring);
+ }
+
+ return work_done;
+}
+
 static int
 nx_incr_dev_ref_cnt(struct netxen_adapter *adapter)
 {
-- 
2.55.0
