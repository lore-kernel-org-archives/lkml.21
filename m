Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259761;
	b=tPHCKQ3OPJ7/xsLLSI63LIIaoQhsOMU5CbJIHGYv8Kun2W9epEXGuSEMVgRjQ7kjLac1
	 dUdd5syKA55a+3ULMOc2qee0qXwM+OuZVHfnP1+Ap2WZm7gZHJSbpzvZZOeLBxjt9XS66
	 IdJ1DCdb+wl22APIDTvUPH6rk6yF5UqQ+ml9pXO9nmN56x+O/7vENpw18Bf9LiVWjnGxB
	 2cH2o0U1KpCw2X31/U2Ye2334GWl/f33O7xZeRFl+oq0aqxpfZ4CJzA5qgRLjECfUBboM
	 CFMfhkStoWTD2xvA+XN6OepDB5AMrYABOij9lpjqrwkuKBOdA4e6CQOQmg83XiZ7KeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259761;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GVFnZRza+F18JWt2nBxptObG5q0J32OGnVCGubGnMaE=;
	b=r6RiiTimk25FC7dAyy9u6WXC2oAfySFm6lmxZEmF1d3Gf3ykDK+HUeGtZNI0zwLF52Jb
	 MUaiG1f3f17t+wRc0STUeHEYdhnSRhIl4fS5+DkJ5mzR3/CZ+qLdxo6VGKOvKTo7MCJbW
	 cVa3YtTpBIvoYj0Fl5aN4dOyznL5ZpRFbJU9jZ22pJn8PHPa4sM964hgYGLFmRRuvtZ5o
	 UwhH7H7fjYM7bLiUy5euq1FVca72LbiQ3+DUwv71oSE7ljwGGoI1fUjkqQV8uJJAJ7sij
	 Grmj5r90ydU6iu4rv4WhzeP9rb/p8LFNv0eVahO577jnSY2WHTw3MBQ3oGWeLwnnUcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o4rYG31j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Slj0bNEJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3612F606AA11
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3612F606AA11
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o4rYG31j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Slj0bNEJ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjrBo3671813
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:49:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GVFnZRza+F18JWt2nBxptObG5q0J32OGnVCGubGnMaE=; b=o4rYG31jqecypOqy
	QaWeUi4LRzZFUAzj0OWSGCQzSVMG4gfFQtg20HmIokVuomWu470tWiFqOewqTnKx
	rpu1mXb2XxxGpq3S9v2u4YUoQtL+QBio2oA5TtG0F5GK9BxHwvG3yc87eETiL4vU
	ao27ZsoluAtEURKCDTjSwyJeU6eJv1zFZslAhB7BSgOZrM1diWT0oaFaiDD0cUXt
	ZtFNsQp47bKMipQjFl5Wvwe6McBywaxRJvwX3bXuhycH4U9Famr1aAGJM/f5wX37
	4hXrn7cmDhn3BfCWPhMPeKOQ/QQo9DhbPzOnL3Cz7955mKyBAlFXjXlqj55NRHG2
	KAI6/w==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1krtc3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:49:19 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5fdc87a66so7483337c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:49:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259759; x=1797864559; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GVFnZRza+F18JWt2nBxptObG5q0J32OGnVCGubGnMaE=;
        b=Slj0bNEJ2iOIz2IyStEqsyW0A51tdc1mxVYtMCVLjhXp+aqduApFhCAiYejtdHIvh9
         nMkpRm3e+Gcl4cavrfm/Bn7sHoeMAFe5xj+kWAyYB1sFp+/FBnab3C2bjBNOTkoZHNmN
         7d9HhXar6jy/WgEKuGjCXZ50ygt1r2CD0Fx3XpLVdiOCDp4Wp+n58eAAPrzezIB7kBLq
         +vA2EPm7LtJzVR53dgs9BpFkNLDU8HrblPyFe0d/nF1RN/K1xsl2/OWbK37nW+NIzM0l
         bgZSZ3IO+XymWyF2WTZtkFGGDWI7ehtVFsHo6PYfV5wLDy+40aXLlHJajmxu3PehLLuO
         DP4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259759; x=1797864559;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GVFnZRza+F18JWt2nBxptObG5q0J32OGnVCGubGnMaE=;
        b=QreCvxfo7NOkGCyBe+G3nIw7IEruLFllO/o+ou8889n4zWSUE0AV6+IdUMHZM9+Rpr
         Q+1/vKrY0mCP+/GBaUf09buiM+X1hSR++fKpnnbTvwnBIq7zzeIoFSaqmhnbQCq2D2gb
         o5gfo5Kz75tBlK72WEMZkMr18ipPLluyOHnRyY/MbqhZ1TcUDzSlTTFDRgTnYVpKo1J1
         NLx6Y6HWTMUbw+BjohyTQxLsJksTmmR5wEUVpNlA0PXiYciQ2pZy24xG1boAE/OCO9oq
         4fWI34a3Bl2W/nbNQskKYzsv+t85xu37707lsPW/tv8xo8DZgjBgUsbgvkC7eYkh3EpN
         YgNg==
X-Forwarded-Encrypted: i=1; AL+hErHZxliIfdldlAwKZOvwmUmMiKFkpR7vY/nrEopgnWSN3Hozcan8yfrUarqyeCfWQto+e7L4fAo2WMX4BY8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8J7O3PtIcYr6RrG43LglIBORmg2IwEoVm3PHK8DI7DddqkN3NB
	VEloqaOTJC7gKbkG1tv/sPmNW63Z5/212fppqb0xirT38fwUO1Yx1+ItIhC9SFyxSsr6KUly18+
	Q3mhQAzQz7csFAK+C+mXpT5r172+A8qQZcGyPq/G8QTmRSC77HZGVTtjanzbnFkf5I8ZApTkxvj
	E=
X-Gm-Gg: AZFdTZfMs44snvkCSyGYgyVLX+1thkoZPjk3gqb5tbJMzO1LJa0NDCQRQl922gLTjWs
	zljjbagBp546/UW6U6R4ybZt8MsQvipuWjg26AW1/ZldWbuuwmmeNlmxoyUmfSj0wStPLj+AhHC
	r/rlcU3Tz8rjWfmS/CUqSckkZ22DuMF2SPVi9VuvCLqHgpDP7aykhO9tni2AyX79SKvUty+lppz
	zIrFdKj7W/xtqzBfgdM5hSAO99TaMANmsAU9ZRIFCxXgIDGaFhctpZK5Xwn1hCIahjXlNyVcP7K
	xrJrBC36PiZE6Dift2ZJAJCA/T9wXj1jhbAUl89enHkMRhqFDs4ZX58dAJHYJYEmbZs7kjLVh0P
	KADn9SfyW83Y9u1drx7pR0KLxXR/VusByq9gFVbeqbEzfnx/bSYjA0gylgpu495QgFxpXEqpwqN
	MGXX4pOuEC5WrV4D+yjNmiaDpQheItghH5EdD3og==
X-Received: by 2002:a05:701b:4190:20b0:1b5:d170:5d37 with SMTP id a92af1059eb24-1b62529eab5mr5384741c88.14.1797259758917;
        Mon, 14 Dec 2026 06:49:18 -0800 (PST)
X-Received: by 2002:a05:701b:4190:20b0:1b5:d170:5d37 with SMTP id a92af1059eb24-1b62529eab5mr5384543c88.14.1797259753709;
        Mon, 14 Dec 2026 06:49:13 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm22813952c88.9.2026.12.14.06.49.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:49:13 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>, Goran Sustek <gsustek@gmail.com>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
        Nazar Mokrynskyi <nazar@mokrynskyi.com>
In-Reply-To: <20261110002121.90167-1-gsustek@gmail.com>
References: <20261110002121.90167-1-gsustek@gmail.com>
Subject: Re: [PATCH ath-next v3 0/2] wifi: ath12k: accept what newer
 QCN9274 firmware requests at boot
Message-Id: <179725975271.517218.5663929056742720802.b4-ty@b4>
Date: Mon, 14 Dec 2026 06:49:12 -0800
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfXwKZbMTZm0CW7
 djRxJbyQIdNilA5b+fxIzGXk3bsQ09WE5NIAuRJcKq+KpxVnN4YDZo09hi8PclfZf6IQLyTxsvd
 wQOlQT//JcNoT53Hf5PC68vUJ0z6ZY0ZS6Lc7eJRlOUvKygbtnDSoNd+s9c+3sZUFpzlBcalY2z
 DvGH2jTlgnykLwL/w6ljMIF7/fftMiw12foBzuzUedfOSCsealo7soIpq8hW8K3NZgcpybIUbmY
 zWiz2k7l6tJs8POmUdKcnPomY1peGyxBbli6myV2eqIQ7Kbra5NM5gFDD9ZzZeUVrGDHyjoundD
 xIAlzp4fIu5VBUxYaJ2W6H9OFkizZS2ajDDM/Ibwhf5FGUqSFTXMoxeEWJaohFYlY46AmDt1Vwj
 /A0F/9YeYnsHsKizNnagxniXTSPiFEW5VuY1w7aacyvjxTUW11bXB0MeAl5eImg6eKZKqxTtplb
 6fYGx/cJ0l7q16WV56Q==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b2001ef cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=NJ0bJ9J5PgJ0_RB5AcwA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-GUID: mlh0ENiGA8EO95ClD9jprVwdWeL674lr
X-Proofpoint-ORIG-GUID: mlh0ENiGA8EO95ClD9jprVwdWeL674lr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX5uE2UzAL4luw
 bGPiq48HGKYcbmk6l0QBEWqh5JNIOLeX+Vn3q2xHtW2ZuiZvwhInf2mX4BMX3EPfpkjJjTPecev
 A+/+S9SrBBFcFZrCnTzS/TeBt79My1o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140058


On Tue, 10 Nov 2026 01:21:19 +0100, Goran Sustek wrote:
> QCN9274 firmware WLAN.WBE.1.6-01243 requests two things at boot that
> ath12k does not implement: a target memory segment of type 0xa (AFC)
> and direct buffer rings for module IDs 2 and 3. Neither is needed for
> operation. Today the first gets a wrong answer and the second aborts
> the parse of the service ready ext event.
> 
> Patch 1 answers every unsupported memory type with size 0. Patch 2
> skips unknown ring module IDs instead of failing the parse. Both keep
> a warning, so the gap between firmware and driver stays visible.
> 
> [...]

Applied, thanks!

[1/2] wifi: ath12k: report size 0 for unsupported target memory types
      commit: 824978e229de404073e5bed742c5c5cd6f387afc
[2/2] wifi: ath12k: skip unknown direct buffer ring module IDs
      commit: 17a772fb6ab72d983f92542bc5d524a38de06153

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>

