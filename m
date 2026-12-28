Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446470;
	b=rN6kQxdPi2QxMlQi2D8L3dMhiYgAlGJ9KiYIG6kr3Xz4s5xPxOH9WqV+0Hqlgh0VIydF
	 WALt1zZW1QGUgoofIXB5NLLq5nIHKIP77LP5gtOqXZfo1ghDledCvhlyDMhOcpCIDctOe
	 M2/VkOyWtZzaTZg3KOxu/lHCOd/jbRAIZWZyORQAQSvUZwf8RsW5FtrPbmWKczDDaBQFo
	 tG286W93pb1/TAGUIbrTJMe3hutyi12+5apDlkr/Vf04B90FmY8k5RGQeU4fNtIf21HgO
	 FpFKgnAXPvn9M3F0WRNIQ+MAGO5+gpe807EtyA9i82/pOdXJHK94uMJGJ2mE19fXCRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JRmX9poVxItQgZtFt7GkUvTNSzIo/Tcg77jkLGFvUr8=;
	b=y+p+aKE7io6JnSsTCtZcck8U12TdjFs3/Nci/MPolv2Zahz0e1xAA1Puf6DNCv/Im/7f
	 6YznuAdwcFHthLNT+5UfNbX5WUK9VvSs3U0825K/XPNJRtzBzYdm1DIeVFbcKxD+I0E2g
	 5dbC0HM2IF3SActUg2Iclb6kEhHcoWQJ0PtcBUS64VQnO0y2rEUmxZrVn7SFtG4hb3/+x
	 CgBAIVe57NqdBJqsDyavtKAJJmXuv7phdzjWUAy7S4cN68JT1WEA9By27IcnmlyGnodZH
	 q50VdjzVnLRlxt6wv3+xSTTYMll7eTbcIeIbajAv6qMpOEe6RAnGdvRNJgruvb6Jrtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iaG8FHbl;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB37E606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB37E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iaG8FHbl
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2805584c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:27:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798446469; x=1799051269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JRmX9poVxItQgZtFt7GkUvTNSzIo/Tcg77jkLGFvUr8=;
        b=iaG8FHbl5YyjZ0MRkKB4/RCm5N47t9IbfyvLlx9QDvBdxGtnkbrZzaBsmslB7aPFQ7
         zjlQOtdtli1OWxNYN/dtFOF0yb3h4icEux9w9w9z1TTzywlrDj/VFPNmZc3ssvL+uTiL
         BQIpxZNIrChBC1dcAWt9ar9GCzPWkm5EeNod3bkv9N7Nf98OKci0Ic7nUEKWjqQ8/J0L
         hJSrJa92jv+lF17YEM4epGqjYQyiqxBmrLUDxkXZXCXT4WWZcABCqFHBKdLGNGv2UYZN
         16l0XgxIkjvvuDZ9gXLeR6JWlaXudZYmfrxMp0ilxNGz6pLh2LCbnpz6Qm1CwQ4R6Dev
         T6mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798446469; x=1799051269;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JRmX9poVxItQgZtFt7GkUvTNSzIo/Tcg77jkLGFvUr8=;
        b=iVOpFmow85Mx38DY1t16QQWYyYMd0THTMUQCGT1MvAzHbmrERF34upcSCc4s+c8zqb
         X8yuWXtXAvTUK+e1Mz5ML9ugm7eZHEB4zqDc86oCWCyskF8229SsXU1kLXWOw7n9gb4W
         ioXA9MnyC2DLv1JWwQoRCQPcmBjB9KpGyykAKzNWe4ivNKrIUw6aJGg5p4YXtNhc8fh9
         lYIKHgaK2gOl5BOd8AYcD1Gh9ZQNpHfefYtWdAOJogDqjP8xzrthDuItwahRUjaM68Xu
         aQZiypskELvghxLlL++GQen7zI24/w4sM0CZF439qRv2EJYPSKL+wt2+vJ8qO3BaT+sA
         +efw==
X-Forwarded-Encrypted: i=1; AL+hErEQbju5O9iNwACBgeswFEy7NeuPMAU8RTYq2Dn/JD/zfldC04z1feRarHoKwLk48SoHcm02xFn3QqWaxXg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmjUvfjR07FqiHes5t5GSg1VqSfMZhk+NRa5dZuXL8EFBJiE8h
	4S2SO6EVwTnant8d3cETAW7Vcqi8yQTPoGZZGyskqPMFdYTFcFVEdakj
X-Gm-Gg: AZFdTZeTu6DElPdn5DBKYrBCyswIKiEbCQ//1vMacBJzkNlDAXr5671DyKtF736qiHR
	OemV02T7rmzBDizlcKEVOr9J1KCsc5KUsXRymlpHeDmgM+y293upwgojR8GK2n/nV5NEyEkbVd8
	wSaSux2DaAAkSX5DMIZyeXpsVK4O/ykSV7O/J89YqgI//YW1LcWNULOxC80WSHX1EfPzRgZi2uz
	NWTOznQnDXf5w0gF+0B0agwWb7hTquZLW6vitCzEUxCUpwAwMk5FBK7qsbwwXNsawld4x6i0Hfr
	XssAPdtiMxJmJlh1UPsPzPprs8tr2en9rAVaQmvbtFgPX+XrNlh3qTqMpTEhocgxVWa/kwmvks2
	K2xixi1lL5frQwVIaXPou3j5jFazSDGtk0JQsJIhBZvR83/S1jqaDj2AamBG41j3segAN5uY/Zb
	F3RILi42SbOPJPLXFngps4qy+rbOGnlnyKyHT6aU3O7L5uz/s6dRP2q0VJdIGBeukbyQ04jD8dJ
	kUEEMx4KDYGE9zvP2EevdfIf50sSTAdCRM3l81/542n5Ue52jcWjBGAUY5SUFMOxYmQjAJmXH8m
	L+oLZDGH/wWY2SVBtqcCaa7cUt5hn3Xieyi31D+h2Tdk0E0kT4KMJDLfuj6xqe7vxyDZ8fFKwAV
	N+iXJSr6Cv7NyGDmDIa6NgjdY3UZyOA==
X-Received: by 2002:a05:701b:2304:b0:1c4:b62b:d6c4 with SMTP id a92af1059eb24-1c9b8b325f9mr21459717c88.25.1798446468688;
        Mon, 28 Dec 2026 00:27:48 -0800 (PST)
Received: from tofu.. ([2407:8700:0:53ab:15a4:6025:1837:c459])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm78889684c88.12.2026.12.28.00.27.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:27:48 -0800 (PST)
From: Alan Almeida <alan241093@gmail.com>
To: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	=?UTF-8?q?Krzysztof=20Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>,
	Mehmet Fide <mehmet.fide@gmail.com>
Subject: [PATCH rtw-next v2] wifi: rtl8xxxu: keep the group key slot when another key is removed
Date: Mon, 28 Dec 2026 13:57:14 +0530
Message-ID: <20261228082714.5882-1-alan241093@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In AP mode, broadcast and multicast frames are sent with the security CAM
entry in rtlvif->hw_key_idx, which is set when mac80211 installs the
group key. DISABLE_KEY resets it for every key, so removing the pairwise
key of a station that leaves also drops the group key entry. From then on
group addressed frames are sent without a valid entry, and the remaining
stations receive none of them until a new group key is installed.

Only reset hw_key_idx when the key being removed is the one it refers to.

Fixes: b837f78fbffa ("wifi: rtl8xxxu: add hw crypto support for AP mode")
Signed-off-by: Alan Almeida <alan241093@gmail.com>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
---
v2:
 - no code change
 - move the test details and links from the commit message to these notes
 - use lore links, the patchwork link to [2] was wrong
 - drop the Assisted-by tag and disclose the LLM use here instead
 - add Acked-by from Ping-Ke

v1: https://lore.kernel.org/linux-wireless/20261227204019.830523-1-alan241093@gmail.com/

Tested on RTL8188EUS (TL-WN722N v2/v3) with the pending AP mode series [1]
and group key fix [2] applied. A station joins, leaves and joins again,
then the AP sends 40 broadcast frames: 0 of 40 are received before this
change, 40 of 40 after it.

[1] https://lore.kernel.org/linux-wireless/20261215125548.2635981-1-mehmet.fide@gmail.com/
[2] https://lore.kernel.org/linux-wireless/20261220-rtw-next-v2-1-cd1e04506a1b@gmail.com/

LLM disclosure: Claude (claude-opus-5-6) was used to find the bug and to
write the patch, the commit message and the test scripts. I ran the tests
on my own hardware.

 core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index b332d28..9b13fbf 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -7258,7 +7258,8 @@ static int rtl8xxxu_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 		val32 = CAM_CMD_POLLING | CAM_CMD_WRITE |
 			key->hw_key_idx << CAM_CMD_KEY_SHIFT;
 		rtl8xxxu_write32(priv, REG_CAM_CMD, val32);
-		rtlvif->hw_key_idx = 0xff;
+		if (rtlvif->hw_key_idx == key->hw_key_idx)
+			rtlvif->hw_key_idx = 0xff;
 		clear_bit(key->hw_key_idx, priv->cam_map);
 		retval = 0;
 		break;
-- 
2.43.0

