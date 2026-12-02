Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191775;
	b=sMmmRLtu3PhZMZkYInFIbeFbp3WdkmqEZ/vjZ89ZpFBfCoXIWZ1vRtvoHb1XziFI6C8x
	 /rjv32CqSEKuzxbTcttysCd/PQLoVBvjWhwFSdC7mTDr0Y67EGGE2OL+cAPkxlG2HtYBR
	 fj8SVpUXZ0WYLECBGHi3PJ8qyxFit0O7L7K+6K9WLOle+iLUB0g+3rA1LelZDXOlNr84H
	 1eMRZOZqkITR0//7XF7s9c2YggO/XwmCJHMdapM+7DEXAlEiWRMhYGjdo+KsZH1OU6zsC
	 h+U3uHyiyhgSskG7RZqEP4FpIoQInnbmQoQOo6fjEZmdDSMlVDlgn/PCCIJ6t0RztSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191775;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6VxbtPPCBtGly8Cga0G0FgU3rFDvpr01D7p88cVxt5w=;
	b=F9m5xkU3qtJRiuvOlBkvW24xDsXXutiaM34cRV1fUuSdH1I5WSXku9rgy62VSPxlBziL
	 L94FNdQ3sYPFYsud/xyoh2Tq/wewAdMpTc3154HGsOwzHWTuy38ICedz2wfQAMECZ4Kap
	 ZRT5IRgu65O8s4UuC7Ed2eDz8gbKef4I4NCkSyO7DofH8dxP3o/jT0QDCMZZBVp6faSow
	 y6O71sorjCiUbbwiHhfxvYEaRjETZlaEyanXq0I5uOu5IE9Ov0CSrvHj1XFbiujXFM76R
	 lXCMDKfL9ImX3ImXTmNJWI21ID0TGP/0voS1emXWxQrpuxadcBZZxKCvfH5TU0FGHIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eOftoGmc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GwmCJ92B;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F814606A69A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F814606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eOftoGmc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GwmCJ92B
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uLJG3302500
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 06:09:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6VxbtPPCBtGly8Cga0G0FgU3rFDvpr01D7p88cVxt5w=; b=eOftoGmcgVT0cBQp
	sxxNmVFG86o7KCntp3bLgFymIDwQNlkulkeDvNqR5qrk3js5CZ9uDiSnjiQKT/Lb
	4d+i6Qo/XvxYgRk2NWURTWA7z0KEII/7go/t4NM9jx49h63wzQ7+Ii/AJNgl+2lg
	wdEnJp5EmUG/DZxqoinl3GodzFr4qxc1lrAd7dgevciZfHi+B1b8FQ7nrdQZVgf3
	wulR6RxTtbgxeixPeB1vbWq1sRNSnZXMqJvNTF19B7ckH5JSgBGhHyzCCPxhdKPS
	s4FkvU6hBIKxSaNd7Nl0EzyyEPEJ2O1pkD7AAnn3LljzlJTY8zk0+U8Gnjgodv8I
	IbbsQw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9hytm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:09:33 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso15021138eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:09:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191772; x=1796796572; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6VxbtPPCBtGly8Cga0G0FgU3rFDvpr01D7p88cVxt5w=;
        b=GwmCJ92B3rvysqCnt7a055qYFji0vylx1iBjRmGmVHTHffOZ4QdQ2inVjw8xeq4e53
         9yLN1ZEIuh1yfcxlgc3iKlhP6kd/Xj8itpATzEoqH+F3+z9yqoPCXHvp/mUwInNl/Jrz
         lTiOUkKyoFFRaQSV2/16/2G6preZktjnDL+J+gB7yytP6pAyhpjVoWa8YWwYjmr+YAxn
         ZCV5msBMGqd9NNhIyy3GdoLD0u9Vamd7hrZm18cTt7GXXxgh75IL2yfuDE46tfzQYmBF
         2Y4kxZy1KIk1RQW/1pfmWK0dEH5oXyft2qcQHtAM87tRzuCA2/0kcC+FJ3yvCh6NJx27
         SmYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191772; x=1796796572;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6VxbtPPCBtGly8Cga0G0FgU3rFDvpr01D7p88cVxt5w=;
        b=pOwldelcM3dtgUTyuwcvghpx0T+g4FzSSi35S5073zdxu6GG64zl2AQSG8vkjgaB0L
         bagSBpLykTfUi+XHNy/KDnyVxUIe1HTn35Za21XZSEM8PcDQxq5wUb6YRZxXzBeLMbM/
         PzlvDVHFrL+EOcyrtqrXKKKHVnUUNBBsRnbBpjuArajRnNUJcHtgCUory3AP8LhT7e8H
         t5M2QiPeEXITfLxG3zdyRG6vaChrDlkMkMGy0OMb1rJlFQRPhLCr+cNT99KXYsje4sck
         gAwYx9jGJ8gbFU6vd8T5Pa0bM6L67rGWDHR9SCH3DVVX0GvEy50O3Xx8W6InJzOEVOzG
         gEsw==
X-Forwarded-Encrypted: i=1; AL+hErFYHuT/lJA4gYKLRA4H/ahwkdN1WNt5ug9ameZ+YZ6h/KeX01XHGaba3FayVCNQTenR43rGG3f6Umawpgs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6UU8xDk25/3t2jKkr19tNghDSyFJbQGoUDgC7QWoaocP4EtTz
	p7NpfqeCHs6YY7FMrQiC/FoH0D26dom8dSno7Z7j2gsAwMuPRFWPFvwyzomjAZ+THKytdcQh1Ft
	ybCcQTZPJk3ctJ8zfxzHe7KCKXSHRu5KpHVcEUe14iuGUNFPNQxYS/7cytThCME694ig=
X-Gm-Gg: AZFdTZfK4E5BTUseZCuomrwui+IQsm3B4zN1Jia40Nx3zfcJ2mdzX7UvZzPb5VfyYwp
	0lzttgifyylDvdki3QI6so6dEpdz25wqReBIINNK6pylUD2EQZv2HQi3/S6y6ilVr0G2XCIHJ/c
	BjwOqEscV+bILdq28V1Ggv2xtMP7eseTm78wZON4ZZlDqtvy0Meqxy63BZwurbqSEafW9VVeRw/
	bx3NEDXyRQsoS/o+ppJaVnlhTQWOaS00zWZum5nwEgcHVLSOQBClYyBbvRbkZKcL2UCqEA1WC4j
	XMvQVJq8TH/2zyt3u2pwFT8FK/p620Vzoi3N9Zg3psRzFdBy+gB1LDA5iiTzmHIMuVUzUddQEoB
	jDO8Ue9BqA076g5Dtmz55qtVI/sSm/LLo9WIiqR8JAkNJ5WET/TY04yyaLkHPYm17sfv1J/R8Zl
	BgvuR3QeDWiaCLD8N9qffrUhJY
X-Received: by 2002:a05:7301:5093:b0:36a:31b2:8643 with SMTP id 5a478bee46e88-386992b3f3bmr34959822eec.38.1796191772357;
        Tue, 01 Dec 2026 22:09:32 -0800 (PST)
X-Received: by 2002:a05:7301:5093:b0:36a:31b2:8643 with SMTP id 5a478bee46e88-386992b3f3bmr34959798eec.38.1796191771797;
        Tue, 01 Dec 2026 22:09:31 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:31 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:16 -0800
Subject: [PATCH ath-next v5 07/12] wifi: ath10k: remove now-unused
 driver_recovery completion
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
Message-Id: <20261201-recovery-v4-v5-7-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=3614;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=iW277X+oKdHGOWxJ/uDADp/Ua/f9kL0SpOHKT9Ryu2A=;
 b=zly35C6azX6D8IXl0ijmWs8FkcQ4yZbf+Cg9VQ2mnW1SDtLiBcPoJG49/7ScHQG8LK1/mhhqs
 DKxZNnrAz50DU8v+VVgUIxkti5+XxwqWGJXtbn9yHm0AUHyXrYh+DHZ
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Proofpoint-GUID: B1ZxGSe-MGDto6C7gChhxKRuPEwg64nD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX1sff4z6O/SEd
 96LyzVZ0z4KLxBqif0CqFN2e/TkEt9sd0SIz2N1e4PEk4K/zrf4QzHx65Zd2GqROTgN4xbGUvKX
 Rj7MWLWg79i5XxbOA99jvtzoKTITmMM=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fb61d cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=HZkGnB099KwaTsmUmn8A:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: B1ZxGSe-MGDto6C7gChhxKRuPEwg64nD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX7RaGTxs9UEuj
 0CNRyEapWb81ybO866IHR8lBYLvu1qQL7EpSCRd4c+6jsppUv2NPWodBepcIbNYm+UYuRuMjVda
 fuWB6m4RQQLxjhs07JqusMKjMuQFMzkrrcjlO1+EcL01ZzQBwmwHGj6D+Dd84fkmqEk+7g5G8m/
 8LWouNKIYi2j0RS/j/Ow/A/My3wh+qsXZF/XWdUdBVJpno3sZZINoG1m3qQ/OOGdzsOUWvvneCf
 npi4qhkuDCYqhGkXrbKjg2PsqBXG3kO+6+skOj8j+L9NeO7TwU3QzEHtL+yjvW3ZHCum9L7VqQp
 KHfM1FWiy8rX+O/Jbtki5ptkduxmnker/UspW9Vcl4ap0Sna9SYW5Q27827tZ/P0LhKW0SqCHr/
 ReMX8V9v8lk+wfWFgLGdHNslYiN6rVl0VpvFznUF+HcU/jtO9BZMD7NbZeimy2goZ11k9MQQLAK
 Bb+bNIz/tBDhyRy0kYg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

The recovery monitor no longer waits on driver_recovery, leaving the
SNOC remove path as its only remaining user.

SNOC removal only needs to ensure that restart_work and
recovery_check_work have stopped before their resources are freed.
cancel_work_sync() and cancel_delayed_work_sync() already provide
that synchronization.

Use the work cancellation helpers in the SNOC remove path, then
remove the unused driver_recovery completion and its initialization
and completion calls.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/core.c | 3 ---
 drivers/net/wireless/ath/ath10k/core.h | 1 -
 drivers/net/wireless/ath/ath10k/mac.c  | 1 -
 drivers/net/wireless/ath/ath10k/snoc.c | 8 ++++----
 4 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireless/ath/ath10k/core.c
index c3d1765e852c..6a6a5ea25cb5 100644
--- a/drivers/net/wireless/ath/ath10k/core.c
+++ b/drivers/net/wireless/ath/ath10k/core.c
@@ -2631,8 +2631,6 @@ static void ath10k_core_restart(struct work_struct *work)
 	struct ath10k *ar = container_of(work, struct ath10k, restart_work);
 	int ret;
 
-	reinit_completion(&ar->driver_recovery);
-
 	set_bit(ATH10K_FLAG_CRASH_FLUSH, &ar->dev_flags);
 
 	/* Place a barrier to make sure the compiler doesn't reorder
@@ -3733,7 +3731,6 @@ struct ath10k *ath10k_core_create(size_t priv_size, struct device *dev,
 	init_completion(&ar->scan.completed);
 	init_completion(&ar->scan.on_channel);
 	init_completion(&ar->target_suspend);
-	init_completion(&ar->driver_recovery);
 	init_completion(&ar->wow.wakeup_completed);
 
 	init_completion(&ar->install_key_done);
diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireless/ath/ath10k/core.h
index 3e4d19289de1..74a1a6567bbb 100644
--- a/drivers/net/wireless/ath/ath10k/core.h
+++ b/drivers/net/wireless/ath/ath10k/core.h
@@ -1061,7 +1061,6 @@ struct ath10k {
 	} hif;
 
 	struct completion target_suspend;
-	struct completion driver_recovery;
 
 	const struct ath10k_hw_regs *regs;
 	const struct ath10k_hw_ce_regs *hw_ce_regs;
diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless/ath/ath10k/mac.c
index 576262d0ab6d..b79f12103d3a 100644
--- a/drivers/net/wireless/ath/ath10k/mac.c
+++ b/drivers/net/wireless/ath/ath10k/mac.c
@@ -8183,7 +8183,6 @@ static void ath10k_reconfig_complete(struct ieee80211_hw *hw,
 		ath10k_info(ar, "device successfully recovered\n");
 		ar->state = ATH10K_STATE_ON;
 		ieee80211_wake_queues(ar->hw);
-		complete(&ar->driver_recovery);
 
 		if (ar->hw_params.hw_restart_disconnect) {
 			list_for_each_entry(arvif, &ar->arvifs, list) {
diff --git a/drivers/net/wireless/ath/ath10k/snoc.c b/drivers/net/wireless/ath/ath10k/snoc.c
index 8f171ab6f4de..1ec58ec1029b 100644
--- a/drivers/net/wireless/ath/ath10k/snoc.c
+++ b/drivers/net/wireless/ath/ath10k/snoc.c
@@ -1916,10 +1916,10 @@ static void ath10k_snoc_remove(struct platform_device *pdev)
 
 	ath10k_dbg(ar, ATH10K_DBG_SNOC, "snoc remove\n");
 
-	reinit_completion(&ar->driver_recovery);
-
-	if (test_bit(ATH10K_SNOC_FLAG_RECOVERY, &ar_snoc->flags))
-		wait_for_completion_timeout(&ar->driver_recovery, 3 * HZ);
+	if (test_bit(ATH10K_SNOC_FLAG_RECOVERY, &ar_snoc->flags)) {
+		cancel_work_sync(&ar->restart_work);
+		cancel_delayed_work_sync(&ar->recovery_check_work);
+	}
 
 	ath10k_snoc_free_resources(ar);
 }

-- 
2.34.1

