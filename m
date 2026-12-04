Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395788;
	b=eUMReirISkGXDyEhXyPyXiru9wxClfrrCBPSQMc+RZm+IepcH+Bdl34B7rXbak6JqroG
	 PDQ4WCWd61KQkwJGxASqxcUrRAwQvFr/EpTE+9DAc9nkus8SnhmMu/Dm69az6yDWLOuuQ
	 iGmqh1IELG90Ea4L8u+HTBsxHl5h44lLOrCtovL8ikCA0g/O/A6OfMcivDYlILly7x0Jn
	 tbnTTIldZ9zgjPLeJSczboHojNAzGxnLFER2EPDTGdrlmp28Spv851sACfB4X5lrVrI1v
	 sDSKw8gYpedBIU6UCoBKa64/Edniex6l3gZwzXC71cS9DYgK9zb0Jy+ewzAh00hy+Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395788;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+1iUg7wHHc9B/HaE2k1wBapsSQW7GHCMb6nvDOHzHmQ=;
	b=N87a5MoAdlOaYwy3J3os6YFXHWHJMosgSTKAzA/c0OXLZxFTHL1BD2jcf+Rb/eSEaDuT
	 taJqxxLtNEm2ipyezRhNGAkaA3BwVCgic0QHMVfARnVB3r6UDkRRpaYJSpAG5KPwMKU3B
	 QaZduJORq7iz4nriaKCOcIQZa1c6AVbVnTciafvmJ1soIj1e6zZMkolHe3d9wCm806xPu
	 WCJ6yv9lVro7CW+Q09xiPcRK/gk/HDCsfNQKsLr9W4Cdi4nxOWo3LWXTPKjA05OzhGlG3
	 frHyZa63Nv4NwSRthofUlycs4k6x+dkXIMtH4ICTIpXppHrGBLsQttDB0/KYIeJXoDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="dI2/HQ5s";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i6Va+USa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816B1606A685
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 816B1606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dI2/HQ5s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i6Va+USa
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EQun43264122
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 14:49:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+1iUg7wHHc9B/HaE2k1wBapsSQW7GHCMb6nvDOHzHmQ=; b=dI2/HQ5sYVS2lpm4
	ZdkQ7fTsI/GccH20M7nQF7xUDRkmA1VRBz1KZfMz1f9zNZa9aRewLG4MAG8qSTv7
	GNjNDsR+2Uy7V5fUkAOvptGTGBEukGOkvyuWPR3D74+R80jY9U/O7mQpQKWg3ng0
	nk1+Y58yMP5oUaKLjMcmG9P6FIkrmqchNdwOgZbpRppENUfkVtWwk4WdvC8DY5yW
	OhlpJUp8RU0LIbnBvm31ByO+Uw/7ZgzgCMiOVcBTGy8zUnJaCIS2TGVZ6JZa96Ea
	alQIb0c6zD0tffp+HuqwMMhEibxkgxQngn5hD+QYR9MrTs0d8xUAg3uNG8VubX0z
	M0vD8Q==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qhrq6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 14:49:45 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99859876e19so63522241.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:49:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796395784; x=1797000584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+1iUg7wHHc9B/HaE2k1wBapsSQW7GHCMb6nvDOHzHmQ=;
        b=i6Va+USa9arlldZup8zgbIrvt+TA1UgtWOTgJWcBiSNF4S0Iyacn2PHz1YbfV50lul
         D1A5iGYuFuwBcX0fa2qjRcvu1GXgdkfT3TTPeTCbt4emksEt83A5oTvxr2KwsDPsm6vl
         RLtLKCsMY9V5Ywm5ZHtZdQz7HGEtgwUOaKoMXu6zBBaozspS7Jp2FmDNNJEs/os9lLPl
         UbRfvo1f/Da+zCjbyjw/TPdsYx4ryHDWGKF6W+9XrLZ+ZoW9Us3yJo5YjNKKDjHLoRhj
         tj6BsjZwOOd7tF90Vv0QMTJh5yp6VPwZkYbxx/W8bgz7HU/3pfKwZUs1jJuTeGZYkAH6
         RhDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395784; x=1797000584;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+1iUg7wHHc9B/HaE2k1wBapsSQW7GHCMb6nvDOHzHmQ=;
        b=bVEZNfvNus42yXlcngjFgxZoDKuHyy9/i+2cZZIZ9OiSy2iluyCF7vOnkbSpw2YkQj
         dmFTc+BuaQ/Cle+NETs4oTm6EiErfyWO7p0JwOuuwyaT2Gsf+FMsT0pggTiXu6FfrDEI
         oX/mImdOTcJ6Xm3OI9FC/jtsTk5vVGqmU0hwWXKlmtU1VmIiI0+uwJ6oOiTkwW+ESSEH
         JV8/eydZWPKpyVybV2tONLW1oVr3z4Fcscgp82YT1QZe7B556TVomuf1ESyutKbkhYhh
         6sSldVagxOa/PYuH8EJoQQzdteWyRdzL0flh5umbx9kxmI3e6FS2HV5BfCQJ0+jC9jNc
         OrQg==
X-Forwarded-Encrypted: i=1; AL+hErHyfqLqWYMifq9pfFYFdHGeR2YidXzWGArTbkGB87h2sxGCpi5p/pwZeG1hLg9OcInaew8D3GOCEs1Savs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ys8hOxd48Mbl0EivLpIX95nfeOwr2lzUiYeol9UWg9++14B5+
	fe3CV+oO+OQBre2pMx2LYAhYebcGUC31KLgAzyzsUxLqXlZMqLw9qeAzD1xujkq96ZKSjkz02va
	0GH58gqRFAE9i8qY9dp3bS7zucgrdzvflUOjyoEofJRqiFdAsW9YKZMzqsL+vKYshcI0=
X-Gm-Gg: AZFdTZc3Gk8o62IDB59Fcw6DJa6c8MECEYA+apHRkNPk9IlJvBXNxGARwlsiAxS49Gg
	h0mhPknb5J/YKESBxECRCsDs9tYVb10p2cXuLCcRyRmI5zPGn2SWmZMf8DARDMyq9PVwivcK/SS
	YyXOMMzDFCSB7v5gIcktv+4pKbL1ufEgXv5Pe1U4Zpx5fLeIeuCa8ayyhPhdfDEe8BdOt1JA4pi
	I+96YkYcinYwlewkxmuvIREYnCqHkVsa2UQW+j0RFe6q4om+qtc9JNjt1+fNzYW2Nx/rTGaPLNH
	IxSfleWT/uxqePV9EkSVDxZREBBq5yZUvvAXr0GuReWSrwOjR37vTs67yALJ1rZ6WQerEbJdwpX
	4EzOfLBWUsYDESgdBH9FcziiOJ3Hn9lbEHpGrlCkv06RobK2WDZp6uxfmQ7VHROt5/expjo92yA
	GRfV1b8bSPZLw=
X-Received: by 2002:a05:6102:6f05:b0:7cc:2152:4f72 with SMTP id ada2fe7eead31-7daec54eef8mr1449993137.1.1796395784131;
        Fri, 04 Dec 2026 06:49:44 -0800 (PST)
X-Received: by 2002:a05:6102:6f05:b0:7cc:2152:4f72 with SMTP id ada2fe7eead31-7daec54eef8mr1449975137.1.1796395783615;
        Fri, 04 Dec 2026 06:49:43 -0800 (PST)
Received: from [192.168.1.35] ([85.196.172.179])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace7csm5269471f8f.14.2026.12.04.06.49.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 06:49:42 -0800 (PST)
Message-ID: <ad365131-0660-4c54-9523-482f314ee4f9@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 16:49:41 +0200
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
Subject: Re: [PATCH v4 13/14] media: qcom: camss: vfe-680: Report the address
 of the current frame
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-13-c271022b4b0d@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-13-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b12d309 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=Q/e3f29T3Hw2hnAEzBPF7w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=jOkT29Pq_N8NIV_uLm0A:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfX9WD3AFvvstxy
 As2hcJp1ZKjSzndSYcdfAwrO/lZtEkVVCogl66PDX1VJJ5csf/ui/ZfNEF6WfiPwRczyJRBmkel
 DyRyuV6/zXYyZ5h4io55P1xxA0+eh38=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfXy9mZ+BvruU36
 8qrd+7CAmShcWyuyx5QZ9Ahjo4pRXeT8HPw+SywR3o1LUTo159rlCeoY8X8A8jp1a4jGohxlLCf
 vJPKJF89c3rSiNJ3FffE7vxFnOP0Z75MITGZ1fe0bAj0HQMwb9xsjzA113kOtYXDNEWeN6OLwvZ
 wNdhUrbbjsd5Xv2AKNhwYf5y2P5Y28SECPoRhyp5avzM/TWqYtZZ6OUXqS9EAa07DLSpEhkTFEa
 /NNOHS+r8xEdTs1eUWZ0g/oY9yRV5WN2alvILWOg/yJW/CJ15spFxvi89P01thdbEr9UKg6FC7C
 wxNwi7zMx181igxVsc8wmpiaohPlc33aTmL4L5ciMs/Np0YRA4tRo0hQ9g3FLoc1xEQ/E+rweFN
 +DDm2H6HDX0vvcAI5xV8xetUz24dKdGZvx98cjYCkBfvlQ1xXedIQx3pEDy6uE10G+ZRJfTyok7
 Ilph4dxqKk+qUVT7mmQ==
X-Proofpoint-GUID: 09EHus7JphKx66I-09QXkbsUzVWS8uaL
X-Proofpoint-ORIG-GUID: 09EHus7JphKx66I-09QXkbsUzVWS8uaL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040058



On 12/3/2026 6:53 PM, Loic Poulain wrote:
> VFE680 write masters report the start address of the frame they are
> writing in their address status block. Implement the operation reading
> it.
> 
> The block was described as a single register, with the wrong offset for
> the lite variant, whose write client has one more register before it.
> Nothing used it, replace it with an indexed form.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss-vfe-680.c | 15 ++++++++++++++-
>  1 file changed, 14 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe-680.c b/drivers/media/platform/qcom/camss/camss-vfe-680.c
> index 99036e7c1e763a07c077e4ce024f3da2575a95e2..984621c1ac5e9083fc1a0581faafbd5772f5e5d0 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe-680.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe-680.c
> @@ -54,7 +54,10 @@
>  #define VFE_BUS_MMU_PREFETCH_CFG(vfe, c)	((vfe_is_lite(vfe) ? 0x460 : 0xe60) + (c) * 0x100)
>  #define		VFE_BUS_MMU_PREFETCH_CFG_EN	BIT(0)
>  #define VFE_BUS_MMU_PREFETCH_MAX_OFFSET(vfe, c)	((vfe_is_lite(vfe) ? 0x464 : 0xe64) + (c) * 0x100)
> -#define VFE_BUS_ADDR_STATUS0(vfe, c)		((vfe_is_lite(vfe) ? 0x470 : 0xe70) + (c) * 0x100)
> +/* The lite write client block has one more register before this one */
> +#define VFE_BUS_ADDR_STATUS(vfe, c, k)		((vfe_is_lite(vfe) ? 0x474 : 0xe70) + \
> +						 (k) * 4 + (c) * 0x100)
> +#define		ADDR_STATUS_CURR_FRAME	3
>  
>  /*
>   * TODO: differentiate the port id based on requested type of RDI, BHIST etc
> @@ -152,6 +155,15 @@ static void vfe_wm_update(struct vfe_device *vfe, u8 rdi, u32 addr,
>  	writel(addr, vfe->base + VFE_BUS_IMAGE_ADDR(vfe, wm));
>  }
>  
> +/* The address the write master reports for the frame it is filling */
> +static u32 vfe_wm_curr_addr(struct vfe_device *vfe, u8 rdi)
> +{
> +	u8 wm = RDI_WM(rdi);
> +
> +	return readl_relaxed(vfe->base +
> +			     VFE_BUS_ADDR_STATUS(vfe, wm, ADDR_STATUS_CURR_FRAME));
> +}
> +
>  static void vfe_wm_start(struct vfe_device *vfe, u8 rdi, struct vfe_line *line)
>  {
>  	struct v4l2_pix_format_mplane *pix =
> @@ -238,6 +250,7 @@ const struct vfe_hw_ops vfe_ops_680 = {
>  	.vfe_wm_start = vfe_wm_start,
>  	.vfe_wm_stop = vfe_wm_stop,
>  	.vfe_buf_done = vfe_buf_done,
> +	.vfe_wm_curr_addr = vfe_wm_curr_addr,
>  	.vfe_wm_update = vfe_wm_update,
>  	.reg_update = vfe_reg_update,
>  	.reg_update_clear = vfe_reg_update_clear,


Looks good to me.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

> 

