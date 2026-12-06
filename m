Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796599302;
	b=YZIMcL3rgCj9vaVIn9AkAyUQjgKcK2qv0XRnGRKXcWTf25DfTojwihelx0jDqz6wJu6a
	 eCSHHLKcZDfcjqSUncw0Xj3Eca9lf4biw83fEfw1GApRIRkGQs1d5WMRtdZtrvVG3F41d
	 +T42xu7OShvS0Hnkczv/nm6Au8hyPipY+KoZ8I+Y9NJBrgc4VojHVUaW4f2+/0xvE8len
	 cZiLDON6JEqLVs7ng2lU7nUlmMepeM1onwPrmL7Ixy4jVnGN92UTE13MGf9iZYAVFcOWn
	 uFOhjgzFrLodUkP0y05DI3wlA/y7YUDKgAqXdANyddQmbNYzNTwg/kAHSCMqVL2Njfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599302;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=0XjSmLblMhYTTUjrywh81Baauu9VeLRSy/e9jzstk4Y=;
	b=W4tVacivTGxTu34nMi+LCtScv8jX2tu1Boay1N7KjusUzBqJjlTQ7EqiKBvWHJnNZCZk
	 5xVIFX+EXnrX7OYXfMlEKxHAcIzB+Tt8H4stwJVyp4bwdH9ZMZrDJEJ+NQsw1Uf/l1j9P
	 VuPFkI+KnL0DVJGx8o1MX/0rn9CvQqtEz1l7Bh++jcEiW3Rqq2H8+8uupep2bhn4G06b6
	 AaPI5zhtlMNpVsWJrdL2s1h0uDMZH/eZhuERRbUNB2o/DOAfIezxTc+1vxdpZ4PAhZRgb
	 Ce/Y9RVjDvzatPRPCwE0oXJdNugOt0yRD9We8Ho6sdc90q14UVbhit+PGzZj3WICDew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7PulM+m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B27606A31F;
	Sun,  6 Dec 2026 23:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7PulM+m
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796599302;
	b=wZm8JJUxi2fLVIgbBx+ac5AyNp7e5Tw2qRj8dzo+w2F4wKnR7clVRB7zUXP7+WWD08DE
	 uB/s3LcVLCkH+6ntZuTXq9HEuFEnZaqppQJ/MOefO8b+99ayQMiOt9J4sIQtElsiu2KH+
	 Zv0vR1WiyMYHeOWyDQt3eU3ZffxlsEeBPFwAJ9f5h3TQYaQwv7b46PgAsJhZyVGLu9dc8
	 t8lxcZqC25LctiO+bTot0tZbopnargFENdWDjwF61kBt1H70H8Pt4BHh7J8N3HYdNFE8P
	 o7ezg1/Y6h0FVxgFev9lPlz32WpliOzn2s+geyquBpg8blmsaX4n/OxCxMVfQu2Aftg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796599302;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0XjSmLblMhYTTUjrywh81Baauu9VeLRSy/e9jzstk4Y=;
	b=KqyYc30sBZg+30aPD1g6ypjduRRylr2I5JsSE7yJDFNNbRBNmpWCIzsYDJLjNduAE0Wd
	 TJvS8HosSt994BnwOhQbrv7eyvxuL/3hJZ5eZATgeOdDwQPxXgyPy/4Cv4sqzuDodYGtF
	 VnPWbx45Jc6w2zSXaqYbIimbjTrfGBXOIScgnJYXdLSQY7pM7ow7Y9xTTbb3beUSkScXY
	 X8rLdrMs7/9VobQK78QqMzFTtO6j2cpSaf8JYPAbN0FriHQU5dHQap3otADWm45j/2h7h
	 9QKozls3HcJFvJFPpEE3JayliOQ+HWrOIsBZdyRiCc4lZLD+j0MTHt+cu48O1z1rA0w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6493A1F0093B;
	Sun,  6 Dec 2026 23:21:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796599301;
	bh=0XjSmLblMhYTTUjrywh81Baauu9VeLRSy/e9jzstk4Y=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=j7PulM+mNKo5XEh+fTYN1FANtRi19ePlePEcn4eh+Uev7XQkyTGCx951D9HK7YHxB
	 iHJpY3dfyPdjHZhSsBYTeNJ+cRsHlrWs7QqEp4jIzzUv+POagrMpVGp77tHIN0yK1Z
	 EEb/0ALoIIbhZ6sEPCC2BRHFtKegy8nxQV01NvNZsWOr163Dp4bFON8EuLYeWRaWMI
	 pux/wte34mwjx0t1Wt7FI4qz3yfULekyZlOj3lk41E5rnFyaflXiIFTy6ybasyGd6O
	 7Ei8CGGjcY+SgIZnFBV5n9qh/aQ5YFgxA+AlQAdCs5Nb4B80r0J7l1Hc0RaOo5E7ji
	 PcWkcAVA3Xoxg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D4F7E509CE;
	Sun,  6 Dec 2026 23:21:40 +0000 (UTC)
From: Patrick Fischer via B4 Relay <devnull+admin.tsv-stahl-riesa.de@kernel.org>
Subject: [PATCH RFC wireless-next v2 0/2] wifi: wl18xx: Stop querying the
 firmware statistics
Date: Mon, 07 Dec 2026 00:21:36 +0100
Message-Id: <20261207-upstream-wl18xx-fw-stats-v2-0-17e0362fc7af@tsv-stahl-riesa.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WPTQ6CQAyFr2K6toaBAOLKxMQDuDUshpkiYxDId
 PgxhLvLoFu7e+17/doZmKwhhtNuBkuDYdM2qwj3O1CVbB6ERq8awiBMxFrYd+wsyReOtThOE5Y
 jspOOUaWBzhKpdakyWOOdpdJM2+o73K4X3xuNpZqYsaHJQf51cV88STlP8Z7KsGvte7toEFv6B
 4/+wweBAapCl3GQRpk4xmfHg59VNfr/5EET5MuyfACOVVDj8QAAAA==
X-Change-ID: 20261111-upstream-wl18xx-fw-stats-c70d96addfc9
To: Johannes Berg <johannes@sipsolutions.net>, 
 linux-wireless@vger.kernel.org
Cc: Svyatoslav Ryhel <clamor95@gmail.com>, linux-kernel@vger.kernel.org, 
 Patrick Fischer <admin@tsv-stahl-riesa.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796599300; l=4837;
 i=admin@tsv-stahl-riesa.de; s=20261020; h=from:subject:message-id;
 bh=zIFg2P53BcO4ZE7FWeXyG5QEbIEtf2IESsrTMkuSVwE=;
 b=naSsydrX/qslfPsCdHoxyuxAJYMuvVRyxwOkjoSFBpo2TROP38ZiHF07SUeXut0BEhdRgpJXl
 3rt56dMYoA7CdQ2pZ5lNK15MauPLSqZg3up9B3RaWdYFR8Q98dWq4G7
X-Developer-Key: i=admin@tsv-stahl-riesa.de; a=ed25519;
 pk=D+v6EloYcEY9PIUHFyTM5sqcGIU/fIXzLUdkR8vjAtk=
X-Endpoint-Received: by B4 Relay for admin@tsv-stahl-riesa.de/20261020 with
 auth_id=1251
X-Original-From: Patrick Fischer <admin@tsv-stahl-riesa.de>
Reply-To: admin@tsv-stahl-riesa.de

On a WL1801 (Tegra Note 7, firmware 8.9.0.0.83) the answer to
ACX_STATISTICS overwrites both event mailboxes. struct
wl18xx_acx_statistics is 1100 bytes, the command mailbox 740 bytes,
and the two 180-byte event mailboxes sit right behind it
(0xb007f8, +740, +920 on this chip). An event that is waiting in a
mailbox while the statistics are read is then handled with statistics
counters as its vector and data. I ran into it as a NULL pointer
dereference in wlcore_event_rssi_trigger() with a P2P device; the fix
for that crash went out separately on 13 November [1].

What I measured, with a test kernel that logs the mailbox addresses and
can change the requested length at run time:

- idle, chip memory read through debugfs "mem" before and after one
  query: the pipeline counters (bytes 952-1000 of the statistics) show
  up in event mailbox B after every query, also when only 740 bytes are
  requested. The firmware ignores the requested length.
- 600 s iperf3 upload with the statistics read once a second: 50 bogus
  RSSI trigger events with 1100 bytes, 24 with 740 bytes, all from
  mailbox B and all with statistics content. Without the statistics
  reads: none.

So the only fix I see on the host side is not to send ACX_STATISTICS
on wl18xx at all, which is what this series does. Patch 1 lets wlcore
run without firmware statistics, patch 2 drops them from wl18xx.

Why RFC, and what I would like to know:

- It removes the wl18xx fw_stats debugfs files. If someone knows a
  firmware setting or version where the command mailbox is big enough,
  or another way to get the statistics, I would rather do that.
- I kept the statistics structures in wl18xx/acx.h as documentation of
  the firmware interface. I can drop them as well.
- Should patch 2 go to stable? It fixes corrupted events, but only for
  people who read the debugfs statistics.
- Is this approach acceptable at all, given that the TI drivers have no
  maintainer? If it is, I would send it as a normal series next.

v1 was tested on the same Tegra Note 7 with v7.3 plus these two patches
(the touched files are the same in v7.3 and wireless-next):
wl18xx/fw_stats, clear_fw_stats and fw_stats_raw are gone, the other
debugfs files are still there; unloading and reloading wl18xx works and
the station reassociates. The same 600 s iperf3 upload, with the
monitoring script still trying to read the statistics once a second, ran
at 46.7 Mbit/s with no RSSI trigger event, no oops, no recovery and 0
failed frames. Build-tested with W=1 for arm (gcc, clang) and arm64
(clang).

v2 was tested again on the same tablet with v7.3 plus these two
patches: fw_stats_raw is absent, after a 60 s iperf3 upload retry_count
read 10, after taking wlan0 and the P2P device down (wlcore logged
"mac80211 stop") both retry counters read 0, and after bringing wlan0
up again the station reassociated. No oops.

[1] https://lore.kernel.org/r/20261113-upstream-wlcore-p2p-rssi-v1-1-754bd625daca@tsv-stahl-riesa.de

Tool use (see Documentation/process/generated-content.rst): these
patches, the changelogs and this letter were prepared with an LLM
coding assistant (Claude Code). It worked out the mailbox layout from
the driver source and my logs, wrote the test tooling, the changes and
the texts from my measurements and instructions. I reviewed the
changes; the tests ran on my device.

---
Changes in v2:
- Patch 1: keep clearing the retry_count and excessive_retries
  counters in wl1271_debugfs_reset() when there are no firmware
  statistics; only the memset() of the buffer depends on it now, as in
  wl1251_debugfs_reset(). Without this the counters were no longer
  cleared on stop for wl18xx. Found by the Sashiko review of v1.
- Patch 1: say in the commit message which part of the NULL buffer
  handling had to change.
- Both patches: say what the coding assistant did, in addition to the
  "Tool use" paragraph above.
- Johannes moved to To.
- Rebased onto wireless-next, no conflicts.
- Link to v1: https://patch.msgid.link/20261113-upstream-wl18xx-fw-stats-v1-0-cbdf50739185@tsv-stahl-riesa.de

---
Patrick Fischer (2):
      wifi: wlcore: Allow lower drivers without firmware statistics
      wifi: wl18xx: Stop querying the firmware statistics

 drivers/net/wireless/ti/wl18xx/acx.c     |  24 ---
 drivers/net/wireless/ti/wl18xx/acx.h     |   5 -
 drivers/net/wireless/ti/wl18xx/debugfs.c | 333 +------------------------------
 drivers/net/wireless/ti/wl18xx/main.c    |   1 -
 drivers/net/wireless/ti/wlcore/debugfs.c |  24 ++-
 5 files changed, 16 insertions(+), 371 deletions(-)
---
base-commit: 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23
change-id: 20261111-upstream-wl18xx-fw-stats-c70d96addfc9

Best regards,
--  
Patrick Fischer <admin@tsv-stahl-riesa.de>


