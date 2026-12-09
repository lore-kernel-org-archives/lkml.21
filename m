Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796846870;
	b=j3QNXfP6WyIs5IrcHN2zPicabQWkMoRjZbJeX2Yvp7jkYElFCl/emycHlgdJaVA26lcf
	 2VKtmLOeWPK4sL66VUabJlhsFGYCwE0Rtn+ZSO9HkXNt4LTpL1K9ZWckwMMb6emSoz9eq
	 UHMq+4dPszIvZ80vYqJFthU8KCtPR40Jf80nSEzc/UOPQGm2SNh2bzbbHNDfpySXFAurG
	 MwxW3MmVJCLjhWp6+Z7q7GrWzgvMyAhPisN3sriRZpej7ixPtyIkeiOTjLGJTYl+l9pls
	 RyWMWHp9IWZVvEXCAaiVnl3bqFiLUOLD6o7XuOelGXT98vXyDHLTPCqMpZnpDlaBK5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846870;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IsacyjkH51SD2HyFVjeolAEf+UpQAZyjGB37gI7+ZDk=;
	b=L1CGKuP9s7qiLsLZe383CC+2nrGZ4LXj2Kl7Bkg68kf1Lxkl1yGWm0tHin897xOP7TWy
	 aBGTJl3qwbVZtX4qrlNjlSpfS9jVCSUa/5A/QuwlEj7ms/NcPeRO15CItaxzBFLUp/MLS
	 gW1Mth3AmWlD6l/aXe39XldvinNQoe54bVabe1EBpseP3h2qR3giFWDKyAA6vqE9Dg01r
	 Mb6QMCx2vkgQO42Yfflnzd2q9G8CBJCkbHPkXhQGUZ8raqJw8TsgQwVdqOs17GFDns/rk
	 BA/jQGSeCWMRk52iY6uryTiDxDUcvd7EDZlgwCc+cmnhqJqnAeCvVPzNHgwyig5m5Ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LJsvbdOV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A6B606A31A;
	Wed,  9 Dec 2026 20:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LJsvbdOV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796846870;
	b=y5Qlcc1Vtw/o515LnypD6kTdpxYIvx+5c3VfdmhpgDY8gmgDbv5s1HxFXEptqGFIGrHU
	 7BtapBrKNxud0v/jcdNCjUmVfzSnsBEaEY9NxG9vW5EksLZoSLpEBkXdfk0QZMZ08njtN
	 VOQ4Ry5Gi+J1oGKWwDZ6H/CsfBepR3LhgipFJ4p8t3Yxjcel20guEF++RSIznSYTcOiVv
	 /wN0uAxx1S+8tV60N/qyu2eBC77txdWABErX41Laf2jCZzxqqK0J8yb5kCf5cU/qpemWM
	 6+yY2XfUypsB1p3DlBwD4sxX6ZwXTkq1SLmI3SH+RohY0l0DKmVbKl/Yq2AwOyCxr5Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796846870;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IsacyjkH51SD2HyFVjeolAEf+UpQAZyjGB37gI7+ZDk=;
	b=gP4mLtNmfnEH8wm69U5PmVmIhjuHyX3Nljotb+iHFEqE52bdljEd0t+pZ7QeO4CK0wdv
	 K0D9qmf8+tnRKa0AvgEUf+T4ZEtM2TSGQCJYxQW6y/shy6s7shpCSSMLCP+JorGXWt/fH
	 VEVEh8k3UzAy0wbWhuAnKKuvfmrRqssmRS/Si76JS8EZRF1oNVV0ZnLdb1M6FUno9o6I+
	 VAl4bnZAsVlmLEUzEnmi9cktESikkWGHSbUXHRxVxZ+FxjHqdHrmxNugBYC92lsYVWRKK
	 LAN/3Wuoc/wdOrcdD0gppjQBHwJhsSO4uWImvXo4ulGu91GlS/HpxfcKJQX4zMPmCaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AE7D81F00A04;
	Wed,  9 Dec 2026 20:07:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796846870;
	bh=IsacyjkH51SD2HyFVjeolAEf+UpQAZyjGB37gI7+ZDk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=LJsvbdOVu+hnr2VqlClTBzHcgMyxU6cNlZY1OPFWwsTk/fiqThK7LZpVH8eJpAqgm
	 WPV5bE90wKzDJYaj5MO12uf/ES9mNHVOeWPtD3Z2JoeWzP6L7edWGs9nYxalT5shlr
	 RSQXwEXkD+yzKyYzz3CtVboCYXKwy/pGg3Kq+xWVcPPm+sb9aR0dLON0A9x99tKV2H
	 r9qo71+7HrbRUxzski2gzUCWyDp3ROy064xbgZCKDaZpwtLOglJuyHvZRQ6cgc9GtX
	 yBp3wvgB++6Cblg+E6vPluPKSoJKXJbv/10be2W7O00QF0oXMzWavA6fufOYNjRVXW
	 WxnPOkH5wlLTQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 107C051277;
	Wed,  9 Dec 2026 20:07:49 +0000 (UTC)
From: Dave Butler via B4 Relay <devnull+david.butler.appgate.com@kernel.org>
Date: Wed, 09 Dec 2026 20:07:49 +0000
Subject: [PATCH iwl-net v2] iavf: cap max frame size and max MTU at the MAC
 maximum of 9728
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
Message-Id: <20261209-iavf-v2-v2-1-40afc11572b9@appgate.com>
X-B4-Tracking: v=1; b=H4sIABS1GWsC/yWMwQqDMBAFf0Xe2YW4itD+SvGQxk27pcSS2LQg/
 rtRj8MMsyBJVEm4VguiZE06hQJcV3BPGx5COhYGG+4bNhdSmz1lJm8b77q266U1KPUnitf/cbp
 Bf28KMmM4RfreX+Lm/YN13QBht8OfdAAAAA==
X-Change-ID: 20261209-iavf-v2-fa1fc4346e30
To: intel-wired-lan@lists.osuosl.org
Cc: linux-kernel@vger.kernel.org, 
 Alexander Lobakin <aleksander.lobakin@intel.com>, netdev@vger.kernel.org, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, Kohei Enju <kohei@enjuk.jp>, 
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>, 
 Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Dave Butler <david.butler@appgate.com>, 
 Jacob Keller <jacob.e.keller@intel.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796846868; l=7018;
 i=david.butler@appgate.com; s=agun-relay; h=from:subject:message-id;
 bh=dCSGu5d0I54c0XH0diAVtmCekuEkn7OFWx0UBLkuB70=;
 b=Mm56L8Es8JUXnXHH5CKVzgltJoI8irGIuXBhGiLhIjsQhcoQW3hq/6LM5HR0pYolYOnh4ANQ9
 UsIkux6sgZGDp/tTk9ON4+Q7IacIstj090A1VLR3zhsxx0iA7EPZpVj
X-Developer-Key: i=david.butler@appgate.com; a=ed25519;
 pk=LcLlsrKZhYth62YutgL9FMXiMdrU/1p28umDwN9qtdw=
X-Endpoint-Received: by B4 Relay for david.butler@appgate.com/agun-relay
 with auth_id=1814
X-Original-From: Dave Butler <david.butler@appgate.com>
Reply-To: david.butler@appgate.com
Content-Transfer-Encoding: 7bit

From: Dave Butler <david.butler@appgate.com>

Since commit 5fa4caff59f2 ("iavf: switch to Page Pool"), when the PF
does not advertise a max frame size (vf_res->max_mtu == 0), the VF
derives both limits from the Page Pool multi-buffer ceiling, which is
16382 bytes with 4K pages:

	max_pkt_size    = LIBIE_MAX_RX_FRM_LEN() = 16382
	netdev->max_mtu = LIBIE_MAX_MTU          = 16356

Before that commit max_pkt_size was capped at IAVF_MAX_RXBUFFER (9728)
and max_mtu was fixed at 9702. Commit b84852170153 ("iavf: fix
netdev->max_mtu to respect actual hardware limit") made max_mtu follow
the frame size advertised by the PF, but a PF that advertises none
still gets 16356.

The MACs behind iavf (Intel E8xx/X7xx) support frames of at most 9728
bytes, and the Linux ice and i40e PFs never advertise more, so they do
not hit this. The ESXi "icen" PF for E810 does: guests behind it report
maxmtu 16356 and no "invalid max frame size" warning is printed, so icen
advertises max_mtu == 0 (or exactly 16382). The VF then sends
max_pkt_size = 16382 in VIRTCHNL_OP_CONFIG_VSI_QUEUES, icen rejects it,
and the queues never come up:

	iavf 0000:0b:00.0: PF returned error -5 (IAVF_ERR_PARAM) to our request 6
	iavf 0000:0b:00.0 ens192: NETDEV WATCHDOG: CPU: 3: transmit queue 3 timed out

virtchnl does not define what max_mtu == 0 means, and no PF that iavf
supports can carry frames above 9728, so treat it as "use the MAC
maximum", as the VF did before the Page Pool conversion.

Add IAVF_MAX_FRAME_SIZE (9728) and IAVF_MAX_MTU (9702). Cap
max_pkt_size at IAVF_MAX_FRAME_SIZE, and use IAVF_MAX_MTU as max_mtu
when the PF advertises no value or an invalid one, and as an upper
bound otherwise. iavf_configure_queues() still reads vf_res on every
call, so a smaller limit advertised after a reset (e.g. ice subtracts
VLAN_HLEN when a port VLAN is added) is still honoured. With icen this
restores the pre-Page Pool values, and an MTU above 9702 is now
rejected by dev_validate_mtu(). A PF value between 9729 and 16382 is
clamped silently; values above 16382 and too-small values still warn.

Found in production on E810 + ESXi icen with SR-IOV and reproduced on
E810-C (NVM 3.00) with ESXi 8.0.3 and icen 1.14.2.0. Tested there:
unpatched, the queues never come up; patched, the VF comes up at 25G
with maxmtu 9702, MTU 12000 is rejected and MTU 9000 is accepted. Also
tested against the Linux ice PF on the same E810, adding and removing a
port VLAN while the VF is up: no errors.

Fixes: 5fa4caff59f2 ("iavf: switch to Page Pool")
Cc: stable@vger.kernel.org # v6.10+
Link: https://community.intel.com/t5/Ethernet-Products/E810-C-iavf-driver-issue-on-Linux-6-12/m-p/1737490
Signed-off-by: Dave Butler <david.butler@appgate.com>
---
v2:
 - also cap netdev->max_mtu (at 9702) so it matches the capped
   max_pkt_size; raised by the Sashiko AI review bot on the net PR:
   https://lore.kernel.org/netdev/20260928230429.495442-1-anthony.l.nguyen@intel.com/T/#me6ef69bdc42c3c1642d050e6b069ffca10e817e9
 - add iavf-local IAVF_MAX_FRAME_SIZE / IAVF_MAX_MTU instead of reusing
   LIBIE_MAX_RX_BUF_LEN (a descriptor limit) for the MAC limit
 - warning text: "using default MTU" -> "using max MTU"
 - commit message: both limits, b84852170153, ice/i40e vs icen, port
   VLAN handling, how it was found and the hardware it was tested on
 - target iwl-net; add Cc: stable; Closes: -> Link: for the forum thread
 - dropped v1 Acked-by/Reviewed-by tags due to the new max_mtu change
 - v1 ("iavf: cap advertised max_pkt_size at the single-buffer HW
   limit") is already in the iwl-net dev-queue. This v2 is based on net
   and is a full replacement: please drop v1 and apply this instead. If
   you would rather keep v1 and take the max_mtu change as a follow-up on
   top of it, I can send that instead.
 - v1: https://lore.kernel.org/intel-wired-lan/20260616200152.1421033-1-david.butler@appgate.com/

Stable: the iavf_main.c hunk modifies code added by b84852170153 ("iavf:
fix netdev->max_mtu to respect actual hardware limit"), which is already
in 6.12.y and 6.18.y; this patch applies to those trees with line
offsets only.

The failure also reproduces with icen 2.3.3.0 and with E810 NVM 4.51.
---
 drivers/net/ethernet/intel/iavf/iavf_main.c     | 12 +++++++-----
 drivers/net/ethernet/intel/iavf/iavf_txrx.h     |  4 ++++
 drivers/net/ethernet/intel/iavf/iavf_virtchnl.c |  1 +
 3 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/intel/iavf/iavf_main.c b/drivers/net/ethernet/intel/iavf/iavf_main.c
index 4de3ea852..84c2a255e 100644
--- a/drivers/net/ethernet/intel/iavf/iavf_main.c
+++ b/drivers/net/ethernet/intel/iavf/iavf_main.c
@@ -2812,16 +2812,18 @@ static void iavf_init_config_adapter(struct iavf_adapter *adapter)
 	 * Convert to MTU.
 	 */
 	if (!adapter->vf_res->max_mtu) {
-		netdev->max_mtu = LIBIE_MAX_MTU;
+		netdev->max_mtu = IAVF_MAX_MTU;
 	} else if (adapter->vf_res->max_mtu < LIBETH_RX_LL_LEN + ETH_MIN_MTU ||
 		   adapter->vf_res->max_mtu >
 			   LIBETH_RX_LL_LEN + LIBIE_MAX_MTU) {
 		netdev_warn_once(adapter->netdev,
-				 "invalid max frame size %d from PF, using default MTU %d",
-				 adapter->vf_res->max_mtu, LIBIE_MAX_MTU);
-		netdev->max_mtu = LIBIE_MAX_MTU;
+				 "invalid max frame size %d from PF, using max MTU %d",
+				 adapter->vf_res->max_mtu, IAVF_MAX_MTU);
+		netdev->max_mtu = IAVF_MAX_MTU;
 	} else {
-		netdev->max_mtu = adapter->vf_res->max_mtu - LIBETH_RX_LL_LEN;
+		netdev->max_mtu = min_t(u32, IAVF_MAX_MTU,
+					adapter->vf_res->max_mtu -
+					LIBETH_RX_LL_LEN);
 	}
 
 	if (!is_valid_ether_addr(adapter->hw.mac.addr)) {
diff --git a/drivers/net/ethernet/intel/iavf/iavf_txrx.h b/drivers/net/ethernet/intel/iavf/iavf_txrx.h
index df49b0b1d..6e78619a1 100644
--- a/drivers/net/ethernet/intel/iavf/iavf_txrx.h
+++ b/drivers/net/ethernet/intel/iavf/iavf_txrx.h
@@ -105,6 +105,10 @@ enum iavf_dyn_idx_t {
 		prefetch((n));				\
 	} while (0)
 
+/* Max frame size supported by Intel E8xx/X7xx MACs */
+#define IAVF_MAX_FRAME_SIZE	9728U
+#define IAVF_MAX_MTU		(IAVF_MAX_FRAME_SIZE - LIBETH_RX_LL_LEN)
+
 #define IAVF_MAX_BUFFER_TXD	8
 #define IAVF_MIN_TX_LEN		17
 
diff --git a/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c b/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c
index e6b7e8f82..f640c6c8a 100644
--- a/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c
+++ b/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c
@@ -383,6 +383,7 @@ void iavf_configure_queues(struct iavf_adapter *adapter)
 
 	max_frame = LIBIE_MAX_RX_FRM_LEN(adapter->rx_rings->pp->p.offset);
 	max_frame = min_not_zero(adapter->vf_res->max_mtu, max_frame);
+	max_frame = min(max_frame, IAVF_MAX_FRAME_SIZE);
 
 	if (adapter->current_op != VIRTCHNL_OP_UNKNOWN) {
 		/* bail because we already have a command pending */

---
base-commit: 39938b43216c6b673630304413616042d6cced3f
change-id: 20261209-iavf-v2-fa1fc4346e30

Best regards,
--  
Dave Butler <david.butler@appgate.com>


