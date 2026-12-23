Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028514;
	b=q6hJl1e9jmQTWboPQCkwQnnnGpGsPydSJbfTZRe2dDLuAcEW1xmxTcsMKPNfASeDPdnr
	 JDScIhUx7C9lNMf11dHQbUbBaNk4ZGUsCaNmRAnAjz5MwNs5x9MAKt2wU8btyIGjOkNKN
	 c/ZJsUrj62uHOVJTtaFxVRB6+msa4ufwnKXwl/N0vRNFSEElQvGMDYSyh4Vubrj4YlZos
	 a2k893ZSksTfYmsBGJCDpQZf5bS5Syknq9STp21/5Q3f3S6dEMKaSCXvvhL4F8ZMfN9r6
	 32S8Rx2os4J/HawM1QtPHclrZ1VgM6GVbIbhGQA5Qj6mUMHMYEoy1vmIQSWa/7/llNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hzu6ffbw2Z8ivhAZZOAqJAIXf+jUq2yT6YkIkxS9ugI=;
	b=DjNhikKerRvbBHHxwjJ5guYq3sK0QhOXQsOJVSUAOlzscZ8o3PqFVnh03HuvBVedQKke
	 0Mq98IYKXuYnRqWdRT4Lun8FnBV0aCRf5Q6jhvnQmdLBWlhUvcCD1kenMvNyTpUCvlbv/
	 L7k0PUEJHBm+qAj5hqONGOoumKk+Ad/A7STENkZzxFH+40yb1VIUWxrmuZWpZP8yNXvTL
	 /oNHNum0nnxEpLJms87oQhlYghLj8dY0Xxq7CQKPmu52oYoRchWZqEkGkf8f+w5V86byc
	 5OvWP0pOAvloSWpVwgf0LvM4df+4xD2DVNAsV1oPaWLSsQa3VSgBQdhORfo9uEwUFsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=KHEbyMEx;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4CA4606A337
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4CA4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=KHEbyMEx
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so2855457a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028512; x=1798633312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzu6ffbw2Z8ivhAZZOAqJAIXf+jUq2yT6YkIkxS9ugI=;
        b=KHEbyMExciNIsE8ctKFiCQtGTfgkJxl8JMN4zVgmMosb90Gx5Nmipywe85E6s8a0aT
         cU5EzIk4MslaoWL0TIt9y6PC+xtYidJ3nL+Nbp788HmPu0gg4W4qPwJIeTx96MoJpstN
         O91PbuFBhwmcTTVzDrxfAktCghZ3l8zwrw1Gq7r/RJGBfhKnHgLzVyNUsHKToI0vlVQ+
         f1WRp+0HfnFGOE+bLTUfS5tMNfLBRgNYnIZm6hRGXYwC1PorB90kSdbbebTKL7igCDY3
         0dsDOPRoff/318lCBoyOeOiSb+h61WmfSG6jMSHM/WB4dkYxDQ7bLOtc5yCHqnbXSHth
         QllA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028512; x=1798633312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hzu6ffbw2Z8ivhAZZOAqJAIXf+jUq2yT6YkIkxS9ugI=;
        b=sec0ZCsnVgtoYsG/W3CFTUjExAA6IR50MDH5p5OHMuqXitZU4VxkGTxp3lK2EdN0OL
         +4k1A4ot5ZrBLN5ZG6I0pvb4ugW6n81HcR3K8rHIAk1tsFXobWbE9P3qULJVD4lBvCB0
         IWy1Wu27dPEb9TqV/dbBoKvWJaNnK7rIJo8tvdTy9gwpbjMdK6iI5stc5txAnFris5Ni
         vf+uaMVX5XHtkUxWarXmVEWZv6B8xMTIiQh+xoUQa8C3Fl1UZ+qEQIY/mj9Rf0+sB6WY
         8TfslKMIx8WtGnAaEnmh2kO8NxZQNr1QVcag+bPPGn7KKjNs6mNDEuzXHbEtt2QJZbJv
         Wfsw==
X-Forwarded-Encrypted: i=1; AL+hErFAxeQQbSxKqCSN8M4HDfE8RF2XI7oEPKlA2ImY41EjqYkXPImXK4Otv3hnpADn6pXoG9CDwy+yiVLjE+c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQIvXmgluVV2sHKxSx/pkRkPfSbbuyBqQVZP9cG7AFL4WrSZzn
	+0tEvfveEY4b7+aTzVltcehFKmaLVkMbpkKe3t/oLnj2Af9lB9FSP2EKM7flm5t6Kg==
X-Gm-Gg: AZFdTZdZOjXXrGsqSFhCkLxZLCTBYFouMemT6CQj8ENEW25oUNpXdVDkabt9zr3+OYG
	rEF1imhUyxLbt2YfOwrdZe88N99akRyoHqvPLnvasKVHp6eXvVAtjXUsXwmzHgfmDmRl3cMRUzi
	q2awvUsX1IAPyOxxEEu/IqnL9VYdgo2+cqYz99k3l3Azl7OPs0KgjrlQy2zhwuFSrYHsEb7SJ6s
	b6YbDBIjpv5qJunR90RTSjRa1JjBhhPfJu/10hylmToN/4LONXKWBzga0xTn8Fpd7EKfTWNM1hM
	2H3sKic4AudlRQpM0j++dEsXp0buqIzRDatXhq2Ob7jeasZkTVveik1XtzZBfGZz6eT5AOx7XhU
	E+73O0Hbnx13G6OOOyMli2V8fIIirEAI4jd0NKQSzpZweeVFi8cMaCTC0OwJq+EE/fSgpnlZbuU
	bWaHK2m2vo5MRO78nzugB20HSL6jQLIV/i7GFq8ALhOciHZLQNjkinqSVaUXn987vWQeN1SJkfA
	h9IOq45ynxkTP0qkJ+DMMqZrgqRG0GZpqMFVjQdLVwNQHeRzQXmqGsgQWPPt71NkOzSqRxZ7+mt
	s20QMgOdRRors5wZAY7lGyrw4A1DE7GTZL6IGyUWKKo0Mdw4hQdyS+9Q82jVsn/NXhhragM8ZQV
	YVCZY6tIhcVmQGxbdhttyUPPGp29xoASGuwr5zsVk/KdHPYSdUML/+tNP9bxNtpn5palNPPP3Qv
	oPBvdR2j3nlh/opSy3knuiYqoBh4Zqtf5tbQMNhR9TR3H/PQ366CDH5HgjocchzBi2VblP5UoNQ
	f58ZNWZb0TzUlpEdsNixXXXS4rx22fVaj50Joni2ZqJXwCdnAFmadUEdtUsINIQFYKuD/wP1jVB
	P46L3/zpyYHPuLMSIY/nKC33g/omHf8DJ7cKszIIYFpTD56J1WWtZIvt
X-Received: by 2002:a05:6402:1d48:b0:6bb:6a9:b1b7 with SMTP id 4fb4d7f45d1cf-6d2fce4b3camr3433043a12.6.1798028512147;
        Wed, 23 Dec 2026 04:21:52 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:50 -0800 (PST)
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
Subject: [PATCH ath-next 6/6] wifi: ath11k: do not advertise broadcast TWT in AP mode
Date: Wed, 23 Dec 2026 13:21:38 +0100
Message-ID: <8ecbd69728f65feb928fc2434392d2edaddc740d.1798010039.git.julius@bairaktaris.de>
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

The firmware sets Broadcast TWT Support in the HE MAC capabilities, and
ath11k copies it into the capabilities of the AP interface. hostapd puts
them into beacons and association responses, so stations are told that
they can join broadcast TWT schedules.

ath11k never enables broadcast TWT in the TWT enable command, and it has
no code to announce a schedule. On IPQ8074, the firmware also refuses a
broadcast dialog when the command enables it. Clear the bit for AP
interfaces, as ath12k does since commit cfe8af4b5626 ("wifi: ath12k:
Disable broadcast TWT feature in HE MAC capabilities"). Individual TWT
is not affected.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: 9f056ed8ee01 ("ath11k: add HE support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index f254b9b3086cf..30ba5f7130425 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6009,6 +6009,8 @@ static int ath11k_mac_copy_he_cap(struct ath11k *ar,
 
 		switch (i) {
 		case NL80211_IFTYPE_AP:
+			he_cap_elem->mac_cap_info[2] &=
+				~IEEE80211_HE_MAC_CAP2_BCAST_TWT;
 			he_cap_elem->phy_cap_info[3] &=
 				~IEEE80211_HE_PHY_CAP3_DCM_MAX_CONST_TX_MASK;
 			he_cap_elem->phy_cap_info[9] |=
-- 
2.53.0

