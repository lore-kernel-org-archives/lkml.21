Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798404053;
	b=LM3zzHChWxJrPmLuxrEVC10wZ6RN8JcKHitf1CPJXGvYtpcTU2PgzlY8l/Lv1JJJNeZ4
	 L551fqg0WKjtoZvGWMzOT0fYD/UGOwmm3o8WEksmzoKDlG4ti//KV6pCn+qTDfMEjvHqZ
	 F41man3/w8lxTI7idTNuI/JVOIiJqDuPAzMGDG7bGwbPBySie1nfTUmwAl4ixOtHHWw44
	 MCyafnhfwHI48MXpsCnsHSDuh9/46QCVBUsxeLMLmdnXsQbO1Bj2AIurjrLnm/RYpbmx0
	 vT2iRTv4xFAilLUhKNjTDxYF91qhKulE/l1dfSf25n32MbEDhsyeEKEwCXknwiw9aXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798404053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fcdWjwxOqky8iWNyrBq2wdHRDiLfDZPg2wpG5C+jUU8=;
	b=iqyRbSzbJBUO01zKYRsNr5AqUzIB2l3OhwlKTwuBeMyE3odn2k6Y1PTn7dCRDCV8/nBr
	 vlau302hF7HFtW250ehMr+Smt+FXGYhAV1sCX5xpFaAQza8IdgWiwgsFO/dEYkug70rCh
	 WOJ78HxC7d4Jxfokkyk/YgAdYY8BYi6vQYRozSML/+RRzS8+2qrEGPikOCS0VOrK+W0k+
	 AB4MRTnH53pnrfVjqZ1zwI/75nYoVyqK/+t/ppXHQjtmOEMHESkanEDuRwDxKzwIv9dcR
	 KIrRGhP+OBK8FioB9YDn89J1wDqji7F3KvIf89VDlcIt8SAZ/CPmiljmecF9PA6ctCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=njgDExRg;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8815F606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 20:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8815F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=njgDExRg
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38adaf3b69aso4992376eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798404052; x=1799008852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fcdWjwxOqky8iWNyrBq2wdHRDiLfDZPg2wpG5C+jUU8=;
        b=njgDExRg/GZS6AL5xjTu2eWPUlVPeX1pF1odsIaoUUCvS11omqi7WpivBxm2lPljX/
         Iy6nzio5hUEROZUtB+zirkIHwqQhETX8ED96uVqrT6L6Rz2AaA9/XqkveLtZg29oW89O
         VXePSKsAHMZ504ynCHlJbJ++AXbX88+yOf435gok+57UkhriHvtpPWRBIsl5h+PAbgHq
         LDZwRrOlpcMttzNbxJOigHh8NKl8DpR8w/Z5sTihMoQyNPseCbthNy8ro+G+Cif9Us2a
         U3r+zgsnu6LyKtUqv5HK/R+lq+xrRyUPVlom51RLuNcSDXZ57Rc6ny4W0W8iUZHsCR+u
         g6kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798404053; x=1799008853;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fcdWjwxOqky8iWNyrBq2wdHRDiLfDZPg2wpG5C+jUU8=;
        b=1eGIbGN+ZgfXTfoexSBDx3Owj0N5i884LTLBwxEdUPSqNJ9MzdSBijhm/Dbd6pK9bN
         PHLib3menrhvzb/okJM1decQrKHXZ4tjnfChAwBb538Ag/mypjPMHWJB8FUaLSPRlI8A
         h5C4g+IC3/YNBVOLdEXcGuSnvfbZTOe4mTOfBNS9uJcdm/s8WRltDI6BsVhj+ayvQ8G3
         nIXUrVHTs6wzvLdpsJjbWKJoqWw9m+0mjh7i6Kah+4IFAwe0Dew/xqNqRWZRoA0SFUgO
         LBQ0hioofmn2yJKdmhyF15oI2CqdnbSEmT8ye0cS0Yc+O5cudUBcrx+2mLH8RRaoAT1t
         u20A==
X-Forwarded-Encrypted: i=1; AL+hErGhqpz3+3OjkRP99dAjnEEAMZEzOX3U55lwYh3DP+9CF/iRrgZ08vpQavE4+LkhCl2uT8tGkJEcSGOyb3w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWOTPO/GEWAFXTpumE1tcYj7utJ1RvliUBqY1fNLJp9bfiOh3x
	N8nFrbPtOK+7YobZtaSRHsSeuGBFnicEGkTI9e2reiOLdpnAEAIkYSHy
X-Gm-Gg: AZFdTZcuBwDLxcLzm2JSho7r9PCbSDCWtPXt93FdXHcfAuSyu8SSixKFxtqvfJLmy7k
	XIMxeH/WQCAckETQiO72xWg0pAxfcSXczrR74as+cbggnuOWczrYHEA9PaFbRlkcpFNc0Zmbf3I
	1uyLlFWphiJZ6NIJp16tEzE/MffNkatnhN0OJ3M5aYhK1UB1eqapg1JNDKPG95oijDklyTVpjvi
	SEzfwEHkuIq/35o9LrakYb7QfTgCwP4Fpii5hm3RKTVhR0cfQwRHZyvIEvHzAi6ipouA7MwSBea
	1lx1fKyOXhVKVgoDpZtfXxBc9ePZDePtXqpyRRVGnLcQlJj3ggRvYFRZSfnOqolAIPOAmI5dqL5
	fme2GnuEJqzH/hZbk8LQJguBd69WRazvYlEEhOQNgA6qq+ve7F34ohYi8KNqoK94rAutH0yfh6p
	WOBUNgts21K0D1UTjn5M49dtNGXOuYzc60bOvw2ZACEN45Hmmk4xDK8I7AO1aHTTDBtrtqIof1Z
	fFrQz0qVV1RnvY6cT7UmfrG+xWg56UKtDwIx4C9gmcseh88Y3cgyfPS05oXlfD/i6JBN8YLmO09
	xqZyqC+7q2sxQCMwiNVmR5+hppdktRwlfbcjodQc3szKO9+9mGfH0WZVZQh0bW6aLicLS9VQjqz
	D5r1bHn0nz/Ly0pFDiMtFtl23dYe+5Q==
X-Received: by 2002:a05:7300:7312:b0:385:fa10:ee3d with SMTP id 5a478bee46e88-38b182e1c5fmr24593372eec.19.1798404052468;
        Sun, 27 Dec 2026 12:40:52 -0800 (PST)
Received: from tofu.. ([2407:8700:0:53ab:228a:43c4:3cad:b7aa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm29107720eec.13.2026.12.27.12.40.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:40:52 -0800 (PST)
From: Alan Almeida <alan241093@gmail.com>
To: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	=?UTF-8?q?Krzysztof=20Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>,
	Mehmet Fide <mehmet.fide@gmail.com>
Subject: [PATCH rtw-next] wifi: rtl8xxxu: keep the group key slot when another key is removed
Date: Mon, 28 Dec 2026 02:10:19 +0530
Message-ID: <20261227204019.830523-1-alan241093@gmail.com>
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

Tested on RTL8188EUS (TL-WN722N v2/v3) with the pending AP mode series
[1] and group key fix [2] applied. A station joins, leaves and joins
again, then the AP sends 40 broadcast frames: 0 of 40 are received before
this change, 40 of 40 after it.

[1] https://patchwork.kernel.org/project/linux-wireless/list/?series=1244196
[2] https://patchwork.kernel.org/project/linux-wireless/patch/15113361/

Fixes: b837f78fbffa ("wifi: rtl8xxxu: add hw crypto support for AP mode")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Alan Almeida <alan241093@gmail.com>
---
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

