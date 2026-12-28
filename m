Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458923;
	b=Op8nmlwUaoPZmfeoXcaZcuhPw2YWZ4xGmMOjq6i2OMG6aCJ0J4LfXekFb2TthyNoXRnz
	 ywx1Gvu3wjjVCE2wW9MvCQFBEoO0RVnz5xcP9YsyIEimr/yvbq3M8CgSFHy1z9H3Pnymv
	 1y2TmFHZtCATopfUUt0lIg7rzToAeNcSHxZe2kQif+2uyXOEfzPQNdexbBb4fGVNecHDn
	 W+iio3IZcjjKdshGUnsFAw1C0LQpy04XeC1IvIPTOeAQdf71+Y5j1BUGHGD+be2+zWSCa
	 PepE/juSWFZVDCgeX7vum5xWmuAbna9SiGhXMZ58WyGrGHHDHjdprGxRXGzTgV/dPGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wp78yqxosyTG2fkMmkqTZHUcIxWKB0HwCrZjt3QwgVs=;
	b=r1bf3aeAXZnBpGksiudP3uyxQnXelGnC+FGMQD0WKHuchOiasQ0Y5AP0Gt3UygRbil0l
	 /Q9oBbPy6azVQVvzbltm6qpNYT0GyYGojg1LB/tV4iUq3KyUNeSPUtIHUJqc6uVYfzOUv
	 MnFjaGB+voWwow067o0lPjNXQjPAccRcQz34WJKhFSZFf4nw4NAxei9AH6I224xoSkMHc
	 9msFTm/L7MJw5wZjXtkMlTFwDVgJHZEbe/0meiTacQmWPh7KarjUHmaXtW+Mms542QCmX
	 z6wf3QzdwwMNjrO84SX0TRFmaJ9L5HVscfQXLbugp0zeZcjhIj4mXf6sC9/OMwOMYZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wz3uD19o;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C849606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 11:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C849606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wz3uD19o
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so36173235e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 03:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798458921; x=1799063721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wp78yqxosyTG2fkMmkqTZHUcIxWKB0HwCrZjt3QwgVs=;
        b=Wz3uD19o9FHxr4pLhbg7qQ3OJ69vcB/1+qQrI0Vt41t5oMvDB5RsqcWsxUJbxyk9o9
         D3pKOwJbWsoLL4gu/LeyuuXoyjIoTJgcmGddCqpcT6h53sLTdzQkdqMLCPHuI4du6Dux
         x/n3zcxlOhI4famOkC36GrGRlQt4UNfnFrJYj6d/6Vnd80B4rSWrUnMuNvtdGCkeUiK+
         kuVqgk8OT4GUamF8MB0/ecDk1ice+0ndqjZzwLRga8u4jvbS671F0Xtd0H3KZwEiGl3Q
         wN4gG+MygnAtE1gyyQ/ZEdGuubCQzhUN2NQ7zmV/9iwnJX6aBDDY7/JhnQpRP8AdhlT0
         3U5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798458921; x=1799063721;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wp78yqxosyTG2fkMmkqTZHUcIxWKB0HwCrZjt3QwgVs=;
        b=jaQdQ9ETG90FJUx0ihenpL2LvXM2nCDvlj2u9NOFdcqOTYBUyFyVW1vsVABKPBuFs2
         2Sa4prHwBYpYSDukJFhNhSm6Bxhh+cPjj/2KzGcG3V99CsdCB3VltDBz72Q/TOXvPHW+
         B3JAgDb57BQbd3rtGUF7unODJ/O89Sfijm/PZ0CidAYGP71/jwRX2wW7LrXGJ2ZTWiK6
         gId5TKVgMXV77Yro+uU6geYeIjd2eOVTK6YLp4fxk/MR9Ncpc/5tCXft8d+Q5aR6oKkL
         XtED6xJjMlOuDwjrYrTUx9YPN6FsXecjIyKrNQawgAkXY2bDR06duWLW5BGwsn+VDRgV
         DMCA==
X-Forwarded-Encrypted: i=1; AL+hErHgO6t1YeTXC/BVUtYUGL/zDg5Nq4ua1beZzQG3ZLaW+oRNCYhAhbEOya/E2BqWaml3P5k2Omf7As2Dc8I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtgFdgyOL+0j012Pfe/c5e1Zu04dLV36ixSp1mTsQwZ0gQKYjo
	9LhYsxTp0BAyChJxje+MCSqzIbeemmqcEuHMeg3Tue8Q0e53kP5SGbQ+
X-Gm-Gg: AZFdTZdZKEvAZxk9LMGUDH870Su8zV7KyWM0cJuv5jY1euspLL/JYyzE7ubTs3+QHdK
	n3Vcoip5yV7tSnSNBsVBWxwFyAhZBGJWCCFIHAD3gOQ1rXwXIv8fdEVBeMpvAy6Q5jfq76YnI+p
	WN5279wfjLko52JPS3RAXXvV0s7vhDhRL10oBV7VPKQEqOFJelr1j8zVQotdR8SmhVwWS5+n/Ef
	AB9cTlRIo1qtC/jkP3dtd50rs0kE10OBhcm5Ec9YvyrpaeMOlBe/sCNYrlMBzn0tu5593jkVbkw
	T/9/ZMz/UJiz2g2ESQxYjjUvzWEm6hqfMKD4fFX4e7PntVwYHPc7Lr1vplfp5EoR4JgfyrR9wPl
	dc6F63rPlTuuhbogOZoWvNtg/0JqeSPM1pXfVgkzatgULv10VKOGjgPWfbQvyIvepHe+k/PyyQt
	Jk78iY/t877l1C6j0J+VzrbwX0WTwUq9UXhxuQ9JvVOwVaI+OKeH5MMOruEol86fvqDhLehkqR8
	ElvEeF7GZVMNORQq5aehSBQkg7MR9dOr5AVdXu3scyZDf61MazGbImMpLH5OpjX1FhXYCCXjl56
	8WkZHMiCgOMeawfeYT+zBaGTiYGoKTNsDjC3ALizYCqokp7yHnT9r4zEoHLPng1GjPLy/Uthy7z
	m1TB5wTImP5Y9
X-Received: by 2002:a05:600c:3e0e:b0:4bd:d23e:5aa3 with SMTP id 5b1f17b1804b1-4bdd23e5ed3mr298962505e9.15.1798458921310;
        Mon, 28 Dec 2026 03:55:21 -0800 (PST)
Received: from localhost ([185.169.100.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm490808365e9.1.2026.12.28.03.55.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:55:20 -0800 (PST)
From: Igor Akhmetshin <i.t.akhmetshin@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 rtw-next] wifi: rtlwifi: rtl8192ee: read the frequency offset as a signed value
Date: Mon, 28 Dec 2026 14:55:17 +0300
Message-ID: <20261228115517.667-1-i.t.akhmetshin@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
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

The PHY status reports the carrier frequency offset of each path as a
signed byte, but path_cfotail[] is declared as u8. A small negative offset
therefore turns into a large positive one: -3 (about -7 kHz) is read as 253
(about +617 kHz).

rtl92ee_dm_dynamic_atc_switch() trusts this value in station mode and moves
the crystal trim to its maximum, away from the frequency of the AP.

Declare path_cfotail[] as s8, as rtl8723be does. Change rtl8188ee too to
keep the drivers consistent; it does not read the field.

Found by reading the code.

Fixes: b1a3bfc97cd9 ("rtlwifi: rtl8192ee: Move driver from staging to the regular tree")
Signed-off-by: Igor Akhmetshin <i.t.akhmetshin@gmail.com>
---
v2:
 - change the type of path_cfotail[] to s8 instead of a cast, in rtl8188ee
   too (Ping-Ke)
 - drop the Assisted-by tag (Ping-Ke)

v1 gives the same value and was tested on a router with an RTL8192EE
(big-endian MIPS, Linux 6.18) as a station, together with other rtlwifi
fixes: the connection is stable. v2 is only compile-tested.

v1: https://lore.kernel.org/linux-wireless/20261227205916.6023-1-i.t.akhmetshin@gmail.com/

 drivers/net/wireless/realtek/rtlwifi/rtl8188ee/trx.h | 2 +-
 drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.h | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8188ee/trx.h b/drivers/net/wireless/realtek/rtlwifi/rtl8188ee/trx.h
index aae654b..0517bf5 100644
--- a/drivers/net/wireless/realtek/rtlwifi/rtl8188ee/trx.h
+++ b/drivers/net/wireless/realtek/rtlwifi/rtl8188ee/trx.h
@@ -568,7 +568,7 @@ struct phy_status_rpt {
 	u8	cck_rpt_b_ofdm_cfosho_b;
 	u8	rsvd_1;/* ch_corr_msb; */
 	u8	noise_power_db_msb;
-	u8	path_cfotail[2];
+	s8	path_cfotail[2];
 	u8	pcts_mask[2];
 	u8	stream_rxevm[2];
 	u8	path_rxsnr[2];
diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.h b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.h
index 4c6cf4f..2f070a7 100644
--- a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.h
+++ b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.h
@@ -504,7 +504,7 @@ struct phy_status_rpt {
 	u8 cck_rpt_b_ofdm_cfosho_b;
 	u8 rsvd_1;
 	u8 noise_power_db_msb;
-	u8 path_cfotail[2];
+	s8 path_cfotail[2];
 	u8 pcts_mask[2];
 	u8 stream_rxevm[2];
 	u8 path_rxsnr[2];
