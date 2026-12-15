Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.155.198.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349232;
	b=i/HpQpEAsy015pn9g2HpGOYKI2jTMW50ByE6nN7BdHxdLfe8bdWgnISjiKQZqoGPg4MS
	 lTaBrdDt11j67thTbbrLm5x9AmJSzIrAJgARTknqC/fhjkILRIhtLY9+K/KpuCoDt9VBw
	 CgEeh7cz1smpu77B+gMtGTCp+0/NFvfQr+BpQpsm4XQKtnYywFlewnWBTWjNYeWXnyjlg
	 7gouFmY3tQtf1NsoA7EZgF7QJmg2Rr+yM56XRw2PFo4mGa/9d/AvKGDYahzAMmHBZ+QDR
	 fWCjWb23kE1YYdgAw/PtNDYKeTcDVobXoBW2PdhG+7vPLO1VsHjwUHWzAMXO2ZiO8eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349232;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=//PVvqMF1lId22VibP1mn/ucqmtwNF85cGhjfFOAXVw=;
	b=pD4F9STlw9tIhix1AjeYIRs/63vWqysEgSoYO73JlNGRRzhHmA117AwdDP5PmiYT6Ngf
	 0Stjh0T58G0Yq53yPwti1nqug2+smhUAaO5nT/T4PzjUbugqHPUIRKsgL71WndKOqOJD3
	 pDYBo6pe+uoMQ86juzNhPboWh2KGXOojOwlTKjr4CWC9wkRmS4WBG+VolzDnX8Q4wagNe
	 aNjCEKASHAGYjDOG05OQ82pMC+gVvPkVoms34p3p+VSAOZfDhm2kOMoqYP3txSS0wn9uo
	 OenO8TDmsDXsXlukn/aVmlGP5KgtF+RoKo4xPGRtKEnuXV5z8dMTuQ4H5KLTYUDCUgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=ArJIB7ir;
	arc=none smtp.remote-ip=35.155.198.111
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.155.198.111])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 121D4606A31D;
	Tue, 15 Dec 2026 15:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 121D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=ArJIB7ir
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797349232; x=1828885232;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=//PVvqMF1lId22VibP1mn/ucqmtwNF85cGhjfFOAXVw=;
  b=ArJIB7ir1MNY40kl3+V+OlfifpK8ra/A7Vbhq2XCwHlPbZUEkuWyz5Jt
   lfj4qzu+EUdV6dmHRx/pKo5BlTcdOFPN6D2sLMPV1rwQf+EWyi4wpEg2h
   Hy+UEgAcQxjq977rFWqaaZSOQ2n6Nfj0AA8MeWvG2qeRZ49aYHFVYxXHh
   eAFaa85Ud/A3hH0IUdqHY6o9rge11o1iVomKBImXONtwgLnVTNok6twdx
   3JljUhKuxTARTj5LsT0ZgWZYVQn+ZMCcYGISIbz5xW+9LPuUXaNhOpfYo
   sM0jZgHdzSkSwJTANnUb9B5JoC4UZOeT7xoaQ39o5qe3eQSnQVK/k7EbO
   A==;
X-CSE-ConnectionGUID: UuGEm+b/Sxy6Pj20RkIAnw==
X-CSE-MsgGUID: abXhbhSZSheRaX9qTEVORw==
X-IronPort-AV: E=Sophos;i="6.29,103,1794873600"; 
   d="scan'208";a="36954679"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 15:40:31 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:30218]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.22.197:2525] with esmtp (Farcaster)
 id 80791585-9b8c-4e4f-9872-278037bed84a; Tue, 15 Dec 2026 15:40:31 +0000 (UTC)
X-Farcaster-Flow-ID: 80791585-9b8c-4e4f-9872-278037bed84a
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 15 Dec 2026 15:40:31 +0000
Received: from dev-dsk-hagan-1f-c6b5e25f.us-east-1.amazon.com (172.19.159.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 15 Dec 2026 15:40:29 +0000
From: "Craig I. Hagan" <hagan@amazon.com>
To: <anthony.l.nguyen@intel.com>, <przemyslaw.kitszel@intel.com>
CC: <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <andrew+netdev@lunn.ch>, <linux-kernel@vger.kernel.org>,
	<tactii@gmail.com>, <aleksandr.loktionov@intel.com>,
	<moriyax.kadosh@intel.com>, <vitaly.lifshits@intel.com>,
	<dima.ruinskiy@intel.com>, <hagan@amazon.com>
Subject: [PATCH iwl-net v2] e1000e: fix link stuck at 10 Mb/s after DMoff exit
Date: Tue, 15 Dec 2026 15:40:26 +0000
Message-ID: <20261215154026.18858-1-hagan@amazon.com>
X-Mailer: git-send-email 2.47.3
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

On an I219 (pch_spt+), a link outage of more than a few seconds (e.g. a
switch reboot) can bring the MAC back in DMoff, with the STATUS speed bits
reading 0. If DMoff has already ended by the time the watchdog runs, the
speed bits can still read 0. The watchdog decodes them as SPEED_10, and the
link stays at 10 Mb/s Full while the PHY is at 1000 Mb/s Full.
rx_crc_errors climb and jumbo traffic stalls until the interface is
manually reset. Seen on deployed machines and reproduced on an I219-LM
(8086:15b7).

The patch "e1000e: restore jumbo config after DMoff exit"
(https://lore.kernel.org/netdev/20260928210552.13266-1-hagan@amazon.com/)
handles DMoff that is still set when the watchdog runs. The watchdog
cannot detect the case above on its own, because STATUS then reads the
same as a real 10 Mb/s Full link.

Record DMoff (PCIM_STATE) in the link status interrupt, next to
mac.get_link_status, and have the watchdog's existing DMoff wait loop
start as if it had seen it, so it takes the same full-reset path.

This depends on that patch. Without it the loop ends in a bare PHY
reset, which clears the 10 Mb/s but not the jumbo configuration.

The unpatched driver stuck at 10 Mb/s on an I219-LM (8086:15b7) when
the switch port was shut for 90 s or the switch power cycled, behind a
Cisco C9200-48P and a TP-Link TL-SG108PE. Reproducing it needs no
kernel change. A debug build that logs STATUS was used to find the
cause, and the patch was tested on the same hardware and switches.

Fixes: def4ec6dce39 ("e1000e: PCIm function state support")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Craig I. Hagan <hagan@amazon.com>
---
Changes in v2:
- Clear mac.dmoff_at_lsc in the watchdog after acting on it, as suggested
  by Dima Ruinskiy, so the flag is consumed once and does not depend on a
  later LSC rewriting it.
- Rebased on the current dev-queue.
- v1: https://lore.kernel.org/netdev/20261119221548.10466-1-hagan@amazon.com/

Retested on 7.4.0-rc2 built from dev-queue with this patch (HZ=250, behind
the Cisco): 8 switch power cycles, 16 port-shut trials with a debug build
and 10 with the code as posted, all ending at 1000 Mb/s Full with 8972-byte
pings passing. The new path was taken 4 times. The v1 figures below were
not rerun.

Please keep this patch and "e1000e: restore jumbo config after DMoff
exit" (queued in net-queue dev-queue) together, in that order, when
they go to net and to stable. Without it, this patch ends in a bare PHY
reset: the link no longer sticks at 10 Mb/s, but the jumbo
configuration is still not restored.

This was seen on deployed machines running the stock Ubuntu 5.4.0-117
driver behind Cisco C9200-48P switches, on both IOS-XE 16.12.3a and
17.9.4a. After a switch reboot, ethtool reported 10 Mb/s Full while
mii-tool showed the PHY at 1000 Full, and rx_crc_errors kept climbing.
One machine stayed in that state for about a week.

On the bench, the unpatched driver on 5.4.0-117 (HZ=250) was logged
across 16 link-ups, each after the switch port had been shut for 90 s.
All 16 read 0x40080003 in the link status interrupt, and in 2 of them
DMoff had already ended by the time the watchdog ran:

  link status interrupt   0x40080003  DMoff, link up, FD, speed bits 0
  watchdog, +14.6 ms      0x00080003  DMoff over, speed bits still 0
  about 100 ms later      0x00080083  1000 Mb/s Full

With the unpatched driver, the link stuck at 10 Mb/s in 2 of 10 outages
behind the Cisco and in 2 of 20 behind a TP-Link TL-SG108PE V3, both on
5.4.0-117 at HZ=250. On 6.17.0-19 and 7.0.0-14 rebuilt with only
CONFIG_HZ changed to 250 (the Kconfig default), it stuck in 2 of 10
outages on each. At HZ=1000 it did not stick: in the logged runs the
watchdog always found DMoff still set, so the existing DMoff handling
ran. The difference comes from HZ, not the kernel version.

Behind the Cisco, every outage that stuck at 10 Mb/s also dropped jumbo
traffic: 8972-byte pings were lost while small pings passed. On
7.4.0-rc2 built from the same dev-queue tree without this patch (HZ=250,
Cisco on 17.9.4a), 2 of 10 outages instead ended at 1000 Mb/s with jumbo
traffic dropped until "ethtool -r". Neither of those two got a full
reset before link-up, and the full reset is what restores the jumbo
configuration ("e1000e: restore jumbo config after DMoff exit"). With
this patch, all 26 trials there got the full reset and passed jumbo
traffic.

With this patch, every reset and link cycle ended at 1000 Mb/s Full
with 8972-byte pings passing. Each cycle cut power to the switch for 5 s
to 4 min, or shut the port for 90 s. The port-shut cycles behind the
Cisco also ran under 200 Mb/s of jumbo traffic.
That covered 50 cycles on 5.4, 129 on 6.17, 404 on 7.0 and 29 on
7.4.0-rc2 (40 each on 6.17 and 7.0 and all 29 on 7.4.0-rc2 at HZ=250),
behind both switches. The new path was taken 21 times at HZ=250, 5 each
on 6.17 and 7.0 and 4 on 7.4.0-rc2, and never at HZ=1000.

 drivers/net/ethernet/intel/e1000e/hw.h     | 1 +
 drivers/net/ethernet/intel/e1000e/netdev.c | 7 +++++++
 2 files changed, 8 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000e/hw.h b/drivers/net/ethernet/intel/e1000e/hw.h
index 259b5fb8d..6f886090d 100644
--- a/drivers/net/ethernet/intel/e1000e/hw.h
+++ b/drivers/net/ethernet/intel/e1000e/hw.h
@@ -604,6 +604,7 @@ struct e1000_mac_info {
 	bool autoneg;
 	bool autoneg_failed;
 	bool get_link_status;
+	bool dmoff_at_lsc;
 	bool in_ifs_mode;
 	bool serdes_has_link;
 	bool tx_pkt_filtering;
diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 64138bf4e..f1d0fb377 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -1800,6 +1800,7 @@ static irqreturn_t e1000_intr_msi(int __always_unused irq, void *data)
 	/* read ICR disables interrupts using IAM */
 	if (icr & E1000_ICR_LSC) {
 		hw->mac.get_link_status = true;
+		hw->mac.dmoff_at_lsc = er32(STATUS) & E1000_STATUS_PCIM_STATE;
 		/* ICH8 workaround-- Call gig speed drop workaround on cable
 		 * disconnect (LSC) before accessing any PHY registers
 		 */
@@ -1879,6 +1880,7 @@ static irqreturn_t e1000_intr(int __always_unused irq, void *data)
 
 	if (icr & E1000_ICR_LSC) {
 		hw->mac.get_link_status = true;
+		hw->mac.dmoff_at_lsc = er32(STATUS) & E1000_STATUS_PCIM_STATE;
 		/* ICH8 workaround-- Call gig speed drop workaround on cable
 		 * disconnect (LSC) before accessing any PHY registers
 		 */
@@ -5317,6 +5319,11 @@ static void e1000_watchdog_task(struct work_struct *work)
 			/* Checking if MAC is in DMoff state*/
 			if (er32(FWSM) & E1000_ICH_FWSM_FW_VALID) {
 				pcim_state = er32(STATUS);
+				/* DMoff may have ended since the LSC */
+				if (mac->dmoff_at_lsc) {
+					mac->dmoff_at_lsc = false;
+					pcim_state |= E1000_STATUS_PCIM_STATE;
+				}
 				while (pcim_state & E1000_STATUS_PCIM_STATE) {
 					if (tries++ == dmoff_exit_timeout) {
 						e_dbg("Error in exiting dmoff\n");

base-commit: 41ffdc2844dc074a47274435a23fed9393638387
-- 
2.47.3

