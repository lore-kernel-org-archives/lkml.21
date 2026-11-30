Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074477;
	b=gsvW5r0akn1CopKlJ8TjxHrEoECBFEMNsC+6qdk8T5A7Nb3lMVcVln9e9SloidVMzFOw
	 I2A1FvNhe5jGsleefYuj1XU/b2hyPtgKdiK7f6/GCYsqZgUX+qZXaDr8WVINih5GenXrI
	 Q6CmdB30Uoeien78fTUqfVHecB+ThpM5DVJlMJbjv8Iu/rHX8KO/wE2El3GJR9tLg8FHq
	 xlg+b9PuL3sdWYjr8suC7DM3iISBORcLe8+ldOIxuhPn3cIjDDdj8AVuMP3FfUTu5NQCl
	 yW29LnEKRBvVqMimXsm6Q28siJ2MHWrSCcbFb1BjNrTtEgpnizSC57DkbRHM6n9r9gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074477;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=N1CS7dQEQ1nXJPldDP8CGgRWu7mKN/k0tkqKyzIGSEs=;
	b=IVt2p33sEXQb4ppULuUn3WyLGNeLp6HYqDoaMvH7v1dcsKK8jZvEfDRhTSti51kCLcg3
	 PxoYlIfxjDvim8SGRuB2v4mw+Eb07HJ9wdNixeipYlSOQQTfWsvD/KXJQqUmzINlXhMds
	 aHdAoGP/FOP99UuCBDFEkLcxeL7lZnZfrT8f7uAo1+gOoSuTd2u40Vh59TMvdezZbuT6U
	 hShuTFqG9aFsj/pcMv8GjnCpxcsUXSCTTbUEJQmD6pvcKjYgO4XPoblpQUzmDG+ZBF8Dk
	 z72tGy8ZDMPyt/uBSFSAjwe6blVXh7130FHjI560/cQYc0RVwJKABvAjp/v3DtIhMEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=auihmpyS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e0mtmlTN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9188C606A688
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9188C606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=auihmpyS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e0mtmlTN
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKqL1s3382000
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:34:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N1CS7dQEQ1nXJPldDP8CGgRWu7mKN/k0tkqKyzIGSEs=; b=auihmpySL+88vAJp
	Xa7a0UpoCEKtXL1PjmukUXFhuzulkZ3JBZ9vejtSFJb6mupdiF9XnPKMbM/qyLkV
	n60MBOC+nqBrStuHH0xUtDEDMB6VJdWGBy/LmVvU2Rh/CHF/25kAJO4qdn0QO2s3
	s40Mc02bbSPCoidQUMPiqETtsOWmqWSvXJYITUPr8Tquo7uIFRRTNyV1uQvY839j
	KfAPfj0Vzzy12BRfkcWlLMLtwYNoh9KDIQI0bRQLbksrQWFAzDj4b6Jy10ooUlZf
	8jAx2ViE6vPT72ZRNsSzXy98JqbxBUc+mklQGXhFCFrzj+nSSGRVKDNATqTtx+Od
	8P63Mw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793jqw5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:34:35 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso10848470eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074475; x=1796679275; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N1CS7dQEQ1nXJPldDP8CGgRWu7mKN/k0tkqKyzIGSEs=;
        b=e0mtmlTNzES/FSQ0sd3XIDnQJhUUoUHmRCyRzJbF7FPM46gS6di8AhFvDkKn9sryZr
         1PALOPHmc/hwh4tGuRP2d8S3xxaS0Td7Cw9dYD5qsWJiAi1ZWbNyv1BvDRBcyMc8OJx+
         F3csvhy5+SjK+edNLygEagvJyuoxUTnmc99MxEfYTAOhcsg87blyci9uPgiaKuHRpm0T
         e4JdVoG3MCoaZE9nK/5ogCWoAKWcj1HhuLRH4RX/V/XwSdFGgB1GppLsbwzGdl+7bUbz
         xiESeJ2mZwwQwpyyZ+fhd029j78v4chO34cNDjhVDNRyf2y7/yGOTP7jJi9k7MGdZYap
         vH6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074475; x=1796679275;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N1CS7dQEQ1nXJPldDP8CGgRWu7mKN/k0tkqKyzIGSEs=;
        b=Nt0xnLGhfmWA4y60cOOqLJ0kdPV6yX1N7jleOp3mQyeAD10LBUgynRsLOrjQI52Okd
         LqDsfLE5P0weq/iA4XpOtGCu27Ue3RrGjHT24USfjTcBy2SlVvsCutOXrxw0bSZjYQZF
         WgxLBGMC0GDaWP5+6YqOZdPmZZRhVn85LDy3uoT3GelWFLzJMOmRxdChD87BgufZbU3s
         4st6nZpVLLwxy7NTWUTmQ5BjFHlZ0VXv15V6zimKj0XulPF5pwC/vmvl61SRMjEiMurx
         YGY6I4xMAqOVzfYHPGhVHO/ASj+778dFgzUiS28mvI/CVxRj60wfmZogc6aWwUZyU2mA
         xSfQ==
X-Forwarded-Encrypted: i=1; AL+hErF1VgljgHvRMWR1zkAtHt+4Ak/KzpE+nZv2jKCyRuQP6FCkXfRj5rZmTIKRyO9tIrnxzh5TrdLjCnzkIC4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Q1XVL+5hxe+BhU1sOsdGGZFN3dGMSn9hdDsbd71lS/YwnjR0v
	A19CKvip/oNE3MRQ9fGGjm+lpCRY/6Ah2q3iq7xy2Fe+6UyXdZ0GaQK5KcV5Cau8tCXyOkr8IGt
	CPM9Y2irHEnwbQHF3HiWIeRl5l9QilkDTj+rfTHUuobbPustVfnSH1klAxzqtkUV0nxs=
X-Gm-Gg: AZFdTZdqa5JvSLPFQaMemNc6FzF/904mXOY1Y9z9TdoIWcvAjB9LQQcmJ13uTf0kiMt
	bgQgYoFtg/i936sYHJXbA1S2QGIFFI8ePi/keNBqrlKXyzov/jKx2mpQryrd9VgM9OJM8R5EHBF
	k/z8R5ZecIH1km7+B2lpt7veDN1sxn0lV8lvXpavEjeeqySIzYRuatJKCvcnfFFUUzyRYKgq9Cj
	m99GNr+3/hHi0zKM42/IXQV5p5eEr1ukVybzoaFLHGM2eZYIfa02XlUdmO5bc08F//nwj4eakqf
	mPPmesNRjaUGjk1Tu/ym1Zl3pnumIRMkZUTR5iVR4gyZRW+TiOPjeW9X8UmB1598+nbhng+Gi2y
	ipWfoZseb7H3oIFkuSEf5LXNCd8n7arITcUodjt3eViYXqgpcSdussPhUT5e4atIa9nrJYjOBK4
	+liSvjFk0g/w==
X-Received: by 2002:a05:7300:6da7:b0:384:5885:2f81 with SMTP id 5a478bee46e88-3856c0c7c06mr23202921eec.5.1796074474532;
        Mon, 30 Nov 2026 13:34:34 -0800 (PST)
X-Received: by 2002:a05:7300:6da7:b0:384:5885:2f81 with SMTP id 5a478bee46e88-3856c0c7c06mr23202886eec.5.1796074473988;
        Mon, 30 Nov 2026 13:34:33 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm26852218eec.12.2026.11.30.13.34.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:34:33 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:03:57 +0530
Subject: [PATCH v8 2/9] ASoC: qcom: lpass-macro-common: Add missing v2.9
 version string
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
Message-Id: <20261201-add_shikra_support-v8-2-5e56d0ad3810@oss.qualcomm.com>
References: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
In-Reply-To: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074455; l=1112;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=SZb8f4y+c8VKXAmObSVzyBxPR3uylj62lbyHSZIa09Q=;
 b=Pr2xK4DPYvrLC++QyBsKE9SL+xPn61YJaXGae0xOJLbFmMdBMBtrwxNFD2CvsElgTePZ8bPHQ
 DFE6Xystdd3BktvGnMIb+Y88dTKzvcKRUfPPD8iKPoyp9JDznek6UVK
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX9JsrDD2SZkab
 45SfbOH5UNDkYGWWziO1GUvl4kckr+5iB0LxMvTlWJvTLmuSzOogAMLwQZL2hX7g9ijRcYJcUhs
 Ku1ZrX/HrBGvmbHa2jhPzmzA/mtw/4U=
X-Proofpoint-ORIG-GUID: 9EckNyuyXLCb9Z6svUT-xTqyiRsfLsBQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX0lBzb74/Risw
 c8P7CsIUmgEzpFlXz+kcn6cpD71ZpavT/1umKlyweb6sRrhDWc10qtXwyXLbxMQT67cy/Ha84rQ
 4AgZDSu3D2xaBdVl6JqR13F0zPMhkFYn94zZIJnUgIl6jk+QnQW0mw1YB2aA4nxWLjmULtOcJdq
 uaBLHO59yHcJplHQFWd9Ay+sojEdUYdqA8tslLLcXtJHaFBEg7IKSZznJx77xx0fpgLa2Mp+9hC
 vGuMGF7Iiglw9vUJjPUSdci4V9KVj40/B4GTg0Dcq8sTJJK4McxuwoivWsUPZqiMT/eAmx8nUo4
 uiP4y5UU5mQuck8RtgLZ8NzDuW05SKOTJWEqlx1Fql3FckhduGd0vSilUmBcfCPRNxVNTtu6lSK
 Scy0mZVAYSsLen8O9ar5KMzrVAYqt47iTj5Te4+Yl/ybcf32AvG9Yi0kCpgP2DCnEJKZEGLF8Kb
 qIGnU0w30DwpiGt+Yuw==
X-Proofpoint-GUID: 9EckNyuyXLCb9Z6svUT-xTqyiRsfLsBQ
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0debeb cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=nrwinYagBEXx2xsFsuYA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

LPASS_CODEC_VERSION_2_9 is detected by lpass-va-macro.c and consumed by
lpass-wsa-macro.c, but lpass_macro_get_codec_version_string() never
learned about it, so the probe log reports "LPASS Codec Version NA" on
those parts.

Add the missing case.

Reviewed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Fixes: c73e2c5672da ("ASoC: codecs: lpass-macro: add Codec version 2.9")
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 sound/soc/codecs/lpass-macro-common.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/codecs/lpass-macro-common.h b/sound/soc/codecs/lpass-macro-common.h
index 10ad682019fa..573b2145e1c4 100644
--- a/sound/soc/codecs/lpass-macro-common.h
+++ b/sound/soc/codecs/lpass-macro-common.h
@@ -68,6 +68,8 @@ static inline const char *lpass_macro_get_codec_version_string(int version)
 		return "v2.7";
 	case LPASS_CODEC_VERSION_2_8:
 		return "v2.8";
+	case LPASS_CODEC_VERSION_2_9:
+		return "v2.9";
 	default:
 		break;
 	}

-- 
2.34.1

