Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463153;
	b=rajLvQA91BdiXnTn48vLK+8TRoUosubcLkJ7Xem2RZmWM5HalR2CHgoXB4pw0zQxPT4y
	 vO77j2YlwTDoAPLLL6WR72HL5ExoSg4Z1lZM3GDzzSW2YdJXzrHLvM4JQWO8BsTCW+Q8W
	 XfLGVqQsqqiEn+D6KLivFrCTTDG57kgsOraiGmVsY/VTY7w2EeUNDcXpy/RUz6GfiYq5T
	 ft5h4CxnYkNRwKdtip04sOrI2xCjfKa0J81Kq/Ct07i3TTLKu+KT4IFnks0HpxsWRxMfo
	 185DD/sHJBYj+MRpllADISCkhhHe57qzCnk0K4kIQeCs01OdHCJHRqCK4v1OAqAiCNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463153;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=in/dgnZE0If9Wl+AhD5AWuCJ4simUx2LaiQYl35bcfY=;
	b=f3/IKMo3WruRJSFYmq2IwoyxlQOpvm38UtJFzlEgzf2qtPSsaZqy1WOe7RWB1bsVY45i
	 1d9YyapXb0G03BZvaPeIEnRfotamtOT8T3/6lEB+bxlfmlLPpKqEvhSzw0Sw3jxTSzhE6
	 NYergSCLVlOz4sF5rohkK5kfLteTWBDqvoxCgN6e0cpsALdvbncdxXtzaxwlwkOWXbvtd
	 tzKgJ4OC8lQnNUfrSMBwfIYBCc0YuBtDNI+2keiSty/7aiixbIVg1zrmGyC8tkPadwt//
	 9JBOCIfyPpU+OdKHe2RpFcvE2vAHzKX2s9IE1SlOxDhSVjUXNRzVz/51ognwg09pZEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q2J1ctlv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H96tW904;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 944B6606A327
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 944B6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q2J1ctlv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H96tW904
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK70Pm461646
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:19:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	in/dgnZE0If9Wl+AhD5AWuCJ4simUx2LaiQYl35bcfY=; b=Q2J1ctlvyD6JanjF
	iyV71D9H0Wx8OScILh3s+KmBoDu7UqBM5nCHe4Hyle3zwPgz1xsK//O2yR9biiZg
	f0EhMVbZSDnRSPZQT+1QJkq6FMZCKmhk5GxjVEadNb1fSH1ET8CkprNDe5IZC2l4
	xnXqFvSt65aghlFk2tf66m0SmxyHNFyYi9uqo1YYWEITA6g/cUsUWeyk+d1kqmy1
	16kIshvpzR6az+U/JlQXbkjZocvvNuXZSYR7JEJzzT5RWnrXAeIe6LP60NQ229wA
	IyIDR8b0Ja6aP8uor7JpaJtLI5jOL28vhJdWcNJ84ju1684orF/RvJgHl5OJ/UGj
	kN8D5A==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbhdey-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:19:11 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f3fd180b58so2112635ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797463151; x=1798067951; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=in/dgnZE0If9Wl+AhD5AWuCJ4simUx2LaiQYl35bcfY=;
        b=H96tW904BtqxWQdRvSFcjqZ+ZTg1xV1HpeeJZZ4u2C+EwCyUiz6vyrLEUQ0uj6cQEB
         Wiy1zrNgBNZA467eDZ3tl5CkoMV2GJZjg/vfnak8ZY3dKNGkFUQqxhELjUhXH3Jd21qF
         ZOgJoD/OKV0gyAcAVuSZIezZpwPTP9LE4zUkMsq3RDo7LY9CygZwidYqB5l7OKzzMHVT
         qCY4yNaOjLtHNyjfepQ/FPVDVYEcZKydCEpkK+3k0/PVH/Q9iTFiMh9NSiWDuxNBDtoQ
         s7z0ggm3EiyCjHHD+CruCGVVzPTmoMBamRF19WgOKghudw/iJQNuGVnybj8cwWeufGPn
         h39A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463151; x=1798067951;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=in/dgnZE0If9Wl+AhD5AWuCJ4simUx2LaiQYl35bcfY=;
        b=jDvISydEFxFRt+YSpeTcZ2bemhCwL87L2fbn7hGQOMEOswQcOGhi718YRliCcM1m5E
         /zOFivWsPmZ/Yg4ZqGJRUFQ6zbJlFIH3np6CzM//rXSih98oeqNzrxXtMryhzoPg6ySJ
         SkA/eX/jI0TD1/pZ9/L6HrQHgYInwEGddf8rQQv73bBdeZcl+cbeHULRerG4B1OAYsqP
         d3bJVK2g2dbQ382Mq7I2lp0cQpVrPeIUA4U25p2A8wcWZjhSlYWIFKbJAhzE5uPnx/wZ
         U006vX7KNhFAiJaRg/WHzZlPIMtwhDCdClQmwaNfRyCnf8anrQtlijQpfmP8SpFAXvA8
         KQmQ==
X-Forwarded-Encrypted: i=1; AL+hErEnncvzgqLpRo6K8HlhkBKGSOEDbZBbrUHFr7UfG63gqU87QBAI59mB8uwEC92PUt4xTb8foeeCd54r0U8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyPcmp14HQleZ26X6AW/+66TqAlMP/Wrpyayf9emCn8HZPB+Gd
	jfE3uuMSrYGyVFUa3ZO8SRX9NQjZCJkZgLoi19GpYIPqRR/eUBTT9m9ERh9RFXRwVNEKh/EZtQc
	xcyVBdKWFDWtGmNBsWoERJW1eYIfsT85lKXxH/KVe4XYRTFfpG5zn0Ov5YZnIOZkYPAk=
X-Gm-Gg: AZFdTZd/nY/66YlB/f48PQG7TVrQZZF/oq1NyPjna7SgfPHDPGT/RTCJ62iRT8zke9u
	HcK+6dCetwm0+iLoa3NWmz5VOL1syX8tpv6EEfgP7Hon0POD958Dod/tlM1my7/BcrsIk5mTagJ
	d6h8bWeNaM3E7OndohrbsyJP3WBc/MyniQXkXdM8oi6YVVdnHVhkjf5F3aresEYDl//SEvCMgg9
	ckJSZTzf03ThDAyyS4WBYyS96IMK2qSlD80cRf1iRij4Le1jI87pN7B5vv/MrX2UC+bdMVLKag9
	u5zNsA271BC+MjIsCpraPBGygocWNOPfYUWYeS+BxoZas4f18vEtSr9oeg2cT88agBWU9meBuve
	RviWYc6287dIeU7nOcv/3y/bfnQaZsaM1mELIi9Uyw+/UE8gmeNnNexPwwujagDvc36gSTnhfz9
	FFXUeRRzZ/iUfPiZodrB38UDoJlmBMT8q3bo1mUl99ELGk9aov8uDW6ZtPyTwvQnPc8pmsnJs=
X-Received: by 2002:a17:902:ffd0:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f5488e072dmr544405ad.7.1797463150777;
        Wed, 16 Dec 2026 15:19:10 -0800 (PST)
X-Received: by 2002:a17:902:ffd0:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f5488e072dmr543315ad.7.1797463150244;
        Wed, 16 Dec 2026 15:19:10 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f540212798sm4300915ad.8.2026.12.16.15.19.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:19:09 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Jiwoo Kim <arpe1618@gmail.com>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v2 1/7] dma-buf/dma-fence: Add cleanup helper
Date: Wed, 16 Dec 2026 15:18:46 -0800
Message-ID: <20261216231856.42175-2-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
References: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: ySm_xsMxWgbxeU9orhZCN1Y4oBF5ooRc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX/3YqPglc7Ciq
 nYPMzBCRB1Ejm9cBnRoE1zaevZeLouMKdYljQzpeFohan4pEP9r9hBh60p3ZEzqGsIzRAEeaCrZ
 SbWy/2LiH+FP6DJgH5b0P7SV2kQoVoM=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b231c6f cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=zd2uoN0lAAAA:8 a=nmAfNrW_VNmcky8pOgQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: ySm_xsMxWgbxeU9orhZCN1Y4oBF5ooRc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX3435iwrlXfJo
 9Hpq/ZDiVuIxp1w1feVwiqvNhBoEoD2J3I0UkmYmP7fViw654NraJcUWuNABVruUwYt+dRo44iq
 zzfCo7f/QZM+4rzmY9hvYNthaYNokFFAOxOHmcAD9r6YAX83ZZUx46sLhQI20G7TQKk3pNf29B1
 SipG1Ix26TsDXXwwizU/QIb2OYRuvWdTZ/kd2Ht2ujKyaNas2hsLCLBq0GWIDhSsYul81BvXUM1
 Jom6Asd58wOwyaV5yyFDLizcyNjNz5d3OFWZE1j/NgfybztZ+GhLj9wCXWyvQFt371OBcCsobiB
 9LRJKIRLOegBP9lpfDhweh5xv6OnqxzDI6TRhTsvRdU4wv/Cs41/nI+t9EOIftoDD/5qdhIevHe
 aqlSF9XG38deI2mWi8mVNatRCxnmroJsiflqR3f6UteQqAcbym6QmX4u0796j8Y2QzoLzyuWYqY
 r3/A7KxMa8IaX4v274g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160092

Make error handling vs refcnting paths easier by allowing a dma_fence to
be annotated with __free(dma_fence).

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
---
 include/linux/dma-fence.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/linux/dma-fence.h b/include/linux/dma-fence.h
index dd07d128adc3..93c04555495c 100644
--- a/include/linux/dma-fence.h
+++ b/include/linux/dma-fence.h
@@ -311,6 +311,8 @@ static inline void dma_fence_put(struct dma_fence *fence)
 		kref_put(&fence->refcount, dma_fence_release);
 }
 
+DEFINE_FREE(dma_fence, struct dma_fence *, if (!IS_ERR_OR_NULL(_T)) dma_fence_put(_T))
+
 /**
  * dma_fence_get - increases refcount of the fence
  * @fence: fence to increase refcount of
-- 
2.56.1

