Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028494;
	b=15sLDK5z1oHdk29up6cW550qRPEdFV1W1cyD/LwMTDXaTdsbMETn+xf5a4Y8FodOMRNV
	 4KB29SEH7RUZhN1s2/qH7j/J4Ct9zD4QsSjsw6uImz4/AgBBVql95uD1iui9Xp5rTKdWS
	 SzXxzSj3V1GzKML+Ti956RZjXPjiL/JlOGBJBIxU/Iyq1t09ALg6rdVHGXm+mnMI1U1+M
	 9fb18vDG4apUCIaFLtw8aR/Ei4MIY7r8d5TCOli6BygsApVHqbEndbxbj5HUyauY2vwwY
	 KstisVjCtdMj8Tefc6B/H33JwMQ1fUSg04WblbXk9xdzw8r+TBHKkCjrfQEu3vMV4HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KW/LHW3k6qU48yB2UuJi+ji6K3mqVGpkepQOhN3vsxE=;
	b=al0ZhaxQOgbRhVOCG3XuH07BCWM55AzYeyMwdNnr/AciypW5TAvpzVY9WgFb4kaiX3JT
	 RtmgwBdWGxkFdeUV3KtF30Gi9Dmo3v+ktIfNeT4KHqNP5N8iWBpBi/T7UT2vAkV/0laGo
	 z0c/DMjcunkvDemU44rZxMdVfLZouAkrpD6tXWI+92KObwRzNV7lCNpn78fmIy2SbgQ6C
	 OfzEK8TckdJ0h/RBbC5slDMCjRguIKMyJNiaMEcl7loGTFuwlMeJtuwEOz99yEpP2xMyq
	 OiE1F3+fY6kWsYKx6nHh/rrrCgvYjV6v6wCF7AAVnWOhtjccxWmej37XoSu0ts/j8Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="MqQq/9SM";
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4726D60A3826
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4726D60A3826
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MqQq/9SM
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c4d28f75d62so276547866b.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028492; x=1798633292; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KW/LHW3k6qU48yB2UuJi+ji6K3mqVGpkepQOhN3vsxE=;
        b=MqQq/9SMjk3NgYMRqRbzlNOO0PaupvonyREYKNRscwSwmt6Gl9rpxI8enmXqxabyzW
         YLxrjtSLqq1nxAAVXDiMSIhNuVxqSXw6hYxuX15+q4HClSxJsrVqPqGWeWgo2vOahR9G
         v2ZAWoII4XCNdWUfxg1Lq2lfb4mnrOwoySUTZf5UjeT/fZX6JtlU9yA7SZV3tUuaV04v
         mMHthbLov9nqLpoXQ4oxRdt/qbpiN0zlzSp6iHxZ6kpcyXlUH6foC2yiMpgnFtWEUv5N
         LJFprpdo9U06trwEY4djULM899TTZ61kCH584dVrkeY/H7oq2o3AyZhZqjn7JjcuPJcS
         I6vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028492; x=1798633292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KW/LHW3k6qU48yB2UuJi+ji6K3mqVGpkepQOhN3vsxE=;
        b=qVpYEYNtS9dTL5vgo/4Ha40BDgHat9G9jn3J3cNUREFrx7sEG4cF5W2Wyb5PbcRXrP
         zaMrbnZpGIbnfLMGx5fv55b36b2oMiyaR85cWgkDLrlcty7ehj/L9FQ2RSR+OaBzgzK2
         OqqO6hqddSA2kLogMpvPODpwDhbE5uj2vWBjRQgq7+hwPHUrDbeXQHqvbGWTyrunjT5G
         6r0xngFkZL9fjg+1ndP7GW9jJzu5rinsh/erybkidy5v93iGH0wSVUK1BOe1Nc2AuqCs
         /6TBtEDl+aSPDPDI+q+UT0BoOH8Z+rdBfVsmIl/WlN/odIwgJXMroA4J/14IcuLY0Oga
         T10A==
X-Forwarded-Encrypted: i=1; AL+hErHSNKlgbkCAz8YRhUAYWNOaKRzRV6V3dhiADKzIpSZPo8dh+BcMv/L0P7xx+rT9qW30qSBbkVZmUSJdpY0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHA8yLSam2NuZpJ85YnvsPEUCHAn0CqawXCoVtJUnwn25+aMv3J
	oWLYi1M7NTv/aCIyE3k3lEWW3NStummSn+J/gosKl3On+SD5KcIyXg/MiNmg6qZm6A==
X-Gm-Gg: AZFdTZeqa9wfsP5AAMh0ve5iZjr/XY4d42CdII4UKPkT6GLL9PRSuVquDYkhfIK289Z
	5uwqVd9d9dMIVMz6ffDvtnf68msfPriw/i3ks6X5litfO4MA9F7G/8RcyvWxIikjRdfPttEYt91
	SQHnTJ+Xd8bHR01exYAWb1NJgB3+1VqXzby+BPynFzPdyDbmTrpWenCiOs/0DQoWIHC6Rb/FTye
	E8FQBttWMu/qRSkjZE0ulbB5zPiBYYNMUQCMTelBSdB3MdJgXBPnkjG/CvCQ2leD6EibGegNm+s
	M5ZHZM82pAbU2GorU1rZzqhFI1csFXRVY4QA7sMHEnAW6EJY1lz48KwKc7Jx+BUwpNyZzI55rlp
	IzVVInHCW10Ko5g0tNeZkPrPztQqvpatLzXr5qcMWWN7sY4tWH/FZb+bs+eDovNpd2dsfJ3v9hy
	wY7U64dudd3hR/dXOGUJxKRJjnLCOhxHkVrC2FeRF5jqz/Z79yaLBh01lg5MfZuiT8LSAJI5SXj
	GCymKEv+Dm5ZSczvOPTMPdoyHz5mNOlGEvN0VS6oo+jQuzKKMTVGhKi2kO8Zu0O04OHdXfFV75T
	LVJQPVD/LvNIeDvUeWAbiaVvpB5rH7+5H7axWR1Wh8GJXr0MshXXy3i/DIvE4TpzC9mTmy7TSBg
	movNQ9WRaYNm8tsOV3HIfaQvxp+0nN3i5U78zK2mvnMh+RXMg2AI0yMdzLMNI6EOYAMenVbDV3Y
	IWAh6/MnM50pF9tE4aRjoHQNZZBWc4GbbsWtPLEOwfwjSrTaCtLlXIJMghQmBh7ldtbrYexchFn
	OOczICfutQB/gCscVkjicnPm7nfsYWiwsq0PDIFwYVKCN5jkUuOfJj3+5MFBdClzhqeo/mqPUvT
	X3WxmRYVGXvitTbKUZHHr6pYLBoVlc8pWw==
X-Received: by 2002:a17:906:478f:b0:c56:bff3:7741 with SMTP id a640c23a62f3a-c59ea923795mr400057766b.44.1798028491573;
        Wed, 23 Dec 2026 04:21:31 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:31 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Kang Yang <kang.yang@oss.qualcomm.com>,
	Aloka Dixit <quic_alokad@quicinc.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 04/11] wifi: ath12k: restore the filter of the data ring after monitor mode
Date: Wed, 23 Dec 2026 13:21:19 +0100
Message-ID: <6db698b7ff58dd721051c6e658316eb0560c4034.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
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

WCN7850 has no separate monitor ring and receives a monitor's frames
through the ring for data. When a monitor starts, ath12k opens the filter
of this ring for all frames of all networks and leaves out the TLV
offsets that rxdma_ring_sel_config() sets. Nothing restores either when
the monitor stops, so a station goes on with the filter of the monitor
until the firmware is restarted.

Send the normal configuration of the ring again.

Fixes: 4cd8b48f5d88 ("wifi: ath12k: add ring config for monitor mode on WCN7850")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/dp_htt.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/dp_htt.c b/drivers/net/wireless/ath/ath12k/dp_htt.c
index 25c1f915defde..acccc929a8697 100644
--- a/drivers/net/wireless/ath/ath12k/dp_htt.c
+++ b/drivers/net/wireless/ath/ath12k/dp_htt.c
@@ -1286,6 +1286,13 @@ int ath12k_dp_tx_htt_rx_monitor_mode_ring_config(struct ath12k *ar, bool reset)
 				return ret;
 			}
 		}
+	} else {
+		ret = ab->hw_params->hw_ops->rxdma_ring_sel_config(ab);
+		if (ret) {
+			ath12k_err(ab, "failed to restore filter of the rx buf ring %d\n",
+				   ret);
+			return ret;
+		}
 	}
 
 	for (i = 0; i < ab->hw_params->num_rxdma_per_pdev; i++) {
-- 
2.53.0

