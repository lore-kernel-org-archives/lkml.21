Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564528;
	b=s4Pr6WeuvTZFoGhj7FnP7+yn0cBaTJBr9FUdjXJ7RHWSdHLxXe1Ycb0RkRtEvejNSSQg
	 YcxiEsywnCPbdsh0wTu9wOXGIKFKblJW+nij4uYSd+Ej8TurRnzhrDtd2qps4KoYRSnEb
	 jWfs5cL+BKmSHXAeaK6hDnB2lR/Pn34t4xAyLKi9MxbBGqrSvR66cywfFNB+gAqE892Y/
	 TKFcRhSh9GY1WFL68cTZeoHsIWCttS/wXbwLVG5/+LiLJOWVsL5p1FOgE2kwa3DXPLDd1
	 A4jZ0chJCMMkGcKw3XLOkvkdDraS0lX+utZ1rbAVgEimf5+bDhRCQwhApFL9I0lcGoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kAm12bZbFOnD5VAeXgch0G7T1RnnCWEsNDSzc4u030Q=;
	b=r5pYujTB0mepxj9siux45aHyyeKC247z+wwOSlP6dOvMwURI6yZrgk9iRiOKjQ2iww7O
	 DWZhJWtAQE00SdK8i0crzpSNL3LsL2ah+LXVSdQv0iit3KRWIyqe2Rz8HRXbQk0y5Grff
	 7V6j7ES6xIVr09T33r0QbME0zI5+XmZnH2uBWJVC72Z4Tb5Heb11KPnDCv9DFkmbP9l6n
	 VI5VYrfrURjUZG53xs/gQDNOV37mCEWfImsfjxGKIl72uGHoXSoWUod71hBjreHDt/GW+
	 DDu3ort/mZ0ZHRH82rqLmWcxVA3ouneSSN5BdHz3KS6hxBujzdcDHtQd8HfV1bruAkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qEBI0xiz;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E76F1606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:28:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E76F1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qEBI0xiz
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c525b413cceso263335666b.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:28:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564525; x=1798169325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kAm12bZbFOnD5VAeXgch0G7T1RnnCWEsNDSzc4u030Q=;
        b=qEBI0xizMLApLdmYuklA/IxfaO8pBhNPagF8w9O6ShvwyYYNp+WrEZk2i0MwLM5+3W
         iFJkbhUzx2tYz6YXtS2EwmWuri2FGsKrVLbIEBdlfc56HCoMRfhCOFOGHtSQogXOtX2L
         veEL6cuYpQnfrtBfqazeHJ2buc5Eo2ku0nVHLvl3fBnVmL8Sodg44hvajGPiNU/yUwp3
         edI0rRUoXraSpZa7sLDrBg47fUysXYmpdwMSPsGen4ECLahocUlX43xM8lpLSDT35zwS
         jJwOfRlm7ez9HlovwENq2c315sRAS84uQwtJiyavWAXfMntKsTQ4R62VBYpfFd6Q6tdg
         nltw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564525; x=1798169325;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kAm12bZbFOnD5VAeXgch0G7T1RnnCWEsNDSzc4u030Q=;
        b=a/HAAK4XmUZqlqQfkKc+eaWTtZF/7TCmfm37x7MbMGnl0WmoigVgy5OZQPKrdtrcf2
         DP/qfiXWFZsbSr9TxnO/ELTrFrTbkCQgsZVQd5LsMtWEjqDU2d1PhNBJyVWO63/3AFac
         MoG4/Y1uGzxlcFMfwrUcQrvz+bZN7bkzEA5BjiikUFlcunbdV9aoKosKPjSgutvDf5GO
         0FfU4zAqvBzUHqf1DO/CGYMWYBBjyXaPN9P507clZjHs9k1Tjp5izD7hrciMlqTXMFj2
         bZo57XNYatDtYkrxG5VJFpi5OqGqHKayS6VJa8Qx/tfy5qoEpdrLdVXXABCHucM27/LL
         9xAA==
X-Forwarded-Encrypted: i=1; AL+hErGlD65L//LPCL+ANp6467/ZWXRCMQkX5SjKnhC+mpVwzt+OBElZvaXEHIU76XsVsqvtswKou+/YGJ+7n28=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/M46Q75GyFKGJvVC1IwWnILsU7T3kGlt/+Spzn8TNqPk9Nkjc
	bp/UJSQTeTdzFZSc2j8k3Gr4ST6sxbaYdIOxjGiNPQx5SDLKI6RI5Zph
X-Gm-Gg: AZFdTZe5O2LmfpoMZEc5xvojvNLzH9zRY1ksy6Hl3gPozGfXgJrfMcqLYhfnSPqTmFN
	G2N1Cn6HxiUkNaina3Ak0qyiTMiFpHeEMjYr9ru4WhLXx7IAeY+vqR9B+XGjf1TSIReCNubeRy7
	Ho2qs4r5e5eKRcqNT3mZh6ovoVuzzwyabgItqH7PWmXcYbnzMFUTuiKV4ZLcm1Vx0H8dhD4Gjh9
	lbc6i4oHwARhPRk4TNra60+px1EikCPxvcvEacrjunZIvB8cuOF9KlDDE/MI5NNcrc4lDNKGRAD
	OHorzcfCHzO/K14ERHzqU7vq22M+GqxUjG+FXgGV/Ky45aXt412uYVg9I16vtGgCHMhtRPy+1vw
	ZAALVZXKVME43Tnzpb2Uh7lu9BSGEgeIJHAewEXtE9d/CIOjs1yn4zBEDKU/9aHRFbpeUZhIKvA
	R2a5pN/q+ZNOum7AC2+oPppZpvkoS/w3zP1akvNEBNqwOYPfwtqOPGX5BrV7WI8qTcug6fzYsju
	vqThpdDQtFQqk6J7pqlg76gi3SsUHKtHgVABZIPLSkW/Ei/mW66bRYqRr3XPoSzcDVOnwXeku19
	q1MfSKK3l69NXcOFu/bO75O+4swURyPIpJCD5pqWLtHVfOkkrZFeN5i1TQy6bD27OFktRE8T0DX
	P682xK55YnbCHsE1laZNgnSXGcNwFHcFXCsUq5hQvBLfh62ovmUdxBVS+RWAwCg==
X-Received: by 2002:a17:907:944d:b0:c55:5de2:9e3f with SMTP id a640c23a62f3a-c56a35a260bmr268960766b.17.1797564525040;
        Thu, 17 Dec 2026 19:28:45 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm2281186a12.23.2026.12.17.19.28.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:28:44 -0800 (PST)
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
Subject: [PATCH net-next v2 0/6] netxen_nic: performance optimizations for NX3031 (HP NC375T)
Date: Fri, 18 Dec 2026 06:29:10 +0300
Message-ID: <20261218032916.44339-1-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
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

This independent series optimizes TX/RX datapath CPU overhead, lock
contention, and NUMA/cache locality on QLogic/NetXen NX3031 adapters
(tested on a quad-port PCIe HP NC375T, PCI IDs 81:00.0-81:00.3,
firmware 4.0.596).

Note: This series is independent of and orthogonal to the earlier
netxen_nic series (PW #1235074); it does not supersede PW #1235074.

Changes in v2 (addressing Sashiko bot code review):
- Patch 1: Restrict netxen_nic_rx_poll() to P3+ adapters (P2 keeps
  netxen_nic_poll() on all rings), check napi_complete_done() return
  value before rearming IRQs, and clarify commit message.
- Patch 2: Clear recv_ctx->rds_rings = NULL after kfree() in
  netxen_free_sw_resources() to prevent double-free on failed re-attach,
  and document the dual-socket NUMA topology.
- Patch 3: Clarify that NXRDIO() inlining is a consistency cleanup.
- Patch 4: Replace lockless list_empty_careful() with a single
  list_empty() hint inside netxen_post_rx_buffers_nodb().
- Patch 5: Document the cmd_buf->skb ownership invariant in code and
  commit message, and remove series-positional labels.
- Patch 6: Rename netxen_post_rx_buffers_locked() to
  __netxen_post_rx_buffers(), detach partial RX refills directly via
  WRITE_ONCE(head->next, &buffer->list) without a stack-local list
  head, and frame as a cleanup with micro-optimizations.

Live testbed (eth2 192.168.5.244, 1000Mb/s Full -> OpenWrt 24.10.5
MIR3G MT7621 at 192.168.5.1):

  Test (eth2 -> 192.168.5.1)    Stock      Final (v2)
  ------------------------------ ---------- -------------
  iperf3 TX 4 streams -P 4 (10s) 904 Mbps   934 Mbps
  TX4 TCP retransmits (10s)      391        2
  ping -c 40 -i 0.1 mdev jitter  0.041 ms   0.037 ms

Herman Semenoff (6):
  netxen_nic: use RX-only NAPI poll for secondary MSI-X rings
  netxen_nic: allocate ring structures and buffer arrays on device NUMA
    node
  netxen_nic: inline P3 MMIO doorbell and status register accesses
  netxen_nic: coalesce RDS ring locking and skip idle ring cleanups
  netxen_nic: fuse TX DMA mapping and descriptor fill into a single pass
  netxen_nic: batch RX free-list removal under rds_ring lock

 .../net/ethernet/qlogic/netxen/netxen_nic.h   |  19 +-
 .../ethernet/qlogic/netxen/netxen_nic_init.c  | 174 ++++++++----------
 .../ethernet/qlogic/netxen/netxen_nic_main.c  | 153 ++++++++-------
 3 files changed, 171 insertions(+), 175 deletions(-)

-- 
2.55.0

