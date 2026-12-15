Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355742;
	b=C6IPQ9pGyHlQ1i8xKaVTJDaU+KtnSRJ4PpFcvMrKVII1TJw2JCmrWw8No4fgGU+gZuiJ
	 cllquHECCu9/bUwbUGRM5VV9yUO4E/Liw3SsmGe1zxergEAI4stkVGdrLzErxqq8vYibd
	 PKTKZPRXfDtZ1awLqqw+Z7bl+MGf8Au92VtbwUQXZR91d5NnDZ3y27gwo5XLMESfVKjys
	 gmwVVI1RGOHmFL0fIE/5/N2kX7HQsaAe0SHRrKB/A5k2lk5zP3J6H6Y+4Wd3wsztYtNGu
	 VMhZYmlL6ceqlilsuLopcYB8qn7HKMfumbVvlT46mLVijheUNDjUxO+SHUsBwT/X+oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355742;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QJDW6rpwrs7+fztJ3v07YSk0eIrjHRciV2lRtOisNrQ=;
	b=aWl3IvZpVM6gd4JuPn5u8+cjcLz3CB9qp2qDjHaL9hUOtuyz9hI8Eb3JnUMFyjU2zDkV
	 yctPUkQ8RHSburpv7uGs7c6CC98UZcAqNcqe4gO4+z3lGykZnu8WQj4hbIIDod8KU/cH5
	 R1cnDfo2XtNgtNZdDvo2u82UTDoTsFxMxSFnP4hbn54UzJ8FOldrvJA/bQDngMbWeGsqU
	 com3NXUWZNejT+n8hv//6fIq7mFPElVK0yLWIF3rZ07BLeh1onAX6YKaoq6yyWMTeUG8e
	 MVXddfYWlQG7N+7R0wqHkx1FDo1YBvTtu7kEngXPsApKhKpV8aYYeEY/BzjufyYDaIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C5n2Prts;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KaIqDa64;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B7BA606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:29:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B7BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C5n2Prts;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KaIqDa64
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwKcI1406953
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:29:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QJDW6rpwrs7+fztJ3v07YSk0eIrjHRciV2lRtOisNrQ=; b=C5n2PrtsAZ43y8q8
	KS51piEd/98JIBaWJbolfYnMqtdY0UBgYsu8Pdg26xd5k7wNnRQjssPy/AOuqQqM
	DJLvp96VUm6R4MlBrwCqhPhj44bUkoHdbGoQVzCKVw0xa95T8fOFf6v8JLGPkgIi
	MKgHo5Ub4+ypzToVVqUEJbnK58aSKQvmr+zm2MHCqLHmJ80z2XC9rVvNu2ehMnQA
	jtwwKFn4R7yWH7ueO6l/+rVYfleAU4FUHddG8RxSBFnnfttg+4Ya8U7Uf6Gk0Q8v
	A4465H8tHXSa07oHu+XmWt3+bbO7WwD1beOagjSq8slHGjEDz8H5XuxV8X7jbvj4
	dsZodQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0b3ag-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:29:01 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so1555047a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:29:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797355741; x=1797960541; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QJDW6rpwrs7+fztJ3v07YSk0eIrjHRciV2lRtOisNrQ=;
        b=KaIqDa64DaFV1pfMkOJiX22Z17WZ9fWAM8gHe8Nn+El899LcSV/ElIlxsY9hQ/PI4l
         QZa9RjGGWNhfm/q418mNHoMpbWtGd4NLLSVYyf9X0qWnJl1CQlIOPq01OH5C9MeXlKmY
         c0+ynevAL+9bfHJJxf4L3vnCTwUJGqcYimye0NjSIcWgnYgDlT+szWHBs7O7qXoBLCkk
         heKkavmR4LeUbdq+nxl3JxIADzpUmounUeLsn5KIXFEdN4wjXRwxcW1L6LFcBLYvRA60
         OFzeyjLGRZJoPIxcoCQJJAlzpmWuU+PaPYj/NwptQTnDAc2gQc29PDNwjGTNtCxezM8V
         xwaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355741; x=1797960541;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QJDW6rpwrs7+fztJ3v07YSk0eIrjHRciV2lRtOisNrQ=;
        b=eaxtL3snI9pHdz1WiYgJ8Nm445VhyT06iysCqpSfoBqzoTiy3r07m5Pi+WYU7+qzLi
         NZqerb6XtjHzk9ZlSf8sdSGum7P0/2SYB511PTklJYx3J2+4wbNhTha023g8oEavtv48
         t1qFeRX+wGzSpfn5OIZ1Dp3m/qv/DVA8tkT5T0cjRHR4FjRJ22TM+S9H2pr24WJWM50O
         m+p9WlMfU+azQHakh0pFO2v39YHaIiT/cTYAaqY0zszpczA1lYPtEq4pYTiCeJDdtOoQ
         P2KeiGx17WejmJ2fMNJVCWETZtResfMYkdJs5v+HEZypI/6UazGb43uG2gSqEtqfJnTY
         0I8Q==
X-Forwarded-Encrypted: i=1; AL+hErFJs/flKhyhMo+AKWMmP4ZYcQc1xPUWhEDO5nmkPAv2c2ipBw0FDirUh8l3cYvJdjUQ3yNEZP6drslQtqM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoT2a2gGh9cPFROc5Z5hF1hqtXyLizLdJ4bA8oMXyU5hljBakv
	RxRZUvr19JJ1pBeFP7SXsL70ZIKvNVR1PhGq8cr05zBn/eGMA5nH06/QGsrT0ad5GCtA94e2Z77
	ZE+a9PmNf2UYLDPi+N8eCm8ZK7dXHbHRDDS+GOnKs5Yk2d2KFQBo4KdSh5T72W5cEZLY=
X-Gm-Gg: AZFdTZeUYMuXhLnvjGjaapP/EDhvVj+b77vPPrU1OERlxjHB2aNRU0bNdAY5K6HWhaq
	BpOiPQ4gW4HKRJmB7zn7TTWvzp3oWF3QYCYe8PontDtV7tAhsFL1MPF04KtofeJ6ePZQWrja9QG
	I1hLVWHKDWvAWfMLybdIIIFlXSs1LjeSPowO5zLov4QUkgPrCmhMIhVmLd3680Rj2t6sPWqShVB
	lobcnscEZUfNe7ohCZ8tGt7usQBUmWuWYPunn9hhZrPrFUxWss7AbSFkRiyF4HCMcHALacG4W7x
	rxlMWWrrQehFG+jZdHHk2HbxUsI5n/tI9o2b0OtQ6VGl1tBzGt5MsgwHbfKKLUIUCQ9JJOOf2Ce
	3e14qvU9XfXiZXMKbwyjRB5lbv/KEq61g1s8FbohpJe3JbYE1mzYT7C/gRv1tdj0MCwqJgxRK
X-Received: by 2002:a17:90b:3811:b0:3b4:d22:8601 with SMTP id 98e67ed59e1d1-3b94606407bmr182381a91.23.1797355740731;
        Tue, 15 Dec 2026 09:29:00 -0800 (PST)
X-Received: by 2002:a17:90b:3811:b0:3b4:d22:8601 with SMTP id 98e67ed59e1d1-3b94606407bmr182360a91.23.1797355740237;
        Tue, 15 Dec 2026 09:29:00 -0800 (PST)
Received: from [192.168.1.8] ([106.222.230.249])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95e13sm4975761a91.5.2026.12.15.09.28.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:28:59 -0800 (PST)
Message-ID: <01c9bf66-8432-4a03-8e2d-0c80c18c75b6@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 22:58:52 +0530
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
Subject: Re: [PATCH v2 0/8] drm/msm: Attach a driver to GMU
To: David Heidelberg <david@ixit.cz>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Akisaira <akisaira@outlook.com>,
        Vladyslav Tymoshchuk <tvlad744@gmail.com>,
        Val Packett <val@packett.cool>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Haitao Xu <haitao.xu@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Ulf Hansson <ulfh@kernel.org>
References: <20261030-gmu-sync-state-fix-v2-0-89d3082d97af@oss.qualcomm.com>
 <41535113-49b2-472c-9c30-8f5be7f0d1a0@ixit.cz>
Content-Language: en-US
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
In-Reply-To: <41535113-49b2-472c-9c30-8f5be7f0d1a0@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OSBTYWx0ZWRfX3zawe7qm0LU4
 6gk1+lHnd3Dfu+U+CIUs2dLihatUyFNtnJ2EAytqJ7kCqrCfwbpQIBjufXpVoJAMwVVrJKVm68I
 duDwdk2/vw51mUciLm458qHlE/+8y6KsPmulAyCG6CwxgoPMBzPEdv82CfxDeUvPaodiyvP6E++
 toM4jD3zb5lYDy/xOjvizM7UHjQLcT3F8E7VgoixV0JskhsrpT0J4izBXMXJY2oVyUHWgYNBYgI
 sSM1DUPYlulR9+buMG1ppHvKEf5ZRdjEaMU9QFkkAgWJatpCSsjnDDxQke6TFPzv0tZ29qfW7sM
 Q07iPaRI2dRSRLKyzSlxzD1gx9h8G4z9trslR9oe6eO/D9cj/IZThqa+mrTbJzm133OeqNWhxyX
 AsslveCRtLFDCnQWPtiLTFYkbbpvhorlODLzfqRVj7a9YceyElwtSRYUmT9XjA3x8PRftyQYqOp
 6fPMVplXd2CL1hHpfyQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2178dd cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=f++Us0xmM+pDq51OIwjOMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=e5mUnYsNAAAA:8 a=EUspDBNiAAAA:8 a=ahFRWbyPGYKrv9J25gcA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OSBTYWx0ZWRfX3TBtByk5bbdy
 KvEWykELcn0GDzsa0JD+qRV4CXfim30BcRTTRF6XtIR2LfWy0xiFqMg2UiKOUx/Reb6fnSvbwuV
 6INMhixGFX7FQCyUVC8Pj9vr4kMB62o=
X-Proofpoint-ORIG-GUID: gPt2i5frRYSK0U6dFc98MKFb6FYlV8qD
X-Proofpoint-GUID: gPt2i5frRYSK0U6dFc98MKFb6FYlV8qD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150069



On 12/15/2026 10:01 PM, David Heidelberg wrote:
> On 30/10/2026 18:09, Akhil P Oommen wrote:
>> With the introduction of sync_state in the genpd framework, any consumer
>> device of GCC and GPUCC which is not bound to a driver will result in
>> bootup warnings like below:
>>
>> [   24.362666] gcc-kaanapali 100000.clock-controller: sync_state() pending due to 3d37000.gmu
>> [   24.371210] gxclkctl-kaanapali 3d64000.clock-controller: sync_state() pending due to 3d37000.gmu
>> [   24.380268] gpucc-kaanapali 3d90000.clock-controller: sync_state() pending due to 3d37000.gmu
>>
>> To silence these warnings and also to have a proper state in driver core,
>> attach a driver to the GMU and set it up as a component device for the drm
>> master device.
>>
>> The first few patches are preparatory fixes. And the later patches
>> introduces a driver for GMU device and a couple of minor refactors.
>>
>> I have ignored most of the T-b/R-b tags as there is significant code
>> churn in v2 when compared to v1.
>>
>> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
>> ---
> Heya Akhil,
> 
> Thanks again for the fixes. In the end, I applied the whole series on top of 7.4-rc7 (previously had only the 1st patch), and so far it works well.
> 
> Tested-by: David Heidelberg <david@ixit.cz>  # sdm845 (Pixel 3)
> 
> Is there a chance v3 arrives before Linux 7.4.1?

Thanks for testing.

Rob has already picked this series into msm-next:
https://gitlab.freedesktop.org/drm/msm/-/commit/0d5461dd40f021eaec452876838a3caa440d738d

-Akhil.

> 
> Thank you
> David

