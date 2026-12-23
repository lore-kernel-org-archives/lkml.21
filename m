Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994864;
	b=kyFkn0cWZZdO2j9w/diM2x/mHPTwMvUEBgXOmkSccUOfPUCCqK+TvjNqEE3AVICLt9Mr
	 ocmPsAqbYKSFPiak9VIEN9FQrUWgqZgwvfg4tlqdaDxbbC4k5OWsHL7NK3Vg++LydXox1
	 JJBZ0bh20GiicPkP0a/c4SnwAtECOuUQ2jr+FtPP//WUOri1jwxCWBkrOs2Da/xyTPWlQ
	 uLBr3+e35hEI/E1zu07ziMLYyUrDWDProngMXubhwJlGcYG5br/QIggQVk3wiluwv83P9
	 NRklRWoUvZgTvE1kEmTbJK47/s5DIa7li8JgevslkZNUCQCVi3lsQk0bHTovvGKPgug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g90RI17Dk1IDYl8Fk9WyOm7S8V/g5hscWgZb0v+she4=;
	b=nzQHJLgLjIhxriQL9k9PebqzIONEbMDQHpjzsEkgBzVMobgwPcSmteu3j4KwSftPWgjb
	 /L3pgoIxKlcoVl13sChNdCvOk8hGCPXah/dZrIuyrR25UqP71rfVF1/fVWyhp14e3VF/b
	 TXrvJQR9g2bsH4Ayciq2wRAoBaSseRnWxlNYEUaofbUW35NJc3zjiJgXrqXf9ohP9l+5S
	 y/uvBIDIYMql36xuYqGsUqqGHd/4yGEE70ln8x+CkQchiR3UYin9quv0BFvknH9T5XiQ/
	 9lJfHSao27Rr+vffhQDhEataQ6i38aJiz2IwcCGroKOle06yRKVQaZ8++I530iJAWRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=V0DlE5vs;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 415D6606A6B3
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 415D6606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=V0DlE5vs
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c559e9bf774so190148266b.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994863; x=1798599663; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g90RI17Dk1IDYl8Fk9WyOm7S8V/g5hscWgZb0v+she4=;
        b=V0DlE5vsmioyXPTuKScnX68p6qCzSoLNlhlhI984Cl6HKPk91AgGmYYcXf2m+lP7tk
         SvYR+SSX1VRq0yN1/BJo1+LFad12zayURj4182SU0+9i8MMu+5zy1hVQBjvmGjdV3hbE
         nkkwAdDp2ZNb+20E1gZuDNlp9BqhncOEY34GVumRUmEwF0XUu4mPt4Nw1EykdXX1RZAs
         K91VfZcdbCC+B73hZ3S9ZmN//B30ORsBX3PJ8O0MLLzqdz1yC+jTnZ6shZXZMHyOF7DA
         BsV0Xsgy+ydRMvfqp1JYQU28KAx74KLCefMuSGl1cdGhcP77vJGrRb8B0thLGEV+R3KL
         Ucwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994863; x=1798599663;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g90RI17Dk1IDYl8Fk9WyOm7S8V/g5hscWgZb0v+she4=;
        b=MSY1ZkQ8/vW8N2lH8Geu5Hxi6jyqLCxJctAvw+nfnFSmvWIKZ23OCXQ9c6vLRLrWt4
         EzL3WD08wP9M1e0TgjDD46JId6AJDurxLMMvIkAoJHxdZ3RbVA2mIlSo1HdQw9lPR+GE
         j0XTkLjsmQB6oeBFOf/DDFutrWgcUvklBqPesKF/sj+ztB60aNeLzaGFge1gsFe/18gy
         3gISh6wg5cX80CR0x0CwPh56DJgAu6lmpsqzVce4C3xGjLSL7iNlEbJCHC/a2P34To5o
         3qecxSu1g3wWq5+7cyXNd7g1KF9Blk7/CLsBgfIb4bWzTeCPszlY4e4eA+FWtz97sH/P
         z5Xg==
X-Forwarded-Encrypted: i=1; AL+hErGiv4KGDkjXx0ek+0rHUv8Y2st7MhOFiIJBqwJ03qyvCoi2SmHCCWsFk+D4AGg64TDZTxPEZqPZBrFMWTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGz1DcjapP58GuxwtDwpq6OtCjRTR6UoSPhWU7fGC2maLXbot30
	k8vJhXuyb0AWGuW88fiRoftQ/2BjwuIMuYq4zHPj8M6uO72yJMVbtemSwax+Z0+O3Q==
X-Gm-Gg: AZFdTZeGrOAA7rqO0VzGfZatY5yhhLSlus/WyEGgRSbntYZn8XuDAOKvrqWqhqtAqOs
	/AbXgE+4Sy2WF6eenrZf/mjHO5owh/RcHeMeE1WGPSO/ATdjx1Tj1krovrMOuA9zFjruGVaD8c+
	//ez54rqR0gse6x170z57+CVbbldmUK5/56Ao+qNvXoKkkKSublLtWSdy4YXfZzxjDy3QUuAkZF
	yAzg1qKRe48V7vIsSzFY9Pb74rCGuFAyuTtwAGEuhOq3YhVzxgA5NJfMcJAWSmBE2O6lMqNghV5
	XLkfbf++IwIUjRCf2hVbSaBi77Ny8HgLstspQWnadCiBiL6umvWu4peKSq9g1nOCootyfmjqe7P
	SeHVfDdEqHSdM95XttH8JhH3n9qQZYsK9sLFH9oPedLxYCYa2ipNOnRowPFoEfbvGkX/JNiHPOw
	glyTxkGNAPsgh4kjDslOp2DisZJd7ReEAJgMFByupg69+hFRcsH7eUthsSTUTby/B4+i6G35dB1
	JUWYFngiOD6UUPTo4ye/aCnkOUaq2+29eHTKnxleXfaNdXCZDUbQk7FJrq3/y3m6ryDLtJDLMGg
	Lz9NNu6PgPTLVPDYnsGl/aKb933zqeYVNPWYIMak2FKwMk1JmQn71MsW+42+JQ2e5yBBWtu/Y8H
	ZWO6M3h4jr6S3ysmNMITbdSdUM2HHRzdPgaEs+QojboiRLieRQd3QLVT9JOL0NPOBr4BgIVjs4Q
	GM0vAyeiSxUGRsnltS19WFkBwY4e/ll96X6Ldoik+AEJrbe6dcRf64PQkByPvoLdn24idvKn/mN
	AELHBxWxZTT2PqDUhyZmevAMVEDMNjMIqGv3NQVGr9G0rnL61eIA91dPLWwQ0PxPhVBnOrBKC7I
	6XHkmdvvHX2rIVo9ssiMWRw/RMRXcC1dEw==
X-Received: by 2002:a17:907:3f09:b0:c55:416a:a906 with SMTP id a640c23a62f3a-c59ea804372mr242256866b.18.1797994862573;
        Tue, 22 Dec 2026 19:01:02 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:01 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next v5 04/15] wifi: ath11k: clear the crypto flags of the receive status for each MSDU
Date: Wed, 23 Dec 2026 04:00:38 +0100
Message-ID: <17dd5d8aa5cba7395b13176c608af28eb057a85c.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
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

ath11k uses one ieee80211_rx_status for all MSDUs of a REO reap, and does
not clear RX_FLAG_MIC_STRIPPED, RX_FLAG_ICV_STRIPPED and
RX_FLAG_PN_VALIDATED in between. A group-addressed MSDU behind a unicast
one would reach mac80211 with RX_FLAG_PN_VALIDATED, although the hardware
checks the PN of unicast frames only, and mac80211 would skip the replay
check.

IPQ8074 with firmware WLAN.HK.2.12-01460 is not affected: it releases
group-addressed MSDUs through the REO error path, where each of them gets a
status of its own.

Clear the three flags with the others.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index c5ba68a233522..b1d39120b428f 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2384,7 +2384,10 @@ static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 			     RX_FLAG_MMIC_ERROR |
 			     RX_FLAG_DECRYPTED |
 			     RX_FLAG_IV_STRIPPED |
-			     RX_FLAG_MMIC_STRIPPED);
+			     RX_FLAG_MMIC_STRIPPED |
+			     RX_FLAG_MIC_STRIPPED |
+			     RX_FLAG_ICV_STRIPPED |
+			     RX_FLAG_PN_VALIDATED);
 
 	if (err_bitmap & DP_RX_MPDU_ERR_FCS)
 		rx_status->flag |= RX_FLAG_FAILED_FCS_CRC;
-- 
2.53.0

