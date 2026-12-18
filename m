Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595081;
	b=wqLxudZPXEG1nOy/0VxBZyJrnu0Aw4RJwwG5COA9/XDq0B2J9u4uiSqCUp6nrvSRM1yu
	 q5pOqmg950gVdAjgFC0eIwhq+GZcsgLJgrVuw/cF1HRwwm7Z4qMrqgWqXT6F/wu0vHZI9
	 tBSKNu5f74iFRCXMCKsInAZtcGqhkk5Wi9UL2xl5r09zuIg4J5zInHn8YwadGT9ZOKWFx
	 2c6UfGJGDiWBjRHZML17wE6FZsmNnhTqoGglBSHBOSyt5kV3naJC4SW5cxqJusOsIwoJ/
	 P1I2e86GPI8R8oLrfBn/cW/d2NP73KLXj3b5tyQxAAt/Mh0R5zOWq8bReawPhlGMmtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595081;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HOT16iJZPig4be6FfIRu+jxi1ZOEWn7E+ZqG0shjJz8=;
	b=itK8+w+kVGvB5yP7QQ/A4o/QNzQmuYT90L7YZBXa0ENLvpWTZ7fJv86YFhDUTU+81zXj
	 kkrWcWEtesaxuQvxU3VfwIXamdSsU/+i3Gr7FEVyhEs1lzU2EO5t8OilhIGicT1cVCuVx
	 lsGm+loM18lEmPsSRpQRvTR6p1Er+VI2kxwtqCVzU9BrcCPfjOR8WxQR9pm0VJhQlPGZ8
	 P1pRXqujb/9IokWUtc3jUs9Xclk8Y7/qhb45cza7AAy2y8sUoylYQ7nlhJcCaRD6pbNEr
	 5sB6phJXY2H7hXrRzJ5OkX5Kb1nrieU+fuJ+KiZ9je02x+6JpiWWcI77XcPElnSV76w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I5z9yqTf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S68ZhXyj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383D9606A334
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:58:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 383D9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I5z9yqTf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S68ZhXyj
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg4FX173459
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:58:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=HOT16iJZPig4be6FfIRu+jxi
	1ZOEWn7E+ZqG0shjJz8=; b=I5z9yqTfD1EfB/1imVAeEu4x8Gr/xmUEojGM7vh5
	RfNqqOfY0aeqek7av4cWHcXbW0hBlBKi5rVETNU/9pKsEdThC+4/QEfUBx9RR18H
	eltybPD7U00rp+nUKSdMwFSn+/1A4AH+Kauw5Fz6bxIo65hpMQxUvbG7hcNFXcD4
	aksRDUb43Ey5gOczS5IhPk2+f1g2HzaS7BYrAe+KzuJZE8f9EcyZOi03y/Gk5pHz
	oa+Ao4kHPJbM++FgBh/BDPY5c2ePdub+qkijD9wJe6/4UCij8+9l5smRMA7Fdzhk
	Jn7DOvLjG+xhrGl/HgUJH7rVkp03atMXlGZDD7GYuP/4VQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vmy2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:58:00 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94e82c0d587so340231185a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797595079; x=1798199879; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HOT16iJZPig4be6FfIRu+jxi1ZOEWn7E+ZqG0shjJz8=;
        b=S68ZhXyj9W1ZPpoIlxK1tMfF4mbtcbcVsPgOW2Ng6jYdLYbyKi6nwGwWx1haAnFypf
         CYYiWrg9af/7kiAykGMMm2+Ni8ggOblGx9pmI7TVY1RTHtegEt7mQng7qANF3B/nPOVN
         7qI9z8Mme5+yqLu275OlJZC86dAfpZUFG5UeOuKheSsuSk4ZyurMQZDP+S++z4O9BCJ2
         BxWCgC3klPO9IVLswPbZiZZWOYZRp806HMafHQ6ckOKGWG27oGkng53j4cQ7jHk0n5TL
         AUZ+oX8YzI6aPCmBpuETJFj3eXN1NxipJOibcagd1i7IOyXC/4Lyhxr2GUa6prcErwr+
         R2Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595079; x=1798199879;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HOT16iJZPig4be6FfIRu+jxi1ZOEWn7E+ZqG0shjJz8=;
        b=MWGgEvV/v7gePYEIVj8oXuZJU2X3u1Axj5VMiQ5i+4u83jw9KSg5vjjlRD3VUwysXS
         4Yd3HnzVA53hAz5iOpUNtSiNh+C4nm48BDI0FBukyS4eRJfhib9HOdLFe6lZv3MfFT/W
         ffptFI0wXeqG65n6oYwLv5tNOE4Ej9qVzn4+5sp8wvcg2n+Q+ieewjYpZUTURG1moVSQ
         1F5uSjX7+U/uQANPZ3P/QIm/fhwE0FPkcbI4Nh6QIVs6soDf12ROoeR//DYgqtqHnL4x
         ZKzrnT8qwX/whHNZ7E9hio/y10AS1f6WCGqV9N7z1XtTiPtCwHVu6YD64s03gEeC9jp+
         z6dg==
X-Forwarded-Encrypted: i=1; AL+hErExT2Cm+DvF893XDczcvzXRNJ0IaDZbzf5yQZ3HwCuCWRwFH3/TApx02nH66EB10jK0VyGGUSjkvZvNeKc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoJgr0ubJxGT/kfuM8wVNi8tml5BkvG68lx1pHjiM/yz+hJJix
	GxmUCPuiv4wWFNJKVYmlz60oUfl/OMe/hgT4Mnmn/6yiEjrAMMIPeYT0FNExLhfmnYteQG4Pm3m
	Dy9J5e2QEUSaDh7HVSkJAHZDXl0krGrNuuBKVv6y4t8fEEQH/y/rENSqzVN/HzARO6YM=
X-Gm-Gg: AZFdTZe8U3Je3iJEzdodA6SSmineTBpi+lGXnYq1rHZs3McuUu8Tt+LUzmX0AF4SKGd
	/kipKquc9iy7SQQhXdspyqpnkRgTHg1vtD9uz7kh/Cgd14JZfcPTrXB5H1hp5fWuHmCLYilbM1N
	6MNj9s1xFzias30RRM5ZftB1Z5Avw1FQbAZHzudGzX7K3KKgRdvQDfjAvFOIo8InwaWEcEpGAss
	aI081kGTivhbQrEmWVBMXUyFV5RXgk3tggBh1vhg9heempV3EVda6Fpg0fuAyW/w23pi4xm6Bro
	vwUkwozqKYmdEtnyc3TpSNuKezElEalSnbFeo0mKBOube80Ql6hweii3WQ3TrEHvSaFzEW3HL2n
	2u4hyJHF6ndBQ0oSERn4IrIfoDFBSOMFyAj8OP7tN2E+tlewjSC4KlfE/tif0sbxWltwQcNkSPz
	F4fh8F51gXsLgddA4RmWsjj1356TFT93vORoF9IUcU3LM3aAdAKgc3ZjUekqMnQ8mO7LOq0gjf
X-Received: by 2002:a05:620a:40c6:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-94f1346392bmr953037585a.81.1797595079378;
        Fri, 18 Dec 2026 03:57:59 -0800 (PST)
X-Received: by 2002:a05:620a:40c6:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-94f1346392bmr953034985a.81.1797595078854;
        Fri, 18 Dec 2026 03:57:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043e122sm2396755e87.76.2026.12.18.03.57.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:57:57 -0800 (PST)
Date: Fri, 18 Dec 2026 13:57:55 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 00/11] media: iris: add SC7180 support
Message-ID: <p55h6upgk5v7sxsjhvpfbvhju6ypzjbfibd4anhndhi3geujer@5u4lwxkp4ok6>
References: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
 <d7945d4c-650f-4e99-bd18-86f0dc7b3fe7@oss.qualcomm.com>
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
In-Reply-To: <d7945d4c-650f-4e99-bd18-86f0dc7b3fe7@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: zuzlQOPB3fKEb0PqApNZ_6ADaw6D7wFl
X-Proofpoint-GUID: zuzlQOPB3fKEb0PqApNZ_6ADaw6D7wFl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX3bsnzvVCiSNE
 2Ue2JHlsVXlf9syYH1qn2frVpmqGg0y3EO2Cu4vFG92GxrpxzTlIClgsUbOpfAX5UAioOAfVazJ
 m9A1rmei3yFw6u2H8LY0DvqOpPs211aAIWEfVpf/16EZS1DBBl14X/0ER0s15O3UUdOhsNmaKFf
 oovfu+KuC5S9lHYWzxcL2jKRKpqM49krBPzODWkkdHvQaKmKFDLBaptH4oIr9I5TaigQiOOB30p
 OGKIJXB52Y9+cHHN3c6uLuRUyoIFG+SNR3MllUQvdZsdyAtUtKhyjm+vYjacl4opWzJSR/LkF+9
 RiS4mBnldXtfZ4/HqsQn+pPPeByRgZmXYG4t1t/MlqqwlIgiGu/49hRdgV43V109fDVgFvWL2Ua
 eP74VeDYwF+oY1++WIHI2EV2NIHkmoHbfQNItlvtCJJA1E/ekayw8iftX0+Q0zc88vkt43dA6MR
 r0CnJGyy5fJQTsyl6ag==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX1+ANRZM+ylwL
 8Huuf8QFgS6BqNAgohOD4CQG7bPWgWeMvV/NopeZztXcqLQv9KjOVNwGHKS6scERBMp9SsOBVDU
 azWjnJP1RDb6ircAfXPX4vPNlMNo5P8=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b251fc8 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=kpI_bFNhS16sppGhzYoA:9
 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

On Fri, Dec 18, 2026 at 12:31:18PM +0100, Konrad Dybcio wrote:
> On 12/18/26 12:26 PM, Dmitry Baryshkov wrote:
> > The SC7180 (and QCS615, which uses it as a fallback) video core is an
> > AR50, so far handled by the venus driver. Add it to iris: VPU ops for
> > the AR50 register layout, platform data for the HFI 4xx firmware
> > (qcom/venus-5.4/venus.mbn), and booting that firmware without TrustZone,
> > which the trogdor Chromebooks need. Venus stops probing these devices
> > when iris is enabled.
> 
> [...]
> 
> > On SDM845 (RB3, with the DNM patches) the series was tested with both
> > the venus-5.2 firmware (VIDEO.VE.5.2-00023) and a venus-5.4 one
> > (VIDEO.VE.5.4-00064), which the RB3 boots fine. v4l2-compliance passes
> > on both the decoder and the encoder with either firmware:
> 
> If that's any useful, my sdm845 phone uses 5.2:
> 
> QC_IMAGE_VERSION_STRING=VIDEO.VE.5.2-00051-PROD-1

I think only 5.2 is officially supported on SDM845. Using 5.4 was more
of an experiment, mostly because it needs one more quirk
(HFI_PROPERTY_PARAM_VDEC_ENABLE_SUFFICIENT_SEQCHANGE_EVENT).

-- 
With best wishes
Dmitry
