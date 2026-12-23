Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028837;
	b=aegD3HdNqkGGDKSCwVnU/OJBjhwFJ2Ct1ou8qVXZwxKpTvde1GGd3G0IRPkeo/BmcLn9
	 buyOoxN8CGxm9v4Psj42Vd09QcN73f0UJ8u5oqURE2rzTdVmTbiy0olfwoMYGoiwh6A3t
	 9ckuSGL+nxus4680FcKmSGQyIEYWZyA7qrxhPlu8sRQAddBiDnP9/+a64Y0r978M9eFKo
	 1XogK+Jki1ZzSGzS2qiCm88X1gVp/VqYZ0ud2jk7ACrdD0+wJzur/COf26lugEYl8u6N2
	 xwC4MZdqIabYklytSvSfL1L9k2ONbTDK8YjyuB4tDJF+6YGD5D2k8gZHadwjMQnu/Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=;
	b=PaojXxk+AG+lRPyrnozuKuya5Kodar03se5nfzRFVIFfj2KXmYOblH2N7oVIZc5qy8uc
	 v5PfMzX4uvHDpP5pyuL9LJM4Y0GmXIi/zW74+JkQo4NOEKPZS9oBvTsLSUvABve4C3ey1
	 wjbnR9z3FwuD+/074K1FFXMW5+/xZW7zPCuhOEC9ASzstrblrUyoeIK1BxuKJXYkJJas8
	 ptdYiwqlg0A+4l4Mttjm+Fq8fKFpRXWrs91UfQSsJ9fTl01OAC97bOVeXxL+uVWeuOPsH
	 d9IIfnh29Jfo+NzG5H/9X8Pj4S60/FxADzlyvqDmTgpmK3ZkTvcw7BMqQL1AvV7G+4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=JPmPxghj;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3887606A693
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3887606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=JPmPxghj
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c50aaad19fbso216645866b.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028835; x=1798633635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=;
        b=JPmPxghjnKDVBN0NxuyumjEXotRbZoPnq9Ix1qcfYJFz7ieg5Qal1R0pHf+4PFuVun
         onLda6usERrdRR45m4wHzYDtw6wr/35QE6lG6AhYa8bro845huryMGDr268oIAt3eWIl
         LB7swEyipFtn/q9E0t0FXG8YXe4ukhU7G/8XuZQgW9oshPHa8tm4rsa336nHIS86oP7W
         G8f+4g9F9DXkVymFDwvoONwkaPMaCoKCfXeG+YRsI0OvbGUFO7OuaC/Kso4LGWEt25dd
         mandyYI5rH6dmsu/fKdW0w74ISg3QAfs/x2dgsedKCDj8vCEvbD2yVglx0n2J5DZa9Rm
         9oqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028835; x=1798633635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=;
        b=WiYPVj8Xno/IlUH0wa11vmrXT3/ixQZ76gFf5aJAsMiGaH/JZKBAWjPR6VvOs753fG
         BDLGqELLF6DGShvqHI8EhfXicDSzEhwZrUabAvKaKzoBdA5nYUdpOiXNTPV0s2UHlfls
         bxsxSH06Cm3Q1YWfmm+qtr3FlIYCtemE9y+kYpb5jk6+5bSVbe0OZPL2h9VFYgZkdX8p
         pbjvyy1IEZq2bKMoZSH5gCurJAJk1gHOGA3hipVABSdIVrDahvsuPsDEzV8YdAPQ2fNC
         TgpBEx5WA6ur8Ek/rr+sAO64ukGubJEv5nygY4YjfVUKQi/lPQC7BN2+mDL8bCsbwXXr
         lUkA==
X-Forwarded-Encrypted: i=1; AL+hErEX0DmgCJfj7jt5D54Qy5HeEJmmT3wwxmjpDB7g0UEBIBN/7lJMygkCl+sUk6vtplEMJXf6oBmb8nP9xhE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgAFLlojtex++8eXuQ2AR6H2Q3xCfD1bwKX9OmIVSGFTsXmAbA
	53IIOzzcS3IvAICjLvRnYAVbVDi33zr+dFWcM5r/deS1m+/Az/tq8d25eOGUIGbtWA==
X-Gm-Gg: AZFdTZeXcvQmKZxoMll3LBNIu5ZYm0VHblelGXBwNNNRnWNbVki5HEiIQNygKnS5hsA
	Dfto84pAKOxPC3/In+GWJx2+cw5NA6JhjjD0Ras2ttBy3bJhLfSjeVth3LK6oGk8bjRBClP1CNF
	k6R0+ydNeSRWCl+Ka6Ot75IRxCLzswUYAmbT0BEItmQyOQAJP6fNhYkdmaFyJtUFqjohadoU6B3
	O1+46Uh2/xPcJvyAkVmnlrx2E/ULDHuiMxEFbDBUGYjlP8M/HzoWy+brNzCYg/1IgABOrcERoXV
	7DmMynhDKgLt/I61jKMgZ5SM8tXhrFGAqg2Nb73zBJFhR6QfZ16QMfDE3xvegVf95otQ8nCjFpZ
	L0P8IT8Y3HIrkBCmxXKVxIpSbqoYS1PDRiRi3U/vRTnVlLmciejBApyKtiBg/eSn81lOSDeNkC3
	mEV7LOhJ5aH2S0uzfnF4D0buqytIREdYGzCDxfBvgyL4EtfbkcN8NIQ8oO8AUZQKbiyXCJEHotQ
	HNzp83OwmXud8HO6xPPzWxot2I+fefbWLdVDr9CnrUHZS9WXTsm+wiAGkfUvT2wKUbRzEpIWLWw
	4+23yYWeybUWZ0omF6j6bz5flRNhbgpmrJbeSM5h+EtjNp/Grn7lA4AFydzoAvD08eZD078mZLw
	2/JAyq5e+nNHH0iFtGqFOW0OtjhRkNccGMX6ctAG8qw7xku1fdRsP15zh/zzHZUKG4LQQARI01b
	4TR1+mya2acMiNDBP9aHeg5SMuUcHUXyBvEuqPMTzbBH/oNcEL5YTEKIyuyRPukwYqAlXGh7wYZ
	yYxCYe4ebXHs6MrIt2n63koi4i5q/ApmZ5mFEzmXnYdinBI+0LNACJi/ofoUP64oA6dpp1ykCP2
	AK9/ym3PANARKGW6FvfWZz528Tt06QKuIw==
X-Received: by 2002:a17:907:94c8:b0:c51:24eb:e5ed with SMTP id a640c23a62f3a-c59ea946c5bmr367565966b.42.1798028835136;
        Wed, 23 Dec 2026 04:27:15 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:14 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 09/12] wifi: ath11k: trace the whole packet log message
Date: Wed, 23 Dec 2026 13:26:59 +0100
Message-ID: <8dd298de668210e963e98745e82ca392f865e6fa.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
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

An HTT packet log message is a 4-byte HTT header and then the packet log
header with the log. ath11k_htt_pktlog() looks for the packet log header
at the start of the message. What it takes for the size of the log is
the number of missed entries, so the trace event usually has no data.
When entries were missed it has that many bytes, which can be more than
the message holds.

Trace all that follows the HTT header, as ath10k does.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/debugfs.h | 10 ----------
 drivers/net/wireless/ath/ath11k/dp_rx.c   |  6 ++++--
 2 files changed, 4 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs.h b/drivers/net/wireless/ath/ath11k/debugfs.h
index 859071938a655..d0b0b53c28ddb 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs.h
+++ b/drivers/net/wireless/ath/ath11k/debugfs.h
@@ -88,16 +88,6 @@ struct debug_htt_stats_req {
 	u8 buf[];
 };
 
-struct ath_pktlog_hdr {
-	u16 flags;
-	u16 missed_cnt;
-	u16 log_type;
-	u16 size;
-	u32 timestamp;
-	u32 type_specific_data;
-	u8 payload[];
-};
-
 #define ATH11K_HTT_PEER_STATS_RESET BIT(16)
 
 #define ATH11K_HTT_STATS_BUF_SIZE (1024 * 512)
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index c361472fd40a3..d3d812408b9cf 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1616,10 +1616,12 @@ static int ath11k_htt_pull_ppdu_stats(struct ath11k_base *ab,
 static void ath11k_htt_pktlog(struct ath11k_base *ab, struct sk_buff *skb)
 {
 	struct htt_pktlog_msg *data = (struct htt_pktlog_msg *)skb->data;
-	struct ath_pktlog_hdr *hdr = (struct ath_pktlog_hdr *)data;
 	struct ath11k *ar;
 	u8 pdev_id;
 
+	if (skb->len < sizeof(*data))
+		return;
+
 	pdev_id = FIELD_GET(HTT_T2H_PPDU_STATS_INFO_PDEV_ID, data->hdr);
 
 	rcu_read_lock();
@@ -1630,7 +1632,7 @@ static void ath11k_htt_pktlog(struct ath11k_base *ab, struct sk_buff *skb)
 		goto out;
 	}
 
-	trace_ath11k_htt_pktlog(ar, data->payload, hdr->size,
+	trace_ath11k_htt_pktlog(ar, data->payload, skb->len - sizeof(*data),
 				ar->ab->pktlog_defs_checksum);
 
 out:
-- 
2.53.0

