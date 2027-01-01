Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762828;
	b=zhUpfWEuftfALSosURDKS2msHaLd4oGcetkd6wG65C1MGs9enlWRJbZ+zUONODApc/o4
	 5TQYWqv8b6c5BsVaIB/Qqig1FrVDiI75rh9aheuqZSupkiIjJO+aFRMAgC/zecE1k90c2
	 C4EWeEib65tJVHcAXdyjdtmqOSDzD9KhoIdQhklWT4VuXks5YTl0fDq/3EJNdOUwDMxAt
	 Rok0u85BmRQDAKlC4NM0ZRZIpOmsRMZ0CGKxYWWSMq7BsjVzduYdXCGvQuT3JL0L6zlU9
	 dftCDVEDYEcPxsTUQQJh6HnxxXvUlRF2knS8tzZAa48WE3+k6cbdy85Y/4k/cAx2b7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=WmpD0j5Ycu+nDt6prIn5L0azy2edGcoZyziY9WsemeU=;
	b=VjDGMK0FxgQqxQmmvSpA1fk8z0NLQdUg9pjMgqazQr4MRUUZ7zi/L0kF+7ICSAFHpF1x
	 e2Y3sIWexMJYFEAsRbC1c/QGRI5oGG7QCN3Sv6HBeGntU5ZBDvWKXWsDX/NaZRI705HTi
	 3Udc0CNxN8C2YR6zs2K20bf3EWd+Zbg7JiFri4lcRyIME2069D8F/slZ8W4rJzQtNsG+A
	 tKUcNMd9ZZjf7w28kLAq9eOpYJ7HO+1CNwHTaNzDP3gfWVfpGFap8h5a1r6oH3Q7O+nP8
	 GrujEiir8FTdPXcGoMujXMss8MaA7W1vpl1p+ZWqT9u5d+EyMMu/9yihh4ZgAkofxZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PYyn/ztI";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3133D606A691
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3133D606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PYyn/ztI
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so12552155e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762827; x=1799367627; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WmpD0j5Ycu+nDt6prIn5L0azy2edGcoZyziY9WsemeU=;
        b=PYyn/ztIQguP2RkRTP00t4bF8yODoAbkY3bfy9r83JFBFJrNU5yV25ZHwhF8T2MNyL
         w2+hnOfzObD0t0JEzqK9EfJNYRJP1wdWdIIAGrt+fKPJRFAB/Y8e/7pubOYIqOiEJueY
         55NfO5PFdXPKlL/32R0VXLThE3MOHpytCt/dX+k4zna6SDG86PAr6wh1/FTWvpzI3Wjp
         illfJhXum2/mCSFsE9/m2JyFml/4MviQKG1SauELHj6O6eH3INrQhKeCJ4jX3a4dOGpQ
         6Hny7WzG5w5ygTd/azfP5GH8dbGcYLCLJtN09aIskM6QLySmUcKna63sP1u55ZqNQnie
         MxjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762827; x=1799367627;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WmpD0j5Ycu+nDt6prIn5L0azy2edGcoZyziY9WsemeU=;
        b=v44nrK5MZcKAQWNGw9mBqJ/BRbLG37o32bSVBl3Lf1DwBeE5OkPemgi9GtzZbv2OzV
         QYrLgLhuaRU9MoYoKpAvcFbhLw552I/SCEsC8Rdjp3YuepqcDq+V2cPkkqF/U08RZ3Mn
         GSGscCI7tIYJiyCFNhLPXjYcgNym8jyljeb4HUAxgwX56NNX24qOhaaT769hpKSPVwct
         eWbRRXWt3U9Ft3BGSlNhggb1aB+1Eftq7JdqV3loL+R77KGF1Z+es0Go/w7Nm9SrrT+x
         iC72eBfpKFv9tvi/Eaisn4gV7vu7/BwPerEaOUQWPJ02fw07ID2V+f1ObiHvD0G09nIQ
         85ug==
X-Forwarded-Encrypted: i=1; AL+hErGCwPrJNydZoZRfE3zYvCsjd51N0Aolq9tDWE1kGW7WAK+QE5O7wqD8kLLZ0GB+u+lZM+B2Wi0KI85j9JI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNYITmKhxBzwealu+/u02NW51x1HkQTXoB0zCNT3eOPpa3yYR7
	9lWC+EME5GdkQ54sQKCvRWidDiEav4JC/0CpcTrhu2BCdvmaNygat8wO
X-Gm-Gg: AZFdTZfvDYBGWX3a/hr5IT7L8KsHJbR4Qr2H3THvntIc5MrBxhsc05uHI++LJbQCMUh
	2ViPPPcYEUcP7FyYyU99GZnp6ETcbnrF8NQm70H6iiV8ca1aBaAw200Edlz8olRU12R9a59GQCl
	axyX4uJfGUzH4KlH4IpvfaBfIM//Xmyu0wLeA7fcRbkdFoGFDdrlmT1wZsnuU10vXBBbxfLE9+q
	ELPLd78jIiKt89i5WiDQzjMdrY7t2vLjKflPYvUh5Xcx5ophZZRROag8wBEIzaB2lu9XM4f6ZoY
	shrUN89EB6igpzHB3Rgney2+h0auK24JJvpKVBDx7TFIOQ6nT1N8o3+1zupWHH/kT8F6Jsp6FzR
	JBUNZmJg/JLTF7xjSelgMYxict4zIiZrFU09PeIvk+B+Sd8pb3E+GDnfPk1KA4RQXXY3e9rNKvu
	vNdj3VmgrFWkDMckxc/iaf+KO9EcTwBg2dmZoEVtqzmbONYfMwIT6kOAFFf2eSUTqFXWgDQcyKK
	7kgg+KqPwNFXC+0THwIBGv2XrFd5aCjHBISBk+NRC7VPPsYsZXk3ospbuyMYEDo2sma7C4hwuw1
	zNXarRvMKniyARCMiuN0gRPciIzL7bWJomlBuOK5ws891WWmIDMObhjiew==
X-Received: by 2002:a05:600c:c096:b0:4bd:c6db:18ab with SMTP id 5b1f17b1804b1-4bdcf8c0893mr401176065e9.14.1798762826556;
        Thu, 31 Dec 2026 16:20:26 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf47c57cbdsm93255835e9.4.2026.12.31.16.20.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:20:26 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:20:19 +0300
Subject: [PATCH 2/2] wifi: ath12k: Fix the tailroom check when reassembling
 RX fragments
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-ath-defrag-tailroom-v1-2-1a5d81b509ec@gmail.com>
References: <20270101-ath-defrag-tailroom-v1-0-1a5d81b509ec@gmail.com>
In-Reply-To: <20270101-ath-defrag-tailroom-v1-0-1a5d81b509ec@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
 ath12k@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762822; l=2179;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=mBqfbfJ6i82m/LloOlPPcqIWYjDFfUWwVR7WyeYBQYU=;
 b=HUr/bNC1fxU22nOGBG0LzF2Nr17ak9G3PgV3OVeYM2jx0GTeH3MBuH8Ttwz1pOi9nYW5KHV/5
 of4EP2HTtIjBB/oVlk2JI5sTfmz6I+LB5/3dzOWKRxv+1h6783xHPbJ
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

ath12k_wifi7_dp_rx_h_defrag() expands the first fragment when

	msdu_len > DP_RX_BUFFER_SIZE + skb_tailroom(first_frag)

and then appends the other fragments to it with skb_put_data().
msdu_len is the length of all fragments, the first one included, so
what has to fit in the tailroom is msdu_len - first_frag->len. The
check instead allows for an extra DP_RX_BUFFER_SIZE (2048) bytes that
are not there: below the threshold nothing is expanded, and above it the
expansion is still short by DP_RX_BUFFER_SIZE - first_frag->len.

So once the appended fragments need more than the tailroom of the first
RX buffer, about 2 KB with a short first fragment, skb_put_data() runs
past the end of first_frag and hits skb_over_panic(), unless allocator
rounding happens to leave enough slack. For example, a short first
fragment followed by two fragments of about 1200 bytes each: every
fragment fits in its own RX buffer, but the reassembled MSDU doesn't.
The fragment sizes are chosen by the transmitter, i.e. the associated
station in AP mode or the AP in station mode.

Compute the missing room from what is actually appended.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index 473887ed4b..cdc4bf3a88 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -1137,7 +1137,8 @@ static int ath12k_wifi7_dp_rx_h_defrag(struct ath12k_pdev_dp *dp_pdev,
 		msdu_len += skb->len;
 	}
 
-	extra_space = msdu_len - (DP_RX_BUFFER_SIZE + skb_tailroom(first_frag));
+	/* msdu_len includes first_frag, which is already in place */
+	extra_space = msdu_len - first_frag->len - skb_tailroom(first_frag);
 	if (extra_space > 0 &&
 	    (pskb_expand_head(first_frag, 0, extra_space, GFP_ATOMIC) < 0))
 		return -ENOMEM;

-- 
2.98.0

