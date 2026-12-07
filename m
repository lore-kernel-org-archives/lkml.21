Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635317;
	b=2SLyN7qoSnccGihQVxPKKDdhGKhC/AAfbPLLosTOGPtNTfTtR1y39TIfomF9em1Fy95O
	 RTwRcUY06F01zErVp2FcTCJQjtIJg0XygI85mU7wipNu1JxrMPR8ZRSp2e4jIflOA5plt
	 7fEhFde11TbifC0O5m9XYPpagV/4mIbb9yvXH1j8Je8L0EhQtQXCtsZsbtj/xu7zPmYFh
	 qEar6ktJL124Obn5kWuFqvQn/SpuThHaTz1QsFiYN5/i/qMQXw9tJ1n0y+EHyKKp1nF8a
	 N9l9sX20dDuXXZGd5vUX8VhMjlGYBNxA4zhc9UKgPGqHnmO+jpuabslsWFU2/E/9pgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635317;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rCjpnHYvRZWCiDlWvx/YluEddaiv6jra27KNabJ8+m0=;
	b=I+8ILzjyqPEGerbmZOGKqqq6PUBMberYFrO4m+otVDaal+IV/OWMAgKjbRuPKQ8flVa1
	 sVQc86IzHNMXkgelgN+YRWJeQnk9ZwhWHeG30+u+ZeG+QSwRntr5S2bpgToqoISavw3Vs
	 gqxph55Gm1z3CXJg0pHef9KUQC+1udXrpTO1oqB33yLImaCcQcQkvMBjLB693pmqyJ48b
	 cUfSqgw+JjZ3U9yBBuH5vQbXDuCI+UmbcRZ+VgUFk33Hj4MPjpT0dotAv7b1binm8QIdl
	 GK2MKhquQhGECOV8wl+eRBBhm/PvzQpAPQHGtTH9kbslXDVr2tooARvr8XkvispuPZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jjrNvWED;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bxDjXplB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E12C8606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E12C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jjrNvWED;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bxDjXplB
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jxqL2839648
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 09:21:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rCjpnHYvRZWCiDlWvx/YluEddaiv6jra27KNabJ8+m0=; b=jjrNvWEDPZBn+IOH
	GzRJ/6wag4lJvzCigAPLRp+kSR3euyMzFFcHhEiyFqfjhPtenHNgphIe+cth1Azd
	P9QlSx7wSRycZjv8N+YjuYB43rSBvHtYx8uVsK92V6JK9G8orYvB2Bt7YkgVcChS
	MlWurP45vA4SRUff0XlC87OY9ak+qGMr/O1Kj852NgpzCoA5fRhBWOdifv1/saZS
	Bufjin4w1JIjUk/cGJJdnBJBO5Dzl0aFuKIsaZFGSeoxGNSTNGgmqMlOAlsHbtMB
	DgJDJUwxgr2Adjj69se6+lGwtW+x9l2sxXEfNHCSwVVaC/sJGUPRP5E9RSfmOi03
	f1t/kw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk56n53-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:21:56 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db196d1845so674361137.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796635315; x=1797240115; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rCjpnHYvRZWCiDlWvx/YluEddaiv6jra27KNabJ8+m0=;
        b=bxDjXplB7bdRz4iOMngiPy+j3Gcf0UGsuPJkvY0gAM+Fc115b5kp3gSqXzeqfPYw1H
         vuoQhumHomWaZFu1A0X8yHCy993GI8Zm6haWbcfl4kRzZ7SW2/VW/KOQ82O9hZIxSGEV
         jMoLZ9fHrC2Js5D39xY3Nhim1Eq1Yf+SDHvHAqNYaYXJFAbVv4G5779dTrBVI5NFXlyx
         OXS/4ZjT9yxZ0ic+NbvlVVxmTIfGwluZvJYqL92husuYaCsC0S8N1j2FjdMOR5SuxMLD
         lxmtx888lbDtB2yTYlf9r6pyofncdM8lLBr86BDu0+zKX8d9DV7d/Ol7zJL5HLpU5zH8
         Np0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635315; x=1797240115;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCjpnHYvRZWCiDlWvx/YluEddaiv6jra27KNabJ8+m0=;
        b=PyTKedalFHorvV4GMbbjlG++MsV4g5+hBXrLvICrhJ/mcIj4otiHhITfX/6zY3Z6Qn
         txRZBV4wxOCfqTG3IITtgoFcKBU8kCdALHT5e7zmyeASa8g9GOFX2/lCeE956PoX4mEY
         0q3uZyBAFsFlwV+5WcZsgljbtaB0sM6eJ0CNr5T08sSll6IUijVkfhAuHCL4j2c3TId9
         rFRaWdITyWMAwDGhOW4tpObQ0lVgPSfQVUvG1tinxD0aAZjHUe3dLssb2aJASvO2zUD0
         EMsNCqmkBeD/3rG0sjMCt1Ib9PmSa9yMloAci4pgZU+jJuPszAMezEQxD8EICuk/aTpE
         leDw==
X-Forwarded-Encrypted: i=1; AL+hErF7FdHAlVFLH0/PI9MDpXWrBtv6CW8QxsocqnR9Bmk362+zrxgILiz8FYvZF2ozZUA+lX8qPzC8ND1pzQg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjVo2RraxHUAB4MMLGSnOxFCFdfdUxEUGN17WQr1LhOCZIe3iP
	mwMp3w7MG0dsVRdl35nGnqWxK3O5RlATbnkfK5+mCdZTD0WC9k9yqUegyod7F5HS9Al+i5FXATk
	KdwQZEpWqglj9osxH/ArKqlqr+UmupsvFooHRE8/khy8ENnSqQ8p4wTrBH7EsJZMNE0w=
X-Gm-Gg: AZFdTZcLVv9P6RAb0sRoL2oe1BOnKacozCDvFba5M4wu6S62Ji01zlAnxCnhUfM+fXj
	CiZcfmtpa8UhUCMugiZ62HI+Cx1iDHJfKfJuV1FYjJjZ3S6QKc/PDCDaR/Ycym7em3CSHtXEEV1
	zS8hbr7EGJ9tcHHR5gVunoxQZpabh7sgDwt+yVhV8CJZSxjYf1KF+igyIsz+5YOTgRdGOqZGPF6
	A6SBM+5b/3YwgTitibzIzaE7rYWXES0VdrqT+cbbIoYgOe0eS+ygNTOu1qUnNFx3JFZPO4pADrD
	gApdPbJzEJ8aXEsFmEbMinUdz9UOe/5GiCFpj8F5jmBFN+ELih/BCGDOviZr7PT0jJ8ojauudwA
	jj3YvObYQlrCQiU/CL1KLuCMxsYqCudjLuqDQifzKKRV/Z2+FAS2SphlH6e+dXnOxjpkI6ylGcw
	GB
X-Received: by 2002:a05:6102:2912:b0:7db:1ccc:42dd with SMTP id ada2fe7eead31-7db1ccc451amr2178786137.4.1796635315056;
        Mon, 07 Dec 2026 01:21:55 -0800 (PST)
X-Received: by 2002:a05:6102:2912:b0:7db:1ccc:42dd with SMTP id ada2fe7eead31-7db1ccc451amr2178770137.4.1796635314624;
        Mon, 07 Dec 2026 01:21:54 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm21749104f8f.28.2026.12.07.01.21.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:21:53 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: Re: [PATCH v2 0/2] pinctrl: qcom: Add Seca TLMM support
Date: Mon,  7 Dec 2026 10:21:52 +0100
Message-ID: <179663531011.10593.13849719568034182388.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796221003.git.yadu.mg@oss.qualcomm.com>
References: <cover.1796221003.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX8XlQeR2vV2lu
 3qXCcvO5h6mE/ktwnuV0CniISO0AfZJCHlpt9fFbD8ZTUh1uENuqnYkDIdl/T3ro2XOQRtF/ywM
 bMVSjzBdbm/qGLeas9ICnLGTM9LNxhk=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b167ab4 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=BIhyI4_w3YRYnsbcZNMA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: EoC37KTMWTECrdCYqCzkWbxsW1nV0T45
X-Proofpoint-ORIG-GUID: EoC37KTMWTECrdCYqCzkWbxsW1nV0T45
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX+K+OV1qVzZUy
 nwIChemMXFH09NDo9aBqUsjMnZ5ZSs2FwRsr7MxSHnux+N3vajhZVDhT5xf7OvLd0OglVDor4GJ
 7Qs8NVsjA2tDShpyBqcL/urvU7vFeIdfXcXm2o0LUUc8drU9lXdLgQs3/AzC/ZsON2snmZjN8R5
 XQ2uV2sDGJIQTMkltuvmHc2UaRBCtgK0PeMlHprU7kecYGPJw0HurgG1UwV/tVqRyZG5MXoMIF4
 VcAMtdToacy31D8/yI5huSHiE0rGwvpT8T4pJHb+656yeg3d73qici02qL1m/K6wQWxwgGyXySl
 paPI+8+wxw4ObXLY9A3aiZL6xOyxrqAfOmjKFwGyUrSM9pZg+EX08rsSXf8UwXVEz5yyJpW9VDj
 /sifBD68HFjxdzo23j0BEnI7dnKjDqvikmDnxKAzVDZBsGaVjx5LkID6fIhIpn0veqCbzJUhbQv
 E4NXFuvNR93NGdZJryA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070027


On Wed, 02 Dec 2026 19:46:41 +0530, Yadu M G wrote:
> Seca is a Qualcomm automotive SoC. On its SecaAU variant, resources of
> several peripherals (clocks, regulators, PHYs, resets) are managed by
> firmware and exposed to Linux over SCMI. Those firmware-managed
> controllers use qcom,secaau-* compatibles, while blocks managed by
> Linux use qcom,seca-*.
> 
> Add the TLMM pin controller binding and driver for Seca.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: pinctrl: qcom: Add Seca TLMM
      https://git.kernel.org/brgl/c/9fbcd0737373a0b1d4700afec59df4cc2cced4fb
[2/2] pinctrl: qcom: Add Seca pinctrl driver
      https://git.kernel.org/brgl/c/95590e651be665339592e019114261b22650a904

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
