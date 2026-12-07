Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672106;
	b=m2JnseavM/BuT50tLWstRIfRuRFKnHx/HhESZgZMCs3XdoXFFoBcxl+65OX1f9jeAXaG
	 CIWuQZRT4hnWds5cdHiQMiBGILYgBQlJTPRLJ3HW1R+Aq9kJeVSBrIXaJftflrGEymxRA
	 suyfM7mdzKcntgcdCyvBCkuO0uHW/CxPzGxKqrG7TWAZv3FvVK9IKfc+eYjxiRaP20Ya0
	 YpKfIUrsdEbN3+CUkH3Apv2h4rpJ4SqCtkYLWtEsaUuzrCMv6CsnlB6UWHDgrmroBFVaf
	 Ldl8RgLqq+ejosEGjtD3jD9S1OeKD2x8dLBXO9vI0Q0rKd/yvTiC5bxl7TqPqwNV+lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672106;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Xns71tMCp0FvxrmxLPzy89o2YdbqVjW77f2suJUH44E=;
	b=JhlCjHu9fomKQZgqGsN8QGiVEjC65SRoN7x1RDOubjTYQmhGM24Q88TDnNomQKQomSAd
	 uIjVXPiRK5hEwOHawg6dy3K0+jgxQxIwidaiR9MxRu7keDqH8jYnAL/PRkVXwuMOv0Uvc
	 Wuex9f2y7PNh/bdEUlBhpaMVpdHovUKJ5IKQ5m33v6u0Wlj/2tEzTT3EaQal3a8iJww3X
	 nDqJNloWekZFfIskiFedmczLDbL7slP7u7QGu6xlSxV8ZF+fEaYEx8ud9dK0KKf7t/1Nd
	 zaxe1xiOJ/sSxNuvVhsXEZryNyirV6JAUq9vJ4QPfUERFDtCIW2HSLrP1KhojsWTA0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gEUWy5Cc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KlBqdVEy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 850CE606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 850CE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gEUWy5Cc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KlBqdVEy
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVcLS2741759
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 19:35:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xns71tMCp0FvxrmxLPzy89o2YdbqVjW77f2suJUH44E=; b=gEUWy5Cca3arSJlA
	mAsEOIRK3OOQ2m9SDhcxhpxcIxG5COZn/lVLreDdmM6zjLXqlTzO0yIoC1YrJVm1
	EvTWU2iS1tZEZQZ8yX6yHEcSQzCqcvPKMBvulMK2Ji4r5QzFvddacJcDIrtNdJS6
	6NU5/MJ53+cBx1Vgc34qdvvcqZcS4kB9eFtH1hcOE6xXB2wVpgT7bhItMJySbcQj
	uhta/Ex126mRTkzFICEBUAhrXsEW9gK+iVDQJKCjNjMl9D34+yTEiHMVlhfT0L37
	Ns9uwk5jo8P7aoY7UvU/B5SsvuScxwAWRN76ibahvYyqvnt82o83PiGBN6OIDOE3
	o5YYCQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsjep2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 19:35:04 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495dd0f07eso760893085a.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796672104; x=1797276904; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xns71tMCp0FvxrmxLPzy89o2YdbqVjW77f2suJUH44E=;
        b=KlBqdVEyh0q9S/69pxU15tNfwjfzLDxc9oW2FyW9N/7CdAtO/RwQbNqUAzBU3Ka6ah
         r4fTchwLNOWpveFErjaC/r+GwDV50yY7Nh6smBJWwhoQqTQgplcp9KDfvcA4jVZzWsHY
         ObFU0u4wWEsM87k4Pjfe5BsEHwiJqDrjYADN2O6SWatXuy/zfR4dtiJsePRgtE5U1lAh
         ps3HGVjymQqaIBDWa8q9i3bn4XF93Pv7itNxH3mQDVt6jTZiZDooWCfIunsVps/QQOcx
         fECQSCGxGHOCnXC/vBxPLWd9a4d6AWgm4WncbCmkBHowMqbpCbS/Z25zPZNJKge4bFv9
         NMcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672104; x=1797276904;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xns71tMCp0FvxrmxLPzy89o2YdbqVjW77f2suJUH44E=;
        b=TxH8kI5e3HB4HrlC0pe/9GU6OTWGPptIzzgzcL3PzSxnrGqFsz30vlc2VtmbwenICf
         3nN74JNSHJO8D9y99+2aE1/jyFla0/H9zlmbHsJUsjflmPDXwdZFRPDXK9DCjCJf4aOb
         KyQre+RTXzIwQMPom57Uhru71+YU8Ny2DeVTKwPpLByyygXVM5+3ZK7VmWgqrnUEZFW9
         RrVSBuoDDbCZvGbtYvepmIAidf+HtUPgb8D/dU3AK+SxpaAx0XtLuOp+L9aBgkAVJvJt
         EGDlJc2qpToPdUneOReCbGpPXsCKe9EQrmJjscuLXb+nJK4l3NUt+sqx2NQ4b9UPOYSU
         huFw==
X-Forwarded-Encrypted: i=1; AL+hErHqxnBerWC0KLs9oZnV/M5IQBNEtft0GtStfY8CimHHRty1cIvxfLvGcvOD5H0yR39WLXgi78mRKgemoJA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Qb1X0tETUEToAqhWTpXKm230PSOrOSBZt1bn/lE8vdS35pvRS
	EchMJm+10+Dzg3CpjkUESRnqFNucm6NxmzjgPbZ6Vx6peOdkR4a5/+S4P+kS+AvZXjsunybXVyz
	DZaOI2WDvinMqnGInUnstp9fcmHKgg+jrPFE5VRIRzMfDNYK9YNjgnYENJWUVwbvxEWc=
X-Gm-Gg: AZFdTZffdl88MYfau+e9SZ6vTvRXZ3rmgmAVpZyaMNH8FA9UMn8KH+wBeyHTYhWuauQ
	9M8diBnPNexK/5nqLh4XGMJYIbutXr7z69td8aDpp/g8s/TSNJgsEer5tP5oUMQ1b6AqQh1c0x8
	z4yjr+R3exhQ4+TX9AibGCQ6w9kMD5N5wsDtJ4oB5l9Rtxty0egPvCCvoGpYwFpj+FFMdepxiAc
	MydLnjmBNThSKuyRpcObmc+TdAOBO4YrE/oq5G9CPMNAxZyydZ8vwKDPFL30s3DvDiU20F4CFpa
	fyn6XDOC4iIDGhl84vyOWwi9SIm/FdjL5HNXIfYWjKfRWsNGehxUhPPQkpIajlZF+ce1Vz8/HGr
	IncJ6+RaVmyxvalNJtM4QpQnjVoDDMgyjpk56aotPEgPEAv5KCAgGZT3qQYqnAw==
X-Received: by 2002:ac8:6f19:0:b0:535:a5f8:a5c1 with SMTP id d75a77b69052e-55e38da65c7mr157433501cf.65.1796672103503;
        Mon, 07 Dec 2026 11:35:03 -0800 (PST)
X-Received: by 2002:ac8:6f19:0:b0:535:a5f8:a5c1 with SMTP id d75a77b69052e-55e38da65c7mr157432941cf.65.1796672102772;
        Mon, 07 Dec 2026 11:35:02 -0800 (PST)
Received: from [10.5.0.2] ([187.14.57.86])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a491bsm96651806d6.35.2026.12.07.11.35.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:35:02 -0800 (PST)
Message-ID: <d0ce55ae-88c9-4ab5-b250-b41649477b20@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 20:34:58 +0100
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
Subject: Re: [PATCH v3 1/4] media: i2c: ov5693: Keep driver-managed registers
 out of the global list
To: Marco Ziliani <rylos78@gmail.com>,
        Daniel Scally <dan.scally@ideasonboard.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Chris Simpson <chris@nilk.net>,
        Tony Garcia <tony@loafecho.com>, Simon Kruse <simon0x+git@proton.me>,
        "D. Manresa" <dmanresa@gmail.com>, linux-kernel@vger.kernel.org
References: <20261128-ov5693-fixes-v3-0-bcdd169958b6@gmail.com>
 <20261128-ov5693-fixes-v3-1-bcdd169958b6@gmail.com>
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Content-Language: en-US, nl
In-Reply-To: <20261128-ov5693-fixes-v3-1-bcdd169958b6@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NyBTYWx0ZWRfX5IkFgX+9KXKe
 I3AVGmX05DR6Jho/fOcmpA4AxcdqEheVlPn2pCH8UBQ1Xd9pcBrtGIR0PRahmS2bJxtkyfk3Rck
 XlW+1fbLttXx1U32+EsPWPW31nZoRqI=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b170a68 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=rbVJfw3IrUEB4xn1y9Yb+Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=QyXUC8HyAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=-PGbszhNYAaSyla9cHYA:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: ChCIRk3LOEKyaxSe7nJLb1j7nNAwSDA-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NyBTYWx0ZWRfXyQfDJ/LDS7xk
 FgQUZGRFLGc2akUpdmgV9UxvBYBiefnRnco3MbRmTId89PSNduUkMcf/p5jkyFuSM2oGe/AuDPf
 1vB23C8RFmN26vA9ZfLjMS2IV8RbslpxmW7d9MvA6QjV2rLdJW9ZGRtiNXfuUn/TQRMy+IGfrJf
 aGL+PvWSMnWVw3Xrnti5xOXSY4m98I/jqgUUsm/2mT7Uv4BYuEm/nfa1hqrArwMrcik/w//Eooo
 KDRinP+BSF1LMb56WeHRi8Bf75j+J/swo8S8PV0/X8Rp8N8YnV2WYOgWsJSrKT0JTPqPwMO4sFQ
 xP51SO4Ix0BQiuY8kTd+U6puh0naoJp4NGdP7KgttqAIAvMjxhrgQ+grwQ+vcb/WrE0MdFuatxQ
 0p5TKqx/F9DGOAq4vYe5UhFvn6wyTGV756iQDv1iZw4Z6xhvRL11Id1tlOyQoemcC1g5YH/kaBN
 nd/Ek18HlTOzV/X8o9A==
X-Proofpoint-GUID: ChCIRk3LOEKyaxSe7nJLb1j7nNAwSDA-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070067

Hi,

On 28-Nov-26 00:11, Marco Ziliani wrote:
> ov5693_global_regs writes three registers that the driver also programs:
> 0x350b, the low byte of the analogue gain set by the gain control, and
> FORMAT1/FORMAT2 (0x3820/0x3821), whose binning and flip bits follow the
> format and the flip controls. The values from the list are overwritten
> anyway, so the overlap only hides which code owns those registers.
> 
> Drop the three entries. Program the FORMAT registers in full from
> ov5693_mode_configure() instead, except for the flip bits, which stay
> with the flip controls. That keeps the values the list used to write:
> 0x00 for FORMAT1, and bits 4:3 of FORMAT2, which the vendor sequence
> sets and whose purpose isn't documented.
> 
> Suggested-by: Sakari Ailus <sakari.ailus@linux.intel.com>
> Signed-off-by: Marco Ziliani <rylos78@gmail.com>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans




> ---
>  drivers/media/i2c/ov5693.c | 27 ++++++++++++++++-----------
>  1 file changed, 16 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/media/i2c/ov5693.c b/drivers/media/i2c/ov5693.c
> index 56599f9ca..d221f7951 100644
> --- a/drivers/media/i2c/ov5693.c
> +++ b/drivers/media/i2c/ov5693.c
> @@ -94,11 +94,17 @@
>  #define OV5693_FORMAT1_FLIP_VERT_ISP_EN		BIT(6)
>  #define OV5693_FORMAT1_FLIP_VERT_SENSOR_EN	BIT(1)
>  #define OV5693_FORMAT1_VBIN_EN			BIT(0)
> +#define OV5693_FORMAT1_FLIP_VERT_MASK		(OV5693_FORMAT1_FLIP_VERT_ISP_EN | \
> +						 OV5693_FORMAT1_FLIP_VERT_SENSOR_EN)
>  #define OV5693_FORMAT2_REG			CCI_REG8(0x3821)
>  #define OV5693_FORMAT2_HDR_EN			BIT(7)
>  #define OV5693_FORMAT2_FLIP_HORZ_ISP_EN		BIT(2)
>  #define OV5693_FORMAT2_FLIP_HORZ_SENSOR_EN	BIT(1)
>  #define OV5693_FORMAT2_HBIN_EN			BIT(0)
> +#define OV5693_FORMAT2_FLIP_HORZ_MASK		(OV5693_FORMAT2_FLIP_HORZ_ISP_EN | \
> +						 OV5693_FORMAT2_FLIP_HORZ_SENSOR_EN)
> +/* Set by the vendor initialisation sequence, purpose undocumented */
> +#define OV5693_FORMAT2_VENDOR_BITS		GENMASK(4, 3)
>  
>  #define OV5693_ISP_CTRL2_REG			CCI_REG8(0x5002)
>  #define OV5693_ISP_SCALE_ENABLE			BIT(7)
> @@ -203,7 +209,6 @@ static const struct cci_reg_sequence ov5693_global_regs[] = {
>  	{CCI_REG8(0x3106), 0x00},
>  	{CCI_REG8(0x3406), 0x01},
>  	{CCI_REG8(0x3503), 0x07},
> -	{CCI_REG8(0x350b), 0x40},
>  	{CCI_REG8(0x3601), 0x0a},
>  	{CCI_REG8(0x3602), 0x38},
>  	{CCI_REG8(0x3612), 0x80},
> @@ -322,8 +327,6 @@ static const struct cci_reg_sequence ov5693_global_regs[] = {
>  	{CCI_REG8(0x5848), 0x01},
>  	{CCI_REG8(0x5849), 0x0c},
>  	{CCI_REG8(0x5e10), 0x0c},
> -	{CCI_REG8(0x3820), 0x00},
> -	{CCI_REG8(0x3821), 0x1e},
>  	{CCI_REG8(0x5041), 0x14}
>  };
>  
> @@ -364,8 +367,7 @@ static const u8 ov5693_test_pattern_bits[] = {
>  static int ov5693_flip_vert_configure(struct ov5693_device *ov5693,
>  				      bool enable)
>  {
> -	u8 bits = OV5693_FORMAT1_FLIP_VERT_ISP_EN |
> -		  OV5693_FORMAT1_FLIP_VERT_SENSOR_EN;
> +	u8 bits = OV5693_FORMAT1_FLIP_VERT_MASK;
>  	int ret;
>  
>  	ret = cci_update_bits(ov5693->regmap, OV5693_FORMAT1_REG, bits,
> @@ -379,8 +381,7 @@ static int ov5693_flip_vert_configure(struct ov5693_device *ov5693,
>  static int ov5693_flip_horz_configure(struct ov5693_device *ov5693,
>  				      bool enable)
>  {
> -	u8 bits = OV5693_FORMAT2_FLIP_HORZ_ISP_EN |
> -		  OV5693_FORMAT2_FLIP_HORZ_SENSOR_EN;
> +	u8 bits = OV5693_FORMAT2_FLIP_HORZ_MASK;
>  	int ret;
>  
>  	ret = cci_update_bits(ov5693->regmap, OV5693_FORMAT2_REG, bits,
> @@ -603,14 +604,18 @@ static int ov5693_mode_configure(struct ov5693_device *ov5693)
>  	cci_write(ov5693->regmap, OV5693_SUB_INC_Y_REG,
>  		  ((mode->inc_y_odd << 4) & 0xf0) | 0x01, &ret);
>  
> -	/* Binning */
> +	/*
> +	 * Binning. Program all the bits of the FORMAT registers except the
> +	 * flips, which follow the flip controls.
> +	 */
>  	cci_update_bits(ov5693->regmap, OV5693_FORMAT1_REG,
> -			OV5693_FORMAT1_VBIN_EN,
> +			GENMASK(7, 0) & ~OV5693_FORMAT1_FLIP_VERT_MASK,
>  			mode->binning_y ? OV5693_FORMAT1_VBIN_EN : 0, &ret);
>  
>  	cci_update_bits(ov5693->regmap, OV5693_FORMAT2_REG,
> -			OV5693_FORMAT2_HBIN_EN,
> -			mode->binning_x ? OV5693_FORMAT2_HBIN_EN : 0, &ret);
> +			GENMASK(7, 0) & ~OV5693_FORMAT2_FLIP_HORZ_MASK,
> +			OV5693_FORMAT2_VENDOR_BITS |
> +			(mode->binning_x ? OV5693_FORMAT2_HBIN_EN : 0), &ret);
>  
>  	return ret;
>  }
> 

