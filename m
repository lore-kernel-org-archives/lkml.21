Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480562;
	b=Ljcx/GwtHV9/NWI7gdSS6MU5nBywbwfGkPFKVYc6ShB87wC1EaxE/2XJFYgOrgptYVTb
	 bIafkl2CofkI+32EAqWhbGESypDuzJFJXag6Zix2w6VU7CfWLv+M6MklOtVihEeRZEeHC
	 eakXZ4xhANyR4EbpGabJBvqg7Gl6MnOMwpsvOSh59Pxum/1ShhvqC2ZFfK/e/GhuPo2zQ
	 vAdhtoF7MiMpy+p81/cL3E/eN9CUeqJwK/3blYNDOs6PiHLSPDNPjGeYkf5Jek7VMvGMf
	 DAY+Z9cAA7oJD/piQ1jhBWxlNiS/vVFjfIObF0jU5FcqfQ74RAPMrOzr0r0t0cJllAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480562;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zOdNK/JmuychbpUul8qDsqz4AcJwc2CzRelQgW6PsVE=;
	b=zNGKYlcWDPiul1DVcMpg4XBjoTuuu+LmiLRx0tXfx/eMuUNsK0p7NZVmt+6vvtQk7qNF
	 YGwJsxg9I5d7rpIyuYxHFCkGPc75udQp18Ozj8v+zEMWbVaoLN45h5zvvBE+3t2kf5UJ8
	 Pm33JO+2+NTljX4RH968jK0EjYa1Mfoz86ZHp6cGJ1qWJ/a0RUKJxdVdxCb1a+Fi9WfQm
	 6ica8rWbpDVgezjQf/Zbj0kQ1b9lQvSBt6CIi+ShG0Y2UTv1ENh5ZTNhT/gOqkcz49v5+
	 NR1e/zTpii12plLB4WyJn96w+GI+jaSW6uRoA8DAyURlUHx/okBJoUosFbccCPhOTQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TkmnOuwR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eNhZWwb5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A099606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A099606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TkmnOuwR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eNhZWwb5
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSFl4Z41198051
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:56:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zOdNK/JmuychbpUul8qDsqz4
	AcJwc2CzRelQgW6PsVE=; b=TkmnOuwRc+InOxHNiHEhgKe6ieZ93Vi9mmWlbl8D
	guGCO+4fd+88RISkduBQMJkPBVFul/190TN47dY99hpAsttgN2IG9nn50doeHLbx
	CwOgbzAqk+zhPtvsObGu+y40mr+EB83spWFcrf3Cwj3tmut9/HLFCQ7SPo8FjQHd
	/tzLPKcNGZQzT943rSqvyytmOsRDEcQ/Jm9DnHzHFtmCoqXG06lfoqf9v+gbAe+s
	A3TFrxnMUv7IiL9EykBvujDEbrUj9+eXGi0f62K3TF95dND+msEf1vE1WgxuGPWF
	f4ho2heyblzoqbv2d0Avq6zIIb1Qf9VpYN1HfGn+z1L55A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jum1rskxt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:56:00 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9523d235933so711280885a.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798480559; x=1799085359; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zOdNK/JmuychbpUul8qDsqz4AcJwc2CzRelQgW6PsVE=;
        b=eNhZWwb5Az/FuETUrQGlPyr8a5vXEfi5DU1Z/ncgOPCN6f4DOM5PgU7fIKmm+gf3T5
         1TgkP4/+obDuaYu502Iv+PFqbaPY4pEd5z2JveBnXQOhfI6EfdUF7PKBsEg+NuZD6I2D
         lEDI+mSXjkL3oP67l3yEU3KIR4THa46U9E2nwrEQZvlbsnENrwRA99aH96ju7g92yUvN
         gTFmE1gaYrCR8nse8PnOTII/M5nqvuJvyMWwb9vnuGY/QLgKk065GQesAnJTer29TJyv
         McoLWzmfDJ0t7VZodB1f3YFy9bTh7+jjUZheLF2+iRMqtQn8f1vpEGFa+pg9UNN+MMea
         RwNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480559; x=1799085359;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zOdNK/JmuychbpUul8qDsqz4AcJwc2CzRelQgW6PsVE=;
        b=qB64z8skmAlkFRESceR4/YePbw8RfVxoBYPlAHXbvvVkAJtfCNekXk2YTMwdeA1cZL
         U0fjOU9BHcnmkXo84Paq+kXhzDd6MbepVWuE+Y2NVzPDYiIgmDnE0snOqPrrk2+Z9KlN
         yHjPfXECtYBCO7Aqe7+DaEfwJLFgf/hQZArtDuNuZXpZ4ZLnwn/UlnlEnSbosvKw9K8m
         g4A0IHwl1TBGO/9mTRAchopkVZiYACke87G6dRX6ecXnBlrseekpL7H2yfDUzzagUa0T
         +29A2iuJLYXUcNbYpVfcouZI3TbfKNC5ZzulDx9i+qXLFyGW0Q/hBG6++BDNrMBw9ebU
         XuHw==
X-Forwarded-Encrypted: i=1; AL+hErGEFKGQWIXtceJMQ8XEqB9xyLGo1SsVrNO15QrRHQrxSmjE1scJ/Lxa9NlbWAJCNcPuKnc98Ev9jspwvv0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHF2wrNaLM8epFdAtsnYF4qNV+fZKk42TnSFWQD0qSxGOx3272c
	cR9fRc+60QJRa/w9GZSUbb5UoPqI7lCgL/KSmdUoCOHo+dZxsztmQBxmVHndONI/z8L6/zs7OHm
	GyZI4LvVfTN3SxDZDnCXmb1JYif8TVxvfNaGOsE5P9V0cE4yc+cvX7Ir23AakPqOuAgc=
X-Gm-Gg: AZFdTZf4udaeYhn1kq3qNK1NxDpJXnqKinGv8HosT3+NxbUQpmXoyfXICqhk2HKHWAe
	viRt3I6zQ9fOyb+VE81nKIvQAOf0nIl0D7paqm56FJohl4TJi+vassxZVLcfh4qdvOyraT7xCTj
	gUPB9bP7c15GdILdOgV4K14DX8O2Bg9/fCH3X5Mywv9161XIhIQLlCHA8s5T9UM1HNRqZv3PpRY
	qY5kofWLYLG8OSF1fqKRQydhIstJCCJ5lrA7kVVxkIwqnWPzjViIcb+dLQyyOPjnJSKpQe4VKDW
	2iFc+tD9zTXVVKuWbxKJyWRXcvNfqFzuOmrUAEv5x1P+lLYHdSYhRtb0Eerg0W+28oe8fGoEoz2
	a6UaOqmv9P0uAuRGHHLdTtDpTd5RHSgp0JmULxwqthrJ4dw6I7xanmylePkKbBO+xI3GyEymbp8
	2Ovlq4w3a+4qYPMxpAQ7VIhZJIfzanGTTpKWXTT/0loE8II5PkOoRVAieGcCbOMywhjRtDzPto
X-Received: by 2002:a05:620a:4712:b0:955:bda3:56cc with SMTP id af79cd13be357-9562ec8f610mr3816850985a.83.1798480559398;
        Mon, 28 Dec 2026 09:55:59 -0800 (PST)
X-Received: by 2002:a05:620a:4712:b0:955:bda3:56cc with SMTP id af79cd13be357-9562ec8f610mr3816846485a.83.1798480558876;
        Mon, 28 Dec 2026 09:55:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a7c5sm5314548e87.74.2026.12.28.09.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:55:57 -0800 (PST)
Date: Mon, 28 Dec 2026 19:55:56 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: River Zhou <riverzhou2000@163.com>
Cc: vikash.garodia@oss.qualcomm.com, dikshita.agarwal@oss.qualcomm.com,
        abhinav.kumar@linux.dev, bod@kernel.org, mchehab@kernel.org,
        linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/1] media: iris: fix SM8250 HFI Gen1 decode EOS and
 add VA-API
Message-ID: <lvbrzf4dhbqshivswqyc2j3rleyutcntxcvlpyjrs2kjwwkefs@okt7yzzfwqqb>
References: <river-v2-08-media-cover-20261228@163.com>
 <20261228162350.6602-1-riverzhou2000@163.com>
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
In-Reply-To: <20261228162350.6602-1-riverzhou2000@163.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA3MCBTYWx0ZWRfX4NnEm+y79t/N
 sLnjk5NOMqGlVSKwF59wYe6+CwdwsCcUUxILDrkG+nJfIuNeNu8P/ILuuyW26XdvAbU3P4XYVI7
 S3CUrw/tVm8SmBFjhaRmx0f+yZeTx1CqvWWfRhWq+CJFHx6981lmW1knGsJpxBt0iCUOJ6DQcZ/
 8A+FYNPgCYhrAhEOrkzDrextLpNxiKFU00j7jWRv8UD7DxY530mCy5IL5NpwX9BTPcDBmrKgcj/
 WNpZ4t2wQ//6r7PDc1povecQnQcr1M1oVRvGin3MvbYv9Nzo+alNJNTLfch/ZDDjnJeLEwRoq9F
 WQqMH4JGWw9BMblYSWPoXpkS/VPbVdV6yatbPqGhMTFAVNVCmw4wG1Gm56uHhqoci2GD18r1Bt7
 povfxCtR7ye2iBOSF6M3XZEu3zhCnyurw+0W665eoKl0V+ETL3A/Vu3JaV+I65GzznUhYJzM94Z
 itB4neIrzm5M5xF3RFg==
X-Proofpoint-ORIG-GUID: D0mfxP6oCyj-lRsNEKgIpl5XEwY56NsP
X-Proofpoint-GUID: D0mfxP6oCyj-lRsNEKgIpl5XEwY56NsP
X-Authority-Analysis: v=2.4 cv=c4Q+0h9l c=1 sm=1 tr=0 ts=6b32a2b0 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=Byx-y9mGAAAA:8
 a=cUwr9a_Mi5MtUGE6glEA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA3MCBTYWx0ZWRfXwvH4eyPLoZ7D
 038allU0DqzfQ9wspwPag0pLf3meuKsOPUzIefXR1TWtksn3UTqK81IB3z7idMHvZEVp00aGQNN
 rQbuIX72GtqIvxq5FvvfuG4tA/LZPxg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280070

On Tue, Dec 29, 2026 at 12:23:50AM +0800, River Zhou wrote:
> Signed-off-by: River Zhou <riverzhou2000@163.com>
> 

Missing commit message. For v2 please split this into logical changes
and also write a sensible commit message for each, descirbing the
reasons for the change.

-- 
With best wishes
Dmitry
