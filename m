Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028517;
	b=g3xCkBlJg/Z7q/DWeuRwDg0rjugX5KLtnAXVs7NxMJZogzX0tbWNiTcSIT56Hpfgzs+p
	 35MI9v7tYH2g1a06xs7t5RaUfB8N1Gd/xGJObVG2rM/9CYhIoGRemkoUdJqvncmu7nbFN
	 4ZC8G5Jqc/t5e9/2d30Azg6AeiR7XMAKgJisq8q2f8FAlb5PCTkHbhvMO13xaMamSbtt5
	 z+RR0902yZKamPBhOKec2RduGrOXWMsUp48AdoDBTumWRZ+ctoUQKp0Pxqp9871vhldCu
	 Oq59bBAyULxm94gvC0n3/Kk8NTSmMcK35gcVKgPFmLfGQgfy/BZABJiyjM5+O/wGw6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=papphc+g4k1Ds3er1gNyzQkpuoHpbkbmvE8cZzGS52I=;
	b=V+gE9iRsya6j9Qvx0khWOOELM0EdHalulnMNTNXg+UbIha4E+wfLMEg42SbXrkz2Gx0Y
	 /Jv+Tuf+QHQ/sKFeaeNHOUFGrtlh6OFVdAAGlj/liBO7EfZvxxHp/SHyfnK221eeUEpdx
	 8qQbbBwLtHs7llRRhqYH9kd1RTBn2SXN6WiBLoeF2VguatD4UQsh80hjVRsgTmyIOs41W
	 JgmAOIPpWuAFDYG9tTHfZMNzNkFnlM9LqxIRwiM4cAj6SVCWxScAjHJlfMv1F3Eozj8Tw
	 Lw0Rul5V4c/sHgRTlWI7SgRs6rcctVAEFCb8+p08rHANddPr0uT/orNuMCmDhdvo+OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lMFXQPHV;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC4F60A2616
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CC4F60A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lMFXQPHV
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c56c8410f28so362789466b.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028516; x=1798633316; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=papphc+g4k1Ds3er1gNyzQkpuoHpbkbmvE8cZzGS52I=;
        b=lMFXQPHVcr6jWjnSpWwI88c0/hglaosyh331iZfS4Gzg93V2j7jYx7DgNak3ha7LWN
         3MoDt0I6R3/hkkYHhNVX9uV5m5SRBCe3f+5c/0CsgFgxhznn4VZs3AUDWoQpPsjbxYB8
         k11X4T14/HQGFrVoS8gprjBeaZ3aFuhsPBcBg+TAKbj5nNXIFYNDfdR6SL4BxverXtDO
         MrFC2FGhOhzOBCRQj/J7dIqReNq6+Vf5JJdvLXPm/EN3Y2x+bUdAS8sbgt/3KbB7ThS3
         luZELQLyD2kcUPjnB0nP0SB5/OoVt0lEaPoAm0WvmI99FS1bTKk/YiyHa6ViI/nXjrvN
         srdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028516; x=1798633316;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=papphc+g4k1Ds3er1gNyzQkpuoHpbkbmvE8cZzGS52I=;
        b=kYvRzeJwJLHUDyxhDw+5OSpnGnH7k3yfq+XdXivvwCAG57VNc1UOgIONydA9tIAitA
         2cr64tuYHDYa+kgVtk/9PyYUTzY7xvfDt7n7DwJbl0ZNNPzVBm/EMTCp5+RVWF38W0s0
         OBxDyLnSjTmre5A754MmqyoFOdvCEFtO2qkbBXTjJykZUQfokH4Fn/+brSjn0O2ZzSN3
         HtXdtSFmUsSr07+pNy4W2kipsvmRacqOwXylhfECJdbLKZE577mYputnYFRp5CSNYZ8R
         thN+R5sUYfcPQ7wHs43EW5Z6W2Z3mSHfi3oCHhoRPF6eNdwHv2kXaAwByh6Apqm8VYuo
         q0eg==
X-Forwarded-Encrypted: i=1; AL+hErHk2l63KT0Kld3oofPkUHtbc6uV9e8CcNFb7daOf5a8tYX4qHB5C1sPGd/5NoOMO5NexohOajULe96gWC4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA02imWcU/FB4vdJjq0sAmSyU8WlLHxk78gfyVkVl9pna90ssw
	pPV6U8EJTp+09DgsUKpdWyy6jWnUsBDvStQekT5YRGLBwbpvrDZEZxL/YI4XYyRgBA==
X-Gm-Gg: AZFdTZc1g91Xo4qPUJk07QUdy883voQDkZ323LonuaVUpOJXp2cE36nrJS+BdVdJ/SM
	DQPVIbNDcLmjs9QA7VS99Z1ilG3WLt336CMAxfuZMkqirkGDNzT96W3T+Tg7k7RRP8cs/dszJJd
	jaUq/ra0sbOLVY/XTlLvLlaUl2jUwO/w0Gtbw1MP+GLkXRaUoysc/eD0qFgZ9QKW1HJlmfnGN9J
	Oq9Q1esAGItc5P0JTrUNWDhisjrCiSj2hmVO9wR7F1P35Mllo77dNFBk9Dx06XEAI88igavM4n0
	MTir2IGMWajoXqLJbc2bnGEKl2m7rDqDsfBX6oAVatpbp4iQy534y1fiFU1lFe8RkzcDnot0UD7
	sXBwRCcfmzuggt1c4MzzEjaISF2aTbukHdI9JEtWeIq8bpWlISQW9mB80OtBG9jwshZx+y7r9Bh
	gvVrJ20TXWRv0bg2urOM5eaD74vX1F4c0fO0ihjQB1VDIzGgJBRRr461kPmOr9ls9qYkKyX6kG8
	FCYmidbUc3XbbuWJofdAztgQqXB9Embk0BP6d4gVk+Hm7vZUHFoTxVvQOzKXPjfcAI0A8yMBbHZ
	yBWE8Nd7RRNhCzZX7hIf26NuxBW34Vw//KWZzDLdoR35RCkM8y4ZyJ47jfgGPAWFtAnKzkRoPr0
	KP1qip/IaA+vWZjh8Gg/dPvHbkSO0m+L0hsJnNXPnU/NXABx5KTGjAyeFchxbxU50KwoliU6kAu
	uWAKtRFmlRM40hkpVoedFb3TMEV/IlI1OxEDCVEUBFkLHZdzRx0t6P8T8rDNNYbWkEyjJGht8Kj
	jM8sH1ZgrM8lVZvLtdHqKAtDmAJhQU9JppX16ezDRfDng4WYgzA8EhWeBXUPC6gU2dJ1ExUQiwn
	QsM4Cfjxa5Ctku7gtvXZQwoF1ZjpujT3hA==
X-Received: by 2002:a17:907:9495:b0:c59:9c9d:56c with SMTP id a640c23a62f3a-c59ea825a4emr401562766b.19.1798028515877;
        Wed, 23 Dec 2026 04:21:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.21.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:55 -0800 (PST)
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
Subject: [PATCH ath-next 00/12] wifi: ath11k, ath12k: HTT statistics fixes
Date: Wed, 23 Dec 2026 13:21:40 +0100
Message-ID: <cover.1798009677.git.julius@bairaktaris.de>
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
Message-ID: <20261223122140.YiyXtqF6LxuunxquWCbrdwYzSbtXtb8fNwn0MLhvMW0@z>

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

