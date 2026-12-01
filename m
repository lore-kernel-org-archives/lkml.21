Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112526;
	b=u35zBHX/kP7QDEq18CmR3oHs0v/tx4Bm9a8myKWdvvRblz1kjaW9mZAizls8ciih3PuM
	 HBApRqv8v2bD5gFMxzmzyRTK1X8v5VjJfhACoTR8TzQPYHrRqWd17pwukKYNO0Y/eaeH9
	 FW5Ge5Y49ySWEoZkqYLOC0pwgujkG0gUJvQLqdsqz62ljI9iKOTQlWTt5wC6zt89JmccS
	 elMZiXQUQn8DWo6CVwFcp0ZkFsKa+QPQFNV+3EQ5xS2XEgCNFmh9I0uFbfXMgCM9TjRFg
	 bUvbtyo8vPQCntoGngWZjLH1Q0Yw3fextkvtS8H0k6y96KsZaqhB8bG+Sx/aWbCO8bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mU+6oa7f8ELKa06fgciGObfqBkRUtFYz4whN1Xg9xGw=;
	b=oB58w3o397jJCIelYzvVQDQFNwWp6lhuIihGrT+4Zhfr5w+vIkGq9Emc9eJEUrrNNJlq
	 WpMeM7cD2wUc5rf/vzRFZVhJB3QsTP0to5TTX9TGSA3cO1d3A2BHESGzHXintwdN5dIYT
	 UWtakZ7Z/PAUV3vuz0EgCL4KcU5aZ32ciOHw8I279KesAz5eWy45qhuzZ/jMTWFSKZuyF
	 ToDCxLB21IEgKtmNbIsw/QSapem832A63/RQrddRLDXz8HQmi/uVTFTVIy5rNNBFgkUYf
	 1zJt2D8Gx1SLMVCjBEfR2v2nL7bC5acK0TensNFV5/lXjk5R4djmZTrdlWSArPZ7vAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="e/VgFzfZ";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D5E606A32E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6D5E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e/VgFzfZ
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so10387086f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796112524; x=1796717324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mU+6oa7f8ELKa06fgciGObfqBkRUtFYz4whN1Xg9xGw=;
        b=e/VgFzfZWqBJJOXXIKdDXTxd7TYAzqwihJbhcWMGCcf26OmrdjRvnPjNHnNOdRNrU7
         9N2hdayickYXv+UclY0YN1yxaRuLIBX2eGDHeH4RNN73lIy5J3YTQ2dKXrUT/RP4ULBA
         QWxxtN5mRlF9GkfvQjmHSRH7NfCI6u++15wiet4/Yu8fRn+MACgROQZtvRCdG6LexcgQ
         rMcLNp/zS4j82gA1+NJwhZncjq36mI9SkHJRZRujCr/FQRX1EEKtxRErhLJ1Zwvij3n9
         GOQuOxZKLAR8b/H/7at6KEN100btcYOz99448X0s/zvgCmsZxjjvQhuX5qkeQbik383m
         GNSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796112524; x=1796717324;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mU+6oa7f8ELKa06fgciGObfqBkRUtFYz4whN1Xg9xGw=;
        b=CJRsNM27JG7lY9qSkJM9+TzbY7ch+QATNDSWcFmNuIDUAGQnFwPEIVcQotY0Axwq9e
         JAqThzH1dAAH5iGMFxCPDq7oxKpf9sP48Fe/LmD1xYqHoiJyLhGzYluWwXNbNTtG4jaB
         oYLa24gLbO6BR3614w2ttp75GrrbkACq60imEfqzwroeLsuYeZhe0qu9YAScgmWbrPnr
         majVYH2qSuCjErAsePWbTUx4oXefTDZwqa8RiBBCK8a6AC+wbfvJjYMPU7erw+5F7SsX
         3JDLjkffPFPV2UC+eYQKK6kDIeV/1OfK2fQNbp1hgShQ5Eu27wOaefppb7UGlIf9F9MS
         ZRyA==
X-Forwarded-Encrypted: i=1; AL+hErFSn47YhtlkTsJV91xZk9v99G61lgMqMinbYaiGljspsaqe2PFd8nSVn4rcAwrcm63BY2aZ507tjYr1mjg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YiQn5v46+UJGgrJFb0VaK/hVp5l9S5rapdObYyZIKACeMkGnw
	iSWdfegCKv4eG4gPlfjGlI+qnp7PBRJ4UP1xZR6OOzud+eGW//j9ZEoBZO3YukMI
X-Gm-Gg: AZFdTZc83mFl3M9mZMyDz5Ni4IRlSC77ankTGxfbip9uCnciXUVJikRKrvkcNSy66Sr
	Xijjzaf00FvR9YYxyjHA3/C+eLXQ7cY/pD2NfXFkZ6Mr+IBtoHnQgNoR5pcec/jQh+I74JbXhOv
	vwyTOiCjZxlNuQyUHYPcJjZNpI5/AROvBpl5krf6gb/oYNm18wEnAwJ6JkQcnvg7s5SH9yyEpL7
	v+kPfe18L3km0cn0o3/WP0QZFqv6kYxJfzD/ahHJ5Yih33Yu5bqIme25MekZxwtxsZ7I5SNVVHW
	ozHPGakSo7aWDjRVFbY10xMA+pyRPbBP2Q8smKgOJcyqQDvZbqhGk5amx/cgHu4k1ZZElYmKla7
	9d3BzoKnNeUwIOomnaGWpckSm1RcM6ahoWVv1V1FDGG9jlnHIJipBugtiHZEQ1My93qNOJNJe9n
	B+A7tnkEx4Pdls13MdIqwoziwQTDHmcX2F+XRMO2PlKVvBdv/ghzsXb73rDY4VF2HaJ4Lzc6wgi
	qr6ACKM1GT4CxuQDcEiZgWTeaAo42CJ0Y6b5sW70UnR17nGERK+8VyQ3JBHNa/DEMv7xoHPN053
	eE5xUoAG0wlD0tXisS+SdUZbUUhGygOjmWc=
X-Received: by 2002:a05:600c:46cc:b0:4bb:69b3:2b42 with SMTP id 5b1f17b1804b1-4bb888277b3mr771062135e9.16.1796112523744;
        Tue, 01 Dec 2026 00:08:43 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm76148685f8f.59.2026.12.01.00.08.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:08:42 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v16 0/3] wifi: rtw88: channel switch in AP mode
Date: Tue,  1 Dec 2026 09:08:38 +0100
Message-ID: <20261201080842.1733777-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

An rtw88 AP cannot change its channel: the driver does not announce
channel switch support, so hostapd's CHAN_SWITCH is refused and the
only way is to tear the AP down. The series fixes the beacon download
the reserved page build makes twice, counts a switch down on top of
the firmware's beacon page, and times the countdown downloads from the
TBTT so that every count goes out on the air. After the switch the
chips whose firmware runs the IQK calibrate the new channel, and a
switch is refused while a second interface is up.

v16 applies on top of the firmware recovery fixes v4 [2]. The refresh
in rtw_ops_stop_ap() relies on rtw_core_check_sta_active(), which [3],
now commit 2edf54bca623 in rtw-next, makes find a station without
allocating.

v16 was tested as modules on an rtw-next 04c998418722 kernel with
lockdep, kmemleak and KFENCE, with the mac80211 change [4], on an
RTL8821CU, an RTL8822BU, an RTL8822CU and an RTL8822CE as AP with
hostapd, the beacons recorded on the old and the new channel:

- 120 switches on both bands with counts 2, 5 and 10: the AP switched
  in 120 of 120 and every count went out in 119. The station missed
  the only countdown beacon of a count of 2 once; in 60 such switches
  with and without the IQK it did so twice and once. No lockdep
  report, and no kmemleak report from the driver or mac80211
- the IQK after a switch took a median of 20 to 28 ms on the four and
  on a second RTL8821CU, and a ping every 10 ms through the switch
  paused as long as without it
- with a station associated on the same RTL8822CE, the switch was
  refused and the AP stayed on its channel, 3 of 3

The countdown is unchanged since v15 [5], which ran 300 switches, the
short beacon intervals and the fault tests, and a Colibri VF50 with
an RTL8822BU.

In IBSS a countdown leaves more beacons off the air on a busy channel,
because rtw_fw_write_data_rsvd_page() turns the beacon function off for
the download. Not run: Windows stations, and WoWLAN with a countdown.
Patch 1 changed only in its commit message and comments since v6.

v16:
- 2/3: after the retune, the RTL8822B, RTL8821C and RTL8822C run the
  IQK of the new channel through a switch_calibration op; the RTL8822C
  without GAPK and DPK, which keep the AP silent for 0.2 s over PCIe
  and up to 1.7 s over USB (Luka)
- 2/3: pre_channel_switch() refuses a switch while a second interface
  is up, as mac80211 would stop the AP at the end of the countdown
  (Luka)

v15:
- 2/3: the CSA state is in struct rtw_csa (Ping-Ke)
- 2/3: the countdown no longer starts again after a WoWLAN resume, as
  WoWLAN covers only a station interface and the restart was never
  tested (Ping-Ke); it still stops on suspend
- 3/3: Acked-by from Ping-Ke on v14, only the field names changed
- rebased on rtw-next

v14:
- 3/3: the margins scale with the beacon interval, a quarter of it up
  to 10 ms, instead of skipping intervals of 20 ms and less; no step
  runs less than 5 ms after a TBTT, past the TBTT hold time. The commit
  message says that counts repeat at short intervals over USB (Luka)
- dropped the comments that repeated the commit messages, reworded the
  commit messages
- rebased on v4 of [2]

v13:
- 2/3: beaconing that is enabled again keeps the retry of a failed
  count download, so an off-channel period after a failed download of
  the count of 1 no longer completes the switch before that count
  reached the firmware (Sashiko)
- 2/3: the declarations of rtw_get_rsvd_page_skb() in reverse xmas tree
  order
- rtw_core_check_sta_active(), which rtw_ops_stop_ap() uses for the
  refresh, no longer misses a station when an allocation fails; sent
  as the separate fix [3] (Luka, Ping-Ke)
- rebased on rtw-next (Luka)

v12:
- 2/3: a failed download of a count is repeated before the next step,
  and the switch completes only after the count of 1 reached the
  firmware (Luka). The work steps with the count that
  ieee80211_beacon_update_cntdwn() returns and no longer calls
  ieee80211_beacon_cntdwn_is_complete(), which warned when the AP
  stopped in between (Sashiko)
- 2/3: the work never clears csa_vif, and rtw_ops_stop_ap() downloads
  the page again whenever a station interface stays (Luka)
- 2/3: the countdown stops while beaconing is disabled, for an IBSS
  that is left or an off-channel period, and starts again when it is
  enabled with the switch still announced (Sashiko)
- 2/3: WoWLAN suspend keeps the interface of the countdown and resume
  starts it again, without iterating the interfaces (Luka)
- 2/3: a failed download of the replay after a hardware restart is
  repeated before the next step
- 3/3: each step reads the TSF after its download and the next one runs
  10 ms after the first TBTT at least 10 ms away; no step runs less than
  5 ms after or 10 ms before a TBTT, the one that finishes the switch
  included. A late step delays the switch instead of taking a count off
  the air (Luka)
- 3/3: the commit message says which count the first CSA beacon
  carries (Sashiko)
- 1/3: the commit message says why there is no Fixes tag and what
  mac80211 reports for the double fetch (Sashiko)
- rebased on patches 1-4 of [2]

v11:
- 2/3: the channel_switch_beacon op is gone, the BSS_CHANGED_BEACON
  path starts every countdown (Luka)
- 2/3: rtw_fw_csa_start() does nothing on a device that is not
  running
- 2/3: only the countdown work advances the count. The beacon of the
  reserved page is fetched as a template while a switch is announced,
  so the replay after a firmware recovery and the page of the WoWLAN
  firmware repeat the count that is on the air
- 2/3: an AP that stops in its countdown downloads the reserved page
  again if a station interface stays behind; the downloads the
  countdown held back were lost for it
- 3/3: the first download shares the branch of a late one, and the
  comment says what the branch catches (Luka)
- the beacon interval that stays at 100 TU on the air is fixed by a
  separate patch (Luka)
- rebased on rtw-next

v10:
- 2/3: rtw_core_stop() clears csa_vif and cancels the countdown work
  again once it has the mutex back, for a switch started while the
  mutex was dropped (Luka)
- 3/3: the first count is downloaded by the countdown work, 10 ms
  after the next TBTT, and no longer when mac80211 changes the beacon.
  My reply on v9 said v10 only drops the back-off; that is not enough
  on the RTL8822CE, where a TBTT shortly before the download sends no
  beacon and the next one stays out too, so a count of 2 went out
  without a CSA beacon (Luka). The switch completes up to one beacon
  interval later. Ping-Ke's Acked-by and Luka's Reviewed-by are
  dropped for the changed code
- rebased on rtw-next

v9:
- 2/3: the countdown starts again after a WoWLAN resume that worked,
  which mac80211 follows with no replay (Luka); Ping-Ke's Acked-by is
  dropped for the new code
- 3/3: Acked-by from Ping-Ke on v8, Reviewed-by from Luka
- an IBSS left during its countdown and joined again kept csa_active;
  that is mac80211's, fixed by a separate patch [1] (Luka)

v8:
- 2/3: Acked-by from Ping-Ke
- 3/3: the TSF read retries once instead of looping, rtw_fw_csa_queue()
  reads the TSF once also on start, the port 0 comment is gone, empty
  lines where asked (Ping-Ke)

v7:
- new patch 3: the countdown downloads are timed from the TSF, 10 ms
  after each TBTT, so a download that runs late by less than a beacon
  interval still reaches the firmware before the next beacon; one
  later than that is followed by its successor at once. Ping-Ke's
  question on v6: with the absolute due time a late download and its
  successor could land in one beacon period and leave a count out of
  the air
- patch 3 takes a TBTT within the margin before the start as the one
  that sent the countdown template: a TBTT between the template
  download and the first TSF read made the stations see one count
  twice
- patch 2 keeps csa_vif until the beacon after the switch: a TIM
  update before it fetched one beacon past count 1 and hit the WARN
  in ieee80211_beacon_update_cntdwn()
- rebased on rtw-next

v6:
- the wiphy work patch of v5 is gone: the countdown work is an
  ieee80211 delayed work and csa_vif is driver state, both under the
  driver mutex, so rtw88 takes no wiphy lock anywhere (Ping-Ke)
- rtw_core_stop() cancels the countdown work and clears csa_vif, which
  covers the IPS path and the firmware recovery; the wiphy_lock() in
  the recovery work is gone (Ping-Ke)
- the BSS_CHANGED_BEACON path says why it starts the countdown, the
  replay after a hardware restart, and stops it when the beacon comes
  back without a switch announced (Ping-Ke)
- the downloads are paced from the first one with an absolute due
  time. Queued after each download, they drifted by about 10 ms per
  beacon interval on the ordered mac80211 workqueue; on a count of 50
  the AP switched half a second after its station had, and the
  station re-associated

v5:
- 2/3 is new: update_beacon_work becomes a wiphy work, so that it can
  look at the channel switch state under the wiphy lock; it checks
  RTW_FLAG_RUNNING instead of being cancelled in rtw_core_stop(), which
  runs without the wiphy lock on the IPS path (Ping-Ke); reverted in v6
- 3/3: rtw_fw_csa_active/start/stop() assert the wiphy lock (Ping-Ke);
  reverted in v6, they assert the driver mutex
- 3/3: hw_scan() takes the mutex with guard() (Ping-Ke)
- 3/3: a comment on the association download names the STA+AP
  combination it skips the download for (Ping-Ke)
- the whole set ran on a PROVE_LOCKING kernel without a lockdep report:
  switches with counts 1 to 100, hostapd stopped and restarted during
  a countdown, scans during a countdown, a firmware crash during a
  countdown, three stop/idle/start cycles, IBSS, 50 switches with a
  station attached, and on the RTL8822CU a station interface
  associating while the AP interface counted down

v4:
- 1/2: Reviewed-by from Luka
- 2/2: the countdown work is back in the device, initialised once,
  with csa_vif naming the interface; no interface iteration and no
  lookup through the reserved page any more (Ping-Ke)
- 2/2: the countdown is cancelled before a firmware recovery restarts
  the hardware, instead of guarding the work with flags (Ping-Ke)
- 2/2: the page download on association skips a running countdown,
  like the TIM update and the PG backup (Luka)
- 2/2: the scan refusal comes before the scan offload test, so that
  firmware without scan offload does not fall back to a software scan
  during a countdown (Luka)

v3:
- 1/2: the beacon out-pointer is initialised in the caller (Luka)
- 2/2: the countdown work lives in the interface, remove_interface
  cancels it unconditionally, the queue wrapper and the comments are
  gone (Ping-Ke)
- 2/2: the TIM update and the PG backup on set_key skip the page
  download while a switch is announced; every beacon fetch advances
  the countdown (Luka)
- 2/2: the commit message names the refused hardware scan (Ping-Ke)

v2:
- 2/2: a hardware scan is refused while a switch is announced
- the rtw89 mention is gone from the cover

[1] https://lore.kernel.org/linux-wireless/20261025193615.1123718-1-mehmet.fide@gmail.com/
[2] https://lore.kernel.org/linux-wireless/20261121191528.591334-1-mehmet.fide@gmail.com/
[3] https://lore.kernel.org/linux-wireless/20261118104738.2020747-1-mehmet.fide@gmail.com/
[4] https://lore.kernel.org/linux-wireless/20261117153154.1804945-1-mehmet.fide@gmail.com/
[5] https://lore.kernel.org/linux-wireless/20261128071858.42275-1-mehmet.fide@gmail.com/

Mehmet Fide (3):
  wifi: rtw88: download the beacon the reserved page was built with
  wifi: rtw88: support channel switch in AP mode
  wifi: rtw88: time the countdown downloads from the TBTT

 drivers/net/wireless/realtek/rtw88/fw.c       | 184 ++++++++++++++++--
 drivers/net/wireless/realtek/rtw88/fw.h       |   5 +
 drivers/net/wireless/realtek/rtw88/mac80211.c |  61 +++++-
 drivers/net/wireless/realtek/rtw88/main.c     |   9 +-
 drivers/net/wireless/realtek/rtw88/main.h     |   9 +
 drivers/net/wireless/realtek/rtw88/reg.h      |   1 +
 drivers/net/wireless/realtek/rtw88/rtw8821c.c |   1 +
 drivers/net/wireless/realtek/rtw88/rtw8822b.c |   1 +
 drivers/net/wireless/realtek/rtw88/rtw8822c.c |   8 +
 9 files changed, 253 insertions(+), 26 deletions(-)


base-commit: ae6b9e98b9045e47f609ec2a8197a3f3109627cb
prerequisite-patch-id: 47beb21885d08f8f2930508b06f2612a87693d4b
prerequisite-patch-id: 37af73660914a3099b8dc3815b65ae5bea30190b
prerequisite-patch-id: 966252aa5c7435e4ed3642513e458991d298efa2
prerequisite-patch-id: 6ecc624d0c38a71c64993f725622e02ae2ad1629
-- 
2.56.0

