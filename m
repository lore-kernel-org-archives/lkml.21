Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028527;
	b=qG8odO7fdHRUV+yDb8v6MaLD7IvoWUCbjoCqPOrvANTj4IWxWqHVV4nqBOIjzOqOKqNH
	 DZpCnBuZ1jBQxp4e5kiz9UXXH3B+i+IhqXQQnbQPjbpUJV44j5GEIv0oquYRgT0kCtwet
	 uikKRMgk9RKTq6DtsU6yp5wGI/ezUSrJWMsxiE4/0rY9GHOBdGNB2uJntWssyBQAnrbAy
	 PXtz6HVZJ/X8ebMD+tfOHr/e+ZjBffs7vNzRF139ARbFH5lGmT7WYOlL7+CxBORrwdR21
	 n9YkE/DYQu09xZQUJQPToqBppJkT+C6uwoX7+jOESWT3JB8GKWxcJgjI7wq1YqfZXhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=;
	b=tihFCy3O82C2JChmy38qwwa2JdOYTca/1YD6/tCd09vKvPDUCpiQsGK+mf9VALQXchpD
	 oO2GCcmxLliQFiU8bEiOghNnT0UiDu9RTonOjCaVKBTKYY0s7YqX2nqgDQe13inpTj6t/
	 REsPTxYY9no3Kuqj1xtD/h2Zc5UMmWBtqL0hJP/tY0FidN6+RiIT5Hwp4eDcfAMxA+3dV
	 Kt8YoJ6V3xsJFmTHOjx16zxMQkc2VyfiN9Ot5m2YZ6PBKxC5t6uzT+AvHsWmNSUQvhCYc
	 sgI76boc8DNuD0FM64DptebidrdvGvwOZtTY1VubGDD49g9z52jksO7lOHSLPLMj+uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yCBkxj22;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CCFE60A6F63
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CCFE60A6F63
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yCBkxj22
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c559e9bf774so239589066b.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028525; x=1798633325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=;
        b=yCBkxj22fdJ1CDRILayR8lhF0zngtEUT0u7/w8YFufTGLE7M4rrmG9/3/w6+//NEom
         NsGL16kRqGo/UDOEfWUIqopQ3tB6fl5XO9i97YhjEjR4JIzwJpasbsHFc0/s8MlUSa0c
         Y6JwJOM9FHWF/3sGHanTdkS8pjQAMd0ZoQvkKqmp7lWQ/Xq6+I+yELyGklCRXFvo8FGM
         0fUt9wgQb7Qyuw/5/ipYwdK6o2/OkGHJAYyJRyxGbL1Gj9rMrISPmfcYbG1duZL3hTm1
         0sbj025TmkaKHfiIRWD59P+/9f1pCEiyqjSPCUKskUS1hJGNwUUf+WDhAGOo+INB/xZP
         hfyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028525; x=1798633325;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=;
        b=geLIymaPrd9hHHov7gqnyrgNA8wDTRpEdSACekJnDDQyDsozWCqrV8JkYmylGRFAnT
         dbxtyi+ktCnNx4LJF0RWF8IF219vO66GguPSzCt3DLRqLdjGrUrf6XIqpFHurUoZ+zhn
         UyS3+vNoVGPhxPEPQHl3BKXxQP1Dfv5iftMl1bUO0udnPyIw1B7fi2zJri8Byk+3nLzW
         +6Mdm7pUGa0R6hYFMoz93wwFQ2f2PvB3Z2Ox7JktwBGwz6e3QkEeDRM1S8UetWCLwttc
         XBUlyubc2dDjCuFE1u+2FM3RmI5qGvu/BLRXM5gvXY8R2mR3AKzGHCvr1D2O2aQOgw3x
         4u+w==
X-Forwarded-Encrypted: i=1; AL+hErFURBm4okrFF1YTepwvA0J6pdvKvILyMIZ0dnIjRpCeSfa/S5jNEbIo7hyOA6CmEjTPHpO6O0tmHaF5rYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGv0cOh1xuX7jiIAGPnzb2WXe0pfbbBxsYs2Dc6fkXx6RcYPCLq
	hd7XnQi62aVjnttXJSnL37hcSZwmdTjGuRgghOWw8ChiWtX4X4n8r6fynrlIAT9FSw==
X-Gm-Gg: AZFdTZeyTX68V4HCG1zYEtZHkKG6x4O0zftjpup9tfSL01FnAfonIRhHDRBMybTJb7t
	sYi7RbsU5Q2LUqDFyNPz0mTdmM1LCl0y18JPB/LZ+dHqarOfrHvWhUmBZmfqWgYD8Ry1eaxUrMG
	27f35etGla6qbj506Nr+BZQalySkGkJpfrzVI1P+1sbqwNdpk3wB7M6eBWFGHjXlBZmN8anQcz7
	A0SDojTGO18cEm4HxxHVUU7kjAoYTZXeTQ1zAKo2b4a3n+wzoMLnu+wL83kPmW9Q6R3prGjeHdp
	r3rDNL5z9alVSdIRuHn0c/81C8zNkKYCFGRDatJQ6bwKORpIgPOY2q6PZo6E9ayXBz0HmcK/kwJ
	tMpIK3Ujn16NgThXzFdfsm/lIszaKY2jKiWDYtOwB2e6FPoJmCyxI/jqj2K33BgwVigitWT1/wI
	obkfqeaSaHCf3g21ZlAFUNnUZy5dbwa/TF9xdINmuTwUCO1wF/zzi9jIbgFemJ41gDSgOy+b8T9
	Sp2L8hiWtg9AtX5r1nd80Pf5sW8ogZcMxdmE79G3ClbCcC8RDa9fv/S1Fl2qx3l3cGsfkCZ+pD8
	y1lCMtYvUabj9L/+95rlAQUic0KalOY02/cGYIJQJLlHa6iyFD7vMnyuAYW5nIfrjOCY6qF4w/N
	kyAS5JwAdA6JHlQwlWxAXk8SpP4gArlaHZshyz5bZKcCArp/PcNyx1UVWcVu3iPYWdv8MbvH5qK
	PUCTM3sNDI4pvsprDpeJeJGzNfnFpgElhylESjfdR9t+KjBMKxBH3fglynfQ+biXqta5L6Td/1+
	+z9x0fFiQCzjZ4DbEPqNrUSMJnV/YUod+4yqECXnf8341/zn721uBN1zUb9FCLzx0pDWMp1mIRH
	GAHzRhFDz6oM8nI/eoUHkawB3cP2pfviFg==
X-Received: by 2002:a17:907:7b8e:b0:c55:822b:18c9 with SMTP id a640c23a62f3a-c59ea805c37mr447088366b.27.1798028524786;
        Wed, 23 Dec 2026 04:22:04 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:04 -0800 (PST)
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
Subject: [PATCH ath-next 08/12] wifi: ath12k: print the probing count of the DL OFDMA scheduler
Date: Wed, 23 Dec 2026 13:21:48 +0100
Message-ID: <4ce5568cccb528f06cb4db1e57a574dff197586e.1798009677.git.julius@bairaktaris.de>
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

The line rate_based_dlofdma_probing_count of HTT statistics type 49 is
filled from the counter of the line above it. It repeats how often rate
based downlink OFDMA was disabled, and the probing count is not shown.

Print the probing count.

Fixes: 9fa60c6d4059 ("wifi: ath12k: Support Pdev Scheduled Algorithm Stats")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
index 0714e444302d1..4a102a028a44f 100644
--- a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
@@ -4396,7 +4396,7 @@ ath12k_htt_print_pdev_sched_algo_ofdma_stats_tlv(const void *tag_buf, u16 tag_le
 				  htt_stats_buf->rate_based_dlofdma_disabled_cnt,
 				  ATH12K_HTT_NUM_AC_WMM, "\n");
 	len += print_array_to_buf(buf, len, "rate_based_dlofdma_probing_count",
-				  htt_stats_buf->rate_based_dlofdma_disabled_cnt,
+				  htt_stats_buf->rate_based_dlofdma_probing_cnt,
 				  ATH12K_HTT_NUM_AC_WMM, "\n");
 	len += print_array_to_buf(buf, len, "rate_based_dlofdma_monitoring_count",
 				  htt_stats_buf->rate_based_dlofdma_monitor_cnt,
-- 
2.53.0

