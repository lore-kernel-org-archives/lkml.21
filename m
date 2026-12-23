Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028509;
	b=zOMDQ0y19HkjOsg2IqfCtvN8n4nYSa5aEalvGGJKyMZ5k7EKUMh6oz/C4Ut3QyTUY9PX
	 J25/2oFPgoOJSyV0Tu1U02iozg+rMPrcoZuQ44VT4vM8cfFl5C9UtnxWi1MwCnImlhMh/
	 5P39D5oIbG/Y/hf6i24m40Z2FEKAGZ/rUaF/1C6SVm30pHMoQ0SAw6ZCBTkBi7ZpNTAkj
	 P8kCHxpqUe4XZX0CoV5AMCEGV8JIUlvSd+5aWq3TqJrAXxkxd23rWHgTlHfnVjjkFiUmB
	 4ZNiWjQnvPZCOAYTKXXH6Zxj5gTMert23HPu0+qnrQj59MruPS457dX8jZhwwyPbNlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SHY1UW5KdaFWwma2Kwk8LhNlYc/MdwVemhj3UGaGF7E=;
	b=UXzwVhT5HYpJfyeNHlcrl8T+bChbjyAAorrtC+DwAwYwP5K1lSV8P2PA+4YF9xHbRjZ7
	 ifqOd7s76QEgrTEL1caf/H3F1W30x83JCLNtpidmWyR3wrtWQXYs3jw2NtxJpQfRY9b1e
	 ovgwo/8Qz88FnMnj05naC9kq6sjqw/VmZvIBDjejcldqXghHfAGxai6SZeC7ZbLTOhXkS
	 QyTQrxBAbjWRL6og8SVw8URrefjOZbYzbVnLb5Eg2utdo9tN6xiF1T2Zi5Ma1HchSozp9
	 1PgmXL+1hI9iNxZtRyniwb4atG8GZXRLeuFUQTWT5PKuPJd91l/RM2eXvzSwZMlYFbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oXQbx2io;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B860606B23E
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B860606B23E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oXQbx2io
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so2855351a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028507; x=1798633307; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SHY1UW5KdaFWwma2Kwk8LhNlYc/MdwVemhj3UGaGF7E=;
        b=oXQbx2iot8D1HBcp+ZaR1LORT+JjUSjUOBaSlr8sSLYVgL8Tj74h+wmWxvm6cEKXFo
         hftrzrwFLvhEFN1e6aqJ9fyFqXwz3wW+CvIIaeA5KNvpv24xNIV20UWgzgW6Vsclp6lM
         G2FpbAWN7V/vLxOqSrtuUjMWluPOGzC9grjCuCD2MNBdOJMkU6MrY77+1KdUZAQ3IhvM
         L3d3VwKY3RGnwUN5w6E7LCCfTIKNpgV7BRecccDOUebAWuCp5jHMsCDC6aDsNrM1RMxV
         /G4rFBb09N7xMiF2lseY0ZG0J12Gx55DO3pdR66Tj5B1NhXW3pGI0pYfZu2V06q2ukD9
         IS/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028507; x=1798633307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SHY1UW5KdaFWwma2Kwk8LhNlYc/MdwVemhj3UGaGF7E=;
        b=KnMRAxgckH1agy2dHhj2SZHIeejof0pZlsqFQ9sbdU3m2GABOCzUGa4SvSe2yQfx6B
         /VVrBfBqhVmgBd4POv3Hbgpg8Q8ObCff2DMFTtyFX+tnOfdscyKxEy2YdUGdsjQwYto+
         ZMpMLB1NYM2kK33mxRwy0M4J//gVBzrCx+V83nwVJuSOIWWwTCUl89aDC053Viqh+n4O
         Vs8Rf/5yyg6LE2ENVylQy73YL3GumUNGXZGov9n1opd3EQgRSNTtnvA0hGPn0silRObY
         20JkSvuwNcTr53MZf/9Xi8s//o4tKh2Ymhs5NYKLFjQQ7Gldi/AQZGW7sciUqH0711eW
         4cYw==
X-Forwarded-Encrypted: i=1; AL+hErERhPHCgd/x6ai89AV3HQw0oHiIeZ4eS+/dF9RoxAdh5kiaO39mKRSZ3MwqF11EZKdFPUocxLTxwLbbk88=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6bybmomJ/fT+CNkrMgfnXDEEAEuQm7mvW6jA1wX4plldv/WKn
	YhRJsav+8UGiy7FM8rsSizNz/NA+VDZ0TrnRWZQ0yhAdZdieKtoQvThF5nCPG4dGjA==
X-Gm-Gg: AZFdTZc7MlLitTcZB4YB269QcOZSzQcUajh0fOLQF9nYEBR3NmpAtM3B7n7kxzL7GLq
	QW1nHnw7BMBt+rESKb/aYXB11an2ZYMqbj9dC2wYxq+z22h9jUim2W1cJO7wHdtIrkunaSHt22c
	Sb3YTR1abmMGqAsXH+4SHEFSTbfcsETPm7Yf+n3KXchUIZpN/4CV9jKZkxfK/4ZlsXOd9i+OPCX
	Ptb19N6gVXQcm1QYZSFf6Y7x5uL3zcWHCx7B+TdBcjKtIQjtCG3K0JURWIZk0CiliEKMgVOaUdI
	KGk8FvRbCXfgy6pTIiKH5UMImRAilrksdWkoFHAiEP7WRFdWL4kIYdDEylNiF8LEpajc8IMEfmI
	w9yA0ePMSA3YLoP3Igl6RgMLjGHs52QZ7em2HxMqNIQOSrzSkGWHuSB8Mn8TePa+l1t/wNG75cJ
	j8B6VwSqsja9Uk9Pmq5xUzShh43yrxTCaw0n6SdWh7V3eyl9zPa8uuAvf5BqRjWu3NFDxNdB8VV
	eKk6Ls19ZIB1F6K56/fLPAbhMvrtnSypsYpG2i88mD7tkzg1pWtwKdaHYI8kNgnlIPLUdj+zGY7
	mDgNN9NPjVDRuPIYI1NWzg+sgUeXzdijIj1uogbBO1jHwZ6a/SB3ji2KlPmrZKldfVeiz1ggq+P
	3IvsOrj8aupuwbIvHV91JYRjGAQ6XA2saQ+1w5PdsuyhH1ymYT0HpwhVs3Fshi3Nx/zvFexjt2f
	x9EPxDL70w17KTaKHGtc/QiVM7fRbWjp2AUOYI2heY206vfKZTNPvWid4/VnMOVSFZEESgkqOwy
	toMAEqHTkuic0Q1bu9UIyWae4GQ1YMj49tlSyaNt1PLqTSsH3iDY/j6xAWqcJuM47ggo/ew95VX
	4TTlFbAobZyEz8We79kP0sOUx52oCPw7nO0VlH71XwHMZb83vXVkO9o=
X-Received: by 2002:a05:6402:3511:b0:6d4:6896:c6cf with SMTP id 4fb4d7f45d1cf-6d46896c99fmr1270470a12.18.1798028506719;
        Wed, 23 Dec 2026 04:21:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:45 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 4/6] wifi: ath12k: keep the maximum A-MPDU length of mesh interfaces
Date: Wed, 23 Dec 2026 13:21:36 +0100
Message-ID: <34904990e8140560388f10ec662bd025da08ff1a.1798010039.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010039.git.julius@bairaktaris.de>
References: <cover.1798010039.git.julius@bairaktaris.de>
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

ath12k_mac_filter_he_cap_mesh() clears two capabilities of the third HE
MAC capabilities octet in the fourth octet as well. There 0x10,
Broadcast TWT Support, is the upper bit of the Maximum A-MPDU Length
Exponent Extension. A radio that supports an extension of 3 announces 1
on a mesh interface, and the peers limit their A-MPDUs to a quarter of
the length.

Clear only the capability of the fourth octet. 0x40, MU Cascading in the
third octet, is Flexible TWT Schedule Support in the fourth, which stays
cleared.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index ccc5e2d5e24a1..2a007f47b01d4 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -8885,9 +8885,7 @@ ath12k_mac_filter_he_cap_mesh(struct ieee80211_he_cap_elem *he_cap_elem)
 	    IEEE80211_HE_MAC_CAP2_MU_CASCADING;
 	he_cap_elem->mac_cap_info[2] &= ~m;
 
-	m = IEEE80211_HE_MAC_CAP3_FLEX_TWT_SCHED |
-	    IEEE80211_HE_MAC_CAP2_BCAST_TWT |
-	    IEEE80211_HE_MAC_CAP2_MU_CASCADING;
+	m = IEEE80211_HE_MAC_CAP3_FLEX_TWT_SCHED;
 	he_cap_elem->mac_cap_info[3] &= ~m;
 
 	m = IEEE80211_HE_MAC_CAP4_BSRP_BQRP_A_MPDU_AGG |
-- 
2.53.0

