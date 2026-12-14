Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238758;
	b=MZ/I1VPcFUJhHz0mSl0PAbybIUWIPB+d24s79A/7p0hLB/mklj9tx30gnX4vLskaXdAL
	 8CDTgFViVVipFMYZgBpZs5LrJl5WN0+FFiph2uphQjTNwI+bDHgUYwZ0eISZ1ka8IsUAI
	 4Fm9fAH3lrZ0Qu77DEJHyNw626Kuel7ievbXD+fijASTRMy+/vHPpXcT1atUXF3gmBgwt
	 s/023TCvGmd6nYhNtgunWmFFHrrvBOoIb86lhr6/W3Fvts4yc/XZcx8jDSTK1E4TJioWn
	 zUl0OhEgMtNOl38MsPLpDZB10cmzS2C4piTzCtzsfrUOhFACE3g5aMxKWDMm2kFSd+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238758;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v7qa1CyClz5/+HWeGM4Rh5W6VHp1fthAOnYlSoWJ66U=;
	b=vKshFdSWTyIOhvPpJrri1+yD19zbWgxLPUq95o7rVzfbotFgRvmXhnZQaZkP+klfmb7p
	 ghzQWBPILRr4ATNJR0igofjTSqG3oohNuh7pldmCOZ5O6YiTIrsU4vFsEzi7Z7W9/1lhx
	 VyFET+e1hgi8xr+OjwT1TSnlsPKcWhmI4MDtGGDUdetx/ONXeueQW3TDmvuWcWtV5u1Hp
	 t9pySoUrP710eE8S4OH9fxd0UuY3bgAItPsjfDXeac1NeJQG+VHICUjexlrPlyoWBnQh1
	 nwwzQdkv8XovwoWvOxQhaYH5ohbJisF054FK8tn08EiTIB8vWIVApa6ZH1j9tOwnI3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Kni9qo/y";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XRyBipk6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E807F606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E807F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kni9qo/y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XRyBipk6
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7VHRF2269011
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:59:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v7qa1CyClz5/+HWeGM4Rh5W6VHp1fthAOnYlSoWJ66U=; b=Kni9qo/y2zPx41qN
	0g7dtJthKlyjBbMXwlP5+5iiSzohOzpIxhuW8Hyy3U4cUXGLZcSfPiSJs588JQri
	MaYM5WY9KxixeajJ0AdPdQFyMd7vw6gVR2LEhWU/JMYcS/sWv8Wab9VoiOGUbPRl
	50RIwqkjz6bh891VyrKVx8XHfv8tzZXEYc3eBDqjCc1401xHPxC+Vcu7oURdcpr+
	mgBZGiU7N3Lu6eGlne3r1yMt5VRKILNISXPmv83zdx4H+cuVparHxv+D455guQdp
	wm5p6ztIMynLSzJSh81lNTHwRFUXrkrYlLSmEU0vZLoczLQpgZKuppXozean1Ei6
	g3rWtA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1grr9h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:59:15 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f3960dca5so9555285a.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797238755; x=1797843555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v7qa1CyClz5/+HWeGM4Rh5W6VHp1fthAOnYlSoWJ66U=;
        b=XRyBipk6yR9Vf8LsMI2JoANtAfQS67jUFd76/pPmzT/beP7jVpLQQOFsXDxD6ZLoyZ
         YCoS6MfXeFmnoD/jw8cKK32P+Gh+JGawOnfKRVLOhCTYFiWQh8SZn3T9fIEdb1eThTx5
         lAN153WlxtzYYidYQcY62TrVLVUp4a6CqfkGmcn1ysNLZzoGqU+FQQBQlf57BwbINYha
         6ZEIaCMchNrE5teE9pM5TUBqmQMQnMUeF48MOhhbURlCSgVqSD5fAYL0z5QF4OSK6hdv
         wDV51fQMF5RP9TJK4J/W/kG44Dwx4ZyS3JeSJAIsiGfdJ+hYwKTUcdkM+AtV0JBqXAM/
         q4CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238755; x=1797843555;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v7qa1CyClz5/+HWeGM4Rh5W6VHp1fthAOnYlSoWJ66U=;
        b=PP35d98uTguErwaxLkBra4TYm87qnlxLbAUZFrsMvO1Xzuqzyr4I6ZTFNFWXBFwNjw
         7haCqAHXzp5ie7Sb9oX2pH6Y+11WfaqxX49B9IR7Vb/qMwXNJMcgGE2tg2ivt/RLivut
         XCw9LsokDSqIp/ixfBcsF8Q5cfvjjTTcg5ElmhVgXTcODl0STvXV62zAP/DAz+eF+CAY
         32T7xbUmakgpeEFE2i1ht4GbYatJ/1PguqBNcZqtWHmW+dD+r+NjfoGJt0CkLM3HVqLf
         GskzOdkg5Kfu9w05WlC/qnbzaL8Y4TRL0Krdbi4xpoS6fsfpsXdTjOJN6WmQkPrHXSb7
         V5EQ==
X-Forwarded-Encrypted: i=1; AL+hErFOl9OEtu9L+AdtxC9toFubv2bnOhBwmRZmFnugTdzURp4kMDzWxVIByOyncA4VbT6rDyxC4I7KO1UPK2k=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2kr6CD3+hGd6n+3XArtOFLWEQCqafP/JrowA3xUxHy6nMX5nw
	nummaHJXVbGXmzzwVIrta5CyyBKnYNiolziuHkCB1MMgw/mePBzyulFLeGN5d2i1ILB54etDjZ1
	0NghQhr2FJEckqeAvuoZpmMC/QyFMsE8EyKoST9jb1dDJjeQ3FZ7vekTmFdxRuQwYa50=
X-Gm-Gg: AZFdTZf/NX/1EIreu2YRLfc+D5qpl9Xui/Nesr1pjH73bsoaFjCAU4P0bbALFnPcUE+
	k9Gzuec1NMmg0t1XTl0h68+0JsDk0T1eYTtUQnpAyX0QIcmoOpaohh7PF276corq1toAq3pAa4O
	u5aVXfWBzYV7OEsRTuOv9nrc6jjkmal/6G4WLXwXO2h52wV7BpX4Lt2SPgi/E/h2Re/MArYpXxk
	UxlOxlwNLybu/HWvJAbWxYd3JPl0TESwSeJ0qfVPiOnqW5tC99SbClNWdllVIBoxP37KeaQQ5VS
	jYH7tdhHR6PuAWP3fkFP0xUdn3ig8Ie51NCwPRqmF0jk6/n2xfTc8fnVMkftkskK+XNEOHNqXaM
	rLBMF+dlsPbrJ3UM8E+0OGQ3Z+x6EQqu9J8zsGjKKyuT5m5iBZD0KEli3Wy1ea6u3y2nLJQg=
X-Received: by 2002:a05:6214:f0d:b0:91f:27f:9dae with SMTP id 6a1803df08f44-923ed1bc9femr222317436d6.3.1797238755268;
        Mon, 14 Dec 2026 00:59:15 -0800 (PST)
X-Received: by 2002:a05:6214:f0d:b0:91f:27f:9dae with SMTP id 6a1803df08f44-923ed1bc9femr222317096d6.3.1797238754827;
        Mon, 14 Dec 2026 00:59:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c4ff79a6c3sm1196594a12.35.2026.12.14.00.59.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 00:59:14 -0800 (PST)
Message-ID: <55522f1a-973b-40cb-b2da-73bd94d48d91@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 09:59:11 +0100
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
Subject: Re: [PATCH 1/4] media: qcom: iris: Fix runtime PM refcount underflow
 on cmd write failure
To: gollusciolorenzo@gmail.com,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Hungyu Lin <dennylin0707@gmail.com>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
References: <20261213-iris-pm-irq-fixes-v1-0-f056af12509f@gmail.com>
 <20261213-iris-pm-irq-fixes-v1-1-f056af12509f@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-iris-pm-irq-fixes-v1-1-f056af12509f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfX71RGz6ngKF0f
 UvpjVPjkQxpLQdlWTMBuHyGpcHOfwmZZBWWxRVuAQqdaKcuD0mMDxAIvRju2D1nbF2lqQE3jB+J
 DMNGZl6rDxOEmJYWPxrG5cfQX0pu2k0QQaqBEPJgDNqcXnf1iVARSepChAvtQnAUafazt6QEZYx
 rS1KK4OOjSQPElKQgdnuBqOMSclUBg1Lbx/2lZpBRr92w5tXWGqIq4Pz544vafdWZdASRDIuA6O
 GgBqvb5ABCCyGAh7Hy87+v1wbJEjJLzg3HhzSLT/4us7lqhHqVffESCNdXYau+oWGc1FRzsnuGi
 hIZJKK5wYkAQhEgSUTJo29adRyE7FKPjhEtTVvciaOFVn2LOrbMc443ldfyIL2KBId2LAoJlisk
 m+PJx/P/oI4UQvoz21RNgHXg8PVScby6OZsqPN/rA5TU8f1wqNAYTCKSrcqVZULk2t6yjbUU1I3
 +NmJx+rZYkYIaHvK5RA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfX+lHx/mhK0364
 l00eDIAAY4gB9TL52PG9u39yAMMxyLRB9y9qzp8itdiUF22GuGxeNj79d4Y+jlPjDEMhSLFyG9G
 oh+d10gmYHEFpDcguKO7NOk8Wd9l+8k=
X-Proofpoint-ORIG-GUID: 0On1-IS_5GQ8OA5FiSU7HCGP9-D9jZhq
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1fafe3 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hsrUSjEl9m-Z1vchMD0A:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: 0On1-IS_5GQ8OA5FiSU7HCGP9-D9jZhq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140035

On 12/13/26 11:59 PM, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> pm_runtime_resume_and_get() already drops its runtime PM reference on
> error. Jumping to the exit label in iris_hfi_queue_cmd_write() calls
> pm_runtime_put_sync() a second time and underflows the usage count.
> 
> Return the error directly when pm_runtime_resume_and_get() fails.
> 
> Fixes: bb8a95aa038e ("media: iris: implement power management")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
