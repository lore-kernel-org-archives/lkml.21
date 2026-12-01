Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124313;
	b=TbPg5SoaKoTE/KM0+KXuAXCY6wHSMbPeVLt11TFQqCzDtTpeZeO56Iu7l2cr1Wp35Pzx
	 yjDTjkW9tbOKeXnkknZ8JUSjbHm4arYocPF9uKKj8gWGp1iMhJo9RgOWGvcVF4lTFFAw9
	 23REtmF5jYlEWshCrseU3rPZpORNOmLXBNnH1vtY5pdVUeCfHdiiZIgx/sjrOfN3rx3up
	 G+B3E33X0GDYuMqtEcyWUX8Uo5nrktZyeCiDj5fI4pVwbVyq07jEcvHG+vXG6hHZ/hImc
	 okYB4lWVIhP4Ry2eHKdk9Bcki5QRZ0iitLVkZlQJ1vmlBhI+NGdh5FZQbOKUTZvuBPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124313;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=p5wXt0CeGc0A5KVEWAkUeoK0me5JJICQqG38/NfES5E=;
	b=KcYBwAlsEVd1ccAYxLunWD49Ei1UbeIi8kIAk4+LYZCZfiK6Zy81h+X8vPeroVO6xFkd
	 fMgQanXbpByWWdjCwyFS99GMmzhdva4d8rI7KD2Q/ixD+/CHjAcjzj+z1xRlYT7LHlNnt
	 130y7yg578TahBobPB2l8t63fPOyhE7Wjhd4ee9yBu5hlJJn0EwPIAuookQpnSsRJcgPS
	 CD3ETaYV7kzNb4QXCRWr3s41GJrtLN5sUQ7hMh6PfgtU2R6PtXek7JrbrDadFlrlW16PR
	 36BTrJlKRMJ9m1G/Krinw06fylAaA3q52m2TooGiZH0PukCR/eHQjKdw33P2XtDo+Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D4agmeEK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EFtwIJzZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907B3606A32E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 907B3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D4agmeEK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EFtwIJzZ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQA0f1722825
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 11:25:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p5wXt0CeGc0A5KVEWAkUeoK0me5JJICQqG38/NfES5E=; b=D4agmeEKWq9tcu79
	eAp///+oJjdYouJCC7fvLVYYl8WD8t2nm6MaqeeiOoIPFDJOBLFdCJOir7NIL+Tj
	oTJYB93KpsUve2eyHTtft0/ePIXtVifWMCiwctwBIvp0gM7TrqNJzIJvpJQkFICJ
	3kobyszs6sP1JD2G/5/M0Uce2VX/uY52BBU7gI/PjmSWr+r2TDgAtMSdLF4/Ub1k
	7D5VAQRPVHTEMjACDxmVOjUd6Joq60C9I9Cdjtwsu+xRfGm1mYfJ98khJCOlJzmK
	5miAujAnL3AqfLMiZd+7P6xT/efeDmXTjcjvKks+ySzmty6wNyZTIYJBsy6UMM4H
	X5Iqww==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadh588-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:25:11 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93909014c85so315933185a.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796124311; x=1796729111; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p5wXt0CeGc0A5KVEWAkUeoK0me5JJICQqG38/NfES5E=;
        b=EFtwIJzZJ7TiUAxYGaNBXrx4u5GreiPu2fFyHvyV93L0olub9EtRxcU4XJCoozVdhd
         4ZgIxz6eWZxt9uUED4TwU7LcM5FPQQhziOWsfFcgZYxf+LY7gDQvdbpKF+U0Uvi2VeFI
         SefsWytU4vDeLKFOX1tZR4WxIkxADl7Epzn+EbfTMk4lz9QLYV7x5Jr6CdBPmb3Cghjr
         eV2hsp9YysA337AXyJIJD4lATZSEnfwhVTRp1KixGYEZACfeRUydKo1Q6o/lYCalPZ+W
         1WyJuN3kVKWy7gYhU9pA5dz/dbik04WA8NrYEGLve36Qro1lyS7keNGTymn24RAJNCYV
         4TGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124311; x=1796729111;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p5wXt0CeGc0A5KVEWAkUeoK0me5JJICQqG38/NfES5E=;
        b=k91qmcpqpOr8ogKqVChkH4vdRdRLP/HRB8v/ZnNLwUzVgB/sHIvuZNTq/LLUxpQp2F
         RFMG/H1EYG27D0Qmbl9gGWPbuY705M+EwA1NyhpKtuk4eeHhJ7SiL2iHZQVmJ3hJA5eM
         z4kOxmX+9pkQpdDjtDJzRccwoZAnSWXvb3o6nfZLgh358Bm0A6is+VHsmqbuxXumT1kU
         b5dpQmtkPCzr/6E+sVAQlaDiMBqAlRJ6kRpV2zwQB2Kd0XVcq5s/1fa0oAD5QwKrC2/A
         YLdhS0HhO15uFZ0kc6ds92kmOiu5qmeirqHfgfMgzHlxosDoogo3ixBg747ykCDWN2p2
         gEsg==
X-Forwarded-Encrypted: i=1; AL+hErHJLBF1wuN6U+t5jeqTBKp3TTVQ4pn5+DYBpIaNC9qHeRgQROEY1a53y6XduTFgKZ3uBNzXERVMbTa8ixs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EliJHYqLKCfTKNXcVP1Y0HfIcYfV0FZ0xvmfOAb60ZxI9Qxw7
	mfG0yXGonKkMGjRur5iBdp2CZAqCNWyQBaz4kqVTnH7KEof2t9DAOeT9Mb1rhwzyhVCXuO8Lsol
	Cl5N28x9ZNCkcqCb0esB/tPwFO6cxT35QTt1+tJuMvBnrZ5XsEbf1Mz+WF/xxciD0/oo=
X-Gm-Gg: AZFdTZdOV1gbp6ehb4u7d33Znzx77rot9uNOrv011ISQsAtAqAThpn0h6AY2w2KHVc+
	+NdJHA8cvWbTzZTZypMlDEI6r3Vbnyi0ZYiccW3kKoRk6U7bS4s8NFRbp+79BIFAXWxDaAQxZxn
	Z0D0sMSFG91uWt+2ZgjSdeTtjK5LqpCI7q0dv2P4BlSHMLrV78rqgPPKOH8yVTaiReAhcea1XSy
	YRmp2zzYmxaYqnbfqPk2d58BqAslueTZqoj3Nw22Lt+atCGRh8+oyMbT0Hb94qFuj48DI86uNWX
	cm542D5L+PNhK2BE2R/vH1so5uapAWfiTqZn3fjmy8fc/kc9Ismd9JoBzCf34k8wilk4NQLlvbb
	bSkWj1kU9dWnQs2XCUbpVxEFqyYsiJNlWZJL+A7pHXqOfiky6d/jT/Ln9tBstkmy9R7n7vSjZPb
	CZBFqn6BK3Hefl
X-Received: by 2002:a05:620a:8386:b0:945:d22a:e82 with SMTP id af79cd13be357-949ba96e395mr6875588485a.27.1796124310714;
        Tue, 01 Dec 2026 03:25:10 -0800 (PST)
X-Received: by 2002:a05:620a:8386:b0:945:d22a:e82 with SMTP id af79cd13be357-949ba96e395mr6875584985a.27.1796124310304;
        Tue, 01 Dec 2026 03:25:10 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf62f7sm70135938f8f.13.2026.12.01.03.25.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 03:25:09 -0800 (PST)
Message-ID: <0e160ee3-86ba-4ec0-b296-f7e92031b921@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:25:08 +0200
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/8] media: camss: Define timestamp registers for
 csid-gen2
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261127-camss-hw-ts-v3-0-e4b6ad98ce9c@oss.qualcomm.com>
 <20261127-camss-hw-ts-v3-3-e4b6ad98ce9c@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261127-camss-hw-ts-v3-3-e4b6ad98ce9c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: vmlIAJHPxUilFBeuTbCptRwVn714R8UF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NSBTYWx0ZWRfXzVLjGos32fH1
 7JE0xpHm81us8akiljGndR5AGy1krBsJ7Y9qkJvq2fUbZbbynzoCPWwYsj6r9Ta7ACwQAAExAUE
 NSpurbV6Jxv+FbYUJmlX+nxh4urOxOTA5SU090Cx8O4MIxUC2QGvc3G36FDRql6L4OL9Viqfvfh
 mBQOMi5APwjlPYSbOYF5crONXTtd4jWIGMbTz6ADZ0bnvvK1vpOQ3fbf6sYY4FkDMB+A1Gk4M8q
 LB75BwEORoggJEytwGq35GOg01gFXxjT2jqDBKaTuFFUr1SSlotcG6USW3zTXCLBCIhZbBJ7z2x
 NfkE2eB+Li1o82/ALB+eCCuTWiMtxL965yco+MzIKqQ6V3Cyb3EGIemuFIUjTilV46pjO9a2ozO
 cp5MNTSgRu8SD4hun9HHZwYodM8QqhmKdoYA2AmzXC6OJkS9Kw/5sNR9sdh/mnZlTSU9/yw03n4
 iqHgRm8JIxyiq0BHd/A==
X-Proofpoint-ORIG-GUID: vmlIAJHPxUilFBeuTbCptRwVn714R8UF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NSBTYWx0ZWRfXx1c5dl1GKYi5
 C1efESgmvUV/lr1qs7uV54B0gFZqTiNIHi/KR9rRjy6FTUFlLHeQYmwp/+VMlzqyPL3P3qSQrb/
 Ub5lp+0WGgbRb13H7R72Rv6OX8Mj8C4=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0eae97 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=g1F079E_eVglbzH-1iIA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010045

Hi Bryan, Loic,

On 11/27/2026 6:11 PM, Loic Poulain wrote:
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> 
> Timestamp registers inside of the CSID block are available at different
> offsets from the CSID base depending on whether the CSID is lite or not.
> 
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss-csid-gen2.c | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen2.c b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
> index a351ac4b91728b981fe80e030fcb5ebfdab138b2..85e9eaf78df75f95d5f44f83b45dc7a3633401d0 100644
> --- a/drivers/media/platform/qcom/camss/camss-csid-gen2.c
> +++ b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
> @@ -121,6 +121,22 @@
>  							+ 0x100 * (rdi))
>  #define CSID_RDI_RPP_LINE_DROP_PERIOD(rdi)		((csid_is_lite(csid) ? 0x230 : 0x330)\
>  							+ 0x100 * (rdi))
> +#define CSID_RDI_TIMESTAMP_CURR0_SOF(rdi)		((csid_is_lite(csid) ? 0x290 : 0x390)\
> +							+ 0x100 * (rdi))
> +#define CSID_RDI_TIMESTAMP_CURR1_SOF(rdi)		((csid_is_lite(csid) ? 0x294 : 0x394)\
> +							+ 0x100 * (rdi))
> +#define CSID_RDI_TIMESTAMP_PREV0_SOF(rdi)		((csid_is_lite(csid) ? 0x298 : 0x398)\
> +							+ 0x100 * (rdi))
> +#define CSID_RDI_TIMESTAMP_PREV1_SOF(rdi)		((csid_is_lite(csid) ? 0x29C : 0x39C)\
> +							+ 0x100 * (rdi))
> +#define CSID_RDI_TIMESTAMP_CURR0_EOF(rdi)		((csid_is_lite(csid) ? 0x2A0 : 0x3A0)\
> +							+ 0x100 * (rdi))
> +#define CSID_RDI_TIMESTAMP_CURR1_EOF(rdi)		((csid_is_lite(csid) ? 0x2A4 : 0x3A4)\
> +							+ 0x100 * (rdi))
> +#define CSID_RDI_TIMESTAMP_PREV0_EOF(rdi)		((csid_is_lite(csid) ? 0x2A8 : 0x3A8)\
> +							+ 0x100 * (rdi))
> +#define CSID_RDI_TIMESTAMP_PREV1_EOF(rdi)		((csid_is_lite(csid) ? 0x2AC : 0x3AC)\
> +							+ 0x100 * (rdi))
>  
>  #define CSID_TPG_CTRL		0x600
>  #define		TPG_CTRL_TEST_EN		0
> 

Looks good to me.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

~Gjorgji

