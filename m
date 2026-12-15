Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350395;
	b=sTXWtR5uqUKFpLW/ThNTDLppSlpbAoT0bgoEkOmfcunByf1aUVm0npJdzeS+kh4KS76S
	 5Tf2eLdl13Kcgbw4/ndrYDiNtMcrjZk9pUggh9fwSwrEsvUZiFSnJfTPEURjw+4KyHhez
	 KCDjKKGW7Hkl9VIybzJBYZv9s+7gpjV2Mg2l/ZayKLJ0iskmhXhEEMTQY44oX5BobQQrT
	 GS/hEXGaqld9Hk6DgXBMWMFppPLLv8wwLmbsQzD70VyUdSbH1k9QLO2jYvyHYYIODdbCi
	 rOirdPp+mjSsP/8jOT3o1+kydmCyqQDhNMgp3DdgpR5BJX+53GaEwR1sXxKh3cQOyiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350395;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CpH01BonjfifMKvSn0d1wqgxL+mg+HdgImUWa+YEsJc=;
	b=H++zDv/8OjEJ0t7yNJZWp5/a8BBTYIZjTKBM0uyZoyVyALOM9fIZToNtuu0mCYsZ0WAh
	 NW4A8XsG0tE3YIwiDAUUSgWxhMRVz8+MxuwSJqt7XDn/e3XPVkgqPbzEnVBeieC2j/OD2
	 Bh0Oy7Q01d1f0AVAKdquIouNakWKpP53WxwYN37P7dSTdFMRxE9DNmrN/oqBgKNUtkffe
	 XAhjP4YcJuhsRI2S2sM6v7dE0jcnltYucqYl3yBrDgOz45p0pw7cdFrb+kB/+PGzRg5Yq
	 ssFOJ3sRBt4J+wfxHO3Ok+KJxAzqicg6hgCoDaQvAp+maMYPYgxJFX88xXy2gb+1xAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UrnmY1RB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fPwW4W+w;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF7DB606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF7DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UrnmY1RB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fPwW4W+w
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1WiB866891
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:59:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=CpH01BonjfifMKvSn0d1wqgx
	L+mg+HdgImUWa+YEsJc=; b=UrnmY1RBU1+iXnPyVkoaYWcu/DutJG6H3dB2YPaF
	8sFQvQu9ntWERcv6UaQKanE1PEGGoPFj3vK9cjr+JGEVBjXWujVV1Pa7ScPHWMrs
	AGCe9ETkhW+r7GzCwmwUO2UDRXHu6QFHWCyoQzMkAfP7lNSw7hqYXwLg4uDGXrPm
	EGRwsCMVOJMPG6syklwsHEqU82U7wqDtOzgjI8NaiCTP9alayAZqkdOM28ZwAn4v
	DdOvQCUIbm6EYSzBNFQkQ0wZ8JV9+jBk2jpMDn928L7OoCTTh/BxTDfiAXynW5WV
	aCB12A/u/8i1wBKnDxGX9EGPkk56BT/L9CkcPks/F5qJeQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0aq6n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:59:54 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-536778a8137so16126411cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797350393; x=1797955193; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CpH01BonjfifMKvSn0d1wqgxL+mg+HdgImUWa+YEsJc=;
        b=fPwW4W+wMi8EmzKKWn/Clz8upSpMYbC6RhL5If3pnzZktrDLGeSU+ZEzqNZagpHn/U
         XWh3uL0mb6Hc3mv0chUUJ9jvrp2lFXOdUWkxHQqOu6PxuJ6Ztq5ZL49quuQckR+vAcWo
         bLwNU7bA0WhmdSf02IP1iCnoFw2R6+0lt8ERx8NLTuz8CiGOsvSAuGgcBIm4H8yweOIb
         lMsU9t9KqvyGzsiB65rOCArLN0JLt/a3nN00mYsT6oZBRUG5/oZeXJHzan6TqzDRHhiW
         rkDpGO3LGFePGSiR3VISWCEH56HWlM+gi0j2uB4ufyrGcz0+yYV8bDMoJNH+Di4r9NjG
         MUNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350393; x=1797955193;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CpH01BonjfifMKvSn0d1wqgxL+mg+HdgImUWa+YEsJc=;
        b=tSDLDqHnX4JZU1V8flLLLOL0dpdXJm2VinqR+Tfj6WhI4923QRgo1jgBu8xSAvCH4C
         JGLOdJApZUwOHAPCJotp8tSz0PqLzp4TXXyRFeKGkI1CmDXWPjRoAoSxe/tdFrbA/Plk
         XJPo6J2APX51+QPaM+hk2f0CQRZUAm71tZatf2Ky/T+Fcj9bQgiKsAFTABLTYNv7IRf3
         N/ccCXsChJCcsPJG+SJ51dnkIFSWhCB7+Ycm7pbOM7No2zDAL+K/XVPuF6iUvF2k60aH
         LULpLmZBGyB9LyHndreAmkGvmIg9e8ckVuuzZJ7NNGNoZxANBxuuGOcCS3/7GAzXNw3Y
         1+YQ==
X-Forwarded-Encrypted: i=1; AL+hErH/pKJVhNiTD7z4b/Fetx+dr6qLfJlgsUB2/VktRxRxFcIk2eLFnUQy4aOl8bZwUpNFvHPNUSfQZLo7cuw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIOc2pWTbTGFm41HEct/SJdgVhrldctto2Y9F5Gn99t8swcXo0
	OmIeegy6Hm3G20cJNsU3OjhahU2pxrrSIpe2c8Zk458aBGHIPBv1W2lcRzIbCdhVMIcaqv7wYSM
	52EQ1SOyVpIv7Mjzyc/3vFiTJ5wDft0oS+Nkss23kU83F5zbX/MN3d8WCwselsqtI/nrd82HfMb
	I=
X-Gm-Gg: AZFdTZdJJCAm+zva6I94BWV+fwBwE6lG7qpmJCSMnvpYk7YCkVqV26aSLjWprajD+sp
	1GcIKupva7rI61y4UVjdEBlpkE/eI69+XppQhPVkwwfpJrb+9C2hhXjaorP3g/DpUaudYDpoX8J
	p7YwEdKbJAmNQESRezY5l3TOugAwDPKVj0dSIrTWsEAuq/AhnzQyG2wU/Lt4ZmvEpyOPiGKzMGq
	nZv4tqC1L8c05TSuSjfoyQz1q9Y76kqvVAcARFrR96FCL/mpoVklqV1R+7sXFYeBu0fppL4nvwC
	XIBXVdLPEO2REQ5LXSpqWQHITNZxle8925ya1UFQ1iMS9tvCCRp2SpetMjtrYAuoMbyQgpK92Hz
	pabW42hW4UYyDO3acf34ziT6FeyTqYJfMB1m3vPYWbv264SqssiNMR4TNoIlwNMktzomVQ92FEh
	K1mWaVVRBTJE0m1ltlrJdvubZfULGzTO+GcpaZ9mIk3/7F52RM/7ow1Lg0SmTBix0e5Tpn9UqJ
X-Received: by 2002:a05:622a:1e97:b0:55e:b05f:2e13 with SMTP id d75a77b69052e-55eb05f2eb3mr142050191cf.73.1797350393103;
        Tue, 15 Dec 2026 07:59:53 -0800 (PST)
X-Received: by 2002:a05:622a:1e97:b0:55e:b05f:2e13 with SMTP id d75a77b69052e-55eb05f2eb3mr142049971cf.73.1797350392705;
        Tue, 15 Dec 2026 07:59:52 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b7c9sm563983e87.71.2026.12.15.07.59.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:59:51 -0800 (PST)
Date: Tue, 15 Dec 2026 17:59:49 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konradybcio@kernel.org>
Cc: jesszhan0024@gmail.com, abhinav.kumar@linux.dev,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH] MAINTAINERS: Move inactive qcom driver reviewers to
 CREDITS
Message-ID: <cyzatej6cbwfvjkpndem2tfwxm7zff35kbk7ygofg23fqudyid@7cqbnknriwox>
References: <20261103-topic-jessica_abhinav-v1-1-9f4902b6e5f5@oss.qualcomm.com>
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
In-Reply-To: <20261103-topic-jessica_abhinav-v1-1-9f4902b6e5f5@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfXyXvgTk4r6W18
 gHksOK8Tg6iXt2EiXvoRS+4GumMiHFdkoMjZa+R7IBS+QtF5eZcsAfRxDPZKIaoSU7fR1J7G+BG
 q94xu2M1o0QariAnStmTfpM8NjyuaKR4u35FpJq0evMC12TSwttIpqnziOMvh8cykfwHhnXEk+I
 NFq4fKlArcx01SDrmI3cmPhNrzAYSZEcYjZ7iqnq9Q26wR7uJomrKWrhQp7i+sLNlJWvbw/WMjB
 tzCJAqIOcg+JZI/KZu94FlnEre0hi9EeDE9UtenYWHawitqBLs5Y3LtdhgZ2lNN1pOT0YHEqwmy
 9ir52773NvH3mjlAJgBPpdKqjIwVySvd+dh63lJuQIZmN7K/O/bgIASPz7tBmeoS9TJc3OydD9Z
 Z6wjHkiTUegGvwmkSipJEcwSUI7gs1DpqXyFjhLcNs3Ghgf9Vpc/YeMTDVp7MO26ltzfhr5pcqB
 SW+eklOBds5S1Dm8oPg==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2163fa cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=p3ryXDnypJnPRkiN8SAA:9 a=CjuIK1q_8ugA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX8KYdPxlZFaiP
 j6kCEhpnrrTQCITQwH0+4nZa8ZWPjA9gMqZhHA6JHoC8Zd0G59UQFT3HbOUR6Chx+L1j+8I4HwK
 tri5Bip4+0vKRfPZPZpECMAZ3JAzu38=
X-Proofpoint-ORIG-GUID: njw3b0a05MG_LvpevHJtFoScFgf0Ymw9
X-Proofpoint-GUID: njw3b0a05MG_LvpevHJtFoScFgf0Ymw9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150063

On Tue, Nov 03, 2026 at 06:29:01PM +0100, Konrad Dybcio wrote:
> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Jessica and Abhinav haven't been active for over a year now, move them
> to CREDITS.
> 
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> ---
>  CREDITS     | 8 ++++++++
>  MAINTAINERS | 3 ---
>  2 files changed, 8 insertions(+), 3 deletions(-)

Sadly enough:

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
