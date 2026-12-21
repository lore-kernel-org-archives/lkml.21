Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843549;
	b=A54ESGeYPkFIb4PSLYlQzkOtEXe/7vCkVMET4Qe8bntkE+v5Wu7klls4GoMHRRDAb5DG
	 LY0UIkJNB3YGRzUCPAuLGJWCx6nwoVfAZTnAe/7eQqigUkc0+I81DG1PXWjBtCVDZmfH6
	 FJ5BiD7b4MdqyC2da/JfA0mNpN58xWlnx2OKNWQ+IedqakGgWH2dZ/ZatDkzyXCKCFD4P
	 XNPySejtGrC8eU8tilDCBE1qzJux51Qms5KGXKjk1qhJB/BknUKGQ4uwLrwKEH21W+MnW
	 njA3Iwg0TLr4PF2pKLO77ZUukpkNp09IQi2R7gq+MeFt/WBdGv8ms72yX++AT1OvfOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843549;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eytU7NEjK3f1PgQg0pordeuDqoCBfxGuitueNyEBCCE=;
	b=d/m5AbtfG1/OkIyE9dqh8HCVW42cIYHnOrL7TJtB92vFJwGlqMwq3rLThcjGwOwescDX
	 bLmni5BgedSLj5+fXd1rcFZmaHApDRQiZH31kDb7Reo1DDCcpojBCuNs8RcPKN3R1dupw
	 OAe0FkwYdgxP7eFXQ0gKzYoKUWJJVPIzDUsRmVPj92T5KROa2EPYPZWSzp0vKaor8kgm4
	 RR1HdACG3GPzR8w/MvsdJ7tAXREZHxVI5RHEW4oyWGWSvCscezm5nAWpDcxWoQL+/bN/h
	 uoXonVAmW456X6yhlGjEAaBQQPufBuZ18LXzZ3bsP2IGNmOo6uipaZhigcfuAXoMnHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lPjkkr9o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GTdxPWOZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F4A606A686
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44F4A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lPjkkr9o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GTdxPWOZ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL8jlIT911343
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:59:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eytU7NEjK3f1PgQg0pordeuDqoCBfxGuitueNyEBCCE=; b=lPjkkr9oXwsUZe8h
	B/KN8zU0tvpIRxF7umIbyzMP12q+hIczsnBSzTlD+1f3cENr83oCQKRfDvv+ngYV
	/RvXTWlCuiDfABXANwTy05QtQJVOqiPuvnlQqTCgq0xTmBnzAiG9/yLJwly+PVIk
	Zm2mkwUSBwMyI4ZVK6Xe1G6+0O/5PdD0kS0rwwkcgbgKvE8WYlN+6mwXgFxjheTb
	hHu+eLcE3UPGx/RNE9w7SYPStngsoZYKIoztrYruSxBDGMGqJadzzlK2AYxZl4sS
	85RhVfrbdhfJzwdFz9mxkemlifDplndE+hDLBFoGzk7dZ0kB6ZuHvJi0KECONNKH
	9mxFnQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx81ty-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:59:08 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-923f587d5a2so7224996d6.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:59:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797843547; x=1798448347; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eytU7NEjK3f1PgQg0pordeuDqoCBfxGuitueNyEBCCE=;
        b=GTdxPWOZwMQ7d68eSZnKteShmEIQp/ljtQYCGejkC8D1NOhC9fwKNkMUQ2taLhYLFH
         x02PN5ntgq4XIRuL1YUMYsRrtUyz0aKAV9BMhxyV/z/IRRqLfhqQGFjrNxihfsk4hL0/
         l5V4kzQvzfKJOqysCQRMtWFkj209Q30WuD6C+nGmkQYfy4sjEFubeh1VRZf7jM8P4g7m
         C7mNJDLlQD9k0DdsSexAkuFMmoWmlvsW5mPJkADiHWot/flNHB2oMUOFYQQ71QcqfPZs
         qIwOc0o3+Vq0z14jsLU3VwXFzsePKkGPSc8bATp5epZ5ONkbrWXkOvAol7RbFALggShI
         751Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843547; x=1798448347;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eytU7NEjK3f1PgQg0pordeuDqoCBfxGuitueNyEBCCE=;
        b=Oodt+1JfIv41JdhuhmK+JkgPcXfotoOJcs+ICCwvlHMZHJQ9ax5nwu4TALm0NWkS91
         Ax1OtHbe/Eh3n6ovVPQa2iXVKNE7i2sGE7wdMj9mu4JRV8bTD0t5HARy7EKCv4ykxwEX
         J4QvrpKbU4hr/xaRdmmSm+mvmZbfpOF7cxm1GxO8DrgLM+Jry2nHHD4xihucKFMYKSi+
         51hjrhRMw4SzvXu9cgiXuJ5/n9egz0iIJXas9+/WQD3m9CFbEWmFGFeGvGsLrJrNwagY
         VlcjVGIjMajvqh59VeUtPeOciyAbNZSOnGMiN87hhr9E0nVgHWGLlIZqygY2uEDoilhj
         qsEg==
X-Forwarded-Encrypted: i=1; AL+hErHXBF6Y5IGaq1HTXRV5KxV72+npRS8+I2L0wiY9fc6rPk1l9IVgSZNhGuopuDQhjEMkvQTZYvi6iPi+jio=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJxvMYRSaEk/L5EKe87fBylemEj9WpE1wsGUIvhFdcJlkQG2/N
	x+pyaR0vQXMkAU1Em8bqsB4wWklhlUwzLJNcq2PvYXzgu190YfylxQFgXcacIyLfsV3Fb1CZkv0
	mKXloAUVKT2MyBW1ao1cDSVGKZccKC4FnE/Lzm/QLuA3fIThgvpypPWKICZoh5ViKTE4=
X-Gm-Gg: AZFdTZegyhiVJUUhxMo9M7LDiabEaVULHUzD5RAXiIzZtd8yxxolsOjvBkAa8k5GI4+
	vv9UQNhtv9DmIzSWE25ChzdCkF/BfW1qaRu4+fZGGVg1RNgEoWZYljvq7l619e09VspmSRmcT1T
	nrDhq5MusHGGmAT4RhlLySZDXFZrp8knAx0itqpMunJqdCTRnzxDbcBVgo2GV+bAKg07Wc832UO
	YhZW7ZCO8eQqvezsrQt1y7O+K9PNQAskMOv1fattWT9lELR8qAhJT6EHtjaQC3pPp1sW/gWbmiw
	wVy/QMntwz6BaYXSzUEXTxvuompanMucfAzJLQ73HVhaEpROl53POuj5ZWh7cyIJK+NjMPjtbbE
	kvmiwE7caX1E6mCdtq4JfS6p7nKfuY2O7y2eiv7CPm5LzSQfsx7ie5L3YptflTt3yxxMgSyRHLw
	2j/O38iw==
X-Received: by 2002:ac8:678f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5606a50b7c9mr125171641cf.3.1797843547443;
        Mon, 21 Dec 2026 00:59:07 -0800 (PST)
X-Received: by 2002:ac8:678f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5606a50b7c9mr125171301cf.3.1797843547006;
        Mon, 21 Dec 2026 00:59:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de26sm160027666b.77.2026.12.21.00.59.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:59:06 -0800 (PST)
Message-ID: <8843ed29-a5dc-4954-93e5-86ca96b6af42@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:59:00 +0100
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
Subject: Re: [PATCH v16 54/70] arm64: dts: qcom: msm8996-oneplus3t: use the
 MSM8996 Pro SoC description
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-54-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-54-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX5IYUid7UXybd
 AP0tGpRlfklTavONnLNHhjIBSEkUTVTUe6H8Mae1ZvFbXdzhianW1jGcJ136r4EAlC9+kPyTeZ9
 eArW4+mn7YSBWKRByp+OQCYhwUqGxAI=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b28ea5c cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=9vQWrh8b_uGCweR4CpEA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-GUID: 8ng4go8MaCkEYBGjjZi-KabH7PLGdYio
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX83X3opeTgtZp
 kyggapgvGhGU3/JR1aoUgkKxWmCIOf6h5lnbAoB8q0WqzmiScVFs2DfWPfsd+mGgmj0MipZ+qPl
 P0MR3VsOduyv985+lkZo/mguM61TigVWcl14oi8i2bDkCFIii52qfA4wqTMp5Wi0QNRle+QnSdy
 63NXcrkHUIUp5V2VQsUeVOEG0B3dsiMdfYH5AOBmzlff2SWqpPHYaT8wTo3J8iakcCg7xX7WZdD
 6pBqG2/phSavHUWJmpHjz0Fq78BJY02DlbOf6pCOR6+xfgoFNNCRKmJo6+hmcOaJzHIRrwGyIYH
 95qU385mfTOdFZOGYHYquJf76waowcw72QP820mmLTFz7ME5J9FEiO3Ed8Z/cP2AQR6tba9KY+I
 aEJZ5eLKCYVKyyNyAa1cuvjcpYu0r0ryAHNkKJEjyzvsFntwCFKnCu7yETZ3GrG663UDzwcIPvs
 bZH92HtaXonZehA3kdg==
X-Proofpoint-ORIG-GUID: 8ng4go8MaCkEYBGjjZi-KabH7PLGdYio
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210024

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The OnePlus 3T has an MSM8996 Pro (MSM8996SG), but both OnePlus boards
> include msm8996.dtsi through the common file. On the SG SoC IDs
> qcom-cpufreq-nvmem puts the speed bin in bits 4-6 of the supported
> hardware mask, and no MSM8996 cluster OPP has those bits set, so the 3T
> ends up with no CPU OPPs at all. The non-Pro CBF, GPU and CPR tables
> are wrong for that silicon as well.
> 
> Include the SoC dtsi from the board files, as the Xiaomi boards do, and
> have the 3T use msm8996pro.dtsi with the matching compatible. The
> OnePlus 3 output is unchanged.
> 
> Fixes: 5a134c940cd3 ("arm64: dts: qcom: msm8996: add support for oneplus3(t)")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
