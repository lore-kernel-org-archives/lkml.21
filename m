Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598280;
	b=buM/uEeKAbRds2LflQD3v3ggJJydXwONN6AGouVWxAnIm9uA5pn8cFUmQfHiZ8wRqBU9
	 bldqUvi0QLzsuseu4ud1mc+ss3BUQskQQuhsqp/YlTHmWNB84XxL5w5myKxJPJ1NXuK4V
	 3hjpz+D/rTiy1ZJxiBH+zqoRqocXWGX88VJnf+y46aHAdtTiBLZl9b2GHIbv0qBfa3+89
	 CUNlpQ2tABa9XaiaLva2OzDGjeDwecp49RnylW5LGeHZt4eqWtdkFYYtt0Zu3mNFv+BlS
	 3mRe08JEJz8XDV+d30/FT6qNoJkAuOVSXeFJ+yxCl//fSBJlwzwMgzLDVxblE+E2J/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Njt0NDBgplh3bt23G6LdvxD4iHMFx96j1BQ/j0jGY2g=;
	b=u9ujaJMmjn7A3WTWlY9Wxewd5pGQUZnwj+FFIpfNOKWpid5WNuTS8f0HuAeZ1meKd3BU
	 Ox3Xb7tLz7cOAYfc4u0e0p6KYaV1zMwRstKO3PJWA6Xqi7RUKgITNUm1qR0Uu1LhJOSsl
	 RoOfmHPRf75h5mhlfFkVE4QV+w0RSLk2gzQF3TUalnmHGljfXMruU6GSl8uamLlyUAmas
	 CGzcPZhWvL4BDucGfbde8BiGluxkMvUh8ChCRlc5Qn45brj2MRRvNttab0CD67YEAlO7L
	 3v67lOajiTJ6ZyjpE+nLIaR0AWW8iDYCtiGiNS8kYwfAvCvCK9+0+Q7HzZu2VRy/szg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pFsTODCX;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B352606A688
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:04:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B352606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pFsTODCX
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5545be03dcso123196766b.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:04:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598278; x=1797203078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Njt0NDBgplh3bt23G6LdvxD4iHMFx96j1BQ/j0jGY2g=;
        b=pFsTODCXrjky9eJThvO9iGUnVe4NekuX+j9l1xbAyPbxt2UdgHWGb+Bg4OAl08pRyF
         KoWa1uLOtx04NF4QUo8Y4iw5wPf01Z5yOJxyr+ii9MlZ24IagALnItb/5kKsBlay6dS8
         OjFmszasBZU/xgqUlfeyLe+to4IDioWMZKG1pft9anR1rHJY6ugcIgFWm3z8vKKoM6an
         Kr7JFk38wmUPVYttKG11kIuOP7nWeqr5PJ+AlJk4Xich8Q7w1xdvQLVccn4DmC9OtrIK
         qXBo8CYY4IpCHSfDXgVdq5HKJfjscffChPV59e3b3jSq4yZPVu72akljitZrgLiFsuxW
         0YHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598278; x=1797203078;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Njt0NDBgplh3bt23G6LdvxD4iHMFx96j1BQ/j0jGY2g=;
        b=NDlsRDjRgEJsG94UYEgTgv1eX07/Ww1bRJs8Sdu0of4v1vgONNcgC825FepjULW3qD
         nRFTO3twL5go4/n50DIhZu+cMGHFzXLwGBWM7DD9gTcDPs6HXIlPjENMZPnu/Ngp5VSN
         9B7J28liAli920runhaDTOAdKwi3+Xivpi5cMiioc+MIciQS4d9yS61QcEaMTDP44gmH
         0qY4txVD03YWCScntnV41BaJZRmQXX7U7ulDbOie8PWycgKXY2Din33psDx8XGGIk837
         ERhmMz8EpREX0v1dTk6hQBkT182iwDR2lWzujO0vcutE9tUoCnzlMHU50jfpB1PzkKAo
         AWnQ==
X-Forwarded-Encrypted: i=1; AL+hErGDMczSxqjj0FdSgbGteF6J4H4yKFFXalMRE/+1c149hZuKBICJkcdzP4cq3JaRkJ/8KUNFz8u5hs+IvU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7prDcD9Dq+ZprPARhsRwplPxm24FKorJkRsfLJeaWulsH8K2h
	ROtIOb4kZ7aDzyTLB+NIi5u67g9xFMrd0is1dhcZSZVKk8F8MKQjxh32ze0+FbxX7Q==
X-Gm-Gg: AZFdTZebQ9LHFpPbEL2rjUyssWNCAQONrbUUqJcpfD2v+irqhoKosz0Yxh7MPW8/rBA
	TDeH1/FoebQzQ80SCfOm7cnBynlC0nNUDVGl0QWpemMnTU8FLYFuvYPDaVxRp6iPJCOBgFZ/i4Z
	OPdJLFYoeoyit6f73nf4fryvrnsTm50Tp3qzwjD928dpJrfEToMJYy4OdPqM37oXLmPbwexSNf0
	ZTsblRMMhp+EuWsTPh87LXfp1TinLa0l/sUQKSXbP01SPq2neeaO0YnpQTMUjVUGhUtvmAiwqdc
	s/KyG41Cqn3cLVKOb/1J9NZGCOy8Ok8Vwmy0WDBQt4fDDzfNGU6sqJ0nFjvX7WxdpN3LDId/WKn
	ELonrQp4kbL/mQ404CCjjvNLUOlZ8b7qaHuqeFO/ZHu7ZhUHgWrx5nfky/UUEOLHdAD8MKuabrq
	58xuHWEJapAg2X7cHQiHLV0uwVGA2w7M9FqIsQxS+02rWTuPDdZTEt0ys/IKNuMNpxz77HIAnlK
	tf2vf1cbalN13W4n8RZ9R5zIdx/XCpQqGvFmO/1zHHT1Y1R4enC8K72FyY1kvF2yFvQ7yVsfkwU
	1GKC+2JDabr5g6Q4/Ke59W2btuSqRkGRivetJb8HYBKzVlpmN81DN/o9RR3TSEv7fzD4iwyu++T
	1o3YJhHVB+uj7ZRC3ffqxLHDFmVgpXcW6b2F0DDKF6EP4YGHfq+FwZ4vlfxkNv4f9sp8+mPGxPo
	VHSQtI80KHPJLOpAkAp7sNTFAQ2NmAJKrBPRBMmt/6CCxOxDbOQsxJFT0VhVZJKwtGIlcr5jwYi
	mjk9PbjdY1BFBT2Bat17H5EPLEZ2Ffx/Lk0MvqrQtNNAMojIxHd9KhXygOlkZgpoqlX0UvtTcHT
	5+eueOZlnA4dULUJkb1JPGmG9cSBXGjxiOI+/4eGnX0=
X-Received: by 2002:a17:906:c110:b0:c55:61d3:383 with SMTP id a640c23a62f3a-c5561d30531mr44570366b.33.1796598277852;
        Sun, 06 Dec 2026 15:04:37 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:36 -0800 (PST)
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
	Wen Gong <quic_wgong@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>
Subject: [PATCH ath-next 00/13] wifi: ath11k/ath12k: reset and teardown fixes
Date: Mon,  7 Dec 2026 00:04:23 +0100
Message-ID: <20261206230436.620621-1-julius@bairaktaris.de>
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
WCN6750, and the matching reset fixes for ath12k, found by an LLM
review (Claude) of the code. They were written with the firmware crash
recovery fixes [1] and are sent apart because of that series' size;
5/13 and 6/13 change ath11k_core_reset() next to the lines that 15/15
of its v5 changes.

1/13: the IRQs requested before a failure in the PCI IRQ setup are not
freed. 2/13: WCN6750 leaves its wake CE interrupt enabled across a
firmware recovery, which then enables it a second time. 3/13, 4/13: the
RX replenish timer survives the CE cleanup in the PCI stop and in a
firmware recovery, and the restart work survives the PCI removal and
shutdown.

5/13, 6/13: ath11k_core_reset() waits for every radio to reach
ath11k_mac_op_start() before it power cycles the device, but each
mac80211 restart holds the RTNL there, so with two radios the first
one gives up after 10 s and reconfigures a firmware that was not reset
yet; and a reset with a radio that is not started never ends.

7/13: ath11k fails station state changes down the list when the
firmware does not answer, and mac80211 warns on each.

8/13: when the firmware crashes again while mac80211 restarts a radio
for an earlier crash that the QMI SERVER_EXIT handler recovers (AHB
devices such as IPQ8074), ath11k does not tell mac80211, which goes on
against the dead firmware, warns, and on a failing start or interface
add shuts the interfaces down; if the firmware is back before that
restart ends, the radio is marked wedged and never restarted. 8/13
requests another restart at once. That mac80211 then ends the running
one without warnings or failure handling is the mac80211 patch "wifi:
mac80211: let a restart supersede a running reconfig", sent to
linux-wireless with this series.

9/13, 11/13: a reset ends by decrementing reset_count before it
clears is_reset, so a reset that starts in between has its is_reset
cleared and runs as if none were in progress. Both drivers now clear
it first and order the stores before the decrement.

10/13: PCI devices recover from a crash with ath11k_core_reset(). When
the firmware crashes again while mac80211 restarts a radio for that
reset, the new reset waits for the one in progress, whose restart goes
on against the crashed firmware, reports the radio recovered and ends
that reset; the new reset then skips itself and the firmware stays
crashed. With 10/13, a crash reported after the firmware of the
previous reset is back starts a new reset in place of that one, and a
restart during which the firmware crashed no longer ends the reset.
12/13 does the same for ath12k. ath12k asks mac80211 for a restart
only once the firmware is back, and its reset waits for a running
restart on the wiphy lock before it halts the radios. In both drivers,
a crash that makes the restart's ->start() or an interface add fail
still has mac80211 shut the interfaces down, as before; 10/13 and
12/13 cover a crash after that point.

13/13: as 6/13 for ath11k, an ath12k reset with a hw that is down
never ends; every later crash then counts as a failed recovery, and
after five of them no reset runs until the driver is reloaded.

I used Claude (Anthropic) to help write these patches.

[1] https://lore.kernel.org/r/20261121230731.1206043-1-julius@bairaktaris.de

Julius Bairaktaris (13):
  wifi: ath11k: free the IRQs requested before a failure in PCI IRQ
    setup
  wifi: ath11k: disable the wake CE interrupt for a firmware recovery
  wifi: ath11k: stop the RX replenish retry timer in the CE cleanup
  wifi: ath11k: cancel the restart work on PCI removal and shutdown
  wifi: ath11k: power cycle on a reset once the first radio waits
  wifi: ath11k: end a reset when the radios it restarted are back
  wifi: ath11k: do not fail a station state change down the list
  wifi: ath11k: restart a radio whose firmware crashes during its
    restart
  wifi: ath11k: clear is_reset before a reset ends
  wifi: ath11k: do not skip the reset for a crash during a restart
  wifi: ath12k: clear is_reset before a reset ends
  wifi: ath12k: do not skip the reset for a crash during a restart
  wifi: ath12k: end a reset when the radios it restarted are back

 drivers/net/wireless/ath/ath11k/ahb.c  |   1 -
 drivers/net/wireless/ath/ath11k/ce.c   |   1 +
 drivers/net/wireless/ath/ath11k/core.c | 158 ++++++++++++++++++++++---
 drivers/net/wireless/ath/ath11k/core.h |  13 +-
 drivers/net/wireless/ath/ath11k/mac.c  | 146 +++++++++++++++++++----
 drivers/net/wireless/ath/ath11k/mhi.c  |   5 +-
 drivers/net/wireless/ath/ath11k/pci.c  |   8 ++
 drivers/net/wireless/ath/ath11k/pcic.c |  47 ++++++--
 drivers/net/wireless/ath/ath11k/qmi.c  |   4 +
 drivers/net/wireless/ath/ath12k/core.c |  91 +++++++++++---
 drivers/net/wireless/ath/ath12k/core.h |   5 +
 drivers/net/wireless/ath/ath12k/mac.c  |  23 ++--
 12 files changed, 425 insertions(+), 77 deletions(-)


base-commit: 68963d5cbe90d8d8a1d96b298ac86774267fa89c
-- 
2.53.0

