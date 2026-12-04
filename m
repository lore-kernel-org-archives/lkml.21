Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.38.203.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398181;
	b=xWbkghw9oQ+8TKNZEvnkr6XS2bJlgOpRwg7oI9Uwjj3qcAHiBbND2D4yE2roWStnB2u0
	 /1uK0CV36dyHKuMbN9tr+MekeRBe40mh1XlIlAcWzuPYYVVgrzocd4M5ezBUwZGWe5occ
	 Mo7pwXVjj2XaUJW5YjYtxkiV/QJXKQI4WHeRLoMBE6q+hi4Jv40m/7XQS3qwmVx2Hl2AS
	 4BiszqjVZHXAHDnlp9sqW9slr1XBYRUKDXr0UxiRiWyNLb9foj0KPkeoPVyVBwGtrCtSa
	 k1oA+SR8SF0O45oPV0mDSzno7EFQ0+dRUWqYQ7Vk71kO00BYeXRU783lqOQbLmzC6Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398181;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Outbound-Client-TLS:
	 X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=AeAbC+mDvHxb2lq1B5rat1rcdWOtZom55fxL5hwMNdE=;
	b=EITEAKCcPnA3ZquuJBc+Bo+HZnR3f2+Mqznmu8gKMGdicGXhr8Ma5UkGXsyqimMckdwh
	 nXm5SZ/sGovhT08Zg2O5P2Oaw+2oRncJdY9fBQ7Pixs6v1U1UDc9CaRMAXFpqooWof2pH
	 JWFdzciitH4U+ejhxVo7Jbjdt4zh+fH479lgiXzkRRcjqlmylQKunGJYb2lb6Ecnzdrfm
	 +G6KCFLpqXzyq6Pr5R4+gYbtsufTSQAKpgnyvcFAmNRlzvgBfj9/i9P9Jq0zNubkpwKg0
	 I9UsrvbQecDsgME4yAj9WCJ8rfgE068mZJ2gJ1cW5t1mSEqbDjhJ8292PZsZa1bnXXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=GiEEOs3f;
	arc=none smtp.remote-ip=173.38.203.54
Received: from aer-iport-4.cisco.com (aer-iport-4.cisco.com [173.38.203.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93729606A322;
	Fri,  4 Dec 2026 15:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93729606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=GiEEOs3f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=4980; q=dns/txt;
  s=iport01; t=1796398180; x=1797607780;
  h=from:subject:date:message-id:mime-version:
   content-transfer-encoding:to:cc;
  bh=AeAbC+mDvHxb2lq1B5rat1rcdWOtZom55fxL5hwMNdE=;
  b=GiEEOs3fc0xPlLdZYXQnZVFCr5j/UB2iVKwlJDdbscTWfWGc3u3byQZk
   irHRGBJMQojDvzFFvYtZ5EAyAZdU4ImWYsQHzLhn0ALlFtiHX/qFqrmTb
   jhcQDqcYBPjjQIciYfYQPFm0ns4wXRakY9FshrdzVPwn1ZW/M5EZcLi3A
   345WBdjdG6+adhU2wWk2l5ab6hOIO0gt6S+JxWA/KTfV7zyVv1apdQLtt
   nWJTtf5vYC+sIy3qjarisnBiUke4Ts/hwfGvnTKpAhUi+4XAyLhLaLONu
   k7ks/CMc2LaZW9VFw3/hvSwfO+EJqZLGZaiascdRu24vX3W7GAio8i4eo
   A==;
X-CSE-ConnectionGUID: W6Pu/D4URp6ZJkvKjX3mig==
X-CSE-MsgGUID: Rsv3viDCT12T4dGLX786NA==
X-IPAS-Result: =?us-ascii?q?A0AnAAA52xJr/85K/pBaHAEBAQEBAQcBARIBAQQEAQGBf?=
 =?us-ascii?q?AcBAQsBg0tgQ0kEhFWIG4c4giGRVIxZFIFqDwEBAQ9KBwQBAYUFjiYCJjQJD?=
 =?us-ascii?q?gECBAMCAwEBAQEBAQEBAQEBAQoBAQUBAQECAQcFgQ4Thk8NkBUnVjUCJgJIF?=
 =?us-ascii?q?gESgwIBgnQDEbh1eoEygQGEftlLgW4GFYEKLgGFc4JuAYFyhAo7hEMnG4FJR?=
 =?us-ascii?q?IEVgntvhB8KAYN1gmoEgQ6BFIEMgQeBT4U3hBuEB4lVCT+BAhwDWSwBVRMNC?=
 =?us-ascii?q?gsHBWNSMwMgCgsSEhgVAhQdEg8EFjIdcAwnEikXL1gbBgWBHHMUBBOBEoEDW?=
 =?us-ascii?q?4ErJl0BIYEGToEoAgaCS4IAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBGjU8C?=
 =?us-ascii?q?SY/FQxnCAMaBUACHwgCDQxyORAwHCQvBRcmPBsHgQwnHRsXDgIoBhUhC4ELG?=
 =?us-ascii?q?gUHNBgNSBEsNwYPGQQ9AW4HlHqCLQFqBgEBDQgJXAkLK1AQIg8JThUFAQIPB?=
 =?us-ascii?q?RgBC5MdgzZJjV1rgTWfXIQtgWmKPJVVM5dqkwmWJYJjI41olWwYAxaFIoFoP?=
 =?us-ascii?q?IFZMxoIGxWDIhNAGQ+XN4oqAbwEJzICAToBAQcCBw4DC4FohF6LIgIPFwQDg?=
 =?us-ascii?q?VEBAQ?=
IronPort-Data: A9a23:jUMbgKt2eT8tBowgLJHy5L+Mt+fnVKpfMUV32f8akzHdYApBsoF/q
 tZmKTjQOq2PY2f8c4x2aozloBtQ75HdzYJgTANkri80ECtHgMeUXt7xwmUckM+xwmwvaGo9s
 q3yv/GZdJhcokf0/0nrb/656ykmiMlkf5KkYMbcICd9WAR4fykojBNnioYRj5Vh6TSDK1vlV
 eja/YuFaTdJ5xYuajhKsvjb9Es21BjPkGpwUmIWNKgjUGD2zxH5PLpHTYmtIn3xRJVjH+LSb
 47r0LGj82rFyAwmA9Wjn6yTWhVirmn6ZFXmZtJ+AsBOszAazsAA+v9T2Mk0NS+7vw60c+VZk
 72hg3AfpTABZcUgkMxFO/VR/roX0aduoNcrKlDn2SCfItGvn3bEm51T4E8K0YIwxbhPHCZiq
 cEiMG4/TBOdpOCGm7e6Rbw57igjBJGD0II3s3x6iDWcBvE8TNWbHuPB5MRT23E7gcUm8fT2P
 pZFL2AyMFKfP1sVYgl/5JEWxI9EglHkeiFZs1KWpYI84nPYy0p6172F3N/9JIDXG5oExRfwS
 mTuxX/nWQ8bGPejkGC5rn6Dot+QzX3dcddHfFG/3rsw6LGJ/UQfAQMbUHO3qOe0j0q5Vc4ZL
 UEIkgI1oaYa+kuuT9L9UgP+pXPslgEdX95dFucS5waKxa7ZpQ2eAwAsQzJcbdU0udMeRjEw0
 FKN2dTzClRHsLqPTGm19bqOqz62fy8PIgcqZjIORCMG7sPlrYV1iQjAJv5qFqKvg8K2Hzzsz
 z2UhCwjgbNVhs5j/72y913Bghq2q5TJRxJz7QLSNkqh7wVkdMumapau5Fzz8/lNNsCaQ0OHs
 XxCnNKRhMgIAI2BmTKlXuoABveq6uyDPTmahkRgd6TN7Byk9mTmecVb5ytzYR80dM0FYjTuJ
 kTUvGu9+aNuAZdjVocvC6rZNijg5fGI+QjNPhwMUudzXw==
IronPort-HdrOrdr: A9a23:xQmQwKMScOlts8BcTl+jsMiBIKoaSvp037Dk7TEUdfUzSKylfq
 GV/cjzuiWZtN98YhsdcLO7VpVoP0myyXcd2+B4VotKNzOKhILHFvAG0aLShxa8XxDk/uRe1a
 BvGpIOa+HYPBxRjM787gX9M/tI+qjkzImYwcrT0HtpSxhncOVD4xcRMHfjLmRGACRLGpY9Eo
 OR/Y58pzSmcWkKdcjTPAhiYwG6naytqLvWJTgbGhUg9A6CyRms6LL8Dlyk+y12aUI2/V/nml
 K16TAQIc6YwoqG9iM=
X-Talos-CUID: 9a23:0zYxs2/UTroBVTNvYgiVv3FKIt1iXiHg9m+OEW27F0VreOaQSFDFrQ==
X-Talos-MUID: =?us-ascii?q?9a23=3A09Z1cQ9Z2083cEgzHbjOsx6Qf/1z/f+wCWwmrcx?=
 =?us-ascii?q?ch5WIGghAZGfDqh3iFw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,78,1794873600"; 
   d="scan'208";a="64567939"
Received: from aer-l-core-05.cisco.com ([144.254.74.206])
  by aer-iport-4.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 04 Dec 2026 15:29:30 +0000
Received: from [127.0.0.1] (unknown [10.25.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-05.cisco.com (Postfix) with ESMTPS id B41C31800021A;
	Fri,  4 Dec 2026 15:29:27 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Subject: [PATCH net-next v6 0/7] enic: add V2 VF receive control over MBOX
Date: Fri, 04 Dec 2026 07:29:20 -0800
Message-Id: <20261204-b4-enic-sriov-v2-vf-receive-control-v6-0-ca38950bbe07@cisco.com>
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
X-B4-Tracking: v=1; b=H4sIAFHcEmsC/53SwW7DIAwG4FepOM8bOIEmO+09ph3AcRemFSbIU
 Keq7z5CpanqKdoFycJ8vyVzFpmT5yyed2eRuPjsY6iFedgJmm14Z/BTrQVKNHJUBlwPHDxBTj4
 WKAjlAImJfWGgGJYUP8Fp6qWbLGs3iip9JT74U0t5FYEXCHxaxNv1Jn+7D6ZlDVl7Z5+XmH7aQ
 EW1F9dsVJuyiwIJZm+lNSyHqe9eyGeKjxSPLbHgrTluM7GaejRISkqjHN6b3Z+plBq2mV01kRx
 qs99bO9C92d+Yndxm9uucgx4mbUcmp+5N/Q9TV7PDDnG08jBJd2teKupsZnDJBprXHdpEc33/1
 OC663XVUNq/aZ0tvB7icvkFNkTc6n0CAAA=
X-Change-ID: 20260916-b4-enic-sriov-v2-vf-receive-control-b5c40bdae5b9
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Sesidhar Baddela <sebaddel@cisco.com>, 
 Aravind Dhanasekaran <aradhana@cisco.com>, 
 Reese Faucette <rfaucett@cisco.com>, Satish Kharat <satishkh@cisco.com>, 
 Stanislav Fomichev <sdf@fomichev.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796398167; l=5171;
 i=satishkh@cisco.com; h=from:subject:message-id;
 bh=ZlsUmq3PNxO3R9rwJFCBjb1uhhdMQ/lcrNS7y5rR5Nw=;
 b=c+1nkzIeMLF4Nji1nJilJI6ypo1c3Y0QJWHHQ/Q0hHZYszUYGU6yZENYPMpWaqwBpnEvx/kK+
 r0jjFoesh2GCoij8Tse9Mrk7wjRAz+U23TUZLM+uRDu4pNcwadIARJf
X-Developer-Key: i=satishkh@cisco.com; a=ed25519;
 pk=4BxbLoCGvHeIMH/PbpiNVx8/2IcTjFvqcr0AD8K6WLY=
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.25.129.52];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.25.129.52, [10.25.129.52]
X-Outbound-Node: aer-l-core-05.cisco.com

An ENIC V2 VF relies on the PF for its station address and receive
filters. Add VF mailbox support for the station address, secondary address
lists, and packet-filter modes. Serialize VF requests around the single
expected reply slot. PF notifications and their acknowledgments keep
their existing separate path.

Patch 1 adds a netdev helper to restart the bounded receive-mode retry
sequence. Patch 2 establishes VF request ownership. Patches 3 and 4
recover the VF mailbox and validate replies. Patch 5 adds synchronized
publication of driver-selected addresses. Patches 6 and 7 manage the VF
station and administrative MAC policy and receive-filter replay.

The in-tree V2 PF enable path remains dormant. A later PF series must
supply the mailbox and cleanup contracts and register sriov_configure.
This series requires a compatible PF that permits CMD_SRIOV_STATS_GET
for the VF firmware index query. The net-next base contains both
prerequisite commits:

  b3ae89a2e167 ("enic: retain admin-channel DMA until queues stop")
  65230b3ffd75 ("enic: require DEVCMD2 and set the V2 VF mailbox source")

Changes in v6:
- Refresh the net-next base.
- Explain the VF request mutex and existing send-error cleanup.
- Arm RX quarantine for every V2 VF rebuild and invalidate old PF
  registration and link state when replacing the admin channel.
- Remove the unreachable open-time reset fallback and clarify VF and PF
  reset ordering.
- Narrow the capability-version warning to the unsupported-version case.
- Preserve provisioned probe MAC assignment metadata and leave
  perm_addr unset for a generated probe address. Align the temporary
  MAC addresses and exclude ordinary station delete during PCI
  removal.
- Serialize PF-driven MAC writes with sysfs and SIOCGIFHWADDR reads.
- Skip asynchronous receive-filter programming while the datapath is
  closed and replay after a successful internal reopen.

The secondary batches carry no station flag. Both inspected PF
implementations scope the skipped-delete precheck to station operations.
A skipped secondary delete still requires recovery because the removed
address might remain installed.

The cover for v5 was sent in error and withdrawn. v4 is the previous
reviewed posting. Sashiko reported the findings. Codex assisted with
triage, the v6 code changes and changelog, and testing. The focused test
was designed to check concurrent address reads during PF-driven updates.

Link to v4: https://lore.kernel.org/netdev/20261130-b4-enic-sriov-v2-vf-receive-control-v4-0-5858d5a9ecb1@cisco.com/
Link to the v5 withdrawal: https://lore.kernel.org/r/20261201010949.3475009-1-satishkh@cisco.com/

Hardware validation

- On a VIC 14xx adapter with a compatible PF, the v6 VF passed an
  SR-IOV functional run covering VF creation and VFIO passthrough to a
  KVM guest, fixed and delegated MAC policy, VF down/up, guest driver
  unload, and VF teardown. The initial permanent address was preserved
  across live PF reassignment.
- Bidirectional ICMP passed at standard and 1400-byte payload sizes.
  Firmware readback confirmed secondary unicast and multicast filter
  installation and removal.
- Concurrent sysfs and SIOCGIFHWADDR readers returned complete addresses
  throughout 64 live PF MAC changes.

Earlier full-stack runs covered VF recreation, module reload, ring
resizing, and bidirectional ICMP, TCP and UDP, including cross-DUT jumbo
traffic between VIC 14xx and VIC 15xxx adapters. Earlier instrumented
runs covered mailbox recovery, completion cleanup after a failed open,
and reopen after a QP_DISABLE error once both admin queues stopped.

---
Satish Kharat (7):
      net: add netif_rx_mode_schedule_update()
      enic: serialize V2 VF mailbox requests
      enic: recover V2 VF mailbox after request failure
      enic: validate V2 VF configuration replies
      net: add dev_addr_set_sync() for driver address updates
      enic: manage V2 VF station and administrative MAC
      enic: configure V2 VF receive mode over mailbox

 drivers/net/ethernet/cisco/enic/enic.h         |   65 +-
 drivers/net/ethernet/cisco/enic/enic_admin.c   |   39 +-
 drivers/net/ethernet/cisco/enic/enic_dev.c     |   11 +
 drivers/net/ethernet/cisco/enic/enic_dev.h     |    1 +
 drivers/net/ethernet/cisco/enic/enic_ethtool.c |    5 +
 drivers/net/ethernet/cisco/enic/enic_main.c    | 1743 ++++++++++++++++++++++--
 drivers/net/ethernet/cisco/enic/enic_mbox.c    |  753 +++++++++-
 drivers/net/ethernet/cisco/enic/enic_mbox.h    |   84 ++
 drivers/net/ethernet/cisco/enic/enic_rq.c      |   11 +-
 drivers/net/ethernet/cisco/enic/vnic_dev.c     |   21 +-
 drivers/net/ethernet/cisco/enic/vnic_dev.h     |    2 +
 include/linux/netdevice.h                      |    3 +
 net/core/dev_addr_lists.c                      |   21 +
 net/core/dev_api.c                             |   21 +
 14 files changed, 2632 insertions(+), 148 deletions(-)
---
base-commit: ed3135d0881a926de56a7f490dea3d51698ba118
change-id: 20260916-b4-enic-sriov-v2-vf-receive-control-b5c40bdae5b9

Best regards,
--  
Satish Kharat <satishkh@cisco.com>

