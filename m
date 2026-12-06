Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796552888;
	b=Gr8wxXVCE96OExisx6O9PvEAys3EMQvmdj4zX6f3oHyiZw+eRnzbGIVZmqCpkaBTEtwm
	 Sb9tJCmhqQ14Lb66W+oZf7ytZbvNOXObnwklpOmiJbuJm9izaxv4oos6SM+iGidM6jvj2
	 7sf7kldfFASTjOO1FMw3mcftMlETPZFVmrdmFTtEFBCu+VHWM5rFRabtgR7/bEV/5DF2x
	 8bQIoKZw/REzrmXky6F4AZUsimsBOk9piH4wTdflH5yDb6EKx/dgG2I83s7iVNvrYxWoM
	 Z11oAF0aNSdWV9R4TjXcwM8S5YGvMGnjjIkpNl7xNOskAFfI1CIkP7zFssn7dSUrBBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552888;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aAYExVLpLaR8GHNs/esQPp7vochUI0HgPTHlHGqhf/s=;
	b=lo+7WbcCQgObFCZi4pO5A8HUJ7dhUxi6fyyXoIHz3aaF141b6zjw1n1mHMPjNFQ4JNHV
	 wmoBCiMUQQ8EmCyIml3yApEmt9DJohDMexvWIKgOWGVS+6bpXpcUvOY2OqFlGncTm1HIU
	 hB29B+3B0RZ8Cr0NoiT5o/35Ovj00njBpTmWnkNV+on/Gthq16QSF2bww676V5RtZIdSx
	 /7hFXV9iLZ2d4jc2z5r0Aj4tISHK5OxK2LDOaflRSQNpK0gdYvsFXJT6YTnCZSmdyMmFH
	 o18Oy0sqHgF9DjADIHhOEDxwejM/3qx7qATzLdpekMLe1x40OkjuuVErevR9CBdSEkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VejPkxsu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="I/l9sL2e";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E323E606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:28:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E323E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VejPkxsu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I/l9sL2e
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6ALlGZ4151798
	for <linux-kernel@vger.kernel.org>; Sun, 6 Dec 2026 10:28:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=aAYExVLpLaR8GHNs/esQPp7v
	ochUI0HgPTHlHGqhf/s=; b=VejPkxsu5WHqA6xmL+O/tTEywQgZDxXaDj1zvxeb
	EhFgw8lRpOJTo5PS25MfDCZ0QmKZmhF0DGeLsZgUNKoO6nI0UcovyYYjz5m+9rsp
	TlX3FY8o0KBC/k5NW34JSq6SX38usrVidCUNAXN7bCGl/8Smjxp40mWrl1KthQWo
	qgkHrQ6S6xT/YIQBY17ixhpLFyqPqA0NKnFkc1pE32tDZnkNbOAGg4xrmSJbA3M1
	HJnJmFL3olG0pTYZsiyUvQx8MP8cbeRVXfIrVpDhA3ba1hJjhgggxmDvco1wggO2
	1Hnt4XVcEVDRHfBlULQ7rO0yeU9slkzah3hGwBwnDSQGdA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtkb6h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:28:06 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a7d3639e1so385544485a.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796552886; x=1797157686; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aAYExVLpLaR8GHNs/esQPp7vochUI0HgPTHlHGqhf/s=;
        b=I/l9sL2ebgG1GdqdHuSgp/JVATzkyjEfCeKWFTNcymvCS/CFoD9XiSR6IRK5R9z8Vz
         vfTLNuEb8PlGkR20zRgF6K3KkVF7/ac4NbI6j/6ECsURxwidIUAm9lmfI2yMYXbDWWe/
         J08c1uYsa2GoI86rGcjKsM1x3jhPYPPc+KJmPI5mKfA8isYnSjLwXHOe0aFZBFItZ39s
         nxta12aSdqQuA3Cr6cmSfk5SGriBNc5g7D8/88GVkvMztJWtXzCSbYqbf+Y5p69ZTXLw
         txz4NAIUlT9Er6U5izPQQRt1p39DSgc25Lrf/PwSc3lpftbnZB3ffgETeHRrBL4Khz0u
         QzPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796552886; x=1797157686;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aAYExVLpLaR8GHNs/esQPp7vochUI0HgPTHlHGqhf/s=;
        b=JcrK0LEvENWs7GcUYs7nuvMBVplPDh3E1xbpkhD+4bwHAKqlgIhZg1S15+Clj4U255
         L7Me0bYs0kWERBigxuS97FLlaKZ2MVryB+M3NTlixPTaTz8gRckzN2/ZqFtZBB6afvBj
         NvWDOqAQjAxRZLzupzCRV9EKsYT0VxZj1KwAVbOAcM9LYmP7rJhcHYF5JHpiJ318v9mW
         OEYiQg4ahkxK6zhFWD2cpfC1gRW0JETxQOzNzkxMjnvCN4A73jai2ANL5ScYseRr3c9S
         E/Xd95polZ8J33FpruJEi2aS54lHJdaqGeckdPkclTsDp6urQz42Y57eH9Uy3ZkK+SXp
         W1sA==
X-Forwarded-Encrypted: i=1; AL+hErGqMqG7rEb+iBlhsGJo5y+aBewZlfaPxJz7hqv1ELz5sTlxwnBhag+S/doWlY1hK1gNHKSY+AoCP9SspUU=@vger.kernel.org
X-Gm-Message-State: APuU4Z85RL+euXGh6m3QxQfMaYKVLGQqvdrhRI9Aev/AGG5NXDW5cpiV
	E20nG9fd25fKkMCQVmtiGRp79QvV1O2Gsf7lBlwjWejez8ENvAG2ZqMkPhrH+qt5muFvuSyI7EJ
	IJZ3ng9/bkaPHqPgBditcfgNIKBtXHf2Sev8AEZP6B+eW1TBe3DdbxJ9aq2B+N+LJNOo=
X-Gm-Gg: AZFdTZcAJQfv99Vb7RbeMG6n1l+8uTTaVlRel664SVaJ3Fg8VnYJlQNWLc5PgAIhTmN
	ADX5wqRp5rQrWBea1dXEm/XHIjiVhgSfDlGalR9gjwvdOsMa8wg9kn0QWQehbASGUJ2+Ccsumgh
	ld1jwqjKFrpm1GRPbprw85SlYLjbyg515t6i2S8RzEu7c/UJO68NKQBveJXSUlOMCYSQCsQ2EdD
	TBK2ClhXzB2uax2K40TadM1BJLvNZ0nCbjbAY3PDrhQvhhV17sv25RCYPTIz0huY4dKUbmlY02X
	dLgsjY5mnIpQkcB5Pz0EpRhbM7ILHmDltwpAfHQsWvsWqDD2GbqHOWfrG8ziOvDhi0fhPKMBKES
	5Qkg7X61KmF2ye4sqnRsZjKrc//+lBGQ1qYRAxFFV0dYxDbEguFL82QnA36fpC8aqPtiqCCdLlz
	YG6X7o3XH2tKMEVQ6S3sUWwB/6t+XegxZdohaTFiIytXjXoxERHdFJvWzlJ68X
X-Received: by 2002:a05:620a:468d:b0:949:7b15:95c9 with SMTP id af79cd13be357-94a82dd939fmr1133404785a.39.1796552886043;
        Sun, 06 Dec 2026 02:28:06 -0800 (PST)
X-Received: by 2002:a05:620a:468d:b0:949:7b15:95c9 with SMTP id af79cd13be357-94a82dd939fmr1133400785a.39.1796552885496;
        Sun, 06 Dec 2026 02:28:05 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b02561aab5sm954611fa.19.2026.12.06.02.28.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:28:02 -0800 (PST)
Date: Sun, 6 Dec 2026 12:28:00 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Vladimir Bely <vlwwwwww@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Michael Srba <Michael.Srba@seznam.cz>, dri-devel@lists.freedesktop.org,
        linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/5] drm/mipi-dsi: add multi-message batch transfer
 support
Message-ID: <gkeiv4bjhikjv7yivlwbhm3hzhl7oc22nsa34narb3zq3vlwwg@6hcaanxhizuc>
References: <20261129130026.581466-1-vlwwwwww@gmail.com>
 <20261129130026.581466-2-vlwwwwww@gmail.com>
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
In-Reply-To: <20261129130026.581466-2-vlwwwwww@gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNCBTYWx0ZWRfXxRRwUnn26Clw
 CF9qSHZJx6kMHttAZpuUP4snsGlo+fG1Lvp9eONHO7OCuqwf0esqSt3MPCEQU7+9twadF+E+i2J
 mbimVhChI4FViUWlxtLuCxHdAnQUGU6craixJx4A/Mj+cLd7A4bfxF+ztwPRR8AgFClWWndLtPc
 RvfSlbpqcMplCa952uR2RESrVhal/AdYPkzKxDVhMq6rcDAlLM6NftrENfW3rBkYD12hdfuPXE6
 I1myKRSqKHVD7Qh5yIyfCgHKtEEQp+S7fvbYkeoN1miuB3+pHGpDiXZJsL/RnOa7Q1OA7E38/SG
 mOAQxHjLymefzxUzPa0zCvdRZcHGZAlwYB9p6mf+R6nMyXgm9rIM8CQ4NgNK14WEUmsEHSfqWov
 uZ/abyO/ak9OPD7YGAGhC9Ge7zH+C+R7znU+hhohdr8UuCp0z1Q9lqA/SIGz55wX6fIknxIBMN5
 6iXtB9cK4sYGzbH2hlA==
X-Proofpoint-GUID: fP8OrnaI91rauC7F9sl73tBOLDOkydYl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNCBTYWx0ZWRfX73GlrOnoBHCT
 WbrrPiqzeHoiUIAulUT9d4sIkBHa3dHdawLm5hyCPG+ZqBoR0XYPYMJsJEj9t5lAWacn9mrstxy
 Y4bf6UEzDw/l4DW/AJ/+Vz8VVKmH9Ek=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b1538b6 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=RPW_Jz2yqdamE6R7XVgA:9 a=CjuIK1q_8ugA:10 a=ZXulRonScM0A:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: fP8OrnaI91rauC7F9sl73tBOLDOkydYl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060034

On Sun, Nov 29, 2026 at 04:00:22PM +0300, Vladimir Bely wrote:
> Add an optional .transfer_batch() callback to struct mipi_dsi_host_ops
> and a mipi_dsi_dcs_write_batch() helper (analogous to i2c_transfer() and
> spi_sync_transfer()) so panel drivers can submit a sequence of DCS
> commands together.
> 
> When a DSI host implements .transfer_batch(), its hardware can pack
> multiple command packets into a single DMA transfer and transmit them
> atomically within one blanking interval.  Hosts that do not implement
> .transfer_batch() fall back transparently to sequential .transfer()
> calls.
> 
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
> ---
>  drivers/gpu/drm/drm_mipi_dsi.c | 98 ++++++++++++++++++++++++++++++++++
>  include/drm/drm_mipi_dsi.h     | 21 ++++++++
>  2 files changed, 119 insertions(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
