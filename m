Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799856;
	b=D1u+2xSthLth6E7Zl6wnm/1WIWGpoF+Gdtyt4XDipcZ/nRtDt+6tH2FXRlk3dTwA1O6N
	 45+iGGMxJyfsuqyGnLbXwegKuSO4bhzXgkeMzN+R6V7trjg3j0sFViS19NHQTK7O6i5AO
	 RjF0fgKZimVAgSHdqUGzfAiWwGJ3nd8k2vXItd9q4QA6S7RFPJ9cYGZFD+2HzijN4j9Lh
	 NedGca6qJwcwhnmAwUOckpsTrOvjq7fdCMd5kriU978Q5d+uBZMr+Elebz+3NvrtKJz2b
	 KMvKNKMJsCDbZMGQlmcXLkY7ByS6WwVN0VKHxCvR6Wjf4u66m9ToxnJtp6tZ4t2xY8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799856;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=;
	b=NzGF7OCetfVq8VyflbJRVINtR7jzn/afinh6PuGj+PGGWDJgPLzDwB7di+VLiEtw1bU0
	 glUCMEqogdSVQEuDUOhnG6dCbH7NYmUH2VZv6v2M5jjPj++qSKIZBfrUSy7S3cv13f3wU
	 QSfstFSd2N7L/GAJRH/WvrGCVdMrBpiu56zYk+GAw8DdcD8Xomi6gY/kWgsOTLIbImRQU
	 Q00Sjg8O2Qt4Sfp8ZNek6vLpID1QGyZ9ipEJj+cmT77yyq2Qb1iyjN8uP01e8zWQnXCt/
	 4haCIqxfXpc44RDutNLSTG3GWP2vZKPvXf+BjZffiAlEhuNdWkbmiYyNcB7hHoAU6KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=koVXc0fG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KJovHQpM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D84B606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D84B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=koVXc0fG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KJovHQpM
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B90EhZI2291810
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 07:04:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=; b=koVXc0fGGwk4OokK
	MAcnD5oOT6OHzWs1kj0jWmrQbHDgkiFqnyCjcckdfNw33lIdzOB+CiVDXHQGs9wy
	g2SDqXyKsFa1F+yf/b8X+l/qiTwt0FZpjVZ4wcCsqb6nz6VRwgyyMjXikOA6OXyG
	dhbm5/tV0GuzwELyXVDazyO0nMotcNzS8M481uXMua7FQ2sCS0Z7GRjAe26UlhQK
	Rw/1EOmX0+CxLlnFslpXMyt4aGaRKMV34KweomDNeMpwSBcmSjbs2louywT1Vzh0
	A5Ghyyi70VkAZ8w/4MW9C2MClyaVmrHgllkOj2LcbpgxG8AIm5+wBHINm/diB+J+
	FcrKHw==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9a97xt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:04:13 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5ebd4f4so1741302c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:04:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796799852; x=1797404652; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=;
        b=KJovHQpMDBdDjckIZahb+afvKGI7PgUcsJVLhsrToWKAIMNzGt9nkrgkFmWSqzetyP
         XJlJx9+RHWiuYRr7ZWjrVtfUNjHbAoBuqOYNO4nd7Ej2BXvtf8Eiojdsk1aQa5dj5VLN
         yfUugxsYbxm0bH4KGeHjSEnvtxjTOadY3a/DIdkxDHznVUkOHD0rNTrVe+8Ky2PXujXQ
         /4yeewpAwpXh218eesZn+qv7qCf5VLVGSxXP6uPXv6M55gaSfbYamjkihgTiAiTyq9ve
         KNy5X14sl1wo3xkNvXCGAysELtKJfEGa3n/v7oOLGWxxYyu6JPplCKghDwInkzABQwwR
         R2oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799852; x=1797404652;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=;
        b=rUcvE9/c6a2lw8vSZMVoIvp//debJ33xKywCpudjaX9wCQnsr2vrhe2cEOkINpXou9
         Uunxhxh6jlFqIhS42QZ2AOq3+bLWsOwnRN9e4raXGeqk5RzAZSO/Tfu7KBzQnlIUzfAu
         4x7mPRdVF4UGKK3eVLzg9mU/fTnIay12sybAzcvj0jpIInTQZADPEA7IAN2lNbAA1SFn
         jq644DM29ok6cL+OwD3E3G/4VB4UwfjF4wbqwKNgy4sQHiQPe9dWKEXMndlD6NjjVpPP
         jJFmRbtYq87hHAIwJeKkLgkNeIFQhGKIHDs3WN3HlPrg+wVg+R1TxnY+IGVsp5CDGvZZ
         TQmA==
X-Forwarded-Encrypted: i=1; AL+hErGqEzOBh7l6tFzGqyslYskVDcVQ2N3zNizNuSk85rdSuxohgbb9pZ5l7lJ68EqidsGPV5+ak28Dq8LRqHc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oRiNSEq3tLUlr/VcDhSeU8UXlvJxR5v9xqZAFQBhlQY5XalMk
	mCE5H6VM5fPIMDuiO9fzUQZl4Fr6QQMpY/peseZuN59/E2m3ltZ4wBDQJHcwf76r8uwwdqtR9Pe
	cHxAkMcceEuG0XXtu6DGPZ6nEjvD62WYHAV/a0kHoIFL9dPxCeR/E+IQiFpSjGrrPIXo=
X-Gm-Gg: AZFdTZcDYaET0UyOw8NEoKZf69QA2mi+Z+yAbFfId6M9rxLDWBJ8SuiiWqXGrjDNDOI
	p1Wee0OhRPrUdTzeZx3VBbXnEUYVEkqopoGkV5Rcrj+h60RcDi3m3OJOppKpnOBpIRiQsXFdYpV
	6MYULydfxYNi9M1R82vpUlE3x7azPT2CNiKsRSuB7FF7ch8NQ2K/34qfIitdiDjlEl4ajLS0neE
	/wT49/ugZHOOiP+LAvVlWpj9r8bmmexo7NfG0jDbbES2Du4bc7f+leUmn9PpbkHpvV9kiGsDeD/
	uEiFwwMtetdDDWZmLxcDaO4lRgXRK6+BqIHb91ntx4Gl5F9rpvXLKZzilF2Yy06TmKwz1HA7UqO
	lXZJ/9wuizVmDXN3ORKQyMc30UieYrKoJsH4bTptKc/5gu8BxmoKttU8Xu/eIvT36uyhuvnC7uv
	gpxp9G6YipWw==
X-Received: by 2002:a05:7023:a5b:20b0:1b4:caae:3324 with SMTP id a92af1059eb24-1b5fe84a71fmr1376600c88.21.1796799852276;
        Tue, 08 Dec 2026 23:04:12 -0800 (PST)
X-Received: by 2002:a05:7023:a5b:20b0:1b4:caae:3324 with SMTP id a92af1059eb24-1b5fe84a71fmr1376583c88.21.1796799851812;
        Tue, 08 Dec 2026 23:04:11 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm4812425c88.1.2026.12.08.23.04.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:04:11 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 12:33:44 +0530
Subject: [PATCH v3 2/3] arm64: dts: qcom: hamoa: Add opp-level for UFS gear
 speed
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
Message-Id: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-2-8811e1b91326@oss.qualcomm.com>
References: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-0-8811e1b91326@oss.qualcomm.com>
In-Reply-To: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-0-8811e1b91326@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Nitin Rawat <nitin.rawat@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org,
        Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b18fd6d cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=IWAy4dvJcaJ83IugCMUA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-ORIG-GUID: 4I4lEySSWhpvhdKuafiJ9R_4YrOEOpyU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfXyi1dHTNLUTZ2
 bB5yq2OBWMsjjG+pPlqS8vH/QnavsfJXIxhvCoxoNWZOR5GHmHAOJlMMrIYvyWocKd2pO7cT3hI
 cm2COposHhBQM21MctEU5pB0Hp0Ar7nBQ2136xQzqPnMzvkUz67RyHD0F+ex8YkNRAdcju3ieke
 wU1BE7DNcPzhAEU4NCTixsW8BiJxzhAFoAEAIAI9643gVVnhNhYGyvT20b5LHyVBfm03k39AN2r
 vRVIx8OX0hXPNDZcXNLsjOqsq1SGc+uRxB6rA8deD/AieF93QlYtDvqwpfkFca+eTnGII3wYQ5k
 o1hEtHKAOyOO4DnalilkaiCmDlECpl49Q2hgycxyZEnoG0pcxVFSRgyBRkZNvfX98xm1SxBuOmJ
 xuO0/4zAwan7ievp3K+pjE1998hpo4pYBfuxZHkq4P19zyjBswoN0Ul4DcLGJhrgVWirlKcwQUf
 gFh3UIaAnzVCz+Wl8qw==
X-Proofpoint-GUID: 4I4lEySSWhpvhdKuafiJ9R_4YrOEOpyU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX8hhH0BAhdac7
 Dpz3O3BPLq8AN3z88GMLctXCq4OU+Yoi+NDP6DVsgav1YhSNo6wOCl9fS0iwZkfwhyQ105facav
 y/FRSDkkob2NjQFhKJVhLAmvb9/hdJQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090024

Assign the appropriate UFS HS gear speed levels to each OPP frequency
entry in the device tree, enabling proper per-frequency gear
scaling (G1 at 75MHz, G3 at 150MHz, G5 at 300MHz).

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Nitin Rawat <nitin.rawat@oss.qualcomm.com>
Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 443c1a5c212d..71c8a428de51 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -3946,6 +3946,7 @@ opp-75000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>;
+					opp-level = <1>; /* HS-G1 */
 					required-opps = <&rpmhpd_opp_low_svs>;
 				};
 
@@ -3958,6 +3959,7 @@ opp-150000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>;
+					opp-level = <3>; /* HS-G3 */
 					required-opps = <&rpmhpd_opp_svs>;
 				};
 
@@ -3970,6 +3972,7 @@ opp-300000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>;
+					opp-level = <5>; /* HS-G5 */
 					required-opps = <&rpmhpd_opp_nom>;
 				};
 			};

-- 
2.43.0

