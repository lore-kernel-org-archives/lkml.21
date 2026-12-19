Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.138.187.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682658;
	b=EfKXMcERCxNJYsOHKTQ2fWJmTOqLIyXuKwBrAvkxm1wInDPwNsNdJ2k/RjFttWXHjng5
	 BEjKugzD2R5WCMQl90S5c+G7MZ+AL+ABaDP2IjOZAs00uHPyXf2ql8tz7CrIre/9SM3a6
	 xlLoQtkSb7uQmfcdig3dtLFeudpfF13rls//KUw5nWk+2qyv9Yk7xQ13ANs9z376lSp+y
	 TtaeeN/IMwOpM/4ze3d8YRHDiis/+VgkmW2CrkcqEdKlcumU8SgUfNnpHF61//pEREWuo
	 XGdB9wmvk1W+HeKtc37z69CxhaHMhNzrgCbd1EanCpn1jhz/iguLz6EtYUxx6zBMW3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682658;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=bgAMEUzGtvL0qoOEiCyzYXo1ZyEuGx9l0QMsjrwwT5s=;
	b=YND9B+BfhzXAEIxbUuhGqUMgHhPu5fy2RafHbMDMlk5nAjCtOey3nMsdWJ4f38H9xvct
	 m6h9kHoQoYzM6uU1hwA8VhQqJAZmHsfLokqXVpBjoG/eK13nNEL5wto2VOLAggy3VfnfT
	 QQU6zMf8uWLx4TgAZERWonwVAE1ZG2+rlzWADJyMpqk35IP4exDZ+Ox4r2U28OibQknsL
	 ubMFldi4EufcBTUUT5usxl1FQQeDT7e5XSB2/5M6ok8gZyE5NtXjCQhfpIwBKaFdMI3D/
	 YaLbg46s8c9Soe6SBENvy35ighKKL1f+lxWbZU+TFGbZwgG+5KqvsQkihqULLGFws9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=168.138.187.110
Received: from sgoci-sdnproxy-2.icoremail.net (sgoci-sdnproxy-2.icoremail.net [168.138.187.110])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A36B0606A32F;
	Sat, 19 Dec 2026 12:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A36B0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=bgAMEUzGtv
	L0qoOEiCyzYXo1ZyEuGx9l0QMsjrwwT5s=; b=ddprC4FUz9E5UPNawtQmjpIa3v
	Dq9OJ0m+sIyvF0WEpM5ubLkXnys6eSaVh2b/FsEfUi+aRA9Qk6aIX9tiavqzmN0M
	cEevDNhBYe/DHIl6J2EkkkghkCgLM1aJBTUCRP6i57xZ1nrL1VxJjxPPLP0OlohP
	Hyt64PBTbIgU7URAE=
Received: from stu.xidian.edu.cn (unknown [113.200.174.75])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkC2X@zOdSZrSpsFAA--.20879S2;
	Sat, 19 Dec 2026 20:17:18 +0800 (CST)
From: Xincheng Wang <26031212453@stu.xidian.edu.cn>
To: Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org
Cc: Lachlan Hodges <lachlan.hodges@morsemicro.com>,
	Jeff Johnson <jjohnson@kernel.org>,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>
Subject: [PATCH] wifi: wil6210: avoid cfg80211_chandef_create() for 60 GHz
Date: Sat, 19 Dec 2026 20:17:18 +0800
Message-Id: <20261219121718.307644-1-26031212453@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:BbQMCkC2X@zOdSZrSpsFAA--.20879S2
X-Coremail-Antispam: 1UD129KBjvJXoW7KrWkCF48ZrW3ZrykuFyxGrg_yoW8CFWDpr
	W8AFWqk3WUtwn8Ja15G397GFW5Ja1DG3s3Cr1vy34F93WDCw1Syr15W3W5Cr45JFZFya40
	qFsYyr45JasY9F7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9vb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r
	18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6ryUMxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JV
	W8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU0IeH3UUUUU==
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAQUMBWslR4FJoQADsu

Commit 92d77e06e73c ("wifi: cfg80211: restrict cfg80211_chandef_create()
to only HT-based bands") added a WARN_ON() in cfg80211_chandef_create()
for NL80211_BAND_60GHZ and NL80211_BAND_S1GHZ channels to catch remaining
non-HT-band callers.

wil_cfg80211_init() still calls cfg80211_chandef_create() with a 60 GHz
channel to initialize wil->monitor_chandef, triggering a WARN_ON() in
net/wireless/chan.c on every probe.

Initialize wil->monitor_chandef directly with NL80211_CHAN_WIDTH_20_NOHT
and ch->center_freq, matching the mac80211 default chandef helper in
commit a6d4291eae04 ("wifi: mac80211: don't use cfg80211_chandef_create()
for default chandef").

Found while testing with syzkaller in QEMU. Compile-tested on x86-64
with W=1 (no physical hardware).

Fixes: 92d77e06e73c ("wifi: cfg80211: restrict cfg80211_chandef_create() to only HT-based bands")
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
---
 drivers/net/wireless/ath/wil6210/cfg80211.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/wil6210/cfg80211.c b/drivers/net/wireless/ath/wil6210/cfg80211.c
index 9ac33d827..76c9fb000 100644
--- a/drivers/net/wireless/ath/wil6210/cfg80211.c
+++ b/drivers/net/wireless/ath/wil6210/cfg80211.c
@@ -2812,7 +2812,11 @@ struct wil6210_priv *wil_cfg80211_init(struct device *dev)
 
 	/* default monitor channel */
 	ch = wiphy->bands[NL80211_BAND_60GHZ]->channels;
-	cfg80211_chandef_create(&wil->monitor_chandef, ch, NL80211_CHAN_NO_HT);
+	wil->monitor_chandef = (struct cfg80211_chan_def) {
+		.chan = ch,
+		.width = NL80211_CHAN_WIDTH_20_NOHT,
+		.center_freq1 = ch->center_freq,
+	};
 
 	return wil;
 }
-- 
2.34.1

