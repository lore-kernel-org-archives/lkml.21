Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994866;
	b=nIVPqe9iPtEGwz+OJryFc+0AP3/PY85+2NlVYtZ7PI7E/L4JjcIoKNpZ960+F+jglw8t
	 YDR4daKhPZJeONoEn7gw1T4KYey8SJCaIjjgkTmht1aPO0CyisDgtEBfzXOimuqhHoHW4
	 s1Jq+LcW09XcTGtQmffHtC+hhFTC2ld99ovCyF6BA4CLx3beoe/6zYpOvWTnZNCxmNrnz
	 1jzCiRnt5Z8lmMpK1pf7dpG/GGFjZREW7REmXveY/CrSxnBAL47XPbycGZyo3m8TmEUvV
	 2ApsJnnU7om3yvQ3QGHcliGqV8iOso0nWZPD2yQK/kH3BhmXjRg9LxMS5vNL2UdJFBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=quiCgLJFCo7fRbw9hTlQ6Nd2+gz2oRGbnRh+7Oc/HGA=;
	b=pJk07z8UOwmtNRT+8O84Bi9SXrCtdfFMnysaC03rUq8k9udM1iL+2xA22m8R5Xygxmer
	 SElqktNVfKP36r4XLv8AIDQtV2DKToA04EHiu+xauWx0psTuE7x/gPugU4ZLzJXmjlOCp
	 /zPLFzB48rdrD/prUMbfgUcLSDBh2fzyxaSNR2Se1sQ4m0eTB1VXd/F2DtZ9bj4hrA9Rd
	 GBCAtCYqcPx2JSlvA3hzR56sIfADw/tnEW6R9yZe53b+cE0zvfh9Yl29ksIjEj/0W0zZV
	 KXmpICDTNQJOsca/cTsJXovUFJfUIqVQj/iPOXyDV9A7yG1PPmUd1ocLvjL/lw0scXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qsuSLSqW;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BCC6606A6A4
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BCC6606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qsuSLSqW
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c566eb60272so235764166b.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994864; x=1798599664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=quiCgLJFCo7fRbw9hTlQ6Nd2+gz2oRGbnRh+7Oc/HGA=;
        b=qsuSLSqWJd1oQOsaciK3bU16wkCpv1AiVzorzmfiAbfQhUiWsBkwCXJQG9DCbDwviU
         KyzTMicX79agBNgPR6eDRrKbXn1WXQoyR+hkdfOBzahNR2EKfmCe0hUv2lZzLRO3krvr
         NZCjbbyfp1iSBWwR/O3RQQlgEGrehsgh1OgoMSStJnHZJ81nvp4uLXI9AogaEJjn6FXV
         7fTwEAds0unk/Ys1u1HO+TN5+/XjUZCpc6jTc6mG4LqDvKjPrA2oNeV3a32mtW8e7Une
         46ApDQxeiZe0hoE47h4uZD5ixieRpLUNUIgttLofYNv8RrZ0zTTjTm4+yytWy0ST28WQ
         bnnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994864; x=1798599664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=quiCgLJFCo7fRbw9hTlQ6Nd2+gz2oRGbnRh+7Oc/HGA=;
        b=tyVD7aCUQwqmGH2GEu4eolEijlb8nUDkoK+r+p993O5b7sDlcQVqIx7R90TZ0BmyBf
         o6p8VpAaFgs9LYCVKpz8aYAdV14eMB3VhSOKB3IU4DNjD1yhY27xyruiGS0bEsnQavDB
         KVn9SZP+NHPCHTfvvMVouSYkAAJLNFaixl9ZVQWwI7++Nm0DC0ld62rE+W1k773sQHQI
         QQuyNqpMHh7WVoJpl3mGLis15b57L7kWK8HtvfzkJ4xUbweb3Q+cdrUY7FfebbthX+sP
         TYuiWiMI0PqZRxBkNbdxOfcPnOmzpNSrG8ZA10CSdxG1n8e7OTZ0lE2BBgFnt/NjzbyD
         HsNA==
X-Forwarded-Encrypted: i=1; AL+hErGSWgzkrJNIEJDePLXLK0aSvnheWUTbFAa6K+Mo47BirrNfep6JLHEVUiLfrbzVQoVIkOA0Zvi3mEcQ/6c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFnD0NOEbEWdt1g8k7m2Um/DD4Q2ZnrxztZLotlUxUOQdKtSzr
	BURvFRITEuyYCQoU/1FqBKwp3phIvbjgs9r7aL1V/R2tv5SAihnRXhOjECQyy4NLuA==
X-Gm-Gg: AZFdTZcCDqT+Zwic15IMXJ6z1bt0jAG+RhEiL5hAQpGqtjZIEkZ0PzL8qUyoKXKahcs
	XA0hD0BiUX9ji2jCp/10lMT+XNG5zNP/quotWlqB7wnvdshbLS/8O6umMtiBcH0NcrwvxK8rAJU
	kjW2wdK9Fht0bLal8Jnhvh8dNi6d807X17yaf0Q7lTiZSZ7SNJXJyB6MEBd76JQ08wekPMg2bt8
	SqKZWwanTDZgbo8+KRgBbTsrPwVY8N2ABt/RBTkI+3j1cNxzsvpc0cCya1DgjrQ/ZbAV8e24AUa
	Qu8YpHdlkvNX7/R4nviXTXokM25tOLn38A9tBuvi0a/ZaEBgv+hhsup5Nz+lJRYnACapVc1S3a9
	UR0j5mizxOn195pjArHnByETW1TeBXTQ9FFigWd9pkH7bJfnGYsxHE4w7xcaHL23euAKX7p0zD/
	VTDWgMbyvIYUKO/LZP2yulfF7gJynYyzA9LwUzl55oQz4dgT5Na4kAk4i0KIiWb/3kbIDNhMlg5
	uG2WUcTlnxXy82wB7YCrucgX6XmLjSrOtA3FJyJTI1CRZqf0lWi71zbpoPY4amzpuaYVPmR04qU
	ETKqfa177qgTOfU82Dt2FNOp4e2oN6ND7n1QqwQVLo7x/jmMX7LnfdC8v4MYftI3M6Vg++uIEzF
	QLCJEpPloxxFxCV6NNdOna5YjHyojwEE7nvYoMH8szoiCAaoSPNJHITmi/omniGRkrIoX0i2Gwp
	fGkiYO8vgPfTcCiZDowbcDLpVvcuq89DjwYZeI4sDD0Tf5/JKnAaM5Rb4AOH6kkw6IuPohDVAx5
	ayMUHPRB8pCWIJ/Oh9DcuB9ULUhwf3+Lc8HV0Gm7vTNBL/W4WYgNRA44kmBslqpa9C7wVUpSDLB
	yDvUt7T4X70o1TIiVsN9HHKSKvnC4NSBYQ==
X-Received: by 2002:a17:907:85a0:b0:c50:6bfa:3235 with SMTP id a640c23a62f3a-c59ea82dbb0mr319875266b.45.1797994864449;
        Tue, 22 Dec 2026 19:01:04 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:04 -0800 (PST)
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
Subject: [PATCH ath-next v5 05/15] wifi: ath12k: clear the crypto flags of the receive status for each MSDU
Date: Wed, 23 Dec 2026 04:00:39 +0100
Message-ID: <d7e55770a9a5320ab808d6248b7c9aea95d6f993.1797994596.git.julius@bairaktaris.de>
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

As in ath11k, ath12k uses one ieee80211_rx_status for all MSDUs of a REO
reap, and does not clear RX_FLAG_MIC_STRIPPED, RX_FLAG_ICV_STRIPPED and
RX_FLAG_PN_VALIDATED in between. A group-addressed MSDU in native Wi-Fi
decap behind a unicast one would reach mac80211 with RX_FLAG_PN_VALIDATED,
and mac80211 would skip the replay check.

Clear the three flags with the others.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index e6590fddacc98..a7d27f28caa85 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -407,7 +407,10 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath12k_pdev_dp *dp_pdev,
 			     RX_FLAG_MMIC_ERROR |
 			     RX_FLAG_DECRYPTED |
 			     RX_FLAG_IV_STRIPPED |
-			     RX_FLAG_MMIC_STRIPPED);
+			     RX_FLAG_MMIC_STRIPPED |
+			     RX_FLAG_MIC_STRIPPED |
+			     RX_FLAG_ICV_STRIPPED |
+			     RX_FLAG_PN_VALIDATED);
 
 	if (err_bitmap & HAL_RX_MPDU_ERR_FCS)
 		rx_status->flag |= RX_FLAG_FAILED_FCS_CRC;
-- 
2.53.0

