Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191777;
	b=3QKCEN60r/9kGzD+wfq7ZUH1qwnhjRitV1/YiUij/jbxja+H6ZMG5+QezAAZHe4yiszy
	 eC9ssGYA4xDYGw7n5HuTERb+XCSKDPq+A4Inqx3z+MLyGT/Cl++CNKehG9HrbKmc0vEH0
	 YZ0vyrNBRh+xhGVFWS3Fm1ecI9IIMjhrlAD2Y3xONE+9LSAe05IXuBoJto1xpU9EV4dCp
	 Y8D4ET2xv9aY2ZoOS6bOd191cr4xDQ6FiHwUrb5oDIk4VPBsK2hWEkIBndABuZ7KmrNfJ
	 80lygd515Npz0GydNBR1zp+mzPOwh189gsrwgNxdzB0pPuHbNnfthGrcv08kPWUg82A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191777;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ytv5cWIc6Dckd3lf2yg5ngYDm7XEeEwoiRNvr0nDVXY=;
	b=DioS6jlou1xjoWXaED7zhudMNnBNdRn44b3YJaW8vh5gKLzaUh8tL0YkUUiapNfh2dl1
	 lM0jbgK2Zi1Ij5eC1Zr2kPhMMDtKVV5Il1mMnPxXloPalFS24J206DoY8CkW8/0/Xo5iI
	 tQfDJWE9Y3F4vuge8MRC08K64q+TOjQFrylOW/lfZa53qqJ339EWto+Jpz0ygknLKGZsE
	 LW7AvXcDzyKNFvoWZVBQv8IwP+lhcCH8QP5PsDJIsWBNrtZUuTDBDfw0pTOEor+ctkKVD
	 ABYgK+BKj955ZylmK7w/6lvBvIoDiZm6WU0CfIuSNmRXHxcWBdvM0tOktCBytfhS8dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RkQNo2Sw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LRsMYwYg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF8F60A2622
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DF8F60A2622
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RkQNo2Sw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LRsMYwYg
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uNZ93302518
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 06:09:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ytv5cWIc6Dckd3lf2yg5ngYDm7XEeEwoiRNvr0nDVXY=; b=RkQNo2SwQyxTXpf3
	4yo4fFF8Su/owDrfaZtSTmfs6wFi0Wwh9dBssnHkiZnouQMIWd0EntaIatxgWmy2
	TRKgy6obc8vbK/TfCrmktn/6U6ec8dFm2ki+FVhognv8YsGj7XIFvdb/rZwrX8Ux
	7iccVzxUDY5RZG+nyF27/BLA2MYF1V6aMqv7xbBg2i1ASfLhgg+4pk4CuiBwcIj+
	KDi4aXxyCoff4cUlFh23L7g1XGKQGOfnlMBVak53kSVPShIy6E33NHwkkd7xfBsy
	nMZYZmeFrGoPBCiIBaSUvWgvDyUXuiofsHGE592R5J1RTSqBetNiImmr/A3lzCZx
	MWWljw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9hyu1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:09:35 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so18661482eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:09:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191775; x=1796796575; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ytv5cWIc6Dckd3lf2yg5ngYDm7XEeEwoiRNvr0nDVXY=;
        b=LRsMYwYgBQUYm/RT+OL1aQHrPCYJrTRb+cWJf58qrQHCcg98aGzusj9vsAvQJ0A/RD
         1q9hHsak2rWia5wMtls7PWcIdA0e/SOTo/uYPLLEM8itExJPP+mUYW3ftOmT6pWI/1sY
         UcZKcFiUiwa3C2MNiziLPFStg4ao1Btlc6bsxcCIPHm1oUviOoPreYJg7uJZ229fNNfP
         Hpz0DmfPv1o494bAUqTPA+Ysh2uiZCVqZZAdl+Cxr6cf2rv+6c1IgE6Y+43zzxuT06J/
         cVDaWfGSwwOt9YlCFz7zQiObdlOQw9v1xFuBiGrWIUJLYRDWAmFBLCD7phUANqFZ0bUn
         Ed/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191775; x=1796796575;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ytv5cWIc6Dckd3lf2yg5ngYDm7XEeEwoiRNvr0nDVXY=;
        b=dmDSHKRLs5/WSYDw1WOeZgJrcizNzUETuXTxG6OtOgYWFQZXw86DOkIXpc5+z1Tw+f
         mDRliZC1s8PMGCd/quQjMUKQ/Q+rZKCLLoNjmk22Ge9S6cu7SX6VSfwn29uPuZPabWlm
         gaGuopXXO1u05Yd+Rgn7ZPVHHV4XmWrgk+cWs4Ov4WqL3dtJ/tgjIaRnb6boj14HsyCR
         L57NC5rqBp8cZHVz5ZdBZrqB2c+6/9z7QZwf0hpGOS6c6JsObGOspTjOms2vGqdtiLr8
         Xwsffx1qCrmaDbOWzMKTuJzFtRCuBf3OpiaIPOH5VI+MVUjXunncjt0hxD+ChZlakdYS
         +1GA==
X-Forwarded-Encrypted: i=1; AL+hErHOx3BdvIBO1Zu0j064MZWJjdeQV31YeSL6JDSeGoOMSDAQgn1OfO94ttIIsxEE8jOrvyI2OLG6IpCfLlg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/m4Pgy5Tisv5Cm5B8NLQOqCjiyjgJz7UjPYVTNNAFHVQi7PtV6
	WaIc8yizxUrjbeJpryBk4Sb4H1oTKeSKyfDXmfY5q/Fg/xU2cDq/6BQLbHthrn4k+rbkYaugFoB
	qLaV6vMuIambdD3kINYgJzY3Ftxr4BJseivGMGjwGylhWF5W/K+PkyazsNjFETDSfYY4=
X-Gm-Gg: AZFdTZeN3SquE6ufv+A7VnvXofV80lM2FITCFWBTl46ceZc/Nkhhzm2LpbNsC5sZxTW
	T+u9W+0TFB5a2R9immxqUbdUroaoFMFYSYEnd+BI17OnmIyQsYd8CG5/ozJA4dLJ1uARCGgSlvC
	3sKw/LMYa9A9e+C/FlZsJ/wLPAWiIxmaaNiSNN4TNwtX0KGiRcjkRv+BUXkx6jnNKw+FVPXYCtN
	AnQAr6Z53YMARbXKA3HoolaXYjmh0hfBKtrxW5tCzMtDA9g5SAkk9GEv2wonRfAtsrLTWdGcpgk
	NL9lryc/iUO7C1QXHbtUFqpS7ul9Ao+J21gpYwjgGaDnevvQvJemmN1ZtnVbBndLWCyMr1Pabj1
	Gx3IIKPkn3Er5JMMZVf8O9CnDP/pK/AbDPrWyBe8iJ+hTnkVyekkNmc/q44EgU86Ae8i6lcchkD
	g/285U2SfKXVxTFANYTnxuitaS
X-Received: by 2002:a05:693c:8948:20b0:386:b08e:4b7b with SMTP id 5a478bee46e88-386b08e4e93mr29878075eec.29.1796191774637;
        Tue, 01 Dec 2026 22:09:34 -0800 (PST)
X-Received: by 2002:a05:693c:8948:20b0:386:b08e:4b7b with SMTP id 5a478bee46e88-386b08e4e93mr29878052eec.29.1796191774088;
        Tue, 01 Dec 2026 22:09:34 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:33 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:18 -0800
Subject: [PATCH ath-next v5 09/12] wifi: ath10k: trigger recovery on
 corrupted HTC bundle lookahead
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
Message-Id: <20261201-recovery-v4-v5-9-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=2546;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=7G1VD9fnHojiRQfARctNv6o4ad9dU0jx4Z2/UJ0BJxA=;
 b=wfIIQyeGlJgKB8gmDVx1GFgb6226wjriEPcq5vUeJdX8fdRcVzT0HUcLnLHROd0T+0tUyCokO
 EpHciW5tHjXBz0IWD9y2p4iZBVlviW/nCHGWYMXJ1Em3658G9/Qx76u
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Proofpoint-GUID: nXL1HAUTvzzNECDEHGQpAuIc94C32Dx-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX4e1Gqtikgabu
 jtDDdC9O6Vr6GgaTGoPlrBuQG3bl/8SrG1ndFIc+lwbXVvwtMOKC7Uu2lVVEyb6ofZ5qLod9+QP
 9ZgOjB3DhxFwtpvOGHksHBXiouAldLs=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fb61f cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=1mh0D3slpp6jLL18LmcA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: nXL1HAUTvzzNECDEHGQpAuIc94C32Dx-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX382tKT4PMOnA
 SiJxzgLg5xy8q0EzhIr1vHWd9T+ZD1F5ijSDkopf2Y1VRUImOK3dc6Rqmu1i66+5qxv6C6V7Gpu
 +UjH+VT4ctntWKIH6TNmgAB+htw2Env0dPwZKAM+IDzF31tnLD2XLuRjufs5b3IVsMFut8oblup
 vOOlg83Mv8t/+VOCFzdXodc53R1m2/kc+DiG2NqUxKF87BR4Nz/NEaDD0prMR7aBZxon7uLk21P
 K56rMXbLMJSxZFO3zPuFbuhBPKd6E6NslMoDD9DqPQ6BCFvXZa7z6tQ7oUg0g5pqgo8wZU/OP52
 nEtUS+1FeTbpesIQmRdE5Ro83inH/gma3MkovXiDz/lWdu5zyejAWnnWGdGoZodc7b/VhoW+9hE
 fnMd1pyZtzDGJGoXA6Xl5gIqLA0rW/oo7nZOM+6sb3tUtVwHK9k5YkaArXtkKof6FIGRYbPi4XQ
 ffkT58gPKlWZ6plovJg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

When firmware crashes, the SDIO interrupt handler may read a
corrupted RX lookahead whose header reports more messages than
ar->htc.max_msgs_per_htc_bundle. The driver then prints errors such
as:

  HTC bundle length 2322 exceeds maximum 32
  failed to allocate a bundle: -12
  failed to get pending recv messages: -12
  failed to process pending SDIO interrupts: -12

The handler returns -ENOMEM without consuming the mailbox lookahead
or checking the firmware-crash CPU interrupt. The SDIO interrupt
therefore remains asserted and ath10k_sdio_irq_handler() repeatedly
processes the same invalid lookahead.

Stress-test logs show that this interrupt storm can continue for
15 to 20 seconds before the firmware watchdog allows the crash
interrupt to be observed and recovery to start. RX remains stalled
and user traffic times out during this interval.

ath10k_sdio_mbox_rx_alloc() already triggers recovery when the
lookahead payload length exceeds ATH10K_HTC_MBOX_MAX_PAYLOAD_LENGTH.
A bundle count above max_msgs_per_htc_bundle is the same class of
corrupted lookahead.

Start recovery as soon as the invalid bundle count is detected so the
HIF is reinitialized instead of waiting for the firmware watchdog.
ath10k_core_start_recovery() does nothing when a recovery is already
pending, which would leave the interrupt storm running, so also mask
the target interrupts.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/sdio.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/wireless/ath/ath10k/sdio.c b/drivers/net/wireless/ath/ath10k/sdio.c
index 748ba6749339..bb2bb885b9da 100644
--- a/drivers/net/wireless/ath/ath10k/sdio.c
+++ b/drivers/net/wireless/ath/ath10k/sdio.c
@@ -497,6 +497,8 @@ static int ath10k_sdio_mbox_rx_process_packets(struct ath10k *ar,
 	return ret;
 }
 
+static int ath10k_sdio_disable_intrs(struct ath10k *ar);
+
 static int ath10k_sdio_mbox_alloc_bundle(struct ath10k *ar,
 					 struct ath10k_sdio_rx_data *rx_pkts,
 					 struct ath10k_htc_hdr *htc_hdr,
@@ -513,6 +515,9 @@ static int ath10k_sdio_mbox_alloc_bundle(struct ath10k *ar,
 			    "HTC bundle length %u exceeds maximum %u\n",
 			    le16_to_cpu(htc_hdr->len),
 			    max_msgs);
+		ath10k_core_start_recovery(ar);
+		/* Prevent IRQ storm. */
+		ath10k_sdio_disable_intrs(ar);
 		return -ENOMEM;
 	}
 

-- 
2.34.1

