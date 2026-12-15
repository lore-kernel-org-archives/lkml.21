Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343273;
	b=OoKSFoUpLjVJMkzX96Y87cMsfbNNlwBmiW8O/PwwVpywE8Fr4nLqPSC3hHyWWWRGs0+k
	 1wfZOSPgtclj0AdguHiXzLOm/8U/nNJ0F6ZTJBpa/bfvazrPd6PhvrG7pfaQyYBxZiKWi
	 9ITAeQxXqjohFgmoU8PzFN4e3c97A76/mCtrtwegpafkoeyXT1nBnFSKwdRQpQBxbpQTc
	 qXxElqzgxqOUA2noAYbctDRDFL99hohy0XRyMwK8wK99saio0zrS8Ir3MaHQpKPuBQY57
	 8+pm/qz0jFaAgAeRQHPRcuuXe00LtfxhqgrrmEk79shP+d81HWDl2fToK85EWurDZxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343273;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=647j28u+zUpDcGGyLnlNmsIgpwbEi8u/MItU691N/4w=;
	b=e+OGXAKABR4+VlRhTR1bskvtqWkgfKXPXNY4vCu8LwKzCnt4JXEBXJ5jtWrfpT1XcWvN
	 NiBuPsBEgSt8ScZdfUO2qHA7oqg614Z3vbZlap18/MDpL7t/iH1M+is5wCeBrPbjKntHR
	 QZQWKfhmHk1dfWzF6nabrS4zF3HlQZzcB+Bxk/c4SuwmQ7P8511+noePBnL20fbqV9MCX
	 DwzEprPUrdpaTJrz8NLwiyxW23IzyLFL02Qqj6drLPljpiDWstlJLBsWw5rfrdHca2bLv
	 rMPbNaz6U4f3U0tYCeM5O5DLdpHt3p2pUKC+Mc03d1xVc+wqWn5XtUooaIUJ7jGAN9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yiep0GmR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ILByC+FQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ECC8606A32F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ECC8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yiep0GmR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ILByC+FQ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD16T83191592
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:01:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=647j28u+zUpDcGGyLnlNmsIg
	pwbEi8u/MItU691N/4w=; b=Yiep0GmRnxHfVkQyzb2LGprkc8Llag1bF1DQkl6x
	z5f7syniEch7Iyrrk6rA6KW0ixwNy+ZQ9dIZ9mjvV46yPoGBInrzxVNATtlmmsTS
	05SIob0MBa9r+IZMpU3/DjbT9Llg8m7Q1ja7UMLG0BA3o7PTxTpl5xEL0yrf2/a6
	NTTbSgLseBDGFJonUoL0PosAs01fEPcCdQEZnriFZT9IQklFt6Kpc+AkrfN7VyDk
	xqN2FY/WTl+Kkw2tyb9oWndbnvVW6CLA92uLS2ZT2ihXKbqkrT3C/GqChjvCQsG6
	sR7dZpqTMyno1ojq/UXC98g27T9C1djBeqMBlzNjXAcZwA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1q5s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:01:11 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f17d4b7486so235272e0c.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343270; x=1797948070; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=647j28u+zUpDcGGyLnlNmsIgpwbEi8u/MItU691N/4w=;
        b=ILByC+FQ7KuAGM1xcazk5BWwTGS0Z5xCcntAbueX5+Hhf0e30Z1dfEszQb1sO0NMHi
         vf1EXqSwH8k9hwz0Kl1YZQjbnS1o8gHx4NyGkty8LgM7fhc2dsopY36eXHtbD31ZnZLU
         Jd+rV9OFy1DswYeNdHKx8U9Et3I1bRrk4U6FZ5527iMUNrAf58q2hi+lKtlnlKhCDWAc
         x+pgBRvHPxAfjPnQIVCEMCJAXFWApC9R6vly/9eyd599+dMJbv/7z+5xYau5XfIqcpl4
         NLjyyUF4JYKXgR5IOjp98sPvum7p4LYpjgfq8kWyauNsrJRYS21gSdF9EKN+0WZeCALk
         3BQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343270; x=1797948070;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=647j28u+zUpDcGGyLnlNmsIgpwbEi8u/MItU691N/4w=;
        b=cCcBwoGXW/EksOa71KKH+4c2y2e08zjQkqItqoWqLhqvjS80w7/Ub8IMOkpVr1r2Mm
         pQQ90myaChr4hRI2RVMSfk2QHGn0osuW76UpRn6bVTM3JXVYHZQkxv4/WHLJ2SjHz2Mo
         ZKdX1iyK9VyKGAqPBhz1Ol77YD/hf2O970PRFEdA5J6WGDLKVKWrqjdlqpJUY1acUfvz
         EEV0EB4Mgv/LuLhWQMsnN0KRKedqQyWmAR0CzrD+WnlAsnzb/3bqyO2skXw07uV1PYh8
         YUSo6Q03CA69UFqVHLvx25C01btyTGudDddImerTiAFSHaeMkvJI2YpoTfaIuyCFPQY7
         5lGA==
X-Forwarded-Encrypted: i=1; AL+hErHO0+7Tv2IKD7JExbHOVsTZKbTFnGgYHTKhg1S62my6rkSUUH8it+TP2Y3TLKsGBGWRZ5sKoBAgXcxmE4k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQghFakzn8cUHkVqdoNE6s5vvpr1qBX+Zr9ADb5eGqLQhjfXGA
	hkbtYqb/KJOaSsT2da6yWSUhjwUOwSELVny7nOSFxVrATLtj7UjOHZaBK+nTuSegZ68t5OVu0RF
	uS3if56tKG8Ml5aiw92JAfWRH9TTHoZsH6IrV+9tg9JE9z62lUFulol9p8WMb7VV27PE=
X-Gm-Gg: AZFdTZc9inDSqWTJIiUwgt959sXTTzf4IcS97gOZw35rhi5t4SbK3oPSwsul7pwwQWW
	moThor3lnM6k3pALjZc4r/7nR38yBrnvLnKNGjpCowFQ6NB1b0u6KvKQIejRbx9lI2lg7NGUYuy
	IYDNX9xe4jHp04Z9AggtgOh1O38CE5Wu/MugBweNWqjcFA0iNggXroQaXoF2c7Z8IXBmxInxozm
	YgMWQuknO9S/9NtlDsjxoLfh2qiSK+Ad0ZAYYjz1BapZKk6iQsx4QUGjmTxm8cZW3bBiGnFjCiL
	y4BxJYqDLvJqeAEPtzKrpzezf6+2djU1BHix+nW5PyV7KcTdHAN5bsOQqGrdtKnXBHbqwo3Bh8I
	rzbbSkyRuuzO1kgtTJeQBzoA9BgUdBbkRW5zXh4Yp/y2kEoC8PGo44Yt6TN23CiJej2PCxQ==
X-Received: by 2002:a05:6122:513:b0:5f0:4f22:b3e7 with SMTP id 71dfb90a1353d-5f180224094mr4244315e0c.10.1797343269584;
        Tue, 15 Dec 2026 06:01:09 -0800 (PST)
X-Received: by 2002:a05:6122:513:b0:5f0:4f22:b3e7 with SMTP id 71dfb90a1353d-5f180224094mr4244231e0c.10.1797343268919;
        Tue, 15 Dec 2026 06:01:08 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9f09adc8esm1009594f8f.21.2026.12.15.06.01.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:01:08 -0800 (PST)
Date: Tue, 15 Dec 2026 15:01:06 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: Guillaume La Roque <glaroque@baylibre.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>, linux-pm@vger.kernel.org,
        linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Liming Xue <liming.xue@amlogic.com>
Subject: Re: [PATCH v5 1/2] dt-bindings: thermal: amlogic: Add C3 CPU thermal
 compatible
Message-ID: <ayFIIjUc-nseSFXz@mai.linaro.org>
References: <20261215-c3-thermal-v5-0-6f240546e666@amlogic.com>
 <20261215-c3-thermal-v5-1-6f240546e666@amlogic.com>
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
In-Reply-To: <20261215-c3-thermal-v5-1-6f240546e666@amlogic.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXwNkN2DN9zo8g
 3TJi+Sce7aBIfZfdMiQDPX5D32tOViUFvF6RlofSvfw4C6OlOr9qHa1ak87gALQoH9eBHL2Xq1b
 UMAx8f6ZuMa4L+14kF1x4J/4FuIavI8=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b214827 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=BY5PBP3jAAAA:8
 a=av3bsWqm2hqw359KhfEA:9 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
 a=XD7yVLdPMpWraOa8Un9W:22 a=gQW0MTutLl7eKD3OLfcZ:22
X-Proofpoint-ORIG-GUID: SvztcNTTA-oCqIANQ4FPtb50SRL3Ghno
X-Proofpoint-GUID: SvztcNTTA-oCqIANQ4FPtb50SRL3Ghno
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX7n676z/+zJWB
 Ft3nONrmoJxPIcm20PZxfrCbkb4osIzs1cMlJkoPNZ1EpHIzPerTNPZ/WTX3uE1EMu0AG4Kcd7Q
 /86puxFYY6aI4s5EKsufQZ397SYwSQXIu7OfVbKRdWOKbv8Fx5ZlyJBDiRxlxym+hOnSRDaZBD0
 uEYdx2lFslTYKecFMTM9+VfMhTDZV3/Iku2Sd1kWdEEkjlDI0lmnTvPUeWBpo+7V5IWh0mM78HE
 ycMn7urkRmRMS8IbknpGP4QRHTKNh9C3RLaYXQZgfIV2GYj/ylMD3zbUGJY9CoeGm8lmPHaR0Uk
 fc/jEXG53BAeZK9Phd/2OcVN1E1VD5brtrZj4c9luNyb/P9Iv8tQliLDp9RWqoEVp5UsTGWyA91
 0YOnRt/iL5U/krBx1ydqTxqRgSZFcxOp0m5yV/Uu45crvMLUj5mamLr/EnjyNGdjpu/JwiLgoRg
 kqOJXNeGPqTpyE4F7Tg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

On Tue, Dec 15, 2026 at 02:33:23AM +0000, Xianwei Zhao wrote:
> Add amlogic,c3-cpu-thermal as a variant of amlogic,t7-thermal in the
> thermal binding.
> 
> C3 follows the same thermal data access method as T7, allowing it to reuse
> the existing driver implementation without additional driver changes.
> 
> Co-developed-by: Liming Xue <liming.xue@amlogic.com>
> Signed-off-by: Liming Xue <liming.xue@amlogic.com>
> Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
> ---

Applied, thanks
