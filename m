Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598292;
	b=eZqvrHJZKxqywVpJsLAYCQ+JgAm5KTkuAAYA8iLrrgyLW7h1MKs137/mA7beL7aeLmLQ
	 oMeETjiRDcBwjbzBECowPZMmKMLkzcUllLGKR8BRHfZu6ujaNNIqygD1uI4SNhiVPLCT8
	 56z3Z9gF8npKB7rt/BY6XAXQdwL+GQiFxLpTTAVD5M15k0RWs2a74k0pomkY1Z5eGIMa3
	 O4jb81+8ITqosqgx+f/IYs9h6ZkKNT1SKrgAzHwkX8WmwIEFgIMpSrADCxgvKX1MZFWtQ
	 BXveeZEOVbCZhohpfUsYm275QgG5P5MCjLl1IOVhALidcv2XPmpa+oI2wXmJudI4MyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c58G3jusOdIfM4fAj2kJJvM8jn2HgQymQ2LPRcHM/HE=;
	b=C/UG8AumhUOd6UX4KZErO56i/ie/bXLWlaMIC7bdXIspKAUIKNRVZynoG41qJo12jpHU
	 OMxBvoeXPlxjWp9piXcMTNchig8pjnhM9uhb5gHn46lZnh28F24ecRRGcSl6hxTo0KKUz
	 +pT3BzEGE8q0gV1g8FDb5lBs1P7sYvy2gEbTXt9RaZISlzBrQrdTZ5UlNiPaMq8nd42di
	 g9mh557LnYhmmlNviDcQd8QZ6SvSo85+JcW1xhJjs0fMgBeXNleidgBfSLmlxQ4UVpZSu
	 czsSv/AgqIVM/PM9bsPtD7HpokfsNM4DEQPNrBo0rfnxLEe2q9mh/LIF2ZLJQH+nesw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=J6uwfiAB;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14A4860A380B
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14A4860A380B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=J6uwfiAB
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c553fbacdfbso104566866b.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:04:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598289; x=1797203089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c58G3jusOdIfM4fAj2kJJvM8jn2HgQymQ2LPRcHM/HE=;
        b=J6uwfiABW6wMQAbkCoynITlsjUfcNAoToFI4xQqwJ5xncK+VJgY5OWu0bXwzPaG3di
         ts6bx1eaGJK1Xidspebtnsv9y3/9sMomhCLuUpv/2TaePo++NUAkxkZbNL1i80tFCxLp
         tiD2GOK8OrdGbbNlNfhDAOngJMVWD2IQWNPuxWmYkhOeaIpOSnya4Rw8UOqVsQOi/2Pg
         NigXqItmxouKCWHPqvDYjRX3VCjWVQmhayXok5CD4bRb0kh4LoWXW1tU31AjXBrDvJWF
         1jd1tZK03hatuNeSY8zf4Pkoz1C1eUSS8fVT4dBL7keVjix/f1vEhgXpBFvA0dsKyVxz
         pObg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598289; x=1797203089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c58G3jusOdIfM4fAj2kJJvM8jn2HgQymQ2LPRcHM/HE=;
        b=hR2wECQalVKNuWbPdBly9w6hwIq21C+I9Z27laHGkerF18Jiw5XdDzKxVRm5ZwlRwN
         U/igmJa/Vmm4u5gJ5SRjOcveaDI+v7FWr26HzJyiwMNTBqW7DYMFe9YHGmxjDcrefW3h
         nENk+MzjraSvN5ok6Ean8teVpjCrp0P4Yjsl7aRnckAffwO1uLyu9tNykV7Gt55nDDgf
         N4YC9qA0pF7sd5OYkX4sCJjRx/Pz7N7CkgweWoaE43PpZImjiG7SLvNUfSSGIXwKeSr1
         J/YXKv50i0BZ9fNFwlxXBRP+h/W1dr2UdOF5Uykn6iXBH8wkQvWl35KH3oU4rKLDNrXQ
         3wXw==
X-Forwarded-Encrypted: i=1; AL+hErEE9YVADkWVPiy2KKAHekBXDDFRfStwrSVbVlHco3ZRjQ0+I9Ud5GHr1ZB0Z7OrEyN4zWNUMeFsQe5NpNw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8XvXZnmiWIwljISVNMQ18zMXvEnYl463XTtJkn/xO62XHkVko+
	Ypd/fNRrPqpA+GRBRUsvLdQhLleyc0xU1pXq4AhwbtZmfLZSv26OnR8ZXn6o5WWEOg==
X-Gm-Gg: AZFdTZdkx+UM6Syt+NY5TzM2AQRWvrxA837Ynh58KYtw7Zo4SVs4nQE6J4DXphZrSZB
	0GlJLRPfjUKLbDPTb/gVf46R09h/rjommlj8bcKYzpVZtZcvyorEOPtDWwiZUFUVPUFXedYfu74
	/UOkKgO5vxAKAtHyfXBQaK25r3JsSfknl1BJI7zdSL6wNRHpn2S1BsKfZXq4BQzsqBT4caTdmqW
	gkg+8Z0s1hmGJwJrWvnb6U8Yp1h8w5lc5FjAnfALMyeA+LoLiiaI/BwAh05fiVfRkP3Jyc2ODNc
	0JBddpJBDSLdKqaXfLbSSNyLVP6NfaWygt/a8XBB8VRP0NjeTmCh/RgJgiNIfbyDpWjDYQyErI/
	CnkYsi/BaZbqp+MtFRYfjBloBtkSYKDhQSMfjFxYmnWkAurcqWTz+PkUnrL0Xd87kCvXdiLxzyD
	ZFYWPi1FUnr7jjOPFTVSyyUtmLtjSmkwstwtXMbT31PyGtZnFewfhNdxZtwIurf2NL+wkRho39b
	ReAI9Cn3bQPGyJtPiv8q52xrrcKLSojw6g48Uw7agHbh56s8G5h5c88AdWl8MZrgzeXrB+Nb3Iq
	7jE6Kn4/GINoSkTOHHRafc6X42RNPZBLprPNs5BuFwQKMOgTvC2DOtVTRexKT1IZ5DHgUzSjhAQ
	2ouE2Kga4KjGsV6KA0MxzetIHzWNGKcvRkbpmunkSwgbhm8ukZAx27PjkCa3nAZgTgkz3HXnEr8
	MYPuM7kBDuAEu52Nc6M9D+UzcoDmymmYIPUecAv8stXbPxDAqbcKTNQXQ+Nidu4tRXudKC1I84K
	AVlPnW/wJ1MlqgqRHTwNlw6G0X0uhm1bzv5UqU8ByZdFx05MO6l0DUoOmHx+yb9tVNzniTIZQxi
	FW/9fz0my2PEH67pU6gl27DyZPo24nWajdzMMY1egsc=
X-Received: by 2002:a17:907:d16:b0:c55:4b52:5116 with SMTP id a640c23a62f3a-c554b526915mr175187766b.26.1796598289434;
        Sun, 06 Dec 2026 15:04:49 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:48 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>
Subject: [PATCH ath-next 07/13] wifi: ath11k: do not fail a station state change down the list
Date: Mon,  7 Dec 2026 00:04:30 +0100
Message-ID: <20261206230436.620621-8-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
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

mac80211 moves a station down its states whatever the driver returns,
and it warns when the driver fails such a change ("Driver is not allowed
to fail if the sta_state is transitioning down the list", and
WARN_ON_ONCE() in __sta_info_destroy_part2()). ath11k_mac_op_sta_state()
returns the error of the peer delete for NONE to NOTEXIST and of the
disassociation for ASSOC to AUTH. These fail whenever the firmware does
not answer, for example with -ESHUTDOWN from the WMI layer while the
firmware is down for a recovery, or after the WMI timeouts of a crashed
firmware that is not being recovered, so a station that leaves then
triggers the warnings.

Both branches tear down the host's state for the station whatever the
firmware returns, except for two early returns. On a vdev_start_delay
device, ath11k_mac_station_remove() returns before it frees the rx tid
queues, deletes the peer and frees the station's stats when the early
vdev stop fails; mac80211 frees the station all the same, so these
leak. ath11k_station_disassoc() returns before it clears the peer's
keys when the RTS/CTS protection update fails. Log both failures and
go on, and return 0 for a change down the list; the warnings still say
what the firmware failed.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index aecdae6db2451..e68389552e7e2 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -4981,7 +4981,8 @@ static int ath11k_station_disassoc(struct ath11k *ar,
 		arvif->num_legacy_stations--;
 		ret = ath11k_recalc_rtscts_prot(arvif);
 		if (ret)
-			return ret;
+			ath11k_warn(ar->ab, "failed to recalculate rts/cts prot for vdev %i: %d\n",
+				    arvif->vdev_id, ret);
 	}
 
 	ret = ath11k_clear_peer_keys(arvif, sta->addr);
@@ -9909,10 +9910,8 @@ static int ath11k_mac_station_remove(struct ath11k *ar,
 	    arvif->is_started &&
 	    arvif->vdev_type != WMI_VDEV_TYPE_AP) {
 		ret = ath11k_mac_stop_vdev_early(ar->hw, vif);
-		if (ret) {
+		if (ret)
 			ath11k_warn(ab, "failed to do early vdev stop: %d\n", ret);
-			return ret;
-		}
 	}
 
 	ath11k_dp_peer_cleanup(ar, arvif->vdev_id, sta->addr);
@@ -10066,6 +10065,14 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 				    sta->addr);
 	}
 
+	/*
+	 * mac80211 moves the station down whatever is returned, and warns
+	 * if the driver fails such a change. The host side is torn down above
+	 * in any case, and the warning says what the firmware failed.
+	 */
+	if (new_state < old_state)
+		ret = 0;
+
 	mutex_unlock(&ar->conf_mutex);
 	return ret;
 }
-- 
2.53.0

