Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977741;
	b=hCHHflKESDjfwoJtMG+/c94hL+KltmtCy1qYMrOggPQOvFSpulsdtvRdoE+HXk7irsEP
	 GcEROIhDyE3RKtDC/HzMTs3dBiYmZeCcB9wjA/WvBywudADjbS0PycrrAnsKltN3Dz2OU
	 xGDSEn8IQi46rEYgqOZty+LgYZSH+E4b/cDPN4WHeyNnkPuMfllz4wNvMoCxsgOW7IG5q
	 e947NY66v0vuQTD6q4hOIBJuazD9WAM/gjWgvDlJguD+hrA811UMugczOxCLyheZVQWNM
	 tSNtE6C6m0XuwN6VUFGjHFYVJqMyVTPUYAwcxr9wXdpdcA4q4R5/R9OrB+I+svRnSjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6d69JRHFqgxgfccCzXaoT1Wd1En0H96yB9/yFuVi6EI=;
	b=zAD3TlWqcldmMFxX41loXpo4GFlieS39NNZz95BelvFC0eQCSlfRQNv5vMk583FRCCYp
	 y6Wu2F5LWP1d++PS32z+QAe5umd/IAVkVfhGYqHWERjKKB6ZQ8A0VJBsNSp3bc0VmgL7V
	 156rFqxwsogcFcMh9o1rHV8RhIH1Oq1nAg2S8iGIyFwB4Lm3+FnZPgoj/FbbsK9xGRL0s
	 myuTtyRE3ZA5YgRw/6i6qjAngm2j+IV+DFJ8Dz2TCex176H6l28b0oKksUgctHc4ReBMF
	 hse6EeEVf/66ff6+JnLK7CoJU8BluefHfnPHmn4BO/bRyTzZQ4+HCCi2RuTbmmd5z7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yQWqkm30;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874F2606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 874F2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yQWqkm30
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c599d98db65so171406766b.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797977740; x=1798582540; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6d69JRHFqgxgfccCzXaoT1Wd1En0H96yB9/yFuVi6EI=;
        b=yQWqkm30v5cxDa4mbVObElR7xKmglH5BhKQACL8lySSlf2yhQ+tX3CdNml/IYuPMD6
         ncEyaNsmyZtE+s5e6ziQYCM21uKZfHlV65AHvvHWhthPWPoRrjaDRhFDtNeuO/kLh694
         fdI+GeeIDdnVap9c2iIOxBSXi9G8T5D7vTK0/yuvafRX9qwkdpErEXFtKYsWpHeu/JO0
         vOSktbxoIMKHzgNmaee4TTv8EYpvIv0qrwBReL/8Yzz71kQIre/PhOEPRohGMGz0fX7z
         mVjPP5i56Knmurqec2spS2NGz8LE/st17Zv1Uaf03Q5ExdIS09HnsdHB07JI1ew490HC
         qGDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977740; x=1798582540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6d69JRHFqgxgfccCzXaoT1Wd1En0H96yB9/yFuVi6EI=;
        b=MMqxhcawI4Wth4610jisdze1mx3cVOqHKtYwVY9EnE4ouZMBzxYB7lHpMuM8ybpgx3
         WZPaBxnimkhmcqS3p6IAXbsWAfbdcmkqt4TeL2yrlYV/abaJ8EKSO/SHFe9vvNtN2Jv/
         ckXUmE2ZWAWz6couCNCXvBszS0D2zP44KyEJy2nskFaX+hxP7PF6tYjttPVNiKkeTXUy
         cIh9EiRvAJ8oFWkpRj3buYlyFNejQHj/cG+iGXcNJarq7Q7N5j31ePDF8Bx/DTMHAS71
         aDZgGR58wYLQ5WuZB9rd6C/GkRqewUAGyerQsamx1DEtRkFbgczBsfe5W66fUD4ohS+j
         oKxw==
X-Forwarded-Encrypted: i=1; AL+hErF7FpVKueymCW+4BpXHZNzZggaeKMraHgZVoYSan87n1FOv7PX214od9hsUhl13dqIQr1hFMkJV7We3epA=@vger.kernel.org
X-Gm-Message-State: AB4q+uElb4T2pY7KMiHYUwmTIYr1gIPLIvYUMw2RsN23ejWQgJUJZjxU
	xIkmecpzkbc8z87gHFOlBe6fu3beOSow7+y77FHWMOnGSW2jgoiPf3zp4nsjqAxtlw==
X-Gm-Gg: AZFdTZeS2i+vMBQudjaYBzN+n5+967WLWnYqKHTo03of36GTLg1Z6KbcyVmqvYLMR/y
	NPYEGG3VuqQ9xfllLpVG9EvHz3WR2qVWZoNlPwe3I3jiaYSaCgjoHnGH9OQjV5znkPFMV7gm1DP
	DtT4rkpf7JDqMRuImtkZ8ztcowlCzBaMWT2gkPGS6Fr1QSMLNb+US/xj2xK5C5jmPJSWCT9qNkQ
	xioDY0kONROkILQmfDqb2QaB7iGtrZq+TqPvmzaOnDPH6ijWW9Gr9HkmyozUiQieqFbX7gbePnZ
	zEElRJNVOfgnPCYagu0AKmdxJdb3NfVOVQfJFUNFnrohtIz8WQHESqlneALsUZpgPpM98gNe089
	4acx3I8noked1G79jnQ+22ghXQp6cLEuEDVN35E1yIwJ6Hxpl9o9wb9En8T5IwDO6UARpqQlVVw
	Efv8H1OMgZubJ7OtVbQOY95OQtEg1tSlp22j47LXu4Ef32Ch6/Ufc/pNaBGL0pvrF20e6ErZPpq
	iSH0GY8LZhEkGbNEJC/E6vBip5/T9mmflnSXxb/TwnRepgT0P/ZCzD6ImalBn7SiUnk6w98a1NB
	d3mzCZe8dYlt/J5phO2qg3Eb9wWXpYB1h4fp8m48/xnXO/WFwK6EARDIedXN47011GMkxSociW+
	/eG5DQQG7vhV9YoSVahpPbNYy8JC5M/fE777JFpVs02mOi7DFtTW8Fvb/keU0U2a+NTP7b46Ep+
	QpIv6LNf+LXd2bILPEUvxtHOuzNCb15thUPiGCD50cTzaZO4pEollyb2xOVUhtpAWKuZtvplm2l
	RMOh+yl7NYn37A2x+JLQdDkYePuZF2tNGiHP/ZYQw3gokpqKvHQeLHGiiehO8mxI702yf3GK5qY
	/Iq0v4SIbCaVKXb/8A/eSu6ppXiAXgE=
X-Received: by 2002:a17:907:ea6:b0:c55:5609:405d with SMTP id a640c23a62f3a-c59ea9401ecmr203277166b.40.1797977739858;
        Tue, 22 Dec 2026 14:15:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33b6sm280320566b.46.2026.12.22.14.15.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:15:39 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v5 1/6] wifi: mac80211: compute the airtime estimate in 64 bits
Date: Tue, 22 Dec 2026 23:15:30 +0100
Message-ID: <20261222221535.3685834-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222221535.3685834-1-julius@bairaktaris.de>
References: <20261222221535.3685834-1-julius@bairaktaris.de>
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

ieee80211_calc_rx_airtime() and ieee80211_rate_expected_tx_airtime()
multiply the duration of an AVG_PKT_SIZE frame, in 1/1024 us, by the
frame length in a u32. The product is the airtime in us times 2^20, so
it wraps once the airtime reaches 4096 us. At HT MCS0 a 4096 byte
A-MPDU comes out as 945 us instead of 5041 us.

mt76x0, mt76x2 and mt7603 compute RX airtime in software and pass the
length of a whole A-MPDU to ieee80211_calc_rx_airtime(), so a station
that sends A-MPDUs longer than 4 ms is charged a fraction of their
airtime. The TX estimate wraps for an A-MSDU of more than about 3300
bytes at HT MCS0.

Do the multiplication in 64 bits. Where it did not wrap, the result is
the same.

Fixes: db3e1c40cf2f ("mac80211: Import airtime calculation code from mt76")
Fixes: f01cfbaf9b29 ("mac80211: improve AQL aggregation estimation for low data rates")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v5:
- Describe the A-MPDU length that wraps, and the TX case, in the message.

v4:
- No change.

v3:
- No change.

v2:
- New.

 net/mac80211/airtime.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/net/mac80211/airtime.c b/net/mac80211/airtime.c
index ee5dc524347ce..55bc451d4a9de 100644
--- a/net/mac80211/airtime.c
+++ b/net/mac80211/airtime.c
@@ -616,9 +616,7 @@ u32 ieee80211_calc_rx_airtime(struct ieee80211_hw *hw,
 	if (!duration)
 		return 0;
 
-	duration *= len;
-	duration /= AVG_PKT_SIZE;
-	duration /= 1024;
+	duration = div_u64(mul_u32_u32(duration, len), AVG_PKT_SIZE * 1024);
 
 	return duration + overhead;
 }
@@ -813,8 +811,7 @@ u32 ieee80211_rate_expected_tx_airtime(struct ieee80211_hw *hw,
 	else
 		agg_shift = 6;
 
-	duration *= len;
-	duration /= AVG_PKT_SIZE;
+	duration = div_u64(mul_u32_u32(duration, len), AVG_PKT_SIZE);
 	duration += (overhead * 1024 >> agg_shift);
 
 	return duration;
-- 
2.53.0

