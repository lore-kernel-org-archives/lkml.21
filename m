Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439123;
	b=nGYvTekAA53hcA3N34x8wKv/E5Nvt0qIR/5jnnf+CMxUyNrl3GaL8ZwIM/5ZSjaTEOOL
	 6t4ethK3jdvfSVlFoVgZ5N9YAso/+0lzbl+mvsKiBK4JvTsFRkBDmserhH5nxqBgc3vz3
	 3UgblwYonaf4CqgpvWEgsdCyEYJOQr2KiTNrn/KhKvyn/K7saqJ9dbaMb5wM1Cqb6kQ+d
	 owJnjcra9wBX9RnMsaQIvxfoyXFsC6nNQn4oLWNPmqbvenqgfX8zRAIISs2REClrzlS1h
	 hGWQg/4D7XlQfAlc8PYkWWjDdbCy8FioFqlgnWDvnkQsZvq8GobNI2pMzRvpvT4w69w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439123;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ypZdlGtcicbhGI6r9UwLcgnhxFwoLdz3sxVHRLHNrjQ=;
	b=ATELXcz8kKai3qJl80bi6VOybsMqEHiFqVCAPWVsKaMH6JeD+pP8l8OAaaqbploaMXq+
	 65oe94VOsuw+WyaF+AidCpH0AyvRDuEIq4/8NeFMAypWvEIWWcq4ne9Ngyr+fvYy+YNt2
	 o5jcFbyo2ZF73NSsVjN3mapcX/iVCNYmhP8RiIsLJ9fFHWUO6u3hcHFL+RgR/7IFecylS
	 ZQScls9WYBAZNYetEnB8O2G9AY0jO2kGnI4s7rUgmBA4f8emW3ypaG1G8e5yzhHDVAy+a
	 aYDQmGsQMmiJe1CTRRTo4xxnC9UQq03u+/TusLtUXHKlKH/ql9n9OufOv8uw2Lz50+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b+moeczF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EakRlJuY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF27606A329
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF27606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b+moeczF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EakRlJuY
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpPdi4076788
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:38:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ypZdlGtcicbhGI6r9UwLcgnhxFwoLdz3sxVHRLHNrjQ=; b=b+moeczFy4NVKO3K
	D/DOt1gOuRdh2kB1Wp0uLgEoLIUQOVoIbJz1uklpUt0LDHpYaCc0V0EDYqsZvsdH
	kn8STDUb8sM2fMomw2LHd4Z6CORjJZfH1U01z0r0jnk59Utne1mCB/nKCeGdUi0V
	X1v0FsbxzG6gHGCuZ+swJ+nPSYLPdyU7MggDLLqL94wzRuqHHSs+PpQe3RTucuMO
	Umh8JTNdvPFwcoLN2Fo1FcC6PxeQJC6Uld8bcb3tTtlr88cay+lm0SFt8DU7cEha
	VaFQRZFO0Im8FtQ9AIinOhZ3xMz6VZAQ67nMOVMoIKctW5BEGxYNjl65UVsFMB5D
	3Giz3Q==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7v098-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:38:41 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536720195ebso9974551cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:38:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797439121; x=1798043921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ypZdlGtcicbhGI6r9UwLcgnhxFwoLdz3sxVHRLHNrjQ=;
        b=EakRlJuY9auQztgJ1yi58nAlJZzj4yvrlKXFhQqQadWi6a+UND3sYJbgFg/N40VGWl
         vTX8wvF22/NToCz+k77+sbQbkZooU+kKA20by4SVjNo22Uh9BoV0Gb8YJ+yG9AXHJY6N
         fY7Hp62lJihtKCCBAOFFvYHfa+eA2+u4nNyhvXVpguPXXZZQ3mEW1PVSTbi1mE+tSVr8
         3wqVskozpX3DeG3dXNJKEQ3KlU4ZY7anXb7Zr0Ez6NyJuzr2zraoYeQuGumO5tbXgEHU
         gvxYDqvCu6/8pGm54AbewGi34NKVZqKHxQLdPHE8QKvOdKO1QJirmoKpSODXLKei1yMT
         QEHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439121; x=1798043921;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ypZdlGtcicbhGI6r9UwLcgnhxFwoLdz3sxVHRLHNrjQ=;
        b=qBCOmxV+83b6nI9qLRgHMFqXqwkUKjMZdQi2nmEQls0vm4Dbvg1/X5VrW5b7cu8WR2
         JsFiC8xbqnv08WPNXpcDfSJhjxpnCH08IWOPXnU9LfvDxjaveWNv+Lsh1A1PNvUae5dz
         pYvSVxBJTG8oAJcojn0BIKweDYfHU17ablW7zYqw2+vdsDtFRhcvz68haCZThWA15G8R
         QbZ+XuW8flt3upnEml4moRLuoQ4OhTeKqesQbItpDIAd4W12MsQG0sFSD1TOk54KKBsV
         NmgPt6X/W/0NVXPHCfgbve8v+iHxhgmkkeq50jbSITANWNBvgqgfZHUGPPRQm53d87+D
         994Q==
X-Forwarded-Encrypted: i=1; AL+hErEf9cu22+nnn3o3fWQZYoIUGuMyOx7OA9OnjZHHNgnbi7i5wXyMo2hvD7aGdauSsbklxdaDrqih4UIBCnU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFP17E6uF/eEB2YW+ybLXyKKeRhacfUq2CtviJ4poMXGHHV3aTq
	awt9EIRDT9RLXu9g6QkcBlwaD6t7JYVeG4H/xFN8oeBpFuMLwX72CTo3kXNfWHnbE+xMmhp73UY
	xZ7av53v5wW4kKshj+N5iOFFSEoxX8HV9hWbAylygSBiS4vzB6g6U4r3DkM2jZbzoThXO3di5FA
	bqTg==
X-Gm-Gg: AZFdTZfnd3H0L6wTWP7aZOIAeSc3FrvPC6W7/wsBGl4S4i1S075TmE0Ndmgp6RcQefm
	/MH5gq8WU4aQlKGnwu6A+NI3f7HBtBzUmkMKARuAQmwk+s6W+dHC+WQ4IeGNvWq7lRcUUmGmAfU
	OX7X8nfGZMzK04VFvWxTfGKF1UsqVOV7u3Cbfaal3NNAHGb38f0qzKVNd3D647mJXy4mhv+bd2E
	3n05p/g/38eY0m8QwdBcc7LO860RCVzktzsO+iflLqcOGxbJF2Dm0LL5cCfVvDzYfYCvx/wNBuW
	GMYuAU4vn9hZBdQQukb9vXqV1oaP/O1Y/EqHELy8iK00RbLVLXkjOPXsWzvHdhyDj9M3cGXbalK
	dS108l8w8kX3972AU0KSdyO5jiFxHbCE/fRBR+vNTpjkK7qolnOEYaIAnkVpXTlu8KMm6UJjpoF
	2iQaixphrAzanZR3xkmqA1h1VOB9rj1l7V8QORKC/Eg4JSacROPDoq+UotjLAk3jAp53QmUuQgP
	N9Xz/kGAHb6/6/HWE/hLxLuMyRM8CEZ0Y1/ahekQ76LKoGunsQFqw==
X-Received: by 2002:a05:622a:8b17:b0:55f:e4d8:5b32 with SMTP id d75a77b69052e-5603dcd60admr46572981cf.48.1797439120730;
        Wed, 16 Dec 2026 08:38:40 -0800 (PST)
X-Received: by 2002:a05:622a:8b17:b0:55f:e4d8:5b32 with SMTP id d75a77b69052e-5603dcd60admr46572531cf.48.1797439120101;
        Wed, 16 Dec 2026 08:38:40 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90815sm93543566b.17.2026.12.16.08.38.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:38:39 -0800 (PST)
Message-ID: <5d189db8-a7b7-49cd-a548-eb9e350184ba@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:38:38 +0100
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
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/2] mfd: intel_soc_pmic_chtwc: Add Athesi RT80 model
To: Kennedy Cheskaki <kkituyi@hotmail.com>,
        platform-driver-x86@vger.kernel.org, linux-i2c@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        linux-kernel@vger.kernel.org
References: <3a4455ff-77f7-4c24-b1bb-dc4f9bf07574@oss.qualcomm.com>
 <PA1P192MB3260AF733D90400F8124AC3AB75F2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
Content-Language: en-US, nl
In-Reply-To: <PA1P192MB3260AF733D90400F8124AC3AB75F2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NiBTYWx0ZWRfX4csRKv0q9J5d
 ZXUAagqejix8qF0E92bWCd7cL7Jv6AyS6lyFYypsLXNhC7Te5aYRDWmmee8Sx7fpNpqOkcYfhaY
 uhwAHakQ+fnL7n01PNDCSDsi7G7W7FE3TJUcFNQq9eOFlLeJ16DR7SdslArRb5WEuSpZbwgBVzF
 z5RcHMzNgp4Bht9zPd5AvZL0qwLCBi1v1MKI/4JUUTb+GkzLB4eLGt6GVmi+GPPEUZNripqokv2
 5LNCdN4/oPoOl0muSw1t/kdlfiWfQ/+72X+hUKs05r3TBrEm5kvmzmxr4I9ENcWayUe2uWVOq0L
 tx3W+tl3qYAaBglrlaR4InmzXCxbL+aXwvzy2PL0pjAre4GxeS7tI1hs9p6TE50G2h8SoaQeESZ
 CgdoElC/UAQqc2WzZA7lnXP350eDZqCreSo9tR11nryYZDQN8xGeGZ6qPlk0py4ig9u/xZXBAcz
 tfnZvLQbXaBgUMfigag==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b22be91 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=69EAbJreAAAA:8
 a=EUspDBNiAAAA:8 a=bBKSI6PuS2ACXKguLicA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NiBTYWx0ZWRfX5/YSZYPRZyqA
 HwI7RY/ckDWPAw596px8px/XhN5iTBXznUYfYG9C4mpQZRLSPF3III8lyHqiL1XvFuhxMbxZma1
 NdlmgKJD2/GrtXaNcuXre3ADCbsBXrU=
X-Proofpoint-ORIG-GUID: CWmDdguAunMiXh4eh7ObYIQkNhV27Jw5
X-Proofpoint-GUID: CWmDdguAunMiXh4eh7ObYIQkNhV27Jw5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160066

Hi,

On 15-Dec-26 22:13, Kennedy Cheskaki wrote:
> Add INTEL_CHT_WC_ATHESI_RT80 to enum intel_cht_wc_models and match the
> Athesi RT80 rugged tablet via DMI in cht_wc_model_dmi_ids[] so drivers
> such as i2c-cht-wc can identify the board without duplicating DMI checks.
> 
> Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



> ---
> Changes in v2:
> - Split MFD model enum and DMI matching into a dedicated patch as
>   suggested by Hans de Goede.
> 
>  drivers/mfd/intel_soc_pmic_chtwc.c | 7 +++++++
>  include/linux/mfd/intel_soc_pmic.h | 1 +
>  2 files changed, 8 insertions(+)
> 
> diff --git a/drivers/mfd/intel_soc_pmic_chtwc.c b/drivers/mfd/intel_soc_pmic_chtwc.c
> index 1111111..2222222 100644
> --- a/drivers/mfd/intel_soc_pmic_chtwc.c
> +++ b/drivers/mfd/intel_soc_pmic_chtwc.c
> @@ -180,6 +180,13 @@ static const struct dmi_system_id cht_wc_model_dmi_ids[] = {
>  			DMI_MATCH(DMI_SYS_VENDOR, "Intel Corporation"),
>  			DMI_MATCH(DMI_PRODUCT_VERSION, "Blade3-10A-001"),
>  		},
> +	}, {
> +		/* Athesi RT80 */
> +		.driver_data = (void *)(long)INTEL_CHT_WC_ATHESI_RT80,
> +		.matches = {
> +			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "ATHESI"),
> +			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "ATHESI RT80"),
> +		},
>  	},
>  	{ }
>  };
> diff --git a/include/linux/mfd/intel_soc_pmic.h b/include/linux/mfd/intel_soc_pmic.h
> index 1111111..2222222 100644
> --- a/include/linux/mfd/intel_soc_pmic.h
> +++ b/include/linux/mfd/intel_soc_pmic.h
> @@ -19,6 +19,7 @@ enum intel_cht_wc_models {
>  	INTEL_CHT_WC_XIAOMI_MIPAD2,
>  	INTEL_CHT_WC_LENOVO_YOGABOOK1,
>  	INTEL_CHT_WC_LENOVO_YT3_X90,
> +	INTEL_CHT_WC_ATHESI_RT80,
>  };
>  
>  /**

