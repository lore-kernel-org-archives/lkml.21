Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028828;
	b=dQOqryPSYJWjwsPtzu9xrGcKkXu+EeJRR8+GNdU5AiIWUQGVoLykqn4iRK4W5y7U8Uh4
	 zfw/RmfobhPhc6JuS+Ry8jUdWUAXUXY2k86mMrPcmGTgSZbvXeAc2L/6NjVeKP1MHr/QB
	 0l2f0Y3jtUcYCGnyhpsX9hMEhjvUAx5GQdnw0yNNX756vp8wNZb6VA6y0zIw8Hksgw6Zl
	 kRfzn7RYlcsKD80W5TtB/yIIImRKpGOyfXb4aI/c0lCdD+TFI4HoMQ8TpzACDG68bkVUb
	 l1rRuEBTNZSUqZSATaXn1joerukbIhutleNP3aVYRhsTu4mnhhi2jusOINwfhJmo3XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XXdBcyaw3TUs79KqxjVqtJ0aJKSrtvE+9Dej4Jtllok=;
	b=j4lY/bEnziEYdcZZ5BPuyBQjAi4ps2PUycBR7K7NIT7ZYma+huMVlN/XnDqpXFtZRj+E
	 aHZdRUZGucSnrDQWNOTzrideuURHrV86mfRB1YhwE4u17r6s7H9Ii3paNJo5uyrPRXNYv
	 IRIHSR2Bx9RqNNT7N1G3+t7jjCXjL1kWHssWgqo83dmX4blmxUf1LS1tjXv20vKBW73Kf
	 4CJ4j7/zNjpdCGY7sBoUZKRxWocYlMxE+cCSyI0q04gw5zpurMhJFXD9H9V6Ef9Jgqv20
	 /AGVCSppj68yV848YdLVLtKFXMBsqQzIW47G/wsO63e4ppcYquObRNTP85TpzHLm7RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wpqBHgFh;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B8F6606A692
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B8F6606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wpqBHgFh
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c598f0c533fso263537566b.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:27:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028827; x=1798633627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XXdBcyaw3TUs79KqxjVqtJ0aJKSrtvE+9Dej4Jtllok=;
        b=wpqBHgFh6WPEIER3b/+mP0NwW1AGBXNaTnVWljOcuv/hr7V5e2krj11j8SSmJPC2ma
         3r30n//5X3gMa+mshNQYHtao34kKorbVhbhQXcTdMnhlFJEFTUPpFMwpqJSJsExgJ0+K
         7unyF5X3aRI0rIFanUOgq7wqfyfahsoQ+sQK1Hn2PGwKGitAkL2mP4HNx642oHh1EJIe
         ZBIOy4jXWPOdWNTP4xjsLxujHqmwYK00Do7fqGn+6ovplToFRd65qTYMzVjsFsxcWv7P
         VP+ntcSza3ENuI74+LDKjF9flobSyA5Q2tGFrUS2M3tS7zk9mhWtYezleHbpKqUzGCp2
         L7JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028827; x=1798633627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XXdBcyaw3TUs79KqxjVqtJ0aJKSrtvE+9Dej4Jtllok=;
        b=VO9la2pVpYGr7bamDAO6dRxeuJ0n6pkRzciU3HmmErPxaeeZ2pQTLFTGHxxHB9By7u
         HAlfCF5MDCHPTCIcV+3OdQzw+BeYwkW8pSr6Tei4UzQ2LlwYpWw+I6UDyHwrmX0XCFCd
         pmwidPoq5AUSsQAylQzeg684S7SEpt9WJm39NLaeIBlvFR6caJw9UCEOs7Zk1LuuKVYr
         NL4DSMh3gzO5ffwO8xq4Wg6HtgD/IK2iHn0kOWOgNxwxZ7d+69YKWautYpwlHjUEdSjw
         hurkuCwi18RnoP7cR4t+mTf3aTsIF+mGDXAK6u/UDIib3yexL9dHP0H2oK8puKGgpPcQ
         tuqA==
X-Forwarded-Encrypted: i=1; AL+hErF5093C28WUE3rTkZ8I28UahbfajlgGnQA2krr7DDy4GIc/uHOM1unoq8HvJPN22je/+QpyRczPNTlqcUM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkJGJNslXeEJN+PXQQV09eAHQePRhHN2b+dkRDYRsXSMIKmcFk
	LWDTAMPDfEobA3rLsNVVc7CHRiFNYQzDlvElOUpkJ9eAGRG+MJTLGqZ7jsk33/eXIw==
X-Gm-Gg: AZFdTZekolUlDAmDdgNIrsKlvv9D/wdu33aMgP/6zAswqgdrEk7voMMYWEWwmM75ds4
	8kv9U9ZJdoHDaeUEiFih3F77tEvhw0humf/aKLLmXOHT8QbrCQda0deQFU58OvAMSjCfYVewm7D
	Diq7AMC0QZO7f9xeu5YbpGk+G79wNB4uIcgst9plsRxaoAkvHH2FUEaHrhrl9R5X8iFdyU8xekN
	QePO3T/+6CqbngmAACTwQoZv/Em4+rDa4jAvy9pVL3pOVKX46UnIfDz9RZ4eE66rg9td/9QDvc0
	OTq+y4eEJ1CkeEQralbh+cUWGQadkbfQlPBKXqVBOXT+KGqZY/h9PJdxF37eGJUGikZOo1dZEmK
	+8yXmgcvISpJyJa5LAf4Be4ADDiXBhVDKY86HLPfBRqJnVHclBYaJ1IpFUFP2XfsW7KXq6rCVBo
	bEfI0nxQrdWys9FzvYEU/euFtESbKFO6pMEEowCCtVi4xlWVuwxl6OWlyHIwa0ty1Bqhak/0K/J
	Jv2ppZ+xSskmHaYmuZBCpe/C93kESiqri5yYQV85qV/M+KqBTczW0MihT5KVcSJa5qozdUQ8w2u
	lVV9EPckJ1cjVJ1hr/XbRxHT94MsFA+0f23O6BdAXtQz1GPWIDzSz3ckcmHRyUMah3hLUxVb52I
	+B+8HkcpJ28TqS1k/cViHQdwyT8jjVqR1DW9DTI6lrl0M3P/yrnoF/heJvaXZ02JBTxSNnT8g1W
	LRi2Woml+2IN7XLgPFmpGN7awuMdXLd0TWkeDPiDotcXmtDg74b7S6Tg4d4Gq1CzT9PNTUjaAXg
	jhFGIjQJ3HEPGSWpDQujvHKC8MvC2LzvJ2ElKgzTNQgufUKp2aNBGxRA93rtM6ADqqBi+BWnKHC
	lYmw7hXsMWy1TqrhulIv+ouqsf401nw+bpl/auSPNOtoKV1JmF0Aj2I=
X-Received: by 2002:a17:907:968c:b0:c59:8e1a:c12f with SMTP id a640c23a62f3a-c59ea8111c1mr384623266b.22.1798028826857;
        Wed, 23 Dec 2026 04:27:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:06 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 02/12] wifi: ath12k: count the header in the length check of the HTT stats
Date: Wed, 23 Dec 2026 13:26:52 +0100
Message-ID: <7facf4843871bc3e66a658f98b8ded8887ab55d6.1798028779.git.julius@bairaktaris.de>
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

ath12k_debugfs_htt_ext_stats_handler() compares the length of the TLVs
with the length of the whole message. The TLVs start behind the header,
so a length between the two is accepted and the parser reads up to
sizeof(struct ath12k_htt_extd_stats_msg) bytes past the end of the skb.

Fixes: ad201b35d3ec ("wifi: ath12k: Add htt_stats_dump file ops support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
index f84f1828275af..727f43f7614bf 100644
--- a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
@@ -6145,7 +6145,7 @@ void ath12k_debugfs_htt_ext_stats_handler(struct ath12k_base *ab,
 	spin_unlock_bh(&ar->data_lock);
 
 	len = u32_get_bits(stats_info, ATH12K_HTT_T2H_EXT_STATS_INFO1_LENGTH);
-	if (len > skb->len) {
+	if (struct_size(msg, data, len) > skb->len) {
 		ath12k_warn(ab, "invalid length %d for HTT stats", len);
 		goto exit;
 	}
-- 
2.53.0

