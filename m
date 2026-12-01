Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.86.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796086676;
	b=Wh5cE5q1BN/Q6xRERQU8MESoDW0ZZOTa8dtvt4bgmVqkTGuOIe3nbQEyeAx9aMyL/fRe
	 E4yoI6jJLyWIXuFRnJl+1M+I6FouIpMWv7AcK2R4S9xS3Z5uIiSuRInxlhSmOoDQla3Bv
	 ZhfVXgGrxHwd3mGE1Y1x2HdnyvvDsdxVSxtNq2iKRnd/ewWO6j36FWN13lSePRc0AKHnH
	 0koSJ03njk7yYyp63oLB97paFRsZvg+WPh5A6AbYXCwtcAy2awBclEHjOyrmxewflyrk1
	 BijS54HhTcgmB7ixdIg0CkfqdBsUrUYxyQF1SHjqXK7xMiYFGl+zBHMPvFB3a31mGJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796086676;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Outbound-Client-TLS:X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=Mk3tIUGjBL/PXBNxAwajQLk0smAr2v80kSzTm1pdjTE=;
	b=WUcW0OkmEOKyNoxLb5KmwCBwN6k8H3q2SCUPSrnBbxyWU9GO9mAQIOPFJW201nT11luq
	 2CPXqXiEuMSUMKFV9UeYTG5S071iRL7m1OAK/19ESX62qjicWXnbFGKcxtRlYS3wJcbeq
	 F2Y04i3sYv0Bs/HjmzjbGB6zlifuOU3liLU70J+UoWhqdrDXjY06LSYDd9SK7jAfmD3Gj
	 rtgqo80VQbNNhhUVmfVfs61oPmyg8MDWtr1HHrC9IDF6tMGOl/3kX47u9A08aKJGylM0v
	 Va6j1yG9fdjsADOzJnt9ACnow903aO6Vc0E9DXvEdfEpcsIaeusBiatbOwwsNqkF7kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=emRGYESo;
	arc=none smtp.remote-ip=173.37.86.80
Received: from rcdn-iport-9.cisco.com (rcdn-iport-9.cisco.com [173.37.86.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA33606A329;
	Tue,  1 Dec 2026 00:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFA33606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=emRGYESo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=7152; q=dns/txt;
  s=iport01; t=1796086676; x=1797296276;
  h=from:subject:date:message-id:mime-version:
   content-transfer-encoding:to:cc;
  bh=Mk3tIUGjBL/PXBNxAwajQLk0smAr2v80kSzTm1pdjTE=;
  b=emRGYESoP58aFHNhEssYJyU+StfAETX/Tm/WAraJRQtZSvbIPd8oliPb
   R5e+TSIGt+fG7w8+lpUAx35hWaGOf79yB35TywlKcMNE4yOS55va4ZOD1
   2HMny1ni74X3dv0x5cbM1Ys/pjT3lEZg480hWrgdJk/mBOSIboXeX9TBE
   SZIJii8JZCL3Knnq3XCtBJsEuTiIDONFb2HIZaYRHpZmoOYNfEVgqBYCn
   YwL/ciNc7KRbLynxw796WwWEyV9k1P/BBBg+GlIP/7byPBpTArFkWeNnl
   QOR6VtDFhVhDY1dTgLpxnQ/UUvPrZxQPkmRdyuE0N2+MwmPIhFxvPlEXl
   A==;
X-CSE-ConnectionGUID: KM5q7U5WQtCCGjpwl1SQIQ==
X-CSE-MsgGUID: dE3tc2Z8TC2eemb1taDGkQ==
X-IPAS-Result: =?us-ascii?q?A0AEAAD2GQ5r/4//Ja1aGgEBAQEBAQEBAQEDAQEBARIBA?=
 =?us-ascii?q?QEBAgIBAQEBTIEwBQEBAQELAYNLYENJBIRTiBuHOIIhkVOMWRSBag8BAQEPS?=
 =?us-ascii?q?gcEAQGFBVEVjT8CJjQJDgECBAMCAwEBAQEBAQEBAQEBAQoBAQUBAQECAQcFg?=
 =?us-ascii?q?Q4Thk8NkBUnQhQ1AiYCSBYBEoMCAYJ0AxEFAboKeoEygQGEftlLgW4GFYEKL?=
 =?us-ascii?q?gGFc4JuAYFxhAk7hEMnG4FJRIEVgiqFShUKAYN1gmoEgQ6BFIEMglaFN4Qbh?=
 =?us-ascii?q?AeIdwk/gQIcA1ksAVUTDQoLBwVjUjMDIAoLEhIYFQIUHRIPBBYyHXAMJxIpF?=
 =?us-ascii?q?y9YGwYFgRxzFAQTgRKBA1uBKyZdASGBBoF2AoJRggACAUZBDgdFUwklQxJHJ?=
 =?us-ascii?q?CIIEgkBExosCoEaNTwJJj8VDGcIAxoFQAIfCAINDHI5EDAcJC8FFyY8GweBD?=
 =?us-ascii?q?CcdGxcOAigGFSELbhgNSBEsNwYPGQQ9AW4HlDSCLAE5NwEBDRE5DxQJCytQB?=
 =?us-ascii?q?wkiDwkGDyIXBBYBAg4GGAELESmSYwc8gnNJjCeBNmuBNZ9chCuBaIo8lVQzl?=
 =?us-ascii?q?2qSImeZCCONZ4ohi0kYAQKFN4FoPIFZMxoIGxU7gmdTGQ+VdoFBiioBvx0mM?=
 =?us-ascii?q?gI8AQcCBw8CgXOEXosiAg8XB4FPAQE?=
IronPort-Data: A9a23:4IfcUqM2zT3wpkrvrR13lsFynXyQoLVcMsEvi/4bfWQNrUoi0TICz
 mMcDDjSO/yDM2rxKI1+PN++pkNUu5LXytFgTnM5pCpnJ55oRWUpJjg4wmPYZX76whjrFRo/h
 ykmQoCeap1yFjmM/ErF3oHJ9RFUzbuPSqf3FNnKMyVwQR4MYCo6gHqPocZh6mJTqYb/WVzlV
 e/a+ZWFZgb8gGYsaAr41orawP9RlKWq0N8nlgRWicBj5Df2i3QTBZQDEqC9R1OQapVUBOOzW
 9HYx7i/+G7Dlz91Yj9yuu+mGqGiaue60Tmm0hK6aYD76vRxjnBaPpIACRYpQRw/ZwNlMDxG4
 I4lWZSYEW/FN0BX8QgXe0Ew/ypWZcWq9FJbSJSymZT78qHIT5fj69ZLUVhpANAnw/pcKk5M7
 eMccQs0TynW0opawJrjIgVtrt4oIM+uOMYUvWttiGmHS/0nWpvEBa7N4Le03h9p2ZsIRqmYP
 ZdEL2MzN3wsYDUXUrsTIIk3gOazhnr/WzZZs1mS46Ew5gA/ySQsjeCwboSPK4fiqcN9kmvDu
 mmczTTFKUsXOdmVkCaM3l2vv7qa9c/8cMdIfFGizdZmiUOew0QfAQMbUF+8r+X/jEOiM/pSJ
 1ER8zgjsYAx+VatQ927WAe3yFaEuQQZQPJTHvc85QXLzbDbiy6aG2INZj1MctorsIkxXzNC/
 laPk8nkGn9pvaGZRGy18qqSq3W5OUA9NWYIaCkFZREI79nqvMc4iRenZtJiFrOly974Azf9x
 xiUoyUkwbYel8gG0+O851+vqzShupTEUCYr6QjNGGGo9AV0YMiifYPA1LTAxexLIIDcShyKu
 2IJ3pDAqusPFpqK0ieKRY3hAY2U2hpMCxWE6XYHInXr327FF6KLFWyI3AxDGQ==
IronPort-HdrOrdr: A9a23:r0vki6Ps2g217cBcTg+jsMiBIKoaSvp037Dk7TEUdfUzSKylfq
 GV/cjzuiWZtN98YhsdcLO7VpVoP0myyXcd2+B4VotKNzOKhILHFvAG0aLShxa8XxDk/uRe1a
 BvGpIOa+HYPBxRjM787gX9M/tI+qjkzEnRv5a4815dCSd3dqpn8wB1TiyfEkFwWU16IKBRLu
 v72iKCzADQAUj+qa+AdwA4Y9Q=
X-Talos-CUID: 9a23:zRwgEG+EU3hm0ww90jmVv20xR9l6TyDi9Wv7CGC6EXltEYasaGbFrQ==
X-Talos-MUID: 9a23:KCURtgTA9j3IegiLRXTgqWp+P51as5iFUk0AlJ9fp8CoGi9JbmI=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,243,1787011200"; 
   d="scan'208";a="550566293"
Received: from rcdn-l-core-06.cisco.com ([173.37.255.143])
  by rcdn-iport-9.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 01 Dec 2026 00:57:54 +0000
Received: from [127.0.0.1] (unknown [10.25.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-06.cisco.com (Postfix) with ESMTPS id BF50B18000263;
	Tue,  1 Dec 2026 00:57:53 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Subject: [PATCH net-next v5 0/6] (no cover subject)
Date: Mon, 30 Nov 2026 16:57:30 -0800
Message-Id: <20261130-b4-enic-sriov-v2-vf-receive-control-v5-0-323229a0fd0b@cisco.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHobDmsC/43PQW7DIBAF0KtErEvFgMEmq96j6gKGcUPV2CkQl
 CrK3UucqIqyMrsR8Ob/M8uUImW23ZxZohpznKc26JcNw52bPonH0GYmhTTCguG+4zRF5DnFufI
 qeR15IqRYieM8lTR/c6+xEz440t6yJh0SjfG0bHlnExU+0amwj9tNPvovwnJdcn+b6OfYgpT7B
 +/yld7vY9lughnABOus8sY4kH4UQCCE6kn1/ajaccEgLvou5jKn36VchQW79ZCwqkcFLrjpnXC
 GxBA69YYx4/zawix+lY+mXWfKZmprJLbUBrx8NtW/CQDDOlM1U6KX2vS9cwM+m92DqcQ6s7vmH
 PQQtLOEHh7Ny+XyB+GAs2Y6AgAA
X-Change-ID: 20260916-b4-enic-sriov-v2-vf-receive-control-b5c40bdae5b9
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Sesidhar Baddela <sebaddel@cisco.com>, 
 Aravind Dhanasekaran <aradhana@cisco.com>, 
 Reese Faucette <rfaucett@cisco.com>, Satish Kharat <satishkh@cisco.com>, 
 Hyong Youb Kim <hyonkim@cisco.com>
X-Mailer: b4 0.15.2
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.25.129.52];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.25.129.52, [10.25.129.52]
X-Outbound-Node: rcdn-l-core-06.cisco.com

Changes in v5:
- EDITME: describe what is new in this series revision.
- EDITME: use bulletpoints and terse descriptions.
- Link to v4: https://patch.msgid.link/20261130-b4-enic-sriov-v2-vf-receive-control-v4-0-5858d5a9ecb1@cisco.com

enic: add V2 VF receive control over MBOX

An ENIC V2 VF relies on the PF to program its station address and receive
filters. Add VF mailbox support for the station address, secondary address
lists and packet-filter modes. Serialize VF requests around the single
expected reply slot. Unsolicited PF notifications retain their own path.

Patch 1 adds a netdev helper for starting a new bounded receive-mode retry
sequence. Patch 2 serializes VF request/reply ownership. Patches 3 and 4
recover after uncertain mailbox state and validate configuration replies.
Patches 5 and 6 handle station/admin MAC policy and receive-mode replay.

Net-next includes both prerequisite fixes.

- b3ae89a2e167 ("enic: retain admin-channel DMA until queues stop")
- 65230b3ffd75 ("enic: require DEVCMD2 and set the V2 VF mailbox source")

The six patches prepare the VF side. The in-tree V2 PF enable path remains
dormant until a later series supplies the PF mailbox and cleanup contracts
and registers sriov_configure. The VF expects a compatible PF. Queue-error
recovery still uses VF SOFT_RESET with that PF's command permission. VF
soft-reset failure detaches the device. The direct ERR_EBADSTATE handling
mentioned in the v3 reply belongs to a separate PF setup/teardown path.
Ordinary VF stop requests deletion of the tracked station address while
the VF is registered. Firmware readback covered the tested administrative
MAC changes while the VF was closed and on the subsequent open.

A coherent request-wide MAC error relies on the PF rejecting the request
before it applies operations. Per-entry failures use detailed replies;
lost or indeterminate replies require reconnect. A rejected station ADD
can cause a PF to skip earlier station DELETEs at precheck. The secondary
filter batch has no station flag, and an unexpected skipped secondary
DELETE still requires reconnect. The earlier uniform spoof-check denial
test does not establish fairness for arbitrary per-entry policy denials.

Hardware validation

- With a compatible PF, the final VF reopened after down/up and adopted a
  changed PF-assigned MAC while preserving its probe-time perm_addr.
  Firmware readback confirmed secondary unicast and multicast filters were
  added and removed while the station entry stayed installed. Bidirectional
  ICMP completed without packet loss.
- Earlier hardware A/B tests recovered one valid exact-filter entry at
  each tested unicast and multicast capacity boundary by excluding the
  all-zero address. Switching between fixed and delegated MAC policy
  preserved perm_addr and reported SET and RANDOM, respectively.
- Earlier full-stack PF/VF tests covered VFIO passthrough, VF recreation,
  module reload, ring resizing, and bidirectional ICMP, TCP and UDP,
  including jumbo traffic. In separate tests, three pairings using the
  historical async driver passed traffic and lost lockdep coverage after
  warnings from that driver.
- Earlier instrumented hardware tests showed that a queued mailbox
  recovery skipped HANG_NOTIFY and reset once a normal reopen had
  cleared the fault. After an injected failure following CMD_ENABLE,
  the unwind cleared pending RX completions. The VF reopened on the same
  rings and traffic resumed. An injected QP_DISABLE error still allowed
  VF reopen and traffic once both admin queues had stopped.

LLM assisted with implementation, review, draft wording and
test tooling. Sashiko findings were used in v4 review and triage.

Changes in v4
- Name the first callers of netif_rx_mode_schedule_update().
- Extend devcmd_lock coverage to generic hang-reset and soft-reset
  start and status commands. Explain the compatible-PF requirement
  for V2 VF soft reset.
- Carry the mailbox recovery reason in a dedicated work item. Only genuine
  Tx watchdog work sends HANG_NOTIFY. After successful recovery, queue
  another pass only if reconnect or poisoned-send state is still pending.
- Clarify the handling of malformed existing replies and notifications and
  the conservative reconnect for an errno-style packet-filter failure.
- Apply pending PF policy before station installation and, after a clean
  policy rejection, refresh and retry once if the selected address changes.
  Record probe-time perm_addr while preserving RANDOM/SET assignment.
- Exclude zero and wrong-list-class addresses from requested counts and
  exact-filter operations. The PF keeps one entry per MAC. Keep counter
  inconsistency errors sticky when processing later ADD results.
- Link to v3: https://patch.msgid.link/20261118-b4-enic-sriov-v2-vf-receive-control-v3-0-2cb25677aa8c@cisco.com

Changes in v3
- Depend on the two admin/source fixes from net v7. Keep generic datapath
  DMA quarantine outside this series.
- Preserve admin DMA until queue stop is confirmed, keep VF registration
  and datapath lifecycle balanced, and authenticate PF completions from CQ
  metadata. Bound recovery after failed handshakes.
- Reserve 31 secondary UC slots because the PF counts the station in the
  same 32-entry table. Replay receive mode after a datapath rebuild.
- Link to v2: https://patch.msgid.link/20260929-b4-enic-sriov-v2-vf-receive-control-v2-0-5962c10061b2@cisco.com

Changes in v2
- Bound reconnect, respect a cached administrative MAC while closed and
  reconcile receive mode in one asynchronous callback.
- Link to v1: https://patch.msgid.link/20260921-b4-enic-sriov-v2-vf-receive-control-v1-0-67a0a6e08d43@cisco.com

Link: https://lore.kernel.org/netdev/20261109-b4-enic-dma-vf-index-net-generic-first-v1-20261010-v7-0-30ca6f467673@cisco.com/
Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
Satish Kharat (6):
      net: add netif_rx_mode_schedule_update()
      enic: serialize V2 VF mailbox requests
      enic: recover V2 VF mailbox after request failure
      enic: validate V2 VF configuration replies
      enic: manage V2 VF station and administrative MAC
      enic: configure V2 VF receive mode over mailbox

 drivers/net/ethernet/cisco/enic/enic.h         |   58 +
 drivers/net/ethernet/cisco/enic/enic_admin.c   |   39 +-
 drivers/net/ethernet/cisco/enic/enic_dev.c     |   11 +
 drivers/net/ethernet/cisco/enic/enic_dev.h     |    1 +
 drivers/net/ethernet/cisco/enic/enic_ethtool.c |    5 +
 drivers/net/ethernet/cisco/enic/enic_main.c    | 1729 ++++++++++++++++++++++--
 drivers/net/ethernet/cisco/enic/enic_mbox.c    |  751 +++++++++-
 drivers/net/ethernet/cisco/enic/enic_mbox.h    |   84 ++
 drivers/net/ethernet/cisco/enic/enic_rq.c      |   11 +-
 drivers/net/ethernet/cisco/enic/vnic_dev.c     |   21 +-
 drivers/net/ethernet/cisco/enic/vnic_dev.h     |    2 +
 include/linux/netdevice.h                      |    1 +
 net/core/dev_addr_lists.c                      |   21 +
 13 files changed, 2597 insertions(+), 137 deletions(-)
---
base-commit: d6816d9a93b66a12bf01e10037e377f3333ad6cc
change-id: 20260916-b4-enic-sriov-v2-vf-receive-control-b5c40bdae5b9

Best regards,
--  
Satish Kharat <satishkh@cisco.com>

