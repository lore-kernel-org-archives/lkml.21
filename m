Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796596747;
	b=5XTj/mOVdsUbIg+Yb/soS7QW6yGRpJezrtgV+ByB0I1nqUmX+BzVliqEqlN1JrCv31gv
	 yQbT1DO2LTFp/DtO8nXNHSzAImaKdgky3hV1o5iV+FLDldVOuet531ulR7D86Hijo0vhW
	 aEjehwRB/kJjdaWDo059jDU+CLbHquvNqWOMjvja58Xo19Q5F1XGEWGih1i+MfBVa28Mb
	 Y5pHSDgad3nmzXdFe/oCBuUWuCs+64BrIlE0ttm0i+3nDa6QHNA7b3GAFhIoQN9HiyVVq
	 XPKW/sIwnIakf80qaBJ7CXizKMbd8Idtysq9pl+Nu5W+3WPAiSmAwTIpCOmaMvx5pMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=Id+IxGghesXiJTECQMW72g1sxdHtV9L5ozlm+kc73Vg=;
	b=Z1MKHog/rqpSE/UaN4DNkEPjKNqfwt8Gcg9+YHAfo2P/Es5L1jdM9I/2e0JfiEoAr12B
	 H7vLfn5hW1e57+zWA3Y2isMONLTWTaPKscyOnXtOGc0Hwvuw4hE8HMWD+A0baFYN1olgq
	 kxc4ilzteu3HEroq3OZwkvY+TIt5auSYgmKibHkaiFg1kwJzXgaXNCpFclmWDTIw+lsIe
	 sAbpgPR1mVjTCYwadvQKC+LBlyZrxuASAZjzkA2G85Re0mcEl3E9EojLQRaqZheXpoS1B
	 Gcx2aBveppxsU0ZWitg9MDPIT4VzVmvaFtfGq7f4hdlOKzIEG9bJiany82PfD/ylCNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NkC9YdmJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E261B606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:39:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E261B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NkC9YdmJ
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so2937645a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 14:39:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796596745; cv=none;
        d=google.com; s=arc-20260327;
        b=kjI0wPQEKUbk/a3b1p4nRfMZIcUakd3B2+rE/dBKim2tUti3yS1Bg7t0jx1RMsQ2ZB
         5XWNDO+jo2yK0ADfrazJ5BqyJ4eEzP1yBlvr0o3Hl2gEK4fWTPlgalDXxk4WPzH5N0pn
         5V6dhRxQA0W9LsuQn//K07vwhaiU+4DuocVPphXyV9DmJ3BelhvqcMUj7gdYR6cQXKsj
         AA+mK4vm8uYKFSp0RuChi8IZjfsh6R+DWaHU0Iq3wIdoba33iCWbGNZYginjnTb9uy6t
         jYs1xzqjJx8AmZARV4j1XFaP4WUfcdE8+n35agGarDXfxgT9tXORyTbUj9dMRf0TaXoq
         R/YQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Id+IxGghesXiJTECQMW72g1sxdHtV9L5ozlm+kc73Vg=;
        fh=KT7UNtqO+S54Pz+LdMWOmT97Lv62f6gt4bvxmtkpkNk=;
        b=kOU4eJ2RTWlqQMx60WYnwiT4GlMWyKSk5DLlaQ7yhuYMhTqHrSRHFFiuGxylr6e8pY
         dlARN43jD0OA++XxA+LsD3ScK+QkLSrbBdJIpD914OibUcbrGOZQm4reIFg6FHdmXyBm
         +4LYDHdeoJi7s972qTlvfDZw6bV+x/Q0zmh+ulGGB7lf6FUCzzWJrk/LZrmBBoPlCFrb
         +YGWvqEtGxn4T5OI0/q88sPhHEOGchcQ8croWg+9umNlX7tbrZAasSoWtrulebjmIuPZ
         GWnrYjsLcmE8rHCDGMKvU9nRxB9AOf4GoTAdARIQ2H+hYw9d1/NBQ3mPyaPU1vnf3nba
         cIxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796596745; x=1797201545; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Id+IxGghesXiJTECQMW72g1sxdHtV9L5ozlm+kc73Vg=;
        b=NkC9YdmJ9cqwtCWV4hqEKjMgQvoglDkniCwCdE82DRy1y0JSoD69h4YR4gBfDizWpo
         Q+Dmy0iFqzuJxEPY/uSVJ2VlfJMQSHEWtOl0xUfz9EjW9JqwNoD66PQHJJ1FMN/nuLkp
         bJDx4leAyFw/DdZwreCOOXIXnEIEC8XO++EEGNZhpWlDp3tcSxZA58oDCX0UPhakxv8W
         1obX8bRISv+7PYQPUEaHIIQ3+lADqfLAgY4xDeiQI5E6zosG/U/co6BLLRKu8v5egT8o
         G8jv/LsMZ5UBP+1oAuOtFhXzSKQbQCD6+Y4vB1AcDbXCZv5PXnm4mzjFy6zRW700LykV
         b6VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596745; x=1797201545;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Id+IxGghesXiJTECQMW72g1sxdHtV9L5ozlm+kc73Vg=;
        b=LqmJP9o3IlvmxZ+BB3SF3XNro+4Cf6vlDKaKjF0RECnxdBAV6bjuAiTgUaLyyNJAI/
         hkTdYrnQfgQiFQHgEUIWFZzxUDI7rlpbj1nVhdOkY+UuW4O+QeL61Uwf1iVtqsRyV8Lh
         A4Pe+ntaOlP65bxecc0H83iTuEbXqPuV0KP89K7EONe+TJpyuu8DPKeRO5d/CRVa91pX
         /nll0cH2eHrWn40BAU0X0mUqfse3qeqsmstRu4ScHVwv3Jy0j4xG5v1qU+Zilm6Mu43r
         rbiFSvOrEUeRzdimem8Lq7egqYSYEdictbdT//607FcV1aNYob+Gmc6RvQCDfyl03NGj
         LZew==
X-Forwarded-Encrypted: i=1; AL+hErG9vouCav/3BlGdclqrA2sY/JqVhDeVb1Z33idyBDN3r7qh0O+UDtgkDGzmB2jrQeOAYcWpK0yh1M2wqUs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHR4x3L2cjNvc5VKRzOSscFnK3nrye9O+Si+TSZpjciDKyJqSe
	RmniLmd1i0fYlHpwcstN+DGKMoKkqZvEfFCtci7XMbJYSG2SK7EAi2GPl9jztG1J2Z+akaCxgY5
	NE+pViXfryppEJAtoUvh2LtM+81oGP1I=
X-Gm-Gg: AZFdTZeE12QBoLD21UAyWvWcNwjPFYAAXONgvTFv8Kk6pgR3djbk8qzjgt5STBSE3r/
	pcGIIFkWsImIm+ab5Ev/K4kHh47H42AHqPZLrSG2Ztp7Ge2MHagBFo6n+A5ut11uW2bRC0jI4/p
	sTrhEfOSjL5afh0SqitRJxWwlvIvmsMA/sR/8e2aQzUOoh6MK0Tut9DdvVdkkspMpuE8C5Zrlqu
	ogog4T7PJSXU5zwFuKVwtORdGeBFivfaa/nu/J/0oN7DJOWWZFwyNp+L9sYF+tUj8L7FK1ZW6HF
	a95UgthQaub6lVraaCbD8SvMUs1UKkWu4vXeIo5U8EzcxFoEWpP2XcqRC/0ghABEYZDeUDVo1Po
	poDVQDS7uZF9BuqntOmcp+1KW9eaAuX/I2Nfpf7tZnLt1RGjR02TrKIBDxa+nbb8eUvkYkJNtG1
	18ifaGPOtYLnJpHP3yDlFcg4JjKVxqdipHaqgNBQWrvyrs3hL9
X-Received: by 2002:a05:6402:1f09:b0:6bc:60a3:3e6b with SMTP id
 4fb4d7f45d1cf-6bcc1d0a67amr4350083a12.15.1796596745344; Sun, 06 Dec 2026
 14:39:05 -0800 (PST)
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
Date: Mon, 7 Dec 2026 01:39:28 +0300
X-Gm-Features: Aa3M54rDhWtprlO5YR5jBalezOmYzOOAqKttPuIxl2cgkF-aUJJwNC8DIhvu4RQ
Message-ID: <CAMnMt5Z8rkRPnNwNc5VUB7zPu_Uzkjc0gHUnAPOXo1ngp0GWSw@mail.gmail.com>
Subject: =?UTF-8?Q?=5BPATCH_3=2F4=5D_netxen=5Fnic=3A_add_DMA_barriers=2C_cacheline=2D?=
	=?UTF-8?Q?align_stats=2C_and_=C2=A0fix_NAPI_rearm?=
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	GR-Linux-NIC-Dev@marvell.com, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From e2a5194fd52c8d9a04d009edca8c6591d24d9182 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Sun, 6 Dec 2026 22:37:52 +0300
Subject: [PATCH 3/4] netxen_nic: add DMA barriers, cacheline-align stats, and
 fix NAPI rearm

Harden descriptor ordering and reduce false sharing and spurious IRQs:
- Use READ_ONCE() + dma_rmb() when reading device-written RX status
  descriptors and TX hw_consumer pointers, and dma_wmb() before writing
  RX/TX producer and status consumer doorbells.
- Separate TX and RX counters in struct netxen_adapter_stats onto
  distinct cache lines via ____cacheline_aligned to avoid false sharing
  between ndo_start_xmit() and NAPI polling.
- Check the return value of napi_complete_done() before rearming
  interrupts in netxen_nic_poll() so busy-polling does not raise extra
  IRQs.

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.4 (armv5tel, Linux 6.6.110) peer at 192.168.10.1:

  Test (eth2 -> 192.168.10.1)    Before               After
  ------------------------------ -------------------- --------------------
  ping -c 20 -i 0.2 min/avg/max  0.148/0.175/0.233 ms 0.140/0.161/0.242 ms
  ping mdev                      0.023 ms             0.020 ms
  iperf3 TX 1 stream (10s)       329 Mbps (389 retr)  321 Mbps (405 retr)
  iperf3 RX 1 stream -R (10s)    477 Mbps (0 retr)    478 Mbps (0 retr)
  iperf3 TX 4 streams -P 4 (10s) 363 Mbps (510 retr)  372 Mbps (475 retr)

Throughput is CPU-bound on the armv5tel OpenWrt peer; average ping RTT
improved by 8.0% (0.175 -> 0.161 ms) and 4-stream TX throughput improved
by 2.5% (363 -> 372 Mbps) with 6.9% fewer retransmits (510 -> 475).

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 drivers/net/ethernet/qlogic/netxen/netxen_nic.h   |  5 +++--
 .../net/ethernet/qlogic/netxen/netxen_nic_init.c  | 11 ++++++++---
 .../net/ethernet/qlogic/netxen/netxen_nic_main.c  | 15 ++++++++++-----
 3 files changed, 21 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
b/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
index a8100bf19108..839c2ce1eab9 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
@@ -593,13 +593,14 @@ struct netxen_hardware_context {
 struct netxen_adapter_stats {
  u64  xmitcalled;
  u64  xmitfinished;
- u64  rxdropped;
  u64  txdropped;
+ u64  txbytes;
+ /* RX counters are written from NAPI, TX counters from ndo_start_xmit. */
+ u64  rxdropped ____cacheline_aligned;
  u64  csummed;
  u64  rx_pkts;
  u64  lro_pkts;
  u64  rxbytes;
- u64  txbytes;
 };

 /*
diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index ab5e6f2a33fa..08aee0eec01a 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
@@ -1703,11 +1703,12 @@ netxen_process_rcv_ring(struct
nx_host_sds_ring *sds_ring, int max)

  while (count < max) {
  desc = &sds_ring->desc_head[consumer];
- sts_data0 = le64_to_cpu(desc->status_desc_data[0]);
+ sts_data0 = le64_to_cpu(READ_ONCE(desc->status_desc_data[0]));

  if (!(sts_data0 & STATUS_OWNER_HOST))
  break;

+ dma_rmb();
  prefetch(&sds_ring->desc_head[get_next_index(consumer,
      sds_ring->num_desc)]);

@@ -1776,6 +1777,7 @@ netxen_process_rcv_ring(struct nx_host_sds_ring
*sds_ring, int max)

  if (count) {
  sds_ring->consumer = consumer;
+ dma_wmb();
  NXWRIO(adapter, sds_ring->crb_sts_consumer, consumer);
  }

@@ -1799,7 +1801,8 @@ int netxen_process_cmd_ring(struct
netxen_adapter *adapter, int budget)
  return 1;

  sw_consumer = tx_ring->sw_consumer;
- hw_consumer = le32_to_cpu(*(tx_ring->hw_consumer));
+ hw_consumer = le32_to_cpu(READ_ONCE(*tx_ring->hw_consumer));
+ dma_rmb();

  while (sw_consumer != hw_consumer) {
  buffer = &tx_ring->cmd_buf_arr[sw_consumer];
@@ -1853,7 +1856,7 @@ int netxen_process_cmd_ring(struct
netxen_adapter *adapter, int budget)
  * There is still a possible race condition and the host could miss an
  * interrupt. The card has to take care of this.
  */
- hw_consumer = le32_to_cpu(*(tx_ring->hw_consumer));
+ hw_consumer = le32_to_cpu(READ_ONCE(*tx_ring->hw_consumer));
  done = (sw_consumer == hw_consumer);
  spin_unlock_bh(&adapter->tx_clean_lock);

@@ -1896,6 +1899,7 @@ netxen_post_rx_buffers(struct netxen_adapter
*adapter, u32 ringid,

  if (count) {
  rds_ring->producer = producer;
+ dma_wmb();
  NXWRIO(adapter, rds_ring->crb_rcv_producer,
  (producer-1) & (rds_ring->num_desc-1));

@@ -1957,6 +1961,7 @@ netxen_post_rx_buffers_nodb(struct
netxen_adapter *adapter,

  if (count) {
  rds_ring->producer = producer;
+ dma_wmb();
  NXWRIO(adapter, rds_ring->crb_rcv_producer,
  (producer - 1) & (rds_ring->num_desc - 1));
  }
diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
index 03e20b0defd4..9293874b8251 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
@@ -102,6 +102,8 @@ void
 netxen_nic_update_cmd_producer(struct netxen_adapter *adapter,
  struct nx_host_tx_ring *tx_ring)
 {
+ /* Descriptors must be visible to the device before the doorbell. */
+ dma_wmb();
  NXWRIO(adapter, tx_ring->crb_cmd_producer, tx_ring->producer);
 }

@@ -2358,11 +2360,14 @@ static int netxen_nic_poll(struct napi_struct
*napi, int budget)
  if (!tx_complete)
  work_done = budget;

- if (work_done < budget) {
- napi_complete_done(&sds_ring->napi, work_done);
- if (test_bit(__NX_DEV_UP, &adapter->state))
- netxen_nic_enable_int(sds_ring);
- }
+ /*
+ * napi_complete_done() returns false while busy-poll still owns
+ * the NAPI. Rearming the card in that case raises an extra IRQ.
+ */
+ if (work_done < budget &&
+    napi_complete_done(&sds_ring->napi, work_done) &&
+    test_bit(__NX_DEV_UP, &adapter->state))
+ netxen_nic_enable_int(sds_ring);

  return work_done;
 }
-- 
2.55.0
