Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167260;
	b=kqTgpKez3AOs2PD9ubjUstRMY9DhWAOoafFLyavzoukUNMo6xo7okp+I/4fii31KVl2u
	 HeVAyVSZJHDikeN1nHS8jU8PLonpM8e8onunGL4f5+xZj0wEpRhlP0EMFeNXMoo60meRb
	 +xSKCgRpQguUW54YFH94T9D+i4ciHI/rWAGqbdisuDvODq2L/oHKlbVf7iEYTODOHJGXr
	 6kWNTbCSBjh/I4C9/GDp/8BUo8eN7m7bOCrbY3SHT5prIMScwgi2Mh7Hlwjgyor/q/EKF
	 4jzbJgtI9SvImW0wnHYDVUFgFu3UX3P0owf9NrdzqwaNgW7MF3rRyNLNAn082GhIepg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GuMzufO5g6eMHLb4++nu92uHVG0yO3d0jVUAxoSSss0=;
	b=3CJ/G2E/RmG2jqSOBo4OYIOFCZSiZ/KcgJvB5BJW3OFkOfBlli2es8dG5UBQM5j2ilUr
	 6dXpCExwGv3dk3hG+jYPdw9oWqfupjWO3PXWu0JTL/CvH/XDlt1Lg1uPWP7MqOD7T7Rqw
	 68emtuEZ/6hh0EI1Xgwew8Zyue6facKgBiNleQLYOd2EaItRk2OJgUYmoVN6u6Bqafs5D
	 J7s13fVXk4JHJ1kTV2Bng9rJc99Rutis1ror4y6kxV+6Gx2Stuto6ULiAq0IiETCGqKGr
	 tO2dQq0tJDpIJC7VCTelfrVQlWRG0PnUWhXfUhrEWlal84rXPF3Nr0nqfpbk/7371jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4zXNN74;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A96A606A32E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A96A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4zXNN74
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so63056125e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796167259; x=1796772059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GuMzufO5g6eMHLb4++nu92uHVG0yO3d0jVUAxoSSss0=;
        b=P4zXNN74NbN2xH5JXyRtKihSkckg+aFLcPZd1XoDlHN9zKN/PjwiPERL/uHXWzj8GT
         P5ik9vM8xlR7uuNkhp9UloUAJLZ+D4QQmo+Pz43YqrDDPR4F8CvvEo6jwxGalo+WG/Ju
         6Rs20D5jPj7RmLjPGGAnkjUTOmGEJ6sa7SLTz0fzL1pQG6aa+dB40NPnJpvNCL2siv52
         /++qViW6LSvElTV7hjllWxKQcypM5EnzMIZZaxiSy4V4toT4JrJmBEKrTTWYhXTdYr6v
         tGOcq0rhs76/DaZBR/8y6pmHAegYm1I00dw4+PSLjxdFWgm+MSIS1TljlMJcE7KpUUMf
         dqVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796167259; x=1796772059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GuMzufO5g6eMHLb4++nu92uHVG0yO3d0jVUAxoSSss0=;
        b=2AoOQvJ8R5+xPxQxHTUjwYMZwCXZWICfi/jPeCLdhgyEVzOUjHPEiAdejwMbD9ZaNI
         STQ9ksZeFPy6C60mJ89VEAdo1oBHp0UfTR/EfBMK6MLBA4kyGDdKxfSTFu5sYRP7SX2X
         z2RsnnGbmUPWFNd8soRXEud+TxJ7tjzp58n89cG2imGfaXqtMfkZYFAZ9HIUvgpTegtn
         yL+RrT5lwDHHGsRGr/i2lFEYq2qKLk1fG5PCGM3obWfby4Ptn/HuS8e5Z4UgWCIjiGEx
         d5q/HzMDsRmyIN53pU13Ah9nH/Y606M7xjKgN4NS2upNc69UV0YOIkfyaGB9llr6sAAI
         cPCA==
X-Forwarded-Encrypted: i=1; AL+hErFTkph33ZNd1iWrQRNtfhlIW1qi+Ixi/U1Esvmt5LkyVp0DXfD3XuJ6HJo9Z3XW8NRaTJ8TXGisw3gtU48=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FL3JKHWsxaiJXzVAbELgxa0W7lqYUJhzpwODK5WW3Ulv/nATP
	ICMkKyQUiUhcLaMNieubTmUHwyxahDSLS4AMzHglC5BthikvPD30aneR
X-Gm-Gg: AZFdTZcfhM7l/EP3ki85nC3uk1qXdM6qxMkmBFOxUF61pwarVFBhWweLLHNg7rXUwt3
	IcURB7Rdlh0WBgjdEv1KTwfB2/Yt+wD/ovTVsQ7DDr20oLdQ//udAwaD6QhiyhiUyWrUV/CHbEv
	8tE2OtIkzvhHZp00c0v0ilIuVYlHsGP/HIVAPcya0nBXksH1Z3lUt+wF97TabG0ClXdgTB8lEQv
	WvotC+gXtQuX2QAnmVpLhR31tRiHp9ilF2RX6sSPY/B9VMDJRqJpBNET9VAwnFVaL+tbL1iWPag
	HAZd5QRUpMyeFJJ6eEIbogUXtHns/4ApUIpdILLd82hOV+h9w7Xyn9tN2TIvaQ7+ppieiD7L/Ln
	P8e28fHNzFwiKPfuA9uu+sj5JkboWTtOi7poRm9RPpt1Jmzrjz+kSenHa/FeOWR7feQR6RF+k5F
	GgI3wKQUu04ahGdGUJcGUBA6S+ar7ISQJdZv9R+F3fMquNZ5elnMZiBAqICCwNYqIL+CgZ29WfH
	ea0G1VlyDXdpXgIU/DrjY0koDjTmBJzSRXISz1n+RtSgezflxzy9E114Mg/ZdD7pUlXrgZge9wk
	t13KKkCG7scj6p0PCwR0aV3QaK5AGIXmrE8O+ZxkyXm2D5O8wzg4ExUyHHlHTPE6nva75IZC/67
	FaCDx/kSnZoAY92aC54RPSA==
X-Received: by 2002:a05:600c:a05:b0:4bb:5e6b:49e with SMTP id 5b1f17b1804b1-4bb88807c0fmr771921725e9.6.1796167258482;
        Tue, 01 Dec 2026 15:20:58 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1171897045e9.10.2026.12.01.15.20.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 15:20:58 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Jeff Johnson <jjohnson@kernel.org>
Cc: wcn36xx@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-next v2 1/3] wifi: wcn36xx: set RX decryption flags only on encrypted data frames
Date: Wed,  2 Dec 2026 02:20:52 +0300
Message-ID: <20261201232054.412368-2-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201232054.412368-1-vlwwwwww@gmail.com>
References: <20261201232054.412368-1-vlwwwwww@gmail.com>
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

wcn36xx_rx_skb() unconditionally sets RX_FLAG_IV_STRIPPED,
RX_FLAG_MMIC_STRIPPED, and RX_FLAG_DECRYPTED on every received frame,
regardless of whether hardware decryption actually took place.

This causes two issues:
- Management frames (which WCNSS firmware delivers untouched with
  bd->dpu_ne == 1 when rmf == 0) are falsely marked as decrypted,
  preventing mac80211 from performing software decryption/MIC
  verification on robust management frames and bypassing
  ieee80211_drop_unencrypted_mgmt().
- Unencrypted data frames such as 4-way handshake EAPOL frames
  (fc 0x0288), where WCN3620 hardware leaves bd->dpu_ne == 0, are
  falsely reported as decrypted and bypass ieee80211_drop_unencrypted().

Only set the hardware decryption flags when bd->dpu_ne is clear, the
frame is not a management frame, and IEEE80211_FCTL_PROTECTED is set in
the 802.11 header (verified on WCN3620 that hardware preserves the
Protected bit on both CCMP and TKIP hardware-decrypted data frames).

Fixes: 8e84c2582169 ("wcn36xx: mac80211 driver for Qualcomm WCN3660/WCN3680 hardware")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/net/wireless/ath/wcn36xx/txrx.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/wcn36xx/txrx.c b/drivers/net/wireless/ath/wcn36xx/txrx.c
index 882699879..a554c59de 100644
--- a/drivers/net/wireless/ath/wcn36xx/txrx.c
+++ b/drivers/net/wireless/ath/wcn36xx/txrx.c
@@ -355,9 +355,11 @@ int wcn36xx_rx_skb(struct wcn36xx *wcn, struct sk_buff *skb)
 	status.antenna = 1;
 	status.flag = 0;
 	status.rx_flags = 0;
-	status.flag |= RX_FLAG_IV_STRIPPED |
-		       RX_FLAG_MMIC_STRIPPED |
-		       RX_FLAG_DECRYPTED;
+	if (!bd->dpu_ne && !ieee80211_is_mgmt(hdr->frame_control) &&
+	    ieee80211_has_protected(hdr->frame_control))
+		status.flag |= RX_FLAG_IV_STRIPPED |
+			       RX_FLAG_MMIC_STRIPPED |
+			       RX_FLAG_DECRYPTED;
 
 	wcn36xx_dbg(WCN36XX_DBG_RX, "status.flags=%x\n", status.flag);
 
-- 
2.43.0

