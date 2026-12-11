Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994727;
	b=j7E3vr0DzH6bZD4C4Cgfml0s8tTcUbD0Pw5OFM3GBVLvqPvirQAhAcvZ0nk4uz2oeadc
	 MyNGLbHHln6gh2LSJdCnN7Pn4eZ3lV9G1ijiUw9p4/ohG1x/Iux6sUqKZ4YzWWs8sS48a
	 ZqeALjVPP0GTYs6wbs/Qsqlgv/trO5ENmY7KM/yfMY7YaSrqrBf8AyT2V2JQ2ZmGQuH0z
	 agZaYqnB/KvMoVRWpnjsLe75Q8Ji9wdaRHzT3sr3FRycUHVNlugegqU44c2HNAO8ZFDQ2
	 yM5ougLeKrynGm2+dBeikriqetw8GDSb3wOsvyxWNolHh64lA0oiRENQgRvjDdID8rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994727;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8T9o4MEduUyBpqpycSCV8IWqsMKevLF4+DFwIQ7NqUM=;
	b=4k3SBiz+3eZgTo6WM8Aj7ZbLS4yn8BM4W/4Qc2PZj8+qXWiAAfQAJLrL/cC0dVxDOTs3
	 4yR+ednNg6lDQXkpWE9gess6aarhoDHihceYZqVEW0is9kdoIqdLgFWVS6cPoTzKGFv8B
	 XG4Fmk9KUfvzJ8b3Dbzad0SZMyL0vzxPBmGPEv11gia9VNnGqFnGxjO+/JVqnxeCJJEOX
	 1eB//f/TGjrsnCxV2yk3whgZRdfCwvU2f3mg0dDKW/IVuEBVWuxQh6hLv3nwFu4k9q17K
	 twSF1v5yjfO/p0i4cJAfBLDe9wD9/WTtN560ePxQHXxMX/8RqJGUQleEse8BylRjTMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fqoOWZwp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="FqIW/YXK";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE352606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:12:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE352606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fqoOWZwp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FqIW/YXK
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8posL904627
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:12:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8T9o4MEduUyBpqpycSCV8IWqsMKevLF4+DFwIQ7NqUM=; b=fqoOWZwpDrlvs5n7
	W8wPBgGqLcFP7/+WCMk0uccoJEZFCudCkNsfHbxJkdhWPnFzbKpxqlzifybdKkYC
	Esk7i6tdNXYM38WLBnyNuNVJ8CYAZq4v+OsxIk9TYbO2ds5QqfNe/LHq0TLARyGk
	m3EO4qNpdcjcDpsLsB75g74xZCisNheXtxFonQTBN0ZXoxJRW1EMq0WZ1qDtcXcs
	v481S4ZdaCcHtDavWVKfNd9E3nELhbpt38Qj3l3c9paiCxKyQFV9kJmoswmcN79F
	sbhbU8vJNAcv7a+34Jmmt2+xBAqs8AAZ7CcJawWfvwos2dktf5+G58e1U6QE5sCy
	62WqRA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpagq4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:12:05 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db02f5350aso21564137.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994725; x=1797599525; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8T9o4MEduUyBpqpycSCV8IWqsMKevLF4+DFwIQ7NqUM=;
        b=FqIW/YXKiuKIiDi0wuJb0P27VEfwcULJwt29sumB5h1z5SWcTvIqzNKPbdZM8z8INc
         t6lITUG1SIhrC8od0G/s08iAlYg1ewSKDW3PJid/r830LRid6N+Hrhy8ciqz7KKuyjjm
         ZbvGwKsgwEcFQXtTJjGCNqbtT2nHC7WbtPv8Rh/7CZLyCXlrC7z/9aU0F7gYf2BdgbFj
         8GCwcZApRExMt0/ISzwqemG/kJ3FjLmEg+ku9irQgG63yWvQr5XIuHu48qhmZz83V+Vt
         2ntwthAsMrGG3VC7BQk/EaP/0F4+I6P/auSWvbudrEoaqlGt+pQ/kFCi7oYlS7bk422l
         NOpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994725; x=1797599525;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8T9o4MEduUyBpqpycSCV8IWqsMKevLF4+DFwIQ7NqUM=;
        b=nTt/KGi7R1G/0Hn9itYUPVD/UwZKTBg4oDMo+eFZ1xG3ogbp5rVn9+PZcMrHHePNv8
         gtLKwI9JmXkTaoSFZXNpiOdO/KX/PTG0xAkUCN8irVVBOGkEa9MADEIMg3FClCHwzSio
         Ga+s3k0bvQiR/tFvFncZyqvq1NnPQLaetl4fv5PG2tnb4x8xgtCGuYmRIhoNNXEOGSMB
         e1zAkW8fxiB+eHXEwMX3T6iDll8Tqu4tnRkAy8ceQVSHhMroQZ6cxR+DeCFZWhUKzckU
         mr2GysHe+ZKzVahfIN31MGKgZ58I9Cl40u7ad5fn0tjx+NjR7SccroVxFKZwgZPGi2yY
         fsmA==
X-Forwarded-Encrypted: i=1; AL+hErEcKWqT8X1KEZkrlCjJUuWLGvSR8rMdN9k1lww2OGQ45W6P+qqbB7CALfvaHclEDlChWFSr2jXyGjazpwQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8TRfoXe2htbK45ewZ4Sv1OLdgD597bPP5rbKq3tyEpGT7dCSM
	rnlWJVsTOYecyJjv9X+lrHi/rXsMvg0bPUd/zolEi5vr+FZL6OB+Jd+kkjzwobf/UIwXQtfxWBy
	8KE8G5MJ4ln7zOGKUk3XbPpEypwpnVMWKQazMHnBSIVKa+Nfz8AJnkJLQeEmLDZtu9xY=
X-Gm-Gg: AZFdTZdK19G98SSO5E06XYDC5G5EUzogAAZiBi4ce2y8sPwLH3zoiYVaHjdJdxs7DYM
	QLNRiF1e8O+XxMBycsxNeb0eMcr7trvBF2Rf+5tVdnH0AE7lfe2NDHbEplL9qSiqP6mLU5u9pdz
	3xRj4dqFCPFjqcwh2AorF7+NR2T2OzE4ofp9vxsk5rYELsgzH0I7yFp444oUu83Ut38eKHOpQBh
	o3fnWNYbyTAVR1gvHuZ1lz0tTHQ9kSzQp21ywF4McbbV0+kThcM4F/Vb7XJ6ExnTE+VZfXlt4UD
	PAdUSSzkfdRAMKnTLamIRhpCyzKcTdPqU9/r+YMiZ/j9ueKtTPOcF11AHCLHtA2yVINltyhuVq/
	eyMHgO+ItlAgl+HOaO9ixgG24HUoq31B1jCBUiEUZdpkxSgdtUqNnJMMRJ+s8WUEjVIhIn6k=
X-Received: by 2002:a05:6122:4a02:10b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f0676ca01dmr1689366e0c.5.1796994725131;
        Fri, 11 Dec 2026 05:12:05 -0800 (PST)
X-Received: by 2002:a05:6122:4a02:10b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f0676ca01dmr1689321e0c.5.1796994724690;
        Fri, 11 Dec 2026 05:12:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950653sm79293966b.18.2026.12.11.05.12.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:12:03 -0800 (PST)
Message-ID: <513aa4e8-0e1e-4241-9f06-d23c91d56b2d@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:12:01 +0100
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
Subject: Re: [PATCH v10 30/31] drm/msm/dp: suspend and resume the MST topology
 across system sleep
To: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Joonhoe Kim <26rote@gmail.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
 <20261208-msm-dp-mst-v10-30-22c4606f51ac@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-30-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfXzlJE6E0wsaCl
 jVrmtXj23o07UQiO3bsTm7v8KFQUv8S4hKxHM5gSjBMg2Eqf/NqAUROYhV++7u9CFKNFpiN4W+w
 unjqQo+WYjf84K29VzmS1iGLVXsUP1c=
X-Proofpoint-GUID: VkmzRk5_A4sRj6ekMS-jDQpB3TjaWriK
X-Proofpoint-ORIG-GUID: VkmzRk5_A4sRj6ekMS-jDQpB3TjaWriK
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bf6a5 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=aEB_Kgjio7g5rf7PxPQA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX1u5AxuVUu65g
 67tRjyH9BzgLbgCyzPWu9ZiKjoL6uNHBFcyrrGJoZ9goJ+TXG3ZIN0Ym0pLvsdtv4SoVsO499xh
 1/rEN1dkhqRQAQb5M0pgsrqfYAy9HxICRhsfHofcIGUZKdv3mg0rySc134yo8qfWbwWcrMPKqCw
 vJxXYXu/qulVYK6g+EjqNBvsc5yPAontYA2/X5SZfrIfDjqVOA/0zffxOXeenbFvT4j6i4a2xDn
 K8lKjuxwYG4FFRKD1IY0QR+WxP3DwCM+r/iCShaJR4Gh2Umpq5p78PiR+peVA4jVrnxgFVAi7uB
 lllo8at8Dkpt/OcbwRNKMIQ9o5GQXYYIvfKbsIhMKwa+gZTxWuaZlWX/Uq5aWhID6UxuEwPAq8Y
 dXtkm8rjGGLZQiJ+XbRNSl+Voh6RLQKgwqPGZze8+Gk9DTQdJYsGy3yBLQfXYWJzJ8qUHKEHdcj
 LIkpo7RD8nBYK0adl6A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110052

On 12/8/26 12:05 PM, Yongxing Mou wrote:
> From: Joonhoe Kim <26rote@gmail.com>
> 
> The MST topology manager is not suspended or resumed across system
> sleep. Its work keeps running while the controller is powered down, and
> on resume the streams are restored on a topology that may no longer
> match the hardware, e.g. if the branch device lost power or was
> unplugged during suspend.
> 
> Suspend the topology manager in the DP system suspend path and resume
> it before the display state is restored. All streams have already been
> disabled by the DRM device's .prepare at that point.
> 
> While MST is active the PHY is kept initialized so that AUX can read
> sideband messages. Release it while the topology manager is suspended
> and initialize it again before the manager is resumed.
> 
> If the topology cannot be resumed, handle it as an unplug and send a
> hotplug event.
> 
> Signed-off-by: Joonhoe Kim <26rote@gmail.com>
> Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
> ---

This commit should be moved to before MST is marked as enabled,
otherwise bisect will be broken

Konrad
