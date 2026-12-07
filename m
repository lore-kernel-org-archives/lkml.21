Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.22.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611975;
	b=uP7bMDUuP37iYelJwgz46/JfgWptNjynzJgElQ8M352LXaJb4kTBNBMtUU8p7rsfMZFg
	 cQVrJKmnYz5T6Jy+8EGBlwFpsWRWTgyOFy3AoqJ++C+DjRa/B9g728fyAkwUcsCIezNR3
	 KpP/SAF/1+WXgo2btRxGTPSvnI/Cu5JwrpkSH+IqDEn4mLgpqi4zDmSyKW5xRB3hgeLM1
	 9egOH9BsM6oRiV8Evpl1CyZgCW6xLzxgUkrclX6b+E6iIKBB0HyQT6IkPY38zLSr7p5AP
	 lfWnx3nhM5BdAyiIG9xG85/2cqXsNsguGzJnoUL5RQkNMOPeCw0qZxTnC1d3DFE8sNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611975;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=MOGhISY+Zkl4FbjONDmHwnHNg6ail5Kr/pd78JCvgOA=;
	b=SRTNK3FlctmXjUIT5WdlhDPIPfy5pdbgoqdKxSMXZ4MCcsS4c9IC9IZ+HZZCwgfZLDe0
	 mK2Wq2twTQpRrDrBWMtMk+ngVK+YzorF3ismRYJbdb9UU2RdxQUFNtELyw8xCV8amlxaU
	 Uso9/lMwtf/AoA9fpOu4xKcluIEA4sqgHtAQJ9lRJofWolDykWLecyhnnFTEajMHP5gxh
	 3zsvlqjZbrDU71+/csvf+P9+mq6RFW0nm2zA1+oRRnk9PPh1RLPi4kxOQETEjS8yjd3wU
	 gNKTgfTL1twR+0ooywWxbcNdHUoJhv5bpsBYlgRk4CKWl+RtmO0Dvbpon4mE2zpvjDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mucse.com;
	spf=pass smtp.mailfrom=mucse.com;
	arc=none smtp.remote-ip=54.207.22.56
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC876606A32F;
	Mon,  7 Dec 2026 02:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC876606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mucse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mucse.com
X-QQ-mid: zesmtpsz8t1796611770t63de18f5
X-QQ-Originating-IP: 51zO7EK43OgW0uOdgLS5vckJRUulYG9cr1zyiAcafRw=
Received: from nic-Precision-5820-Tower.tail7b ( [203.174.112.180])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 07 Dec 2026 10:49:27 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 15081777982680534172
EX-QQ-RecipientCnt: 11
From: Dong Yibo <dong100@mucse.com>
To: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	vadim.fedorenko@linux.dev,
	u.kleine-koenig@baylibre.com
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dong100@mucse.com,
	yaojun@mucse.com
Subject: [PATCH net-next v4 0/5] net: rnpgbe: Add basic management and statistics
Date: Mon,  7 Dec 2026 10:49:23 +0800
Message-ID: <25EA837B857E65F1+20261207024924.2204574-1-dong100@mucse.com>
X-Mailer: git-send-email 2.50.1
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:mucse.com:qybglogicsvrgz:qybglogicsvrgz3a-1
X-QQ-XMAILINFO: MDtx/biGLO6V44GHjQGkBqn0JtSumAxcY2IsBAT1/CbAbfaG9h6hKLhV
	l9EvqPrmHLh5r7mRE3C7JcFwnrhA9lRMkH98qJlM0sJw3Sdp71vMUvPF3CJXt2txCBacgXY
	bnEnTEf+8QEfCntAm4Tu/mdstfn/S3htUJLyb12+Y1Dcf6BbKe6ChWIxcHQIrB7RJKDat+i
	z1vTE1QIWTmESR7LFI8X7G1nc3fdGcXv+BMEAaBUVAglp+mh/cT6kDjP/bFD4W3VBLW/adR
	f0w+iKvgyXxQdCdhNz+kEluTtH4EFT6/rGNQaGnkazSymvx/Pp25c/1mz8a6Us9CZsmycBp
	NpQHId1ZZis5Qcf9aArjn2vhDC672ccaChCjpUbG9R+nDIZr1rzrHjGDCqav6UodokN4o0/
	6cFe04dQsp4yid4aD4eknApzpd7kNoEMOkgwHgHLpG89uQT87eWtdIa/ypgx+BTrKwegEeE
	fUYpd5mju4sf6lShRWovoYa+UjGNNhoRzPIXAljfovzlgY+XgdoE/ToLWn3dJWkQ0igLBAr
	S489RmmPkH2yddvIGGDaVMZjY/jm1WuSBeUXWFPpDwZywblK/tK3QL9FrUuiC5E3oLP2Jdh
	S4LeptoFwL4CmOkwzzQFasuI7J1osI42He/bdjE/hVi0PPyvK+tYb9DEUi0ITnLGILhWIQp
	9MUz0arCgH1C3kZ6lyeqeuce4dfILiXdHOxQ73VKkWtDeOVstimRr+RPlWE8nDi3yUMeZM9
	yPDqqQuudCiloRUyVCcVyGMUGu9ld763yg2k2iOtaeTR9REUYAYt49/oSP0iELd3OoPjHgN
	o8/iFtFaNheo8dMx5zOqrWKz7gQmExS3OvlpS+V4XBY8evAPc8gPx9hC21b+zvAGmJMDFpU
	rWNIzVaHWO8e8I8AyvS2J3NelxTkDe3ghDgN4D1BGg34YzNMFCZSOGadMfCR/bOIWxc9Zos
	oiiPPUKXfpIdtEIHE4e+3tibP8O4jKB/H7r6yxg70NENA9jjmyMrokkG7js5m0S8JRGYIpN
	itiACoTw8OocUjkk7VgtqFo0CbYdgAGJB+qw8+3jNOexYekGyOUrrLzZ8YYk8=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

This patch series adds basic management and statistics support to the
RNPGBE driver.

The series introduces:
- Basic ethtool driver and link information
- Link settings reporting for copper, fibre and backplane ports
- Copper autonegotiation, speed/duplex and MDI/MDI-X configuration
- Primary MAC address changes
- Hardware and per-queue statistics

RX packet and byte counters use the same accounting for rtnl and
netdev queue statistics, counting packets delivered to the networking
stack. Driver drops and allocation failures are reported separately.

These changes allow users to inspect and configure the adapter and
monitor interface and queue statistics.

LLM assisted with development, testing and code review.

---
Tested on N210 and N500 copper ports with firmware 1.1.8.0,
using an external module in a VM running Linux 7.3-rc6.
W=1 builds and Sparse checks passed.

Changelog:
v3 -> v4:
[patch 5/5]
1. Count only RX packets delivered to the stack in both rtnl and qstats.
   Keep driver drops and allocation failures in their separate counters.
2. Remove the separate delivered counters and drop_bytes bookkeeping,
   preserving drop reasons and NAPI work accounting.

Links:
v1: https://lore.kernel.org/netdev/FB722C2F25FE9005+20261106112420.43050-1-dong100@mucse.com/
v2: https://lore.kernel.org/netdev/BD205A7832D36E7D+20261116030917.1329989-1-dong100@mucse.com/
v3: https://lore.kernel.org/netdev/6C54E9FB2E95869E+20261124060436.410989-1-dong100@mucse.com/
---

Dong Yibo (5):
  net: rnpgbe: Add basic ethtool support
  net: rnpgbe: Report link settings through ethtool
  net: rnpgbe: Support copper link configuration
  net: rnpgbe: Allow changing the primary MAC address
  net: rnpgbe: Add hardware and queue statistics

 drivers/net/ethernet/mucse/rnpgbe/Makefile    |   2 +
 drivers/net/ethernet/mucse/rnpgbe/rnpgbe.h    |  23 +-
 .../net/ethernet/mucse/rnpgbe/rnpgbe_chip.c   |  57 +++-
 .../ethernet/mucse/rnpgbe/rnpgbe_ethtool.c    | 254 ++++++++++++++++++
 drivers/net/ethernet/mucse/rnpgbe/rnpgbe_hw.h |   3 +
 .../net/ethernet/mucse/rnpgbe/rnpgbe_lib.c    |  45 ++--
 .../net/ethernet/mucse/rnpgbe/rnpgbe_main.c   |  21 +-
 .../net/ethernet/mucse/rnpgbe/rnpgbe_mbx_fw.c |  42 ++-
 .../net/ethernet/mucse/rnpgbe/rnpgbe_mbx_fw.h |  26 ++
 .../net/ethernet/mucse/rnpgbe/rnpgbe_stats.c  | 241 +++++++++++++++++
 .../net/ethernet/mucse/rnpgbe/rnpgbe_stats.h  |  37 +++
 11 files changed, 720 insertions(+), 31 deletions(-)
 create mode 100644 drivers/net/ethernet/mucse/rnpgbe/rnpgbe_ethtool.c
 create mode 100644 drivers/net/ethernet/mucse/rnpgbe/rnpgbe_stats.c
 create mode 100644 drivers/net/ethernet/mucse/rnpgbe/rnpgbe_stats.h

-- 
2.50.1

