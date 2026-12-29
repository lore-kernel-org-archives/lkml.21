Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535775;
	b=tP8oUwWW7EsX5ff0M2M9keY3mmDx0ow5+7LMK6hxGCGYdzcyQl0Pforsi39/JkpW2WRv
	 cYF33Aanwara+1kDlsc4ggQcy+jvyLz3pWtH4Rm8WZJHyfCfVsYnHVqtRkvJe5JXaBR4T
	 /cYVNHcBDfVprH27brMNSBSToew+HEpko7rTpabXPDl14o184p0y248O42Lf6KMHC6cSt
	 hl06GivRWBMhwgadbDl3JMLzvV8ClGIaBdk1MB2bJSCWmrEYC2VGUHOKiiAdLYbOvUrro
	 xg+JVw2dUMXaks4kx0AqVu5uO4K4ODnbZwFyVFOjKk+rYpw19kBBjMVp17nB3/LOxsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535775;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v5yhnp7T8vTVwBxgpVeATe3F0uaSqzPqc6mDlS97Uiw=;
	b=TtgdIviV6+dQ2OPA5OCSNeiyLxhczuKvARPvIYizpkrBmsNbhANcD2Dqyn1hyc5KwF6p
	 dzTHPDDx4DP+Km3qFPLFRvxz2X95LLklGVnnwjKxibYkVk6i53g7depZ0YGr3dzKi0m6c
	 2jC7+/C92kDanD6ddYnLl+aYHQPe4U1kbwIwJXPpvfqnLsaeerefxYyvigiLZzg9YRGta
	 df1CFYnZ3x+sqmk6TnKsFwcMZrOri8O0BJKhxT0bcCyv+Q0os6aHpXOHDQrn1w94D/FMG
	 ONlDx75MQoT9FrKrt6UClkaLg0aoR55K0hrBm9Oymbvqxk7UAygXlAC7mlleNtQ/Bug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XsdERcM+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kep9dBkH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCEB0606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCEB0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XsdERcM+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kep9dBkH
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7l0e7451668
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:16:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=v5yhnp7T8vTVwBxgpVeATe3F0uaSqzPqc6m
	DlS97Uiw=; b=XsdERcM+fAbivtNoM1S95kp9dGaLpEbt7r87sUSx0aQQzwe3nsW
	UrpClDEnQT7HLGmel3Yq3DPfOWdlazGw/OyPm0jIBkx6dZN0C7xrUqCMcTprb3e7
	J4a7jeBOn53HOjYAMYiuMYaHyw2lZgAYcOYotqIlUH538hF9KWxeq/A94eBXRUsv
	Rmn0HhBBpzs8hrnwefTyO/oRNHDe9AQsoO8rkpegN1Gk26lRSCwadDtTq5Ka+UF4
	hdHc3jJfYk1BGtpjX/Car3hU94GGJbci8SQ9M1KcAx0CdsHnAzIXz01m4fLWZp1P
	eW99ETCMuk8DnNGS7/H8uYHECFAFn0jLsSg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw58j6e6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:16:13 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5fdc87a66so9418635c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:16:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798535772; x=1799140572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v5yhnp7T8vTVwBxgpVeATe3F0uaSqzPqc6mDlS97Uiw=;
        b=Kep9dBkHn+D7Jzu7saBjm/Rml7FX3jkvAJTHR5aHfBtQcC/OyqboNcnaqo1pfQL/ZG
         SjmZYan02d3S9fgJIjDI8Gv5whN9+Re5V6AnWjwXAXNRIsaGercLYzK3Io+uNJLamrW0
         FJRLOQPbAKEGXvCro4ESmndA3JWmKXg/LSOETOIuvYlup405CH0ulCrFrKzrw+wxfGQf
         0e3EjyAwamGfb4tNcYWex3ZHieiUhIhpQ+8Ye+4oCBb+JvQwkrn8kqiKDQyBqN0RQb1q
         xJ5P1b41xca9gtXwwJ/HjvGzwq/f7mbdRA/nv9uuZcox/ol+DTqmnzJgDaBTrNAghRMY
         YHvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798535772; x=1799140572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v5yhnp7T8vTVwBxgpVeATe3F0uaSqzPqc6mDlS97Uiw=;
        b=xWXrCe5CjI3zsijazmr4v9QxU0orvZB1wrk0lflIM7PNlp6+4KKOqA9VjZV8Vap7Lj
         VSfVHRaRfQF1o09nksLv5ZxZUzvgy1LOqCTqnx3E4ypRi/inzq1i+vJLxxESQqUUYtao
         FXUnsdUmGAImwPy9p2Cud6ibg6lUd5TRZU2H20s/jIpvM8OEZFs+kDcYw1rIcofyntwu
         PL5k8NAkhlREyzkOiZ+WG/5nunuGN4B3kJOZ/apxvHdpvcdG/MLRnP+FKd8Zi+nZyVzp
         WjdGaN4aZceP+nSoNJ0Nam1cN+hDQuYE5QrJRhr/aQzKQv3j+NW1ZgMYIQv2DdsdqeFI
         jZJQ==
X-Forwarded-Encrypted: i=1; AL+hErHydE6pMcDU+Z9bdCY0L48DgYjv0q2ThAmdpbPDphCFcHydS28uwRkWzjbHW31DThjuDTwstgTsSfITJ2U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmHUqERLKA7yAiLfDvsVAJLt4zkFM34FjG/MkYyW7biDjozhPs
	y04ndZHHvocP1sW5QzVCQEe3uiLMw5o0/fi7YQPDZcyNQvBEHJzt1YA9MQSfHqC0qdqC9JUmLAQ
	mMbhdNNHU5vAn5kcObAC48jBE52k5kSAvBazC+1NrL1oMXGuPWfL5vjUi4Ae1Ks2jzM4=
X-Gm-Gg: AZFdTZdTtVofo8yGBjGGozyzLGJaudHW4ITnbgcVrhl83ktVNIUPnRQZ8eI7gYtBBmz
	fity5okD214i2XHH7bS4FpjEFPKQIFGlQH6aCvVpnnhjnFZtpm6ydKuJChU2qR3UTZq//5YGSi5
	TM1Bxdef7ndSDDO3uHakQmB4RbenVJzca9s7ekUME7F1Jd0dxxn7fWnYjag1W2d1+Zs96+YPPBL
	xxNjhCOJoWX7CBMbHNGEI1BluZGHHP1u+vOxmA+ndScbnEtV8l3HkOFYuiOnuiYGOfAd8tqmVSm
	SAoGy2ZVPWVqibQ4dmpiVtEFAdAJJhGTU8r9A/d6PJhFsYFvYI+Ji+ROBFcMm1Haq8iddR2sbrO
	wW9483nF3LQUh9Cqy/j4luc86Nry/iBcuCQ6542ElyFBfEBV4j2X5HTzb+/zRyszHDXz8cZoAlZ
	E6UTJivHElPcBPXrSqufnqoyxNaYFDzbpdEvmh8WADRoqd
X-Received: by 2002:a05:7022:b192:20b0:1b0:4272:4282 with SMTP id a92af1059eb24-1c9b7db2b97mr23922320c88.17.1798535772336;
        Tue, 29 Dec 2026 01:16:12 -0800 (PST)
X-Received: by 2002:a05:7022:b192:20b0:1b0:4272:4282 with SMTP id a92af1059eb24-1c9b7db2b97mr23922292c88.17.1798535771858;
        Tue, 29 Dec 2026 01:16:11 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm79250232c88.4.2026.12.29.01.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:16:11 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH] arm64: defconfig: Enable Arm FF-A transport
Date: Tue, 29 Dec 2026 17:16:02 +0800
Message-ID: <20261229091602.2045780-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-GUID: zJTC9qBRcANFi_RB5SJsBjdEGp_fVhrM
X-Proofpoint-ORIG-GUID: zJTC9qBRcANFi_RB5SJsBjdEGp_fVhrM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAzNiBTYWx0ZWRfX3X4OA18Md8Vu
 ZGHGbEc9LX0WBqpzi2O3lmWxYcoJuCVpy4fQE5jXboNjw6sqDvEJYzE+TwPubgZ897czbwqjHcd
 jvHyEkQRAYPMonC+KPLxUims4Kr5vzeuXUtMaMJb5efl5YVf9+H3kRZ6Jcr7VQoXf9H5swzlY/X
 UE1vh+k64XnQtdhFIzHUtUUjZjzhFcxB9JNu+PosM2CVHkUhJ45uS3Ljedt5vDq2rE47mR0mnB2
 xx3zVFk457ta+H4Ro1os+9xeVNWm11I25qP2U5X/NpZKFq+opJ4DPkiky6mQJ+Ov6QEtkjjSw5e
 8zekeZV04IOFdVJkFmM/nSHnBjm307NVJtzkq2bUk3TeXX3LEl6SCRKy5KO2c+jtA94G7tuBG3u
 x0bM/yCZaumNFIZRIlm4HkZuLZECNe4qb/5HSn5fUbMmY3oyCtyAhLvVsG3hckq6oyHYltycSDI
 CnM1aY5r1KCRsnfYSZg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAzNiBTYWx0ZWRfX1QBYwHj5s5Cz
 i+6/FwEEexwgsbXv2/Xe4Gotj5KfQJNvXiHG5cjH7VEzX3HQavmzwa2h05OBfYJnMRJiPd8vzf8
 P800+dlyh80Jf/mhlqcYTQOITyefrhc=
X-Authority-Analysis: v=2.4 cv=U6YHnuru c=1 sm=1 tr=0 ts=6b337a5d cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=jVsha5wXaHL09qiK6BkA:9 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 suspectscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290036

Open boot firmware on Qualcomm Nord now uses the Arm Firmware Framework
for A-profile (FF-A), and the Peripheral Authentication Service is
provided by OPTEE through the qcom_pas_tee backend rather than by legacy
SCM calls. Enable ARM_FFA_TRANSPORT as built-in, since OPTEE is built-in.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 2125a276d778..37999a7a63ae 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -264,6 +264,7 @@ CONFIG_HISILICON_LPC=y
 CONFIG_IMX_AIPSTZ=m
 CONFIG_TEGRA_ACONNECT=m
 CONFIG_MHI_BUS_PCI_GENERIC=m
+CONFIG_ARM_FFA_TRANSPORT=y
 CONFIG_ARM_SCMI_PROTOCOL=y
 CONFIG_ARM_SCPI_PROTOCOL=y
 CONFIG_RASPBERRYPI_FIRMWARE=y
-- 
2.43.0

