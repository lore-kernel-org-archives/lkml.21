Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601361;
	b=R+ENH+50p93Up6JWMjlZlE1ksrqXZY6OXk4gJR2eeryXwFQG58fa7f8hga+fzoAyBkOj
	 2eXlILxs60kuOB5gGkk+yQiRoEHq7HamVwcgTASsIG4XICFSUQvzLay5CdJu5yffWDGa8
	 jAStlVEjwnfBG5/esfGRi95waBMuy6TfP+DHx3K+wRTqov650jOt9zHzMCYa8OTjwTc9g
	 ICyZO6SZM4V9RH/aFD1bsEwJomln6Vi6T8+hYaNbjHb4pC9TmylHTvZfGOvHnCU7KTtUT
	 Qn5+tgaRU5x8LZAqK/wiNeWnzwsj5+9BeIMlRwF5QJyXzheXxLyoIMa9ywwDfVYnTTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601361;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/WpAdOPR+V4wElgeALD5Mz6Kru8X+J0BQ2vhB6NdeYQ=;
	b=XweXZMmt7s8S7StvWWl2aLantzu6BXhftm0I8oczSzRHX8QdVMbodT9E5LxhvJr+luGH
	 3/J0Rq0+pVgHStVNiAwHY0PeeGCOfHnMB6v3RFNDRfPu/l2ODwcqmvhg9HfNuWoZ+tR+L
	 pkgk0NxnUcmnQXjv8f+5WOlrCIZuBWq6g/3ESC3xllvPRPEn+v/hFIYrN3uunY2Symm49
	 mktuB88A1mIjWqKOKGE7bPOvh4CbD2ODb+YoWMsfkhEJdF4rn3fMcw2i1e2nQVuamfFw6
	 ug0GPzL1QczK5mI7KhrVy+0ebCuyAwbZ7hR3wlxW6BWrYSuEHKsDIx8XJMiWa+yHBjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ddoViCgC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gpc3Q69G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACC3606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ACC3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ddoViCgC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gpc3Q69G
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBftkV2075176
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:42:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/WpAdOPR+V4wElgeALD5Mz6Kru8X+J0BQ2vhB6NdeYQ=; b=ddoViCgC6rbUwIlf
	HytoiXvkfgRt/uDNY2qEKCCDzhd0lGPnhOrKQdfk+WkeR4HZ4QLOQvScif35GQZy
	YaHgG5IWBO4ElALJd5RJp36/SI1Nxj1stfKCZKULv6EnEZxMeVqTiipyJU+VIATJ
	4imQazboWQ2MPNSBPwGPV1XSpjAlIynYFrMZ74Cav0bF9zdvSisNpp7x5cVMETz/
	+7SBfzEQocqcL9g54Fa5FN3BOmIoMoToYVv6tTIdGbIWkLSsgsjAoEtRFe0TiwWk
	hHY86OyddNOhFhasUz3v0lWOLZ5JjbXBreKZFdTUaSBbYuM9UM6oomOl2gHSn7zq
	04g/PA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5akbu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:42:34 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94fb7740639so26611285a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797601353; x=1798206153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/WpAdOPR+V4wElgeALD5Mz6Kru8X+J0BQ2vhB6NdeYQ=;
        b=Gpc3Q69GyvxpM7HkSkxYcM+zqmJ+r/BnEv9px3cwR940qBYJY6M29FP3x4WkWfMWXu
         yrESSeBjsFuiiiFqxCkzE3h7WvDJuMuGaAod3hjHoOrtDduicuueDV/sbMN5KORFkf25
         46CQzQqibsZdpXCYpfPyGOe8w6lcPLxE5sDNJhvnpMbiWuHzDkLW8YFfnTLB2jp8d2a8
         wb6b6cv8jGq87mbygI1bRXX0AAYrsZVaBn+KrQS/5kec6zm4tdjQKRYk+xXFL/vl9W65
         fC9ckOni4w9hV/o+bZQ9UOoQaqbW8EQW8Z0ubquZ7KFxYXCuTDKM9zL7b6pW83pYdOWm
         rfrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601353; x=1798206153;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/WpAdOPR+V4wElgeALD5Mz6Kru8X+J0BQ2vhB6NdeYQ=;
        b=nde4Gghu7epaAiNfuaf+3gSDC+IvL+554PRlTdUVYF/EBFTdLHuvLMYJ8i1mDAMwhF
         sDU4tYVfULVRf3agvXBW+NfZotgJ1/tRWcJDWdVqCfHOG9ikWGvzC/qLVN8b4jO0zO+v
         hSMgN7+DFcsWYImtHqMfJbwIws7n3MEdEZBYbZ8CbIKWZMCy3znC3kyC7i4Yy7MkINIe
         CCGDbLfdfF1J8+nHpcbkHjHBCft5R2iIg5melF5Crv2n+x/sen+UTjAGduEmhyU8RJcx
         9z6ObeZiUZfdqGwdQ8fn8ZBhWNSyfV7mcY7tBLpo8kpDwGbimy9abY9ygFDkPlWMwEMm
         wXvw==
X-Forwarded-Encrypted: i=1; AL+hErH5gTuVgG+H20NENjYrtu9li8TWpUxTK4EQ35yTsAEKagt3nghUVFzdvFY7dBcOdZiKET/vhACbayUbAKM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtxRXuqgzvyWlK1rBTGexM0LM5ww7FJHw+KlupVm0/ihtUxagi
	T+9LFdch4sO25nzvru1e3xcS0FWkpbO75fy1ri55c5RrMeTG/0VzVstD5K4EqPe3AJ8a0DqvcHW
	GzpBomvvezcLVNUecnEqLa7ZmhIkpK3bvFdQmEzEN19BZ0VVqH46e8mDc9PawbnD+oMc=
X-Gm-Gg: AZFdTZdlPCss0igDjaZI3cFef50RC9v4jwSdZ0mxctrsnVq+q90W09XckpzsSLtaRVf
	GiXds5JScDv7qo2jDGvaY6i00z35/7BZpKE6CpFUyDYhI6tkSr0Q85h6iwKfThgW357J9bF8jlf
	UjFyDuwTz79DsElkgGCfj2rR6Xypam5HWB9k58JIECAx6BxbNZBCONG8Iq+59dZ5PshhVmUG5yM
	vpeJvZ28WmGkkssAlOa+LVH2rc8aXyP+4ck14oZpsHJ8zbk5o5dHJtKBmegiQ7Pf8Np+3Kvqfpr
	sUd4oZxBr0GhWY1djWwFs7E2iFvpHG07T5RZ4+ejCZJqYohggubFwFgDMGgqt3niX12lme7ICjN
	R2SZ5diy3xTOZmzuQxns600gLTi0+a315DF4rsEa/yo9XQZQ1rO0kCqPfUjXkNDJ1bX6SvXQMVM
	y0b+u3nQ==
X-Received: by 2002:a05:620a:8e89:b0:94b:65:7b8 with SMTP id af79cd13be357-94f129af5b1mr844782985a.3.1797601352851;
        Fri, 18 Dec 2026 05:42:32 -0800 (PST)
X-Received: by 2002:a05:620a:8e89:b0:94b:65:7b8 with SMTP id af79cd13be357-94f129af5b1mr844779085a.3.1797601352267;
        Fri, 18 Dec 2026 05:42:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28464sm3934360a12.14.2026.12.18.05.42.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:42:31 -0800 (PST)
Message-ID: <f1873610-9d29-4f12-b97f-34c17ce88df6@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:42:28 +0100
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
Subject: Re: [PATCH v2] soc: qcom: rpmh: Preserve the first error from
 flush_batch()
To: Lee Youngjoon <getfeus@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261205-rpmh-flush-batch-v2-7d613ac2dff0@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205-rpmh-flush-batch-v2-7d613ac2dff0@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NCBTYWx0ZWRfXyYSlKOVFiFpu
 haOwq89yeWRFLzvDTVxWm/zQqTPu4n1zuLBgk1ygtaxmofJ30vVL7rV+D7NMGWX/MTQ9II/fvnw
 pru/y0X/HMm9SarNpUjkNb7RqThakeTlROn2id4jJfzgKNzJxgLHMrCsXK6I8PDmdRTzDN16ZDO
 BUBZafaA2/c4cemsHoxlzZkf9TA4wnCwssbEO4oB+t3GrpqyBV46ChCdVXFsO79nQ689batcz3D
 wtYnoArF/a/2C1XENE8KqZxIjWsF9tTJtsRWwQhMjMhea8ofx+qJdXC8n9C/dqj6k+UfbdTSd0P
 b3SCGTTUorIAmXKJYACgDgrFmb4CojZwfubM2Ac6h5NRc2gyG8KSDMZ01d2DXE9lfVXmLJQeqb1
 7wP4pGiwg5gLCrs/WoaDH52PHkJcKxZDZLDuczyB9mXbDaz98lBfaF4S5kzha3Wrcvc40X34muD
 93hIbcIe9Kld4ADz9tw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NCBTYWx0ZWRfX1ww68jXMbg0M
 uqcyBm+YJryeNXvYb1qyjQibyUfvaViVr62harlcnfgGAJBLWrs+wxP0ZA2YVv/FrykBtXipl48
 0hqjr+EuCZ0GtpmlP+XwnB4zILJ0Nec=
X-Proofpoint-ORIG-GUID: _QMLoUQR9KkI_Wxs0klRwWYgf5fu0OyJ
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b25384a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=Lyd-djPgaPXrKW6U5S8A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: _QMLoUQR9KkI_Wxs0klRwWYgf5fu0OyJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180054

On 12/5/26 3:42 PM, Lee Youngjoon wrote:
> A failed sleep or wake TCS write skips the rest of its cached batch.
> If a later batch succeeds, flush_batch() can return success. Once the
> individual cached requests also succeed, rpmh_flush() marks the cache
> clean even though some batch commands were never programmed. The next
> flush then skips those commands until the cache changes.
> 
> Keep the first write error and return it after walking the batch list.
> Continue to try subsequent independent batches. A partial flush then
> leaves the cache dirty so the next flush programs the cached requests
> again.
> 
> Fixes: c8790cb6da58 ("drivers: qcom: rpmh: add support for batch RPMH request")
> Signed-off-by: Lee Youngjoon <getfeus@gmail.com>
> ---

I'm not sure this is going to manifest in real life but ok

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
