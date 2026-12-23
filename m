Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028826;
	b=DUyS98ypk18UCDbUWyEdcXF3cX7YGmxfFIok1//u49WbASDtclQ6vEQSeKSSrp2tOEam
	 jgdi/SWOkndfRraiLb9A3QTgkXWKXR7JtJ47slbqIi9lkG0lKo0gCvzbnxi/lVjkr42gg
	 nP4DYT5MpEQCMAm+JJ4r/qIwNc9M9JlN2cVjCBagxp2T513t8rx+m6GL0v6w0EcpEhFg0
	 GJQCIWZQWI3+l+/9vWwtxTpaNJsUUws7ynebMQwFqKB2yLcDRCaSusVLnAjAkz/ko2z2q
	 /uFY6zPqzBlmNtOE/6snn+xglM3iZhtSMCkMDyIzBg2RVsBhkKuPzPvGzKH0wvbAQGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5k/+FRWqIZCiIRk5k09y4QEX85/nuTZWZvjHXqOf9Lg=;
	b=LbRDM4Mfnh1NpTEb4qEmH1bhdP+RWgebtn+8+90ug4NpTHnTV3dJdcvs1qBFpYvk5dOT
	 hxUkxGu5qMkyfeUlWVG5xnQr4dDDrmuX60IHdF6FA76nh5Pil2G/0LJ0N+AKAzs1KYv7R
	 vFwTUHZP0Lj1Nr06vrijvDvLtd5b6GshjgzDcNe2CjxOay+MdFAbJZ10ZogR8j9sLmno7
	 WGm78cKg6ZLY7SmPSayddki869btf2bOMZILitJA2jHOq1QtnH7gZafbJG/BWqjiX2k8T
	 9bmryEhud3x2KVEqMZ4BoWMnbmUlFq67deynwoCOA9U3X1bio/1ihrijdu1wQojOUcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HVtY6eEX;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1DFE606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:27:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1DFE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HVtY6eEX
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5552e47aa3so252090666b.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:27:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028824; x=1798633624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5k/+FRWqIZCiIRk5k09y4QEX85/nuTZWZvjHXqOf9Lg=;
        b=HVtY6eEXOb4e4CI/BSs/Cka0gc+RqqnTqwfU17w630cRt3HAX8sy1vQgeq9KzgZi9O
         uxMWBhMZjJofyJwMVN6xhALj6oitBbXhlsoxMPn901QUTcRy/1pD/puAPIQOrIrCHPWz
         syXdRyTWhT2/f8pmnVez+/zY1r8Ht6FzsdvF5rtRxWGJ6kH4DyI0Tm1PWqXJmMKC4JsQ
         075hH3xB+3A0eXORXWXuZnjNjh/ioG4qQZFNChcYDpM4r6A4Le8o61OldwsS63aP/c1f
         WC7c99IuLOUmy6ZpJPHiKKvVc2Lg/5b7IzpXd0pe/h1KuMH7kSH7s92ep3M8cAV21tKh
         EDmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028824; x=1798633624;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5k/+FRWqIZCiIRk5k09y4QEX85/nuTZWZvjHXqOf9Lg=;
        b=Ip5K2/C9EpRi7PD3p3HdFkt+s/hxwpRXxv+0XPtQq5jrFo31zJIStUgYJxiNKmMKB9
         +s8hhAjc8lIDSgvaPTQjsSkXFjUD6H8OWhCMZZb0Szb8fmGv9NUQApRLgPlSaiYtcZZa
         5G59sRVdSOu4iNXRR9EKWwBGff5rt2dV7BGwyMvl6gafYQWbLPSkkaXGR3S7cAB50cho
         hu9B1jMp4xwf7VZAEKew0DeseYgWYc8QxysZxLQre31DjM/C/bCutm76VfS+b3dUNER6
         gV86J/hn83AIJDVpMpUIuv+LqaCSnxY8IkGkMpZWcUz5VSYqYpKrAsFRLFmHm3YDy21f
         Tvww==
X-Forwarded-Encrypted: i=1; AL+hErFf53tBFHJGDVXF6Fkr7XzxUqZ/FxKzdCqvtE5Xf+PnR+KFRRKvgKbJ3mCwAC+ndNIQo6pubJ8e74bK7zc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5bo3RSeoexKCuDq/sxzJycRhFWJS2srMtqZ0esSUvLw6eEB1P
	tyY1mPmruXpPCj9pDxgMxBib8sib+wxqYoV+5X0VOTphf4Pap4KwgKN7oFx2klTPqw==
X-Gm-Gg: AZFdTZdOW3/uTL/ZntrKwbaXc011aYYdHd1CLTsGfyRMnpo/b0WO4G08LtuKpkzG7xb
	S0Lj6LPk99POytZsy5AhmrohSYT+fVrpdezsssDh1shmBNYeU0shUZ3p8fk+EKkJ+jv6mj1ZHP3
	8aeacQXOK2Pj1uBowYngTMRbnkcCxjHqoMHJ+FnkteKNKxjPk00vtFCE6GCGi8TaRpEALQlAid9
	6xkhEFNtZMdieHLbP9J4LIIa5wUhMv+lIy26KEYlVyVS0C6q5UpJSrHhJn4b2jccF1DN6FHZEFs
	qnyzOzy7kMjoclcf2IVyS05J3Z0UoFEkaVIYIpjYmCyNpHbhjkwGriizFWAYkn0j9fb/i+vpFCK
	7r60cWWFZyD2ACNrUpAZgh+I45Khq+AJbQ1lxhCurXyBGhoPdbV+HXr5VNwa96+Q9MlPI9fQTeN
	aXGD0ijg+guXN6fb6HOHL5XAl7U6kiExfn+wB1Dm/NvcHbyqya7YtiYM3TbIiukeFzCdX8f1DeY
	fuESMrNeJ2qcsZpshntKC5eVcnpsHITxuFP8uGC92i3xb2sU3ZQp9OoxjZKlZpLViKe0Xsp+6JF
	Dw1OP2rVvKmBhPOxikpfDtUfZMm+m6t1m9ip6EhLkeALEb/mUCgBho1QzpLkZqbu+JAJmprEzA5
	UIOxaxSSuVL45TkJYo+CR2wW4VI2Ijg/N7v7Q++rUzeTAlGcisbx/0fZWH/GMRWX4iChttLrUAP
	8TbaffGMkjNpZ4WebcaoIS0c/uSNDpQSD9r8StuqvUwX/x0RixfSiYyg+S5fKp/jfkJyZjSUgGv
	YQ6oeI+I+OV1MiYg5Vn92faiDbyKTkxrGV8uB4sJsb7EQPmMreztgzbkELpeJAItF5dDIZOM8Pv
	u8dE7d3IjYAbdLtNBOz2nPbrkJ7hvUZczw==
X-Received: by 2002:a17:907:3f8d:b0:c55:f01a:d12 with SMTP id a640c23a62f3a-c59ea829f2bmr384397966b.30.1798028824006;
        Wed, 23 Dec 2026 04:27:04 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:03 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Dinesh Karthikeyan <quic_dinek@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Roopni Devanathan <quic_rdevanat@quicinc.com>,
	Sidhanta Sahu <quic_sidhanta@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Goran Sustek <gsustek@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next RESEND 00/12] wifi: ath11k, ath12k: HTT statistics fixes
Date: Wed, 23 Dec 2026 13:26:50 +0100
Message-ID: <cover.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

Resent without changes. The first cover letter had the Message-ID of
another series, and patchwork split this one into single patches. Please
ignore the first posting.

Fixes for the statistics and packet log messages of the firmware. I found
them in a code review with an LLM (Claude), while adding more statistics.

3/12 and 4/12 fix a use-after-free when the firmware answers a statistics
request after three seconds. 5/12 to 12/12 correct what is shown.

1/12 and 2/12 check the length the firmware gives. They are hardening: I
know of no firmware that sends a wrong one, except that the one of the
IPQ8074 counts four bytes too many for a control frame, which 1/12 allows.

On IPQ8074 hw2.0 with WLAN.HK.2.12-01460, 26 statistics types give an
answer, and none of them trips the new length checks. A reset of type 37
no longer clears type 5.

The ath12k half of 5/12 is posted by Goran Sustek:
https://lore.kernel.org/r/20261111204823.88785-1-gsustek@gmail.com

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (12):
  wifi: ath11k: check the payload length of HTT statistics messages
  wifi: ath12k: count the header in the length check of the HTT stats
  wifi: ath11k: fix use-after-free of the HTT stats request
  wifi: ath12k: fix use-after-free of the HTT stats request
  wifi: ath11k: count the last user of a full MU PPDU
  wifi: ath11k: reset the HTT stats types above 31
  wifi: ath11k: print the sent management frames in the peer stats
  wifi: ath12k: print the probing count of the DL OFDMA scheduler
  wifi: ath11k: trace the whole packet log message
  wifi: ath11k: trace the whole PPDU statistics message
  wifi: ath11k: print vdev and parameter in the right order
  wifi: ath12k: print vdev and parameter in the right order

 drivers/net/wireless/ath/ath11k/debugfs.h     | 10 ---
 .../wireless/ath/ath11k/debugfs_htt_stats.c   | 82 ++++++++++---------
 .../wireless/ath/ath11k/debugfs_htt_stats.h   |  6 +-
 drivers/net/wireless/ath/ath11k/debugfs_sta.c | 11 +--
 drivers/net/wireless/ath/ath11k/dp_rx.c       | 19 +++--
 drivers/net/wireless/ath/ath11k/mac.c         |  2 +-
 .../wireless/ath/ath12k/debugfs_htt_stats.c   | 79 +++++++++---------
 drivers/net/wireless/ath/ath12k/mac.c         |  2 +-
 8 files changed, 102 insertions(+), 109 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

