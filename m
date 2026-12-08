Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705346;
	b=CXAjX9hHRpvHXyrl3FeG7/Y24efwQjPnGJ/h184pZgG4MuPjpKzP590laHE1NitFjyO/
	 W8OHGBIn/mjMGIRdMw/GbQh3l+iI7mr/rEcjxEESAFcbAW/yAAaCrSAcOxBz+2/7say4+
	 h6b/QSj3olHT1oN6wgB/fH36Hbl7fBUpRCc/9xEMeCrTOluTSBVo/9VF/4PMHCb/5Tp5T
	 hC6x38l9PiLRJMtM816fg5w3ekUtB7chKC+5f+ay4W71ik/YfYRwoxxkp8o3gfdrdq2L/
	 7y70S5Q1lgK2Q1sRO7u0zwcDOD4yyzklL+yVJpDeGSkcNZuU9IMnIwzmKd84QWtgZRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705346;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hgN9ks5kMalDh+NS8rpRNJvjk1q5kKoqZHuhypK4eKM=;
	b=RvUqgBL+HC3BELN3mlima60LX9OrUfVFOXcPjpsxINQ4cD4dD576OUBkjJGUZQI4Pvkn
	 6QqMn7NG/NFh5mCf3KXb6jJiGy0lP2+CvFQuWWjtNf4q8VJit4xWduil7TgsMw7Fn6iVe
	 +OmvM+BeLbpPZyCjLB0uZ1l6VPXwdlfNEMPFh/J12fb+AZXKGh+eB+FgFElAzxcHHhzls
	 Dw8bx07nLIsLWGc4vF4E9F1XWqqPp+8GcSFCla487R/ULghrPQ+zpwW62dUV95feRkhMc
	 mV8+lWRQv9p7SuH4Db/Wtf9GmDklQPvUC0R2dus8maLR+QHdaGRJpRqWBJNd0CBouOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YBzjaaOC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CWYS5HEF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23541606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23541606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YBzjaaOC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CWYS5HEF
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDOrl1299629
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 04:49:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hgN9ks5kMalDh+NS8rpRNJvjk1q5kKoqZHuhypK4eKM=; b=YBzjaaOCm6YMhlJF
	GCfQGR2g26HgMkBQ9zEcs+jVZFY4SS2g/AjgSPtI6wWiolz998nH+k2qdJm7T1LQ
	6X3ELi1hpNP6vd3McR25/vyPd9pIOlXGm3vyo0g0gnaGPCUGSXPgK8bDexzXZgdF
	H+ik1R15KueTI5MTDD051M3bO7Ta42BkryiPTw55AvTYV9zYnbDxPJPaPGiGEqED
	KjfkcGlzULeJCP6uERdGCr0V9NT6NbkIOlWkQbfVr/P146f+gFjE/B9JgQzqF/sq
	ztQ+XWXsall8+1xNxqQuylyowqZS1yJdDOYp78CiUp9jrfdQYxmdyQMBg1/MlGCI
	3RElHQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduewc2se-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 04:49:04 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38355b03cb8so3083140eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 20:49:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796705344; x=1797310144; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hgN9ks5kMalDh+NS8rpRNJvjk1q5kKoqZHuhypK4eKM=;
        b=CWYS5HEFHOErhiTXmRfLbxvF3y7BYLJIopAnJiMohOg/LVyRe1maqO6wwIpqLZiiYR
         93vS4qYXFE8yoMPMIJobUCH5C/RNTgzNH8oQOfl3OAuJotxet/gbWpA6N4dUMt0VcW1I
         4gFKJDx2aidPnQ9ZMTQS4d7mlELgo/m6L1L/ZmIjyI/tRwAL0CgjIw/KgpvyTCkmbVoN
         1jLjmotA8ZzeGxAoB+Gsd6JR/gNN28cniif8dehC56Ew5CpGNnAXLmAQX/vhuwVf8XOb
         Ey24jRf6g7dYPMOhSXE0JLgUvo9vkmGVM54tDJLMFSWsk/PaPhVae/9sxnJGxqiQCMql
         peqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796705344; x=1797310144;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hgN9ks5kMalDh+NS8rpRNJvjk1q5kKoqZHuhypK4eKM=;
        b=zj0U/wOk4FH+RymJrLVe2owE2jfK1/nYs6EYBqOIvL2BxU2sf4zFfgBYWQLrtw3NlX
         zLcu6mGjmsWrwBUOoVK+x1L5vwj3s321RhwVEV2NYF25BbodYop5S8vFjCTB61psVIhS
         WkrBL9gkmUnC7fw1EYC78pnwZ9UJgOzbxCQoewfbsIpMOtBDyJtWiLxxkVgLY8rzQTJM
         WGK7Fp0iqMslfY/fyYW8Bymh2ikeI6Ps6u0BQj+Xj0FrDQM+Klgqg/2mWmJup2uJ3Dro
         sq4FZXZfJDA4nw6WjKw+7oKfh/uUFp4z7QdPJ/IfQbJf06FRntNmWsbpxNhl6hT07iyc
         HJrw==
X-Forwarded-Encrypted: i=1; AL+hErFVVOChtToDazMSPk9KB+vXvOkX00lBfw/ygDee4H7+fzj7TOFdu5v+zd24sdb6Lm02TL8cDNUQYJSeUhw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlHm/3Je56owQ24jA1Iovl9huBQBAZ0yWcQlYyOSHe5hLVTw8g
	w4abRDgRb5nTmf+Y1NwF2yuyKU7mrqSykza/d76Yzu2nohOEul43xF25LQFrgPgWFJD7Nv3ftBL
	b7icuvJNtbjXruvqD4Fesy+uf9Yve8sp6HGPd6yJ/muRXXUeFSc4jWXUTsaPCanSiBt4=
X-Gm-Gg: AZFdTZdvMZ1t53iptqwANnXbMJxSjuydNcFlGVoi9ULPZJNPAt3Bl2smqEeCl7OVbP0
	UN52kUvJwVWGSGpSRS3WM9ATB+5HPg4YwpjmZvcnO2isxXbe8EvKr4pUJUO4sJb/diG+RBiC1pm
	HYIvv3wqEIaA6Ki+a4M1GajVHFqGNZx+5Kj5d4nMP/UA+fuyQqXENuzbF4nZKJG9H4UOP4Ogn6d
	/4sIkmnWfF0viXxfJbJxL9HDhhPRccYWDAYzylSkKsNt7RH+0nKjybsefl7VNzD+gwcK2zUC2gw
	KRkKhfdBP5dfIArkaUbOo4OT0pFMpyrojFtGFiwFdX2mga7SGJFypksfa9wkOlJ5Z20FwDd70wY
	f+YDCsR0tCybh81f07Z9JwhlBheUyVSGTLVRfp6/99vRrYYG22jKoLDbrR2UhyiKaDBfxxwb275
	YXdFGn/lVdq/ZsrRrWK51o//DxSOgo/GB2V5OBAhIb1nQ7x3AYCzE5uQa6jl58nCkIEdkw3F1Hi
	2SezSzTBvUL
X-Received: by 2002:a05:693c:8951:10b0:387:702a:f166 with SMTP id 5a478bee46e88-387702af275mr8002284eec.18.1796705343571;
        Mon, 07 Dec 2026 20:49:03 -0800 (PST)
X-Received: by 2002:a05:693c:8951:10b0:387:702a:f166 with SMTP id 5a478bee46e88-387702af275mr8002258eec.18.1796705342966;
        Mon, 07 Dec 2026 20:49:02 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm49525446eec.8.2026.12.07.20.48.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:49:02 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 10:18:42 +0530
Subject: [PATCH v2 1/2] clk: qcom: gcc-ipq5210: add UNIPHY XPCS reset
 entries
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
Message-Id: <20261208-ipq_clk_changes-v2-1-0af7caf96086@oss.qualcomm.com>
References: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
In-Reply-To: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Varadarajan Narayanan <quic_varada@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Gokul Sriram Palanisamy <quic_gokulsri@quicinc.com>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Kathiravan T <quic_kathirav@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxOCBTYWx0ZWRfXwP/R0SfIpWX8
 R9jzeEfLZ4QbjZmQBdQaVeJA446OJv28mJ7Fa9WLfq8XkUaWQ716sfCsyqQss3AVJj+fs3E1lLm
 pd5CNcLRMFEg5uyt5bRjlsz0hI20/N9Kmt37sc5kaA3YwK0WnqMpVgLf7Qt293RlHZM7x/AyhXD
 RZFaCZpTh9+X0VlnmAbeigQqBlQ8nlwCFZCQNVQy45k2ZjKyUqZwmuYp5WdxrBlEMLuKLcG18Zq
 wey5QMK1JaoQkYZnKlSsvWTU4BifFsHlFQ8dnORtWZEr9uIKZyEaNAsy4Rq7blZgSsMc4kGKAs7
 mBV7RrsFOI8aigkWNo7yiXQwBNXxKnDwZ9U/vs3p4I3YIgNRu39rRj0/mhCzqdHe++1EWjX42Jm
 CzqW22SnYnSJI3Jpn0Sa0cv4Ml9ZQW9oz37P7/GLygSloEmDw7tzJZmMdvpAtsCJWdb163mJZ7J
 X9QZGzmcz/XSjDs9/9w==
X-Proofpoint-ORIG-GUID: -F75HwY6R3EF9N4GtP3zk1OJ0ImvQzZB
X-Proofpoint-GUID: -F75HwY6R3EF9N4GtP3zk1OJ0ImvQzZB
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b178c40 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=6Pt1XdrthJ013FYkzXMA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxOCBTYWx0ZWRfX1rQtrmps/I2Q
 1VZ4i8IeOGxL8ekzc2znZdwRwm73BGVb0GETZiDTbT1N/63VdyymLYe6qvc6kPKRukpoXDbWy4+
 F7/4IpJg9ZK7oAVkaAYy6QeYPyIEuO8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080018

Add reset entries for the UNIPHY0, UNIPHY1, and UNIPHY2 XPCS blocks.
These resets are required by the NSS block for proper operation.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-ipq5210.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/qcom/gcc-ipq5210.c b/drivers/clk/qcom/gcc-ipq5210.c
index 76adfa8bf2ad..d15bcfff1759 100644
--- a/drivers/clk/qcom/gcc-ipq5210.c
+++ b/drivers/clk/qcom/gcc-ipq5210.c
@@ -2601,6 +2601,9 @@ static const struct qcom_reset_map gcc_ipq5210_resets[] = {
 	[GCC_USB3PHY_0_PHY_BCR] = { 0x2c070 },
 	[GCC_USB_BCR] = { 0x2c000 },
 	[GCC_QDSS_BCR] = { 0x2d000 },
+	[GCC_UNIPHY0_XPCS_ARES] = { 0x17050, 2 },
+	[GCC_UNIPHY1_XPCS_ARES] = { 0x17060, 2 },
+	[GCC_UNIPHY2_XPCS_ARES] = { 0x17070, 2 },
 };
 
 static const struct of_device_id gcc_ipq5210_match_table[] = {

-- 
2.34.1

