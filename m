Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014637;
	b=Jc+EzXxPtVqol/Bg/2FOhPmxzA3Ddu6Kx8aQe/ZmlqGDLlewvjbqXh3U7LwPk8H9rtP2
	 Ry2P4063HkGvvnCnvvAhmViPv4Rl7PFbrgFY52tV8KLURNPPzM6fuQUjbS5ANYNmNCMTr
	 PNQdO3ht2MjRdmvMGCQoEMWzufJGLVnjErMM6kfCcUBNm0N74++vCiE+ngCTOHIE0tbiG
	 BagHqo4wkVCEuFffA/n+tuJZURW1QDO4ZbCTu/idw8q/8MQ9m3HPOSPcAiRDJhaFF0kMw
	 8OhBrdoCq5myBa/3ujMAU+DYJjiAAuzQwtRP2NaIZMbb2caUK2hlbh4jOFUobG6r0OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2oSugMlOBfQT6KPAJ7ww37Fyu5UNxZnKbRho8PCAwMk=;
	b=T2SwLKlcYERlXAN8BCuLkhjH2BJ8dft2jsx6n8pg+W2WfL2+Su3t0zVGfzaJ+738emSe
	 1cQNYX1UtXWApU+L6xZJ2asb197SQR1OHU4gzXESwrwytE5DLbj9S5FT9VG+mwIHklQkx
	 yAYK6C22okbu3hGQNYy6Old9c6kMrtDEw2UMEOQITDQta1Nf4NJd0aLykgMwaxPQgcFyb
	 8ZB4T1Ucxiz51LqTo+IcVVx04A0iPgRcvHNlqOGXMdmQ5X0bCrk6cLEcMZdFE7z6rXhu5
	 znW1/cbiN7OCVvtMeJmi4Zfdf4EzFm7D27Gn1gTLn+MS7zx5PxspUBQtKkdSBiv/KoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ldC5KIft;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C55606A337
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58C55606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ldC5KIft
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso3152353a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798014636; x=1798619436; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2oSugMlOBfQT6KPAJ7ww37Fyu5UNxZnKbRho8PCAwMk=;
        b=ldC5KIftY22SdZLJHYzK08vOvo0GuSRq0haXQW2dUuad+7y6QEX0AuBNrpYqu6kYCK
         /c4EAyeK7pSn8Un4ptsVkNzwVcXHt2YTAOipQ8tbdcQGW1K+0aFP29RBLEDObvgr+c4L
         hUAoUung+BZMOVjWkihjDsrfCNtbDVR/fHXPSIIVFXfGFK5234YXDo6/HyHb9D6M25Tt
         jTZcgIU/dxRnJDcseB+/lDOrBsp67Ml8Kg4AD2nEjHLvCswc2zP0V5tuZ/e+15+Q2oUM
         ZJXt1NU8thDFsWVoIIB7qF5MCM21mK6WM+hN25iYT0XdK+6dx05rQf0coYsKHbBrTrB8
         DB/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014636; x=1798619436;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2oSugMlOBfQT6KPAJ7ww37Fyu5UNxZnKbRho8PCAwMk=;
        b=rvHpCYlCN+r32jvEoFdtYCTOS8OBQ/7XN8s5GyttPhVbmyPdDeGfQFYcSFY3+EATSU
         q87ummfNGxIG8MYpFySZ9KOVkPbrRZEblr3qapJEFBPCOdlhNM3FwtQYLbDJPbHrTuZL
         EnK7wIy7+J3OwkeL1SQ/R8IE2qfWI+U19epPetrLvCihX9HIGTVbtipQ4oFepBnO2dHa
         HS6gUOL0oJln1DQRPOu530Snn1ZOOkxaB97Pm9ohuXfQ1Pb4CpNWMHQBwSshzk70w3Wy
         gi4r9oTsZOsA8LHtj2z0Mp5wqQSEIW1T0AV2UHn0lGjipEcj8vo42tj+gafXhA/hI11T
         x7Ug==
X-Forwarded-Encrypted: i=1; AL+hErH1ZTItrSEkcE3ZEs+uN7BePLKElK80c7V3ITFvBiKyXo9v6q2abv6xAnr1BS+rx/KEJMbVBsvbGQhyoC0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFf/weouKoQ9xuQj7uN0henkJqz+1acc9h7sfdd+fxVgOiLc4A0
	xzM8n5nwEuZD0Org8wfDG4fZxo2Pca+XjA9QYbpXfMqYF1ubc95MkPm6qIsPqKlhWw==
X-Gm-Gg: AZFdTZfWPH1QXtZMP+os5zF0RnoPL5PpT2kQrLbKDB3pBUUG1xFjlmzDEuvdQKu7/WJ
	3NloHXbFKICd0SgFDUN9CkVNAWqkQCo7EtdsQNrnG/CTPwl56lpOmqc4vLtuV2oEGfkLQdA9cPK
	EGv7XHUfYnN/ZWAmj8x3+5XQDvDW/FvwezliYoV4xrt0Unw6C8QyRNtjSq9UskgzcfW9crXQA3X
	ziwUvJjSoCDutWCh2xBWTDsmU1oTvkvCKTcKaO6vgh7xpHYtXawt3zPmQWNOUxzq+oK2KPEDu2r
	jVZcXMH/ene8UTfe6cgK/zTV2I8MW9CcCM0kDOu8W1tgyAxSqXzueW5rWYAYtigJH2OSlcZwlEK
	I+7wC6+o06XE5unjlOU6ij9sLl1b+zq4dYNpqgRxGtx2hDAHSKwV7jYEcZfT4elFXWmH7lLczpP
	44QIjpbXG9widR+wN2ybUdtT026GdIL1zEExmEF+4NHgv5Xlvo6sebxNzNMG1hauoaYjIxfL8zs
	2MZFbYitstUPms4MLSITSXGzRkffoELF6a7FecphhUCqsNwdhPMrQ849yNdylDfAnx+1eQW9B/y
	m2SSOiKFxoldmc8bXo2F84qpo6859SbyJxVP7QDnxCWM2/sq5QV8uf4zLqVZIV8yLS6UrF8KX9e
	/yqWEkFCkijoLKQG4Kjvj1iXUBT5NTFIqSjIVt2E7ubmGnx57MzCQuoieJmVej+PwA1SafmQVrG
	ZYUO9m3GKv4QN9norcnpzQGspJkV9J9IvWSlLNn/aBY8uKM+2QVMo3p+GDKOUNMO9TpOYqRMKxs
	NzGOfywtB2dEbbagEEfaysYj995j0WizwYCqnlRnYeJxcbsEH5bGl9mr6oCf+dOnDqcaiQZsMva
	3raMmhIsZUbYiTYrG+9XMBqUinhTRnU4xw==
X-Received: by 2002:a17:907:2d22:b0:c59:d735:95a6 with SMTP id a640c23a62f3a-c59ea7f8421mr338751066b.10.1798014635704;
        Wed, 23 Dec 2026 00:30:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376f3sm311144766b.64.2026.12.23.00.30.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:30:35 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Janusz Dziedzic <janusz.dziedzic@gmail.com>
Subject: [PATCH wireless-next 1/2] wifi: nl80211: fix the policy of the per-TID TX rate
Date: Wed, 23 Dec 2026 09:30:32 +0100
Message-ID: <4672935882383f490f2ada964aed7a3e324533f9.1798014513.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798014513.git.julius@bairaktaris.de>
References: <cover.1798014513.git.julius@bairaktaris.de>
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

A fixed or limited TX rate for a TID cannot be set.
NL80211_TID_CONFIG_ATTR_TX_RATE holds one nested attribute per band, as
NL80211_ATTR_TX_RATES does, but its policy describes what is inside of a
band. The rates of the 5 GHz band (1) are taken for
NL80211_TXRATE_LEGACY (1), and the kernel refuses them:

  # iw dev wlan0 set tidconf tids 0x60 bitrates fixed vht-mcs-5 1:1
  kernel reports: NLA_F_NESTED not expected
  command failed: Invalid argument (-22)

Use the policy of NL80211_ATTR_TX_RATES. nl80211_parse_tx_bitrate_mask()
checks the bands and what they hold.

Fixes: 9a5f64886237 ("nl80211: Add support to configure TID specific Tx rate configuration")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/wireless/nl80211.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index deb0ae2ca5c46..cdc0be6020794 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -709,8 +709,7 @@ nl80211_tid_config_attr_policy[NL80211_TID_CONFIG_ATTR_MAX + 1] = {
 			NLA_POLICY_MAX(NLA_U8, NL80211_TID_CONFIG_DISABLE),
 	[NL80211_TID_CONFIG_ATTR_TX_RATE_TYPE] =
 			NLA_POLICY_MAX(NLA_U8, NL80211_TX_RATE_FIXED),
-	[NL80211_TID_CONFIG_ATTR_TX_RATE] =
-			NLA_POLICY_NESTED(nl80211_txattr_policy),
+	[NL80211_TID_CONFIG_ATTR_TX_RATE] = { .type = NLA_NESTED },
 };
 
 static const struct nla_policy
-- 
2.53.0

