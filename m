Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597646;
	b=kiK+W+hKrdYWdKbptDjZYO0qX44b7rcSRAuny0q6tMVIaRjsgU46vIANQz7ZLOeQIxWa
	 uu6gpiZq97w8T7X1l8Gdfbke2VBHTQnT3QJdr4d9HhPUXm3H3keJpJCnG2r+TqoFiRqLk
	 zx0MVGB8jtmv6iOipIT3Sks40GmxJvTDypYPXmkMAgiMQqRwbF3Mx0qk7+xNGcEsVECdJ
	 sWyEPm/easdLlGGSsPt4aIQNFsssuHcMFCua4SCA6K0BZZxQQRZqlyNcvooFkLK910sDa
	 H04HVx/gcoTz0YdabpzMhfl4eJBiu+MdlFwdslaMqsK0CHrxbSsFS87um2jpqzeAFRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597646;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=P9WOJYTQU5aslpLmAlgEufItfhniSIFis38rW3DHju0=;
	b=stmgHImBbZa/v929QVJXl/3AKb/81m+Aqr0HuUoO2lb7X5dYDd+8Z2cHruYKUbcJLR6Y
	 IhTzmOch76yb9cAjsyptuY/DRdZmV2xjY4vjGDmM3rF76GwHFgY7EHeKFD0UCMjKY99Vg
	 4t6e+C7597KB2cLBzZcRbjdjyiwQc8scYNvpsMHCU3NqIO2gVHUMJ/mihrdY3SRw6Sb0N
	 gfEPpL0ZLedQECcNR709XaUV6r/kLe4Z4oCa3B52q364gFean0D8TgZon5tzsvAbCM5S5
	 ioBS6NWq9dSKExOTwLv7rLwX6p4O1rncppt11GdSRYFkBvlUYhU1J9cgTmYZoCb2gqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P0seG2WG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=evgU03zE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44283606A6A4
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44283606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P0seG2WG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=evgU03zE
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfrit2075049
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:40:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P9WOJYTQU5aslpLmAlgEufItfhniSIFis38rW3DHju0=; b=P0seG2WGcCicZHU3
	vmDly1H+f5cOPGfO2UYiRGhSiLtcTS3CqprywxBeEmhje2iuOKF/ZCbQeXbBn2nP
	bkG4oYyDu44aJJwl0mtZvflWVTU4ZUReGecY53sgPNJdJbFRJO+mjPU1Kvprqs6x
	Vc/6jg5+Lvs97+pON5Sm5rPqkB2V8TvPjDip9C/8Ek47Ih8SiwExqrHRbp04Wrko
	qqg7Mvl3aZR+noxNdSH0zI2U3KSYgj3BAaq6BwanMzde+CvbcYQKh8jUe1Aw1L7q
	ncVeMlAabsGdeko0DTnKY+z+EYfnkDJYxy0chg7X5l4btdO3+/IOJv7joC2DMheU
	EV1Qag==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5acd6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:40:41 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e8dbc494bso46708985a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:40:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597641; x=1798202441; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P9WOJYTQU5aslpLmAlgEufItfhniSIFis38rW3DHju0=;
        b=evgU03zEZAB+CAcMM+YuxgC3qLfnM2kry7W+Qo2I3KaqgwTTF09J/iQFSldeRHQdzv
         Z4lD0S+lfuyGlplmQVko/BiA1shr+JJh3Eep7dAuxXI+LQecW6fD3Ufs0HSThkA2s2JQ
         RdpI9MUJjMX0M/us6j67dL+7/Q24+Vj+3fJQiBOdqgbQd9B+VYj0/hDwb+QS1pvAYeyM
         /eIapGyFu1T5sPxdfG3MHhnQTe2Fe/c0NKCXxO/OxF/b/+cPUPkm85l72K597u6cgIYw
         xmOHCB+ZT9gzJSESBDMBzPNLb0JWy2z5u3D+QkV/0wJpk326duAgQqlzKaQLX2rOdeWG
         wgqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597641; x=1798202441;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P9WOJYTQU5aslpLmAlgEufItfhniSIFis38rW3DHju0=;
        b=uo9MvuVmzovfz09+vQwGHm8dkrUkwLSVFyhNJpAIsTy4bQG/N2KJSgnEbJjnZTpA4a
         KGt8q9K9OtMjF6ZF6CuIhrCU2Qo+/moyKQ7acAVN/clgkLQQKSnz+7hKAn62eBw9Yfn9
         5PYaZpDTS0lYOQMrt6JH42lGZIqt2RDuhGKEWi1Er1IKKTqtQJzJldVgussANpLHyZvU
         7DtFY3y6qT1ycZthCl9W2i/t8cxENN09l/SxJb5at8tzDsz7sTWzcXSouTV++jzUyeEP
         hHE6nNHteGqKc+8Dkk5eOcBQo6oVW9yG4ZX8X/wvmNu0N9RmoICBkijJ7sj0FmbQ5+K5
         tCuA==
X-Forwarded-Encrypted: i=1; AL+hErGSwkKQzeTQhorl+B8+duVuYLHPzHO7WhYqjjUxs1nesuZMwQyqr6Ur/KUvta4ggu/RFWjbmUFOLzOWeWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAKz+yEzDqoZtLSJhT+7VcSkYo8bbXpHeyEPctLg8gJOtgUWxg
	+RsB74DI7ptL88+i6sivNSPj7EABQ+r4EzPPsxmtZh/TRvKOixYdvIgdLQmi2FL2jSCvxM7t89K
	7PZNh5tI/6ohrOgQJxf2bbgt9YTldx1cqfFYZmwiOFhf2dfpBzJWOTBjorm9pXlLMMMw=
X-Gm-Gg: AZFdTZd9m9QxtDoBniUOOjVCOC5Zj04d79J0th9AtyZFCqXejoD+fnek/1N1esrH3ou
	QWQzORFZ1s6uQzN8rKdKTTFpkxOuOQRZdrNvBf/K4kuXVlXDJ01q6qfaZyUtM2skorMg3GEhqoh
	jn8D9CdqKjhy8CfOHIvZOUZ9TnLCxLnApjk2X3g2tSZIRkf+pXyvgTchnPIHdy5RpxsvX6W0am5
	1YLSg4vZlgo0LYUmoDQOY2hQ7JvLWx3JajlrixtvaqJrRGgsdozBJjWZnZSg12+tvrvADu9gzLt
	NQBQEYaOsziauk8dR7W+8g4M3C8AbwzKfpvM1cHbRaKiPCWvrP6rfwCD7Xh9SDpRBjnPkj/l44C
	Ghpgca0NWBO5fMqYyoS7ketFkjnjfqLLKQEuNPjpEWN0hk8SeRnibcpJ8I6VyFHM2+30xi8cgG3
	eHQ8/ygQ==
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94f139420b8mr862400185a.6.1797597640604;
        Fri, 18 Dec 2026 04:40:40 -0800 (PST)
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94f139420b8mr862396885a.6.1797597640210;
        Fri, 18 Dec 2026 04:40:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8d15sm3944740a12.34.2026.12.18.04.40.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:40:38 -0800 (PST)
Message-ID: <6f4ca9a0-28d2-480d-bfd7-715db553496c@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:40:36 +0100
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
Subject: Re: [PATCH v2 1/2] mmc: sdhci-msm: Enable ICE before enabling crypto
 support
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Eric Biggers <ebiggers@google.com>
Cc: linux-mmc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org,
        stable@vger.kernel.org
References: <20261112-qcom_ice_pm_enable-v2-0-177e454d6f22@oss.qualcomm.com>
 <20261112-qcom_ice_pm_enable-v2-1-177e454d6f22@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-qcom_ice_pm_enable-v2-1-177e454d6f22@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX0uuhmHKQGD34
 RR4UXWLzxAVzxS1vFwexkBFzPz+SCY6qJVHmo2T5MTSe91mq5ppWkLrae7oi3P0eubwXzGxWlDs
 fm9QuE1V7msxTxIpAXhWkxjDmPC/8vgKCtOO31vcxlPpz48TozKC8SZZBkZ4u0gTEAH6WhlWrzN
 3GhoxtnY7lb/l55taL3HU6aJtHe0vANpTm8LH4DoLmcE/nJ4lYDt0PVfT6qFMEvLiuyfMws1J3V
 f3nTl3iUwPdLLcNM5kF796Q2aDsJus2t6sBdd+G8r9NjRKQqV+BZDB1s2wbrKFPLHLmdL1FYaYb
 rz797AKKXsvY1wrmG3IBwLv1eWyVjderAaHi0rAkwEDAcBUFISEmJHBN+0cpo2w5nDxx3Anr1cI
 0UjLv9CMiYpExLtXTTvYrBDfc2LVhYO5k1jsTxmRGpf9IXz4UV21Yw3uW7HlEwhn/ltpNio0j6w
 pfGgdU6C9vd3TfO42NQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfXzYwWtVLDc71f
 hMJYqD2lfeJEovCFTilkE/hofXX38dKV/ldlujUcbU+wZimmvetxAe6KLVBBzlDh8K9kXclFhkO
 kTeQrta2a00SiwU1MOIszq0xxXQZ6So=
X-Proofpoint-ORIG-GUID: OOJCyrBL2E55xKzG5QfUXureWuA34NN8
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b2529c9 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=1FDPRvMq4MgV5h9ZZ7oA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: OOJCyrBL2E55xKzG5QfUXureWuA34NN8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050

On 11/12/26 2:18 PM, Kuldeep Singh wrote:
> sdhci-msm currently exposes MMC crypto profile and sets MMC_CAP2_CRYPTO
> before enabling ICE. This leaves a window where blk-crypto can issue
> keyslot programming calls before sdhci-msm has explicitly enabled ICE.
> 
> Enable ICE during the sdhci-msm crypto early init path which ensures ICE
> is ready before blk-crypto can issue key programming calls.
> 
> Remove ICE enable call from CQE path, since ICE is now enabled
> during SDHCI crypto initialization only.
> 
> Fixes: c7eed31e235c ("mmc: sdhci-msm: Switch to the new ICE API")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> ---

[...]




>  static void sdhci_msm_cqe_enable(struct mmc_host *mmc)
>  {
> -	struct sdhci_host *host = mmc_priv(mmc);
> -	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
> -	struct sdhci_msm_host *msm_host = sdhci_pltfm_priv(pltfm_host);
> -
>  	sdhci_cqe_enable(mmc);
> -	sdhci_msm_ice_enable(msm_host);
>  }

We can now just set .enable = sdhci_cqe_enable

Konrad
