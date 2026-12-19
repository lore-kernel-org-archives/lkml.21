Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797659999;
	b=lKB5jqL4UbyvxQmf4Foka299dqV2+fGCPqr5Lr5v4sbdwTtMQun7/qB1bEJAS2Oz2fqc
	 sqn9ejO1R/qNdzNZUO+/IZfqkhMmazuEUPUXy7s5u+J+kv++FQvmIxTNHTt9JcYIPi771
	 rAJJbI/7YYIIEf+SNttK9S1jBOIruTlw+nBlAZNKeRhQ8EXRV5AGwvAYM8tHEeEtPktQi
	 /kH+6zwr4jeF0QYrpz8b9oAr5r3EVz1ODYYkv7y6eikmP4mcoxueqs6eszGg9uPV6S+u2
	 j8+CGQEqpk0ONUjPpsH4URlYmwrELyot3D2btHuK5LiTs9PnMsJNFKB+gELxt0daUzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797659999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8tTDb1j2bhvZeZbE6xTtr9sHg0QX4r/A6qQdQUk55t4=;
	b=KZNxEmkuCYUcMhse9FERefqrEb8FvJOexe4JOx/6Kftk2l2TFgAHzxoVZwV6mfaoop9j
	 0hkPs6YdJ/szI4HXcTeixcUrDXofpUfbJgBvVcb5EYKgWIC2Ugd/0mMhxhiqZFqNL2yRT
	 SFQ26Z+2BumHlXhdLw1eVAU4/u8ux0xyLo0ekWIJAn+qD+OP+O/SxSCh/9BQqSga7+hDT
	 CqMrCV++U368x6Fbm84j6I5Wdi2pvFqwDoZ8Gjsr0Bic+ipZHuvH2UIWF1PzJySwdAjCO
	 ZmjY00mWY+/QTJgH/e3dJZ62xhVSMppS97W3AN1fS5bEsEPiUbdV8MfQMIC18gIsanA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=X3OR5NsK;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68256606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68256606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=X3OR5NsK
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c56c646b924so174436666b.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797659998; x=1798264798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8tTDb1j2bhvZeZbE6xTtr9sHg0QX4r/A6qQdQUk55t4=;
        b=X3OR5NsKPFRvu7spoPoSvyj5QIxffIljN9ostvHtrvgNx0sLME8l2zZSnCkgTi6i1y
         dEF0U+HzXgkh6FCACvyXtwBXXbHKdVAi18UOExksQatcxFdoTmhnZpGNEpUrwaHTC6it
         to5alr9nSGBdE9W0mayHzUI7H1UeeIQ4jB+t1oem9zOvs/3soPtZkizLN5ei9QpeN1bb
         PbYQBhblcWte2EB7xKINU4BgMrrzh4wzUaeY5WUhCVtVvB8bgIYxuZYbi8J4X+FPYrdM
         rmejyZMLT+/kmHx2T7vopvEWixYHlYW4fDhvxeXGSBE4YNylV0as5B1SH292R5WZnxnD
         e78w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797659998; x=1798264798;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8tTDb1j2bhvZeZbE6xTtr9sHg0QX4r/A6qQdQUk55t4=;
        b=yFwTcyc2UpUzygTtdosUac22F/UZI82c7BVnkSS/hepfEr1h2d+nySfIbugKjToSnB
         oZIs3eXawTsiOw8hvdoeF052f880NTMrBjrxBqM0xdUQu0crWsti7Lwaq3T9KJwEG9fI
         UitYWwGcFGOd3dZdFGTvYCjbp0gfzTwyKUC+UFI+aDWVmJMgAuxsqF7d7y/9RNUo3xAw
         5bIEUa0C2EMiQhgGjrdxpCtVqc2OFOwEy/98M/35C5Nc4PZUCl6Y6YOCJYqffPXldTEv
         G/0fYjPDgdcURQAnkYt6Ck1b5er1MHMsIcrFzAL45m4c9Wy+YZ2E9NSno2LJB4a/GLOv
         TJ1w==
X-Forwarded-Encrypted: i=1; AL+hErGqRQ/5wk1vrhhUqZgBUytO2iL3w3gP4vofqTU3SopdxSeEDZH9bKp74k13DPIb8bOGKtMWeTuV8SPYV00=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwBBcEaS58jAeTjsTKs8fFrTVY7g3o2JvAq51JZy+9ejHyVqKd
	nrocS7zAI8S6KAb5JBq/SDYKuFGVEwEuI40erACZT2l5ph16P/h6Vofn/bM+14sVDn5HwNJPj89
	hhlVM2fTc
X-Gm-Gg: AZFdTZeR6R2CYRurMlE6Lw7HoTCTIbYdsVDRRIxxwOdnPVNfWym77+2vft/ocHKRDbX
	tYEo56PJtMMAXi9HNQBiFAfmA54LmT3OHTntlnopmgbw4xLQsH6swtoSUkpGwhwItHRtetpfAdF
	Ih8lBco9pIqkDPtUdbKYGsK/gXpYY0334KWa6OtyDZ0Kt7d9ljfyc8/5YDyGBCtLkej5mguotuT
	vVqzn24+kXid3LW2DsGXuxq5RnWzhxuaWKsKHTE3DMMSspxY59YJO74bEFxfxKW8ojCpSsHeqgr
	HT9CVTur1WnuvJ5qoI5vnBqpFi4kZYzKTQzdGEf4+10I+JRLPVwnSPQ2yvte/vtzc5BfBQ4Uzyf
	Cv5ZMyGMOzgaEoCNIvTkG9+G3KdzlFq0nPITHKzzPyZk3A0ptP/NgzMUb+Apbmy59UYSZuPnOlR
	OfIwrG7RqWAhbhLOp5CvwIVpzOhUIagKGuihCsE05baUeeWeFPZEWT4XbbadGfFSUiQsKYkhEUH
	+f1Lnu/HeDK8sdpUJmOhUkDHnBMJI0YoKyyo+cq1Z4TDD7gPWBFDPvbPA7wRrVqHfS6NsauG3HY
	bXpcwQeIb5+JjHw+yx+T9EHMjaoCyGzJZAaDtYCIi9v0zlEDs/Cqmvat+6hCoTaQoNm24bZWcj6
	D/JdbFmVkhjxhq1e+lbGjm4lEN3Y8EhZfW6cVlYmo9+BYAqSWMD1/X68bNjl3L5+WHYZdMCs5Eu
	2rbZfX0wH/ZwkeVVgKnQu//VAlWgLWSQPmR9tpdeZI9qgyuVzH8D7pyjsS+7HaZyCY24sCaStNb
	jm0SxaWOT0bHJ12vMxpy4mpzYV09LtSJ7ASXMK4j0u4Z3dI+MqNofKBGIUlkhh3OgJP4hcN9cGo
	/AVstjDNWchtZ5Oj652Jataeu89rEKj4KQe1lJjpJV1kOr2w22ObyZw=
X-Received: by 2002:a17:907:6093:b0:c56:c2ac:cd0e with SMTP id a640c23a62f3a-c599c655619mr29066266b.17.1797659997648;
        Fri, 18 Dec 2026 21:59:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.21.59.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:59:56 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	lkp@intel.com,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
	Ripan Deuri <quic_rdeuri@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>
Subject: [PATCH ath-next v2 00/15] wifi: ath11k/ath12k: reset and teardown fixes
Date: Sat, 19 Dec 2026 06:59:41 +0100
Message-ID: <20261219055956.3803827-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

Reset and teardown fixes for ath11k, mostly for PCI devices and
WCN6750, and the matching fixes for ath12k, found by an LLM review of
the code. They were written with the firmware crash recovery fixes [1]
and are sent apart because of that series' size.

I used Claude (Anthropic) to help write these patches.

1/15: the IRQs requested before a failure in the PCI IRQ setup stay
attached after the probe has failed. 2/15: WCN6750 leaves its wake CE
interrupt enabled across a firmware recovery, which then enables it a
second time. 3/15, 4/15: the RX replenish timer survives the CE cleanup
in the PCI stop and in a firmware recovery, and the restart work
survives the PCI removal and shutdown.

5/15, 12/15: a reset ends by decrementing reset_count before it clears
is_reset, so a reset that starts in between runs with is_reset cleared.

6/15: ath11k_core_reset() waits for every radio to reach
ath11k_mac_op_start() before it power cycles the device, but each
mac80211 restart holds the RTNL there, so with two radios the first one
gives up after 10 s and reconfigures a firmware that was not reset yet.

7/15: a reset ends only once every radio has reported from
reconfig_complete(), so a reset with a radio that is down, or whose
mac80211 restart does not complete, never ends; is_reset stays set and
every later reset waits and counts as failed. The reset now counts the
radios it restarts, and every end of a reset is under base_lock.

8/15: ath11k fails station state changes down the list when the
firmware does not answer, and mac80211 warns on each; two early returns
leak the host's state for the station. 9/15: mac80211 frees a station
as soon as drv_sta_state() for NONE -> NOTEXIST returns, after its
grace period, and ath11k deletes the peer that holds the station
pointer inside that call, so an RX or TX completion that read the
pointer just before can pass a freed station to mac80211. 9/15 clears
the pointer in ->sta_pre_rcu_remove(), as ath10k does.

10/15: when the firmware crashes again while mac80211 restarts a radio
for an earlier crash that the QMI SERVER_EXIT handler recovers (AHB
devices such as IPQ8074), ath11k does not tell mac80211, which goes on
against the dead firmware and warns; a radio still in
ATH11K_STATE_RESTARTED when the firmware is back is marked wedged and
never restarted. 10/15 requests another restart at once and keeps the
superseded one away from the firmware. That mac80211 then ends the
running restart without warnings or shutting the interfaces down is
the mac80211 patch "wifi: mac80211: let a restart supersede a running
reconfig" [2].

11/15: on PCI devices, a crash while mac80211 restarts a radio for a
reset waits for that reset, whose restart goes on against the crashed
firmware, reports the radio recovered and ends the reset; the new reset
then skips itself and the firmware stays crashed. With 11/15, a crash
reported after the firmware of the previous reset is back ends that
reset as failed and runs, and a restart during which the firmware
crashed no longer ends the reset; on AHB the SERVER_EXIT handler ends
such a reset the same way. 13/15 does the same for ath12k, whose reset
also waits for each mac80211 restart it requested to reach
ath12k_mac_op_start() before it halts the radios.

14/15: as 7/15 for ath11k, an ath12k reset with a hw that is down
never ends; every later crash then counts as a failed recovery, and
after ATH12K_RESET_MAX_FAIL_COUNT_FINAL of them no reset runs until the
driver is reloaded. With several devices in a group, the hw are
restarted once, by the restart work of the last device whose firmware
is back.

15/15: ath12k_mac_op_sta_state() stops at the first link that fails a
change down the list, so for NONE -> NOTEXIST it skips the removal of
the station's peers, which keep the station pointer after mac80211 has
freed the station. This is the ath12k side of 8/15.

Changes in v2:
- 9/15 (new): it changes the NONE -> NOTEXIST branch of
  ath11k_mac_op_sta_state() that 8/15 changes, and its fallback skips
  the peer that 8/15 keeps for the delete after the vdev stop.
- 15/15 (new): found while checking whether ath12k needs 9/15.
- v1 9/13 (now 5/15) moved ahead of 7/15, whose locked end of a reset
  replaces its barrier, and applies to ath-next's end of a reset in
  ath11k_mac_op_reconfig_complete(). v1 5/13-8/13 are now 6/15-8/15
  and 10/15, v1 10/13-13/13 are 11/15-14/15.
- 1/15: the affinity hint is set only after the IRQs are requested, as
  __free_irq() warns on an IRQ whose hint is set, and one helper frees
  a DP group (Sashiko); a failure to set the affinity no longer fails
  the probe.
- 2/15: WoW suspend and resume use hif ops of their own instead of
  reading ATH11K_FLAG_CRASH_FLUSH, which the QMI event work sets
  asynchronously (Sashiko).
- 2/15, 3/15: Fixes tags corrected (Sashiko): 2/15 blames d455e805de70,
  which added the CE IRQ disable of a recovery; 3/15 blames 7f4beda2ba03
  and d455e805de70, as ath11k_ahb_stop() deleted the timer from the
  start.
- 7/15: a reset flushes the restart work before it sets is_reset
  (Sashiko); radios report from op_start() failure and op_stop() too; a
  starting reset ends an unended one as failed, so reset_count no longer
  leaks after a timeout; a failed firmware setup ends the reset.
- 8/15: when the early vdev stop fails with the firmware up, the peer
  is deleted after the vdev stop, and the duplicate warning is gone
  (Sashiko); a failed deferred delete drops the host's peer entry.
- 10/15: firmware stops are counted under base_lock in place of the
  driver_recovery completion; the superseded radio is halted in
  ath11k_core_post_reconfigure_recovery(), not in op_start(), where
  ath11k_mac_peer_cleanup_all() freed the peers of a running radio; its
  WMI commands fail except the firmware setup; op_start() returns 0 for
  a superseded restart; the restart is queued in the data_lock section
  that sets restart_again (all Sashiko).
- 11/15: the RDDM callback requests the restart before it sets
  CRASH_FLUSH, op_start() waits for the reset outside conf_mutex,
  reconfigure_complete is reinitialised before the restart is
  requested, and the CRASH_FLUSH path no longer wakes the queues
  (Sashiko); a crash on AHB during a debugfs reset is recovered.
- 13/15: the reset waits for each mac80211 restart it requested and
  flushes the restart work in every case (Sashiko); ends of a reset are
  locked as in 7/15; a failed firmware setup ends the resets of the
  group; a waiting reset skips itself only if the previous one did not
  fail.
- 14/15: the restart is requested once per MLO group, under ag->mutex
  (Sashiko).
- 1/15, 11/15, 13/15: lines rewrapped to 80 columns (NIPA checkpatch).
- Cc: Sven Eckelmann and lkp@intel.com (NIPA cc_maintainers), and the
  authors of the commits 9/15 and 15/15 fix.
- v1: https://lore.kernel.org/r/20261206230436.620621-1-julius@bairaktaris.de

Tested on an IPQ8074 (AHB, two radios) with the series and [2] ported to
OpenWrt's 7.3 kernel: 14 runs of a second firmware assert sent 0 to
20000 ms into the mac80211 restart for a first one, a plain assert, a
debugfs hw-restart, and three hw-restarts with an AP taken down during
the restart. After each, ath11k reported both radios recovered, with
no reboot and no kernel warning, and the next assert and hw-restart
recovered at once, so no reset was left open. Each patch was built
with W=1 for x86_64 (gcc) and arm64 (clang).

[1] https://lore.kernel.org/r/20261121230731.1206043-1-julius@bairaktaris.de
[2] https://lore.kernel.org/r/20261206230433.619549-1-julius@bairaktaris.de

Julius Bairaktaris (15):
  wifi: ath11k: free the IRQs requested before a failure in PCI IRQ
    setup
  wifi: ath11k: disable the wake CE interrupt for a firmware recovery
  wifi: ath11k: stop the RX replenish retry timer in the CE cleanup
  wifi: ath11k: cancel the restart work on PCI removal and shutdown
  wifi: ath11k: clear is_reset before a reset ends
  wifi: ath11k: power cycle on a reset once the first radio waits
  wifi: ath11k: end a reset when the radios it restarted are back
  wifi: ath11k: do not fail a station state change down the list
  wifi: ath11k: clear a station's peer before mac80211's grace period
  wifi: ath11k: restart a radio whose firmware crashes during its
    restart
  wifi: ath11k: do not skip the reset for a crash during a restart
  wifi: ath12k: clear is_reset before a reset ends
  wifi: ath12k: do not skip the reset for a crash during a restart
  wifi: ath12k: end a reset when the radios it restarted are back
  wifi: ath12k: remove a station even when one of its links fails

 drivers/net/wireless/ath/ath11k/ahb.c  |  16 +-
 drivers/net/wireless/ath/ath11k/ce.c   |   1 +
 drivers/net/wireless/ath/ath11k/core.c | 445 +++++++++++++++++++++++--
 drivers/net/wireless/ath/ath11k/core.h |  47 ++-
 drivers/net/wireless/ath/ath11k/hif.h  |  19 ++
 drivers/net/wireless/ath/ath11k/mac.c  | 304 ++++++++++++++---
 drivers/net/wireless/ath/ath11k/mhi.c  |   9 +-
 drivers/net/wireless/ath/ath11k/pci.c  |  37 +-
 drivers/net/wireless/ath/ath11k/pcic.c |  50 +--
 drivers/net/wireless/ath/ath11k/qmi.c  |  11 +
 drivers/net/wireless/ath/ath11k/wmi.c  |  39 ++-
 drivers/net/wireless/ath/ath11k/wow.c  |   4 +-
 drivers/net/wireless/ath/ath12k/core.c | 248 ++++++++++++--
 drivers/net/wireless/ath/ath12k/core.h |  14 +
 drivers/net/wireless/ath/ath12k/mac.c  |  38 ++-
 15 files changed, 1135 insertions(+), 147 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

