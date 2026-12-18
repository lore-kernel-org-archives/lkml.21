Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797619906;
	b=ddMkkRoHvc7MVtSlBw3jhiAOWEKlXKQE2ail/qbFa7BAKbUTwytV0ur6mMlffFavQTe+
	 2vnP7UYU1tdeLwYNq0QfTp+wQ8f4KN3MeAMkG4qpfajfY/FBEvEap8WRDWjydy6V8/spk
	 uI9L02HYUqsencmwy7MIoDGmIQE+ZexGi/c78tgCvRvNHnxAbAjGAYthNNkuQfI74vrOe
	 N7pJSHFm/O5ulnZaUm/Jng6ZXWYNOCFCkRGkFvFFOPsJutrYJIi0IpWxApzIqx0w+7cqm
	 iHEubUJDetlYyqMxi7mrCbncrc6KWxKZeUTrf3lqh+5f0WI6wsEmzQ2xHGYWYKBi/iQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619906;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=EaRwEIWkA6K/+jO4cboJWjiRm2oiPwaX8vjCWAuB2q8=;
	b=GQB9AfYaAY2YYmHVYR/jbtdJjy+O95eWxjls0b+DJGlttsunWvM03Sk0ZNsy2EhSMEhz
	 tgQiHNv8rPCBxNfIG3qPmU5afp6DOPOzyoloA7qsalZLG5vbvxnC2e1LClUK0CZ3LiZvA
	 WxjYj4EgoZuGSbGu3QLmGD/rOip1PFW+U1uQYka0NRnYNFSsVJCYIAQUFaL3NG5VIcYB/
	 OT6iSvyXyZPNwpItcFH6KrmiNg0xcbXQk6qX1MM9Y+8tt8anjiAe/H8645x0zBxONXlX8
	 2Ug/m0jPilClsqRyNVSLPRmTqTBw/fp8pWrnpMFuPEnBHyWHxKuZF07+zUFnVZx6hNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNtr5H41;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79107606A32D;
	Fri, 18 Dec 2026 18:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNtr5H41
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797619906;
	b=gRm34VVT44UgVhyGByaEF/KRnr/165wIGw712APp5ZbV9i1UrXnVZXpzSecj7EV98CTZ
	 xDK6bcJpqbC3zgWkSWNRC0L1umZsBVHlfC/yV/TohmkEBJRmcwOpkX/b6hRhSRlnenOI+
	 RkVhYwgBaDkZv8kZDPutU+gEArfOX4E+3zX6r807fESmGmHa9nPx9I+Ba8TusrTSyb/JP
	 Xdzxypv/At31HDJZu0/omH5UR37rUkhlhE/rLhHGxPOf/Jp8spIZlGmbTr/odKSL/uw5m
	 ob3Q5i7xusCMSZcoWipXRSCELtxvHh6mbyJfm6tGXgFFZraufHvoRe0OU/5WQDUdESg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797619906;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=EaRwEIWkA6K/+jO4cboJWjiRm2oiPwaX8vjCWAuB2q8=;
	b=gj8P2M2iTlhyHWGKfEh7w7i2Ds9fuRgPahrTqV0rnTlZQQnsdUMByFAWgfPyehfYQW7/
	 kNY7+qY/enZLneUVvyTXjXiQdkWK4qJE+MNwxELCzQpW5Ori5FBcxI8JLuSuO3iXmzxyB
	 gjRrmw3F5D+5n8GI6EynyvJR6NwYUNYbCRw3+7vDgfHKqUmjUZ3ynsPwe6E9/VBhUGHP2
	 F5KntCdsDVhvV9VOKu1zz9Xf4FrTg9ZtPWj2v/3nAlT2ZzbQIPTm8bLgFYvjEzqTv6huN
	 aQWZTV8MVrafMgGvx8x5qEJfnET6+Ki/dxvA1ySbgY8GHTCbPgCVUGvwqBb0WFXH1Ow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A9C4E1F000D9;
	Fri, 18 Dec 2026 18:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619906;
	bh=EaRwEIWkA6K/+jO4cboJWjiRm2oiPwaX8vjCWAuB2q8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=nNtr5H41fQb4oKaRfCKSa7DWiE7x8QPrUpMcA3x13j41BfYUGJMfihe8n9H31aWI1
	 nfzX6K9O3yP5bSlUR4T8X4lbKdIamGpu3uBpD5lqCfnlFOYam22HNd1J33aPEOd27P
	 4M2tcr/BYElMWJA8rWcxbUCGzuzWZat8IWLBJnQ62UoFwBusHQk3rUkG3zpxqRM3gG
	 KPASgis5H1i9Xc+u9j90w9wdsnuJw+brz2FK5ViaCHsV7pvw9DO5BJU67vRrh9x1Zx
	 ZiIkhlKAi7tSUaNeVS/2AZUcZId38RW5fEZrmjnm0gW5Txq5sSFGgZdhRxLGPOwSGD
	 un0SlN1EvaW2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0CBB955477;
	Fri, 18 Dec 2026 18:51:45 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Subject: [PATCH mt76 v2 0/2] wifi: mt76: do not fail a scheduled scan stop
Date: Fri, 18 Dec 2026 13:51:43 -0500
Message-Id: <20261218-b4-disp-2d130fbf-v2-0-a7e077da80eb@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQrCMBAAv1L27EKyqTH6FfHQJBtdwVqyVQqlf
 zfqcQZmVlCuwgqnboXKb1F5jg1o10G6DeOVUXJjIEPekg0Ye8yiE1K2zpRY0AVnwtGXPqQ9tGy
 qXGT5Lc/wmA8eLn+rr3jnNH9vsG0f40eHA3oAAAA=
X-Change-ID: 20261218-b4-disp-2d130fbf-3830896f48c5
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Nelson Yu <nelson.yu@mediatek.com>, 
 Soul Huang <Soul.Huang@mediatek.com>, linux-kernel@vger.kernel.org, 
 Shayne Chen <shayne.chen@mediatek.com>, Quan Zhou <quan.zhou@mediatek.com>, 
 linux-mediatek@lists.infradead.org, Leon Yen <leon.yen@mediatek.com>, 
 linux-wireless@vger.kernel.org, Deren Wu <deren.wu@mediatek.com>, 
 linux-arm-kernel@lists.infradead.org, Sean Wang <sean.wang@mediatek.com>, 
 Hao Zhang <hao.zhang@mediatek.com>, Rong Yan <rong.yan@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Johannes Berg <johannes@sipsolutions.net>, 
 Mingyen Hsieh <mingyen.hsieh@mediatek.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797619904; l=4467;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=COKqJI0ZuCmPQ+0DyZo+tcQrT/HF/w7ow+ZFh6LOa8o=;
 b=hmwvBOq6LluB3foUMDSf+kvA5RcYBkz4XLMr8lDgTBRoFEqoQPFb1ZnHRWqOsCyydZu+Sqnmi
 f46/Po70G/pBBPhmeoXIO8KfjXly/q9yRaf4IRIa9qZ1I18QT0DZ62g
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me

The scheduled scan stop ops of mt7921, mt7925 and mt7615 return the
error from their MCU command. After an error, cfg80211 sends no stopped
event and keeps the scheduled scan request, and mac80211 keeps its
pointer to the interface. 37e3308cb2b6 let the op return an error "to
solve races with sched_scan_stop", so that cfg80211 does not send the
event. cfg80211 and mac80211 keep their state until the stop is
reported or a later stop works. mt76 never reports a stop.

On the mt76 tree at 5b05cc15b1f4, the runs in 1/2 show:

  - when the interface is closed, the WARN_ON at
    net/wireless/core.c:1905 (cfg80211_netdev_notifier_call). Seen
    with the device unplugged, with its bus hung, with -EPROTO on the
    command endpoint, and on mt7925u with a stop command that gets no
    answer
  - no new scheduled scan: the next sched_start fails with
    -EINPROGRESS
  - a read of freed memory. The interface is deleted while mac80211
    still points to it. A stop requested on another interface of the
    same wiphy then reads it:
    "BUG: KASAN: use-after-free in ieee80211_request_sched_scan_stop"

Setting up the read needs CAP_NET_ADMIN and a stop that fails while
the device stays bound. After an unplug or a USB reset the wiphy is
gone, and the read cannot follow. By inspection, not run: once the
request and the pointer are stale, other code reads through them too.
ieee80211_scan_rx() reads through the pointer for a received probe
response, and nl80211_prep_sched_scan_msg() reads through the request
for a results event.

  1/2  mt7921 and mt7925: send the stop command and return 0
       whatever it returns; on mt7925, also clear
       MT76_HW_SCHED_SCANNING. Its notes have the before and after
       results
  2/2  the same change for mt7615, whose stop op runs only on the
       MT7663 with its offload firmware. By inspection: I have no
       software model of that device. Built, not run

Other drivers already do this. brcmfmac, wil6210, mwifiex, wlcore and
ath6kl never return an error from their stop command. iwlmvm returns 0
for a device that is off. That return came in with 90ea15c1148b, for
RFKILL; that commit's message describes a warning and the same refusal
of a new scan.

The kernel-doc of sched_scan_stop in include/net/cfg80211.h says that
the op "must stop the scheduled scan" before it returns. With the
series, the op also returns 0 when a device that still works did not
get the command. 1/2's notes say what happens then.

The series changes only mt76. cfg80211 and mac80211 still keep the
request and the pointer after any driver's stop op returns an error.

Tested with software models of the MT7921U and the MT7925U (raw_gadget
on dummy_hcd), under KASAN and lockdep. I built the mt76 directory of
the mt76 tree (github.com/nbd168/wireless, branch mt76) at
5b05cc15b1f4 as modules, with and without the patches, for a 7.4-rc5
kernel made from wireless-next at cf8d283d5db6. cfg80211 and mac80211
are from wireless-next. W=1 and sparse on the mt76 directory print no
warning with or without the patches.

Not tested: a real adapter, PCIe, SDIO, mt7615 and mt7663.

v2:
 - 1/2: mt7925 also clears MT76_HW_SCHED_SCANNING in the stop op.
   mt7925_mcu_sched_scan_enable() changes the bit only after it
   allocates the command. So in v1, a failed allocation in the stop
   left the bit set. mt792x_pm_power_save_work() does not put the
   device to sleep while that bit is set. The review bot pointed this
   out on v1 [1]. 1/2's notes have the runs.
 - 1/2: the list of cases in which the stop command fails moved from
   the commit message to the notes.
 - 2/2: unchanged.
v1: https://lore.kernel.org/all/20261218-b4-disp-4fdc6d7c-v1-0-1cd87a461e15@proton.me/

[1] https://sashiko.dev/#/patchset/20261218-b4-disp-4fdc6d7c-v1-0-1cd87a461e15@proton.me?part=1

---
Bryam Vargas (2):
      wifi: mt76: mt7921, mt7925: do not fail a scheduled scan stop
      wifi: mt76: mt7615: do not fail a scheduled scan stop

 drivers/net/wireless/mediatek/mt76/mt7615/main.c |  8 +++++---
 drivers/net/wireless/mediatek/mt76/mt7921/main.c |  8 +++++---
 drivers/net/wireless/mediatek/mt76/mt7925/main.c | 10 +++++++---
 3 files changed, 17 insertions(+), 9 deletions(-)
---
base-commit: 5b05cc15b1f4ca4dd7f0da47e94cc44f897455a5
change-id: 20261218-b4-disp-2d130fbf-3830896f48c5

Best regards,
--  
Bryam Vargas <hexlabsecurity@proton.me>


