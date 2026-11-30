Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.86.79
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047131;
	b=q8CQioKlytsSOf1XQnzkvVooqVpKmVzuHLJNqOpbRihv5imF/vmW92I7R8mK5FC/tRiK
	 adKroU7mGodPTDpEsLpzDbmiLjrL/riA3lNE9PF/NqLeEauLr/mYaEZOIUlUn7LCaieC4
	 sfnJp+TDQmJJcEpOpjTR06rWM6i8qvq4dWakPRVqd+kOO/2n++ESjzzUIClMdUpE1eb4t
	 EXTwUfANEgaq7+WWhJqKbOXNrbY9g9+hxcMIPjb+Ufr85F8isOgI8xASICmHrjafkuqC3
	 dDyPKTp+u5Gx5Xg9ZwJ+UnAbhAfxauqZbkVmRHgFD4cMWvhK1HUiNba29rQ9QeZhtvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047131;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Outbound-Client-TLS:
	 X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=0zXNRmiQZSOFDe9JoHpzdL/GdQkyzNAfKsaaSqTwoz8=;
	b=sPFMtShdDZ0GY+8knQN2FDoGI2TbDaYRIrVKBbqLQzM7gKQytRoi5nOa9ILBklgRBRqS
	 iTl0FYI+k2eCC+6bvKFE9II4O9y3HyX+qAi5ucnfL9yJjh300y02eAoju22l/1mpt8fMd
	 /ZClZXjBK2+C007hPztA9xvzpM1UsRyuEV9PncVraPfefXdmjpOAlJXnVMawLWOh3f5l5
	 cotWvvTFTV+NT4Cp4iOZ1ETPQp0kuTZvB6SfROAmimq2wN6EotX9fOuLXQDdEOmIViSqR
	 VJQ85tv0V2LVyanuIAS8Q7XvlT4csO+gBlY8fP4X9l5hVdYmP3A5SuVu3MDXx5XHcjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=ajwdAZh9;
	arc=none smtp.remote-ip=173.37.86.79
Received: from rcdn-iport-8.cisco.com (rcdn-iport-8.cisco.com [173.37.86.79])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DE4606A330;
	Mon, 30 Nov 2026 13:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90DE4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=ajwdAZh9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=6867; q=dns/txt;
  s=iport01; t=1796047130; x=1797256730;
  h=from:subject:date:message-id:mime-version:
   content-transfer-encoding:to:cc;
  bh=0zXNRmiQZSOFDe9JoHpzdL/GdQkyzNAfKsaaSqTwoz8=;
  b=ajwdAZh9ZzluIEA7b30qlCxRFg3RyJmLWxh9V0mds56yXmKbYjkpIW8K
   m+cRqHvHURVnHPkiypsRwgc1KSRiucB4Xz1tU62gFs50QXJnF2CkkCW0a
   igcG9pTROY/rUi6rV3jbgbMd84/j051ZBs0ZS1oX04voqLPt3T/RjRtVQ
   8panElKADrK/ntysBEkQyY9DkvuOs6wEXE3/upNS1xp/Id/Zdl0UtitQL
   2RurCS2GgD1uZdVZqLJt9ADRtya44OqcgjCgRhBgUqocwSIYfSoWDiku6
   9IFKOAkKyyT5WEyA3xeLcyMkKharkFihVSFq0S15oAitM2CcdE4ruX/N/
   A==;
X-CSE-ConnectionGUID: CN3pB622RzitZdV8OAZXbA==
X-CSE-MsgGUID: lfrJgb+OR0u1gG3MzqlkVg==
X-IPAS-Result: =?us-ascii?q?A0AnAADBfw1r/47/Ja1aHAEBAQEBAQcBARIBAQQEAQFMg?=
 =?us-ascii?q?TAHAQELAYNLYENJBIRTiBuHOIIhkVOMWRSBag8BAQEPSgcEAQGFBVEVjT8CJ?=
 =?us-ascii?q?jQJDgECBAMCAwEBAQEBAQEBAQEBAQoBAQUBAQECAQcFgQ4Thk8NkBUnQhQ1A?=
 =?us-ascii?q?iYCSBYBEoMCAYJ0AxEFAbkveoEygQGEftlLgW4GFYEKLgGFc4JuAYFxhAk7h?=
 =?us-ascii?q?EMnG4FJRIEVgipRb4QKFQoBg3WCagSBDoEUgQyCVoU3hBuEB4hXCT+BAhwDW?=
 =?us-ascii?q?SwBVRMNCgsHBWNSMwMgCgsSEhgVAhQdEg8EFjIdcAwnEikXL1gbBgWBHHMUB?=
 =?us-ascii?q?BOBEoEDW4ErJl0BIYEGToEoAgaCS4IAAgFGQQ4HRVMJJUMSRyQiCBIJARMaL?=
 =?us-ascii?q?AqBGjU8CSY/FQxnCAMaBUACHwgCDQxyORAwHCQvBRcmPBsHgQwnHRsXDgIoB?=
 =?us-ascii?q?hUhC0MYDUgRLDcGDxkEPQFuB5QSgioBOTcBAQ0ROQ8UCQsrUAcJIg8JBg8iF?=
 =?us-ascii?q?wQWAQIOBhgBCxEpkmMHPIM8jCeBNmuBNZ9chCuBaIo8lVQzl2qSImeZCCONZ?=
 =?us-ascii?q?4ohi0kYAQKFN4FoPIFZMxoIGxU7gmdTGQ+VdoFBiioBvl4mMgI7AQEHAgcOA?=
 =?us-ascii?q?wuBaIReiyICDxcHgU8BAQ?=
IronPort-Data: A9a23:9czuBK9eruKh79FsVK0ODrUDbn+TJUtcMsCJ2f8bNWPcYEJGY0x3n
 TMWWG/Vb//cNGKhcox1bo/g9R8E7ZDVydZrTAA/qXtEQiMRo6IpJzg2wmQcns+2BpeeJK6yx
 5xGMrEsFOhtEDmB4E/rYuK8xZVF/fngbqLmD+LZMTxGSwZhSSMw4TpugOdRbrRA2bBVOCvT/
 4mtyyHjEAX9gWAtazlMs/vrRC5H5ZwehhtJ5jTSWtgT1LPuvyF9JI4SI6i3M0z5TuF8dsamR
 /zOxa2O5WjQ+REgELuNyt4XpWVTH9Y+lSDX4pZnc/DKbipq/0Te4Y5nXBYoUnq7vh3S9zxHJ
 HqhgrTrIeshFvWkdO3wyHC0GQkmVUFN0OevzXRSLaV/wmWeG0YAzcmCA2kdG9YA0LgtW1tc9
 OAqJA5dSTmxt+iflefTpulE3qzPLeHxN48Z/3UlxjbDALN+HNbIQr7B4plT2zJYasJmRKmFI
 ZFGL2AyMVKZP0cn1lQ/UPrSmM+zj2X+aD1bqHqepLE85C7YywkZPL3FbYaOI4zXG5UK9qqej
 mbI5Ub2CFI9DoSCkDWqqVe+n+vMoyyuDer+E5X9rJaGmma7ymUNBRg+WVKlrPy9jUCiHdRSN
 yQ85SsqqaU3/mSkSd7yWxD+q3mB1jYRV8dVGv839CmOx7DS7gLfAXILJhZBb8Yjr+c1SCYs2
 1vPmMnmbRRsrbecYXGQ7LGZqXW1Iyd9BWYEaTUJUkgD7sXvrZ8big/JSJBoEMadltT/FDfx6
 yqHoCg3m/MYistj/6G6+03XxjGhvJ7ESiYr6QjNGGGo9AV0YMiifYPAwV7W8fpNMq6HQVSb+
 nsJgc6T6KYJF57lqcCWaP8GELfs47OONyfRxAYyWZIg7D+qvXWkeOi8/Q1DGaugCe5cEReBX
 aMZkVo5CEN7VJdyUZJKXg==
IronPort-HdrOrdr: A9a23:6fOmxq4QaIhH0aqopgPXwFbXdLJyesId70hD6qm+c20wTiX+ra
 CTdZUgtCMc5wx8ZJhNo7q90cq7L080i6Qb3WB5B97LNzUO01HEEGgN1/qG/xTQXwaistNH3a
 1jc69xYeeAbmRSvILR4QG+Hdpl4PTvytHLuc7ui1pgUg1ubbht9ENaBhbzKDwOeCB2Qbc0C5
 aY4NNKvH6beXoRZtmmHXVtZZmkmzSyruOAXTc2Qzg69QKJkTSkrJT+ExSew1Midgkn+8ZbzY
 AA+DaJnJlKdJqAu2Th61M=
X-Talos-CUID: =?us-ascii?q?9a23=3ADwd1s2tSmxlXZiGm6IZ5Mowu6IsOVCbF5imKeXW?=
 =?us-ascii?q?qCHpbRIPFbnaiyKlNxp8=3D?=
X-Talos-MUID: 9a23:yGM/Hgl8S2UJEx7AQSXAdnpmOt1K7K7tL3pVjMwJlJKhJzV0OAmS2WE=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,242,1787011200"; 
   d="scan'208";a="543185687"
Received: from rcdn-l-core-05.cisco.com ([173.37.255.142])
  by rcdn-iport-8.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 30 Nov 2026 13:58:43 +0000
Received: from [127.0.0.1] (unknown [10.25.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-05.cisco.com (Postfix) with ESMTPS id BCEF818000348;
	Mon, 30 Nov 2026 13:58:42 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Subject: [PATCH net-next v4 0/6] enic: add V2 VF receive control over MBOX
Date: Mon, 30 Nov 2026 05:58:25 -0800
Message-Id: <20261130-b4-enic-sriov-v2-vf-receive-control-v4-0-5858d5a9ecb1@cisco.com>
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
X-B4-Tracking: v=1; b=H4sIAAGBDWsC/43PTW7DIBAF4KtYrEvFjw0mq96j6gKGcUPVQAsEp
 Yp89xInqqKuwm4EfPPemRTMAQvZDWeSsYUSUuzD+DQQ2Nv4jjT4PhPBhGKGK+pGijEALTmkRpu
 gbaEZAUNDCinWnD6pm2BkzlucnCFd+sq4hNO25ZVErDTiqZK36005ug+Eellye5vx+9iD1NsHZ
 8uFPhxC3Q1ezVx5Y410Slku3MI4csakRqn1IvuxXgFs+j6UmvLPVq7xDbv2EPyhHo1TRpW2zCp
 ksx/lC4QC6bmH2fwm7k3zmCm6ORkloKdW3In/pvwzOefzY6bspgAnJqW1tTPcm+u6/gIxb6OV5
 gEAAA==
X-Change-ID: 20260916-b4-enic-sriov-v2-vf-receive-control-b5c40bdae5b9
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Sesidhar Baddela <sebaddel@cisco.com>, 
 Aravind Dhanasekaran <aradhana@cisco.com>, 
 Reese Faucette <rfaucett@cisco.com>, Satish Kharat <satishkh@cisco.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796047122; l=7038;
 i=satishkh@cisco.com; h=from:subject:message-id;
 bh=9TRuuEFnn/DlU0mJ4tA/CJa3LzEfofE4BYZYmMDL1pU=;
 b=DV/ZH+rvvINl1VAKL3aJkgMF8Ta03sNQ7HCrFTaYX4VNU904mpPYEyaoKYEbkZncmz9D/fw7Q
 WUvXHTuPKo+Bju3YuKCswlODv+dTBHPTT8maegKqMSGsLXB/WwnO/5d
X-Developer-Key: i=satishkh@cisco.com; a=ed25519;
 pk=4BxbLoCGvHeIMH/PbpiNVx8/2IcTjFvqcr0AD8K6WLY=
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.25.129.52];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.25.129.52, [10.25.129.52]
X-Outbound-Node: rcdn-l-core-05.cisco.com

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

