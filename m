Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646219;
	b=hRa5A7XDYsPyy6eIfd3lbMoMLDBH/rUy3v+j/T2cb1YPxxXhvVPnLhiRQGdKCLJykv9c
	 r6CqGt7HtIqQU26G3RcNx+7/2R5Pew7IAzLiBKgdRXm9KaJ/2b0CmxorR6tWvu9+awSz1
	 7/1TNI2ICVxE7EE0qdtfcG0LkOpyb8TC4PSJ2me5a/idFZQYDwCd3ErUE6Uns6qW7sBAy
	 nxHNFCg6ut4XFbUXa8VxJBy+xjWW8hBPeQR6XBLH/u0OcKYfIdJHl6kPbC1M1xTqpS1kD
	 SGvAlvQZt6NjgPoU4AlFJhdxXqNVdroM39qpDU0GW4frsABHqKhbmeFezoV0H3k9juw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646219;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=zAuff/xvzb0gJjdcotXQiVcT7I1vuqjQ+bYKiqkj1Zo=;
	b=yAsrgy4LlnGQGHhXiEHnpBxkjwExbGlr6NfPCPLfkYqgVzwHlWsVBpyqIOD2k4yc3Erd
	 Vu9cCFj+OvVNxKs+cWP8yZPZTctJtmt2CzWT/2WdQud7bFQJ0xXUQiGZhuF2vEc/QEFOc
	 8FNfilrmX8f9HO7tiov8yNPbSat6Qz4EktTN6IWOJZcbFzqf+uGvhP9zCeJhB0mW7+8JT
	 atH/hgg122W+qhJ+9gT6DSR21cAVh6WvqeSykg+ioaZfjB1W1gALRRDJdK8c6GqshW7LA
	 8QCFhvGw5RTfhc87/689svURi6UnkQS8pNGTvzrf9JrXbZghwvePeX2Os83sZyN86Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=IuCfl2gL;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD1F2606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD1F2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=IuCfl2gL
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 566BB4E400AD;
	Wed, 30 Dec 2026 15:56:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 22869604C9;
	Wed, 30 Dec 2026 15:56:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B413011550051;
	Wed, 30 Dec 2026 16:56:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798646216; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=zAuff/xvzb0gJjdcotXQiVcT7I1vuqjQ+bYKiqkj1Zo=;
	b=IuCfl2gLpZJkeJgKBFWZgFoHXKGVgRjZra1DLo/sCRcddbPMdK2GdYaBp7fUBbhTK/N1fx
	oJBgGp+050epkR1OahTediNna+IZg7klgo4C8i2/nWv1LMWPBQhZ214HXLFXJYxPlr/dIu
	Hqz8tu4B3lsXccjQgPmGVzlp4eI73kLbF6KEkFY0FhqqiXBcRwOY78OvjKoTAk2ckOmt+n
	aCpQQ2E6bguOxwAgvF5lXUuGlUBnDEwT9Xv9m8UucqU15Tgnq6BTbr0VNIf4qv6ob2IOqZ
	pGX5vIwJCH+3oIR1y3puC7ZEUfoqRko1klmwl3xKl2avKGw8ihcbMqImXceWxw==
Message-ID: <47c2f6ae-cac8-4cae-8ae6-4907cb12bdbd@bootlin.com>
Date: Wed, 30 Dec 2026 16:56:53 +0100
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
Subject: Re: [PATCH v3 2/3] drm/vkms: Add KUnit tests for RGB332 and BGR233
 read conversions
To: ssaha2000@gmail.com, Haneen Mohammed <hamohammed.sa@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>,
 Oarora Etimis <oaroraetimis@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261225-rgb565-test-v3-0-9415d61c3173@gmail.com>
 <20261225-rgb565-test-v3-2-9415d61c3173@gmail.com>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261225-rgb565-test-v3-2-9415d61c3173@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



Le 26/12/2026 à 00:16, Sidharth Saha via B4 Relay a écrit :
> From: Sidharth Saha <ssaha2000@gmail.com>
> 
> Test argb_u16_from_RGB332() and argb_u16_from_BGR233(), which expand
> 3/3/2-bit channels to 16 bits, using the same table-driven layout as
> the writeback test. The expected values are computed by hand and
> include channel values 4-6, where the result must be rounded up.
> 
> Make both functions visible to KUnit.
> 
> Signed-off-by: Sidharth Saha <ssaha2000@gmail.com>

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>

> ---
>   drivers/gpu/drm/vkms/tests/vkms_format_test.c | 40 +++++++++++++++++++++++++++
>   drivers/gpu/drm/vkms/vkms_formats.c           |  6 ++--
>   drivers/gpu/drm/vkms/vkms_formats.h           |  2 ++
>   3 files changed, 46 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vkms/tests/vkms_format_test.c b/drivers/gpu/drm/vkms/tests/vkms_format_test.c
> index 0cbd524711c2..4364d292b265 100644
> --- a/drivers/gpu/drm/vkms/tests/vkms_format_test.c
> +++ b/drivers/gpu/drm/vkms/tests/vkms_format_test.c
> @@ -353,9 +353,49 @@ static void vkms_format_test_argb_u16_to_packed(struct kunit *test)
>   	KUNIT_EXPECT_MEMEQ(test, out, &expected, c->width);
>   }
>   
> +struct u8_read_case {
> +	const char *name;
> +	struct pixel_argb_u16 (*read)(u8 pixel);   /* which converter to test */
> +	u8 in;
> +	u16 r, g, b;                               /* expected result */
> +};
> +
> +static const struct u8_read_case u8_read_cases[] = {
> +	{ "RGB332/zero",       argb_u16_from_RGB332, 0x00,     0,     0,     0 },
> +	{ "RGB332/max",        argb_u16_from_RGB332, 0xff, 65535, 65535, 65535 },
> +	{ "RGB332/red-only",   argb_u16_from_RGB332, 0xe0, 65535,     0,     0 },
> +	{ "RGB332/green-only", argb_u16_from_RGB332, 0x1c,     0, 65535,     0 },
> +	{ "RGB332/blue-only",  argb_u16_from_RGB332, 0x03,     0,     0, 65535 },
> +	{ "RGB332/low-steps",  argb_u16_from_RGB332, 0x29,  9362, 18724, 21845 }, /* r=1 g=2 b=1 */
> +	{ "RGB332/round-up",   argb_u16_from_RGB332, 0x96, 37449, 46811, 43690 }, /* r=4 g=5 b=2 */
> +	{ "RGB332/mixed",      argb_u16_from_RGB332, 0xcc, 56173, 28086,     0 }, /* r=6 g=3 b=0 */
> +	{ "BGR233/zero",       argb_u16_from_BGR233, 0x00,     0,     0,     0 },
> +	{ "BGR233/max",        argb_u16_from_BGR233, 0xff, 65535, 65535, 65535 },
> +	{ "BGR233/red-only",   argb_u16_from_BGR233, 0x07, 65535,     0,     0 },
> +	{ "BGR233/green-only", argb_u16_from_BGR233, 0x38,     0, 65535,     0 },
> +	{ "BGR233/blue-only",  argb_u16_from_BGR233, 0xc0,     0,     0, 65535 },
> +	{ "BGR233/low-steps",  argb_u16_from_BGR233, 0x51,  9362, 18724, 21845 }, /* r=1 g=2 b=1 */
> +	{ "BGR233/round-up",   argb_u16_from_BGR233, 0xac, 37449, 46811, 43690 }, /* r=4 g=5 b=2 */
> +	{ "BGR233/mixed",      argb_u16_from_BGR233, 0x1e, 56173, 28086,     0 }, /* r=6 g=3 b=0 */
> +};
> +
> +KUNIT_ARRAY_PARAM_DESC(u8_read, u8_read_cases, name);
> +
> +static void vkms_format_test_argb_u16_from_u8(struct kunit *test)
> +{
> +	const struct u8_read_case *c = test->param_value;
> +	struct pixel_argb_u16 out = c->read(c->in);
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
> +	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_from_u8, u8_read_gen_params),
>   	{}
>   };
>   
> diff --git a/drivers/gpu/drm/vkms/vkms_formats.c b/drivers/gpu/drm/vkms/vkms_formats.c
> index 79e99c330533..ed76d926bb88 100644
> --- a/drivers/gpu/drm/vkms/vkms_formats.c
> +++ b/drivers/gpu/drm/vkms/vkms_formats.c
> @@ -267,17 +267,19 @@ static struct pixel_argb_u16 argb_u16_from_BGR565(const __le16 *pixel)
>   				    (bgr_565 >> 11) & 0x1f, 0xffff, 5, 6, 5, 0);
>   }
>   
> -static struct pixel_argb_u16 argb_u16_from_RGB332(u8 pixel)
> +VISIBLE_IF_KUNIT struct pixel_argb_u16 argb_u16_from_RGB332(u8 pixel)
>   {
>   	return channels_to_argb_u16((pixel >> 5) & 0x7, (pixel >> 2) & 0x7,
>   				    pixel & 0x3, 0xffff, 3, 3, 2, 0);
>   }
> +EXPORT_SYMBOL_IF_KUNIT(argb_u16_from_RGB332);
>   
> -static struct pixel_argb_u16 argb_u16_from_BGR233(u8 pixel)
> +VISIBLE_IF_KUNIT struct pixel_argb_u16 argb_u16_from_BGR233(u8 pixel)
>   {
>   	return channels_to_argb_u16(pixel & 0x7, (pixel >> 3) & 0x7,
>   				    (pixel >> 6) & 0x3, 0xffff, 3, 3, 2, 0);
>   }
> +EXPORT_SYMBOL_IF_KUNIT(argb_u16_from_BGR233);
>   
>   static struct pixel_argb_u16 argb_u16_from_gray8(u8 gray)
>   {
> diff --git a/drivers/gpu/drm/vkms/vkms_formats.h b/drivers/gpu/drm/vkms/vkms_formats.h
> index dda4604c95b5..368b778592d4 100644
> --- a/drivers/gpu/drm/vkms/vkms_formats.h
> +++ b/drivers/gpu/drm/vkms/vkms_formats.h
> @@ -18,6 +18,8 @@ struct pixel_argb_u16 argb_u16_from_yuv161616(const struct conversion_matrix *ma
>   					      u16 y, u16 channel_1, u16 channel_2);
>   void argb_u16_to_RGB565(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
>   void argb_u16_to_BGR565(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
> +struct pixel_argb_u16 argb_u16_from_RGB332(u8 pixel);
> +struct pixel_argb_u16 argb_u16_from_BGR233(u8 pixel);
>   void argb_u16_to_RGB332(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
>   void argb_u16_to_BGR233(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
>   #endif
> 

