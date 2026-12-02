Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191772;
	b=P1/WeT6fDH/VkcS2HTaBm3IcgCCAyszHi2uvfkUiBuStpYMt/SA4VlX7l5taunHBOvbG
	 voiLL0G604TiCt7B4frlehsgHQaYWrM5i+zuhZAB7LGBJTDWuqkWmiXF8AyJ4UBB/vCdi
	 xUEcAOze2pMnKXoivI3+fZt2FGaU6Fq6lO/ny4hp9KZnLOw6RSGIWsq2p1F0PSSU3KxgG
	 wk+a4+0Qr8wZDBJ8/vh3wDIPxOOjvsn2uxJcHI7sz/YGipenzYOo62wkYOo2K7edPYeIH
	 nn8CCiZDCnWGzuMvxRy/A/NmB7eRVA8Xg56ZRiSP3/nHuzZbyxNfVuH0Tdnf7MnXWbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191772;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8o2f2LO+Q08jEkK4I/fmR7JS28lSGNqyEJRrkNOJaFM=;
	b=tQcDa5yEbQtzqEVBhfTLaYhPDCbShAFo7yfvN1/Gpro6pxg3D/ihk4PfEVQ8wZPcNeTJ
	 3+f+NJvX/E+4FQTLapXDpN8G9gge4PzfqgSxo/BY0cX8VzvgtXJo0qDpMCot46QwXYNCY
	 DdIPegzOLj/IjI04AMBObEpdnERSiOOXttir8XdOhd7FQChE1baKQvQPDcJIoEaZQbW+o
	 FKxGRPSty2blfIMR/M7mPDhHr20b4FwEj3a7TMem7PPu0xfwnHIiBMyjC7j1+Oh2kqftc
	 VPCjZG3IEK+7PKbVo9Wt2LZsBcYYYJwTXeYVDKHzWi49K+tn/9ypqlBx87DbnOC4mIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XIccORUb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=elAnBJGE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A90CF606A680
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A90CF606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XIccORUb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=elAnBJGE
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22u8eF3933032
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 06:09:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8o2f2LO+Q08jEkK4I/fmR7JS28lSGNqyEJRrkNOJaFM=; b=XIccORUbEOgisAaP
	0WK3qYwIlHBL9chLjjOvXTb1lzHlamcrHG0zFOtwZRkTpqbAMQPlyc33zJtIl20T
	wZ5Tfk5cOcyaWgEapQ5OUlk7Tv4BACFBYEW4SbmJbBK63fOl7vf0/dYle4dZ4pGJ
	+P2QlQs04Oap9SObxDCPY8ccYIR7FQVKXadgqJIYlHkcarwJNAyQVK2NGrG58xO9
	jnHhZfb1MrT5t8fWBxbMEuGTqqJOa9TQEn/HtUZOvMTyLIG4MKR/17Q3Iezo9Ql2
	rhuI7vQ1F/V80qd+R2ChwjI9uSU9d+RZ502GTE/iQCCzU+a/vfn7gDfJ9mR63OpQ
	oisR/A==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax2dhj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:09:31 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386ad819860so9554648eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191770; x=1796796570; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8o2f2LO+Q08jEkK4I/fmR7JS28lSGNqyEJRrkNOJaFM=;
        b=elAnBJGEnHeHWS4Hz10kOoQJGtLGQus+Vcl+ZDpce/mDbzO3wvCxNtI2iCv2DsMThg
         o5LVMvfrNNETM2tAtXVTFNvKScCkqzRdrckKOeZn6xxaHA8kywIxRaYShMDbViUoWOVX
         KuB5RHi5Zo1ib5qmRdZLORZWdiuARhUZVqqIbMIZWGMHH4F6D0Djvy2ceEkM1ZC8XKZ+
         xQAzNvz9yw5ctDKzpEafrtw8Z83+TFYY5Y7q70UfPSxu+C2+eqZykDBO073ukBNpYVmC
         8wLAMSZJ0TZNYE2TWFv1iWokNAQeBicFfihT8gYRMqSuTtFbSdoDCguIMlWe6aYyQMxI
         cxrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191770; x=1796796570;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8o2f2LO+Q08jEkK4I/fmR7JS28lSGNqyEJRrkNOJaFM=;
        b=SBC+Ku+m8coBHrEzMEvgsszHUXI95nfoRl4VyjR/Fxx1X0/tIMZ6M6AEzZNVULMA5N
         tSp/CVFeTc5Wt9oxKrxVi4fIj48P9Zfe9zrwG/fxtxOynT8yEDOAUPZNwzhVaVZxubnd
         JL+03/jUy8i8MdAUiYKyNLdULtc/w7bqyqonxJgb4ubtGNw67tfsulIXp51EULJYK9cp
         Q8KsZ8j60Q7Aqvon+321h36b5K5FXXfuszxzFPBraC50FWxvMy23+PCz5/FM89/mGT9A
         JNgAxrUBPuPIvUvVSDyrD/tSdlhjQmLcKK39/wUC/Y+rN1x7KwqfLW5HVPFXjbQJg4PP
         BSpw==
X-Forwarded-Encrypted: i=1; AL+hErEOcd24JJulpWzzHxQ6MR1Qm6r9TtXvNAV8BUue9fqSFLmCkFLMIdzdDY98eaGoHLzY7K/ExyPS/VjsVYA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Jzs/Yk7CTv+sE0jJZtpZmKIDOqQbG8Obrn/sspEpAW43b/8Ln
	2WumF+k/839t+Suua9f7pzVf0BYbNEa9+XgzqISXExUsVwGPyMuh/FiKYXLWFQT7TZiVJd9qa7h
	Sr+z7A4YF7uErQOUz1ytYnossUp7mvm4JVjfxj9hwkgMmQEb8r0rWXXJTIq7wi1HON/8=
X-Gm-Gg: AZFdTZf9abZ2cO9rTQWzgRw7E2FoMI/G7bTE8mFjJjlCGGMbvXZ05GGuZSNLdZHSvRh
	4yfWGfVi8rub2xwfFsXjLAlaIZknwHW8OpXRGCNDCdIo/W9OzMlveGs47Fcu0sDJ/LsiMl23TRl
	ZlXVFJr+xUdqvBt80WWUUxybe2C/K3xFs8tHMtLiStS/GzFUchSWMEXbcNRoM5yoUC6SOjU96A+
	zA8IJBVSrN6x3BkGuF/vVSbIKXYCAn55rcjf5K19y/DpRiv2k6eyMd9s5KkGphDeCK5plNmIQG2
	PCotWZTjN3Wg20N39OsGMDH93ZJay8lUnSREJ5uD4NEFNcWNJ21OSIJhrpXvUOhCKhw42RSvQjh
	aspxYObBBnxwRrGWndbVlMwepHg8lE2S43IgSKNxHxFEKXZHMyjA/uXmEjlZzXiJJm66VINLcmY
	tjSKNZEzgRupOhHiZV2I+A35Rt
X-Received: by 2002:a05:7300:c01a:10b0:387:3032:8cfe with SMTP id 5a478bee46e88-387303296c5mr1738974eec.25.1796191770215;
        Tue, 01 Dec 2026 22:09:30 -0800 (PST)
X-Received: by 2002:a05:7300:c01a:10b0:387:3032:8cfe with SMTP id 5a478bee46e88-387303296c5mr1738946eec.25.1796191769640;
        Tue, 01 Dec 2026 22:09:29 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:28 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:14 -0800
Subject: [PATCH ath-next v5 05/12] wifi: ath10k: also wake remaining
 blocked waiters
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
Message-Id: <20261201-recovery-v4-v5-5-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=3900;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=zcY7Z+UmXlidNbnpORgEts8p+rHqYVuMUK/Zd2gZ89s=;
 b=uzAoY3j/Sa+yZPWll/e+dp6s31CNoDVJ+4OtIcpjg/gVQJxGbPoH4U6zYlF/3QgnEHTMDiHwG
 F8JGCDCdjRHC5LrPngHSFuWUjqTDvSM3ysI+Vd2UV38yr5ch5y37xcy
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX9iRkD5F6PsqH
 XfeG+jFcIlWbMlBKjV2JtLsZwZuqmkborz7GkRm2cq0K1waPFW1xIYiDTZU1MAA4ZIH5Iw4GOTy
 i7fMFxgBShThJJhVGgtyyYLU+l43CCA=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0fb61b cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=IOUMnZVgalWeg46eWFIA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: 0BJhb2maevjxBNlnd-GXRTKMiRwUQ7oK
X-Proofpoint-ORIG-GUID: 0BJhb2maevjxBNlnd-GXRTKMiRwUQ7oK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX+AxwMwsaNgoo
 SqDux7gdiOT8jQVo/spo8ipD2mdmvR87To/R+jD4jWegOIUHdQ7650tvE9sfZzjHNAIQfEP6h8F
 sMAd2b0wviXEXqRerxhnTRxSMiIdjVR/UZBNgQtNM53UIcy7mePYvG+K/a3VrWuolR4PLSAmT+N
 WSOCLCXSUMx94l0YlSQIvrG5VjNmppUNcq1MHevcedKkAJytb26L+PuSo6X1dRf5zEA0DFifz9w
 5mWxS65RIAsnsM1FPYhCsLepgclJs2wbKQ+6ZSJ3U0UywUfxiHtH2xAyZigVyfKlWTbyH52ndHa
 Fmwcd269o8DhQQJziP4W2DD7HWUHCdR2CbBfUbz44V6xKJDrpnJ8OOVk2U8qmspqXwE//qRYfak
 ExxMqN9AEo+UPx11zJGrlc6EyqDUeXHARFk1EJFwoEl/+uPSKy3PVR8BR4iCDUfGIG5ANsKUHSC
 V/PV2UYSy7ROTucok9Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

ath10k_core_wake_all_waiters() still misses several completions,
leaving their callers blocked after the driver has given up on the
device.

In particular, callers waiting on peer_delete_done, target_suspend,
wow.wakeup_completed, peer_stats_info_complete or wmi.radar_confirm
continue sleeping until their individual timeouts expire even though
no further progress is possible. The WoW and suspend waits are on the
suspend and resume paths, where these delays consume watchdog budget.

Add the missing completions to ath10k_core_wake_all_waiters() so the
callers are released immediately.

peer_delete_done is not otherwise reinitialized before every wait.
A completion left signaled by recovery would therefore make a later
peer-delete wait return immediately. Reinitialize it before sending
each peer-delete command. Introduce ath10k_peer_delete_start() that
bundles reinit_completion() with ath10k_wmi_peer_delete() and use it
from all three call sites, so the reinit-before-send pattern is
applied in one place.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/core.c |  5 +++++
 drivers/net/wireless/ath/ath10k/mac.c  | 14 ++++++++++----
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireless/ath/ath10k/core.c
index e907ca1aed3e..f47727d461e3 100644
--- a/drivers/net/wireless/ath/ath10k/core.c
+++ b/drivers/net/wireless/ath/ath10k/core.c
@@ -2542,7 +2542,12 @@ static void ath10k_core_wake_all_waiters(struct ath10k *ar)
 	complete(&ar->install_key_done);
 	complete(&ar->vdev_setup_done);
 	complete(&ar->vdev_delete_done);
+	complete(&ar->peer_delete_done);
+	complete(&ar->target_suspend);
+	complete(&ar->wow.wakeup_completed);
+	complete(&ar->peer_stats_info_complete);
 	complete(&ar->thermal.wmi_sync);
+	complete(&ar->wmi.radar_confirm);
 	complete(&ar->bss_survey_done);
 	wake_up(&ar->htt.empty_tx_wq);
 	wake_up(&ar->wmi.tx_credits_wq);
diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless/ath/ath10k/mac.c
index a51eb070d987..576262d0ab6d 100644
--- a/drivers/net/wireless/ath/ath10k/mac.c
+++ b/drivers/net/wireless/ath/ath10k/mac.c
@@ -837,13 +837,19 @@ static int ath10k_mac_set_rts(struct ath10k_vif *arvif, u32 value)
 	return ath10k_wmi_vdev_set_param(ar, arvif->vdev_id, vdev_param, value);
 }
 
+static int ath10k_peer_delete_start(struct ath10k *ar, u32 vdev_id, const u8 *addr)
+{
+	reinit_completion(&ar->peer_delete_done);
+	return ath10k_wmi_peer_delete(ar, vdev_id, addr);
+}
+
 static int ath10k_peer_delete(struct ath10k *ar, u32 vdev_id, const u8 *addr)
 {
 	int ret;
 
 	lockdep_assert_held(&ar->conf_mutex);
 
-	ret = ath10k_wmi_peer_delete(ar, vdev_id, addr);
+	ret = ath10k_peer_delete_start(ar, vdev_id, addr);
 	if (ret)
 		return ret;
 
@@ -5893,7 +5899,7 @@ static int ath10k_add_interface(struct ieee80211_hw *hw,
 err_peer_delete:
 	if (arvif->vdev_type == WMI_VDEV_TYPE_AP ||
 	    arvif->vdev_type == WMI_VDEV_TYPE_IBSS) {
-		ath10k_wmi_peer_delete(ar, arvif->vdev_id, vif->addr);
+		ath10k_peer_delete_start(ar, arvif->vdev_id, vif->addr);
 		ath10k_wait_for_peer_delete_done(ar, arvif->vdev_id,
 						 vif->addr);
 	}
@@ -5955,8 +5961,8 @@ static void ath10k_remove_interface(struct ieee80211_hw *hw,
 
 	if (arvif->vdev_type == WMI_VDEV_TYPE_AP ||
 	    arvif->vdev_type == WMI_VDEV_TYPE_IBSS) {
-		ret = ath10k_wmi_peer_delete(arvif->ar, arvif->vdev_id,
-					     vif->addr);
+		ret = ath10k_peer_delete_start(arvif->ar, arvif->vdev_id,
+					       vif->addr);
 		if (ret)
 			ath10k_warn(ar, "failed to submit AP/IBSS self-peer removal on vdev %i: %d\n",
 				    arvif->vdev_id, ret);

-- 
2.34.1

