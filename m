Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173439;
	b=GlTVGIxPk3zrj9OoxzbnMdjzOjuF33HEurOJw9+iv/EXjgIekOD9SSHwVCUPmt7QiWWd
	 nsPJT9opWAo8rv+QCz69tHWlAzar2ZcaF9IPzMY9c4u1DSk+ECHfugIfxX88yxutZdEGy
	 4TAgu8vPF4/YWoXGwd5qqoXGy3lJ0SLyXykIS4+s2O2//0aOlBgmmX20OKjluR4l8jI1Z
	 XsLhZTIbARQxTp31eSVdWDFD7fWkLDKqTq56G8fk3AEoOGZ09yvvJOJv14wp8UtXi7/Bb
	 b/7VqUZdigcVzxVwRh09U8xEjynJSMlam8FLEKnY29cPKiz2u8tOS1uEqPLMKpMA4Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173439;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v2aql3IjG7qIvo+LWmtndR62Ozzc/dwkvAQlwDtOiyI=;
	b=QBo7x8DQ4SDhaACRgzeQMcqs/UAxvJ7sBy1EmfJzdrx+636uPmhISCeYxI1o+jiLAtvE
	 vUMLVr9I8SRwf5oVKnex2hzR13SLXhYyDq6uKUsN3jcJX1ImfYXZ5y0O4iYC+EDEmkzGy
	 av5Rxgexc+2/9dD2nrzXSBZh3sMFPgNckTOHE2T8D8DRWQdN+aWOgTLTx85wwq0rPqJo4
	 cJWnY9k6Egi4xzq7WKX5EQ4qnd9k3d7fv0elZUBZjRRk/UiwajpN2LMo9uIjg83wOhk3R
	 0ytzG9oSDVRXNv/YLrmXZsdWcAkpL2Rd/P5wcvD88BKEadLDZD5hIL699qgmJyTbzBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K7puRFhT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JOMs1Ger;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A50606A68F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35A50606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K7puRFhT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JOMs1Ger
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP41vpZ419336
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:37:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=v2aql3IjG7q
	Ivo+LWmtndR62Ozzc/dwkvAQlwDtOiyI=; b=K7puRFhTlpandw6QKYCZ47iBH0w
	NxftVvD4J8AYyA9MHIM9llSqWo67SWdJzovblWrHhK+EM3y6bhFqujQhSQS5jyEM
	1a2GgpREuA1ZXJyrqiljxYKE377viB3B0QzV1hPmhRjFZzu4tS7Vj+JoDuODtIX4
	tZlIOtbmq3pCj5Ud3QE69uvETqBdgQKhuCN+aQDPl24MNQgXZM/7Yly8Kb0lqn5X
	PL4KX4RokMBecj+QL6JO4xUyPhn35EgoF45xTdEb6nBbl2dQUZ22LdF6yjYZeYq9
	Tnr9UofciF/OtjOY+PS7JMeuOZDr6ZoiCO6+wtrEOweul/qV1PTBMJSnDag==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1ndjdbg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:37:18 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b9abe6f07fso2999052a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798173438; x=1798778238; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v2aql3IjG7qIvo+LWmtndR62Ozzc/dwkvAQlwDtOiyI=;
        b=JOMs1GerIVJI2hiOYimE1ofKirtbdVCLxmNN0n7PgNpgJKuSeUDQNIxJqZRJRTG8Wn
         ugbXiaWP78qgpmvpf3V7pWEZ5wTZbfOSDgIxdj8cSIW+M8cmxwttJHLTFbC3evO2Qyop
         dl7x27HgmA1ItkK6GymYxcsYsILpkK+UVCWQHjyQUOSK0aqNEweJEPz7D5Q2BiwH6m9Q
         cdxvg5xo1Up70lGGJdKDfN2MB8XdP3/ZC11AvxciyNgmLvZU2FEE6qII3BvM6QHKaDjq
         9lgHWwsIzPqgBB6RUjXUP/WZj3OTQjyOXRri8bexs6givevEy6iGaHNE+Lkhg+e4K8ao
         G+mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173438; x=1798778238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v2aql3IjG7qIvo+LWmtndR62Ozzc/dwkvAQlwDtOiyI=;
        b=GNNErIGnDlU69NFeZSuWzTwWZIQF9gG0N4BhZd6FLJRcepZq1fhq72ulAUCNe0MPAj
         xStZIDbyN9VnRqDyzOwZk6e56QJW0C0LjRh0WTwAnBp2ybtcdiRklXPUVPdNTTGvCid8
         j29pHKAWuAOCyAAZ3NkGvZvXfliQmQf0MLUJk9zmGBG+z55O020LZYoMwPfoAGNgO730
         cc0HCo37lSrAn3I66p/mrYOgJ7lSYQG4H1XVpeuMGp32ctcbyPfRH/eg9r1BQ59iHu2q
         BjRtpkOnNsaKuLEUkMUamtTMDTY7Vm0MrYGjW9zKyzSFjDHBkoQFymSnJAm4Krksyn1t
         BqAQ==
X-Forwarded-Encrypted: i=1; AL+hErEJvSujf1laTzqckLjr9iB9ZgdmgxF4ZtWy0kAa8101vpSZWhv8vDBLGTdo3DQN4p37ciQLgR38dNwjhHs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjdsYf7wED8MssokDLVhYY8+q5iFRldTRxSdzltJ3ihyBUAqYU
	SUwuYBpJZJpaU2lBX7L4i2d4wxJsA6nRhnff0819Xe8w5Mo73jcMU0zBOadxGTMC5m2Pl4KKqgo
	Qw+6odE4z94u+dwh/zKjQCrYVpM9zynxgC/d2TA5KycHfE+NOyOLYQfqJGfC0/n4jak4HuFaPEg
	0=
X-Gm-Gg: AZFdTZcmVWDRlULtWgxaXKxbimzD2M514t2X3VGd9JxKdaiXcGBrmkiKyp+rl4YJrQs
	dPWHpy2cZHe1/qB10yn4gwGXtYMIz5hnlTJUqLXMKXJmFCV0hvwvDFW8iOql7MDmrDh17BWuUbb
	OG9vpVu8z+vu3MsIGEuO1jGd2KtPrMQxSGENtn72pbzZjjiq9VK5OYesyhWzVl+uuhlCzfYoEC6
	NL8qTGirXzy4rjwrodRNHUYXboIHBrIeU+3HbmXfwE90GWzzQSVJZhH6w6RpM4Ax2ZEVMYHv4jX
	CeNfHMwbHB+5DeBo3h04zKTqZ3+fHsVKifFhqNCDWLTLwDce4kN6VajQKGcWApUuFHTt5Nme5JE
	59IdrlOGn72piH4V525wJOSvE6Sm8aX81cTASarBb612gfvkxC9KZbSulc+qlZ8+c/G17rOP+z8
	o5+I6sDA9Vde9DJPWRY3gLEYZgH9nId/J0GRQ2J3I7aw==
X-Received: by 2002:a17:90b:5543:b0:3bb:8a5a:f7dd with SMTP id 98e67ed59e1d1-3bbbbbcb68fmr8757080a91.64.1798173437693;
        Thu, 24 Dec 2026 20:37:17 -0800 (PST)
X-Received: by 2002:a17:90b:5543:b0:3bb:8a5a:f7dd with SMTP id 98e67ed59e1d1-3bbbbbcb68fmr8757065a91.64.1798173437161;
        Thu, 24 Dec 2026 20:37:17 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce457d9a571sm4382275a12.24.2026.12.24.20.37.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 20:37:16 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v4 3/7] wifi: ath12k: fix ath12k_mac_op_change_vif_links() for active-link updates
Date: Fri, 25 Dec 2026 12:37:00 +0800
Message-Id: <20261225043704.3915154-4-miaoqing.pan@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX1k62p6K04kMr
 ++mEAJmzmHpW9nZ+rLomXkFUeyj0nwz0L8jJkIgQhJfblWaUQA9JyPp3HVqUDCUpkoEio1VzPi7
 GcN5HjxjlP6c1Cl6i9VegMkAWdOMAAg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX7UKO3uIOYw3N
 ERGtJ1bzNWXSCpYoxhil9b0F6c44P+WE/p0HD+lO67NyimVSTVVuXATNzd21MhZkTAmrDJAsPUS
 DeKm3a5HUguUbY1uqwmAlvJpI1dFq6AzyY9hqdxXcrj6vORD6w9DaTAqYc+00Ovl1qESDEQC4Iy
 t3miovb0di5kRymY1WA4kJDJzP7i8ZzBi9KlEXOsHrL61Sz/4IKE0UalnBI+p0JeGzZ+WGqGbZ7
 hy+LnrFERFo2t5VH7uhljHk0nCMDS1BiGxNPsdUW4tXPOwqBmocaIMJOzf0omEEaU6asoCVa7rY
 io81ShiXllwjFWBxu74IdkdBRx3LX/QOP1xLhAYoMddGLCpcAFWLXgo65Or4Xq/fKlxGEHuLYFU
 MYPzPweAyPvtOGwJSt5eKtUuU019v+0+sYvytnfJrrnTKs0+rsD2zYjfR6o9W8LFcokqWyRe9nF
 LUf09l/1QZc0M6zVJhQ==
X-Proofpoint-GUID: 1iWrBQ8akXiYfJ5X4Zjdle4It7Vhet0J
X-Authority-Analysis: v=2.4 cv=ePqGH3p1 c=1 sm=1 tr=0 ts=6b2df2fe cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=iY5KbFySskYotYI1M6cA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: 1iWrBQ8akXiYfJ5X4Zjdle4It7Vhet0J
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250018

Currently, ath12k_mac_op_change_vif_links() derives the links to add and
remove from the old_links/new_links arguments: it creates a link vif
(arvif) for each link in ~old_links & new_links and frees the arvif of
each link in old_links & ~new_links.

However, mac80211 invokes drv_change_vif_links() both when the valid
links change and when the active links change. In both cases
old_links/new_links are only the active links, and for an active-link
change vif->valid_links is not modified. A link that is deactivated is
therefore reported as removed, although it is still a valid link of the
MLD.

To fix this, derive the arvif lifetime from vif->valid_links, which
mac80211 updates before calling the driver and which an active-link
change leaves untouched. Create an arvif for each link in
valid_links & ~links_map and remove those in links_map & ~valid_links.
A link that is only deactivated keeps its arvif. For a station, a link
removed from valid_links keeps its arvif as well: ML reconfiguration
deactivates the link first, so the removal is not reported to the
driver, and the firmware does not support deleting the vdev of a single
link while the ML association is up. On disconnect (valid_links == 0)
every remaining arvif is removed.

A removed link has no bss_conf anymore, so skip links that are not in
vif->valid_links in the change_chanctx iterators.

Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00277-QCACOLSWPL_V1_TO_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Fixes: 315d80be304a ("wifi: ath12k: allocate new links in change_vif_links()")
Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 35 ++++++++++++++++++++-------
 1 file changed, 26 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 3facff2b88c8..b018a2c8da36 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4498,9 +4498,8 @@ ath12k_mac_op_change_vif_links(struct ieee80211_hw *hw,
 			       struct ieee80211_bss_conf *ol[IEEE80211_MLD_MAX_NUM_LINKS])
 {
 	struct ath12k_vif *ahvif = ath12k_vif_to_ahvif(vif);
-	unsigned long to_remove = old_links & ~new_links;
-	unsigned long to_add = ~old_links & new_links;
 	struct ath12k_hw *ah = ath12k_hw_to_ah(hw);
+	unsigned long to_remove, to_add;
 	struct ath12k_link_vif *arvif;
 	u8 link_id;
 
@@ -4510,14 +4509,20 @@ ath12k_mac_op_change_vif_links(struct ieee80211_hw *hw,
 			   "mac vif link changed for MLD %pM old_links 0x%x new_links 0x%x\n",
 			   vif->addr, old_links, new_links);
 
-	for_each_set_bit(link_id, &to_add, IEEE80211_MLD_MAX_NUM_LINKS) {
-		arvif = wiphy_dereference(hw->wiphy, ahvif->link[link_id]);
-		/* mac80211 wants to add link but driver already has the
-		 * link. This should not happen ideally.
-		 */
-		if (WARN_ON(arvif))
-			return -EINVAL;
+	/*
+	 * old_links/new_links only describe the active links, so link vifs
+	 * follow vif->valid_links. A link that leaves valid_links while it is
+	 * inactive (ML reconfiguration deactivates it first) is not reported
+	 * through this callback, and firmware can't delete the vdev/peer of a
+	 * single link of an ML association. So an associated STA MLD keeps
+	 * all link vifs until valid_links becomes 0.
+	 */
+	to_add = vif->valid_links & ~ahvif->links_map;
+	to_remove = ahvif->links_map & ~vif->valid_links;
+	if (vif->type == NL80211_IFTYPE_STATION && vif->valid_links)
+		to_remove = 0;
 
+	for_each_set_bit(link_id, &to_add, IEEE80211_MLD_MAX_NUM_LINKS) {
 		arvif = ath12k_mac_assign_link_vif(ah, vif, link_id);
 		if (WARN_ON(!arvif))
 			return -EINVAL;
@@ -11766,6 +11771,12 @@ ath12k_mac_change_chanctx_cnt_iter(void *data, u8 *mac,
 	lockdep_assert_wiphy(ahvif->ah->hw->wiphy);
 
 	links_map = ahvif->links_map;
+	/*
+	 * skip links removed by the AP but kept until disconnect
+	 */
+	if (ieee80211_vif_is_mld(vif))
+		links_map &= vif->valid_links;
+
 	for_each_set_bit(link_id, &links_map, IEEE80211_MLD_MAX_NUM_LINKS) {
 		arvif = wiphy_dereference(ahvif->ah->hw->wiphy, ahvif->link[link_id]);
 		if (WARN_ON(!arvif))
@@ -11801,6 +11812,12 @@ ath12k_mac_change_chanctx_fill_iter(void *data, u8 *mac,
 	lockdep_assert_wiphy(ahvif->ah->hw->wiphy);
 
 	links_map = ahvif->links_map;
+	/*
+	 * skip links removed by the AP but kept until disconnect
+	 */
+	if (ieee80211_vif_is_mld(vif))
+		links_map &= vif->valid_links;
+
 	for_each_set_bit(link_id, &links_map, IEEE80211_MLD_MAX_NUM_LINKS) {
 		arvif = wiphy_dereference(ahvif->ah->hw->wiphy, ahvif->link[link_id]);
 		if (WARN_ON(!arvif))
-- 
2.34.1

