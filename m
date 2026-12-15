Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347409;
	b=E4ioOpJm2Rs616spXvLtRXf5xXhq5xL8uXoWk90QLfTH3llRfRpHG9d0cmfW7glgwtNe
	 zc3YQYfJZt4RRP4lCLl2UyPVtXXhEkUaFWDrO2k5Q8ge1rNxKJPaMipsW+J91HFiWSDfe
	 KAXtsE6rjo+1R3rxf1ShZgeJlcr7Rvl0ljbPtjjs02v1IZMZOGC68etW7QDJ+8OwnYQfi
	 TszHN7QUTzln1zd8QvMFO8juoIVf50PtoJOJRG732hWVqd+hBcw1zF+z+kLJpROKq6hzb
	 dM+uxx90vG4SzawQnjovOSoXgXO1JKr/mLrXd/+xJSLJ55JvMedxNWko5GoFllYMtKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347409;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d1JPFpOFg2FuifGrhssBJjkFRIQujX5Vlx5tazhw8bk=;
	b=EGEHTrdfwi296fOdnnwU+eA+R8zjSGXETbG3tJhj/r3DzBbgAagu3JdOgDwmPwL6oouP
	 tDjJSAJqhZL2y1iYvPBnfje6nFaItb+0icOBVHRMRXJ5uSRHuOE2Oa9SVDXFG1VGFQmpf
	 GTeBhGrzdLw4vs2s9Wol/GaW7ExP9TWuLSvJNgi1VxklmC0uC5SEwqP/QclJ/TMloV5Ih
	 nXTQqv9J6JFnTWPHlHugW9Vtv3ZU0Wh7pf14IB0jSVT3VTjmJ9cAlI0aA2BSW+lRlKvki
	 cjA183XYz645yfcVKcUZ9JwW55YEsjOwCYJMqFJi3vg+bsAF2I4Y6DjPiSrGjqwvM+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvYkl02w;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fqOMJkEc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC51606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CC51606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvYkl02w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fqOMJkEc
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1WY4866891
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:10:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d1JPFpOFg2FuifGrhssBJjkFRIQujX5Vlx5tazhw8bk=; b=BvYkl02wFA8PJX5v
	3nUJB3UEhxQRlmUgHPMAeY29FdrFqjldDzmrCLJVNrwHc96rP8Yyy+zCslcMI+Fg
	Gg32Ap55Nw+YJbbC9jWc4a7dPgSGeZZIX8iNyNrv5bj0BH8rfyxxDxZ+2udRtJBY
	UIzoeCaP2HlwEsxDTUn3tyXsBO1jHIRAslAcKvnBtdkeaB3+FrCBakcKvaP4EMx/
	MXtdYNAILXYB+Zs0eYXI2Pwr5+nIME7O5BC6q0B0ZZ1fKqU6iR/PgE271rPXnsU9
	nYgF2r1LXtDICpTxF3aAMb3cnoMhEA2xBTBABxBQ+NRrLYlEg3ooKEWBxdx6uxfh
	PL+7uw==
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0ag9d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:10:07 +0000 (GMT)
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71ac732da3eso89639eaf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347406; x=1797952206; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d1JPFpOFg2FuifGrhssBJjkFRIQujX5Vlx5tazhw8bk=;
        b=fqOMJkEcqRA2twVNKh5pj8cQWjPyCeIojYF+4QyWBU4XSFJi3Xv8MFIYavkDys/2V7
         ZHZaIlQeHoJz1O7PZn6OW4/AVW6vWXzFXRXJpSNlx6f0pJNxnm6hR4OffNszpQZ7T+MP
         XL1rzXlDNF+1DMt9118RqigAoAulWXTbhscadY+qIo2uhN0vwM6k+Uk7FA9fn+ptP+wF
         lx9M0JPk63T4OK0wstLJbEMxZ0qtpd8rNVpyAT6TermtNvIfEbkNZA9iTnFihHKpMGd4
         ybxKOOignUizVSphPQDeGoLmoa+w5Gb/jOyCZU2QpkIbt89hCRMdpPcI8Km01QRsYkDV
         KrUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347406; x=1797952206;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d1JPFpOFg2FuifGrhssBJjkFRIQujX5Vlx5tazhw8bk=;
        b=BrywFvDvN++m3MlUVecKMjAJTB49Zf6htnApGI/dHSgN0/UyHcqheOA997nP63kV+t
         NgUgrWMssRnZWvsszapuEHaJoln5y3k6vrURBKs5bDK0BaMzYg2RXzPc5UKHhp5JTbky
         3pKhaaTVm4A/5s7xJR6NOsMCmJyxBkAULxNVta0qxbjX6Y6pCnpDW6Yksg0zw72kSRwt
         QfrFM5CXu1pUFTX7to1szvW3V0voIAq3g9Z7EtmQvSHkBTttU5xCWRLlzd4U4ci3SK2b
         J5pZ9e62NfXw5Gy0vp84B1ty+MVDnjbE3JWLLKpfdzxnRkHaoVwomSplm5Mmr7WLZEGr
         9RyA==
X-Forwarded-Encrypted: i=1; AL+hErE85b22RLf2pbKt2qqluqoAZ6kzKF+vfnbHSdYptHLQQDZXB2A2z4FYMVQODlMjkBDcM2oo703AP73FgkI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNpAvfgvG/NzNfQOFcqUOAxXQYB5A939/C2m8I6xWCi0IKqZ6U
	PwXpjlkvRulZyvVYu/PtFZ53XCtMub9nREAw0lTfGUcxznheWT1Tz50mwtGXGhLPzolPObujl7/
	HMVlGnKitHbnIbXyUVMfgOoX1lEvn0fdNjIegyn+HWjGqGteU5g1+jIdmwTm/KS+JwPE=
X-Gm-Gg: AZFdTZcYtXdnXf6HivhSUmFaA0ORqtbF/Gm10gCLhxk4SsjdEoU4Yx2CHndaf/PwqHH
	elDN+viUiGNFZKHbEQTGiqXyvygfyv27U3tr3h5IcJ/Yf8UKcsx4Fmz5AqBCyj8xA/BVJMB6Av3
	YoEsQNkvI9ei6ynfFL7WxJBEDno7/YZtiae5x4fPgZwxKb6/Nr8CrC43YeSTC6e+/qIBaloG0AU
	s1ssenToaLKK5F58/q0iArX5Akh6eWyG61uASGjgBNuRKcXgW5c1MbU5FjgEN6yeHEHEOK7GMjf
	0BSRWV8/6SLF3l5jyzFv7XS3OXeJTUDz9NkRRFocd0dboN71eoeOBu6YTBuiU2WxC8JIyq/bStP
	tuTzQz2HxdRrLLbGnac6C70ph2Jtk+4E/Vgoj4lHl+DxI5CQqErDA3OLcOlNxjCdhZb7HugY=
X-Received: by 2002:a05:6820:f1b9:b0:71e:322:a632 with SMTP id 006d021491bc7-71e0322b5cemr1087030eaf.2.1797347406466;
        Tue, 15 Dec 2026 07:10:06 -0800 (PST)
X-Received: by 2002:a05:6820:f1b9:b0:71e:322:a632 with SMTP id 006d021491bc7-71e0322b5cemr1086981eaf.2.1797347406048;
        Tue, 15 Dec 2026 07:10:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657892c4csm71293266b.60.2026.12.15.07.10.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:10:05 -0800 (PST)
Message-ID: <8d4f0df7-6173-4b44-abea-9ae7f5992bf8@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:10:00 +0100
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
Subject: Re: [PATCH v2 17/17] arm64: dts: qcom: maili-mtp: Enable GPU
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-17-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-17-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX0I0xqTBJw0C8
 i1F+C+jpBGKQDw3fzxtg2KR4Qqb4DTPC2W07LOernzuI6nyELUZWNwZIf/fVfRZuN1Uvju4bse/
 i4WHBhMUcisqfmV72bliM2Gj/B9uGCoUjf5TiDQ2R7PZJnrtS+dHRG5QY8tCWWjqRsrY5W+T7SZ
 rC6NV9JX92rQ9oSy6et9PS//ved8wDEyGFurFa5KKZHtr7Xkv6GUttqWSQ5+nRT+fTfWL8LqlP6
 FDFPfJ4CvROLOhA038NiFZp/u04peCHDFwunj8HWWwrA11UBXP9i3A+auQDj3phUUpjXmVywkOy
 KpMPdL0ckZ2ZZMTzmTwiVPh9oS7B5V5goqdxmsmyQfu109rJcjpaf8BRs0C0o7sJAO2ZMopvZwm
 MvSNnOZfHfwk8QxibpoN66pfcL8AjEFnghz/affkomXPnFL12RyUg/I4NAd3QKR/iul/lBn7qf8
 O4w++lz0y4e/mBtRlKA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21584f cx=c_pps
 a=lVi5GcDxkcJcfCmEjVJoaw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=LSAq4bDrDtTXHLkA6dQA:9 a=QEXdDO2ut3YA:10
 a=rBiNkAWo9uy_4UTK5NWh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX5+ZO3mz1N6F+
 UZ/bFHNEbPwLUG00GFJk14pPOI8Boi98YBfEb1vab5QtoBRsBK2ciw1uJUJTC06qV/93g8xt6Ec
 KkXCHTcQWdbdbffft/zxPifosBNXk4I=
X-Proofpoint-ORIG-GUID: uKs_ln5wy-RXMOiy4kmVG1ss40R5cQhq
X-Proofpoint-GUID: uKs_ln5wy-RXMOiy4kmVG1ss40R5cQhq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> From: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
> 
> Add the secure firmware name property and enable GPU support on
> Maili MTP device.
> 
> Signed-off-by: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
