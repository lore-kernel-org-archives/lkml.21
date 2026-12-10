Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931319;
	b=1C2BKE3oJEOEJqzynADIgnHQt8l/U2meLqxyjTColtFqgUWoLfM5hrs08/fj8XDPXXls
	 GWEfRMF5D0RxGGW9ctwFnLZaJNKhLLlg/WhOnctnHZYxGI+1rDpX2yQbSd+g+zIgR/rWP
	 iB+0qRP0O9Qn+VqcKTHZ/egPgkGSGylXTDPuUIvPTuzNa6UHy9OxlhjTU1mDr/LZzaDzh
	 DN/w7FN1xObzv0NZEaWiK8z8yRRZzDeEI6z+836EGj1qd9XOp1fORIpSsQEgG7J1uCTRy
	 L1Hj0V/q/ahch3Z4Mfy49dcAOCbMAMXOGdDrLuhW8IComjAL5o4mAcDUx8HatASurfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931319;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cXgg3rf9HxNaD6dniZQ8V21gXJGh4CUAUi9ECTIM0Mo=;
	b=FEc0YWJ2XfJWnFPVrrUCiLB+Y/NpqP7Evq0mvlUZ4uVvIhkDl1Y5vRjQbmWilypDlSWS
	 uYNJHYqIk90LXhSj4N0Dhg0QNNRAYYdLY8bBCFUI2laUyTNqdSJnGbHNyNOIYSZCPiFzt
	 j7nkq08jpQNNKYbdBf2zKc3uGk5JKREUZVzBpUQZOPcUlMaxQxGqrIV6UJu0BH6a5uF+Z
	 VDhL1QVUfm/RDGOJ47pu4tXFVrw7deqnlga6z44mFzbqnmehnyPuUEGZyvlD8V3+PdjRc
	 hqmgMmUwc+J1foN7ACXql7NwIKB7KXpfyVXjFTZLFSfBLTCh55tQXMahrQaTn/CmaOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UsIZ0SbV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="TY/hlepZ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82730606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82730606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UsIZ0SbV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TY/hlepZ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAH0KAX4012926
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:35:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cXgg3rf9HxNaD6dniZQ8V21gXJGh4CUAUi9ECTIM0Mo=; b=UsIZ0SbVGGobSHEW
	xfuSdGDBqcWGwxHnt7dqKymkUNvLRa7UdgF/Llid1z6BPIEIkhJvPgCo3fZfXV+l
	Vo/yTt6yUSb4g5mPO/W1bJQcBe67nS4L3NLvRxT37z0c8OM7d/CB51KeKu6+2Zud
	pJl1BvGoNUDLjaJ8BLLMuoA8JKKhxtj2U+YCcpof5yXTgpTTnVABcEuWMwcP7Q+S
	7NyFPJfnuNJQ4QW0vMTwhDn8BOyAQNcbXXS4jl1w3u4K9hzeUBq5vFrTPK0jHQpb
	QJIGwdAATEPzocoeYoaKmEFhhmNrbdGziWrJkJTX6uvGu++V4sIoyv2+dcis9YjF
	lr3qcg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpjebfeg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:35:17 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b45655b428so157736a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796931317; x=1797536117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cXgg3rf9HxNaD6dniZQ8V21gXJGh4CUAUi9ECTIM0Mo=;
        b=TY/hlepZo0aK8EEMmDGrIY2GCxL4Bpow2qWnPQwgc8l5DPX+bu+a8vw7XA+slqOetf
         HsizxRlOaDsYn7EfqeDvzoJ0aoUhG9rhjaCXzO+Yx7sbj0jdH7WrOvSiwumAk+7FFFZd
         yllsTXegD4kCqo3UvIVT2Al2VEsAlN1cayk5mm4sO++bfEZXom3yDolBbzAiKmKhqb+y
         I0W5ByTq/FTXe1QimKezDcqWQTJF5w7gozbNDz8dKtAWYCZTenlsz9ix1Yn6uhWmTfbd
         n5rF/gHuaiCHHRTE4N/CIwgjitMrYE4t5F78fvffSOO9zoeapLjbEnDRM7I7Qdke4OF0
         gsVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931317; x=1797536117;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cXgg3rf9HxNaD6dniZQ8V21gXJGh4CUAUi9ECTIM0Mo=;
        b=peb1rbx801TwjLb8u9FiemUnGuua2dcf9BUipVlW7+MYuDdG6aHsoZZtiJYCzwfgxx
         N1AFVOx0EZ6e3I1/b2Yv50Ofz6uglH0Vt6Rc/uxnt6cS2wH03JYkKLzOq4fWpVIR7L0x
         V8cIhFuxfpESAYlptFNyx26HGtCF/pZE8t3wy9aGORwm99pfJGSsbkjR6Zw2fITx16DF
         b6EOdYBAsvwgtfswUNUDEgj3A0MxXsxpLlI+7rffFvI8nR8VkPtvLkAZW7Og+JcHCuOv
         XeHxm19eLMFDhQkqAaed9G0/txmqBmt5JpgnuLv3ANsWfMFErWiXKT2760e+8JgQ3rjm
         u57w==
X-Forwarded-Encrypted: i=1; AL+hErFRefJiRb2U3VAToC+y4p+uEWFRnOCmatN0vuNREt3VvYbI2WxhAdtn3RzpNNKzFxhaBhZXPrOpKmOXg4I=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1HqrhcG+WysDKeqTh7Oe4Vg/Bbbe0Su0Ojg7tGqTyFyd7DhG/
	F/Bn09EsgOGDK2920X8HkvWsQPoZqxUjJaX2dSX/X+PSU7Gw1+CWODhi5io1njNHLmdDEH2BvQp
	bDa94SQ04mvGlCzf8d0BnejA9GfkrADEspgJkUzxLxkQV1dzMwG+maggJreB4Aq0WJ2E=
X-Gm-Gg: AZFdTZc2qRZxCsKRvepVGENFL5Jf293E1MM4YZnVAhq62kqu8hGjxK1b3poQzW/o/RC
	eEd8wCMgMRMGRW2MMZdoOJB+PpuoeBxUVjS79O8nt1sE8OBsZ1UNps0pghMvloDSom55o5MZrxM
	B0pbU0IVs6vcQa3EtxuEje/iR27LNmFgZtVvECCis7O7EWHx52wuqme63FJ/l2OksB232fkOZGM
	GVuBFhGcC1zjqQpRDfPa5t9QIc3LHKHZJROb5B8BGmsKn0CGDzXLP0tLtkbFaiUfx4dLpfHpp/h
	Dw6mIda0s670VjXmiGOd2KkP5YFpKJ5gV1o+AD2my0xtRp8Oad3CVXh1N0P31XGZsMbsGAaMqyp
	gH7rh5mQwWJQ6VDzih65xjgp8634kru1lQMAHpXmtkycvGOivSf4K/cZK1PDLpFK1Vg7IomnDcg
	==
X-Received: by 2002:a17:90b:2f8c:b0:3b8:a704:782d with SMTP id 98e67ed59e1d1-3b8ba801ca2mr74587a91.34.1796931316970;
        Thu, 10 Dec 2026 11:35:16 -0800 (PST)
X-Received: by 2002:a17:90b:2f8c:b0:3b8:a704:782d with SMTP id 98e67ed59e1d1-3b8ba801ca2mr74562a91.34.1796931316463;
        Thu, 10 Dec 2026 11:35:16 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bbf3ad9dsm51785a91.1.2026.12.10.11.35.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:35:16 -0800 (PST)
Date: Thu, 10 Dec 2026 11:35:12 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Cc: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, reinette.chatre@intel.com,
        fenghuay@nvidia.com, arm-scmi@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, trilok.soni@oss.qualcomm.com,
        aiqun.yu@oss.qualcomm.com, yin.li@oss.qualcomm.com
Subject: Re: [RFC PATCH 4/4] arm_mpam: Add MPAM-Fb over SCMI transport
Message-ID: <20261210113512.000038bd@oss.qualcomm.com>
In-Reply-To: <20261210113420.128-5-huang.yiwei@oss.qualcomm.com>
References: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
	<20261210113420.128-5-huang.yiwei@oss.qualcomm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1afef5 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=70Y_GNq2Di-EjvuNyF0A:9 a=CjuIK1q_8ugA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: wLY_YBPe1ErmF1-G7O4S2vpqifjwDrCJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3NyBTYWx0ZWRfXwdZw1g5R3OwT
 GJ5syWB422pFvyhbsJlA114iAgcZjRLgGWLxfYndKZ+W1osR98VFdkY7H0g1nQ5drUpoc6uu1Jc
 xUL+NpwunHXFfhD39yUr9s/OeFV6lVLMfG3gEUZk5xZy1AY+JMFErol/A76x7Wwlhpvg3QRIm76
 im8o8rVGfLXdxJihC1LFmhcehxirXFCsKpwENXJLR7URpfbhYJaOraEeQ9cAg3Egf7vsjJ0BKZz
 WU0/7Sxp+8fFH2z6vB2yCVEHM+t7yrd+E10Mzx3P0oLspPixy6LhLp0pA+IEZqYMoxMauOvVO1i
 MH423Kc2UiFdfF0dwyZcTWQnIpejmRpgVeBPtnuWxjbCKzrbinL9avZFoTjncl4URCCZ6NIqnZ2
 guT2XDzuagAHeenSzJtA0JoAm09E1w0KLqR413VBIyiFkge3qSu2xI6YQ6yFq/wPJbwhknBLSdU
 6XBR0WTsx3/2F4VxgLA==
X-Proofpoint-GUID: wLY_YBPe1ErmF1-G7O4S2vpqifjwDrCJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3NyBTYWx0ZWRfXzOMB7oxNpmzn
 p+7Rj/sm2TTJwgQiwyK3KAU/S5YE7PxGvuuTT3jFwkEVZORHGEeVueXBNrpIl5zXT4t5zuuWSB5
 ANW68+riPCwa28gmwoLFm/Mo+aXSuN8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100077

On Thu, 10 Dec 2026 19:34:19 +0800
Huang Yiwei <huang.yiwei@oss.qualcomm.com> wrote:

> Add support for MPAM-Fb MSCs whose registers are accessed through an
> SCMI MPAM protocol instance.
> 
> Register an SCMI driver for the MPAM protocol and associate an MSC's
> 'arm,mpam-fb' property with the matching SCMI instance. Defer MSC probing
> until that instance is available, and create a device link to order MSC
> removal before the SCMI device is removed.
> 
> Route register accesses for SCMI-backed MSCs through the SCMI protocol,
> while retaining the existing PCC path for ACPI-described MSCs. Errors
> are handled the same way as for PCC, by disabling MPAM.
> 
> As the MPAM driver is always built-in, MPAM-Fb over SCMI is only
> available when the SCMI core is built-in too.
> 
> Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Just a few trivial things inline.

> diff --git a/drivers/resctrl/mpam_fb.c b/drivers/resctrl/mpam_fb.c
> index 54834052cbde..b7aa64826077 100644
> --- a/drivers/resctrl/mpam_fb.c
> +++ b/drivers/resctrl/mpam_fb.c


> +
> +static int mpam_fb_send_request(struct mpam_msc *msc, u16 reg, u32 *result,
> +				int mpam_fb_command)
> +{
> +	if (msc->iface == MPAM_IFACE_SCMI)

I'd do this as a switch. Maybe we will get more transports in future
and in general there is nothing special about SCMI vs PCC to have
one out of line and one inline.

> +		return mpam_fb_scmi_send_request(msc, reg, result,
> +						 mpam_fb_command);
> +
> +	return mpam_fb_pcc_send_request(msc, msc->fb_id, reg, result,
> +					mpam_fb_command);
> +}
> +
>  int mpam_fb_send_read_request(struct mpam_msc *msc, u16 reg, u32 *result)
>  {
> -	return mpam_fb_send_request(msc, msc->fb_id, reg, result,
> -				    MPAM_MSC_READ_CMD);
> +	return mpam_fb_send_request(msc, reg, result, MPAM_MSC_READ_CMD);
>  }
>  
>  int mpam_fb_send_write_request(struct mpam_msc *msc, u16 reg, u32 value)
>  {
> -	return mpam_fb_send_request(msc, msc->fb_id, reg, &value,
> -				    MPAM_MSC_WRITE_CMD);
> +	return mpam_fb_send_request(msc, reg, &value, MPAM_MSC_WRITE_CMD);
>  }
>  
>  /* We only support MPAM-Fb protocol version 1.x */
> @@ -227,8 +356,8 @@ int mpam_fb_check_protocol_version(struct mpam_msc *msc)
>  	u32 version;
>  	int ret;
>  
> -	ret = mpam_fb_send_request(msc, 0, 0, &version,
> -				   MPAM_PROTOCOL_VERSION_CMD);
> +	ret = mpam_fb_pcc_send_request(msc, 0, 0, &version,
> +				       MPAM_PROTOCOL_VERSION_CMD);

Please break out renames and potentially intrdocution of wrappers as
a precursor patch so we have less noise in here.

>  	if (ret)
>  		return ret;
>  

