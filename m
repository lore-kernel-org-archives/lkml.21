Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083547;
	b=hKZEeNQqOgRHLUx5eiHJk3BMExakk2Efp96ULHdL+9e7uLmsNd+eweRHlN2WcF3Bv0oy
	 2eBsqaFr6LLUaIbWppFr33DiJ2Chia7zTdaZV2CVEDTcYsUA8MNt7nVNJLNBTsZGJKI6I
	 MvDX+YkGF75YC4J6pl99MIjslsV91qgomOuf2EPY5ndl28Rz4ztV/wZ57k9/yT4c2c3Wp
	 e5oNAnPzBJa8cknsAQMa5eKwIFylUuhWRrAkiE+HX6hnyXIfgyj1Hls6TXr6+9RI876Br
	 81z8g1x5XhpnT+ldzHbh0yy3RGq/jRzzEiIK8VunJuI+Lw2LblXaXqMBI2UxMNyLn3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083547;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pCBYoV8XcBfYHqXmJzrtih+F8Y0rv++K/9Sk2V/tum4=;
	b=HR8NayCZFJcT3YEWri8VZyVvV9VJk0n+CL52NEK9TkuEvNCS+NVSMAose3yS5rbsZyaf
	 CscOvOYQqYCiOchaJbdnv1Mn7uzQcZKsky+j7aOCLbVlWJGyxsh8Tz/9f8unTg6uplKtY
	 2JIY5toImCnLv5KBuqiDSWBTSVzTVtBI57WsbPeCaZBlugWMmWaJ1gvIq6x7RwIyW2c7V
	 qIozvtOMI1rAy0JO9Y/J05B9XoHx8Gg2iKP7ImE+hXfhZ4J/8jOXjYaZWqg3ZmW8k/FtT
	 aXF2uf7VLh/kkUv5dOQdyqvd2sB7xlVqV6VJP3q64DpE/FhKperE4m2ruRymMwtJmqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pX0cSE39;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pqt5stM7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EFA1606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:39:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EFA1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pX0cSE39;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pqt5stM7
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO1aHvk3153312
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:39:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=pCBYoV8XcBfYHqXmJzrtih+F
	8Y0rv++K/9Sk2V/tum4=; b=pX0cSE398qsYm8cwqHCUlKduRI0s/QPyW6TaPaHT
	OqHNFBO4+jncGm1tN+qOkifyPW6uJTTqmzgKJ8Ojx/KXKr/y44CbGA1s8kiAj2Tf
	tTmSXDwIOJvh9TlO3ugL69VnO7Iu6N9AXLwgM15hCNTadHsQpXbwfUPLpilm/VaI
	JgWUZmH3G3ZOijgPjx6nwu0MZ+wTBLnos9bH96NfeumrK6tgLvLWllbYBMiGWqyC
	8BIlgYEnWzNhXxL1OzuR3QurqHSZj5KSodkFojkn2usGAYZ8fmyhpyjKtK4kKNGc
	mqt+nj32soIHsGSXy219mznk/n89WRv1uPR0tVKJRkdxuw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbcek38w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:39:05 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-953c4593a2dso291269285a.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:39:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798083545; x=1798688345; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pCBYoV8XcBfYHqXmJzrtih+F8Y0rv++K/9Sk2V/tum4=;
        b=Pqt5stM70pJ+OBXKkIbZEnNbS+YWBz68bom9BmPn36R9sMYMvFWNrKLHwXenKpgU1E
         EX+3uwCsXbC7+KtoHVkRPiCigU0URL9s95I77jPvPhky2IGiBjByCqNGshSl3e3j1OIU
         x2arejn6DqGWj9NLSeBTTJYHuMFGyI+q8+zgPx29mxYnCxPDmuDiBp8UZmyhqrVQsfWZ
         XuZQF/eAk6HDx3PbDS0noYRMitw1i69+jx28ROKE/Q+be6wtHhvt6pGhRYvq2lCjN7Ny
         gMk6gWFRShnkinGkZvLgpyFQYeElS8rPIwg2A6pqK4mqKCo1HzKTL/QWU+UXNLVXBEar
         Wf8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798083545; x=1798688345;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pCBYoV8XcBfYHqXmJzrtih+F8Y0rv++K/9Sk2V/tum4=;
        b=WfEPCyaPJqi0aISLSjCTp1lC096fAQlA1ph8elAcZ46509zdIkh1q0D36Ua4bnuy+t
         PF2SMJfDh/U8YmKLr0VyrN+arOs6YlrLomcqbCyLDxf2kbZOMgfvYlKtWjwyujsLg2Il
         jDeTW77TVbFHRwt3SqM0zcKeQBJeuUBZbUM3JTMpou1y7uBhr718IPeIV8Rj9i9Nf+OY
         2RZGFgh+TfNIzWVDS0OIaL0h+C2HWGhWd+WM048R5LLcSw9uc/dJ17FZ7QiNDCiMTFPN
         1/xJsaBupKsqtLEf4cpRg1QxzpG7dgi2rWm+l3WzMTcf0EyeN+U/OgbPmvBM9C1pSWyt
         099w==
X-Forwarded-Encrypted: i=1; AL+hErEqK8qO4CFYuwCRUwRAAoBLcU1NnIYIWL36egdGsb0+VDvvjfEvbQRARSCckSJILI/ii22ZTbRUhnv6egU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0aNVIPd1w25uzOmEjq7pNrmbGNaK7ElXh4VeeE0qftqVmZ2OJ
	L8YUYSFSwGiyCEdxu1RoYpco8q0TsB8VZA9QMfsIqoxY2FoUsBXecBjDTSXCwoB0r6THDq2HLFO
	Ug1vvVpBzrE14cL+DYO+TiD5RhfrDj98CdINDYLTm+z3W1HFVl1/6TRyfwsRebU6cEkU=
X-Gm-Gg: AZFdTZclUBtxfMU2VcRf3ibZyoIhaYFRWZvj1b2NYX3PBawyv+IpJ5TSsYla0IoTBWb
	qTwljDRTfapH1AQ8Aj5+Coqhgu+Fe+vYw26PzFE/gqFbgy5sL+4U4El0JCQ96zsSHvN4O5IUYwP
	64uNnUrDdL/fqMnw05k0Uet4hPzs4YiwDqimuuCYq0ra4FMh4DnjYathzenj19GPiP3eX1qlE7q
	HiZewv+5OWBs/fMf+2hZyx8XarU4GR5XjaHeWz/TkiXKxN/0vHWYsvPvlqLUS3Wmh2XIJ4crDKB
	6TqLIDD3oSeD1K7CEVSXzJ6GpzwDUL9eRJXhIHg2FKb0C1ibNiaf/HoL+yJ8b+Yvp+ttT+AnABB
	MzbbE0WDoIsxoGjsRuxpHxLdTDOUxGGw8jmK9+F0sDPdftc+4OiQPF3464hmBNthPFxKAFwNLHY
	9h0WHtETv1EBLdX7sEOjWua0BEHWCXpVGq99VvfsKjJKTTVPf22lCrTPh1YbgdwWDd8aOOXa3l
X-Received: by 2002:a05:620a:5405:20b0:94a:d25c:ac3b with SMTP id af79cd13be357-9562cab866dmr1072659485a.81.1798083544700;
        Wed, 23 Dec 2026 19:39:04 -0800 (PST)
X-Received: by 2002:a05:620a:5405:20b0:94a:d25c:ac3b with SMTP id af79cd13be357-9562cab866dmr1072657185a.81.1798083544107;
        Wed, 23 Dec 2026 19:39:04 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5869dfe4csm2470522e87.39.2026.12.23.19.39.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:39:02 -0800 (PST)
Date: Thu, 24 Dec 2026 05:39:01 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: James Clark <james.clark@linaro.org>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>
Subject: Re: [PATCH] arm64: defconfig: enable the CoreSight ETM4x driver
Message-ID: <fgjlurcvspc5gksa43qrtebvsdfyttycp7bxo5wpf4zmmrnpyl@joqkfawfrf2x>
References: <20261217-defconfig-etm4x-v1-1-f4b32cf52fd2@oss.qualcomm.com>
 <d4936196-358c-4326-b8b5-8fcb8b49b1f7@linaro.org>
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
In-Reply-To: <d4936196-358c-4326-b8b5-8fcb8b49b1f7@linaro.org>
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2c93d9 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=c7Jtw1WQN75viMHN_gkA:9 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: 2iiLAiWEB3l4AxapSsex6Tu7Q4LaUewN
X-Proofpoint-GUID: 2iiLAiWEB3l4AxapSsex6Tu7Q4LaUewN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAxNCBTYWx0ZWRfX//xAdIADhOfS
 SoSNw36kPS8D5ke9fTbQkMt60FKr02qseKb/TZ6bhRKXebxK5+6iISZeOuN4AfXqpPS6tuQF3/I
 P6YxMvQmr3c4Tsk+lNJWAmJawWVf51o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAxNCBTYWx0ZWRfX/0EddAGvUdSS
 YRt5/hywj7xMUew/EF+MHptkZgLW9RRNyIzNMaVE/sM5DMPD15504GKRvJRnyY4U4laY37dxL7x
 fODzGw3G3mxclLJCxXEEpnSYsNH/CDC/lI4LF8VHk5jk/pUaopvKqvSdZPjOPXlyXnXLLrAX4bg
 J4GwEuol58c1Jasc1maOyFXAbzN11e/S4jJyOKSRRdQ4TwJZuMeNW7WG5dnMT2xxmYgFBqBaUji
 slHnWM7DV0K+RQFbsXtIbS7pcuTJhbMe14aIedQEsbeY74U10N8LRL7EdS4clOChdRlCjBGfFif
 7oHMhFNCtc/n7B+8Ir8nnMaERWsAO91lX0LIduYZN8v8kDlbETAB7lZiQu9ZzVwILcmc31JCezD
 ZCjc1L8r8d8IACzRInN2b3D0DBGsfzbyGyBJtvG+9OLPcKHKyCgieDNjHWGvjdtwh5B0UWVx0gW
 +ouEm77Zssaw9w4Mmbw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240014

On Thu, Dec 17, 2026 at 01:41:26PM +0000, James Clark wrote:
> 
> 
> On 17/12/2026 12:44, Dmitry Baryshkov wrote:
> > The ETE of the CPUs on Qualcomm SM8450 and SM8650 is described in their
> > device trees, but defconfig doesn't build its driver, while it builds
> > the rest of CoreSight.
> > 
> > Enable it as a module, like the other CoreSight drivers.
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >   arch/arm64/configs/defconfig | 1 +
> >   1 file changed, 1 insertion(+)
> > 
> > diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
> > index b1d57aa26cff..ddd054bae0da 100644
> > --- a/arch/arm64/configs/defconfig
> > +++ b/arch/arm64/configs/defconfig
> > @@ -1840,6 +1840,7 @@ CONFIG_CORESIGHT_LINK_AND_SINK_TMC=m
> >   CONFIG_CORESIGHT_CATU=m
> >   CONFIG_CORESIGHT_SINK_TPIU=m
> >   CONFIG_CORESIGHT_SINK_ETBV10=m
> > +CONFIG_CORESIGHT_SOURCE_ETM4X=m
> 
> Hi Dmitry,
> 
> This selects PID_IN_CONTEXTIDR which technically has a performance overhead
> and isn't desirable in defconfig.
> 
> Now that we have ordered decoding [1], when using ETE with virtual
> timestamps, PID_IN_CONTEXTIDR shouldn't be required anymore. We planned to
> make a change to add a new config that separates ETE from ETM4 +
> PID_IN_CONTEXTIDR and put the new ETE config in defconfig. Coincidentally I
> started working on that today, so if you don't mind waiting for it we can
> drop your change.

Sure. Thanks for the explanation, let's drop this patch.

-- 
With best wishes
Dmitry
