Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391168;
	b=GIsPn285tnHMg37bSV5rCLYgGcvWJKsD/vWdrWbu3T3N/kw7JR6+IXUOjJgdQnUyDNZC
	 dR5SY5vPtri6dooFljR5WjdjcgPz7Z/LQT9TdimsQMLIa8MNJGJo93ZhsRKlJxTdFJBNb
	 cg9OkbJ5dum+W8spfMWdq1/oBuKJwt8SqUYy8wCE/5xZ1BR/X/dlVb2Xw8thyxPdzJmeS
	 sxCL3oXw/yqaP3wgLPKPTj0N18+SVEVnljMb6mI18lrUOTLQSI9adNudA9Is7bKxin3Yd
	 y9+dcjThaf72lZZlpHaLSRDeBBM0GOzxWTchnSoFdnOTEr0RnFn66jsoIExg9rrY8RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PMCvPWqBi4anyTTVWHNeqI1zWUVtPCWXvNzHb+pmjgI=;
	b=t0LeCiPbcS2aY94P1sWSI70SmNTt2SrexKSHXxojIhoBUg7PDccH7fVdaXk2iPSB5Ene
	 ho6u3muOvycQc2AwuVyxx6q2QkImbw2DZMNsuMnIJ28pcUMWDncT5Tk4OKges0iX4nSvN
	 GWEWlPqriSagGVbI3zD6awJtMZSyoEB/JHinYku148QbY9/HjVYyxauE5cypZYdFrSThg
	 7fNglUCzhCyWihnnA79Jt01JbGUMxOqV5EyzbsqKnLzC1eGMin/Bq24j5gYV04ns0SZtU
	 gFxM64oMccXBzRgWCmTGbb+OZ7NUPYnO6BD8Nj/FB2EfzLsIiDFBIaaDXovZsxhnh8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ENkwGQnU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iveo9VAa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4EB8606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4EB8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ENkwGQnU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iveo9VAa
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BICXm3692208
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 13:32:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PMCvPWqBi4anyTTVWHNeqI1zWUVtPCWXvNzHb+pmjgI=; b=ENkwGQnU1E1XP+b1
	eA7MHPwiS44UgZdXKI0zuNvGILqtcJoX38nNHeYuQ2/5uL0BUIhBwMUmaMcAOmLb
	kxnCkku4nYOBAyMbm70b+57yPLkg3RTuLl8jUEdgnkw43qzEGKmWkpNt4gKpYwcK
	hTMytc4X1dTZuuzzijjKEyEshjEtEenBwqNpTKJ1BEcEG1xQtxXQwOIOtfqCIhsB
	WdcKioyPLth34jCuQDBhw0kiKqWmr3BKp+F8ANtDqD9LNkhmJGQ9sS/BWm+b5Zfd
	5okNXeLeVnWk93X++KZPhP9o7FNy04/vda56tiLtkXz5/xTTp/Jauoi4CdyC6dEO
	ASju6Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qseyb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 13:32:46 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495af07676so122301885a.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796391166; x=1796995966; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PMCvPWqBi4anyTTVWHNeqI1zWUVtPCWXvNzHb+pmjgI=;
        b=Iveo9VAaGVJ4DEODVYKw8wP07pQZY8BRxOykN4kszyLJkvLHhchbfSenJzJsNbchRX
         54KQrz3RCn+YNbJ1vwXgD3/wTtuWNfWjV6VC28uzLBsZeQkJM/raHs3xVQLSl57abp6B
         8kT5QsPXCdkxw09oIC8vC8p5SiV2dJPXROjjQkSr9Gk//YdnRUN6yqrvJhCLeEk46qnD
         l7DdJAZ82w2LTEk28Ib61ZosdoZS42flHYpc/sew6wnq5F1NxG8+h7eDycZDcOsazP0m
         +RS28ii+Owsg0EVSKvDlWLUG8hxISYcJ4N9XIyiTIcK0+5LzKXolvissCysimAN9o0Kv
         QVZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796391166; x=1796995966;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PMCvPWqBi4anyTTVWHNeqI1zWUVtPCWXvNzHb+pmjgI=;
        b=A//8+Igjhf6Me5rS3nuIeCk8t/ITO+HqUDKE98+2h47QneyOgQJTVRY0eJgExS2eYO
         uWoDVc05YgTjifzoos7Kkiw6dqHTei6gWuw+gjEiTlQpe9kdiH39o5tJ6TWWK3Hawkml
         9Jn3Xxo14ZK3dVL2WZd6AIVIZYdoiSPvO+1Qa6xR9l0Tp7CCxXDPZ8lbhk6gwhKiGEqd
         hOwgmtxK/plsfJDU1p74r1jFq6MropUKgMjaGnyrM96ZRajcN/ZKyOLtVLsWe38Ajcli
         9UiIR6K8CV6V9J/6OJbNC8jObV3JDXWjVGBUAoz1CuB21/QfuBvxdJfs84JPRJLrGRTJ
         wy5g==
X-Forwarded-Encrypted: i=1; AL+hErF7tP4AEqQgLPC3VMJA4S82j5pn8qoXia7nuqV3ssxCAa8OwrRV+yzn8T967n+ZR2ek32WQo+HhvebHtYc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8d7BaFPaRndqsZb46T01Qf1uKrS9jgSktxF/pOQAHk5qWrylYA
	vEIjfwwyaeWmKdDe7sOSzHj7XiByDP7vC0zNR6Uz2U3BLOPbS/P9Tw8IExX4wb36ot9qBPs0vC6
	ECblXwFlQ0g/dhen3RG6hhFMf3C0D9lageYsu+rvywTL8CClsmaWsXT7nKy4LBnEzswU=
X-Gm-Gg: AZFdTZepSQYtIWXk8hPcaTq/xisHYokizdkesG4wwer6wPwJNHvTQOJRA1Nnn31WUBi
	XkS2RPKwrwc9RKSyxCS6teIEtL2iN9u/EJxt4hQ+kme4tQfCLV3aD4At/TyU+aiK0iPO7Duy8zf
	/GQuviJ4LT4OquRXWraySggWBi9MKX0AVA8GVyIS0jXj0aqpFd4swbZONi/6xbiljQb9PRBg4Il
	M2Rze9NBx9zLnkHaKcFdU7sg+I6G5UKDHJ1PPoTiWAA9W1KS0YJLLEs5yQl8lEsqZF6ofaiw4FX
	Lb+H7/KHSEr+Zzbk3zNomEL3d7cxKTq82aKKFzz5DxKONsJYHQvwTYvVtYLA1a8JvywIndsMri4
	KzMzHCx4NgzETP0wQD2VZ9CxRB1ZKEJIEFbKjGKRmeBHNdhOA3JT7FIb8WOGQxSsR++2P5qZfAe
	wxnRDVYSFB6cQ=
X-Received: by 2002:a05:620a:2790:b0:939:6dea:4f1b with SMTP id af79cd13be357-94a827ff790mr278401785a.49.1796391165761;
        Fri, 04 Dec 2026 05:32:45 -0800 (PST)
X-Received: by 2002:a05:620a:2790:b0:939:6dea:4f1b with SMTP id af79cd13be357-94a827ff790mr278393685a.49.1796391165025;
        Fri, 04 Dec 2026 05:32:45 -0800 (PST)
Received: from [192.168.1.35] ([85.196.172.179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm149357315e9.1.2026.12.04.05.32.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 05:32:44 -0800 (PST)
Message-ID: <04775a31-ac86-43e2-9f9f-47e17714135b@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 15:32:43 +0200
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
Subject: Re: [PATCH v4 12/14] media: qcom: camss: vfe-gen3: Report the address
 of the current frame
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-12-c271022b4b0d@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-12-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Ne9zRGD4 c=1 sm=1 tr=0 ts=6b12c0ff cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=Q/e3f29T3Hw2hnAEzBPF7w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=IJKxicu0WWPHBlGDJogA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1MyBTYWx0ZWRfX+EGAFKfHsXyY
 CADX3iGLC3VnkHWTw+TwuBd3SMdcn6AYsO3WMTd3wPxj7npZuBiajnijIpr0QC3oBIS9uj6M0Ld
 Ey+W3c8PozKqJhP0QvmeolBHRov583AV+0s2xbnsEVfYXLqOLr3uEYDhyfXfQiHoBVlFdaCW1sS
 6rJqL7l37obIyTHQYojShFttdLebI4ebtSjLKidBmbtTXwCuX+wBHFtuYgZESliob5Zp8HaPxGC
 TI/7izzIfgOrEf8mIRi43F+PE6JtSUpmv3JvaoC3AAOPsVZE5LLA9OGt1q5phfC+n4xjlCzQlY9
 5Gi0bQmMFLFsE8eLjeELIZnB1OqrPlRtPFUn61nsQz7Hjehc1XAuqZ+dnlc3gwr3gwTRG+4VyfU
 qBGmsfMrybGDaUi6z5cM67GOn4uG1Yq/pFTGryVZk42E0W9WRuBtxaPSUXPgcUNVgr75B9b694R
 NuuNyFr2msvAVZRyu/A==
X-Proofpoint-ORIG-GUID: K93lQWOOfKHeclbG6A_vft3iXG4SFmMc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1MyBTYWx0ZWRfXxRlKD9FdoAQG
 hvKqd3wAM6WLR9NTMj8nGh91glPQLcoOf8v7CNc7liZkzBxNfp1Z+OcrPnO6zVUn8+gHGZUCpVi
 yb+34rE5TG7wPfHsxT5pF1L4+JiWI3k=
X-Proofpoint-GUID: K93lQWOOfKHeclbG6A_vft3iXG4SFmMc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 phishscore=0 lowpriorityscore=0
 impostorscore=0 suspectscore=0 malwarescore=0 clxscore=1015 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040053

Hi Loic,

On 12/3/2026 6:53 PM, Loic Poulain wrote:
> Titan gen3 write masters report the start address of the frame they are
> writing in their address status block. Implement the operation reading
> it.
> 
> Extract the shift the write master expects on an address while here, so
> the readback can undo it.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss-vfe-gen3.c | 36 +++++++++++++++++++---
>  1 file changed, 32 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe-gen3.c b/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
> index 22579617def78457d057e5ba413ae481843a18ad..34e4af8cf471703653afdc6d5ae33150c27011fa 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
> @@ -70,6 +70,16 @@
>  #define VFE_BUS_WM_MMU_PREFETCH_CFG(n)		(BUS_REG_BASE + 0x260 + (n) * 0x100)
>  #define VFE_BUS_WM_MMU_PREFETCH_MAX_OFFSET(n)	(BUS_REG_BASE + 0x264 + (n) * 0x100)
>  
> +/*
> + * What the write master reports about the addresses it is using:
> + * 0: Start of the frame it finished last, written at buf done
> + * 1: Same for the frame header
> + * 2: How many addresses are still queued up in hardware
> + * 3: Start of the frame it is writing, written when that frame starts
> + */
> +#define VFE_BUS_WM_ADDR_STATUS(n, k)	(BUS_REG_BASE + 0x270 + (k) * 4 + (n) * 0x100)
> +#define		ADDR_STATUS_CURR_FRAME		3
> +
>  static void vfe_wm_start(struct vfe_device *vfe, u8 wm, struct vfe_line *line)
>  {
>  	struct v4l2_pix_format_mplane *pix =
> @@ -118,20 +128,37 @@ static void vfe_wm_stop(struct vfe_device *vfe, u8 wm)
>  	writel(0, vfe->base + VFE_BUS_WM_CFG(wm));
>  }
>  
> +/* How the write master wants a buffer address presented to it */
> +static u32 vfe_wm_addr(struct vfe_device *vfe, u32 addr)
> +{
> +	return IS_VFE_690(vfe) ? addr : addr >> 8;
> +}
> +
>  static void vfe_wm_update(struct vfe_device *vfe, u8 wm, u32 addr,
>  			  struct vfe_line *line)
>  {
>  	wm = RDI_WM(wm);
>  
> -	if (IS_VFE_690(vfe))
> -		writel(addr, vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
> -	else
> -		writel((addr >> 8), vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
> +	writel(vfe_wm_addr(vfe, addr), vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
>  
>  	dev_dbg(vfe->camss->dev, "wm:%d, image buf addr:0x%x\n",
>  		wm, addr);
>  }
>  
> +/* The address the write master reports for the frame it is filling */
> +static u32 vfe_wm_curr_addr(struct vfe_device *vfe, u8 wm)
> +{
> +	u32 addr;
> +
> +	wm = RDI_WM(wm);
> +
> +	addr = readl_relaxed(vfe->base +
> +			     VFE_BUS_WM_ADDR_STATUS(wm, ADDR_STATUS_CURR_FRAME));
> +
> +	/* Inverse of vfe_wm_addr(), so a programmed address reads back as is */
> +	return IS_VFE_690(vfe) ? addr : addr << 8;
> +}
> +
>  static void vfe_reg_update(struct vfe_device *vfe, enum vfe_line_id line_id)
>  {
>  	int port_id = line_id;
> @@ -189,5 +216,6 @@ const struct vfe_hw_ops vfe_ops_gen3 = {
>  	.vfe_wm_start = vfe_wm_start,
>  	.vfe_wm_stop = vfe_wm_stop,
>  	.vfe_buf_done = vfe_buf_done,
> +	.vfe_wm_curr_addr = vfe_wm_curr_addr,
>  	.vfe_wm_update = vfe_wm_update,
>  };

Looks good to me.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

> 

