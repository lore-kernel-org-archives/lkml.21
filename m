Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646305;
	b=EUhJTkJkQuzTX57EVbMDtHV8BaYCaYOXHaBWfwn+YZweyBkOTLMsrHf8e2bmEfUTlFLG
	 kNHtcutUgMGaWeeUj6pAk1x0AXvwzcjYWYiIvUSRkJPPqykod0qTdPaedqe+qHU8xF09v
	 HeYilJrhawqBe5nSHnES9wPFcFYn8eSyDlvUYFisA21iDD1ijzhsLhco7Ae8Krys0jdRz
	 iglWCE3CZ26zrhyydoTmGbzC/sNufnPR/EUJwtFanB3fibY9rSR0MFuP3gshtFlmnfbkO
	 KZd45kTesB01DQrVQwCMMVDspJUgUQvqUA3SCZvRxwChd0oSshavUvhmw/ziU8JW18A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646305;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=GakbGwLiadZjf0v+zc33zLWL+43Ffg2AOnp/QmJ+cTo=;
	b=NuK8l2QHtigo9Y4+tlreRuVOvp15ex2+A2yBF6HeStJIvcQf+LmdmYsyee2OzEn2qhfv
	 Xkf6myJKYHJkz5NlBMOvdtCoPSd/+vdjONTj3dJcXjStWAKKxqc9OOui9RCssd3eVQaI7
	 hXLCS+FrDBkePN7a4R2jDt/rIoWMUOw+8sSOdOlSALHwMm5wQt54nVALu+4F6rJH3TXa3
	 90i/xQBJSPzdGo7OHucU5vx0YrFI0nWXpBJbpgN6bW++j5dyxieLZiCxehZ5SedQwdWwC
	 UuQD9yn1yzQWQFRMpS4jkDGhPTbP/YiiTruhXydOx2wWObWzePQw0x6cDvv8LtSlVDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pG0IKy+X;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9864606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9864606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pG0IKy+X
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 3FB9D1A00AF;
	Wed, 30 Dec 2026 15:58:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 14C2C604C9;
	Wed, 30 Dec 2026 15:58:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 92D481155006D;
	Wed, 30 Dec 2026 16:58:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798646298; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=GakbGwLiadZjf0v+zc33zLWL+43Ffg2AOnp/QmJ+cTo=;
	b=pG0IKy+X2ixzsBBCBjq6jUkCKqOwHhMXOTnixZkTOuhsTPySZMBWMI6sJGZJUk0W8kg6Cw
	P20sNFO+7swFQRY73RujD76DViNrfTKcb0K0t7sdEnfV/Mwlqb3MFiyalOaeRKl3f0IwEZ
	MCRSoXmwnuTF1j3ZvsZo1mWFxEl0Ca1EGJvcGCbVY+Tek2209FioVmonY7GhQa9BNF3BLS
	hZjE1iWvpZQ8LTq2wGTQtRMKPF0gxrApuXQl76oir0beRAZ7ShjcVkWffqa/jMn0VNlcq2
	7vF78wPhGw75osYV1kaHxo/0caS/W8JBKgmbwCJG3nqbP+6pdfydHtM+vsR0VA==
Message-ID: <c2ba4f0f-4253-4500-ac97-bcbe19a79136@bootlin.com>
Date: Wed, 30 Dec 2026 16:58:14 +0100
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
Subject: Re: [PATCH v3 3/3] drm/vkms: Add KUnit tests for RGB565 and BGR565
 read conversions
To: ssaha2000@gmail.com, Haneen Mohammed <hamohammed.sa@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>,
 Oarora Etimis <oaroraetimis@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261225-rgb565-test-v3-0-9415d61c3173@gmail.com>
 <20261225-rgb565-test-v3-3-9415d61c3173@gmail.com>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261225-rgb565-test-v3-3-9415d61c3173@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



Le 26/12/2026 à 00:16, Sidharth Saha via B4 Relay a écrit :
> From: Sidharth Saha <ssaha2000@gmail.com>
> 
> argb_u16_from_RGB565() and argb_u16_from_BGR565() now use the
> channels_to_argb_u16() helper added in commit 3d50b0358bb1 ("drm/vkms:
> add a helper for channel to argb_u16 conversion"). Test them against
> hand-computed values, using the same table-driven layout.
> 
> Make both functions visible to KUnit.
> 
> Signed-off-by: Sidharth Saha <ssaha2000@gmail.com>

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>

> ---
>   drivers/gpu/drm/vkms/tests/vkms_format_test.c | 41 +++++++++++++++++++++++++++
>   drivers/gpu/drm/vkms/vkms_formats.c           |  6 ++--
>   drivers/gpu/drm/vkms/vkms_formats.h           |  2 ++
>   3 files changed, 47 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vkms/tests/vkms_format_test.c b/drivers/gpu/drm/vkms/tests/vkms_format_test.c
> index 4364d292b265..e5a4c1d8f4ef 100644
> --- a/drivers/gpu/drm/vkms/tests/vkms_format_test.c
> +++ b/drivers/gpu/drm/vkms/tests/vkms_format_test.c
> @@ -392,10 +392,51 @@ static void vkms_format_test_argb_u16_from_u8(struct kunit *test)
>   	KUNIT_EXPECT_EQ(test, out.a, 0xffff);
>   }
>   
> +struct u16_565_read_case {
> +	const char *name;
> +	struct pixel_argb_u16 (*read)(const __le16 *pixel);
> +	u16 in;
> +	u16 r, g, b;
> +};
> +
> +static const struct u16_565_read_case u16_565_read_cases[] = {
> +	{ "RGB565/zero",       argb_u16_from_RGB565, 0x0000,     0,     0,     0 },
> +	{ "RGB565/max",        argb_u16_from_RGB565, 0xffff, 65535, 65535, 65535 },
> +	{ "RGB565/red-only",   argb_u16_from_RGB565, 0xf800, 65535,     0,     0 },
> +	{ "RGB565/green-only", argb_u16_from_RGB565, 0x07e0,     0, 65535,     0 },
> +	{ "RGB565/blue-only",  argb_u16_from_RGB565, 0x001f,     0,     0, 65535 },
> +	{ "RGB565/low",        argb_u16_from_RGB565, 0x0821,  2114,  1040,  2114 }, /* 1,1,1 */
> +	{ "RGB565/mid",        argb_u16_from_RGB565, 0x8410, 33825, 33288, 33825 }, /* 16,32,16 */
> +	{ "RGB565/distinct",   argb_u16_from_RGB565, 0xfc00, 65535, 33288,     0 }, /* 31,32,0 */
> +	{ "BGR565/zero",       argb_u16_from_BGR565, 0x0000,     0,     0,     0 },
> +	{ "BGR565/max",        argb_u16_from_BGR565, 0xffff, 65535, 65535, 65535 },
> +	{ "BGR565/red-only",   argb_u16_from_BGR565, 0x001f, 65535,     0,     0 },
> +	{ "BGR565/green-only", argb_u16_from_BGR565, 0x07e0,     0, 65535,     0 },
> +	{ "BGR565/blue-only",  argb_u16_from_BGR565, 0xf800,     0,     0, 65535 },
> +	{ "BGR565/low",        argb_u16_from_BGR565, 0x0821,  2114,  1040,  2114 }, /* 1,1,1 */
> +	{ "BGR565/mid",        argb_u16_from_BGR565, 0x8410, 33825, 33288, 33825 }, /* 16,32,16 */
> +	{ "BGR565/distinct",   argb_u16_from_BGR565, 0x041f, 65535, 33288,     0 }, /* 31,32,0 */
> +};
> +
> +KUNIT_ARRAY_PARAM_DESC(u16_565_read, u16_565_read_cases, name);
> +
> +static void vkms_format_test_argb_u16_from_le16(struct kunit *test)
> +{
> +	const struct u16_565_read_case *c = test->param_value;
> +	__le16 px = cpu_to_le16(c->in);
> +	struct pixel_argb_u16 out = c->read(&px);
> +
> +	KUNIT_EXPECT_EQ(test, out.r, c->r);
> +	KUNIT_EXPECT_EQ(test, out.g, c->g);
> +	KUNIT_EXPECT_EQ(test, out.b, c->b);
> +	KUNIT_EXPECT_EQ(test, out.a, 0xffff);
> +}
> +
>   static struct kunit_case vkms_format_test_cases[] = {
>   	KUNIT_CASE_PARAM(vkms_format_test_yuv_u16_to_argb_u16, yuv_u16_to_argb_u16_gen_params),
>   	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_to_packed, packed_write_gen_params),
>   	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_from_u8, u8_read_gen_params),
> +	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_from_le16, u16_565_read_gen_params),
>   	{}
>   };
>   
> diff --git a/drivers/gpu/drm/vkms/vkms_formats.c b/drivers/gpu/drm/vkms/vkms_formats.c
> index ed76d926bb88..6adff4b87b26 100644
> --- a/drivers/gpu/drm/vkms/vkms_formats.c
> +++ b/drivers/gpu/drm/vkms/vkms_formats.c
> @@ -251,21 +251,23 @@ static struct pixel_argb_u16 channels_to_argb_u16(u16 in_r, u16 in_g, u16 in_b,
>   	return out_pixel;
>   }
>   
> -static struct pixel_argb_u16 argb_u16_from_RGB565(const __le16 *pixel)
> +VISIBLE_IF_KUNIT struct pixel_argb_u16 argb_u16_from_RGB565(const __le16 *pixel)
>   {
>   	u16 rgb_565 = le16_to_cpu(*pixel);
>   
>   	return channels_to_argb_u16((rgb_565 >> 11) & 0x1f, (rgb_565 >> 5) & 0x3f,
>   				    rgb_565 & 0x1f, 0xffff, 5, 6, 5, 0);
>   }
> +EXPORT_SYMBOL_IF_KUNIT(argb_u16_from_RGB565);
>   
> -static struct pixel_argb_u16 argb_u16_from_BGR565(const __le16 *pixel)
> +VISIBLE_IF_KUNIT struct pixel_argb_u16 argb_u16_from_BGR565(const __le16 *pixel)
>   {
>   	u16 bgr_565 = le16_to_cpu(*pixel);
>   
>   	return channels_to_argb_u16(bgr_565 & 0x1f, (bgr_565 >> 5) & 0x3f,
>   				    (bgr_565 >> 11) & 0x1f, 0xffff, 5, 6, 5, 0);
>   }
> +EXPORT_SYMBOL_IF_KUNIT(argb_u16_from_BGR565);
>   
>   VISIBLE_IF_KUNIT struct pixel_argb_u16 argb_u16_from_RGB332(u8 pixel)
>   {
> diff --git a/drivers/gpu/drm/vkms/vkms_formats.h b/drivers/gpu/drm/vkms/vkms_formats.h
> index 368b778592d4..32d6f8f12bf5 100644
> --- a/drivers/gpu/drm/vkms/vkms_formats.h
> +++ b/drivers/gpu/drm/vkms/vkms_formats.h
> @@ -22,6 +22,8 @@ struct pixel_argb_u16 argb_u16_from_RGB332(u8 pixel);
>   struct pixel_argb_u16 argb_u16_from_BGR233(u8 pixel);
>   void argb_u16_to_RGB332(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
>   void argb_u16_to_BGR233(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
> +struct pixel_argb_u16 argb_u16_from_RGB565(const __le16 *pixel);
> +struct pixel_argb_u16 argb_u16_from_BGR565(const __le16 *pixel);
>   #endif
>   
>   #endif /* _VKMS_FORMATS_H_ */
> 

