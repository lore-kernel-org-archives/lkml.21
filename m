Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028892;
	b=kkdqfsNcM9vgJOfmCjJnGT9WZFxiqp0IOVnfvZkUrR/5pM6oLdWcn5fw0o3u4yuSCUFe
	 RQAbvL3xvr4pwBTqiRQD5hvbiDfPCE+oucZtoUXacEdLHcsYti7kpm4ejl1bjNzeRn2VE
	 /su9DDSM3/vwNwQ9W6uOHlWdSdsOX3Ev6+ON0SHVEjAnQSPrHVO7syKWRtl1ZNwjFnfzJ
	 9BuLyNaWHVsMZ+ucrkfgxuzlFZqvUvlsiXpFSiGS6WfQh/dkPQ1eCpKdWfEbVBdFrAQUJ
	 IYR38dXZroq9M3MXlJXm5Xfs7LTBKAIZ7AKN7odkHnEq7pT5zk8RO1p5+F6ajPQkU5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028892;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=M0dLqtrIvZ0HF6ZoEvYaErZFbL6Sfyo+YY5KdrgIJyE=;
	b=tUh6nxQ8a8yqI842ZEB5vhN5nQsYqluXeGwA816leoID/6k/JphPPfM8i27p62kp8Xq+
	 SFBNDFSzBrVjJGXQV6/gZuY5eMROq9A6mMISYiQw/jWJRwHe0a2rkKRWIn6M3AyGLeg27
	 DiRtkHdxV75Ug7c8Mlc4k/T5BrFQV9b09oCJN8Ngtbx+yUQT8YrnUndivSLGPuzjZy8ig
	 0prIrYEEPU5E0lIcJ2LJlnxScFlYmugzps7IntAq1TsBnI2XDXK7NBaTE7g3gdN+tPqBY
	 7jf8J/5mEpmIS0GfemIGmE2fM//4s3obEAwivE1c/9dNTcK6myUL4+Diywda8TzFnjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JBMFu4fS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NtkcZm3c;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40999606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40999606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JBMFu4fS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NtkcZm3c
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GYca2653932
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:54:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	M0dLqtrIvZ0HF6ZoEvYaErZFbL6Sfyo+YY5KdrgIJyE=; b=JBMFu4fSRTYdJK9h
	2007PUiV8rBIDa1m/HnvH4E5wu1Q7YGl35/YEAQzTaL1RxXW67t/VW5coctdAMQR
	Gtwn3A7+UbxzMN9cN4FTlHeve68y6rtuvC90+ug7aodKUMBDNUVkfS/+J8jyyS0c
	kPl/kNp/QluTNHYOACZTUuTp4+sepfWJVkLittIfcNDbxXcEYfQZ7QNkhqTae/By
	q/dQKrkx6sZMyxDDG3t0x+yhvnkvbffa+Z6ssv07GE+seA/mkg1RrMbMxiHBICqS
	hzOuA7Ssn7om8nnsPUASqLXeOINOkwV8XaUDywBQ4VzUMHVgsn72SH8sMOfQ4hjl
	W03GRQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnentcy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:54:50 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55cbd8c22b1so16689881cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:54:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796028889; x=1796633689; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M0dLqtrIvZ0HF6ZoEvYaErZFbL6Sfyo+YY5KdrgIJyE=;
        b=NtkcZm3cNklwcMCeFynUcjXmTIRfNX16ElbZF3wPO3mk1UptA2gjuWGKoz0fUroIuT
         gdlsLDY94Bm8dwVDb2VF9Uk3SrZVKKJsTDUmbPAA/jo2M5yG9wnbEM0enMjYkTqqWD3w
         z9hZgPoDw1RUtZSQxZc9x6xuAGp6jVisoi2vGpVhAujhT+g5ivHsXjSaUTRid3eCqdU/
         bIuBlGpWYB/gMdOM96go1hzm1rGskZjSwSdayJqCZEvaPzajfzHKLct6V91EwHGXIedn
         qznwH5YdRQS3T0n0G5pb770TppLPHAz0yEcof4TBPCjw8tE/HkTVzpJujKfAV7qJhR96
         NETQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028889; x=1796633689;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M0dLqtrIvZ0HF6ZoEvYaErZFbL6Sfyo+YY5KdrgIJyE=;
        b=UW5c9FHuSQkIY8tNm5oykNf4vw0Nl+EnKRCS0CULtaQwTncGkAm4dp/2zHm//qqBoG
         QhMPicRS225JY5youKhEJObWHbGGOZn9wPa7vlayxFNLwPMFQw0RfmrXKhvNi13WKy0W
         KPg7W6ROJcaM19gojZAS3CwIus+eCkRav4JZDfnd2J5kQ1vp+XA+q6eyt39UkPPmiFtl
         GRBsPlVyEZmzZ7iIM4t4PkY4wNomvYZvNLSB+Ne7Ty1vo/8yKA4Y+fQrHN0L8qZiXNOz
         bWdJPG4tTfM7rnx/BAPVD91dbZH+HViG5iwALgy3dZSiAHHP4+gnt/v4bfuPtg4uEWEW
         Xp+w==
X-Forwarded-Encrypted: i=1; AL+hErFwQb3tKHJnDMPbwroTqcSQwwAi9NZUrobECjhMlcJEq+e2U4kw7eqOCXW+/+WJuIWLdML8K+XMLOZH6+s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wOy3dGKk5Pfx6zWtmIC/kZHlAcW26/Km2PjJ5IT6/BVD5TPZf
	nihl9Okj1RUcUko4bhmorpd68PekJXkuCfwS6FZfIrF9CpBnXH43y/8lkh/uL7HMDiJyDUcQz1X
	WokQYFQr2que3sB0cqIeHFEM1Dk0B1qlgCDRKxoo5JgL/IHa8y3/75Rjp52rypQZgVww=
X-Gm-Gg: AZFdTZckms26w1G0tffjr9aghEkr71nl9WY7zDSLEzbyQSpTOlpawqq7yGrk15PqwWH
	yNO0YCvjtd9L3df2C+J+ClZke2QiqX98za1WylV3+GU0cx0Fm6IItE6MX0jYefkB/l5MQEN4LOH
	NYTRT60nLHV/q53Eq/AVAFkRmqgrFVTtKotoxCwzYrGYHZK6x8buvm0aUE3zRdz33lHoICsjcYn
	+9gY+yaW6QAx4NqrSNvqOMktmCYiWBvFg2eII9JYmab1cMW/vKDlTC5WJMtJbK3BGRX+3Hn1z3d
	3hj+nA4PqRXqudMtQvEMc1P5uzI7x/SotmtNpY2Q9XVriVtGUkgToGzK5lvUFqg5/D0vxAV9KMM
	E9iXQ63AbRQWPlnfVkQ61UERNTrULBQ6JRyi9ai+mzkWuxxIAuBXsOjvuvYaro0BMlbQXQJE=
X-Received: by 2002:a05:620a:8b8b:b0:949:5a32:af48 with SMTP id af79cd13be357-949ba96eaf6mr4749954085a.3.1796028889404;
        Mon, 30 Nov 2026 00:54:49 -0800 (PST)
X-Received: by 2002:a05:620a:8b8b:b0:949:5a32:af48 with SMTP id af79cd13be357-949ba96eaf6mr4749952385a.3.1796028888979;
        Mon, 30 Nov 2026 00:54:48 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba37108c8esm14251828a12.31.2026.11.30.00.54.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:54:47 -0800 (PST)
Message-ID: <7807a6d3-1bdf-4a5d-9f55-3a8c2f107aca@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:54:45 +0100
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
Subject: Re: [PATCH] soc: qcom: rpmh: Return the first error from
 flush_batch()
To: getfeus@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>
References: <CA+m4KrAaEbbZywwCq38BqvTuh9dn2+23br6N3FYxB-mix_+R6g@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CA+m4KrAaEbbZywwCq38BqvTuh9dn2+23br6N3FYxB-mix_+R6g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: HyeLg7bn4h9fuEGLp2UeEES9mYBDiCV9
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d39da cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=yL6Hs2UbvR_GXwSJpO0A:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfXxizW8c8u1sjU
 LL7kImCG1pYkEy0AULNXp8q6OxKjAB10BINNv3+SK5pTnFwBvNf4wg9BnpH0IjXs6Zl1/K5hhoB
 jQ+dL7ScfQS0uAeYVMQFYwSR31D4OKGlEkaLurivqj9lLe5hzrl5wlQOyv836eN6gcDkI5T28Td
 hArRq32XOZxM8yzF0IoXKRnNxOhPQacrlDqyAHSABXxL7v9Vl/xiu1pqZHaXxkG7IjfL2Z6Kj/Y
 RFkwXzGw0asZmFtaVBZZFEhH1JSJnE4k9wjky6OJtci3dTihVkrqO5GbnVYIvw1j7XOeGQut2Yt
 fW7KCuR5WIPOLAahAN3+X5QupnHmNfjSI4TJywPOjjJHRMP6L+KYOpajYLfkEn7Rv/bX07upfPB
 AL+ZCT44HfyoRfIFpdKhHQG2nIKAipFVHPjpGleCmJP9qILRrJd80uYrRVHdr0kWX2VsZTWdyEA
 a/Tvlp4aCr3A+KEKkUw==
X-Proofpoint-GUID: HyeLg7bn4h9fuEGLp2UeEES9mYBDiCV9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfXyrcxSmH1bL98
 fW+mBays6jV+HaR5MoK5f15hgOdJMhSzMzXZqYaZHjHdzpp8Z8Uoca8XIFSNqDyrFyGnt9ctzOP
 jWkfOLcvUW6LB2xyxlnbJUllYwlM9F0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300035

On 11/27/26 10:31 AM, getfeus@gmail.com wrote:
> When a TCS write fails, flush_batch() breaks out of the inner loop
> and continues with the next cached batch. A later successful write can
> overwrite the error and make rpmh_flush() proceed even though some
> sleep or wake commands were skipped.
> 
> Return the error immediately so rpmh_flush() stops and leaves the
> cache dirty for a retry.
> 
> A mocked TCS writer returning -ENOMEM for the first batch and success
> for the second reproduced a zero return from flush_batch(). With this
> change, flush_batch() returns -ENOMEM after a single write attempt.
> The ARM64 kernel and modules also build successfully.
> 
> Signed-off-by: Lee Youngjoon <getfeus@gmail.com>
> ---
> --- a/drivers/soc/qcom/rpmh.c
> +++ b/drivers/soc/qcom/rpmh.c
> @@ -334,11 +334,11 @@
>  			ret = rpmh_rsc_write_ctrl_data(ctrlr_to_drv(ctrlr),
>  						       &rpm_msg->msg);
>  			if (ret)
> -				break;
> +				return ret;
>  		}
>  	}
> 
> -	return ret;
> +	return 0;

I think this is intentional. We may have a number of disjoint
writes to different endpoints in the same batch, and some may
fail, while others may succeed (and not have any dependency on
the prior).

Konrad
