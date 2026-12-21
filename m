Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836903;
	b=5qhNyqOArRp8/FroPI1Ox07qfjr2uwkcpnv69jYnOx9E8Nxp+Ln5mM891ojYjzMKD/em
	 aRfc55txGC9wwTVIpbQHj/3ihGnWxXmAhUfOLfmriyn4r36/M0qvJPTsM5VS7gX5WSJqs
	 S1gj7bBmcon2V7sGTdafxqB9Pj5dnWf846Bfnq101k2k9mbe2e7BSe3kcDJeEgxGZgZ1x
	 fF9uyqzN+NIkojognwKWm3GedZPZTnXqqZ6lbt4nYhXLpKGKm0xfmOVEay9smUHMigsRh
	 BlvPmrR5s8wYGyTeum79X/afQZz2vxEOAXPKw9sQiGsFQ4QjdFMTDLomwN51ZqVZqhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836903;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1nqVOWrsouT5Kmbu8JYHjUGGA01XzfT+CueF5glbNYc=;
	b=2VAXurCsnInGFnmY1qURNrdsYDapMwfUghQ7EXKOasm8d01QkbjAHhfMMeQqCAl6b8XF
	 ykeYxgD0S8BpqlHG6ze0cr9GZBNf9QNBBlHvDuZSW98hvXeqNd0dor2IwjFu4GLftbPDq
	 rcT3SVTRj5PONpuafMAINbt5QP9UijbfeWE1NGwj+94agsi51IlTOQ7uxAddgN6+wYF2U
	 nvf3hjERmCi+wF1IA3EgB+zFGPuRm9m/UM7cd6nrHbONzE36DP2sFjb+YjxFVdHOlv5/K
	 LZS+sURrZe+uG7EbalMi2oLdesHg62o0uHfRdMuRaR2PjWczmJ/d29T7TVdbQH13xiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=loilYiq6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UoMTJso6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A470606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A470606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=loilYiq6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UoMTJso6
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL625L63319052
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:08:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=1nqVOWrsouT5Kmbu8JYHjUGG
	A01XzfT+CueF5glbNYc=; b=loilYiq6KxEDG1oIlSfqr7e9zyhLYhguy7FUdSyi
	0ol33ffoqwCVImKdHK9ULAZ2MpZ9Pjx+AwcNkkJJHq2INMXvDPHr/N2QGskuQ3Q3
	tV03VmlBafa9ZDepk7pVEqq1uFzm0tLl9PxWdAt+Gkcrg44CLPV5ee6Kp0KQjKua
	gyJNQpEGEsCicWCxHG/iXVcarrh/+RJbTjE2A1rXVRrI4iafJz9jFlenDabpP1oj
	syLJuyxRDPgl1f6gq9b0g7WAaQmmnuEnbZisoLcDg29On7awzcm7UVokJhWtdILS
	kb7IoxQYyIYFxwX9Joao53n9K858aNatJgSeHfcGeUEw+A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6r6qa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:08:21 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso3762967a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:08:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797836900; x=1798441700; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1nqVOWrsouT5Kmbu8JYHjUGGA01XzfT+CueF5glbNYc=;
        b=UoMTJso6xVOOomP5q08sXmZWIbCrdjF3LSjC7+04ixXAFX4wbIZsFcTArwLYxxuZrq
         dRxNRTrdZr5afs5bhtPBRQ4ehxg1Ombcmn+HUuqclmmBe3j9rDFIKTKvaGn6xqXVhqH0
         JRKjh4jaP2+AaVFaMNSTuABYVciDbkEsJglb/UEzKZNpvCpyYsKueJ/0Nq406c6vGLEi
         D3mOPzXZhjBhWjyB3skKcRCo/IhxPoKy8yoWA3GOmQzefLDDkm4Bd1atSrUF3Wvfk16u
         sAJeEGQFt81SvehStfGqeMO7YzYEYoraxgWB1w0sHHkeuAg8pxj7H+F4ah8gLAuYrtRL
         Wjvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797836900; x=1798441700;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1nqVOWrsouT5Kmbu8JYHjUGGA01XzfT+CueF5glbNYc=;
        b=SP2X4I7XdTCOvFJ5Ola+w/m3GfP8ZuiMDPtSCxGJyBz6lGQOrzGPNvdO2IlufcsD1P
         LdYBdutt/mVi4rR+UJZLPSUw9uS95HbE4S9JZu+UjhUXyrbeaDgK1leMr4zNWUZeovdj
         oXoL1E6ol4eaoL1mECeSa7MJZftd1Wl9G6kJFxNq/divfDsvYboqoB5VCi51oB4octEb
         vL7npaqMwSNgfSNlbzREHfI+sKx8Tg2sDiQjeEPRL19XqidQFUR1Q1Mpk2SDlmfyRFkC
         O4mkC0lAfYFTmLtFeocyoCAHFq0o6KxfNAToa382k4d+DVTmO0g/z/8CB4JKNmvUscn5
         Y08Q==
X-Forwarded-Encrypted: i=1; AL+hErHrT8smSgfpjvOpJuyrWHXh26qcjgiH9aMkc6eNaFm7E3VutPmvR9pylnHOSXIfvLzZirW1JMbIB/DF3Ng=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpB6r/klFKTxyKNJyxdpv77nwr7nYzW+OU4bXAb8bZ7NpJwl9B
	Vj0idMmwzInr60BKe9ljNp2o/KicF/mkSL41oisZx4MoLLj39JHoJb8AgkBTcPN34Xww1VsUGCn
	bzhKXqkWl/OI0wZIPB/G046/HiyjZUUcDS2L/1DtM7A9qHbby3eNX1S/2cdZDO79yoiI=
X-Gm-Gg: AZFdTZcVTTvRvo0F1ax+Z0UPQXT0v0Wk2t3jsGnrWij5jqEXipaxsROJY3BQn9thZLS
	hJwZM93Ka0yJbEcVCSoLeVkQCsBWWs0kHKW5fScegabPOpPMkafLnCqrJi0oaAlD+AgbGrbeh4Q
	zZFIi+7vjUtmbM10lYF/0cGfyhR6yO6K1drJxHd1ZkDrIp7AXdr16s52+7jMz1w9vfhdwl87eed
	KeFyppMDWLf01uJXiwbn9N+3ww7OLoy6oeimclzDx8IWi2GxIl2ewkcUipjExdE7TIwVtwDilBl
	ERgvHyFIDZqYYc/dXRWhORBjSgyh0b5Wl5eUzrjBPuF3XEW/Naw9QkAFrGp7pusqR0slpqb8jU9
	rEokrHhAjixYpMcl7K4hGWTnnN7sPZTEVgepFAK4uTlJmGyJsi45RUccipO/VMa2xWsKgqKbGnB
	M4hJdvbq2x29z1c+PeNTSEN3pu5Q==
X-Received: by 2002:a17:90b:53cb:b0:3b9:b5d0:5eca with SMTP id 98e67ed59e1d1-3b9b6a7627bmr4322872a91.60.1797836899992;
        Sun, 20 Dec 2026 23:08:19 -0800 (PST)
X-Received: by 2002:a17:90b:53cb:b0:3b9:b5d0:5eca with SMTP id 98e67ed59e1d1-3b9b6a7627bmr4322852a91.60.1797836899517;
        Sun, 20 Dec 2026 23:08:19 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246258b96sm4591101b3a.29.2026.12.20.23.08.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:08:19 -0800 (PST)
Date: Mon, 21 Dec 2026 15:08:13 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: nord: add the missing CRYPTO0 stream ID
Message-ID: <ayjQXbWGSF0i1vPW@QCOM-aGQu4IUr3Y>
References: <179774152738.10793.9216951725057115256@oss.qualcomm.com>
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
In-Reply-To: <179774152738.10793.9216951725057115256@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfX5s059G8vlAxK
 oEeS8mqgI/LkdMOIfj1iuHAAq37U0hf8Q7TV5zi2QCntSz/LKsXwwFBy9/ed/Vum4wqL90pFMc7
 WnDS9jWqKkcWZPjH5JOr+1NM78m+9b0=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b28d065 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=amYGazbRMDbzFMItDzUA:9 a=CjuIK1q_8ugA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: h2c-nKhLjwkOj-NksQrObGVZBOIS8GZC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfX9JQZhTmuTwP4
 RWZp3rzy89rls80ePWEGDKDdSSX5E745YUxVyOIWa8doC9DvQcsVApFJ5H/dCHvp7uVxWK+HwbO
 1lbQ1IhdACNgBPKNGW+I4ERNQYFJsyuk8fE7cq/IWdgf1nBKpQ7lx6h0D8UeOLLVJokgNy5wUn/
 Dj1YFSBj0UVBtABY/X9GJQo0wH6eFfzKcQrbirdVRdHbhO6mJWirpV2/OdqGWzw0iWglFWRmpiq
 O9je1xNNK61MsndapUfqDLrIo8jG+/vwZMum2QYi3Wbx7a7YT9ErusHT9lGLqeot2l8nhCkDoi2
 VSQD8fhnocDmwreMHKky6Tn9TlemSuSaPEzLndE7Gn5QHcaxI2V6ISVm9UaW5ONZ8Qtq8OVo0PY
 bSynThcXBkDBOcmW6KtHeWzv2YXQRrDw7XOGLUr4tWcyUHNoTJbQQIHnu6p1sdPwA2k29Gwm3R8
 L+5OJyK27c8G01Au/Tg==
X-Proofpoint-GUID: h2c-nKhLjwkOj-NksQrObGVZBOIS8GZC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210019

On Sun, Dec 20, 2026 at 04:38:47AM -0000, Tyler Baker wrote:
> The CRYPTO0 BAM on Nord fetches its descriptors on SMMU stream 0x1689
> while the engine moves request data on 0x1681. The crypto and cryptobam
> nodes only list 0x1689, so the first request pushed through the engine
> resets the SoC.

What is the setup this reset is seen? I would like to reproduce it.

Shawn

> List both streams on both nodes, as on other Qualcomm SoCs, so the
> engine and its BAM share one IOMMU domain.
> 
> Fixes: 5e97460df08d ("arm64: dts: qcom: Add device tree for Nord SoC series")
> Reported-by: Bartosz Golaszewski <brgl@kernel.org>
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
