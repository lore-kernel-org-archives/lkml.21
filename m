Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028827;
	b=fjsNRFvejoMMgdU5X8wWkWPGmNcpPKYWjOXcrN5xFZEKGN9a8pbsY31c4j/1tO1Ih4Xt
	 Dm49zJ2wk8QxRM/TG44v67N15lLQE7aTCuVcaYLI1zZIqY1Iqw1dapq70+ds2QtfFj82a
	 dnifcN/Are1Fj3sJiCRKxAssE9RwPRy5HOtA5PpGme2DIcqJeF4VCP8JWaAJzkadNm5Wi
	 jKm0/4ncBESB/ec2IxWLrnesFP+uitHBHSclm/8HPeM1S/Z4cy3O764DNTQQsoGgs45cc
	 yO5ZRzvLDSgmN1mGEzK1r8+oq61tJmxL5nkODdSeKoULS7l84O3WZj8u3K+DJdNBPOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qr0GajkUO5q/G6zMmjmXXMpNaUcaDfsLv+OgbrQReWk=;
	b=tlD4PByFfQmhHIwlXklPJRT3HwcYy3CEqFOG1lHOAnwmZN0m3VBGMCn7ZGPhUhllJ9JU
	 aQfbXoi709CmCWY63T7SHR555o6jvH8KopElc7f4+WSUD8o/zYuiOgmY0jiGSDrCSVKkl
	 DwAMar08FgM+sfwWrmYIqr4Mjge2L95ftxfzXJXg08v0X1AXsqznFSlzGJSKMdjbfaO0J
	 qwUvi5lPDRmV8Yi79o9eCNVdmEDJqEvJl/cV9ytzIycp9saAF8hhuaWeq5HDJDEmJyjbT
	 mlTq/ATp9ECiEd1B173MrU9NNkUVk8FC6CwTkb/dO7RkhpwdZ9HDAYk4SkMXWUgdHwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=iLhJsNyY;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF962606A33F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF962606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=iLhJsNyY
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c559e9bf774so240106666b.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028825; x=1798633625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qr0GajkUO5q/G6zMmjmXXMpNaUcaDfsLv+OgbrQReWk=;
        b=iLhJsNyY2EEQPxNNPhKaQ8XyYw0RbZPsAMJoMfdzMH1sXpWLaK54vGeKn0XOZG4yTJ
         G79y1A4AfOwodjJsS4H0W8b2ataMHuglS6NhS7fE0mH84XRbFLQGNA7ZRsENih9k+9vf
         koiwNh9puGopPHBqu51g8Vav/xA3wN/iI3Mt9NpCkEi35TBhVqP9/EZ0d5J51yWjdUL7
         Ea21ut8dEN/+4QwbDi6In84/styqVdwJ6iha6Tu6RRS6pVF6UCmJFmeinah0Hx6bs5Pf
         XhSo+mQUXpAJH/x5+7G/tJBSdvOsY/tSIXUYuv5h/g7QsX4JZEJxvASQWJ289g086sqe
         AbMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028825; x=1798633625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qr0GajkUO5q/G6zMmjmXXMpNaUcaDfsLv+OgbrQReWk=;
        b=yTbIRf+1B0q5HdZCSodWbXOX7EdyBoGFoErk/KwuUD4Q5p9y22pt8v5PYkX2EosuBn
         EQqQSeTGF7hqfIG7cuLl6VtyKhh5T/x8oXwYk6KYar/EpRulGj82yvMvV/H7b9sVaStm
         lWzX/ysEJjNL8W2aar6s2w64xsq9T8+u+89SOY8IRzZYTKDGQSCn7hqKae8ZKouzPas5
         /GkMOZiDPNWH3p/RluZiu8G4QoRB1zR/IydGpyhYnQzMUySwsWe1nLJqhxAt9h4bXkkC
         mnn5oBtoQR6HByRaIJEvjFuA12Z1Q7yD2lTyKnoj29mPfGfEMnQ/1DuQflJq/xNfg2k1
         IEog==
X-Forwarded-Encrypted: i=1; AL+hErFRMiZ4poNseq8yQ8o+pL0NqTunirzBoR8/JxbLcd3pHEJIIupNBDhHcNwpuu1zcJ2btuqmACAhZJ+x9lM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOeJIEav84LXLAKz9K1v26F0NWlL/bldsrXd17ynA5rnxGhdET
	iS+zvg4XO7ycNr7YGacCfI0BJLxQNBUaytV2Vr6uNIpVtRpeQoUcGBYBINyM0/gUfg==
X-Gm-Gg: AZFdTZcKvh6I2Q57gSFWocsHl9cLTBq8K/SeEOr3nTRsYd5TakmoxUf8E5dmtIW0p33
	Eef0MALdqjBe8Q1x35t1Q/gY4TQm7tr9KkUozYaV7wtpFqkbgxFv14B750DpwNOd80XPs3DL3zI
	0YnLXxPJDAmkyF28Btdghf2oGPPceh5VaPqv/Qg3Bg+RQ2CV5VbWm0JqskfaoFkWZkBH/VmToiN
	Gkea6qPOhNPPKbV1FsavdgJ5Mq3SkjU+LDbutdyrGg7kJK3q8ZzIkH7yhFgxieg7j1zMFG2enJZ
	+f2/Va65LQIdW8T5YPEiy4gQlht6akU2fHyElKOZOejCL1VMkrt+cGMA2CN5hEXvYfEsISZH+aH
	4iHOFv5UFmGLUecu76lSHcI6W1NWwL3rPwqLgjd1QnWh7zz/aHJZr1SQJWpHQ/Zy2Nh13dowtWJ
	nEr4WXjANh+zE32dFPgbMMP80FYemSJLSDD2UQ4ZB3kiS/lzC2mQ4/PpB+2XbwEoIlr7tz4G1tB
	E9t81ivmL8rgOFVzItQ5/vYhgJ5tjZMTlmaBu9Y4HMDnnzGa0PQ51ln9Jyp/aAmbfaJShf7wWI1
	v8KpVGgEXlt2xJEFF9uhGO4VA9Jz2QoMWud5s1TVxOdfDH9DMB4YntqTlv687/LI9iIeIIugtD5
	a0d8Q0bCpYhruG5YKM66QLf1axeIHTQza0hsWm0BHcZAygIyQuTtdudpinlESJv/KyOJc/tcbWW
	0SnNEXzh3b8rlvxgP7mLBsjr71d+FUqTtWa0f4izxi58pEjI7qB3ubTvA0icyce0hfwm3rsHJpg
	lwYrC/Bho3Sb6jPCSRHZT1DQJAb48wxHU68YOVRD5pKAWU2pGg1lxccPuGOAclHFfm6WZ/glJN9
	YvwYOUMzRXMIEO5HcpOiIe1+JAlOdc5miA==
X-Received: by 2002:a17:907:60ce:b0:c51:cbde:cbd7 with SMTP id a640c23a62f3a-c59ea7d3b79mr377966866b.17.1798028825107;
        Wed, 23 Dec 2026 04:27:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:04 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 01/12] wifi: ath11k: check the payload length of HTT statistics messages
Date: Wed, 23 Dec 2026 13:26:51 +0100
Message-ID: <3de3404986ca10a3634fd6363bf04fbb8f5ff92d.1798028779.git.julius@bairaktaris.de>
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

ath11k_htt_pull_ppdu_stats() and ath11k_debugfs_htt_ext_stats_handler()
take the length of the TLVs from the header of the message and parse as
many bytes. Nothing compares it with the size of the message, so a wrong
length from the firmware makes them read past the end of the skb.

Drop such a message. The PPDU statistics need room for four bytes more
than the message has: for a control frame, such as a block ack request,
the firmware of the IPQ8074 counts the header of the TLV twice. The frame
itself is complete.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c | 8 +++++++-
 drivers/net/wireless/ath/ath11k/dp_rx.c             | 7 +++++++
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
index 731f3ca867111..26a7fde8da8d0 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
@@ -4578,6 +4578,13 @@ void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 		return;
 	}
 
+	len = FIELD_GET(HTT_T2H_EXT_STATS_INFO1_LENGTH, msg->info1);
+	if (struct_size(msg, data, len) > skb->len) {
+		ath11k_warn(ab, "invalid length %u for HTT stats in a message of %u bytes\n",
+			    len, skb->len);
+		return;
+	}
+
 	stats_req = ar->debug.htt_stats.stats_req;
 	if (!stats_req)
 		return;
@@ -4590,7 +4597,6 @@ void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 
 	spin_unlock_bh(&ar->debug.htt_stats.lock);
 
-	len = FIELD_GET(HTT_T2H_EXT_STATS_INFO1_LENGTH, msg->info1);
 	ret = ath11k_dp_htt_tlv_iter(ab, msg->data, len,
 				     ath11k_dbg_htt_ext_stats_parse,
 				     stats_req);
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343a55..17623496d968e 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1568,6 +1568,13 @@ static int ath11k_htt_pull_ppdu_stats(struct ath11k_base *ab,
 
 	msg = (struct ath11k_htt_ppdu_stats_msg *)skb->data;
 	len = FIELD_GET(HTT_T2H_PPDU_STATS_INFO_PAYLOAD_SIZE, msg->info);
+	/* The firmware counts the header of a TLV with a control frame twice */
+	if (struct_size(msg, data, len) > skb->len + sizeof(struct htt_tlv)) {
+		ath11k_warn(ab, "invalid length %u for HTT PPDU stats in a message of %u bytes\n",
+			    len, skb->len);
+		return -EINVAL;
+	}
+
 	pdev_id = FIELD_GET(HTT_T2H_PPDU_STATS_INFO_PDEV_ID, msg->info);
 	ppdu_id = msg->ppdu_id;
 
-- 
2.53.0

