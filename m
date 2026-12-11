Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001648;
	b=HDKGUPHL7FChnR6/aWBNYDV1/Sb9+iDn+1ENuD3wV+NdxdiUhU8ymTomyJCCBT44W9l8
	 GkW2BGpI7Wg5JNTIiZN7tBf78FJhCYz+EeCKONAgRPo6d4HxE+I8abTVOpOks2zDcvzhm
	 wJNTVizqwqCESS0r8TT/OAGYMk+UmmY9Ez0xqpqEYaa2W6xZO44YwgsGp0WQ6P2z3/jQj
	 sEo8IaTjqFn71BPAdcJ7I76bJL6l/EKavOQJ6J8+FcGMVEIbIGCtudmDRIzLmmSamuHnF
	 HLbwJH3JksVBxsqCgLQTYkj8xzYqm2o97V+aV9do+qtH8AWJpbpjG0fVfFuRvz+iWng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001648;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7xCBkHYqO6kJKJ1t+g7cyuZj56umEFSKQuEuo6up9d4=;
	b=f4RwuwNMyoeCrVgQy3Tt5YHzEI6ivGgH+aV+/81EuhnmmTNG7DIgy1BLtBlSySYkLxPp
	 qtiMYWlSIon1ccv9xX13HjNxSAntn2pgSHRyV06T0z8/mzUu4GkOdRU1oDe6l5qEvvt3D
	 D/npyB6SxkdV9I/15mkn9AJCUuI21YxEeZmC6fsym4pkVa9xWlIh3sxsv9QKIa7lFx04s
	 n5xkc0aldO8W8H327kyXWUt42XF2QAc31vH7lv2G0pJMxXF8dmMf7PUqEiG4Fpdkaajzb
	 yNU9Qezg3hFBF2xUWYHejv/rqLrP0sS3NWlLfuGGtR1YwtYav5rOyX4KjgaCTt5UiFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mxupE4Qy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HoIsjqRm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9614606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9614606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mxupE4Qy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HoIsjqRm
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvj5d141144
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:07:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7xCBkHYqO6kJKJ1t+g7cyuZj56umEFSKQuEuo6up9d4=; b=mxupE4QyNUZNLn1U
	P6hwCpbA+thoDdMyLSK86vSw9B/YASPBgIpZiVdqYjwOgbHwKlTcoN9g+/fBwHcc
	xZZYwVyhT39H6cZum6L2puG505/8K8Xf7x66WvsE1sZptKDm+wDUL3uPCz2uT+YX
	GEvhZKybfFtyzVDafGAw895pj6jdGc7I/Jfh5JvAKozJXT6lSn+aWxAOpIc6BFJu
	6YGz6is3VXBcrfBdWzZMSoYDuZGZRLqb+WJH/kF5W8kpTpVtz/JjKANEEMK1wwnp
	fDyID3AxpdjlMF8MyjrSeT/FLg7CyVybb8uGbQfitBXHNyAL6crxB2IPaHNk7Eok
	nf8p/g==
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdbsbg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:07:26 +0000 (GMT)
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-4a78d710886so58163fac.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797001646; x=1797606446; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7xCBkHYqO6kJKJ1t+g7cyuZj56umEFSKQuEuo6up9d4=;
        b=HoIsjqRmn1sQe0PZ7HrIlCrPxtlkFFcgmH7yLUDLO2wC/kAz6GJMNrdiWLOygBLBFw
         9bX2bckWV1am/mIY2dk5le7d0i5ulpzvaKwfyMe6oV7Py0/usg0cSCgIKH1pGhBPNoDz
         6LE3hdwfwWj0uvCg6Vrke//5nnY3Dt8aes4HNp0z2wS09CnV/n/O7/Ur8o7cw9MfxUZI
         PDGjCO5Tl9ihKGIYMurucWJ579FX4zmR0d09OPj3JkTW1vN9owMopHYT974rvshJc9+k
         ijW2qtzz5NxXuS003736mB+i14vvOJWU/Gau1a4ArHbOlqUtkXZNtrdBVHUki7e75Esb
         jB5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001646; x=1797606446;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7xCBkHYqO6kJKJ1t+g7cyuZj56umEFSKQuEuo6up9d4=;
        b=QYBoHvgK4xd/JHWEnbv6wrr61e2HnI5zIwjboPEhx/QZDHZVzMKNQiFaYl/Fkuz+gA
         gRJpR5MY5sPNBoe1JvXjQH8tCtD2sdRf/Wg8/s3ubnNrIyjSAke0YPMVYadQzpRneLdB
         tywWSV52iKJsmT9jLguxogBzcY8csUo1BxAZFRvFNv6HPe4dkEeipbPPiEhtx3WuvrdM
         g9TX+0vaTIKdhX7PZl7kgiLJPuyrptZGtALdsOAZcEOVLE4Bfemd5fq2MbfsW9U9zLrP
         f2Ar29rE70e4k+BRSKY/5+0O7XFAEtv+T1T5Mjub7Zo9qy5l5hcVPcCYmZc63Dw6j17S
         MSpg==
X-Forwarded-Encrypted: i=1; AL+hErEnIZ7kKFYhvwIWMVUVnEngi4/GqWWinqvxjaLYZ7wjlCS3nrSaYUUzxXne7r//DrMYfWhE6UY//zi5AvM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jFFbr8oFB04wcUhM4csJyOWKbBrR/0+BnwLN24mLYIISWTFV+
	df175qX0l5Q1048fAiSR8mJFscO5yEuP4csiDa501Z/NwBwp7EP+F01xqjlE1L9fwviAHCIx3sf
	85H9SGHfnU4DbYb28xBxjXFexl/zBqXSToDhu20EdkImCWpPaSgIoH/Zlu45sky7+kHw=
X-Gm-Gg: AZFdTZdKSGZFx0gBt6saj1h7ar9KLJHkYL7eC00gE7atSzIZxgcSPHB1HY7l9teHpH1
	PxL4B0pVb5JZyqJvaJET7yKDQrMxpL8gwzS21WnLW4d5zS7y/vx8HDUw48aovysVN54vCi0oh4y
	e0ToGP+NeDm3+bnNjquKrWO4MXG8hLju62/7N2mG00Emdcc8bISs+07s1zE/kiDK6NCP9qr14Xa
	AkTRkKtR+j+0OYDLnJZworXTk88qZKSlIk2gnnkiJLj9BugSeA1gDNdrHMt9hrGuX/4BmvtMvfo
	W0qqsJSSqX1mr595musSNzJzXwjz7LTqCesI/iJ5BH2YcP7TP7E2TMbInHwRr+3QMUiWbXiB8EW
	nAiJWSi7AYMCt3Gi6ai9dKPMpPu/YJVvxRz/6gzo+UVlFbMJQ5mQTNdwZ5ATJHfeGtQduESA=
X-Received: by 2002:a05:6808:3d87:b0:572:f9ab:c2c5 with SMTP id 5614622812f47-57fc624658amr4030504b6e.4.1797001646033;
        Fri, 11 Dec 2026 07:07:26 -0800 (PST)
X-Received: by 2002:a05:6808:3d87:b0:572:f9ab:c2c5 with SMTP id 5614622812f47-57fc624658amr4030450b6e.4.1797001645464;
        Fri, 11 Dec 2026 07:07:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0995022sm90535666b.31.2026.12.11.07.07.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:07:24 -0800 (PST)
Message-ID: <5a3b9e77-6597-43dc-8e89-4d039333149b@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:07:22 +0100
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
Subject: Re: [PATCH v2] remoteproc: qcom: pas: Request stop before tearing
 down GLINK and SMD
To: Jure Rebernik <jure.rebernik@luxonis.com>, andersson@kernel.org,
        mathieu.poirier@linaro.org
Cc: mukesh.ojha@oss.qualcomm.com, val@packett.cool,
        linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261126124207.2665762-1-jure.rebernik@luxonis.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126124207.2665762-1-jure.rebernik@luxonis.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: kMjR5xxi_qrnH-D7A1mu2vf-YMGuqp7y
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1c11ae cx=c_pps
 a=CWtnpBpaoqyeOyNyJ5EW7Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=AJ81uizOjVZtwfvo78EA:9 a=QEXdDO2ut3YA:10
 a=vh23qwtRXIYOdz9xvnmn:22
X-Proofpoint-ORIG-GUID: kMjR5xxi_qrnH-D7A1mu2vf-YMGuqp7y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX+qDznNQL97/z
 iYhRDZSR78AN+U4O6OBzTjgccYq/2Opdc/EwK8ZbjLvyYQnvUn1mJkdfrYaxmEDsnrJSCk6QsTY
 DuENZR/v76RUlT4P1qyzVYLllSknBlhGLDaVTOfi9VF0yHm+ax6CennGQKdZhbk2fCr9zZRZ2vw
 Tf3JqvNRhZb5Z1v+KPirXnH/Ob4WK7xWynUDR056yFmAZqh2rMDeLHCqg4OLRpgXtLNc9Z8VVbw
 J9xV76BsHWUJmGLPYsKt/z8BvSVCvcFEbO4SVKU+NPNcVrgxKSCopPtPkwTiTuVyYwaDAe2748r
 ZZ/CyDlhywmx+3nchldLM0LWuX6IPL85kX8VCkyaPvzqosL08cD9TI9uAipSfskmpI8cuiDZv9+
 lVWIPOHE82JfpaQ1s45G0FbQhTMf4fVrI7iqvfew7UNc/37N2Jd5rJ1UAlvYA1vdQDwGrLJhp0J
 s1zgXEsy8oXdme78WvQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX1/SnwMtdgA0S
 5pfqHOhfmCthFISnGMtD0cWHoqWXhBgQA9xUvFBzJrUgsONwKOlrCzOHlwayqiog5HvW+RBw3Tz
 n13ndovi//qzxDlJMQyStaHB+X5uudc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110060

On 11/26/26 1:42 PM, Jure Rebernik wrote:
> On QCS8550, a crash of the ADSP that the host reports, for example
> through the remoteproc debugfs crash file, can reset the whole SoC
> instead of restarting the ADSP. On two QCS8550-based boards, crashing
> the ADSP about 4.5 seconds after it had started reset the SoC in 19 of
> 42 tries. The system stopped right after the recovery started, nothing
> more was logged, and the SoC was reset 6 to 7 seconds later.

I believe this is correct.. and a number of my agents believe so
as well..

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
