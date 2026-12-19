Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797677548;
	b=GHavcAgKy9JgYrGU/cdm5+n5Q1SpYzD+6TZxK66K245kY/p0yWMZswoOPbAatBcBFEom
	 LJUranZBZNy565AL6az2tC5dJJIWu4VOLpTEsXv6tdVnvtzZImq8WAfLzSjNt9HKZnpUB
	 2ygta1+GqURl5/am5m1oi9ZNOLO2KWpoNfZdW/ul46PYDhunLtKlJGGwHr0HvWOS5I/Pu
	 uHgkeui6fOdJtOh8Iquqw4i4W6Y5RAng6ZTVmn4grPNW7QV5vzH6qUnzbFcoH99YdFI7f
	 1GYRUgY3OWaZ3YZC0MFWWZSUv4Yl0PQfOZNl/okHdLMT+pjgKmVbiOsBu8KwI/En1Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677548;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7aKLrzeNxcieu67DflWoJ1ScaxKsbz53ezbeOqMBlVU=;
	b=gJ5avlsRHsDkiQRYnbnTEzhk7NysQbwBm8CAwufgbhJCwPap70GHtZcbNqOMyASkq9qW
	 FNjU+ABIIiHYKLdLc1I8uyhH5KAwUy8dqhM5W6afc1QC3Iqw5HW7B6V8XUDDVHdlJA65c
	 eE4Rw5lCUOT151yPgFSNMO5ITsPcWOoQS67L6XuVQPk52ySi5IuMHTaq599YGh/Y/VVnQ
	 E4oJeL5sBSresf99cXkTM/uHibXHRz1daoaODl323D0OHy0t4kCoybF2zdtGMqRV+Sobf
	 jgzeo+9ECr4IX+mKCR1HEKe4ZN+j290jATx1j8HoRGu3Q6NcfEVO700yRM3LvAnZC/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TvtHtfob;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irb2hpBF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E3B606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2E3B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TvtHtfob;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irb2hpBF
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ9tiLe3097504
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:52:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7aKLrzeNxcieu67DflWoJ1ScaxKsbz53ezbeOqMBlVU=; b=TvtHtfobMutwfuY3
	yJZqf5XV4v7XxyXHl58ULoHgRTgl04OJrXb8rjiIjfClpm+oyRjeOovdSFfzxwFy
	C+P198dKC1RWDbgjwoLNZz2M1oTVpGiDZSDnEUVEebtG7OAIgd0h3LJPZijXNHW9
	0sNDoOb4M6xqRRPVPf0bmk4L6s6PKeKqr2RrVOuNErJM/wRl+tI2qpVkWT8b8PM1
	ssjNmw7aV4Mba4ki/WzCHVn25LbqO31srY8OxgCxps185XA5tejgm7EnvSWinzH5
	xt3cCe5h1zdm95AxyxaO7oBWBDXvr25EQ1Q9ZNxfQntxBmupUyUXj/R5LxOT9M6D
	5vZHPw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpf8mjn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:52:27 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9528b850684so984585a.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797677546; x=1798282346; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7aKLrzeNxcieu67DflWoJ1ScaxKsbz53ezbeOqMBlVU=;
        b=irb2hpBF+mfsu1afInCDYdqigX58FXL+T8sAE29CO5DCjPcpMZrLTLh8X45CTOJEfz
         8TfjscAUt5PuVi1tWtePcA84onVCrgJF9SnkfK1liazaLGIlbW8fyMpw+HV++joeokFu
         niz2xAqPyYc8+W5ojjgV85DwTIL/udA9OTVXxIa+E3wCbsVq/xSl2IniAS1gBF5fBV/F
         wgkWTcvGngUTvRMSB8A2b2h4MnQ/Gx+CD4Em2E1iyX5yf86oDty3BGvTJZI/CZsgdzxm
         V8QNcm49uxU9vNlmiCJcPXi8EmCtybPQtkpzehX+tBwPJl9MSMstAZHsqRgICJifIFFp
         gtAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797677546; x=1798282346;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7aKLrzeNxcieu67DflWoJ1ScaxKsbz53ezbeOqMBlVU=;
        b=j+sNd6IM2a/IdIqv5EegIC8QEJzl03YgDwrNYG5fKE//+Hsz6pH+DUIMpWyo8Cj3js
         GT6vCHs3zCskzz7NLFl3Ig+iEBBfhrsU6kKBO9toQrOeCTRzF+C/Knk/DnEX4PUTzqO6
         vEuHBZoMBETWdErmnkl544QseYlmTV9lgHOjCELyeQ+FrgKmPJtxIw55r++g9ViVFoyj
         VVTWDUkd7TrwkIgqG+wqNyaAYdfAQGajYrL1XsZ5xiP2VaS0+xTwe11HSv3X1xP9udwZ
         ANEGJiWimx1XQ/k6N+eDEyAgaR1IHq7zWYUL9cdtEMVfkiq+p3iEU3zon2rCZHhnmDVO
         kCtQ==
X-Forwarded-Encrypted: i=1; AL+hErFUDeMD3Iavo6QJKaFT0rnBz6GZMqhA9GTJa+Njf9qaeMbnk0WKd81kL9UlvBnPkNWLba/cVDzmNY5F11g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFv+z8+/E3wuJSmw4FBVHPS+tTT5LEbJxooDffPKf1jARSN30xw
	m4CSrFEBSqS8cJgTjs5/MzBfGVMX6WRFtVqr/Mmyx4if+xjRvr7fJfciX5yH6B4Aew0Z4XjY6fc
	gBynmmQb4poEdNkGGUR42O44Kk+BL/wQwXdkBMZNdcZ/QuBoqOZDH7LtN5rYKctSzeyU=
X-Gm-Gg: AZFdTZce8pu5eAd1//r4WL2dnGyEUU5jnUrQOQA/4I2yHxtgao8F5YimT0CX5POuUeQ
	5SHnRyRxrH9XgnawSifjBG6MkzWWX+YgeLfJJLBXO/NyOymKZlYeyDhQH9Rfv/EwitdQa63Nrix
	/sKNbwxoKntkOOsHqwW/xVb9eX3q5nXCoPYAkqgoCFdyvwA91x1yXAyG2kUsBYnIwTgfSMXkcqm
	DM/8XzNha0wUkr5vuehqYFop3doohADlY3wXyHyEXLjNgfWhUTBfd5lDYf1X1UVY1PeF+5ktfhB
	ISzGdTRb4qmN2H80KhU3yZgmFu8kdVG1xLd/H57zBRx3hdiCUcyvFYJxlOKW3SNMB9f7WeDKps6
	3QiPR0QnpCKdv9YMEwSE8yGgl5ikjrfNKaPi3nT6usUrxVkkPeo2nzVnQP7wQW5/JNceSIUjQgq
	kIwswXFw==
X-Received: by 2002:ac8:7653:0:b0:560:25fb:d98a with SMTP id d75a77b69052e-5606a639e75mr25098271cf.2.1797677546095;
        Sat, 19 Dec 2026 02:52:26 -0800 (PST)
X-Received: by 2002:ac8:7653:0:b0:560:25fb:d98a with SMTP id d75a77b69052e-5606a639e75mr25098051cf.2.1797677545713;
        Sat, 19 Dec 2026 02:52:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65cfdcsm31976166b.69.2026.12.19.02.52.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 02:52:24 -0800 (PST)
Message-ID: <de37765f-3436-4a2c-a708-01853d0fccaf@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 11:52:18 +0100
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
Subject: Re: [PATCH v16 11/70] soc: qcom: smem: add a helper to read the SoC
 version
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
 <20261219-cpr3-gfx-v16-11-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-11-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: tmBx52hmV4G0aIAevB7sJ42ctyXhTeVV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0MyBTYWx0ZWRfX35010E/oCU8f
 kAazLfMXPzWAnqoUuQhRNINkf1KU13CRgoTaGvx/g/wPILdrofW5Jg/nNgM1wAStxNEx5RSM88A
 d1gaJgz8KwumXk+mOI1+O8ZOjQ5R0FY=
X-Proofpoint-GUID: tmBx52hmV4G0aIAevB7sJ42ctyXhTeVV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0MyBTYWx0ZWRfX7W+f1ozJkff5
 G6j0r6qE7ifgScZa9g8MgtJ2NtyHu1UnFnaAhq8QEInuwAz4n23DzTl0XKqyOC8IEEHqJntcC5G
 EwFbdidZiPl9EEblAaSHvGYdKxyVmpk/NnyM0Nq0H7eVHC/uxVXaUFb3fpzViiv5xzo5E05wAVU
 e3cliJeT94r4HHNXnL71U+eej/xjQTB8+SLgkonj8+sUl3XtQ12nWv4oObLAd3s3tC1cYLoMDVS
 cGYD0kNzsoxQU8VAQ8yDNV4ZNc3G9/e8EcXiGbNKG57eapkdQ/ydfHauCvqeEnbkYSeCVtRMQjW
 lkUAd8/2PyelhZnmv6s+sTbijbu45wIowPDLe5HkaYGkBONp6SE98P/SzhdL1wYrc86bLZMrCQA
 vQR8AtH49I2Jhfv0Ag1c8Sj9QI48bwuLRNDeZBBfyT8nfzcFYnDRaAcDegZDqhV1IulX2RqYuMw
 49JE67jdHq5+HieBkaQ==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b2661eb cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=QUhLDBbEkYlL_dhBqScA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190043

On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> Drivers can read the SoC ID from SMEM, but not its version, even though
> some SoC revisions need different tuning data, as MSM8996 v3.0 and v3.1

I believe 3.0 is pre-relase and we can drop this

Konrad
