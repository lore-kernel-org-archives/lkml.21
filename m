Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398860;
	b=nEwWQ5ULQai/cjxPBooB8jXMYgd10FQASLPTJLdyKg5kN77iYem0n5ot3tOHwWYgCrNZ
	 AROP4vznrzj6Mpb0bqZKVNz3aUTBT2uwxXmdvX81Xyh6jxwx+Hw88Mmb98vU1NNayFq6F
	 mqZNmfqSyVB25I6eRbFV4QKSyeomCO3OSeITyVudlRzR/9xBADWGs16iqzBg51oWzeSMK
	 MaXtF8wDj6SvQKZ8C32AU9lGvTAJqyAeTMQ/2JogMKhY1v1TckFbGZJYzSlVh2kwadxTF
	 3x205cTmI96qzQqgwbFHHcTvu33haI/45Ruly/PBtJsivYJYTzBNdHMParVdkvohdpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398860;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=icIlQdfMbXgsAg67/2dTmp4aB559jHh7yDfj2T/+42Y=;
	b=1f3n994o45wu+o+V3OyNA2vZtIDDE4BFC6h46PTVBOcoUwrXBMiQNdraxaMUNbklT0Zw
	 dTBfsy0WvAPRgcUT5D3swFpNmA2LiV7ycmqE9DPnZ48Ej5Z/OftPfz+rtQyL6S1bDo1Y1
	 kZTI5gBwu+8MZvp+b1rzMr+w1/Vhn0q59htMKG5QRup1cq+RLzQM9yRttlMSCZHn0wg5Z
	 +CWDi7q/qFgFy2TbdSHI2s6q0rKnZj2uweHMuduGPaw5xAA5FgiG8y4wvdypUqDzdvvVC
	 jnO1CxeHjccjOaNyyDn8nlWVB7CcjgzVYj1ZCxushIjk16hj3IXHaPsYfr9TbMSHX7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jTd9eZr2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=heRzHhwm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8705B606A68C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8705B606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jTd9eZr2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=heRzHhwm
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bK6D088305
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=icIlQdfMbXg
	sAg67/2dTmp4aB559jHh7yDfj2T/+42Y=; b=jTd9eZr22RH0ylVdBvJmlgBDKoI
	EfTPYJuhcH5T0r9M2h4yoLkZYnG11VLVR0h5oUD8VLXsJwCLzPQnz+tIH9wKKXGY
	PDhDTwVkuC0UFzciZEhpLkJwC2/79TBPRPzao87hOKaoV8v9y27ILtMojhkQK/F5
	6R4867tokjq8sSlZ2CO6MiuowXNrX+vqOZRZj7/+bihsp1KOfFOgkAMyCyO8Wv9B
	EvGKv1wPD8YK2OkC7u/oiUtadHjKg2tTrWeg2M/1LDTLvz8iAqUUyKSQTGqS4pho
	rVQWd6G25wG/0h1sieZtldBzIrPPNwyvUf1OVy9ClqYsWmtDDO4XUZmC7mw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvhxgc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:38 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce3ca4adf02so689118a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:27:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398857; x=1798003657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=icIlQdfMbXgsAg67/2dTmp4aB559jHh7yDfj2T/+42Y=;
        b=heRzHhwm6rYl7A51Xqpp1wyXWjAF9RcGaOdoFJlhIa1cnoBxt6w2a6lHeiXp4ZDHFn
         GBawDv1Y5uu8Fl4/agNZt9jzdDr/4RsjEKQAdtIwMzECRCCY0JBtM5RS3TMZJWAKAIuB
         sn3InilosNG9W+LMkNZi9RzKAm+pUIK/Rynw0s0FBcmY8ietHJodKBV9NbcuJrJbBZJ0
         bb7BcUyZXJIpexRU2d2MbxNh02TOxKiE5JBXTxPA0viWiscxpW5YVohHQbzUxlVYiQCb
         oJnhYQ5AQj+qMhCP1tg0Ro31/uweicbJ/nkYnO8YfuhxIpoLc9EGQs9tZdarzcsDE3XM
         EAoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398857; x=1798003657;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=icIlQdfMbXgsAg67/2dTmp4aB559jHh7yDfj2T/+42Y=;
        b=DuAAXNkHq057+cutEuia4Fx0I5ZHegYx9XpqFvouTLJw6Wq90iONXjkfjVOrF5VY7U
         xSp9nv7uWnLQ1fHUdhlkql4XjLw7qbp1wLSo4AX0N0myFE5s9CETfmM+jKuBiEDWCkpa
         XHw+gLj02XGXYByZndOrnG0hwnlUdSGS9SW8mf7v34H0rmhwiTPiVKcl/XvkWIsOK4rx
         pWfdUqxkL0Hw4RjFb/vXgd4pQIGnse269Na1+ccnzIni1Nw6G3CKzbjZn2qHcWvY2Zuh
         VOEZnv7VrAcN1aTCQtK7HgOENg/1/fz9oLdf5Jrd2Vmn3/tV2DB/DfWrlVQ+qn/HeOu+
         a6/Q==
X-Forwarded-Encrypted: i=1; AL+hErF/e4s1MQyHvYzcCpmPOtlhtfrgqCGEULUURa0fw1Rhy+/A2i0hovmt7YIXcYnkW16hHEOzCjkQ61zeWuI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7KmuXl5AA2Ey9LaZBbML/pyyhzuGujktIhT7MPKvrNq7hlRUg
	oZY56Hx3EOA5elXp4dRLcspsX5sA27KDi82sxwgo9yxQVVnQytC4dStteQsFYrNruqhTdjQu1Sk
	59TjHpFzmuPf3peDuXxNhmu9yacMljSjFdsUknlkz10AqB7ygJtjdidg9SnTUpKpc2q4=
X-Gm-Gg: AZFdTZfHWjXpH3OCgSyJf+XxOhk/Ls1WswcdxQvt/atEqTAh+diwXQ90pFLtsM7gy87
	p4onRyC9bi2juafpnK6GdvAMEGc43bEZWC48yRka6t7qIFhxL1emJJjElfMhWIHBmpETpiTdKRN
	zaKA1WZfpzIy/KoUq3HdCdOdlEjtIKl0Yg7MhLaFJdmHxG9pPMplS0Bnp5A8yI2qOxeq240AKgW
	widHXlhjGOL7beukR9/rljWuchMiCd3JTADxT2ZUknvIaxUa5VOZaRPNhcpurX5o5W0ADKqqSN+
	hY10JF2Mp5/kEpL1r73DcDMxTvdRKh/nXEcUJfu/wdfnlWy7enBHaur3SR+UusO2bXyscBO1qH7
	hTuLo0u0C9ey6KaoUZN5y8UQBnjb5FBWAOBF/PwZzL9bEu7U7P6wORfpEHCQQcfNvanQLpdjVAl
	4ToOI/qu3gsnBrXLPxSJuE6n08txFHlOWyxLmUZANr+uZYdYU=
X-Received: by 2002:a05:6a21:329f:b0:424:6c15:5418 with SMTP id adf61e73a8af0-428301f58bcmr1484956637.24.1797398857244;
        Tue, 15 Dec 2026 21:27:37 -0800 (PST)
X-Received: by 2002:a05:6a21:329f:b0:424:6c15:5418 with SMTP id adf61e73a8af0-428301f58bcmr1484934637.24.1797398856638;
        Tue, 15 Dec 2026 21:27:36 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm1212708a12.9.2026.12.15.21.27.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:27:36 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 6/7] wifi: ath11k: reject a second DFS AP on a different chandef
Date: Wed, 16 Dec 2026 13:27:17 +0800
Message-Id: <20261216052718.796129-7-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
References: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX1nxVmuV+mulw
 Q6FXdQHa9F0MYYvj4LUNk8bg7EdmnenYLQMNzjwZWJ7/aFaNRNOUrCtkEonE6IPynLGhP4GACW9
 2D3uyMGy2uXlk5SGodaO8IoOf4uk62Y=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b22214a cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=Ex0ZyWzSmbX-Rv-65fUA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: 38vzQzfO5U5SPDIFTK7jdDt396AVT1ki
X-Proofpoint-GUID: 38vzQzfO5U5SPDIFTK7jdDt396AVT1ki
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfXxgKAfI+4u9V0
 Iy5fbgC9OCuiZUT7X0b7nVwLy29SjUCCYfxBx6zLIOAJoEOM0s1QFyQw9AeHZYOpqedtoLr3pe2
 U/zU2BNuUx/MVdDfaQnBPlufPuCVXN2eWD2dkGRasOXpMs5H972dX2ueY0cxyEz0OeXd4VTiNt4
 q/LH5VmtEWz3GSAsYI20OuAkBG2Uc4cHOOcuFXv9MMvq8PhNBc3WEJuC2HwCTXfAwMhZB3PyCum
 Qr/hny5W5wEdjCDpomJxu75A6hh3l2dVvYUSMlJX1PeMSqL9j9B/6rN7zEgqnwgaUpZvo9TRGC7
 1L9sDWyyQRUI5NRbt7GuRhCs0R9qqINo0Y7cAt1rbi5dO/ie6bfYkmP6PwVji6IaXGoh+QYFr+5
 mdD+mS4xyaK87h6Q+SrgZR3Zjw4lfO57EnOTr+DlI4X83ed8Ch0OOSwjiogW7x1r1f0IXqNBqtG
 L8f5Ebe+qMO0s2/TnkQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160021

Allowing APs on different channels also makes it possible to request two
different DFS channels on one radio. The hardware has a single radar
detector, so it cannot monitor both DFS channels concurrently.
Channel switches can create the same conflict, either in the requested
configuration or temporarily while the APs move to their new channels.

Allow DFS APs to share an operating channel context, but reject requests
that need radar detection on distinct DFS chandefs. Check the complete
proposed configuration, including APs that are not changing channels,
before disrupting running interfaces.

When changing DFS channels or bandwidth, release any conflicting old
DFS operating channel before enabling the new one. Keep ordinary
single-DFS-AP and AP+STA updates on their normal restart path.

If an update cannot be completed, report the failure rather than a
successful channel switch. Keep the driver's view of active interfaces
consistent with the firmware operations that actually succeeded.

Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/mac.c | 205 ++++++++++++++++++++++++--
 1 file changed, 189 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 2546112c7961..293f89e48e2a 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6761,6 +6761,92 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 	return ret;
 }
 
+static bool ath11k_mac_is_dfs_chandef(struct ath11k *ar,
+				      const struct cfg80211_chan_def *chandef)
+{
+	if (!chandef || !chandef->chan || !cfg80211_chandef_valid(chandef))
+		return false;
+
+	return cfg80211_chandef_dfs_required(ar->hw->wiphy, chandef,
+					     NL80211_IFTYPE_AP) > 0;
+}
+
+static int ath11k_mac_validate_dfs_ap_concurrency(struct ath11k_vif *new_arvif,
+						  struct ieee80211_chanctx_conf *ctx)
+{
+	struct ath11k *ar = new_arvif->ar;
+	struct ath11k_vif *arvif;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	if (new_arvif->vdev_type != WMI_VDEV_TYPE_AP ||
+	    !ath11k_mac_is_dfs_chandef(ar, &ctx->def))
+		return 0;
+
+	list_for_each_entry(arvif, &ar->arvifs, list) {
+		const struct cfg80211_chan_def *running_chandef;
+
+		if (arvif == new_arvif || !arvif->is_started ||
+		    arvif->vdev_type != WMI_VDEV_TYPE_AP)
+			continue;
+
+		running_chandef = &arvif->ap_chandef;
+
+		if (!ath11k_mac_is_dfs_chandef(ar, running_chandef))
+			continue;
+
+		if (cfg80211_chandef_identical(running_chandef, &ctx->def))
+			continue;
+
+		ath11k_dbg(ar->ab, ATH11K_DBG_MAC,
+			   "rejecting DFS AP vdev %d on a different chandef from vdev %d\n",
+			   new_arvif->vdev_id, arvif->vdev_id);
+		return -EOPNOTSUPP;
+	}
+
+	return 0;
+}
+
+static int
+ath11k_mac_validate_dfs_ap_batch(struct ath11k *ar,
+				 struct ieee80211_vif_chanctx_switch *vifs,
+				 int n_vifs)
+{
+	const struct cfg80211_chan_def *dfs_chandef = NULL;
+	const struct cfg80211_chan_def *chandef;
+	struct ath11k_vif *arvif;
+	int index;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	list_for_each_entry(arvif, &ar->arvifs, list) {
+		if (!arvif->is_started || arvif->vdev_type != WMI_VDEV_TYPE_AP)
+			continue;
+
+		chandef = &arvif->ap_chandef;
+		for (index = 0; index < n_vifs; index++) {
+			if (vifs[index].vif == arvif->vif) {
+				chandef = &vifs[index].new_ctx->def;
+				break;
+			}
+		}
+
+		if (!ath11k_mac_is_dfs_chandef(ar, chandef))
+			continue;
+
+		if (dfs_chandef &&
+		    !cfg80211_chandef_identical(dfs_chandef, chandef)) {
+			ath11k_dbg(ar->ab, ATH11K_DBG_MAC,
+				   "rejecting channel update with different DFS chandefs\n");
+			return -EOPNOTSUPP;
+		}
+
+		dfs_chandef = chandef;
+	}
+
+	return 0;
+}
+
 static void ath11k_mac_recalc_cac_state(struct ath11k *ar)
 {
 	const struct cfg80211_chan_def *cac_chandef;
@@ -7611,6 +7697,10 @@ ath11k_mac_vdev_start_restart(struct ath11k_vif *arvif,
 
 	lockdep_assert_held(&ar->conf_mutex);
 
+	ret = ath11k_mac_validate_dfs_ap_concurrency(arvif, ctx);
+	if (ret)
+		return ret;
+
 	reinit_completion(&ar->vdev_setup_done);
 
 	arg.vdev_id = arvif->vdev_id;
@@ -7820,19 +7910,88 @@ ath11k_mac_change_chanctx_fill_iter(void *data, u8 *mac,
 	arg->next_vif++;
 }
 
-static void
+static int
+ath11k_mac_prepare_dfs_chan_switch(struct ath11k *ar,
+				   struct ieee80211_vif_chanctx_switch *vifs,
+				   int n_vifs, u64 *stopped_vdevs, u64 *up_vdevs)
+{
+	const struct cfg80211_chan_def *dfs_chandef = NULL;
+	struct ath11k_vif *dfs_arvif = NULL;
+	struct ath11k_vif *arvif;
+	bool shared_dfs = false;
+	int ret;
+	int i;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	for (i = 0; i < n_vifs; i++) {
+		arvif = ath11k_vif_to_arvif(vifs[i].vif);
+		if (!arvif->is_started ||
+		    arvif->vdev_type != WMI_VDEV_TYPE_AP ||
+		    !ath11k_mac_is_dfs_chandef(ar, &vifs[i].new_ctx->def))
+			continue;
+
+		if (dfs_arvif)
+			shared_dfs = true;
+		else
+			dfs_arvif = arvif;
+		dfs_chandef = &vifs[i].new_ctx->def;
+	}
+
+	if (!dfs_chandef)
+		return 0;
+
+	for (i = 0; i < n_vifs; i++) {
+		arvif = ath11k_vif_to_arvif(vifs[i].vif);
+		if (!arvif->is_started ||
+		    arvif->vdev_type != WMI_VDEV_TYPE_AP ||
+		    !ath11k_mac_is_dfs_chandef(ar, &arvif->ap_chandef) ||
+		    cfg80211_chandef_identical(&arvif->ap_chandef,
+					       dfs_chandef) ||
+		    (arvif == dfs_arvif && !shared_dfs))
+			continue;
+
+		ret = ath11k_mac_vdev_stop(arvif);
+		if (ret) {
+			ath11k_warn(ar->ab, "failed to stop DFS vdev %d: %d\n",
+				    arvif->vdev_id, ret);
+			return ret;
+		}
+
+		*stopped_vdevs |= BIT_ULL(arvif->vdev_id);
+		if (arvif->is_up)
+			*up_vdevs |= BIT_ULL(arvif->vdev_id);
+		arvif->is_started = false;
+		arvif->is_up = false;
+	}
+
+	return 0;
+}
+
+static int
 ath11k_mac_update_vif_chan(struct ath11k *ar,
 			   struct ieee80211_vif_chanctx_switch *vifs,
 			   int n_vifs)
 {
 	struct ath11k_base *ab = ar->ab;
 	struct ath11k_vif *arvif, *tx_arvif;
+	u64 stopped_vdevs = 0;
+	u64 up_vdevs = 0;
 	int ret;
 	int i;
 	bool monitor_vif = false;
 
 	lockdep_assert_held(&ar->conf_mutex);
 
+	ret = ath11k_mac_validate_dfs_ap_batch(ar, vifs, n_vifs);
+	if (ret)
+		return ret;
+
+	ret = ath11k_mac_prepare_dfs_chan_switch(ar, vifs, n_vifs,
+						 &stopped_vdevs, &up_vdevs);
+	if (ret)
+		return ret;
+
 	/* Associated channel resources of all relevant vdevs
 	 * should be available for the channel switch now.
 	 */
@@ -7842,7 +8001,8 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
 	for (i = 0; i < n_vifs; i++) {
 		arvif = ath11k_vif_to_arvif(vifs[i].vif);
 
-		if (WARN_ON(!arvif->is_started))
+		if (WARN_ON(!arvif->is_started &&
+			    !(stopped_vdevs & BIT_ULL(arvif->vdev_id))))
 			continue;
 
 		/* change_chanctx can be called even before vdev_up from
@@ -7857,28 +8017,37 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
 			if (ret) {
 				ath11k_warn(ab, "failed to restart vdev %d: %d\n",
 					    arvif->vdev_id, ret);
-				continue;
+				return ret;
 			}
 		} else {
-			ret = ath11k_mac_vdev_stop(arvif);
-			if (ret) {
-				ath11k_warn(ab, "failed to stop vdev %d: %d\n",
-					    arvif->vdev_id, ret);
-				continue;
+			if (arvif->is_started) {
+				ret = ath11k_mac_vdev_stop(arvif);
+				if (ret) {
+					ath11k_warn(ab, "failed to stop vdev %d: %d\n",
+						    arvif->vdev_id, ret);
+					return ret;
+				}
+				arvif->is_started = false;
 			}
 
 			ret = ath11k_mac_vdev_start(arvif, vifs[i].new_ctx);
-			if (ret)
+			if (ret) {
 				ath11k_warn(ab, "failed to start vdev %d: %d\n",
 					    arvif->vdev_id, ret);
+				return ret;
+			}
 
-			continue;
+			arvif->is_started = true;
+			if (!(up_vdevs & BIT_ULL(arvif->vdev_id)))
+				continue;
 		}
 
 		ret = ath11k_mac_setup_bcn_tmpl(arvif);
-		if (ret)
+		if (ret) {
 			ath11k_warn(ab, "failed to update bcn tmpl during csa: %d\n",
 				    ret);
+			return ret;
+		}
 
 		tx_arvif = ath11k_mac_get_tx_arvif(arvif);
 		ret = ath11k_wmi_vdev_up(arvif->ar, arvif->vdev_id, arvif->aid,
@@ -7889,8 +8058,9 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
 		if (ret) {
 			ath11k_warn(ab, "failed to bring vdev up %d: %d\n",
 				    arvif->vdev_id, ret);
-			continue;
+			return ret;
 		}
+		arvif->is_up = true;
 	}
 
 	/* Restart the internal monitor vdev on new channel */
@@ -7900,16 +8070,18 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
 		if (ret) {
 			ath11k_warn(ar->ab, "failed to stop monitor during vif channel update: %d",
 				    ret);
-			return;
+			return ret;
 		}
 
 		ret = ath11k_mac_monitor_start(ar);
 		if (ret) {
 			ath11k_warn(ar->ab, "failed to start monitor during vif channel update: %d",
 				    ret);
-			return;
+			return ret;
 		}
 	}
+
+	return 0;
 }
 
 static void
@@ -8599,17 +8771,18 @@ ath11k_mac_op_switch_vif_chanctx(struct ieee80211_hw *hw,
 				 enum ieee80211_chanctx_switch_mode mode)
 {
 	struct ath11k *ar = hw->priv;
+	int ret;
 
 	mutex_lock(&ar->conf_mutex);
 
 	ath11k_dbg(ar->ab, ATH11K_DBG_MAC,
 		   "chanctx switch n_vifs %d mode %d\n",
 		   n_vifs, mode);
-	ath11k_mac_update_vif_chan(ar, vifs, n_vifs);
+	ret = ath11k_mac_update_vif_chan(ar, vifs, n_vifs);
 
 	mutex_unlock(&ar->conf_mutex);
 
-	return 0;
+	return ret;
 }
 
 static int
-- 
2.25.1

