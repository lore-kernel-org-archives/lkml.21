Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799849;
	b=gHiY8p0cKr2JWtCgLlb1ag2SaAjU8TfWhhdvUFBQ+T5UAhRf5MoeqYnuuvCjklpHoX4Y
	 mGFRZvke4sv/nvyZv903DKo/E4Y1Nb/yovc1RBYp01Br2MoJC6WYk0jVOEMOzqL7rIynN
	 Igmygz/E5Mv50iFl52F8bh3pdZuuMCQc9sdX/75bMsJbCkcheJE8JDttgVuPpf9Ixi0qq
	 /AH4ZVPgULkhoVJRU6ZSaYHZiBygAntP3FX04IHTLN9exfznapYf6iS63rbFhFL0iijWo
	 5WvsjhQ6iEC1+U5NBPNgSfHPgKQhILI7Y7vwfpFRtUnMJ2MTaS0A7oEa2dKsa6S3oiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ez+ejKoa98McFBh0fNPKVQL1lf2+DBkMHU3DlQ6f5PA=;
	b=xeMUrShQ6ilL5c72fKE3A0B2+pi57ILvvA61bTBhXgRBmaWVVJ0sw0JQR2Cu6aPflQCW
	 n0/f9iU095/3eo3UiwbJ3ahS6U9C8dJB6bLW+4liqDmVO4dDCRzec/brfCyBsxyt9bzoA
	 EED+AjFFFDbMlZuQP9NcxlaY27AXugiGJJ+xVzSuEqn9aAtcCnhtsbmvX9rzfnRndFOh0
	 hSU911IO7DY1hQxp8iOrP//67mVC++sdd7rO/64XTmKSHjrn6PawBRR5l5QYBxo8mHgim
	 UCA5Jk4Nolki0+FvhhnfokCiF1hkBVWnRO0BsBYgQxlRNdOaPWxwTHLkAt7UwXWXIDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BPk4fYAz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MPrHVI6U;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA54606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FA54606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BPk4fYAz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MPrHVI6U
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94Libj1910757
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 07:04:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ez+ejKoa98McFBh0fNPKVQL1lf2+DBkMHU3DlQ6f5PA=; b=BPk4fYAzbKeM6wFy
	c4p1OX/O+SF7UyT1OE5VYAmzULdpfhV+tLYThnEPH/toFNpyru3xr4iILbqnrAPV
	3/3hv57oF9A/lBr+6cs+K6mOo4zU50bjwEES7UjMYbNezPTICIeFeLy5SLhMxWJ/
	FnKkMyLD1WphTFM/NKcibK0JzLBX8TR7W9DA2HxcbLOKm9x9LAqfGIjxvz6Y9m6H
	3M87fALn4zW2HMwzF+zX0JHo2kXYKZV46ZZ6zHAiqex831i4KLjRTkg4eYn/L99X
	tgaur2RxanRCMzOS7YefO8fbT8VLS1t4LbvfHxqCWF589wj4HcjHY7anjAgEvl4q
	vSXrMA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf223vh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:04:07 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3425098ae4bso1893896eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796799847; x=1797404647; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ez+ejKoa98McFBh0fNPKVQL1lf2+DBkMHU3DlQ6f5PA=;
        b=MPrHVI6UDUAjtuBtqYatWVAFIzyUrm1pQ32SnjxGtH46DehxuCsYd0EzE5vAHiFZ6G
         TCqjmoa6aG4r7bitnXAdxcv3pvLbk7TQsqnBsWF9Pe5l8bmmFq8eXrnvFg8+1E/5YUkt
         4QcYI2LZ9vhc/Gi05SD5P9SPDGI3T8VWnAT2MmEI4sJujLtuv88bdNJ9og9Gb1dCziTm
         R6XzhwqHfzNrKP+dmF+Upm1amC5Qqw9JlqiaEVXwWySphQFgKDL+mY8mRdiuk8cqUiM8
         wvFJsTHUpMsufZCfCMeEW9Ef/1M9lm8Z9q4KnKv2ZD0H8kAitJi0ljx1X6w2yoFkDoeb
         Bzng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799847; x=1797404647;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ez+ejKoa98McFBh0fNPKVQL1lf2+DBkMHU3DlQ6f5PA=;
        b=VbXOGzAYMHA0z9v3jLLu41Glf6CSzfYIOljIEplERfShQwbhJ871MTPyAvnrwimME5
         s96GOCQD2Ovi9Hx2jXdoC6nB22wWy9+79zCsysInM9HTvY4P6sqsZH1mz9Ewh0LFGSI/
         3clfD+RrqKSy5IDUAi86abYItfwSxQR6rWlC0zRax2CGgVNvF8bR9u7hcE26HRRDWd/N
         DkLIN6SuNfzFEq0YRrLx19JvRdLot6nrj55K1VG6+E3oPzb+Y0wi9uSQz3OcWFEPGtko
         IyObDGLfo/EGy1u0g/sXCcWrVdm21GMgPSBZR1YI6Cef6mKfH4suvPy7umTQiufVceRP
         +vVQ==
X-Forwarded-Encrypted: i=1; AL+hErEnerGimB4Fvgy9drHBSy+5RUok8CrCS4BkwzbtMkWSaGdPgQBF41duld7PiVf6eds9ZK5G96KCtxiB4CM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bJ5Icnn5PKQYN2xkU5d3byy0Xa/t0XLCM69q9Rnv6eElW4H2S
	NtKhVcjqnIL33tDW9qfbUJxDkojVS3m/g/O941hwZiZ7knAdV5mqeztC5+ZgYEUONNjRj+3LP5a
	n5X2wQK1h5wA/W0bKg2zx0nKcDePTNbC5l3LhEyQsRqCMgzJ3JFoYUM6H3tdk7CVhxnE=
X-Gm-Gg: AZFdTZex8GRq/GFQj6ya20EVHE3TiPKpdlG+IAyX8ge1PvF/kVjXkNJKe7H1A2fGZO1
	oizU4weGQSrnQb6grx7wRUi879PCIK1yAukb+yuYWiviTiIlvV4KK+DZJ2XIWu7FjW2a99Bvbs7
	ist72SLDupg8NhSZeyO7AmeYbNSHq3q4UWyAUb3OQiNl4MMjtxfwIbxD5LCq27R/pYKkh3LrYOb
	wz/8VcNyF12LExklsTlM+arEWXBJyk9+Cb+ihJV+b/1w9qCWVvpgZWxfUV0SooZH02wX0ufJ7tS
	Fy3oA8KhPUcpgA0BhCF4y/rhvgwwvty6wiTWoJan9AJR9bL8uQvCOFeANA+NrqinWwLN39yKY57
	l4aelpeZt/slfy9h+oYjH5wJX+ClYICaMOGTgEbj7IlMuU6nqBAx+JU/Kg6daaA3YAhzJdVKQWN
	6XttYpdWto4Q==
X-Received: by 2002:a05:7023:a56:20b0:13c:f65c:d5b5 with SMTP id a92af1059eb24-1b5f37e1f04mr3924916c88.3.1796799847165;
        Tue, 08 Dec 2026 23:04:07 -0800 (PST)
X-Received: by 2002:a05:7023:a56:20b0:13c:f65c:d5b5 with SMTP id a92af1059eb24-1b5f37e1f04mr3924889c88.3.1796799846715;
        Tue, 08 Dec 2026 23:04:06 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm4812425c88.1.2026.12.08.23.04.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:04:06 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 12:33:43 +0530
Subject: [PATCH v3 1/3] scsi: ufs: ufs-qcom: Add specified gear support for
 multi gear scaling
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
Message-Id: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-1-8811e1b91326@oss.qualcomm.com>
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
        Ziqi Chen <ziqi.chen@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: J_2n6WDVqpr595b-S9WtF04NwynibFtj
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b18fd67 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=YzorNPvUMMs_jl1oJJoA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: J_2n6WDVqpr595b-S9WtF04NwynibFtj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfXxW7NYdWlbO1S
 1rrYRWVOd7tA/3RxtIClb6rm6liDW9OiqpRCOM4SUKaZ9xPSAxOHTOql0fqI/cH90AZn6AluEKD
 Qi6lXS6456H5iFWJF2yh8r13pvtsWPG1iHj9G+zSokVQbDWVSd9zJDl1l4lhbKIoFe8tteM5PEP
 Em9um7b3fNcFTTp3+7Gv2LHnMpxwoCrBQGfJAs5zX8Yq4yag/oJAlUo4RzytKHy8kLrbJGuXNuL
 knY14+lJi63rNtj94zirURioiJ37jKqzpGBQ83gg/kf4Tmp0AltzNXy8fcaAqv2Lr1dLv7v0bC4
 OEZgJR9ovji3QX52RDGmjIEQNSLQsSSlRI8luXJh9OFGRuUmI6YABotCcRGCAVz5/Ij0vrpQheJ
 2eBZQu9/ZSD4sw7RyG8pcawU3987wI+BQeVQHSrZpEGUVev5tgFepagunb6UfjjF4WSIzzxDu6V
 F9gkHgmwHfVCxPkYZXA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX+FVk9sKB12QQ
 HJJW9iJ/Kp9h/N4akGNGSHJZVmRCeY1HElfxH4rUWMTXcnEg3lg2XzCCOEudoeIptXbMu6dh48/
 0Ah+4tsTXz6fvkf1gIdmxYNecPJ+pEU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090024

From: Ziqi Chen <ziqi.chen@oss.qualcomm.com>

The UFS clock frequency and gear speed do not necessarily have a strict
one-to-one correspondence on all platforms. Introduce a device tree
based configuration interface that allows specifying the HS gear
speed for each supported operating frequency via the "opp-level"
property in the OPP table. When this property is not configured, the
driver falls back to the default frequency-to-gear mapping table.

Signed-off-by: Ziqi Chen <ziqi.chen@oss.qualcomm.com>
Signed-off-by: Nitin Rawat <nitin.rawat@oss.qualcomm.com>
Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
---
 drivers/ufs/host/ufs-qcom.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index 6afb8498b8c2..472cc4e63932 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -2506,7 +2506,7 @@ static unsigned long ufs_qcom_opp_freq_to_clk_freq(struct ufs_hba *hba,
 	bool found = false;
 
 	opp = dev_pm_opp_find_freq_exact_indexed(hba->dev, freq, 0, true);
-	if (IS_ERR(opp)) {
+	if (IS_ERR_OR_NULL(opp)) {
 		dev_err(hba->dev, "Failed to find OPP for exact frequency %lu\n", freq);
 		return 0;
 	}
@@ -2537,10 +2537,30 @@ static u32 ufs_qcom_freq_to_gear_speed(struct ufs_hba *hba, unsigned long freq)
 {
 	u32 gear = UFS_HS_DONT_CHANGE;
 	unsigned long unipro_freq;
+	struct dev_pm_opp *opp;
 
 	if (!hba->use_pm_opp)
 		return gear;
 
+	opp = dev_pm_opp_find_freq_exact_indexed(hba->dev, freq, 0, true);
+	if (IS_ERR_OR_NULL(opp)) {
+		dev_err(hba->dev, "Failed to find OPP for exact frequency %lu\n", freq);
+		return gear;
+	}
+
+	/* Get HS gear speed from 'opp-level' */
+	gear = dev_pm_opp_get_level(opp);
+	dev_pm_opp_put(opp);
+
+	/*
+	 * If opp-level is not configured in DT or the specified gear exceeds
+	 * the max supported gear, fall back to the frequency-to-gear table.
+	 */
+	if (gear != OPP_LEVEL_UNSET && gear <= hba->max_pwr_info.info.gear_rx)
+		return gear;
+
+	gear = UFS_HS_DONT_CHANGE;
+
 	unipro_freq = ufs_qcom_opp_freq_to_clk_freq(hba, freq, "core_clk_unipro");
 	switch (unipro_freq) {
 	case 403000000:

-- 
2.43.0

