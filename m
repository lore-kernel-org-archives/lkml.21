Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798731077;
	b=4CIu1tDp6YUdSdi10L3MYg4jczJkFdvpiyKyLKLTvkWnedu9XYeVpftjCPrdyJpCfZxh
	 igSg3oKosTkQPf62PH+A+frZ1FcswuvUOr+6swNTI2U7xqiNy5BfpLZM9lwypxw8mpp+M
	 cumsolwY7hUw4BaRvtKznj+MzfhrqwdHRd9KbKcrJ4eP3UEE+Me9a2+Y3M56eJV94oZgp
	 BRg1kzY6/Uw9ETdVifNbMRbBY8xR12zt5U+Efcr6ceAH2kdb64wZlW6OXXpptRJsBVtnr
	 qKIWNVtXZ1MmTpRbxihgooXlFGDNTX0nOSHnHlQA0v1t8eEjUDNGyp/aUGcVxDR1jiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798731077;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wGAxoFkYkU9b3S5CodvXTRyIfKM0nOmT6nUlhrTeHe8=;
	b=2Rq3p58N2YXCsOgNDM8BDno9rsfu+IGJYZprpZGsyxOy7DCVTwuUNNwmeq14mYbVyVRw
	 7FHgMTWQucWR02QAfIOzJi9R2N7zLB3gH83vmNkDQPH51QbeaQQigHtHM+ReQjSiZG4Di
	 zI5HioeyPcxarEtejoEzGJTUO3PWkh0xCco9O8RlLDTd90ydqpU9D3VVXTXkgWxTMT2Q4
	 YcS6JHniqFmNV4G8d48UmqVCH/0rJKsuJq07WFcb8ArSMIp3BPOxb3xl5Gy6r09mXHtIo
	 rFUPL7CcvGDovs2vTKKC7utLsweVsKRUtg0zbNPk5waPK1LlqGO10HPP0UG/o4JS22w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IEiy1Aeh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gj+wDkn4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9B4606A685
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 15:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B9B4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IEiy1Aeh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gj+wDkn4
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCg23R1184708
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 15:31:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=wGAxoFkYkU9b3S5CodvXTRyI
	fKM0nOmT6nUlhrTeHe8=; b=IEiy1AehCFXtuyeyp1I9wfFI5eN+2zR35KaMDYDP
	PjsRpvA6jI7t011lUfuNQij1qJ6XMO1eYdvdMcIuWLBl4F8POecLJME5SaqczzsU
	4czrqadUSxbqvcmIsHSq9wmRuTsdX6TF1Su69YCgtgKJpQawyvyr6wsj0x25frE7
	QU43vrl0mcy/UDNt9flZ8DjEx1h67BW66Qvjst+h1mvKI2gEe52QxkOW70nuHGf1
	PZabQ+cw1sg6+pMtw/hyXkPOux8ETvxsjyPOBx2Vvw06IyTKsHIE0RPtIB1ta0Eq
	Rnf3zqq5VLzo6gV0Ksi2KX3WFb4oP/FY/FGgYpSylU99sQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwpkf0fcs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 15:31:15 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-91256a7b7b3so96607786d6.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 07:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798731075; x=1799335875; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wGAxoFkYkU9b3S5CodvXTRyIfKM0nOmT6nUlhrTeHe8=;
        b=gj+wDkn4t3Lo1P3kapwWq3rfSpv2xjpsOXji85KyzRmQnv1G0GNZMZIt4pULGhBHCA
         5dhiwa3rNz6awjjM1IIpegepl9LYH407VKAVjwd4CR1ybqxmUjZnnMm4OM5nzRj6ya2z
         dVQY1yJU7vrc4+7hrtt+gd8+pgW71eTpoT3eCBuBdNXpb4K98tm6p1dMPsHr4JsMQUnE
         LYNv6o1ZTKie6gs9JnIkYvMJp2OwNtH7UNV0dQNz3t45Xru1ZRRRCNiqoqHsKYW6ZBxx
         ALxE605Yt7DYUSnqNkPleblKST3Uvc5VkE4A0Ns7BUdNi1c0MPph++kqJi7V4Evx0xnI
         wrLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798731075; x=1799335875;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wGAxoFkYkU9b3S5CodvXTRyIfKM0nOmT6nUlhrTeHe8=;
        b=cPCk2wG9nkdS6SK4pw4/ER1ge3ArluHpjGHfsVjJvVK4iq7pTeXON0mcpSVtQIGVns
         Fo1GOzlE180VAUCkYIFf+wCi1/9f3UD630hKvSeR3Epey1TVqmgCgwp1RxqAszGun0W2
         9ajGOjnBHKXYsSAEjiC9kk2ETKxCGPxEEqt/4UXkkfNwU34xq0+/IuVTyXAFz8uHaq8T
         O+GE22c06HJ72sOabBAdoobeVkVoOBrB8Q0qTUZK0YhVMUoOPHV8Ain0xu7WwlFabAuz
         Q7Xs7OW/0RhzDYX08m0Q0zx6HZ/ZAk4f2/1VnRNowWswDUfcA3HvF+br5ymTkdphIUMh
         gt1Q==
X-Forwarded-Encrypted: i=1; AL+hErH0p/lRnFIyjOtufWchXGumbi45F+cyfxUHRb8UYr3yvwxNNJwbfgubJHwXV3NT/fmlKEo6pxZ8GXHh0ik=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+iWGeYX4GvYhLwwppVCVCX06a1y8SPs6z0N/RMvSqB7Sb70my
	EDB/mLGIJwZmTP40G6RTuJex1VEomCFjiOxY5oRtpK6trXwP/NY6HjlOZmpS2MEemVowV5tvKA1
	+C2ytx4FSLH8WHBz2YPj8BDsEIL5//EB2+W7LlJeQCCVQcKjYHw1JECOv37MO8cp0TB8=
X-Gm-Gg: AZFdTZcbNwUPv8XQVWgqrK4hWeqJBZFSuRYkS33TjezzSm4o/8JciYYgZf/podKfjVN
	NjGuB6qC0szvMVA2IlfWVVCyHrJh9N1LKlTMovOWZzl5+FP4bvqoLdx+B//3zANuY9Nvl6/WfIg
	5N/NoArVcs4wEK7VCAvQ5U7HQ3lvv6xKSWlkG81T/UUMLRvzVFPDy2QJOPtICVMfDgFoA1qeUgO
	E1BwBeyCFyrlaJdtZ4q/sGdlt/rGFfvoNYwemJhLNNJ0DfJh0hBy28ctFWMi1+LQQKp5ovBE+Gb
	NMK+bdl7hRey7dUx5zkkHcYr/rHOfi0Aa6lXdoRH0bfnUApRvo8wmfmGQ1el98Bn1VQpZdr6rSf
	1eUDjcLWLT+BCRaKTnLpH1C7eqGTeVWz33MLo+atwXmj1vVWAiDXQ05zouJ+cPtpUaLsc0dWQMh
	QUtXbcDD3CgxTUOmYY0BDrXg+LqqC0IU0pAflxEbG790hmRfZwh1XSeF7V0GdFjBpQUSzz7Tg2
X-Received: by 2002:a05:6214:c27:b0:924:81c2:45a7 with SMTP id 6a1803df08f44-9249fc724f2mr494971116d6.16.1798731074540;
        Thu, 31 Dec 2026 07:31:14 -0800 (PST)
X-Received: by 2002:a05:6214:c27:b0:924:81c2:45a7 with SMTP id 6a1803df08f44-9249fc724f2mr494969466d6.16.1798731073183;
        Thu, 31 Dec 2026 07:31:13 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e8d6bb9sm6729181e87.2.2026.12.31.07.31.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:31:11 -0800 (PST)
Date: Thu, 31 Dec 2026 17:31:10 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Jun Nie <jun.nie@linaro.org>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/8] drm/msm/dpu: do not use DSC merge_3d for writeback
Message-ID: <cqqfxk5bu7v62wjrjobgzyg4bmmukslk5gsy63xjapxbzi23a7@blxede23fk2a>
References: <20261112-cwb-upstream-v1-0-a6a88d928aa4@linaro.org>
 <20261112-cwb-upstream-v1-2-a6a88d928aa4@linaro.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261112-cwb-upstream-v1-2-a6a88d928aa4@linaro.org>
X-Proofpoint-ORIG-GUID: IqkzTr6KhzQ-0-Kem42co_PejKLtK446
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX0cMj1KNc9bWq
 h0yvG497o1MNeFh2cZwGai3EYvY4fHTSyaYCZA3j1QYjtCaIQNEFtixM/lP3/pQ8roS1s/2Phfk
 H77TKSnusdelr99GEHlu4UavOK2Vc6YjMjf+syl1Zt+UJM3F3hGU884x3F6+z+NDnbg58Isbpzb
 NQSWs8IH422ij+Getlae1BYIX2nOz1DxeiQscIX+qWJt03qU+Rj/vqLEsYXhh2BDT6x2wBEY4BC
 +rZ/3BHX2A27Gf1BPo/s+ti1RO/OXFkqDRlrzOW2dyDd/5KYEF1KxGT2KQ7w9Of0Ovvnm86uqZw
 jaL5sY9SIDfk3ZnQytrnfslvLbuThu2waBJotYZQ8aHndPspC0wnbX4JXoHwUTFLB23jSO3BRWU
 lF690Jo9d2W+2Mc2Ci+GDI5ZvjfPlBpgQDt5aPCMgFnKPVOpmj22bGFyekFQqAi2E5I/alhZ9Tk
 KmBgfc3t8QswIWtn+sQ==
X-Authority-Analysis: v=2.4 cv=Nc5zRGD4 c=1 sm=1 tr=0 ts=6b367543 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=Klgr90jeMJw8uo-bpkkA:9 a=CjuIK1q_8ugA:10
 a=1HOtulTD9v-eNWfpl4qZ:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: IqkzTr6KhzQ-0-Kem42co_PejKLtK446
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX37/OxlHPoaf7
 Zj6lpDA1GL47ij4mwz4Ca0M4lxVUh4peDos1YFH8P3yeYvxF0LzaRduqnXjVf808Alxn18vfoZU
 B7t4dgNYGE4L5ocpV1oDUSEVTVT3TDU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 spamscore=0 phishscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310061

On Thu, Nov 12, 2026 at 03:52:03PM +0800, Jun Nie wrote:
> Writeback does not output DSC-compressed data as it is meaning less.
> So reject to use DSC merge_3d for writeback encoder.
> 
> Signed-off-by: Jun Nie <jun.nie@linaro.org>
> ---
>  drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 3 +++
>  1 file changed, 3 insertions(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
