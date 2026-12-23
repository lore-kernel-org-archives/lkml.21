Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028527;
	b=Vay73n4ZuhvsqbRJxt40VHmUz1SoTbc/KgJFW+hJssGWQS9aJSELcDJks2tk0kUMB968
	 WjukO6tVkZdJsFKBNLkrYBU27YshAGfnuEpMBzeKinirH3OkcummC9YP9itmPwxlzv7PQ
	 89t/70p7gnzDqaG35FXVRxyBpgxURZ8lMPkpXOciGlrqDPF6qTUE69GQvWCR5OnWYeFHZ
	 Fct0LSTv+eFdkzI3DR+VbBzIGjpvaOGgdiOUtUegbitC9ag4zdDIzN1I5WCquHjiZ7cvs
	 Jv1AQ167eB8N0uKWt6TO6mugKYGS9OCgVpL+IymnRaWTcWJiljDcIgg3URQPT/s4vXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=;
	b=jlYVjd0VdLssNLBK0trM3XkoeF1JfFJ+WSumuNLzHR+z148K+Qt4b/yjCGCDPAW6dImh
	 8yReLUjWoznPjMJzK0zxUf+aX0LL6RJbadOYZP7QuUPcTZZ/5YzbF/ydrIs2yIZTBNdJ1
	 dlAOUu1+PtlLdN1GTuwrEW/79k/Juh2YPT81sny+UDo7qTkQk8S1Efqc5yMam9J9RcSce
	 conoCHJjC8ZHu12xsiWM0suMdg9/ewhPea3+N/cD4SbRU0bEn+eBumo8PNJhVGqzOy6Fy
	 FGZc8qSZ5OkyHNXJHHtn/9uUsq4RKunhq9nYNOot2e5cFtBa5VULcaMnub8f3G/NthA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zhtpP2ei;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E47D606CC16
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E47D606CC16
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zhtpP2ei
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c566cf8359cso297100366b.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028526; x=1798633326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=;
        b=zhtpP2eiDzRb8Ee9mQnUgwbjRZAeuybVZPzogYyB6I7mSVvWFOEbO1lnqjqBLjhcJz
         KmDmVDFfF5bo8uwRgdTSIbaR1blIp9WTI7bSbRWzjUMFK8GORBsbLTTBqWygWvTtxaK4
         pSGys5fbX4XmM5UcE4kJBi6uknlTApVW7L3w0r00c35BBS208BHdNZfy8mHd7LU+BKt1
         yCXy7Ecj+qM9OIZKkPJW+SLnhHHkGZjWKQYcBswDzVkC7FAFp0XiQxx2dI2B9+YEwXBM
         AzzSmsCBKJYDxtIE1/ESvfU2b6eXyXNlyYRU+t3kvlPKQrSmK/TE3QVx7ClcxvKxbDn5
         88ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028526; x=1798633326;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=;
        b=I9Ji5ctcHGCWyPZhotz/tHuE4OM26FVIggWeeVF7tJLhlKZv4UE4zHYXUE5e6ztLF5
         UNCBniYw3SRfdLTETBue6JjQOWZlraVG4/e/S7F6+JpUf6ImVgu0tXGEBnIbDYZMYJFN
         niaLuCPjtICyGQBxMsZeDnDqXnygER3vMAVG/hB2cdafdzTYfJk+2Qg7Ca5iHieESZ92
         ja4boVki981Uzb/aE7UJt6NqSpur2FY33WIG97QCyu09zrFS1SY7zHrUnyjLZ4qNMHlD
         L3xbSy8GIDVv2BYhoz2RLiN0axxIFLAMs5Ccvg1sHyyxltdVBi02eOCr8Xxlcfx3tHTZ
         Xliw==
X-Forwarded-Encrypted: i=1; AL+hErHWyNDZc79199RoxD/uGyGlr/qHf7lRbXvdIH3JpQ2uEpXa2NK9KbKQAqyHumwHYxSKQiNUl8IrNBk9VtE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3JElAda7EEoSXeN7xPgbFuD5uNPXhh60eURlOyO1vxayiFpyd
	hedynjdc6xq+IFg/vY2vNO/SHWZx9EvjHVfM9d/W7CAEhL70xO6cpB495ZmD+ixklg==
X-Gm-Gg: AZFdTZcSwtF7R4lI1T3tKJcqkfSErLX3l9Sw3F6jtBnnmAWJJByjW8Q8z03ugiEAcvI
	43RhD9yhN7cbi9QKPQwfKYf+jVsYXBz6MCFmyJLjhq5OE4C7wKFCvMLLVqult0VZQ38pScUIHwP
	szaqlpCW0Bmqinr79DH0PRYiYBW4++a70JoQ2lIbW2VKRgzFUcxvFJoxTA/OwOGxdmHK7+NXTUg
	wHcUVscq4RME0nQ59vRLv994HIDh5EsOM+CSPwD9GRVNty3ULEMXCsCtFTO9iDAWi20CIPl3ZJr
	/Q6WDq9PhK0Kg4TLy680TIJKnA8ibcytKTwA41wUnXf7bCBCo0uV0FzR7o6zAYVE15TJhsjEzDt
	03S9gv5VUnNaHnV3bpuQtSuWNhHnkCkSzwsJYgVM+gu+fU8lqDgs26CFkHEAiCH2oSv+W8PVPLO
	UlxHI8+vjDt4JxVKjPG/lnl7GTyzKAarO4I67juc0W+16skJ6Mi/ZIphs5FLy0w/KE2J8wnbVdf
	xNDDb0FnWnw4zkS5/mfybidCYq7Y7BRkZYCVAV67/zMW4e/W03WefXBMq+NahcZ6+OkFdJHs0bY
	W1LQYw1pyTeAOOcswKddFC4tTo7k+RO1jNa1r+gEpcPyp8CMCEEbItJpVX84tidjFwTxkdIKHs3
	hgfo7ue/I3dGVmJlUD1EgQzGE5r6S/kzV19ZLaam+9Z6qEBtDQ1yx8t2roYcCXTPyPFzQ9RP6hr
	uB93hMyGMGDKTFx/T2fbShx151kbmP5ENiL3OigF0Sqym+ZZOX0D25SATWI/KQhZrESOEWbR343
	umW+TdxGZWzKvDBSQpMfbknva+9IgwO4je5pSzUNDh8bHayzw9zoGhb3GsmJgZxqfdlu1kx24eU
	m5pw/UuiYo2BzzjsujW3/rJrVrPF6Hoq5g==
X-Received: by 2002:a17:907:7b9d:b0:c55:fcb3:abd0 with SMTP id a640c23a62f3a-c59ea7f8d0dmr379385966b.27.1798028525944;
        Wed, 23 Dec 2026 04:22:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:05 -0800 (PST)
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
Subject: [PATCH ath-next 09/12] wifi: ath11k: trace the whole packet log message
Date: Wed, 23 Dec 2026 13:21:49 +0100
Message-ID: <8dd298de668210e963e98745e82ca392f865e6fa.1798009677.git.julius@bairaktaris.de>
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

