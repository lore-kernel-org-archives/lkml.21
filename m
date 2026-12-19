Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682917;
	b=W3tnfm2UkMNXoGQvFmDVh5Me7jAFd5dWhSDGJKDjm3X8ve8YqJa4jqYv32e3pgMcDBCm
	 3MvtqpKhWjRyK8ssP/Je5FGgg8WkcgAkP+SH3GX+e/+vYjjfGubL6XtjD7VV0NE83QsUP
	 bRGegvRaAE0PLsMHioFOl3TTK4Ri2ySAJWG8lzmAAIbUE/MVpFO0n13xmW1VyCvv4jKnv
	 ygDK8dq5/yFELmrIZ9dUl6TkTqIYZ3JzgxWcPEkZXXTPZalCKWj+GtMlPGE+VVBduy2vu
	 ucKzEYTS1q5bDKSV7QL6d7Yj2zlWJsQtW+boe57oTEPxvAHRKWOxTGzMGbJbqYKyZFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=rORllWoOT9uuBMLenQqhXtz7K5TlYV1mpQMcOnkayEs=;
	b=FiaB0/QXHshyeP1BZqW7wcvq33fg6xSIm9RO0W1DODakWgWGUcQOpvJSY2pnfpHew0Q3
	 rAEhTkOZN1iCf9NvrJhBAkHJITbr5oeyIme8UaD+uhhbIyTBQo77zuK/KQE2qY8odQs4W
	 DI2HYsjdFi2gD9zUwbTFVeBoed9ik5vQJL+V4gVq/EDsEFb3AcMjL5mTFwoVcbFXy183t
	 YI3rcCfRgFuDiEwH184fKv/iZw/fncs1f4PvukpX6lmKH3XQxabyKqP7haNQyyYxY1Dn2
	 nB6/LFssfPRqu3ZuEtAE7NF9vm5H3pGinxuKdD8igdfEUP41h/OTIpoU/F8usKFLUOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNsEdp8y;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ADFA606A333
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ADFA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNsEdp8y
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so19907175e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682914; x=1798287714; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rORllWoOT9uuBMLenQqhXtz7K5TlYV1mpQMcOnkayEs=;
        b=SNsEdp8yX8Zr1qcef2aWXWYK7h/WU4Da99mip77stn/Qz3uuC3NEsb1PgsAam3KHFL
         vaRU0us2iRJchEUOGhiM6DL12r8pKkxBHMLVig5RvLxXbxkMhrkxQK+11mXJXDZBbTuq
         Q8WFtALBoBu2qAvUdyLIDT8ZKObh53iHQGfxXzmBw9Td/exwDrks0J7hUO1rzglhCLQV
         3l7ySDCujX8P0wZLaAT0yv5kNUbJD5k6id7zS82snNOxmJWevdfEGW3OJNtGwmAbisM+
         v2RGShmTnL/cs28B8DnKNfh90cvEnRtK7Q3dysyJDKrg6GUva5z1qnY2kxSaOD9LhUTB
         oZ2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682914; x=1798287714;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rORllWoOT9uuBMLenQqhXtz7K5TlYV1mpQMcOnkayEs=;
        b=sZhr+dadiffIRrvxmWewcwVyNhSOjNkjDCfbaNIAL0U53uevA2mJFvlYQatEEUduzl
         I/2KUyIYq77j8hnG3g0mpPLRlFHSvZsMZlSJS+gAJ09zCYHCgJsFHvBhlAOdNpsnByTb
         Xby8giwMiWuQVjLQOwtMcpaUbMp5Sk6gOD1zYOW+beLLZU+Qms94tAeL+sWTSlant+no
         FCrFjHhLutZJonDlbNdvtaIebrcxqZqJvfq9vtI/2rMg302Cg9KRcao37AtEW7wwSk/p
         G3romMpn2up2ArzUS0IgrYDEB5o5RbtWGd6QYAjwS6tIkWhnL6ewPKJXvtFLPlSKIrDQ
         YSjA==
X-Forwarded-Encrypted: i=1; AL+hErEu395bSCg9HlyvoZ8ru5CJf2yLIuyqudk2BTP6I6SzvtWyGp9ZnM4NcrY0q0l6m6c8b5owgydLNdgkeHY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5lwnBQECqbBd17lAjtyDrbh3mahMdsPVqxT4C+CBj0lA6L2gJ
	U8V6PTwxwqIujhDFEpsSSdz/qHzPsQfSLs48JZRDGd0+fEl/EX2hPNw=
X-Gm-Gg: AZFdTZccEVHmhSxg6i8oLdibfaXwy69ccFPb17XqwoRB9qJzFAUqn8kq2mYCO8MMZzz
	JTSCqbOZ9lAp4RG09itzCZdn8lck/GvdkJaW+70DfP7PXtSEN5OoBpX8H9godFDwLx+hFZyVz5e
	EcSTk4TVSbKexT3RVYGvCAB2hiDDon4OfTUva6aRo0KHIy9oMldfGilKERFbCKJ7Q77sSiQvtwx
	RruNtpBDQrtVkJ4PsZX6PfuiXBjdzzdDJ+l/F0E4ojC4He6NJj9ImsZazMsviWh02WrgoxrJKE/
	YzB57AbYOv/la9Gh6/QXwssRRWkfHC0Lw7OeA62hJycsMrXeluC7J6wlGZqfbwMG+iSiKkZkuu8
	nh5S/m6n/aeuIJ+I42MuUQhQ8V7plit9jW+UUa9+bbCgbZQ+oox6pppQsVRX5FtoyxNPAfgBTyD
	vXO6KfQ7gBrlL/stGdtr/acfKm3ECVY3ejUdTsn4Zfo9IfLvgEZDzrQeKExg4rSqfeIpFoTF+8h
	hWiaC5XSQnRKvJ5lt4gR0/0Pb1OvP14axN6P56RM3lyF7+qAvq6Gx2spFFOWvQkoQl77vV9pO2t
	Sdh9ElT5YksGkNKSUlmyhFv+SfVwXAE68lR/gPTaApS8wzbJZooflkPIGuvmKFJd1stXO6/dhw4
	fKJnasSVudw+0I1XilM1Y7Zv6MM7KfjqFN9jxVFmntAzb1e/TnUT31sq/8Z9HOzveCg==
X-Received: by 2002:a05:600c:c173:b0:4bc:2553:87af with SMTP id 5b1f17b1804b1-4bdb257a0e0mr21992515e9.33.1797682914292;
        Sat, 19 Dec 2026 04:21:54 -0800 (PST)
Received: from nn ([2001:1ab8:1003:0:5454:f357:ba89:4e22])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm12213235e9.3.2026.12.19.04.21.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:21:53 -0800 (PST)
Sender: N B <gen.benner@gmail.com>
From: =?UTF-8?q?Nerijus=20Bend=C5=BEi=C5=ABnas?= <nerijus.bendziunas@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	"John W . Linville" <linville@tuxdriver.com>,
	Simon Wunderlich <sw@simonwunderlich.de>,
	Oleksij Rempel <linux@rempel-privat.de>,
	Kalle Valo <kvalo@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Miko=C5=82aj=20Pisula?= <mikolaj@pisu.la>,
	stable@vger.kernel.org
Subject: [PATCH ath-next 0/7] wifi: ath9k_htc: fix a timer use-after-free and cut WMI round trips
Date: Sat, 19 Dec 2026 14:21:38 +0200
Message-ID: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One fix, two debugfs counters and four patches that remove register
round trips from a channel change on the USB devices. This is the
follow-up named in the cover of the previous series. The three groups
do not depend on each other.

Patch 1 is a fix and stands alone. A fatal work that waits for
priv->mutex while ath9k_htc_stop() runs arms the tx cleanup timer again
after stop has deleted it, and the device is later freed with the timer
pending. It is a second way to the report fixed by commit 176a947f3d98
("wifi: ath9k_htc: fix use-after-free of tx cleanup timer after failed
start") and is still there with that commit applied. The fatal work can
also be queued after stop has returned, so the timer is shut down at
teardown instead of reordering stop.

Patches 2 and 3 add counters: WMI commands issued and timed out, and
frames dropped for their length.

Patches 4 to 7 cut WMI round trips on a channel change. 5 needs 4. 7 is
limited to AR9271, where the skipped reading cannot change the reported
noise; on the AR7010 devices it can, so they keep it.

Testing, all on AR9271; ath9k (PCI) is build-tested only. The
measurements ran on the series backported to 7.3, the debug objects
test on this base.

  1: with the fatal work queued inside stop by a test-only debugfs
     flag, the timer keeps firing on the stopped interface. On a
     kernel with CONFIG_DEBUG_OBJECTS_TIMERS, unbinding the device
     then gives the report quoted in the patch; with the patch, or
     without the flag, there is no report.
  2: the numbers below are read from this counter.
  3: with wrong-length frames injected by a test-only flag the counter
     rose by the injected count (same patch on an earlier base).
  4-7, patches 1-3 against all seven, two alternated runs each:
     110 monitor retunes: 187 -> 182 WMI commands per retune, time
     unchanged. 10 passive scans: 1473 -> 1119 WMI commands per scan
     (-24 %), 2.16 -> 2.05 s per scan.
     171,243 WMI commands across the four runs, none timed out.
  All seven: 20 interface up/down cycles per run and 10 minutes of
     continuous spectral scanning, 199,680 samples, no kernel message.

The patches were written with the help of an LLM coding assistant
(Claude).

Nerijus Bendžiūnas (7):
  wifi: ath9k_htc: shut the tx cleanup timer down before the device is
    freed
  wifi: ath9k_htc: count WMI commands and timeouts in debugfs
  wifi: ath9k_htc: count length-discarded frames in the RX stats
  wifi: ath9k: name the register multi-read limit
  wifi: ath9k: check all tx queues with two multi-reads
  wifi: ath9k: batch the read-modify-writes of a channel change
  wifi: ath9k: skip the old channel's noise floor on AR9271 fast changes

 drivers/net/wireless/ath/ath9k/ar5008_phy.c   |  2 +
 drivers/net/wireless/ath/ath9k/calib.c        |  2 +
 drivers/net/wireless/ath/ath9k/eeprom.c       |  6 +--
 drivers/net/wireless/ath/ath9k/htc.h          |  2 +
 .../net/wireless/ath/ath9k/htc_drv_debug.c    | 25 +++++++++++
 drivers/net/wireless/ath/ath9k/htc_drv_init.c |  7 +++-
 drivers/net/wireless/ath/ath9k/htc_drv_txrx.c |  5 ++-
 drivers/net/wireless/ath/ath9k/hw.c           | 41 +++++++++++++++----
 drivers/net/wireless/ath/ath9k/hw.h           |  2 +
 drivers/net/wireless/ath/ath9k/wmi.c          |  2 +
 drivers/net/wireless/ath/ath9k/wmi.h          |  2 +
 11 files changed, 82 insertions(+), 14 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.56.1

