Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325139;
	b=aqsJfU3bhszfi2IJL6BE/Prj6JJ8gRm0j1VWQI++KZwauWjlU01Jm298nqsiBrGeT8Dm
	 on6H6LqH9FdY5vMiKAyvpUs0aLBHlcQyPcwUuoZaMl57EqPUEbn8PwaKp/R/6mI/aoZj1
	 UE9ouCcYA8H1Nunrd+TcYu9Yx/x3/bK9aS206X7XE85svS3eteki7NzbwBc/e2l6aU80/
	 rDHP1t3V2XNkRsV3mxUgnoGD4CF5QwUwFKJn9ZHDNfj004jqBVqvQhU1z7fqoDhcRjHY8
	 MV6A7ELSqamI7bWrRsHB/Phs1xiE2lAHCMMZDNJMWscullpsB8LpoFy2ZkkW34HYoGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qzNmse/OsppTTmKo7NbWmW+p/0PJ/SuRmtGtAdIaONM=;
	b=fe0Wm4mLNuThjT0gJOD9Ko0NbGrT4Fce9vuxwSvNK0y0Ux2tqaaUsTyqiVE6D7gVvaoC
	 E5CUmP2mRjjRjW5ykJ1yqljeK2zGdeFjfdV8rYPlrvbGDErdmMwufbLnoLBCFwqawKlP2
	 NNpV7DUQRV91MBJlyh77bHW57XQIU/UHKuceOQCZJivvXB1mYjcS8Fdq86yw2ZpBkU4C2
	 +D+i2K5hV+YvcWk0OqIlkHRHw541e7D768O+Nsr6iByLJKdU/AuSTPQTT0vOv0Zb3Z1uV
	 5SmdpBD2Upiy2x6Pqm6eDNQ2nt3tNLKLYl/1biF0pl6PG8/RP8t3C1OH4e3DgyKx9bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WaqMcw5y;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D251606A685
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D251606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WaqMcw5y
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5552e47aa3so76268466b.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325137; x=1797929937; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qzNmse/OsppTTmKo7NbWmW+p/0PJ/SuRmtGtAdIaONM=;
        b=WaqMcw5yYaZZ3gxeTd0AKv8zu0QdD2+KdukzKgzXRpRLajK5Wo61Wev4tmrC/W+VwI
         IpswawNWt0oFl/xOHMKTWdGIetijjMWoEtgjPElgI6lyjaPC7w/ccRfHg327joooJ8HJ
         +fdfPHTnFcBurb8PgyT4iMeZxZJ621Pq26d1gXj1CV9rMc3/OfC1y2riPvDfeM4/crx8
         ST/Evfm+LJLQUoDGTbrBpRWl02xW0Wcb9OLYvsxCYshAjA5boDdOm0y/EGf0zF7K1Aon
         Iimj/n2ZnGarPfpfFdNnH8UfR2XcJa4UXFMcphdXJaBIhbPmqmmw5Ptyg2MKN4n8JJoy
         nGIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325137; x=1797929937;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qzNmse/OsppTTmKo7NbWmW+p/0PJ/SuRmtGtAdIaONM=;
        b=ogufK2dx+e1f7znVCDKA0OzHuL7VdR4+G1lOXKBtU/HuKMQnkw22PZIUipjQzJ/+4T
         YxxnAgNmWRvb/Sl1aD7Iix9T8lNmIV7NkaBz8YYQVps76SQ7QIkl3Y49wqNtZiP86PyO
         nDx3lf4oWk2m3qDCR/Uxwuv/li6Qj3Su6mWOzrng/e4CM/bII59vhktGO+0EF6oelYCF
         whvATZgZBxb0o+oMpfCEcL9M29AB2LfA3WPB0E9Ti0F59WeoQiOfUNh7rtUSrAq0+j3h
         SCCLSlSioIUcDxF7mA2HM18mIs227SkE8EUPh70EFxCBmiZ90ziG0a1wH4HCFfp8Sr+j
         I/VQ==
X-Forwarded-Encrypted: i=1; AL+hErGYsvp810+esfghV1oMGhUCppDhIU19LmCOQlMhRuZIzosvOv+Bp3OwTCXs6CZn1keMwM3Zn4CTljoDFjo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/d46W7UgifocsOWdbQ49Zy2rNZ9X04xGbsgY4ikih2oU5NHAbz
	49/cAfbcCHaX5ES4f63+zPxXBoo3UbnWYgtnbZhxzFk5K6jzbekyk5hV
X-Gm-Gg: AZFdTZfUBMDiCwkSni1uDKhkAYJNiEh1QbGvywAwToXcnzEbbU3scFDgftAOLkoURWu
	2zK+rhZWhPMAJDlWCdyFV6H3NEjFX9UXhkc6dlEs7AFOFlZ5hIfQhAVkpFhnBnrPgwrGoicDMWE
	qfIzESJl0wL1/hJFMwnkEYBOJGMc2viMvYmRs6b0e79LvOxG6raGwNWyBpq5zDz4tZpp99wc+yf
	0ssefxDW0y4Dfjck9Dmj6QCuPfvfVqhfSW6wDypK7qEeHyJoqvs3VsCGRsIO3cex3fzMCTBgjei
	wMWbemS7kytzFact642p95ZKLxhY1IqiQdHlgCTjqYyK3OBs/bzZcV4jdoZEX/TENpm4TGWVP7h
	Lo8ng3S0vAvHGuxjgA7eN0MSDnkGbY1TBdszOMJZmdC/gmV9bADZ8+GrBMiDzGBwDMRD9ITtrY5
	qufTY1eWcnRrq3dijOhXXpjDTvTcrismHSDi0xxhaFQi+y2T8eL1GGxxfhltCN+eIY4cwcuQ6xx
	IvbXNwNyAEysCqvS5bMFYfJeTXO8Jw5u3IuO68S4zsHTekkxlf+rpS4OZ3Z1VuW4SPIKpOlcCRO
	N3PP8GBn0Gwj+iF0D6Pfrvs4tv8DrKSrWOxGHltplCGPq4pKUXL8ikhv+hs1PK2nnc1bkJUw7LN
	z0gU05ZFSV43WYBlYTwJ2u4kPoVTfnFryFhLqsJvq
X-Received: by 2002:a17:906:d54e:b0:c50:521f:13de with SMTP id a640c23a62f3a-c564b84208dmr119228566b.35.1797325137147;
        Tue, 15 Dec 2026 00:58:57 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ece1sm33637166b.37.2026.12.15.00.58.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:58:56 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: netdev@vger.kernel.org,
	manishc@marvell.com,
	rahulv@marvell.com,
	GR-Linux-NIC-Dev@marvell.com
Cc: willemb@google.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-kernel@vger.kernel.org,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH net-next 3/6] netxen_nic: inline P3 MMIO doorbell and status register accesses
Date: Tue, 15 Dec 2026 11:59:10 +0300
Message-ID: <20261215085913.21936-4-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215085913.21936-1-GermanAizek@yandex.ru>
References: <20261215085913.21936-1-GermanAizek@yandex.ru>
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

On P3 adapters (such as NX3031), netxen_nic_io_read_2M() and
netxen_nic_io_write_2M() are trivial wrappers around readl()/writel(),
yet NXRDIO()/NXWRIO() dispatched through adapter->io_read/io_write
indirect function pointers on every TX doorbell, RX buffer post, status
consumer update, and IRQ rearm.

Convert NXRDIO() and NXWRIO() into static inline helpers that call
readl()/writel() directly for P3 while preserving the indirect fallback
for P2.

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS, Linux 6.6.119) at
192.168.5.1 (10s runs + 40-packet ping):

  Test (eth2 -> 192.168.5.1)    Stock                After (Patches 1-4)
  ------------------------------ -------------------- --------------------
  ping -c 40 -i 0.1 min          0.461 ms             0.434 ms
  iperf3 TX 4 streams -P 4 (10s) 905 Mbps (recv)      922 Mbps (recv)
  iperf3 RX 4 streams -R -P 4    649 Mbps (recv)      674 Mbps (recv)

Back-to-back 6s step measurements in the same test run:
  Stock:   PING avg 0.658 ms, TX1 638, RX1 464, TX4 934, RX4 558 Mbps
  Patch 1: TX1 714 (+11.9%), RX1 621 (+33.8%), TX4 954 (1 retr), RX4 626
  Patch 2: PING avg 0.426 ms (-35.3%), RX1 620, RX4 613 Mbps
  Patch 3: PING avg 0.411 ms (max 0.740 ms), TX4 935 Mbps
  Patch 4: TX1 642, RX1 393, RX4 635 Mbps

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 .../net/ethernet/qlogic/netxen/netxen_nic.h   | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic.h b/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
index 3d36d23df0c6..121c6a41ebaf 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
@@ -1688,10 +1688,21 @@ int nx_fw_cmd_set_phy(struct netxen_adapter *adapter, u32 reg, u32 val);
 	(adapter->crb_read(adapter, off))
 #define NXWR32(adapter, off, val) \
 	(adapter->crb_write(adapter, off, val))
-#define NXRDIO(adapter, addr) \
-	(adapter->io_read(adapter, addr))
-#define NXWRIO(adapter, addr, val) \
-	(adapter->io_write(adapter, addr, val))
+static inline u32 NXRDIO(struct netxen_adapter *adapter, void __iomem *addr)
+{
+	if (likely(NX_IS_REVISION_P3(adapter->ahw.revision_id)))
+		return readl(addr);
+	return adapter->io_read(adapter, addr);
+}
+
+static inline void NXWRIO(struct netxen_adapter *adapter, void __iomem *addr,
+			  u32 val)
+{
+	if (likely(NX_IS_REVISION_P3(adapter->ahw.revision_id)))
+		writel(val, addr);
+	else
+		adapter->io_write(adapter, addr, val);
+}
 
 int netxen_pcie_sem_lock(struct netxen_adapter *, int, u32);
 void netxen_pcie_sem_unlock(struct netxen_adapter *, int);
-- 
2.55.0

