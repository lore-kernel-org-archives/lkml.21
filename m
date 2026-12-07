Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673761;
	b=eZejQvy3yaVErQkAbT+A9nVChuiOMqD9xzDNAzhLIyWdlu4HxychBb6jemTUE32oU2rb
	 GiGSsJSa1Xf3hyNrkc2ocojmVOVV3sKHxsU2+Ama3u9M9blIAF/4FO/ZxB+9CflCKOF8p
	 S5TVntUAkiEag29GwZ7/gjYlz/f0z1lN2UJfukZ6veq5bOGQXhcebj0Zt0gEHrMPzsLGh
	 iJ/RPMhpHY/zvh/u1fUgFWu/kvcoWtemWvsGVo42Am1p12nnvEgaUaQTGdHkmHzEYyiNx
	 ua+rojUAX9hbKA4LE6X98YN7ct4uYrxrIFkkWucp3OBqUOYIsaRuP/7hhSTBA6spS5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673761;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zn5H917HK0dx9Kt7EaMufRzrkukrgcLkiPPahahMXpU=;
	b=E3nnzRRjs0uTqTobLhaBZWjfUdCYWtAyxuuRPRX1YYvQ1tdfZKMn+kpjjbCEPDOQZWtA
	 ZMOMxPY4VTH5DNHrFiSiB8tFWauvtCZeqiDFuYQoDAf6s+apNmQnk0FsQ+gb3GFGFrpFh
	 r4r7SdT1m8lAlNoXYgTYv6YeC5k5smu28McF7gaXl/vy4uf4u4QLnzLcJTHrhT9Nn80RU
	 QweakO2SN0yNTwdwLXz13KiPJ2zje8svFw2iFu5qZGusNGAKYtrwYkJYap3Iw23QM2ERt
	 yJpLUKUFUNdJNULLGJf0yNLlyZQ4hpQdYJi6jPqvIQT1mVTz2Rnz1628rvnDeb1ZVRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=He4CyIOb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zm2HVqok;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D9E606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D9E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=He4CyIOb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zm2HVqok
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVUe51195441
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 20:02:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zn5H917HK0dx9Kt7EaMufRzrkukrgcLkiPPahahMXpU=; b=He4CyIObkaUpjMIZ
	TlpoPfSZ57IaPkuSVB/aq3dgqgHxYVeO1WsaUOdgZQSlIT55/MMylvHxnkFwrkkj
	uQm36jOgI5QlVuh+TaWgPoYsFrFCQgecy88dXV9DVvxV6rnKr4gCgtF/RlIx57GM
	seYvmNfHGWqBXEsmeT66U/mscX3eozKhQNx33Xi2OP044rmGqjOnsKeqV2tdi75f
	JMoAo97QhlBERXgPeUggUf/+4onzM9c3fr0WuGJ9HgMdHnSNu070gWmVjSR7TE1K
	esJeMSqvFN+DQbfs6662MBUwGumTLQw6FP98Z/Mjf/nsTR3/PDypQcNKr76ijvqX
	30BGmw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt2mu0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 20:02:39 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d53d0bd3dso3420961cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:02:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796673759; x=1797278559; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zn5H917HK0dx9Kt7EaMufRzrkukrgcLkiPPahahMXpU=;
        b=Zm2HVqok0CpJ+8CDC1BI0/LJeLDJ7lPnwUp+Xk3VImTBHPJk4KS+Lm0GQydm+3HyUE
         rY9E+d69ZdkPrNniAebaNwP9SWV7IJHVJzyvQ/+fIwvso17Sk0g5mtvRHVrkumQh/AZD
         wnoDgBAGPNxKbBWSe1gqVX4EcGq0AisNY3dFVYvaXqpyHGaT+3AD5luZJ5MNHBJPz4g5
         mpLUzJSJA5Tnzv6Wxc/nMX682VNVzR6WPt+mpNu6D7rkcGAkiC7/jki1YKu3uoUqflDv
         iwB3A1Df7I+48JIMNanmpfxsd/hFSWbwhfF6UgHqALtTFvQj3x/K6203KzxFWqfwRDpl
         1Hig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673759; x=1797278559;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zn5H917HK0dx9Kt7EaMufRzrkukrgcLkiPPahahMXpU=;
        b=TfHnOuOoErcEwTv6XyrSqYBcMyWXCjopYrQvYp/Vl20CmQfcM8P8Sfeu2Kkea75Xk+
         WQqRrjLdock2PBkjhzEyaIP0lnY5Y5/UYmQmqN5j69QcoOFtGKNGhawvQjN1ZVVJEdyk
         GPPbTFu1k/XKYQzW+9vBKKgC8g50G83YfQOXfXQieG50r/PIJqRx5Z9y0J7GezWaPCpp
         BWJ9x4ZJFvRELmcDkd9ep/1OMRWM5zQQdWFc8Qi9O9//o6l2ySnj+2A2+rG/pbiA6xaD
         utIX3unTsrxPZc63Tat9GaVdxUz5dxyZA6UQoAYL00zfjZO2+ZllGgHGT/RqXk2E/cuv
         LRAA==
X-Forwarded-Encrypted: i=1; AL+hErGvPdGs0tu1eRcrRXcAagJhO8+J9G5KIbeL9I49OrNeIjkKZu9QsUcN18ueqxfHlu16gy8f87NwroHrUMA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pp9WWN9i5R07VlwDcV1MK1L6+zYSRSQtrX+VHU/nfzAma4cgd
	MhPuuo7yAuLNvL7Ie4nGAmlGS6+/yAOFSTt1rz0TTEyYcgn6SFd2xJnC6Y+BQ8PdkgmiGVOemja
	T/LQIJgTHQGw6Wf38JoKGhw7+cp2lmqmfEn+sPqzLK411t5qHdmNc8VExfPEJrIbvEAQ=
X-Gm-Gg: AZFdTZcuPjz8t48wSfqqXCcrzOuxS5T1xXLK4cmgAGJ6q+10pLAfAivULqkuYvBNqCn
	e4HEX9tIb72dDmTsMaeasb9+fi80EAZw4OtWl9CiQgxsZVp130pUZvkL8efFuBA/ZKa8voYqHGv
	Dxa00cEap7+gk9c/MsMY1BLx8FU32bQ1byV3cRfAeUTv10PoVjvHBTh96yuvyTpxzZAaDMUN0DD
	uqXGthJP7s1cWzBSo1ZJkzaKXe2vA1WTfMRcLUsnS3fou6jx+LQDWADamLIWgDmfd6R729SUtOq
	bRbIp9DrtNIzGQpRcyXxoXkTeehA/yh0ZpXMVYvvC6P4pUj4FdgPJGhPhST7fyhEyR/pR2gNf18
	NS8UH084/SoKhG/2KckLYPnG4GXOqIU+/ZQMeOqTOdhBphhxO2VZp1AOxrQ6kKQ==
X-Received: by 2002:a05:622b:86:10b0:55c:c7ab:443b with SMTP id d75a77b69052e-55e67aa162amr6328851cf.24.1796673758863;
        Mon, 07 Dec 2026 12:02:38 -0800 (PST)
X-Received: by 2002:a05:622b:86:10b0:55c:c7ab:443b with SMTP id d75a77b69052e-55e67aa162amr6328011cf.24.1796673758131;
        Mon, 07 Dec 2026 12:02:38 -0800 (PST)
Received: from [10.5.0.2] ([187.14.57.86])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e366238bcsm99364981cf.6.2026.12.07.12.02.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 12:02:37 -0800 (PST)
Message-ID: <f9140df7-0fba-4461-81da-205a79fa5aa7@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 21:02:35 +0100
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
Subject: Re: [PATCH v3 3/4] media: i2c: ov5693: Keep the Bayer order when
 flipping at full resolution
To: Marco Ziliani <rylos78@gmail.com>,
        Daniel Scally <dan.scally@ideasonboard.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Chris Simpson <chris@nilk.net>,
        Tony Garcia <tony@loafecho.com>, Simon Kruse <simon0x+git@proton.me>,
        "D. Manresa" <dmanresa@gmail.com>, linux-kernel@vger.kernel.org
References: <20261128-ov5693-fixes-v3-0-bcdd169958b6@gmail.com>
 <20261128-ov5693-fixes-v3-3-bcdd169958b6@gmail.com>
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Content-Language: en-US, nl
In-Reply-To: <20261128-ov5693-fixes-v3-3-bcdd169958b6@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2OSBTYWx0ZWRfX9IpWTaF92nhE
 3rUf/8xHPKPAME6NE4i2FmKUKTap279RLGbCH8dE8ewnY0b+VhRnW00XtfWQGjPoFoM8d9jSwYc
 +gNgVVd+lG5VtmJPKlX3d2eRjRfG214=
X-Proofpoint-GUID: kfKVYpgkxiO1fDbRD_pPe0DTqHyxbMr9
X-Proofpoint-ORIG-GUID: kfKVYpgkxiO1fDbRD_pPe0DTqHyxbMr9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2OSBTYWx0ZWRfXwVf/EaOzAMXY
 wDFL6VXB6r6xIr2sYAWmD4WbIQozQo0f+1bZSr9aE2JwgTHkcB2Qp0GayeA7/lGYuC28XZ9bTKi
 5gAPUb2nv9fxKx55C82MnBvKh4kSO0u9IqIiXzunxEREAwEnMaJnSzbeQj9K8y5E+iQVFtbpWPB
 s2HBdxnbyy+6Qqo6TOJrHY8ICtlHmpfdCTDj7CVCcJLafnIScnkWkWAeMW+fftY7zjNxvIcmAr5
 13eZM/tD6Sl+9zBeG0wbfnyH+CS6jXJQJDOKaMRBzvnIVjvaF81PciDcyM4WTtLSgzU4Y1kjxyq
 3sGt4a6lG0dmLdchJ/E3c47pxEmVy2UGgrhUrLtWarY+F3G0COORjsEGVVMkxUJY4PgEGra2OVI
 tX2Jmdo3AS2eZXF/1cGrQIHeO/OrQUx+/xQTZCplVze6fr2nEfSzOPDYusEjkJSeMr5C/eCGJnX
 Ik/2sbqzww17cIOvMcQ==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b1710df cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=rbVJfw3IrUEB4xn1y9Yb+Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=NEAV23lmAAAA:8 a=LbjcC2kGAAAA:8 a=EFwYhBoqAAAA:8 a=pGLkceISAAAA:8
 a=RGXF2VClhF3B_Xgc6V0A:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
 a=wkD_FXWuM03SqqimxJpr:22 a=DI8J5I36yaIh9anXrFBA:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070069

Hi,

On 28-Nov-26 00:11, Marco Ziliani wrote:
> In the full (unbinned) readout each of the horizontal and vertical
> flips moves the Bayer phase by one column. With exactly one flip
> enabled the CSI-2 receiver gets GBRG instead of the SBGGR10 the driver
> reports, which gives a magenta and green image; with both enabled the
> two shifts cancel out.
> 
> The crop start is only honoured in steps of two pixels, so compensate
> by shifting the output window by one column when hflip XOR vflip, and
> widen the crop by two columns, within the pixel array, so that the
> window still fits. Reprogram the window when either flip changes. The
> binned readout is left unchanged.
> 
> With this change, raw 2592x1944 frames come out BGGR at all four
> hflip/vflip settings on the Surface Pro 5 (IPU3); the same change in
> the linux-surface tree gave BGGR at all four settings on a Surface
> Pro 7 (IPU4P) and a Surface Pro 9 (IPU6). Without it, the order is only
> right with both flips off or both on.
> 
> Fixes: 89aef879cb53 ("media: i2c: Add support for ov5693 sensor")
> Link: https://github.com/linux-surface/kernel/pull/181
> Tested-by: Chris Simpson <chris@nilk.net>
> Tested-by: Tony Garcia <tony@loafecho.com>
> Signed-off-by: Marco Ziliani <rylos78@gmail.com>

I did not test this, but based on experience with other sensors
this feels like it cannot be correct.

BGGR is:

BGBG
GRGR
BGBG
GRGR

Normally read row by from top to bottom and from left to right,
giving is BGGR for a single 2x2 block:

BG
GR BG
   GR
 BGBG
 GRGR

(excuse my ascii art)

Now if we start h-flipping aka mirroring then we start reading
right to left leading to reading GBRG for each 2x2 block:

   BG
BG GR
GR 
BGBG
GRGR

Note reading right to left, shifting things by one pixel along
the x-axis fixes this, returning the pattern to BGGR

B GB G
G RG R
 BGBG
 GRGR

(still reading right to left)

But when we start y-flipping then we start reading from bottom
to top and now the first line read is a line with RED pixels
and no amount of x-shifting will turn those RED pixels BLUE.

So initially we get GRBG which has both the greens in the wrong
place (which is extra bad) but x-shifting that by one leads to
RGGB which is almost BGGR but has red and blue swapped, so it
is better then before but _not_ correct.

Likewise not doing anything when flipping along both axis
results in right to left + bottom to top reading which
when starting with our initial:

BGBG
GRGR
BG
GR BG
   GR

gives us RGGB which again has red and blue swapped
(reading bottom to top and right to left).

The proper fix is to x-shift by 1 for h-flipping and
y-shift by one for y-flipping.

x-shift is necessary to keep the greens in their place,
and y-shift is necessary so that we always start with
a blue line.

Regards,

Hans







> ---
>  drivers/media/i2c/ov5693.c | 56 +++++++++++++++++++++++++++++++++++++++-------
>  1 file changed, 48 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/media/i2c/ov5693.c b/drivers/media/i2c/ov5693.c
> index 3cab73b89..6e76e289f 100644
> --- a/drivers/media/i2c/ov5693.c
> +++ b/drivers/media/i2c/ov5693.c
> @@ -367,6 +367,49 @@ static const u8 ov5693_test_pattern_bits[] = {
>  
>  /* V4L2 Controls Functions */
>  
> +/*
> + * In the full (unbinned) readout each flip moves the Bayer phase by one
> + * column, so with exactly one of them enabled the CSI-2 receiver gets GBRG
> + * instead of the SBGGR10 the driver reports; with both enabled the two shifts
> + * cancel out. The crop start is only honoured in steps of two pixels, so
> + * compensate by shifting the output window by one column instead, and widen
> + * the crop so that the window still fits.
> + */
> +static bool ov5693_bayer_shift(struct ov5693_device *ov5693)
> +{
> +	const struct ov5693_mode *mode = &ov5693->mode;
> +	bool hflip, vflip;
> +
> +	if (mode->binning_x || mode->binning_y)
> +		return false;
> +
> +	hflip = ov5693->ctrls.hflip && ov5693->ctrls.hflip->val;
> +	vflip = ov5693->ctrls.vflip && ov5693->ctrls.vflip->val;
> +
> +	return hflip ^ vflip;
> +}
> +
> +static int ov5693_window_x_configure(struct ov5693_device *ov5693)
> +{
> +	const struct ov5693_mode *mode = &ov5693->mode;
> +	bool shift = ov5693_bayer_shift(ov5693);
> +	u32 crop_end = mode->crop.left + mode->crop.width;
> +	int ret = 0;
> +
> +	/* Widen the crop for the shifted window, within the pixel array */
> +	if (shift)
> +		crop_end = min(crop_end + 2,
> +			       max_t(u32, crop_end, OV5693_NATIVE_WIDTH - 1));
> +
> +	/* Offset X */
> +	cci_write(ov5693->regmap, OV5693_OFFSET_START_X_REG, shift, &ret);
> +
> +	/* Crop End X */
> +	cci_write(ov5693->regmap, OV5693_CROP_END_X_REG, crop_end, &ret);
> +
> +	return ret;
> +}
> +
>  static int ov5693_flip_vert_configure(struct ov5693_device *ov5693,
>  				      bool enable)
>  {
> @@ -378,7 +421,7 @@ static int ov5693_flip_vert_configure(struct ov5693_device *ov5693,
>  	if (ret)
>  		return ret;
>  
> -	return 0;
> +	return ov5693_window_x_configure(ov5693);
>  }
>  
>  static int ov5693_flip_horz_configure(struct ov5693_device *ov5693,
> @@ -392,7 +435,7 @@ static int ov5693_flip_horz_configure(struct ov5693_device *ov5693,
>  	if (ret)
>  		return ret;
>  
> -	return 0;
> +	return ov5693_window_x_configure(ov5693);
>  }
>  
>  static int ov5693_get_exposure(struct ov5693_device *ov5693, s32 *value)
> @@ -570,16 +613,13 @@ static int ov5693_mode_configure(struct ov5693_device *ov5693)
>  	cci_write(ov5693->regmap, OV5693_CROP_START_X_REG, mode->crop.left,
>  		  &ret);
>  
> -	/* Offset X */
> -	cci_write(ov5693->regmap, OV5693_OFFSET_START_X_REG, 0, &ret);
> -
>  	/* Output Size X */
>  	cci_write(ov5693->regmap, OV5693_OUTPUT_SIZE_X_REG, mode->format.width,
>  		  &ret);
>  
> -	/* Crop End X */
> -	cci_write(ov5693->regmap, OV5693_CROP_END_X_REG,
> -		  mode->crop.left + mode->crop.width, &ret);
> +	/* Offset X and Crop End X follow the flips, see ov5693_bayer_shift() */
> +	if (!ret)
> +		ret = ov5693_window_x_configure(ov5693);
>  
>  	/* Horizontal Total Size */
>  	cci_write(ov5693->regmap, OV5693_TIMING_HTS_REG, OV5693_FIXED_PPL,
> 

