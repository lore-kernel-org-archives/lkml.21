Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191773;
	b=pMNem18yIEuJPkOJd136fssph+E1uQQv088sCV8IlnpVeb2AfmGoeu1rBEYU+PMYIk/C
	 BEnUFdYpIC/BCT7kBTbbMS+XdRNgD8Pj2wjungKllknSMaZKOwpRDGWkrkxg0Ts5VYfco
	 IY2vJ0uQ9JwVpFgpAi1G4f1mGdZzEjccvuRVSkV26aWrlXbHlBh128oJgK7otqwCBfZBH
	 IWzA4jJPNOtBvMNlk0/pZXtT9o6STw4D8Dj2VvP6nZfeR3x5znKkZknAeW/uxPEyDTjrS
	 +qUu366rxjZM6XZrwGeogb9T0tPtBruf1pHMUsycWoQjPIbvLEA+12J1LIxPZ6UaLcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191773;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lVc3nyJhmQnyy7pDuMxTtwYNA6G0oO/Ayarl+guJn5o=;
	b=178rBXQnNduDVeYagzsOUp0ThOZPAeJMXvBmUBzaK0Tza+LBLWEWX8tt0Yzu14Pa+bO7
	 2n92hlq7+dmaRvrJdPmGFAQ4Twxn/QvYTiorSK8qn5u07eIPm2Z63TuC9Hi7oHgsXbMZA
	 TO3jna9DevFY1T1HJMqTUXkc+2aXkboBn87hIPHr3JB8fm65tNHUHn2ZcglpY9gz9dFfg
	 3n6XB7qfezq2u5EyudhM4M65Qp0cbUkN2TuqbnCqd9ixZHVlsafTsMrjes0CUIu08GyJP
	 UnRRgBAo/S2E85g3M7nxeXh3hfh4wI7Dyowpl7JO96fbJVdoeUWdB8/qsS/kGmy/Smw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="f/vQsJiB";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="CYeAM/ki";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D21D3606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D21D3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f/vQsJiB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CYeAM/ki
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uAAf3048718
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 06:09:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lVc3nyJhmQnyy7pDuMxTtwYNA6G0oO/Ayarl+guJn5o=; b=f/vQsJiBaZijUg9x
	OcDwTPNxkgQlgWxfDVNtEpyKhsLNOMGlQ8NcL1ouW8N6VLGA9gdK5OiESIqmxl11
	vN1ynn3aoaRhY6TmZMFKE+qDwscIcBtBR5SpkNgQ0+fatQzbmegofLw0KaU0pned
	YcpHvzHc7ku5FNJHLTrcOQSJknCO6MQIcngYWbGXq4iD0vYzlym0hKu0bhyyE2K5
	YymVLAUtkeMrCdgotaJ5XC2CSxMXrlDqk/Zz65WWJRzFzo2KDc0aQ9vj0pl/qWzw
	BJCXPyBAeNSttNjAmtVw78BpfXDVwQF3/JEk8/pfh2nuC86fF9H+clMJFNpG3Cv6
	PNf9eg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj2cyu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:09:32 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386b8624cf7so659491eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191771; x=1796796571; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lVc3nyJhmQnyy7pDuMxTtwYNA6G0oO/Ayarl+guJn5o=;
        b=CYeAM/kid0Bk+ZocZeXxy4CKnq3VQ3WSW6ElIryCmfBezwpCb2rjcpbi1+RqxDpshZ
         lgkVqp/nnD4NRrpM5XCY1XSGIX9P4jpf/DLmbSXdqzluFLxOjsgGOeth6olwi9DYttno
         24XR5u+9ghYO7ObezOhNfgctvT+8fZXZaVLGGs8xEYq6AAz4bHG3iiq1qvlBNyTOasH9
         KiF2/YEZJhcMGBy85MyJQiISriGI/0Z9YzAMZ/1aK7756wJol8QFZBwaHw6fZGnT+kFa
         /oVh4v5d4jrpSoUw3iKVap17jQIzekXsZmrjcH8boc2dKa/nTbeMO5dw6lh59syj3Ozk
         e4zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191771; x=1796796571;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lVc3nyJhmQnyy7pDuMxTtwYNA6G0oO/Ayarl+guJn5o=;
        b=gsZihHo6X8GSdhTe/2dBtLGC72PfpHJwYbVV5MojS7mRw1zBE0TtIH1ck/3hm7Kt5l
         1+GKkTTmXshAYV3zOILrrOSB63CRuxCRH10GLPmIdPr0a2x6ovqPSkbnsVvgYBElHhjP
         0+C0EdaYlEeTVKDfzln6YTSTZrWni8zB5iZInAIXbav+pJ2zAY3oZTHsU2jqe6IFtPaD
         gKSThZC2mbIGsDpeLbJb5gNlTHe4CpvvUsO6o3pO91q0SSQV4+xpKsIubTO2402hPnFw
         SIyNNfG3y5SfTseABjAwuQJfpAcjDKDp9eITOSsXxinNumS12Tdbq1QMnQKpQNzUPVWL
         xKcw==
X-Forwarded-Encrypted: i=1; AL+hErFqMKOxxBCM3a+bKZ9QqX5IaOri8I5Nmtg98EBqonQmqIeNl44n/kt3bsyx80ygTW1LC2lN30C/pMblZok=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UavkYDcfYrFATHeOQJvAC+UrsF8yuYEKXNxtjU18IBeBpL0DK
	Lcjp6tKrWKPsV3vlTJDt8kLgT12G8/CTKw8SGBaQRFTbhkxrRveKRAqCjtvuSTRa9IyFhjypkV9
	dL3Ma1xyES5lOSIaJv6gl7DJ/LdPCzqH0Cvcmn2Zi9Mwooonjjx+S2a+eiPAWaEqsvBY=
X-Gm-Gg: AZFdTZek061EqVi3LaD/YrB0wO10amAgVxlIu05HFFTI5hS6xnLHfxAUcvPyxcQVrwg
	7lcZLh9n5W+le8I62T7DiT61O7SUUn6eCFKd56TG579eiCMUJFn1gWlfi8Tn0061nf3ukd8DQR6
	Cngj/M/ys4gcEpxmZKugNMDpavw7ZZWef9XTY0M+b+PD4fO+2OEbNUCwL75+70m02Cr18CtuPha
	h+PWVCW8j7beK1pd2rY2HbtDlqiweKMbVeAakuBX2Cpwz0TF1gtpWvrWmKCWl2oc/2uW6Yugc99
	hr1DPB0hhs5Zsvaz8/WjWqAzOiVO3FTUCosSK0gtfVHpPxpbrRfDrrVuqbOEI/Fjo3zJbRNBM4t
	v4GwlzQJzE8YqMFeuMkTUkud4capekHSQwM667v+TV39Pp4Ooz1KyfJXlUUjDC2DyTbKUzm3te3
	wiX8QPUYSwG+1CNp+b9H9+T68R
X-Received: by 2002:a05:7300:f68e:b0:369:21a:dcca with SMTP id 5a478bee46e88-3856e9472e8mr37323715eec.10.1796191771268;
        Tue, 01 Dec 2026 22:09:31 -0800 (PST)
X-Received: by 2002:a05:7300:f68e:b0:369:21a:dcca with SMTP id 5a478bee46e88-3856e9472e8mr37323688eec.10.1796191770827;
        Tue, 01 Dec 2026 22:09:30 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:30 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:15 -0800
Subject: [PATCH ath-next v5 06/12] wifi: ath10k: hard-block the radio when
 entering WEDGED state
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
Message-Id: <20261201-recovery-v4-v5-6-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=1449;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=6sBBbCxhXvDEwNCvS/OMJ3287qMoLb9h2Ljyq5awZ4E=;
 b=Lp3GImjyw2xKmpSFJq2aAXf7Z1g/h3UGdii+ED+gREgnfqRUy1n/2Sbc+H2aKfLwYQ/YAuWjF
 OZz/Hfm+B7qAMkIj4LjCntFfhcHMHpVN33RyYxLu7KVaWmHa+hIp50x
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0fb61c cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=F3v9Kh8TxewD1bH5_NUA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: q1UscyTggKUR8JQIcD9hoi9f0KQFrcqJ
X-Proofpoint-ORIG-GUID: q1UscyTggKUR8JQIcD9hoi9f0KQFrcqJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX6oS2oXKqmiK3
 oya6iz6glFC4hx+8TI+UJn3P87Y41Vb1hX7YPSHjMBMU/JkYMEoL4SKWTiV2GDwCAib/MzDXgZG
 tyTJAnCttCwSJH3Uvnzz3oM4XLdUAuI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX6gN8tbURD2Zv
 Sn84a+Ae/E4TRthc+r5Km2UOi6KwUMrhwV7qMMVriichxP2qY8wYXQyjWsnrHfYaZ5llUEgm+Gf
 6YA1kqCj5cX9RprSVPC3wZeoEyEsBoudjmsYj6ddTSHjdM0szl6CiZ41MRG/fCGQ5Yphc67MkHo
 yufAQUiusx//cBDVXDoMvul0S/KWVME+ShbCGC18wE/mJB8th+F69Wek4GqK5uoM1C/EqeLG95e
 yTjtwS34XQ3B1+GCmymUlHcX0PUCALZy46F07ehLyv+5TQQYtQBkjrzhR+h4R36PF/r+wocygWt
 c2BR+fcv38CtSzYBhCSQew41bE0P8QZ4OqLHq+D2PJVwmX2Ph4UaN5k5F/qjWCs9j+4LV3xK/ZF
 zkEmyqxokk1ZcCwJCb4nGMMveuadC8a9bEYgjsarGeCG+ehLmm0++yLYveOXjsp7+02ZYLyDCxu
 amP9aRU4+tVikBDRCtg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

Once ath10k reaches ATH10K_STATE_WEDGED, the device can no
longer recover and remains unusable until the driver is
reloaded or the system is rebooted.

Userspace daemons may continue issuing scan and connect
requests, which the driver can only reject individually.

Mark the radio as hardware-blocked through rfkill when
entering the WEDGED state so userspace stops retrying
operations against a device that can no longer operate.

Both WEDGED transitions already route through
ath10k_core_enter_wedged(), so adding the call there is
enough to cover them consistently.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireless/ath/ath10k/core.c
index f47727d461e3..c3d1765e852c 100644
--- a/drivers/net/wireless/ath/ath10k/core.c
+++ b/drivers/net/wireless/ath/ath10k/core.c
@@ -2562,6 +2562,9 @@ static void ath10k_core_enter_wedged(struct ath10k *ar)
 
 	ieee80211_stop_queues(ar->hw);
 	ath10k_core_wake_all_waiters(ar);
+
+	/* Hard-block so userspace stops retrying; cleared on driver reload. */
+	wiphy_rfkill_set_hw_state(ar->hw->wiphy, true);
 }
 
 static void ath10k_core_recovery_check_work(struct work_struct *work)

-- 
2.34.1

