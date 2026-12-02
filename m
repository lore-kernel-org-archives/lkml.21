Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198352;
	b=Ik3msTcf7v4cwKHGwDxXacThjTELDsfU9Af99oB+kQA0J4GKgv1A0kZACk9b0rzkMv0V
	 +u7bdh0QldtmnMbuwput32FbX47bAS+mmeCDqJ2GM4785/yVJhY+vKlBQ1hm+fDraHfzg
	 q9K79UYkUnAo6kZSx8EP1qDjgnoPsmhzdAz6YxabcvwtfhCX4YYKwxSGIRtePQAxkgRKM
	 ILZxPz7ondmZT0f++tmsLPsPxa/MIYYP6tVOUxECxHxbKwdKR23FUZiuMIzHHz/XFiic7
	 hZjnpzxZu+t8izvM//8rN7u0ch8WJB8DGM0lRB6ozR01o/sbmjpDXK347r0daU2FqdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198352;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SW4RgGCEXo2vT+QxN+Vdwul+/MTxpWgRHzI4kqJAD1A=;
	b=zc6e2+sl4Y9BshHpHyBBpUvUryiCdDljtIjB/OwBswq4h6hKPp+NC1QiuF6eRJHGiGZ+
	 Ppb41908WI8FfiU48sxGpATQYL+0JnK655L+Zw9+oXVNycvWBAG5WmlBnmFks8C1weg2Z
	 jnK4cW+xTRNEQUf/4Qbw4iwTG0K4JkkBqsR8uOn+lS+cdkksrSPVJj05N6Myddn7MIftu
	 byNPBTw3ycAGyAi1nqnwTi5FQpJqP6Pxo0SJebgxRXyGYqGLeEvvI0xJkp75Le7mmiTVd
	 tN8ehthzrtNdMEYTaOG8Uq61PykgyubJLqGxxdtnm7GojGxf5dDH+ZywWR1pKhMqc6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F27ZnWbA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RgVOruZ4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F25606A33F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97F25606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F27ZnWbA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RgVOruZ4
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qCHp1566406
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 07:59:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=SW4RgGCEXo2
	vT+QxN+Vdwul+/MTxpWgRHzI4kqJAD1A=; b=F27ZnWbAObIbcA1X9snpgfFuaYO
	eRG42TClPzmLDs2UodZKI5435d//c+gpG6iVaK/QQNH0bf9BMbLXHfnT6WCcuIB4
	v+j5zZkRbFU7PHcEFp3knw5Gdd8gmwsc6xGYQEYrHMufPUzkkOJHunPB3oUG4Nd7
	5o001rz1V42Pr4/+7rfmdBu45rdHm7Cg9JxFdRsSwMaWay/DmZY0vvZmgtPKKRd1
	LdfPR1JAV4whxi9GeuyXLZzhFi8mKzBIamHvmZ04NHXl1j5+9yH+0LgSk6VIVCl3
	blS7L6+DTkeNnw1dwDT10E1ZOIqbpzSdum1gTJsAiRizah0ZBSmZzjMPR8w==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8adh5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:59:10 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb8931aeeaso6126303a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796198349; x=1796803149; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SW4RgGCEXo2vT+QxN+Vdwul+/MTxpWgRHzI4kqJAD1A=;
        b=RgVOruZ4CVUo2Jfq/IfFTVM6EYcfPY+CqmylRakmdxxesKm528J3D7YhKEFSfwYolN
         8YXckuMufTVk8KHgDvqrQjlauu7QmDZRCUsu/SdQjcvIzzuLRAVYtipF6gOiZmxt7b5u
         4EMBQOpN55oyAqXwFfeiwIUN5g6KnQ+PN5yteebGpm3YB3W63izuDLXRvr+hnEg7l/2d
         uITCd1GE8e/jRSACpZE+rSka+GhuvR+X2O5ydh3mxwG24bQ+21O7fwA1rfzwmmsgn5hb
         d5zY68ASzIBJJik1q9wQRcHU8Pb8NkxTwXeULCovSPD1epadcReQoVGB1QYlHQ/NpFMk
         uVlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198349; x=1796803149;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SW4RgGCEXo2vT+QxN+Vdwul+/MTxpWgRHzI4kqJAD1A=;
        b=PwCY3e9sP+x25EgJLO1fZgyVliYIp+nP2IJ4zQPTTaXdOC8krbDrtladlqsPJh/5O3
         qqZ6Gs1UCcEVLwZE7fdnqBC00HKFbZBlEHCWUaJoJjYG+zBa91SCWb7OoJycNzJFiUWy
         ylRr9grYFslNm5UKxQIRl+/ldViRvYurhnwe7l9QxYduS5U3er3NCvZefZCPFfKyVcFP
         9moPpDNKpQ8JbHb+hTheAkEoszVtnZTDwZ+bVjw/Ru2LRb/Wo3xkm0LOFeol5QNetI2w
         OZtcTf+UHXUHZSAqfE3z8A98CTSgsbM6qy80t1wiOkIGHarWpyu3QIGOF28u9HgjUzMy
         tp6g==
X-Forwarded-Encrypted: i=1; AL+hErEpo5dPL6jwWCm8cEQZEpnc7AgZb6c9IZLImjqqOuvXqFRbNvEx+fH5SqJPUKV1i8sx9w2oHJhIEkrQ068=@vger.kernel.org
X-Gm-Message-State: APuU4Z/221c1k+S3gjBJl+GUXxLNqQyxMgnwkeKdKX1knOFib280ioWP
	iaA5GgfciE9U5Iae2BqdarhHoWo0cPkLcJV2O2Nkr9olD38XSo/HfZqmIhOnNbvClBAX2YoaAws
	SPRUN+iZ4hSmbgWTbTq10rzbzO1eled8Uu1/EeYuI+gDfeRoVZH9tvhYaXPMiGkp6oBk=
X-Gm-Gg: AZFdTZdA23JP561sOHuyjhnhHCzuj3D7Ql8H5bNLk/Fb4fgd3eCMd2r/MowF1ahak1U
	6VjinoGpfc9rcKBkQ73+hFn0wjIupWwJk4Z5WXMQNk2yv5V5rEMsYQMqNauPvcW2eAUVoT6IvVK
	7hl6VCMOZsgC84mxu0fCN027rMXt4gfs9Iu1vCazdG6GjnNsYe/tiVyXfOMGAntBckdJscKrWe7
	AH/0j1fNjQzR77FWd09NL8Id7BRV62JUU8Pj2d8XziIEY18q2Y3KPfvcwcAbHbElziOMGz5MQci
	5fEh7m0tGKo10pLmS52vfNc7O9acOAiS9LexZReSAbhO8X0DhjuI1AE+0VJKDPJ6F27YlLIL/Vt
	OcyAxyvjessv52Gzb1nTe7QtPr2AgUcPXn4ZskP/Jnb2FOWP4thayCiydaRhBLxmrI9oD+/+2jI
	9v4iEx8zHeJOZm7GLaZBFC6lRsFBspH6M=
X-Received: by 2002:a17:90b:17cd:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b41c8ffaaamr38043888a91.10.1796198349288;
        Tue, 01 Dec 2026 23:59:09 -0800 (PST)
X-Received: by 2002:a17:90b:17cd:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b41c8ffaaamr38043870a91.10.1796198348838;
        Tue, 01 Dec 2026 23:59:08 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde9bb05981sm15810382a12.26.2026.12.01.23.59.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:59:08 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v3 4/7] wifi: ath12k: skip links without channel context in ath12k_mac_get_vif_up()
Date: Wed,  2 Dec 2026 15:58:51 +0800
Message-Id: <20261202075854.709417-5-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
References: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfX/1FEoW5dn/OR
 nuUoK20flo5yaLR8gbfw18AAxN6s3ZoFtjuGAgob3tBLkCvap8woEfEs9nClccVv0Nw9CzuL8TY
 NO6+Z1jksUt1L8vGfMg3ObKpeHkQkjg=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0fcfce cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=gfZQdUK8Rj-w2-3WJ4IA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: pR0yq1kdaCKReFS2m_qNROY1URC8MpVN
X-Proofpoint-GUID: pR0yq1kdaCKReFS2m_qNROY1URC8MpVN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfX75NTL9Ph6gp+
 T98S97kgk79OzYr8c33m35kyN8NdoLUw/nlC+GIeZS/Q1XMmdzhUbweot0uNMWKf1kvV+zCFT4N
 WLWnqUqVDQ0yD4UdCIwZKKaGY/0dIuzVeEljhyBT4iK+fI/t2JuyNOmE9KIdk76ZmU3vbG20G+r
 UnOrZarreTaDMdkxbQgxdGPY0WQ67pfwEZB6L6k1xCkysKbzJKfSsUlq5Xu3EwJJMOGlaFgXzsq
 jt9KDRbfkPyXGjnR93etNQng2KiMiSEqsxVJpn+imVZGY5Pb7akBDzuRDnzjtQYZTeKU+GTRphk
 zUs9bB2Xe7NLzRUBj5uvdcweyoy0QbVFcTcwfIccMY658ZN4aw8WNOZfLFWnwUVZMgTTAH1FGp1
 hMdelVHcpHy4VBh6jLkkZeu5Pa3pDl67k2gpUMI1ksxeDz//0RKecyXiYa7bnMYCA/ayr7GVx+c
 oo8WMzc/bXLk1H/oBhA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020031

Active-link deactivation releases the channel context of a link while its
vdev stays up in firmware. ath12k_mac_get_vif_up() returns the first vdev
that is up, and that vdev is used to derive the target pdev. It could pick
such a deactivated link, and ath12k_mac_get_target_pdev_id_from_vif() would
then find no channel for it.

Skip links without a channel context in ath12k_mac_get_vif_up(). The
WARN_ON() in ath12k_mac_get_target_pdev_id_from_vif() is kept, since
callers reaching it are expected to have a channel context.

Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00277-QCACOLSWPL_V1_TO_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index d454031a231d..4478a7ac5253 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -953,12 +953,23 @@ void ath12k_mac_get_any_chanctx_conf_iter(struct ieee80211_hw *hw,
 static struct ath12k_link_vif *ath12k_mac_get_vif_up(struct ath12k *ar)
 {
 	struct ath12k_link_vif *arvif;
+	struct cfg80211_chan_def def;
 
 	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
 
 	list_for_each_entry(arvif, &ar->arvifs, list) {
-		if (arvif->is_up)
-			return arvif;
+		if (!arvif->is_up)
+			continue;
+
+		/*
+		 * A deactivated MLO link keeps its vdev up in firmware but has
+		 * released its channel context, so it cannot be used to pick
+		 * the target pdev.
+		 */
+		if (ath12k_mac_vif_link_chan(arvif->ahvif->vif, arvif->link_id, &def))
+			continue;
+
+		return arvif;
 	}
 
 	return NULL;
-- 
2.34.1

