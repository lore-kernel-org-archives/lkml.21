Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397674;
	b=O8EPkOW2MBh5jfj8qusxer8Rs0HieedGwj/Pu85/LOuI3WNKYrtOKcO0Vk3j9JW8q4BJ
	 Y62KhX/k6IWh/ksh6ELPSsXHlGRLCZcGwhaUH3zXjFB8BxP2kJgKacMovu0v9yoyNkl/D
	 3R2S1A+iJMscd1O1OWnWCbMK71TL1VpvvgD635XZeXiS39baZaw7AtkwxAUpx1+wPzUeC
	 Q1MP4ZRN1woCAdNB2ACiWjZd2uhNY6vZC0KJvmXEfcWIhNiZqazT68jYRe/sKAlf9XhI/
	 nc6gq72iLZclbbq9QHB8dyPcG+ikwp+Ax6UNBBec0EMP3uj7EpYNS751xOTHzx+HZuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397674;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fL8JUWrn+Zaj+ZmzTFLmUFTYh7VyZAlMX9u9K/2vZKY=;
	b=TZltiyzdKjJENxbg6czEezXFvCW6IIecblR+mb3T2s51lTlVhUb2f7ZUyTq1Oa3lhLDK
	 YJI8wtr7yrKpbCdDHRBG3RQIEN/sQzlXDXEvzD/LNXgS8zEqxjbaR5pem8D/DC5Pgb4P0
	 Xt+p8hDNwbv6pb+qlJ+Q783Rizq6eyQf7g0xvG/b59DZdxqYd7THvVsLPv39VfVKc81WZ
	 LtpJkp+uJ3LCLZ22HJR0NUGWhb6d3FGAGzcZ+JZAq/SzNMZVixehLHV1aRnphvWOZ/VNI
	 USgezhovdYp225BVkYZXWzqjSmY8uTjFetRafkNwq70bmi9yj7fNZwL5JQpQV29reIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hudHOdJV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G4wnK3mV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47452606A322
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47452606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hudHOdJV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G4wnK3mV
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBmJ7G2222532
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:54:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fL8JUWrn+Zaj+ZmzTFLmUFTYh7VyZAlMX9u9K/2vZKY=; b=hudHOdJVNrHF9Vzo
	0/XyotjYtciezEU3Z+OjR0Svbk26+ZK0NE+ONP1IEQdmCDLt33hbTbRpx9LZhzX9
	cTlwh3eLIxnxvaSGYSywwoAbZff0SUaU6v3ZGbB7YGiEliQnnhSSNcDj2/Sg9Jxi
	zgSQRobXnKPckYwtXdmjUvt7uSsHl0bS/BlC0O1wXMuL3UcoCR42T39FJQsgeVld
	4abKOr9kSx0dF7LkRu5GCI+u8ZhScF3nU5bJSv9A7SlLg1sYVNd6dL9HhX7LMsfd
	rLZbu+cCzdLql8VcVSPdUk1GQyS6snNxTSq9FxhB6glKvOGcYAIh6RQTsXaL/JYI
	yYTrhg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjtusm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:54:33 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93cb7f9bb86so965063385a.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798397672; x=1799002472; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fL8JUWrn+Zaj+ZmzTFLmUFTYh7VyZAlMX9u9K/2vZKY=;
        b=G4wnK3mVSM1+iKgbioJS2HRY75ae7+5JyaKWBorUpDR3AASU/x7mOZ2Yufg7d7R0kG
         EjSzT+DqXhZzu4Wb3xDq4DEayYcq7/DApmAnPARA5CFYT5gzJGjniK7tpVZDRQFz/bqc
         p0A2mDLQtOaILGe5hzB7etSM2joBHts8K2TR6zrKDzq+bR0ot262czSLliCXqNnbL1jY
         e9K11VfbYLSdHcxy4uFFnw+PoNcBTq1n0j1jNrEztPfjpycOstlDLnaEgQAkmDuZU5Wd
         lXkL6DHXrdEHUhuPwmE1Hu9/O562kc0pkkR4yJQgthyiT0P7AbufLq8108zIKwDIW3XN
         8Gvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397672; x=1799002472;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fL8JUWrn+Zaj+ZmzTFLmUFTYh7VyZAlMX9u9K/2vZKY=;
        b=HSJMcnHWlQS7CKoFMxQzWiZKUPc60NiyELQonQx+pLCaON6HAP4obow5OGcR97/d3Y
         gmaBK3aBVVujcv2ujrAtyTpHNnMN+ugEiNC7gOj+hwS1vwA9LzAI+yKbe6Dip86PbOYG
         qaxRxu1Kjsy+ITdie2ubgjGWFyBAe7wlKcpqRfXsp4j8xjIAbT8rnhn8wLHWXEUjsbZ0
         XIo4dUCpvziR0yUadNQkMUnw4M6S3XBiqWXv+hiFPFu9/o9snC0MC0wai/V2mF0XYLXb
         iq2G9wfvG1Ku/Y/G+5rcJevXbgBlLAu9VOhH/4s7GFZlWoJskSz+/+i3n2ppwFWUciEl
         IcAg==
X-Forwarded-Encrypted: i=1; AL+hErFJYjB2/m3ancZdeBI0UtH5BbuYwazNP6qQyWIDJywuni/8GtFDRPa8wfDTJe0IOpFXCIjCbEesmWZE7BE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQZZVH0VdRtZSvwxXPbr0Mlsc+i4gvbwTv1+fULoF63DdYM73n
	4brydo2Qu9OKG8BcJt8EWUFHesiAi1z6N3CNWwdNIVE96wwJ3H16Q/iWMvMR0sBrnnK0SN9EtHb
	YZk9ELeYlxMItuO/Ld067spRe5x6pZLg0hpZV2IbWqbcqJkePPESJrHiHNheTdj8aOgc=
X-Gm-Gg: AZFdTZdRBpEYIsXi9VlZxAMs1rgnroIHlMtwRSinJY/OkS7XaxJRr75/Q8jwx6chsZB
	zIfj4UGHNUMbCYo30bTQJ/nUuAdD4j9Pjomhs8OrHus8LegfXoZsznftAu72+nSNTJ7oyPoKCCH
	8hjIIz6PhbL+P++AoMeVOWxiKhXbJDwLrVJtco9UJ7z4Jnqb208tyZ/Ea+FLQkstFFixy+lGzGc
	WNpjKsH68m9NTakAUzo5e9fFUprsKzBx2eBx8bcrm9k01qWjOe/PSD+OGIlpxGW7O5+0iRwS9lv
	Qq/jG2/bcOur4NI5S2gCTFSfmpQ1VBwcKnB0d+7GKgICFGrrJtnvlfQi79x8/rD/0wiS08YQt5B
	v+7W7YPWZWj+l5DVnS1Jizi0CLXaRuosKpMqwPZSFfhQugXrH8UOnDDcqxXo7Dt27P14sQkkajs
	fctc7sonZXDbZhXipPP/hnkH8oVQLGVTd73jmeI4I2dZFD4R8d8ABKyhBDMUxFj3j4f3w7lmCw
X-Received: by 2002:a05:620a:4443:b0:953:de73:4571 with SMTP id af79cd13be357-9562be12249mr3312849085a.52.1798397672159;
        Sun, 27 Dec 2026 10:54:32 -0800 (PST)
X-Received: by 2002:a05:620a:4443:b0:953:de73:4571 with SMTP id af79cd13be357-9562be12249mr3312844685a.52.1798397671674;
        Sun, 27 Dec 2026 10:54:31 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm61430941fa.16.2026.12.27.10.54.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:54:22 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 20:54:02 +0200
Subject: [PATCH v3 1/5] wifi: ath11k: enable support for WCN6851
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-sm8350-wifi-v3-1-855d557c8922@oss.qualcomm.com>
References: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
In-Reply-To: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        devicetree@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        Demeter Barna <me@fromdisposition.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6769;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=8NrOYAsc96eVCTcHmHoNQ5Wj1kvG/YHHTEfhGPZPaSI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMV7Pz0F42it8jL1LoRJOx9pftnYgghaDs+ZiG
 xgf6rVVkJaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFezwAKCRCLPIo+Aiko
 1eo0B/4kC6MTOiLgDRRHrMs6jdH+9SOOno2gOIxhxlY26H9B8BgZpy4EKkPTO9683tlY8ibEH3c
 /JhmtToibckopl0t4SdHap4KDAyyMP1piWOne5y+JoFNsd35fmWiImNc2Nga1efqa+CTZNADCHJ
 8LGtpjJxAN4vttRcycQ5AGLBnfcYnhPxpH5N/EvOBUhmNGG3JmFkX/oeXpOp1k9cqa+IohELXmN
 7NETMXvpNWeTQwY91tZuW9UfyLX7C9bFPePBnpQxTu5KgFT+5FxktXMwV9KFUmzFh9JaOoueFYE
 olbeFUu0OXD6pXB0JcggcXGmhYlHTpGY3cg6w55J2A2ZKtKX
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX7G5x5nRk722U
 DpHIS232V6RsYe3ywN+QsLUHgBoqSesrmx3e4BNmBLb2XXDrqwx1rItKPlLly9UIW2Y38n/7cZk
 Cc6CLsahS9DDnUI3FtrLmFZE2So0H3U=
X-Proofpoint-ORIG-GUID: vaa6AMtS0k44Kh7mQcXchea5uu7MWXMY
X-Proofpoint-GUID: vaa6AMtS0k44Kh7mQcXchea5uu7MWXMY
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b315ee9 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=1Ms6DnRdHleovX8mdIYA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX90T6bmT6rBJ0
 FyysDHzCF0J8CV4YTX6TIH6ZFW9hvOyWap0vOotjG5wmWClzm+vpz3DkmON150g9pCd3NbsFyUT
 /MPr/kzUfJU5JelYgb5ZpYdeCr7CyIjfiN9db+bdr2YqxuDeG8mG8BV3tMMlIdWNg/9PQRildrI
 jELUsXqMfXz+4XaIdNzHsRrVZpju3MNtzYr34kzB1PxHHklMmey5yQcX3rCJjDbvMVHJT/gz8MJ
 oGNnEFIDiryd6T8urnqKy/FLNLc/KgFeiFw3u30skmdr4qew2bkLyxJmLx7G+9ZgDfKOmpPQ2Bm
 HePHp+TohjBKD3Ld81rKvYjYH/kClzq3EYKJBfaILA298/7+LLP5hVapALyDQUPTEFT48sUQKiq
 jdKp3hAJR9ka8UQTHThyYOH7CzTn0f1HrU6jE7vj47h9+sIgaEXLhwbm/scJM8iPlYoD6tbO4D3
 Qbzao38XucfVX0iFfjw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270075

The WCN6851, found e.g. on SM8350 platforms, is an earlier version of
WCN6855 platform. It identifies itself as hw1.1. Copy WCN6855 hw 2.0
configuration to support hw1.1 version.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/core.c | 97 ++++++++++++++++++++++++++++++++++
 drivers/net/wireless/ath/ath11k/core.h |  1 +
 drivers/net/wireless/ath/ath11k/mhi.c  |  1 +
 drivers/net/wireless/ath/ath11k/pci.c  | 10 ++++
 drivers/net/wireless/ath/ath11k/pcic.c | 11 ++++
 5 files changed, 120 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index b58dce133244..ea8b488f7eb6 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -393,6 +393,103 @@ static const struct ath11k_hw_params ath11k_hw_params[] = {
 		.cfr_num_stream_bufs = 0,
 		.cfr_stream_buf_size = 0,
 	},
+	{
+		.name = "wcn6855 hw1.1",
+		.hw_rev = ATH11K_HW_WCN6855_HW11,
+		.fw = {
+			.dir = "WCN6855/hw1.1",
+			.board_size = 256 * 1024,
+			.cal_offset = 128 * 1024,
+		},
+		.max_radios = 3,
+		.bdf_addr = 0x4B0C0000,
+		.hw_ops = &wcn6855_ops,
+		.ring_mask = &ath11k_hw_ring_mask_qca6390,
+		.internal_sleep_clock = true,
+		.regs = &wcn6855_regs,
+		.qmi_service_ins_id = ATH11K_QMI_WLFW_SERVICE_INS_ID_V01_QCA6390,
+		.host_ce_config = ath11k_host_ce_config_qca6390,
+		.ce_count = 9,
+		.target_ce_config = ath11k_target_ce_config_wlan_qca6390,
+		.target_ce_count = 9,
+		.svc_to_ce_map = ath11k_target_service_to_ce_map_wlan_qca6390,
+		.svc_to_ce_map_len = 14,
+		.ce_ie_addr = &ath11k_ce_ie_addr_ipq8074,
+		.single_pdev_only = true,
+		.rxdma1_enable = false,
+		.num_rxdma_per_pdev = 2,
+		.rx_mac_buf_ring = true,
+		.vdev_start_delay = true,
+		.htt_peer_map_v2 = false,
+
+		.spectral = {
+			.fft_sz = 0,
+			.fft_pad_sz = 0,
+			.summary_pad_sz = 0,
+			.fft_hdr_len = 0,
+			.max_fft_bins = 0,
+			.fragment_160mhz = false,
+		},
+
+		.interface_modes = BIT(NL80211_IFTYPE_STATION) |
+					BIT(NL80211_IFTYPE_AP) |
+					BIT(NL80211_IFTYPE_P2P_DEVICE) |
+					BIT(NL80211_IFTYPE_P2P_CLIENT) |
+					BIT(NL80211_IFTYPE_P2P_GO),
+		.supports_monitor = false,
+		.full_monitor_mode = false,
+		.supports_shadow_regs = true,
+		.idle_ps = true,
+		.supports_sta_ps = true,
+		.coldboot_cal_mm = false,
+		.coldboot_cal_ftm = false,
+		.cbcal_restart_fw = false,
+		.fw_mem_mode = 0,
+		/*
+		 * Setting to 4 crashes the firmware
+		 * WLAN.HSP.1.1.c3-00200-QCAHSPSWPL_V1_V2_SILICONZ-1:
+		 * firmware crashed: MHI_CB_EE_RDDM
+		 */
+		.num_vdevs = 3,
+		.num_peers = 512,
+		.supports_suspend = true,
+		.hal_desc_sz = sizeof(struct hal_rx_desc_wcn6855),
+		.supports_regdb = true,
+		.fix_l1ss = false,
+		.credit_flow = true,
+		.hal_params = &ath11k_hw_hal_params_qca6390,
+		.supports_dynamic_smps_6ghz = false,
+		.alloc_cacheable_memory = false,
+		.supports_rssi_stats = true,
+		.fw_wmi_diag_event = true,
+		.current_cc_support = true,
+		.dbr_debug_support = false,
+		.global_reset = true,
+		.bios_sar_capa = &ath11k_hw_sar_capa_wcn6855,
+		.m3_fw_support = true,
+		.fixed_bdf_addr = false,
+		.fixed_mem_region = false,
+		.static_window_map = false,
+		.hybrid_bus_type = false,
+		.fixed_fw_mem = false,
+		.support_off_channel_tx = true,
+		.supports_multi_bssid = true,
+
+		.sram_dump = {
+			.start = 0x01400000,
+			.end = 0x0177ffff,
+		},
+
+		.tcl_ring_retry = true,
+		.tx_ring_size = DP_TCL_DATA_RING_SIZE,
+		.smp2p_wow_exit = false,
+		.support_fw_mac_sequence = true,
+		.support_dual_stations = true,
+		.pdev_suspend = false,
+		.cfr_support = false,
+		.cfr_num_stream_bufs = 0,
+		.cfr_stream_buf_size = 0,
+	},
 	{
 		.name = "wcn6855 hw2.0",
 		.hw_rev = ATH11K_HW_WCN6855_HW20,
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef2..29727ee94bfc 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -147,6 +147,7 @@ enum ath11k_hw_rev {
 	ATH11K_HW_QCA6390_HW20,
 	ATH11K_HW_IPQ6018_HW10,
 	ATH11K_HW_QCN9074_HW10,
+	ATH11K_HW_WCN6855_HW11,
 	ATH11K_HW_WCN6855_HW20,
 	ATH11K_HW_WCN6855_HW21,
 	ATH11K_HW_WCN6750_HW10,
diff --git a/drivers/net/wireless/ath/ath11k/mhi.c b/drivers/net/wireless/ath/ath11k/mhi.c
index a6c9ff112c68..c94546c367a7 100644
--- a/drivers/net/wireless/ath/ath11k/mhi.c
+++ b/drivers/net/wireless/ath/ath11k/mhi.c
@@ -393,6 +393,7 @@ int ath11k_mhi_register(struct ath11k_pci *ab_pci)
 		ath11k_mhi_config = &ath11k_mhi_config_qcn9074;
 		break;
 	case ATH11K_HW_QCA6390_HW20:
+	case ATH11K_HW_WCN6855_HW11:
 	case ATH11K_HW_WCN6855_HW20:
 	case ATH11K_HW_WCN6855_HW21:
 	case ATH11K_HW_QCA2066_HW21:
diff --git a/drivers/net/wireless/ath/ath11k/pci.c b/drivers/net/wireless/ath/ath11k/pci.c
index a163168f3617..7043af933b44 100644
--- a/drivers/net/wireless/ath/ath11k/pci.c
+++ b/drivers/net/wireless/ath/ath11k/pci.c
@@ -1035,6 +1035,15 @@ static int ath11k_pci_probe(struct pci_dev *pdev,
 		ath11k_pci_read_hw_version(ab, &soc_hw_version_major,
 					   &soc_hw_version_minor);
 		switch (soc_hw_version_major) {
+		case 1:
+			switch (soc_hw_version_minor) {
+			case 0x10:
+				ab->hw_rev = ATH11K_HW_WCN6855_HW11;
+				break;
+			default:
+				goto unsupported_wcn6855_soc;
+			}
+			break;
 		case 2:
 			switch (soc_hw_version_minor) {
 			case 0x00:
@@ -1330,5 +1339,6 @@ MODULE_LICENSE("Dual BSD/GPL");
 /* firmware files */
 MODULE_FIRMWARE(ATH11K_FW_DIR "/QCA6390/hw2.0/*");
 MODULE_FIRMWARE(ATH11K_FW_DIR "/QCN9074/hw1.0/*");
+MODULE_FIRMWARE(ATH11K_FW_DIR "/WCN6855/hw1.1/*");
 MODULE_FIRMWARE(ATH11K_FW_DIR "/WCN6855/hw2.0/*");
 MODULE_FIRMWARE(ATH11K_FW_DIR "/WCN6855/hw2.1/*");
diff --git a/drivers/net/wireless/ath/ath11k/pcic.c b/drivers/net/wireless/ath/ath11k/pcic.c
index 2259adc3bbdc..8e73312ed435 100644
--- a/drivers/net/wireless/ath/ath11k/pcic.c
+++ b/drivers/net/wireless/ath/ath11k/pcic.c
@@ -85,6 +85,17 @@ static const struct ath11k_msi_config ath11k_msi_config[] = {
 		},
 		.hw_rev = ATH11K_HW_QCN9074_HW10,
 	},
+	{
+		.total_vectors = 32,
+		.total_users = 4,
+		.users = (struct ath11k_msi_user[]) {
+			{ .name = "MHI", .num_vectors = 3, .base_vector = 0 },
+			{ .name = "CE", .num_vectors = 10, .base_vector = 3 },
+			{ .name = "WAKE", .num_vectors = 1, .base_vector = 13 },
+			{ .name = "DP", .num_vectors = 18, .base_vector = 14 },
+		},
+		.hw_rev = ATH11K_HW_WCN6855_HW11,
+	},
 	{
 		.total_vectors = 32,
 		.total_users = 4,

-- 
2.47.3

