Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889922;
	b=wpmK1CfBfgC5kMe4WtLZLwvKKx+xMI3zJsl39CPUQTEMeyQqdTvzAj4xzAgWdb+twCGq
	 BFuM/snIa4h8Us5hpR/YtUw24sZ1Fyvp1inErGA/lrMCZ+u2BYk70/6xPvTMZn2NpPcjh
	 iZh8fAAMJbO18NZljDK9APK7igg3jYPfJO774Cis2gAdFvYwk53g3+guvtwnNpAoYehUB
	 p4txn+5DTWAa3og/sI5Rq9yYbg9psmZOG8hQ/g4BRAGsMwCeg89Tew6n4fcpTpilkDQQR
	 nX2lcpvEnVTBl/aB1QWncA9VADBF3T1/t6TRJsjGjthICnzPoLG0ABLOLLRrK/dcUwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889922;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9oDD95rCV7BhhlpY3/okFe9W+sovWb6NlkmmAuJr4Kc=;
	b=CwlWDMgSz9EngRio0EdyRsNtgKYpSZ6iOnuza+AxBh/rjpFwhIr75hI7r7eoh+NrwZH9
	 rOUO34YXD7Rk+RatAFI8RF5G8kadm0osQoyn1jU99i356AtVdX1u0pcj2Z67J97ZB8YLg
	 g3vmVXsN6DR3bNHCMm7bo4tcn3PdFd9Ig+pxHwtKW/2TpALeUZEqei1zT0Fd+sUXT6Lht
	 UhN6YZ01RO76dMi2HztmBKwrriTBtjGsqdo+uJHmLy5ZfqY6sIER7SAsidurxlyG9fqP8
	 hf9xJGF8vD+6+Koyev+NNBY5UTIsH3hcCL58nApRuJLO+YAHfyUmxnx3voQoljyyZvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NDoCBZXI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jGT2ZOPm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E76606A683
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63E76606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NDoCBZXI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jGT2ZOPm
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLJcKeJ2392622
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:52:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9oDD95rCV7BhhlpY3/okFe9W+sovWb6NlkmmAuJr4Kc=; b=NDoCBZXItUZzmQEa
	Zh7eZ+lUJaaTloYO1NyLfmJd9aC2/VPftCyCHLpdvFEBSYiPs/bEkx4Elpecmr4/
	KhF0yWz9nd7/QcVhg+eTgq1IOn9MVrVDb7XxMNeIa2U++ImWubIxctJJajtwle5d
	SUL31UJPIkk5VCLWp1k6HCVIcni/4EH5ejsxLbHDtmR4ndVRMDZF3PG6aJOg1RIl
	tWAsdF7kb0WYqrD85zuJJczItPTfmsNxTdk+E4VcvR5cbHfyUaTQClK96jCdF4fH
	r5+rfVqlJczGjCCO7JCx4o4lm7pXZQIfAXg+fuw9CyiWbMA7G9ntYshHj5Lp7PAG
	SWHU4g==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq63phnf6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:52:01 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b7c13ed6a6so2351277b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797889920; x=1798494720; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9oDD95rCV7BhhlpY3/okFe9W+sovWb6NlkmmAuJr4Kc=;
        b=jGT2ZOPmkBbSmyj2NmVYTclqEgiLVnI4mF1N+wMxEz0IVY0EoqDBe0O7nPyEK08gaL
         KmfDHgnZTgHPCSPWSPbFVOFORw3DMy51S84PDTmeqpn4Fsst6PUINHuw0lCIvKx2wM3B
         bdEMbWoyd7tHyfJPc1/Xh4xG/fqPUMuxmQrRX6GKpVsbOwtknIS2mWC+QheVjbdkfZUC
         F4e0VJZuFVfHi6856s0ipqApw2L2bGaHiCvlQZUduBkW94aunMKGofGdnL0tp3GqMYX4
         YAFZbB3WqtO+hgZSog8D2Xpt2Ot+otT7P2rOC5/IRSdPV44UyzcaxKPhkbHsXCdzjktT
         GJIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889920; x=1798494720;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9oDD95rCV7BhhlpY3/okFe9W+sovWb6NlkmmAuJr4Kc=;
        b=emqiC/UkQC6DxBymV9INlEGhjfnANhRX1AO2J/5eoqtj9A8PCnXC+NG7hwAGdSo4Qe
         6pMImsx3PMpW/jHUXb0mSAJUJ6O83nkd5qYCXFhVKV5vUgVBA0pECd/Acg+8R9KLu+F8
         lOQXS9nb6Be7xl5iy445rZGByimm1ykG97Iv3l9EscPy3YNiPE5d5nbeMNPbt9VfKXrO
         0qPq/pXg7jJoilCYok+QZVdYSpROwsV/csOECEH3Uk8/TmQKNHUM/zSXpmfWrP4Rmszh
         Et7qxW89ZIqvAA9aa+zGh33Gt5OSxOatyV1VGcTOMMa7GynaXd06eJQCotOtbowUFzVF
         gEoA==
X-Forwarded-Encrypted: i=1; AL+hErHFyg/tYlmv36Ih5CSyon2PiVJhbvA3rsyWLaohXLqMo8uZMx5EJcQbgaCSGrrOhyi/AOcZICPGm/km5V0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYnSP/4YOl6xjxInvA8/IWWpVQ08DBE21wu4Z8ddwgnYIQVkIY
	v4/XYt7dLgCkDX4rSe3ckOsEftmY+3ct1vM++Teg9SFHK5bHIYdytULsBFQ1NnCe32kRqXi5v7b
	b0JOZLGAiz6NCgpJ+NOIVjMB6zH89G5oSbNgIWx5WaDSeJZ6jltntMTxIOOLaWR6BbHs=
X-Gm-Gg: AZFdTZc81U7VjDq+vbnok//K3fj/DicBlVBdouKPGwGDQ8RWPg0QF/C7VJoJpWXNrlX
	mIXXhNLIiukmXI9U9Pl+mZPR0qg2U/5SvdoScAY/ecRLOXx/nsJSW4GeNwvWd04mP+SCZ4yl7F3
	YbhFuDC07qzO9J37r6/6IYp453j0rO1x4df8WSJWCoJ7MZzcjdmZ54sSdtsl1FI4H9rzfCaUzrr
	Gu4FWhRKUF+5MrcTIfx77dNlynDbT/5mlIV1X1i0UhHPJGsKqWntBugD44WdHXQwuBqw1irgbCO
	3oZUB1iqVJfq2RgCHrikNk2vmASC98mMpuD00EHJcnpq0Sm4S0nab0Jvt6pCm+DtBXNH6ruZ1WR
	RF/aq/vDqpSxi5PG4LDio22QAMvpzGaHpTaZOlJ5R6ZKvvoQI+8HRjBJ9ipnZH/3ychAqZsgCFt
	AUj0nH+GTgx8y+Hr8E/xiRGKw50Ev5CugGpU6swY/v6sLUU+suz/Mr8+o=
X-Received: by 2002:a05:690c:61c2:b0:8b0:a01e:2ce2 with SMTP id 00721157ae682-8b911a3d3a3mr5084017b3.15.1797889920519;
        Mon, 21 Dec 2026 13:52:00 -0800 (PST)
X-Received: by 2002:a05:690c:61c2:b0:8b0:a01e:2ce2 with SMTP id 00721157ae682-8b911a3d3a3mr5083777b3.15.1797889919962;
        Mon, 21 Dec 2026 13:51:59 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2efcbc0sm38723327b3.37.2026.12.21.13.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:51:59 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Subject: Re: [PATCH 4/9] arm64: dts: qcom: hawi-mtp: Enable camera subsystem
 for Hawi MTP
In-Reply-To: <c6dd0eca-3a18-42c4-a9ed-9cf01b13ff33@linaro.org>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
 <20261215-hawi-maili-camss-dts-v1-4-7ab989575adb@oss.qualcomm.com>
 <20261219011611.77696-1-tyler.baker@oss.qualcomm.com>
 <c6dd0eca-3a18-42c4-a9ed-9cf01b13ff33@linaro.org>
Date: Mon, 21 Dec 2026 21:51:58 -0000
Message-ID: <179788991804.65743.408417373610376177@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Authority-Analysis: v=2.4 cv=Su0Fe/O0 c=1 sm=1 tr=0 ts=6b299f81 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=6jbKIeu7AAAA:8 a=BdbA_NT-rPZY5Amr7QoA:9
 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22 a=cvBusfyB2V15izCimMoJ:22
 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA1NCBTYWx0ZWRfX2GTkHP9sygq8
 Y6IEdwFEzoVWA7zFbdn8hTKxAA+sQjfZczWozZ9g2x9hToE6++gBK14m0XQEVHnzEZuMvZDcWcN
 aIW9EojrANdVb9phkqPfgNKHIdOEgqk=
X-Proofpoint-GUID: f75pugetWiI2ebqpIa4zgReucozi8BTO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA1NCBTYWx0ZWRfX+HOaGmUcltnT
 WTIOemSDDP09Ija0fw4uKAsUMHy6gVCEuldhWc27VBW/aRvFhQS49I165Flhj5TYXoSCpB5+q2Y
 1P5PAWpIEhA//Su1ORUlxyuah8MHHvGmw2M9hkJblBsl/JrwksRBPFbBgb+5tbjLdcwr47MlLAV
 HGgWxigdoDBed0oNqenQ15unssjgSgH1sbQKHXxYTtz5O2QzAmtsNsJCWvhsEutROvbMANsG1jc
 pGDtOMsSqd8x+90DTwiHIJLBgMIq/Jh/ke5hYJeu/J/9wQPzw5COh1fDydOwFUS8e6ce8sA/Gxn
 TZFeyOV2YJw2SoLKUvTcKDkoedQPH4t4ABYS3owt5xhYA6Uz+lIa962pv2biOMXBxnYkmN6Kclp
 zPDk3CrJdzAHS/XjND9LoPa0yC9nNRNLDQIDfCJm3GJUrB9umOvsAHTP7LQ09rUVcW6163ucAoF
 UXMGGMyaTWQIEBH4OsA==
X-Proofpoint-ORIG-GUID: f75pugetWiI2ebqpIa4zgReucozi8BTO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 impostorscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210054

On Sat, Dec 19, 2026 at 10:19:44PM +0200, Vladimir Zapolskiy wrote:
> This is a well known problem, the working solutions has been already
> presented with no further progress or discussion:
>
> https://lore.kernel.org/linux-clk/20260331140142.892579-1-vladimir.zapolskiy@linaro.org/

Ah, I missed that series, thanks for the pointer. Yeah, that's the same
thing I'm hitting on the Hawi MTP [1].

> Like in the series add ".cc_gdsc = &cam_cc_titan_top_gdsc," to the wanted
> camera clock controller.

I gave it a try and it does fix the resume. The catch on Hawi is that
the MCLKs live in cambistmclkcc while the GDSC is in camcc, so I could
only add it in camcc-hawi.c, and then TITAN_TOP just stays on even when
the sensor is idle [2].

What worked better here was giving cambistmclkcc the TITAN_TOP GDSC as
another power domain in the DT. The sensor resumes fine and TITAN_TOP
goes back off when it's idle [3]. Does that sound reasonable to you for
Hawi, or would you rather handle it in the clock driver?

Tyler

[1] https://lava.infra.foundries.io/scheduler/job/733604#L2057
[2] https://lava.infra.foundries.io/scheduler/job/733602#L2026
[3] https://lava.infra.foundries.io/scheduler/job/733603#L2026
