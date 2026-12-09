Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810767;
	b=WYXNH5Aa+VcQuZFegwpgMOo6VR+I8Uw5KSlr76drrKIwt8/uJ7sAMJuu0R2fTy9auGN7
	 g9OpzXRHMW4HF2ecdYisoIlEY01EjWCOjZbcIUxvxB2SDB8QZlzknmrDZMsBCDfcTyeBa
	 PZqekJPUUMIcbDmHTHiNKcXiq9WdNu7Mutz9tL0GURMi3vZbRY4Nt9NjO18R+M8fymlgf
	 mCjTDUljiiHZ0diHEvQybkgDdHP29EILwtAWR1/UNJ6FWlMFxvZ8MouotUs61y9pYWVgW
	 XKcI8llgAzhvbeGsDfT4RIJ3d7d4BE4LehyPvtlMaouxdN+LUMSLAQIwJ5rZWyEV7Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810767;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=a8A7JF/YQQhX6FOx6doletRAG3CqwKoHw1S1tWJXDW4=;
	b=nZhdknajxTYEdXkwK9vXBBq5hDnzTGJg4P9g6HtSTYjDRZ+FChVphk9yzTx3abi5/p/a
	 2H/ZYi3nKalTb6bjZkQIX1FwPRGFZhJeUJBiej+EMyjFBWYfsHtJKXH/1/lbypMgKvSeW
	 AZqN3pW99Lajfg++hpv0dTxlZerqmcGgYnl5Rjknumj5hFD2rwP2fBN3Qa4dN9NhqI3aE
	 KAM4tH2FxyBSwiVQ2Oj/BfvTCmGa3Nag6nrUfv6CePmIoAq6T9vGocU6w43UwdgHVHtQN
	 VlvKsYHtMx/Yvmfbc72LXJX900W3pLFrvuBue80YIwuu9pvmniVM8QA4VbPYG9M4gew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FHPzVMog;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="M/5zHDqm";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F3E1606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:06:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F3E1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FHPzVMog;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M/5zHDqm
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aKwY568919
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 10:06:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	a8A7JF/YQQhX6FOx6doletRAG3CqwKoHw1S1tWJXDW4=; b=FHPzVMogq+mkWBKl
	7yjVmYDideIQYGQf+nEu9FsgQHNstKJeFbnAKQACVHp7ZaD5oBsjd8P+2hHlXdst
	+X0d52Jnnue8x2kpiNEbjZ1ic1bjrcznSYtSUrrvsMwe2gkWobby4g2PnU0yhvfE
	id64GtTYQ4MzF1wuuHD9JRXEJu53LYz5X/JNwsXQrPQ1dpZZOKI7mv6J2VO3+Mz3
	ULEY/A7NfYUJPiG/3VWUUcJsSlBDKhnRPyCqn6eSH9JilT/YS+JySwnJKoRDzkyw
	c9r+lJOmtWsMk1X5fL2Cn+Z1pP2mhY6UGY3aWq20lL7JRdI1X+GATV81rFHOF3n2
	KDX7bw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh2tmm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:06:06 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b539474efdso198071a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796810765; x=1797415565; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a8A7JF/YQQhX6FOx6doletRAG3CqwKoHw1S1tWJXDW4=;
        b=M/5zHDqmv+uydemzGFl6zlU0HnyIudYmIMBBHkv1uqjMxVuabR3e2DGk4Ltp/+u+MH
         PtsD3Ckl+hFB2Zib770LkaOtHw1APAlhQ8BPS3+RNAYneuF3yFwX/CuHtfDfFiD20f4K
         4btPW51T1JuXtKUgx0nfpDdYCPlMINmHfKCqFHb/2v8LDOHrKVpKOaC4HH7PXT1K6H3V
         vZI3LTDlL1h+Wbcr73NKhjxITUY9VNZ1NKHyI40sK9qbN/JtpUbajYkTRalFJxEHx/aJ
         7YGJA+LKOWZf0gfIUaDh8rsfKnNWwRKFpdt4dQt1GbPNF86UV1X3Yb+8DCD2y8RRR9oU
         rvIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810765; x=1797415565;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a8A7JF/YQQhX6FOx6doletRAG3CqwKoHw1S1tWJXDW4=;
        b=r28xmkME6lUxVLA+aSjcL0O0GiGBMsZ8wQqP7Q0/e5BjL6u+E2d22Bl3cOUvQ0WuF2
         g4xqCvtrYUBBZ92ODo3e30yTDEqP3gO5V0MIAjCnx9gs4ohaLNnasFZconJnotpEg2rw
         /vEdOTPJwz4roJbqASFPdiN3dpKP/UG7iUJV7s+JzpbOvpLyBSUxAn1Fa19FhltArZRF
         6bZDISLNUqC45YS5AXahbooNFINg6VzcAMP5fEjUX5GOCnulOwfnSqqK1eRDAVauslob
         9VLoOuvZEfgayH1ykK96AHlFIgGMDrZbo6t5KruaI3PLHECuRaDQ+fWbgcnOynusgkjA
         9Pog==
X-Forwarded-Encrypted: i=1; AL+hErFQXRdRnBTcrzF1vb0vs4f5KT9bFBFGynKS+7evpEr02eub/1yIuU+HpVUG/vPXjDlkVedqQTxfgHrGSjg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1XkfxcW4+aJfm/vEwXo3tZeQEuGU9o6p8dwbuY9NYMivifEXs
	Yd+l8dVy+TfsEKPqc9x5aaRYHvwgVK5okrIXpTe0KN8+3u4nFTdud490CZCdzqfWtWroYBiCnzZ
	yXSyYKQdu/pkZVSTr4ecNbxXLl+3YQdOITCsMblyJ14ayoxeRXISPygBBQy0gDT+AZ5A=
X-Gm-Gg: AZFdTZfJC58A4uCvxJUUs8ERjIainuh4b1pxkNUrq0q1Ph/VsH5elhpDivFUkcm0hH9
	ICkVhETG8i8IbShcjHaua+MutkRTS5a8a9tPrT3EHu6QvOsyLTFOidvubYHcvZRBQuoQ3qWRdR3
	fEC8VR9pspd3aWZPr6Fv3MaChrdJNa8Oy3Bh4R7JhiQpIdjn1EICz2DZQZT0z4ONfRK/Hci/Ota
	Ud3jUulwCSvSOQboIy7hXQ2+ykWHqd6YdK1uApF7Ng8P5u/L2nmNxmOBLy+niHKdwWhSRmRJrrI
	eYzQ8meBJmW85Qr8IlL1tem5hdRVQ78REGj9slyuJsz62FSloOrippFfdL29T+0tDcjZzXCpuVv
	ZHlwE1qjBSjYB7BcRhz6QdjGI2OzCWB+f/cOMBYD5G1WhoRDxmLyPXofOmDEyfZWxgqwGPWpV
X-Received: by 2002:a17:90b:1dcf:b0:3b3:bcc2:490 with SMTP id 98e67ed59e1d1-3b87f8e4a55mr1649434a91.1.1796810765064;
        Wed, 09 Dec 2026 02:06:05 -0800 (PST)
X-Received: by 2002:a17:90b:1dcf:b0:3b3:bcc2:490 with SMTP id 98e67ed59e1d1-3b87f8e4a55mr1649394a91.1.1796810764578;
        Wed, 09 Dec 2026 02:06:04 -0800 (PST)
Received: from [10.231.195.100] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8845fa47csm1526705a91.9.2026.12.09.02.06.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:06:04 -0800 (PST)
Message-ID: <8b84590f-037f-4320-bbb5-1570064d2530@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 18:05:59 +0800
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
Subject: Re: [PATCH] arm64: dts: qcom: glymur-crd: Use pcie-m2-e-connector for
 Wi-Fi/BT
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Zijun Hu <zijun_hu@icloud.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208-gly_cnss_dt-v1-1-c14a52af0a81@oss.qualcomm.com>
 <8a8944b0-c651-45dd-a63c-f171970edcf5@oss.qualcomm.com>
Content-Language: en-US
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
In-Reply-To: <8a8944b0-c651-45dd-a63c-f171970edcf5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNyBTYWx0ZWRfX/GKTy5rozXE2
 62ZrKsdLCWrOPNlAneheJlPNWMAYrMNBqhCiGfwqrClQEmTmIRPfeDWkdlr0VIKhIWFdWx+I1mB
 1x3nj2d3VlBTD+nmYcFrFgE64C2k5y0aU/B8w9YWEqSnukgeM4ShE1ua7TxWRXBvh+YIP4I+ygo
 kdX6k5X4Kpogwzkb2Qgi5PbwoE84h6XbYEGRXNOpt1Tp3lfwT+KUWeZM3EeWXPZNzELA4RJg5Rp
 4v3WFqhMVm4VPZyx/YbJkhd5wu7z55Jnu3NABP+jj+59CA+jRKPwKwam+w+ugIMdWugJakNuJ8R
 mN8J4XkPMtUpiWxnTlGEgRICouRSnUiuhIk0azoMDNNBjc54yu8zsLGQtrvVcW/KKNpvahZKR2f
 oINBvsVB9RRncqN+zouvvpvEdJe07bgxMKx2psN3dyUtymaCeAnaw3784uWck6qUyphCR1LP+o6
 uf4011MflyhRZ5Q1GLA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNyBTYWx0ZWRfX6tJNK1bOQq71
 4YhhZ6TtB1TlTk/wUJ26lyASEFcUVRicc0arsR70jeGvLJtO2QCEFdxSHVm73Z8YSo3hCdf7exk
 7/g9z1UGQgiNX3NPIdUSpoz8F+GDGCs=
X-Proofpoint-GUID: GmOb7bOgDLg0yJaPbHIDR_C8M9pQoJB3
X-Proofpoint-ORIG-GUID: GmOb7bOgDLg0yJaPbHIDR_C8M9pQoJB3
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b19280e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=qkkIkbpcUO1qd_x5zF8A:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090037

On 12/9/2026 6:00 PM, Konrad Dybcio wrote:
>> diff --git a/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi b/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi
>> new file mode 100644
>> index 000000000000..f1a689761993
>> --- /dev/null
>> +++ b/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi
>> @@ -0,0 +1,75 @@
>> +// SPDX-License-Identifier: BSD-3-Clause
>> +/*
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> + */
>> +
>> +/*
>> + * Glymur CRD and most of its derived boards attach Wi-Fi/BT through an M.2
>> + * Key E slot. Switch the DT configuration from the fixed "qcom,wcn*-pmu" to
>> + * the dedicated "pcie-m2-e-connector". Include this file if more types of
>> + * M.2 cards may be attached.
> I see why you'd want to do this, but let's just contain this to the
> CRD DTSI, as deleting and rewriting nodes like this is very fragile
> and the savings aren't great

will do it in v2.
thank you for code review.
