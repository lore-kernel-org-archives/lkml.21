Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754263;
	b=gr71aYeoyAnxHJxzmYQtKfFmDxvAwR+I+VDRvP/nHbJK8u/2Vz8uOFUj+Oq8pxb6gkL0
	 fsoUew50mFzqdoqLQ7oAZ24aMqcqupaoXyIZgamndpZYtek1dgkyBX/zmdWSabdkrpk0z
	 t5b8GinBRvUaDz+VZhorrdoiF87Prqtlkw40ZqiYxCKeqTIp0UvgeE01K9pGlDNjUY15k
	 fYBln2vvTncH9sfmVfPuVfaitmXik8PmcKu94u012m5ZJA7x0gH06ANLJ9XJE1d76oHT1
	 zaugmJ0pgVmMADCKsD0bKOSid9AFY6QOCBE3SZ0lvfG2CoMU6ZXFqmMmeJrAnGPbiag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=6GGJ7QMWHUtUh8PmF9FVmckqyUUXzAGZjKR+whg7WWc=;
	b=0mMVvEjUUE4Kajwf1JWhqOJ4Wl92ss38FQpAeOkBmBQF3L71bBX6KvI55OrCrfd1trQZ
	 bYQPR4g6I9AHM1pIam1nNRr55rlZWjs0SldF02SusezB4hFTatlYKUTyOH6QC2vjarfm/
	 nGQPDoaim9vxODp87tDMqgo+CLmqhw0T3D3SmLwoGBlFxQpC899Ux3jkGWhPgJCJG5PX7
	 ObbB++tYQ8yydsOh8kxMm7gfqLS+CC+t2fQUI4eXu6WhNC9OnPKehUzPjelamqCkd6XK4
	 iOGnb+y6rD2wmEreTQDOoV7RKvILBczn5hHQIAo1m3fDZopdznY9a7yFe9YM0GJ7mpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hqdMJe/G";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B871B606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:24:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B871B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hqdMJe/G
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so60268a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:24:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796754261; cv=none;
        d=google.com; s=arc-20260327;
        b=BzwhRnrOEgEYrEE/gQ4mJsuHMLOFIQwP+zT6OvjKKfTyOaaboGstz+0G+Hmxn2kjEp
         HJ2bZNS5IHKkS4xrTV6HtVfBCPiEPe+IRa99Owbpa3xmwcxKN7argOAkRTptoqRgqsC4
         9QtEzOF6wuykscJRcPuSbGJwa+aQ/thn4OgmtJpFL/xw13chUep8YWfGenqKEpbg5d0u
         MI2N8/wUrLCwhGmtyZdbU5809Cbv837PRPfh1dugIiJKC4K/1lEdYI7WJJWG3hHzTPL8
         uBx7LBrX91zAXIlMtL56+4NTqfd+T71jW12VlkY8gV3b0DSSx8u8ukDisEQNVjo2iR4y
         FZlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=6GGJ7QMWHUtUh8PmF9FVmckqyUUXzAGZjKR+whg7WWc=;
        fh=gfgrZ6cd809JNHV4THZ4zCoiGeUVlm7vyISFU1oyEOI=;
        b=I/Kl6JVseK/JXBn/ELI/YU2xev3q7becjZq26Sfgs9+0LAJY0JMmRjY18NIRfTXOTb
         cVKwhmUjbbggasplinQd4PYg+WCwJuAswdg89Y7lnJI1gyB5kLcSGbxl4n8pqdsNIwzL
         7CrSRK4RbzEz+IStckYsIOsUlmdcCCabiGO5409SwoXCsy1iPwn0dEl9qE9NI8TefLYz
         nGW6VLSIh7sj+ESKSEk4fHQNnn/Oggfji8fU4upXcK6p+ZeCMdOg8ZzZGNAXqLNw/V8t
         7mFYpRkgh59dJraoFifVt7/08GYSv+n9nRdlbFqmAqSJTA7EBMrcDfT5I6zzmkObE2fe
         jDug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796754261; x=1797359061; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6GGJ7QMWHUtUh8PmF9FVmckqyUUXzAGZjKR+whg7WWc=;
        b=hqdMJe/GSupfbOywZxIBigup/Qpu+bIO5jmpkKQoI3kUggYZUnqMNrAs4fef6ih1zQ
         48Lzm/bK1AEE3OdBcNyjYd51M7+Wea6f1KS8r6VGdQcJLOe9dHSXO9ARDw/Qn+OLo/lf
         RNBwn67/LCai0A0+c0c2bdKxrRmtixWv5OVwwCG4L3Dq3nA2p3iOUwcbBnStb6YZchsP
         McP48or83CG4ZPQ2FOpRaluCziJdZ+3PJnA53Q288UEEEiWon9XaEwLLWyBJRIRhw64O
         PVSP78tB0Njw15eqZR0HlltHDXAeB2MQh5spofRTyriOBAOI271oac/MV/cFcl2BGBV8
         i11g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754261; x=1797359061;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6GGJ7QMWHUtUh8PmF9FVmckqyUUXzAGZjKR+whg7WWc=;
        b=Or+10l1NYN+Y6WLs2eNwf+cGSLATPRFwOCYsWaFHGXYOdQqOj44AJyK7DhKr2C0iji
         OGFtRvyQtPkCQmhb5VBGRhKyUyCRCv5RY8/4ME+hh5++uWFxbZ/IltMZfIuLoVRBSoGh
         4lou2AAN5ZrenPlDpuMgg2bqKRINpHDwk9ZgILiDE4OSvA4yUyI9hQGcquEk2bVV6mku
         qt4/vNxfrG34b9lgDN2KHYK9luFnbYUwTTTpvk3BDFapqwTLK3pPBUSAvfqKR98hWkcc
         g9+vHn2OpPzPWNYSJI9nEuK1NxEcZzfC4dLZo8rDWOi0fFAzq3rJD2nsajcl5OXxeS8o
         Ie6A==
X-Forwarded-Encrypted: i=1; AL+hErFQGVKE7XeYLFJSGWHMQi/l/ghVPRqOxXtwyGx/V6ybJhRkH7Uo31auYN2GOiVr7E2+O9Iqv9ufd7Mz8X8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbH/DOUPFol9pIC6Njne3g6irImnocq7i/1KEJzvWo+YCkuuA/
	W6+3iLsl3c0fc8PwIrpqAjj1nGy97W3Dk9HCekgZ9As+XMSzlMchmk3LvyI8NJWpI5u17LkEQtY
	0/ZMMvb9vKOpRd1TDlMkxtGUyRpGudmU=
X-Gm-Gg: AZFdTZcWp1dWo6uop2M9Wtz6nMxkhljOH5JTp0/HX2r8qwpwya/W/eUMguCXT4AQq9q
	TPbIU5+2yk4GdEeloYIUOuDfjXVKi78Q3ztPTlgdKb3AJxMRe34hfVIQvdRLMBCgLQsDhBwhWOc
	ir7yMAZkH11cj53exYfcMmfE2eorEuUBZdMTXnnmu+noAMFbkbo3hIUT1iL3eF/rR4iqHxJa1v+
	uBPdlpOeFnX/+83EVD0zYklKvlzmbvsNVtmdv4TTtd9laOcYxDUkdEMMKasidU1prH0spQQPqdO
	zRIGLRUb4L+6JYFWYwsZWpEncBtttOPEPt2R2hqvFlCgNa9E9mfmG7FGR4XhoTlPwECPwv2ZRzV
	w2hx6E6WLkN1vWB6FC2Zvb1zOOXrWsAK+geZUtKyYuHDt7+dEDXBJN8KaTjbggjr2vvar+ca/Qy
	in9m6HbGY0A06rxSBR/Isrlds63pRfTtge0Ml/XnF6vuyOtiyV
X-Received: by 2002:a05:6402:4501:b0:6b3:baae:fd29 with SMTP id
 4fb4d7f45d1cf-6bcc1837ac9mr9805897a12.23.1796754261017; Tue, 08 Dec 2026
 10:24:21 -0800 (PST)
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
Date: Tue, 8 Dec 2026 21:24:44 +0300
X-Gm-Features: Aa3M54rkbLnXtSi5bwnaHXrpMXGR22d0zGV3xEKsBwWN7A2zr7qbHA9sudfotyM
Message-ID: <CAMnMt5YZ+rDvHhauREUT-TtjqssoRseFkevngTii==Sr57Vvcw@mail.gmail.com>
Subject: [PATCH 3/6] netxen_nic: inline P3 MMIO doorbell and status register accesses
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From 56517ff1e06f989ebe0bdf1e42ac73069fc08db1 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Tue, 8 Dec 2026 19:07:31 +0300
Subject: [PATCH 3/6] netxen_nic: inline P3 MMIO doorbell and status register
 accesses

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

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
b/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
index 3d36d23df0c6..121c6a41ebaf 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
@@ -1688,10 +1688,21 @@ int nx_fw_cmd_set_phy(struct netxen_adapter
*adapter, u32 reg, u32 val);
  (adapter->crb_read(adapter, off))
 #define NXWR32(adapter, off, val) \
  (adapter->crb_write(adapter, off, val))
-#define NXRDIO(adapter, addr) \
- (adapter->io_read(adapter, addr))
-#define NXWRIO(adapter, addr, val) \
- (adapter->io_write(adapter, addr, val))
+static inline u32 NXRDIO(struct netxen_adapter *adapter, void __iomem *addr)
+{
+ if (likely(NX_IS_REVISION_P3(adapter->ahw.revision_id)))
+ return readl(addr);
+ return adapter->io_read(adapter, addr);
+}
+
+static inline void NXWRIO(struct netxen_adapter *adapter, void __iomem *addr,
+  u32 val)
+{
+ if (likely(NX_IS_REVISION_P3(adapter->ahw.revision_id)))
+ writel(val, addr);
+ else
+ adapter->io_write(adapter, addr, val);
+}

 int netxen_pcie_sem_lock(struct netxen_adapter *, int, u32);
 void netxen_pcie_sem_unlock(struct netxen_adapter *, int);
-- 
2.55.0
