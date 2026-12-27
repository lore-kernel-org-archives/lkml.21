Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405162;
	b=l1KW0+D+ShAkMJAyGpolKkBE2ThCIdxJ33fb5rZx1VoD/hhyLpb4dT+pZn+yFwfeH1d0
	 44NiyY5UOyBprPwZNNo2F0uyhqUuy+oc61CJtun688EtgzJa15BUPU+B+vcI03LJciDL2
	 fu+akbwweheG3THbqzwHLRNc/GJ6Rf4TLaDh1WkWJBX3nNCybq0/MfznTLweBOaWu7wsI
	 jK6rmGKExDKp6H6/1lQaWa6atCY4rnYI8npZlun33pScT6qpalFUsXuzdHFrDA28Pt3L+
	 amO3YpbieZTH+Mbd84LMnbYEETV9QCQbqnaRcmWod0onr38AhTR7MbyQj0S+UULh9AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ti9x33ZxkccJuPNMn/wst8qgmVNyWST5yBLRll5OmYo=;
	b=0Ii3cd3K2QVOit6x2ZauSb4mQM7sjgtFJuVPq+nFb8j2MoeF2bLylHGBg5hJxLAEo+4a
	 36+kgda7noqLKylpLqKBYj/tmXKmYjeby2CAQNaSkdel1Sri3c6vY+a/rN+mwjPrfWnoI
	 GaFZAdrDjheyOMrVG1tAG5198t/6QVMU6udn9G3WJ5412W+Ba+EkdufNZO2xMz+IjI75q
	 Cd5o5IsYFAysbSNvXPJzUTMfsHTlOfqhqZgOG5eE2exfv146cEnjwEvejhAvlm8xgQCx9
	 aPWwqG7SHQwBjcbmkvndW9sFPa4fvZA/B+JAxO1ImKwoS2Nzy0YnWscUdZJcprHCIKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xl3Ycm8w;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C42606A325
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 20:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3C42606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xl3Ycm8w
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c5c022939aso3206516e87.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:59:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798405160; x=1799009960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ti9x33ZxkccJuPNMn/wst8qgmVNyWST5yBLRll5OmYo=;
        b=xl3Ycm8wUe/i+ZsGLOXIRBzc4lZJkjtWKCT297/AVYDWLvpwOVp6aTYI++QcVGReII
         LB0Tb+3FbOkr+M1olKIgUHeqbK67zVUVOGU4+Ww4ACZaYYmPrzVqdtFGmQmnkY9grrBu
         fbGz6p7UKr9E8gDn20X6mYy0mnmEfw2CbCaCeIL8M/ToDAOvfThj0IX+CXCWPsH6WYiM
         W8MAlfGwLdNB9o4iRstFJ3UBS7eyoGnQbwQgF+z2EU2mhIUzpb6sVHWVcS5jS/LB/Km6
         bQ5sg9g3eUxCQiuP0N+X6XqYGM8mhDNn+z0GatzG1819EGr7pIzZvFxvW+Vy5tnVbMNJ
         4iFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798405160; x=1799009960;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ti9x33ZxkccJuPNMn/wst8qgmVNyWST5yBLRll5OmYo=;
        b=m5Uddgnvrqb/Xkss4/Cu3u1CtytzETsyMJWo8HkGXC8iuKw9cS2E09uVGpuU+F17CX
         7kRQAK8S9pMCAc/C7z3+mcU0Eb+TmF7njB2BBwnNIcmD7VBgOc6OPnkBzt94ytu6GCYp
         6AuEc8tdT6SifhhBdmSJa45cDjnNEo/osOYyMELYmK8mgn6Ga6KfvI0rkgXqxh6LWCU8
         TpTQnoxesq4dbl8LD0IuCIJ9xy/24b0c2qNtz6np/yV86l8doBdgvZI3m+Yxwq6DhCqb
         5Gpc1Qj5Thp2q4DrGSSmxll5dQT0vGkT4GRh0VLcGB5pjhHZhrp10RRrMn/rpiDETuSl
         WQaQ==
X-Forwarded-Encrypted: i=1; AL+hErHzziLBR1sUTtaBgA9+niy7+PlGpa4a941DifL2pp9y/UqXH+z9aDuyf/iBcHqK/NZPd5/x6OotP1i4h4A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQybFSfVyJtcwsGNNfAxpQJL7kVds/fabewfr/Uz4Q1eWBmEwD
	jQ85JFblv/yaWyQGJOf5CPXDXOo598w5cOsSl48UiyoU+sPYimlTofv1
X-Gm-Gg: AZFdTZf6+ULrf5nUGIF4eMWoOd7VeJYnjGGwnGhVs1y+4vcryhK84mAdlSOxnKULIJJ
	3CBad42lmP97Fy0HHv3ucabnO7gtFj0qhD4HpocEyi1uaigXHIaeETMBECInKOcSNxPPJ9MB4fK
	4Ufwi8CrNzjbaPQKxiefBay9yRYvBmzGxAoismBnqjqwSqGVupHcRo3gF4QfmGQUyg2ncwXSxWD
	/8nmzFkEK3mxFzO/IKUh0Xm1LsZm1XOOqh/K5W4CVlkZsArvVNUCUWFvqWJ0YPn2DZKPvNkUG02
	nDkDiGsJaVcvkxdC9rFHoblWaayhZF5wBmsC7X7w8xGTjp252Di+CCYCgAbMdR9yrjqtBrxswpT
	pn968glp+3fi8zRIOmwZ10mOBgTi3xfBOEzDuxmyKONn06bANJ7dRsZXRxkA9ozDtkArkDTOsx6
	+2vUBgiPrC5x0jzXN82eReoZTFWMzR2tL+Y9HrZknx10Xs/0Wsig27mVpYlZfadd4NpY6eJbl+S
	KWbHOjWtp3Hi7qz0rgBIcY6nNIJy8khOkCuKbWWi+Xxf4l/Victn5G+jj4oBrfJ8V7Ds0T295tG
	8tgoQuejmv93s87HMTnh2E4n45eu1HUqZhJ6fKyMYfa6i7YI5fVSoNoHlJQyQnk9Zu7V+K8kfOI
	9gQ12h1BKlf9t
X-Received: by 2002:a05:6512:b85:b0:5c5:dfe4:fe6b with SMTP id 2adb3069b0e04-5c5dfe50056mr1397087e87.1.1798405159690;
        Sun, 27 Dec 2026 12:59:19 -0800 (PST)
Received: from NB-PW0860Z8.ptsecurity.ru ([185.169.100.78])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d8c3764fsm1963856e87.20.2026.12.27.12.59.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:59:19 -0800 (PST)
From: Igor Akhmetshin <i.t.akhmetshin@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rtw-next] wifi: rtlwifi: rtl8192ee: read the frequency offset as a signed value
Date: Sun, 27 Dec 2026 23:59:16 +0300
Message-ID: <20261227205916.6023-1-i.t.akhmetshin@gmail.com>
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
signed byte, but path_cfotail[] is declared as u8 and is widened to an int
without a cast to s8. A small negative offset therefore turns into a large
positive one: -3 (about -7 kHz) is read as 253 (about +617 kHz).

rtl92ee_dm_dynamic_atc_switch() trusts this value in station mode and moves
the crystal trim to its maximum, away from the frequency of the AP.

Cast the value to s8.

Found by reading the code. Tested on a router with an RTL8192EE
(big-endian MIPS, Linux 6.18) as a station, together with other rtlwifi
fixes: the connection is stable.

Fixes: b1a3bfc97cd9 ("rtlwifi: rtl8192ee: Move driver from staging to the regular tree")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Igor Akhmetshin <i.t.akhmetshin@gmail.com>
---
 drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
index 658591b..9652da6 100644
--- a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
+++ b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
@@ -191,7 +191,7 @@ static void _rtl92ee_query_rxphystatus(struct ieee80211_hw *hw,
 		if (bpacket_match_bssid) {
 			for (i = RF90_PATH_A; i <= RF90_PATH_B; i++)
 				rtl_priv(hw)->dm.cfo_tail[i] =
-					(int)p_phystrpt->path_cfotail[i];
+					(s8)p_phystrpt->path_cfotail[i];
 
 			if (rtl_priv(hw)->dm.packet_count == 0xffffffff)
 				rtl_priv(hw)->dm.packet_count = 0;
