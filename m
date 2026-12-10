Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900069;
	b=iigPKmQrCiPl9XDdaEeDgor1r74D5ITVYV6Mi23CW79u7cJ1b3r8dLLlpfT6xIgBI8j5
	 XyMuBrrzX04knB8jMfE7U1ZU35fSIAWP0qu1/t5631xzwzPm7kgH4HzhYNONfuVhrmPsj
	 1yp+EhBTb7TwPyYGiBCAPLxG9pMfXRcwqhflbFlsnFYcaW0/21z8SnVeMd9IQk3LQUp2/
	 DAjIVwPizGCvMvcQTFVf51fSYl0XweYegUlElHINhMWAqtSaRUISY8C5EvN0a6rgh/uuh
	 Jj6MVh9a/gO0idkoHTmu5q0b7aDezDPPqrTvjhQUxg6SNjMoCZO65+g5JTPf/mMBLKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+lDCc4zpcJOWYFiK0E4tG5GISNW+W5yY8TgVPx9M0Sc=;
	b=5p5d9XRN7Z1tKbcRed8ZIKedUpbLAt5M890jO5XZ31+XbKgVmtA+8VjAUOa5jKPYfQDd
	 YlaD1rxt73u0vxvM31rhC9D+Knv2gzy7ALXCDFXUAC403o7+4JCye3Jagsn2Y0z3Mw9nb
	 aWlLN4MyKVdBMGhPby0O2bXpJPej7hz0T3pFN9T6TsFOyL83hwLyG0LU8tWJcSzqdtRQV
	 nykRnF5GIKQctJSy+Yom3KKm1lA9SmDQ92A2eqfB3Nnvyyqbbwjbq5mzJFb8d8vwjexrU
	 HtEgbzW4vcKoOPD6whTsu3zMmKs9J7ygCo1OgF1wsJtLXzoVsmgM1ankEvYdJFYsQNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R4mUxsSe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T7txW47M;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53BA9606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53BA9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R4mUxsSe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T7txW47M
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6t4U92749157
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:54:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+lDCc4zpcJOWYFiK0E4tG5GI
	SNW+W5yY8TgVPx9M0Sc=; b=R4mUxsSeGHu5y+ca2dIUyjBYVK5OaEMP42QpOArB
	qriq2r2wblngpzAAoU9cW/cQT1+XbGpY9+KN+9uL+2wdPYMZCJh5erQAqlf9lGMo
	AkFgSRHxYWwA+Mzp4oNI8ZZ1/3j+3JH8aNI3TX8L6jgz6FJeMnEr7X9JQNJ8Xt6i
	qOpR3TwOxhj6FXgFXLyKmLegK4YVWse7lG2z3omm4o8Hthg+W/4fklwoqvEWxeR2
	xfgxlTziVqDWuj6c6K7J60Uxk12uV82z9wrABlS97rppDS/xPU+T/VMF81wcjg5S
	Qq2O1ZvOQu+E5ruwnXMRO3fpjMNJdduHa5853vH5bPMA5A==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bbtyc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:54:28 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2d5cc693fso324378137.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900067; x=1797504867; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+lDCc4zpcJOWYFiK0E4tG5GISNW+W5yY8TgVPx9M0Sc=;
        b=T7txW47MzPrhlEtDYGvQ17uc3iYRTHlyAdCJ6rJfQwU25Gv/ddjLyRRnpHpNdyexNB
         KUPhRDL3ToGradRPAB4dqw9PL5xUlWd4yK3wN8sQ/herTtYjGa8ni7UMUaUBtM4UyD6x
         KGZWOCmFRyF0vDUkQ9ZpyDIle3wTKlCEg9cUQ0IKxBG6L6OlprwtqfRl9e+C6AY4TRoh
         oYphFTeeQJIK16Nk1nklSnBo1Lb5ca34CEPGaQzg1VwT/mFk/BY+1pRlbcYpuZLEP/hC
         SGf32FKWWQnehE2s881vYuC8dSd512w26FnvbEw124EWibIQI8BFhONq+J7yvJ9E+Dxx
         574A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900067; x=1797504867;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+lDCc4zpcJOWYFiK0E4tG5GISNW+W5yY8TgVPx9M0Sc=;
        b=ep0cC/YF3fHlzjTgystQ7jeTtiI3vkpZx51cwumHi5jj3jssyQqAjI9l1FZQzH6+Mw
         bCcIFK5BOqZYBGnKqlmCMwfxuvMLFaBzgHX0qtQ6nHxFbooqUx1mNuFsfSqTO2ifmh8+
         xtHIkg4+OEzrXHlkdnJykx0OTPRbUzozGKL+yLng6XhgFwsHP33MT+sYXm7mS8J3+SWB
         Wk98p2iP8PfR1OlH7Ur9kfaOx5jx4y/iwPgEmHkAFU6zVw4s4LqGqZHRv3ZBIxpl2LGo
         pk8qpOLyeUGZx41/mjgcmPZajMMFgMh8sT2ReMH/8ngsTAgJwrvfyhvdgtDCHi5Rihx4
         qV6Q==
X-Forwarded-Encrypted: i=1; AL+hErGZZHr0sI+7D4JoqEGIOCunzkwNb+bashZoO+ssuHiUt//K7EG0sHFWYsKHzfTZn29DrLXJqV6aYMjFpiE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnuOUEzUOmvpeqifotKuYeJTruS9oU/GN9gIuDicRgisdIgdKP
	upRs1+sYwYVUN8yp0OyOxluEPJj5rL9yUI0Tz07U60HZN5S9vfzCY5nZr9X//7dR2KYHr78G85j
	mnw4tZ/b0Dox/rdxLRpHXTfEFKKgjwRAP9JrP5eHryZXmoPlHj0pdgZwK6rQ8+CCB6gM=
X-Gm-Gg: AZFdTZeZ5YFuSYzV5g88OLht07OAq/ZOv8ZNfn4EQSL3N1+Wgn8u/T7BowVqwl5k20l
	Op1dy9kH2Ix4EiLbO3eCNCeAPBHDidjtglPnkGkQazPIrhdogKRe3OHYlW215T14M/jeIo5C6X/
	4MvYxkAgdHCIRHtginEjvSRRkIJHMDzaLfW/9nHkZ+kuh4FH6gbuiMk5a0b15CnLT2vl1qIxoSR
	JcrWfKJxePUhVrP5GOxdKFiERc4FSvRhB0LIMofgCDbKcydHqvWnUQ2OpFtpf724+/5vgBh6PZN
	/XLd/tw2aO9sp0OBWCYPm17Wx1pNLLS8UI7VhWkb6+1A/6Moyc53cILEPByoqFzf6EP/9QEJHqx
	8xCJuUqnrXZNol/McBf2DBUlNDCGFCclC345L6R2BahMDHxFnT+njRfjOaZdB3j0=
X-Received: by 2002:a05:6102:8091:b0:7db:1b35:5dee with SMTP id ada2fe7eead31-7db48f49ad3mr2993794137.20.1796900066988;
        Thu, 10 Dec 2026 02:54:26 -0800 (PST)
X-Received: by 2002:a05:6102:8091:b0:7db:1b35:5dee with SMTP id ada2fe7eead31-7db48f49ad3mr2993776137.20.1796900066305;
        Thu, 10 Dec 2026 02:54:26 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338d12sm12317009f8f.56.2026.12.10.02.54.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:54:25 -0800 (PST)
Date: Thu, 10 Dec 2026 12:54:24 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Tobias Heider <tobias.heider@canonical.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/5] arm64: dts: qcom: Split HP EliteBook X G2q into a
 common dtsi
Message-ID: <wglvzse2jqe2g7ihfnn4injbo3ieh32c4e63mkcb2v5pqe5bza@wwt5d5ab4ick>
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
 <20261130-hp-elitebook-split-v1-1-6b44d2dde1a8@canonical.com>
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
In-Reply-To: <20261130-hp-elitebook-split-v1-1-6b44d2dde1a8@canonical.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX9GTbK5uKQE/n
 kNp+kRSuzx0TlWunx1KN9WXN/1rfX4jg/vkxBLmWBR4iYmW4p4t/Tk9AQMmuqZHpBRape4o3OfR
 b7rsYzZUwNJJ4dNxO1NDtuWWYvQZ3uU=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a84e4 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=DfNHnWVPAAAA:8 a=EUspDBNiAAAA:8 a=UZVSjtFwbi6gqcbjNN8A:9 a=CjuIK1q_8ugA:10
 a=-aSRE8QhW-JAV6biHavz:22 a=rjTVMONInIDnV1a_A2c_:22
X-Proofpoint-GUID: 6n676AGhLq1ciuefjNoOzdh_JslMErMd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX8sWuOA9dSm3i
 UVg9iCuMG1Bn92Fvf5FJ9prCMyMYvEzM8Mv/xlOzr9kOfNdvxifZl/QGGUGK5B1EDqIof3QqRD3
 T59L1xXmnnjy1CNK9FWqQ7MR99hm1DM689UeTD17udSOyZ6dnsD0JG3EdjwifmBOC/YoI67hs/k
 4F/AG31M25Gv+bq/lVRoOaGJzV97Z+F4lB9qnZrVRMEsxwhynS0Yapch2Kg6228FcKERFGMlh0N
 lB9wdK0lovtpAc+gSi5ROSK/vReSdvcSaxfh37EXRoX/R5dgzdwa2mpJODHacDyTQezNg3S+7ut
 hhUyQw1XOaftGNLrMhjB5AhrLMl82ZJIiishFiF7uvo6mlyZI49nQmnOardCDqE55/xiueZdHjV
 LgD3+dHsIOV79QLKtF4k0X0is6M90EI0WQfTtRw3/bqNKdI1YacH8tKGogDcUO6+9tMIcvMA+RA
 uAqq11qT3dwEEm8LZMw==
X-Proofpoint-ORIG-GUID: 6n676AGhLq1ciuefjNoOzdh_JslMErMd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100043

On 26-11-30 19:19:10, Tobias Heider wrote:
> The HP EliteBook X G2q 14 AI will also be available with the Kalambo
> (X2P42100) SoC, which shares the same board design.  Move all
> SoC-independent description into a new x2-hp-elitebook-x-g2q.dtsi,
> leaving only the SoC include, model and compatible string in the board
> file.  Label the panel node so the per-variant files can override it.
> 
> No functional change.
> 
> Signed-off-by: Tobias Heider <tobias.heider@canonical.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
