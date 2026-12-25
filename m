Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173446;
	b=HFbyfCUWFXiRzT4WSAXEGcfVCojF99E93YyEFKoRucRktY/TlgGbaPSWHnKCrpcdtutu
	 x/YF1qdESoSM40zKvgbKTs9/zIyjeafpWsRU+1vE7aYlMMeYN6SinD38dZNRBgWwEUgun
	 vjiB4MBcJ1nx+36iDaC+039bJ7P4RckzgLZ4LdTlIi2F0Bra7UCjrGtx9/2HSJWckdOi3
	 sjgimbTxTLQyzsjGQftCxFnwvpY7mO2OZbfA8measTVydSDSz8wGWKnPwl4meqhyJIVe3
	 PlTQzpQ4Toj2gl1t4fupVRQciQ6nEPa+aFjsbPzHyCyDk6DhHZ0dZPItCMMV6a9948A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KSqmOBN+XEruwGgQbW1EsfWv8G0achKPSIT96blXrjA=;
	b=v1nRIKBASQPGyJ0hoyoM6jr4jHXu8lDFlAFAJqmZqKwcGbUHdPl1eONoyu2tMX5LIOmm
	 JRxm3BHtSJBt9VxNpKdyiqUJeAynY/Xd5moWtePUNiYz7nFp0jpGXeNlZnNmgjacaUH9k
	 2BnxUUYatA1H7LpK+Pf/COYZJ40SXJlWSE/LDivjLZhcsDgZRu/Ngz1zqI+oUTlS/4nBa
	 on7CK5wyDnDnMqSZkLQgyA5T/W2K2P2ZHEw1DBQCEA36n3X1IfBZ1i/uyr6k48G9owZjc
	 E/zi/5jc5djXGR+vsoDta9tkhHyL5gdeXcoIx/tV3Al4h0bVoxkMZZ1Ri7Pi20UOb7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R2YRr8+5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HACsHV2l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D52606A686
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65D52606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R2YRr8+5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HACsHV2l
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP4198V418183
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:37:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KSqmOBN+XEr
	uwGgQbW1EsfWv8G0achKPSIT96blXrjA=; b=R2YRr8+5kae8rkJH+ZlQc/7a5uJ
	kJWqun0wbbP3iukVDWkKJphVwlb53jh3LaCfFROnpDDQwu+bPk0HN/qyEbv3fRUQ
	DYbKeKqOorLHKbgXKBEto1jwfgkZu2tbMffzQsxNvlCVLfqgx0EYwN6IhfSywaGX
	3DE+u/LPu3e9+DsijPhKuGI935vELyvVvcfVl4UZ8XrzgH4D6FZw2mrdbu6+7EiC
	yXYmt6XEolKvzqrYVsAmKA1tG3xOTUW0Oh7u5XTaX8v6Dzg/KZTbU63GAVbG/ZR9
	O2aJk+txBR6rNF8RFf9bFcxc/fuA0ethP+Mdjz20r+JBmjGcsv0J3W/cEtA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1ndjdcj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:37:25 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce412136ba7so1576669a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798173445; x=1798778245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KSqmOBN+XEruwGgQbW1EsfWv8G0achKPSIT96blXrjA=;
        b=HACsHV2lLnbsbxqpAnlPlCfo7CgoDG02ADa194ytgX8oyz/tb/l9X8jPNVV2Ct0Ht1
         YjPfHBdIppmaldIR/O3Pa5TlxPoxFot1s2SWctoOZKjuuxklu92xB8rRXx81ZgBIkW1Z
         f190/vc5yi9623r28+HzfLDDg9raGBLZt/6sQ0pMKZmkLHLIRnVVqe1HotItxqixI870
         QmcD8QMAYzPcVhDPS1udDYYd1gOe5I5jAfOgQa8/aiqi2K9UMnGJ3Is6LTATh7UeBerJ
         fWRCLXa9YcqZRGOFs4P7vYrvwb+pD12oHy4WM4nwAuwmjg80YmR2BZTcrUZi37Wx1uId
         Ancg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173445; x=1798778245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KSqmOBN+XEruwGgQbW1EsfWv8G0achKPSIT96blXrjA=;
        b=PdyigDqENiWnQubqa3WoFAMKfkhEn6F9YFUt9+d/fM25NmR0s1C3jrIY16SfmOcYsN
         4od3syt4ijzcmA3/YQQSY8EgESjU2WNaw2Zk8C9TK947+t2N+OuxBkVbbdAit1tXh5lr
         Hb0LIlKXMS1URgUniSewAB2vSTXhOkLwZ/wXf1RufA9cqSDg2cMfuEk9JgLFnsdb4fHw
         GqRfZ1kL7KpD07dSEoKKQ1CUZJ3HsWl30BfscWlaJENtTWYo2cN3LHYFVejkPssuU8RY
         TTayhCpOXqrk/PQ06V+ZDfOAXHBt57s+alvuBlWQA80zl1gStUrdpmgFnbXeiCpIaUQq
         iFjg==
X-Forwarded-Encrypted: i=1; AL+hErGVMBVVCh1ey5P8vpBDMwLkcdGBG/wg5RoKrbe4rUrWivImcHajn7UXP9mb14hEZb9TazLNG/C0hqCfk88=@vger.kernel.org
X-Gm-Message-State: AB4q+uGq56mkapqKp15PfRUZHC7G5IBe/YjAtllpSBaHiXL3D8rYrTA3
	WGgmspAAEZlfHODtn4HUMM/khrTZdgvLKTTtj2pnHJHon1y7ftqoxB67baaRWAZ9yZRIDlgepP2
	PYfERKkQwnXYp2pgOWr5rzEt6rdtccTSxs9m1amMnaynRfLQxJYhUyAIAvCCEah/SclY=
X-Gm-Gg: AZFdTZfF4NSTvFniSRFu+PDWUAut+2IP5JlVFoyv3JTRZlGJ6W4AKFy+t3RqIZI3QtS
	YoDsr3Oxsyv1V9smNe9MQxUHZV+qHdlibaKU5SUWnAlfd5zQ7CmS/PV9wDG2fZGmR1yHcRJAdGN
	+hUuRpAfhXMjLJpG/j9NkVDZuJbUxFOu0uVI8/dlSOs/gnu431jhN0o7PzKra1l0CmNyE6aGsFU
	ZvmS9/wbTkZiSFIhS1xq7c3bF5NNhf5XMZJfI7T5GGukaPAfwrfRcRG+uS1qru2/mlWmswzVygG
	QAPFJ4qOtvVBKBkZ4iHyvLwnH9jPAUcJ9mOfmcpx6rN+Ns62nR2BqlcdZfZs0bUPTpSg0GqbGUq
	5xu0Ez/I5X2g88ccdu85rzE2/V4mRqOxJM/j9Bq3rEPP7KkYP1ULx4sGp4+5W1x2Rr9+KZ0Yz85
	p8gzIsiRz4C2inKjL85eeajVOOgVBEj2VyI8FLcMBU+Q==
X-Received: by 2002:a05:6a21:ed01:b0:42d:2212:c965 with SMTP id adf61e73a8af0-430de6f49e3mr10906379637.62.1798173445248;
        Thu, 24 Dec 2026 20:37:25 -0800 (PST)
X-Received: by 2002:a05:6a21:ed01:b0:42d:2212:c965 with SMTP id adf61e73a8af0-430de6f49e3mr10906362637.62.1798173444792;
        Thu, 24 Dec 2026 20:37:24 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce457d9a571sm4382275a12.24.2026.12.24.20.37.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 20:37:24 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v4 6/7] wifi: ath12k: use WMI_MLO_VDEV_BITMAP_SZ for vdev bitmap bounds check
Date: Fri, 25 Dec 2026 12:37:03 +0800
Message-Id: <20261225043704.3915154-7-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
References: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX0ySJMQUoK8mo
 Pg8wADRp4+Y8uqw75e3CxgovUEGSIRO0m+74XjPECOjoO9tcfstSCWqThV7OIYgce1r6Wf+2kRk
 DaOEeBXR12O13BnNXGgGErMRd+rPOws=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX+mK13FlcPdrt
 txrHcWngtXlWdds5Fgp63klHohCi9WrTju//Owwz2AfKfxKrOXNE3Z8XK3pz7PMlZmR8pQW7A+2
 Ar1SYqpl88q7IJxAYzDlrrDkQc12oU+U5irROylSFkwSR3zd+ScVUHdpehfrnTi3VPk+vZnD8Dv
 VE1g9LV5Jn4ogEpR54bh2nb0GYvJYIAcS8aevnzg+YTIfNVdFyw4crP8YprkiuIMXRhkSLrgMqz
 1myMcPSYXFqcz4s59NeMjdJjIejOc02Z9U8vTFI9L1fyv/DSB4ZmG1rps4H4C26z0eN/5i4ubws
 PxAizXBEyMr31YxCuPV3+Ythc0D6PYvKMV+DkbFszjylrQElrYgPgWCPYH8yisUCKE0MRnliuHg
 2xDBv9n8Elq/+WVLXu39KnjsFzp5Y1z0P8AQi4R/COjqpFYsdZummXo3lmMSL8A4rb+6GnmQelg
 DAIvTElcOeNrzUNmGPg==
X-Proofpoint-GUID: mfBbwzMht9v7Np6vgkjxvcYSxre9acGi
X-Authority-Analysis: v=2.4 cv=ePqGH3p1 c=1 sm=1 tr=0 ts=6b2df305 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=LZTIgfvDWzmdvsE2OGQA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: mfBbwzMht9v7Np6vgkjxvcYSxre9acGi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250018

ath12k_mac_mlo_sta_set_link_active() fills the vdev_bitmap and
inactive_vdev_bitmap arrays of struct wmi_mlo_link_set_active_arg, and
both arrays are sized by WMI_MLO_VDEV_BITMAP_SZ. The bounds checks on
entry_idx, however, compared against WMI_MLO_LINK_NUM_SZ, which is the
size of link_num[].

Both constants are 2 today, so nothing changes at runtime. The check
still has to match the array it guards: if the constants ever diverge,
the wrong bound either rejects valid vdev IDs or allows writes past the
end of the bitmap arrays.

Use WMI_MLO_VDEV_BITMAP_SZ in both the active and the inactive vdev
checks.

Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00277-QCACOLSWPL_V1_TO_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index dd95007bbbd1..9dc80e824f9f 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -7751,7 +7751,7 @@ static int ath12k_mac_mlo_sta_set_link_active(struct ath12k_base *ab,
 		vdev_id = mlo_vdev_id_lst[vdev_idx];
 		entry_idx = vdev_id / 32;
 		entry_offset = vdev_id % 32;
-		if (entry_idx >= WMI_MLO_LINK_NUM_SZ) {
+		if (entry_idx >= WMI_MLO_VDEV_BITMAP_SZ) {
 			ath12k_warn(ab, "Invalid entry_idx %d num_mlo_vdev %d vdev %d",
 				    entry_idx, num_mlo_vdev, vdev_id);
 			return -EINVAL;
@@ -7771,7 +7771,7 @@ static int ath12k_mac_mlo_sta_set_link_active(struct ath12k_base *ab,
 			vdev_id = mlo_inactive_vdev_lst[vdev_idx];
 			entry_idx = vdev_id / 32;
 			entry_offset = vdev_id % 32;
-			if (entry_idx >= WMI_MLO_LINK_NUM_SZ) {
+			if (entry_idx >= WMI_MLO_VDEV_BITMAP_SZ) {
 				ath12k_warn(ab, "Invalid entry_idx %d num_mlo_vdev %d vdev %d",
 					    entry_idx, num_mlo_inactive_vdev, vdev_id);
 				return -EINVAL;
-- 
2.34.1

