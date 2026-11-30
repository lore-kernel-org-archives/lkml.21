Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020219;
	b=shLXVpQww0HzvQxloMuC1fSVbDC5DFeCXlXCjXiVnRaeeO7yUb2LVjA3NSJvnHa/UA29
	 LX8hpZoRv95sRepYBUriNSpPA3NgP+x9N0aaVw3oA1Znwi0A5tDFcKyvto/mcFGl5BID5
	 8/NP8x3Q9gvrTgA/AH3IuxGjDLI8N2SGCY/lNVR/Wvz8v/XqhE+dksPQDila/92HPbSPk
	 YP2zQ+rWEGYy5fh6uL6J/D2WxzMNQZDcyAm7SDQuUJpPsjOU1aZoaPZsRu1+HnTxJtwxh
	 lMD+fiA9YSYaLB1wBvAMvwwsybAk5orxiDol060EXmCYo29jSiaBtNw+zAdvMwLDxyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020219;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ffaJwZTGcSD0Gx29YSgevdejlhgTH0mdeSjN2R6Zl6I=;
	b=WqM9Wiq8I+RPb8OaRtnbtfUlu51T+0xuYiQwaBeBHmw6govPkOE5Zygj8nxkveJaxg+n
	 JqNgMGL1+oYBnwAdTdz4w9/y1yK1ZNyl6FTNaYjSI0nW+zj0oYsgy5toFa5+yUfXuqEz6
	 Oro+6QuUo2Avh485UuugdAz43hsy81UHndi/iTaTBC2enaLZfuwB1w1epp6iKNr4ieqVf
	 6HeE10Xygfy6l1PlgdlxnJmp5YXUC80YkdCrXsJeaqf3R/i82t85t8IPLUPpWaKyMSr91
	 XT1rbvqnkpRpv3V+BBQRULdxUhHytfSsMx0x81rmNbl5lWD+cRAyuWnTdGUW3BnPbmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cte6qloW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dy6Aksor;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B720606A682
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:30:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B720606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cte6qloW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dy6Aksor
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GNHc2449024
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:30:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ffaJwZTGcSD0Gx29YSgevdejlhgTH0mdeSjN2R6Zl6I=; b=cte6qloWY2uqgAIT
	hOmo/fo+e2Xq07E5euwARVyCB1cLOpMHBca3V0BCFzP5Z0p9b78sgosuqlbDQOy1
	QAXsCYGZQbWgkoiiv7QI4ch0JpSfuBG3/nbpnxEWRQ3YPqTedrO8ij9vb2C3wKjg
	m+58ESurCcss5TlBeQCAJ1hZ+KueUKyzMrROK2YXsOmnpr4bKTyM006s4po1KzQn
	rJN3aj7azy++Bg+f+PzmzEpxdXTACrbDk4BEukQPeqsUgKfLxWEQYCF08ZrOWgYj
	vbKcUtEV0UanBonR07WRIoxX1vTntOCFv+DiBh0GsDh415fh/aZa+btD0532tnZq
	S2m99g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qpg81r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:30:15 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso7413234a91.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:30:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796020214; x=1796625014; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ffaJwZTGcSD0Gx29YSgevdejlhgTH0mdeSjN2R6Zl6I=;
        b=Dy6AksorTNIO2VRU4SpbO873JbsmBkLsPvwrWKKYcaEaIjJo38JNgOSeC45wjzB+YE
         LD341gcmkq/1asFUIwp06OMqIXV7L52TvJrnF0+Z8YmMkHoKiHOCp9KP77sHx7dLauea
         tyej8G75UlDzOjFhWB7F+UrIeYgEmbJx//IwxJjsrhk9XV7h87EuIK3J83dQWPudXjMk
         mVff7ZSaO+u+W+858eUZWjHxqi9Cr/gvPU0FfDQRr4NCLemAwI83eSAq2L8jBhcueH6P
         Ko3hrBaNx2giEhPZ4JxjTmNJaRCydLKs+j9BODqArYnXN4hHB3FCRoIMfPRPrQ98RAaJ
         Mukw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020214; x=1796625014;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ffaJwZTGcSD0Gx29YSgevdejlhgTH0mdeSjN2R6Zl6I=;
        b=vODhIxn0qeJxG29zUnu54sNw7NlSgbImKbk/mWtSwuSlow7BqfVKtuDHo//VaSxcd5
         wGUZhU6bQ1ofVbMiPaHnSV+oYegvV7hgKxz0KWdTh/LtBsvhJm5CFsGIhsEK+tjAV8er
         JNb7Po6jzzOTVPnfPHB9fBrHKB4/+MH29EVTO4lX5A6FjznqFc8npVlDISvxt5WehXho
         nWzjvefMgB41vKIihbJslk2BmTmjjULABKMFjzm32mSzjF9Aodven5+s2TgbS66NfXBp
         knh9spVRemo2eN44Y10P0eIKxM7kuigwGJ/tdJUD7M5kF19VQdt0kz8V+ikMHcYV9rdo
         U0FA==
X-Forwarded-Encrypted: i=1; AL+hErGt+mWawoj+vEVhGxKDoUEb+NpYIBz7+kzx3iM2cDAiwU/lDJXslcLJhok4+zeqgwe8GUzVEZgdCqM8ws4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8V+34HLzLZonHtqGPqgVjsJWLTFsIyW0rxoD8ErzOy5Vy6yazT
	rW9tw8WDANJ8GOIVr09j8MJdRepcePUT3eH/WTQznQ4n6IG6xeZMnDKHchGXKv9x7SdmlNtwi6u
	RjHqWUTly3n1NKcXOWSGJq3CCVlmVfNlc8ol+NqInq7Cd3A399rzaKoaqifjwWQt6Dlg=
X-Gm-Gg: AZFdTZdWp+StUrY2GF3oSx2F67bjz7TiVNEwE6elINT5GsFZLOYv5zwEQMrDPVnMMTB
	cuxHQqaUYjD2PvFv7JKZLK094/gfvY2l2ERrQ6WJM6PBIctE+DWnyYHbJsE769XHX+ssdxDIMvf
	YbG6M0Bsh+H75vDt6/E7OGNnDxO1YyyoZR2y5J6LcX5rvYd3VkCq15bSjrcJKmsj7/AR6ZJt70L
	QabUY4QiIthDur5VGZjV48zjsSs+aB0uhR740T6jmg4BMKgenqUsMarIqFxLJXG6KI6IAqXE1Hy
	LLLoyGb1TaEao7ReU1aE7ctN4wwmz9IDFMhyNuInOQjByNQp3ebGote4P2Ot/Jxb+qujUctxFp6
	JBS2OK5Nay0s1rIczoKkQO3VmfC4OA/MFSN4W6DftKxIkupwMWXGAt97PEdnzydYWHqZncJV3yq
	oaug==
X-Received: by 2002:a17:90b:2c84:b0:3b3:c18f:d8e3 with SMTP id 98e67ed59e1d1-3b41c98a445mr24234892a91.20.1796020214075;
        Sun, 29 Nov 2026 22:30:14 -0800 (PST)
X-Received: by 2002:a17:90b:2c84:b0:3b3:c18f:d8e3 with SMTP id 98e67ed59e1d1-3b41c98a445mr24234866a91.20.1796020213553;
        Sun, 29 Nov 2026 22:30:13 -0800 (PST)
Received: from hu-mkshah-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad48786sm50553850a91.9.2026.11.29.22.30.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:30:13 -0800 (PST)
From: Maulik Shah <maulik.shah@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:00:01 +0530
Subject: [PATCH v6 1/3] soc: qcom: cmd-db: export RPMh accelerator type
 string helper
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
Message-Id: <20261130-rpmh-timeout-debug-v1-v6-1-72c91b569a26@oss.qualcomm.com>
References: <20261130-rpmh-timeout-debug-v1-v6-0-72c91b569a26@oss.qualcomm.com>
In-Reply-To: <20261130-rpmh-timeout-debug-v1-v6-0-72c91b569a26@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Navya Malempati <navya.malempati@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796020206; l=2656;
 i=maulik.shah@oss.qualcomm.com; s=20240109; h=from:subject:message-id;
 bh=eFbSVwPrERf37iDpoe32NJ8/qBOpq42iJhDXpfCbvvU=;
 b=jTGNtELFwF6ci/pG1mBibMwgs35uLDbAH2xSJZYjGpMx1FKnoerr0lEuXhlVIw+JVn1ucM7m5
 7FX9KbxwUMYDIH+bZqw3IXeMfEERf1pBCyODQr5mvi/fvre7sUfbY9E
X-Developer-Key: i=maulik.shah@oss.qualcomm.com; a=ed25519;
 pk=bd9h5FIIliUddIk8p3BlQWBlzKEQ/YW5V+fe759hTWQ=
X-Proofpoint-ORIG-GUID: i35wQ5cNhhJ09UbHTsw03HzKBlwWk-L0
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d17f7 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=OEZb8WWwy_IDIPDo1iAA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNSBTYWx0ZWRfXwuwmh/8IaqUO
 xoe1eQKpVdHdrCtw2n4NuS0NQPglilz1hT3R0TL477BGFWc4+zmfqmn2P+8oy2jRBIxfQTaznOk
 3IW6A3YZzbwP7uC68kCM8jY4BPA7EiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNSBTYWx0ZWRfX/Zei22Jv5oC8
 a2xMSBiMdVqkQKm091/aP+8U+cQHUJfVx3xI6Ll8NbzL7e4ogHoYDPWt2McQepZu/Hvf2dLq0b9
 URw88ZHf5NaD/fUM9DdICWm5lfIDABywRgkS/CQhDqD7WAcjDWzh7vUb7/aZY2mPFH8121kPMc9
 pm8U+ir+Gi0rF/+iAO3FM44BZwbsDJkUJx01EQcr66S7VeloDSf2xcrTiFpUw1293pQdr855YjK
 Y8Tmi7/Yjc4sC0907Q5xBZx3eQinlCx0jB95Y5k6Am65YO8j4TwO7OYIdB/RmEqNocQnEjYTg3l
 Pm8HXz2XtouhkEe5xCqguyP24bLMRQy7z5gCcO27eXz4O0BjUwmI1wsvJ7exEgUj6U6buum8c4m
 Vg9QNJdE5xv0YkgftLtItowt+aRLpHrmUGDDpLpVQEis8vyi8iDUbjCpvoSvgKm05X7wcXYaeZ3
 +92c8BOqq8d5lFO+hcA==
X-Proofpoint-GUID: i35wQ5cNhhJ09UbHTsw03HzKBlwWk-L0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300025

RPMh resource addresses encode the accelerator type (ARC, VRM, BCM)
in bits [19:16], matching the cmd_db_hw_type enum values. Add
cmd_db_hw_type_str() to map an RPMh address to its accelerator type
name string using the existing SLAVE_ID() macro, and export it so
drivers that handle raw RPMh addresses can produce human-readable
diagnostic output without duplicating the address encoding knowledge.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reviewed-by: Navya Malempati <navya.malempati@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
---
 drivers/soc/qcom/cmd-db.c | 20 ++++++++++++++++++++
 include/soc/qcom/cmd-db.h |  5 +++++
 2 files changed, 25 insertions(+)

diff --git a/drivers/soc/qcom/cmd-db.c b/drivers/soc/qcom/cmd-db.c
index 6fb994e0db4b..f1f9d947710a 100644
--- a/drivers/soc/qcom/cmd-db.c
+++ b/drivers/soc/qcom/cmd-db.c
@@ -267,6 +267,26 @@ enum cmd_db_hw_type cmd_db_read_slave_id(const char *id)
 }
 EXPORT_SYMBOL_GPL(cmd_db_read_slave_id);
 
+/**
+ * cmd_db_hw_type_str() - Return the name string for an RPMh accelerator address.
+ * @addr: RPMh resource address whose slave ID encodes the accelerator type.
+ *
+ * Extracts the slave ID from bits [19:16] of @addr and maps it to the
+ * corresponding cmd_db_hw_type name.
+ *
+ * Return: A constant string: "ARC", "VRM", "BCM", or "unknown".
+ */
+const char *cmd_db_hw_type_str(u32 addr)
+{
+	switch (SLAVE_ID(addr)) {
+	case CMD_DB_HW_ARC: return "ARC";
+	case CMD_DB_HW_VRM: return "VRM";
+	case CMD_DB_HW_BCM: return "BCM";
+	default:            return "unknown";
+	}
+}
+EXPORT_SYMBOL_GPL(cmd_db_hw_type_str);
+
 #ifdef CONFIG_DEBUG_FS
 static int cmd_db_debugfs_dump(struct seq_file *seq, void *p)
 {
diff --git a/include/soc/qcom/cmd-db.h b/include/soc/qcom/cmd-db.h
index 47a6cab75e63..34adc04eac94 100644
--- a/include/soc/qcom/cmd-db.h
+++ b/include/soc/qcom/cmd-db.h
@@ -29,6 +29,8 @@ bool cmd_db_match_resource_addr(u32 addr1, u32 addr2);
 enum cmd_db_hw_type cmd_db_read_slave_id(const char *resource_id);
 
 int cmd_db_ready(void);
+
+const char *cmd_db_hw_type_str(u32 addr);
 #else
 static inline u32 cmd_db_read_addr(const char *resource_id)
 { return 0; }
@@ -44,5 +46,8 @@ static inline enum cmd_db_hw_type cmd_db_read_slave_id(const char *resource_id)
 
 static inline int cmd_db_ready(void)
 { return -ENODEV; }
+
+static inline const char *cmd_db_hw_type_str(u32 addr)
+{ return "unknown"; }
 #endif /* CONFIG_QCOM_COMMAND_DB */
 #endif /* __QCOM_COMMAND_DB_H__ */

-- 
2.43.0

