Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832539;
	b=fQJNKt8G+q60TcC7HjeV7ql+hvRqRntkzsOn2nsJz3c/NanOfY2UqTaz7Q2vyi805Jtq
	 dHTfU5//sz5ltGlbDlFadSjY//KUjHnPFcORuImuOtCwrq2xwJgLoj0ssBQv2afWn8gpi
	 tT0D/QENU4zQxDJZjuPaKpzIHkOQliLK2lvDpX4uF0oQaVlgPbFh83f2FZ/I3fgV3HmwJ
	 Y1oJBoPpVup9gJloR/b5hEj3vN0t2axuMluJR2jPymSJ2qEN4rqIe06pbw6Mn30/UG4iT
	 twRfSwBKEDXO0dD6UJAG827GPW8qT1GB/5gmtbbGrTbyeAs5NoxYB3SgUke4LHrdjTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=0gp7s6UgPbCQ7CoWjzoKJyicQW253dMQPS2hK034w2U=;
	b=4hlaE9KfAuEWDo1PTZSOrYCq6NKCJZZPDmCy9otP/37hhvGgUWn97hymnLeZ1UmplOy4
	 jBdRwY1s5uTqgOGbtBXM44m7iF3SJzEOjUQ0V8XYNbwcGjmZG9V+Xa9h0j32XWKli+CjY
	 U3a7ZQbn8++fPIzM7i/t0XUww6H6oI92gpVCaFzq4vAe/f+DieMU4zIgb0iToTOsQCn9s
	 kWPHOXy8rBAuw/zxifhBuAz5nGaeK0pzRkzhq9Z4czYhgTGkWWa2gi1EDe4+rROm/3Nbb
	 RsjgVStnFZkJWa/KNsa28pDumsdwu7SkclsqyUmFEiFFQOwNRjTF66YINzWcAqcyZiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tJbQ/AZ6";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93D4606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B93D4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJbQ/AZ6
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so8746415e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:08:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796832537; x=1797437337; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0gp7s6UgPbCQ7CoWjzoKJyicQW253dMQPS2hK034w2U=;
        b=tJbQ/AZ6/qhfVtkxu0ZF3xM2wa4i4VZNVT1ckOu9oySEm+751G/G23xvPmO+Ejols2
         UF+2tYVTf91FIG7UXRasx3mNjrZWLy+cnSHJid85MsqpqsWckG37GGcH6XmrUG1CUJDZ
         rGkQoPOO57Vubar1jxk/K1dxb0hs3LPAGfTQfZG1KiKGse/v9/DHjF/sOsnebp0Ne/Fx
         H1j7DrJhtOvDF0sEr3BT3DQwjsvZ1xNq/Y1uh3dES8pelUUUuawvGASe7K1zTRflXAWQ
         fOKPiF9K6AJaa1mXvPVTxOzi3DYlhmsYKTSjVnc1W3a20su90DyQvbCOu/yYdh38lldc
         HekQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832537; x=1797437337;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0gp7s6UgPbCQ7CoWjzoKJyicQW253dMQPS2hK034w2U=;
        b=TF9+htLv87NxJ5N3YJnqQAattD94mkskDufJTgjwvgPKzs+4mf96SNhDL1S5ZHKnnj
         A4rNzx3lO3Yy8pg3E1qTwUyV3xKCEut3XQpEDe5zfbpdqmt8zrSzD3oigMyNJ9HEczFE
         kPDGcZTHeKcybvgr/I8RztfbBrfF+sfDHT3p1aozyVN7DdY2Tv9wvGvKHJZzUZD91Mvb
         rSWYRXpwgXpbOK+nZ+A9AUbbVCsboPqNAuYazLnDRUmMwPoVf0CfLoH+Sxyd/vLh2/Bk
         aYE24bm6bworJ3WYrpaMR2N7BGHetqYYhjjQdwNIBO9lfrcXClPrGPjh+E281cslOWNt
         aLjA==
X-Forwarded-Encrypted: i=1; AL+hErE9SuWmH3DSRTCQmtPFxXjr2eqqgvaOlJ36dxybVsp6HNNI8Ja7zEkiiWTfsVJI6IhPTmbOzsQ761uaATs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5/TdzIli3CjtXlXLSHwXoff4zAStbV9SNkk+AX2kLfaPruphJ
	a1dVLweacEOW826KS7rr0NvFwXCZnqV9770JU7af3vFFPGfPGJY21nw7
X-Gm-Gg: AZFdTZfbBg2C2fWmtP4UG2KhHUBVvJ9fAxpURmdChuNzro6Ye5IuLVPSSFbx7dtlF74
	3IYRfPoLixe28y1oiWodJEOqSUc+UuWYLZF0/mkwLWJVK7oBoIkHHD8UcfpSbIw14jU+FfXjwNd
	lPQywzFJhYC9yirR6QJqfdjQHOkX3MX41yQ/y3WgnWPXM41o7Z+amUT0wbtsg94NiVvYauaCGTX
	4nkWnEA3VtBB3Q53rhUOM3233zKg08QDD0DOPUcx3A1vgTHFcPnj2R3CtdyXBZeRzT1MQuvdrny
	e9/rakae7c1o6BG4zPAEaAVgjezlPH/rdD/xh3t78huv4jx3dAV/MM9ykStk8fx34x1hN8gP1zV
	YLgHsPV4JRp1yCIIH6LEoDxHNBkCMupd8uAEFD+OnfUn6RdKN2X4ZWOyAeVWgL09OPBu5AufEmn
	L1w4sZFj19z97yVbLuNRxjxrA/DG6nuvvPcmUj3Kqt3MAkPhIhLdSDkP4N7YB3nLDFMMJXy4oi8
	7Cy88JUIn1gnoykk2WqDTDfwOK7RhgGQGaxDYYC0IWwvbyANcCDRN3afWC2HolaIkmYcAKXxX3P
	9C3g9V8vt2quu99Kazf3odBapYFYrIs=
X-Received: by 2002:a05:600c:a20d:b0:4a1:811c:8078 with SMTP id 5b1f17b1804b1-4bc0ed39bcbmr41719365e9.26.1796832536948;
        Wed, 09 Dec 2026 08:08:56 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11da44e0sm46801985e9.10.2026.12.09.08.08.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:08:56 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>,
	Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Melissa Wen <melissa.srw@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	=?utf-8?B?TWHDrXJh?= Canal <mairacanal@riseup.net>,
	Harry Wentland <harry.wentland@amd.com>,
	Pekka Paalanen <pekka.paalanen@collabora.com>,
	Arthur Grillo <arthurgrillo@riseup.net>,
	Helen Koike <helen.fornazier@gmail.com>,
	Vignesh Raman <vignesh.raman@collabora.com>
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/4] drm/vkms: add a KUnit test for the precomputed LUT table
Date: Wed,  9 Dec 2026 17:08:49 +0100
Message-ID: <axl9CHPtTQtVtSJl@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209-lut-v2-3-2011a8ad0c5f@gmail.com>
References: <20261209-lut-v2-0-2011a8ad0c5f@gmail.com> <20261209-lut-v2-3-2011a8ad0c5f@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Wed, Dec 09, 2026 at 08:21:04AM +0100, Oarora Etimis wrote:
> build_lut_table() turns a per-pixel interpolation into a table lookup, so
> a wrong entry changes the composed output with no other symptom.
> 
> Compare every entry against apply_lut_to_channel_value() for the same
> channel and value, for a 4-entry uniform LUT whose channels differ and
> for the non-uniform sRGB LUT. The check stops at the first mismatch and
> prints its channel, value and both results.
> 
> The tables are built with apply_lut_to_channel_value(), so this proves the
> lookup matches the interpolation, not that the LUT arithmetic is right;
> vkms_color_srgb_inv_srgb() covers the latter.
> 
> Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
> ---
>  drivers/gpu/drm/vkms/tests/vkms_color_test.c | 54 ++++++++++++++++++++++++++++
>  1 file changed, 54 insertions(+)
> 
> diff --git a/drivers/gpu/drm/vkms/tests/vkms_color_test.c b/drivers/gpu/drm/vkms/tests/vkms_color_test.c
> index c3c61037cb71..b2151b92b278 100644
> --- a/drivers/gpu/drm/vkms/tests/vkms_color_test.c
> +++ b/drivers/gpu/drm/vkms/tests/vkms_color_test.c
> @@ -86,6 +86,21 @@ static const struct vkms_color_lut test_linear_lut = {
>  	.channel_value2index_ratio = 0xf000fll
>  };
>  
> +/* Channels differ, so a table built with the wrong channel does not match. */
> +static struct drm_color_lut test_distinct_array[] = {
> +	{ 0x0000, 0x0000, 0x0000, 0 },
> +	{ 0x1000, 0x6000, 0xb000, 0 },
> +	{ 0x2000, 0x4000, 0x9000, 0 },
> +	{ 0xffff, 0xffff, 0xffff, 0 },
> +};
> +
> +static const struct vkms_color_lut test_distinct_lut = {
> +	.y = test_distinct_array,
> +	.lut_length = ARRAY_SIZE(test_distinct_array),
> +	/* drm_fixp_div(drm_int2fixp(lut_length - 1), drm_int2fixp(0xffff)) */
> +	.channel_value2index_ratio = 0x30003ll
> +};
> +
>  static void vkms_color_test_get_uniform_lut_index(struct kunit *test)
>  {
>  	s64 lut_index;
> @@ -381,6 +396,44 @@ static void vkms_color_ctm_3x4_bt709(struct kunit *test)
>  	KUNIT_EXPECT_LT(test, out.b, 0x100);
>  }
>  
> +static void vkms_color_test_check_lut_table(struct kunit *test,
> +					    const struct vkms_color_lut *lut,
> +					    const u16 *table)
> +{
> +	int i;
> +
> +	for (i = 0; i < LUT_RESERVED * LUT_TABLE_ENTRIES; i++) {
> +		enum lut_channel channel = i / LUT_TABLE_ENTRIES;
> +		u16 value = i % LUT_TABLE_ENTRIES;
> +		u16 expected = apply_lut_to_channel_value(lut, value, channel);
> +
> +		if (table[i] != expected) {
> +			KUNIT_FAIL(test, "channel %d, value %#06x: 0x%04x != 0x%04x",
> +				   channel, value, table[i], expected);
> +			return;
> +		}
> +	}
> +}
> +
> +static void vkms_color_test_build_lut_table(struct kunit *test)
> +{
> +	const struct vkms_color_lut *luts[] = {
> +		&test_distinct_lut,
> +		&srgb_eotf,
> +	};
> +	u16 *table;
> +	int l;
> +
> +	table = kunit_kzalloc(test, LUT_RESERVED * LUT_TABLE_ENTRIES * sizeof(*table),
> +			      GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, table);
> +
> +	for (l = 0; l < ARRAY_SIZE(luts); l++) {
> +		build_lut_table(luts[l], table);
> +		vkms_color_test_check_lut_table(test, luts[l], table);
> +	}
> +}
> +
>  static struct kunit_case vkms_color_test_cases[] = {
>  	KUNIT_CASE(vkms_color_test_get_uniform_lut_index),
>  	KUNIT_CASE(vkms_color_test_lerp),
> @@ -388,6 +441,7 @@ static struct kunit_case vkms_color_test_cases[] = {
>  	KUNIT_CASE(vkms_color_srgb_inv_srgb),
>  	KUNIT_CASE(vkms_color_ctm_3x4_50_desat),
>  	KUNIT_CASE(vkms_color_ctm_3x4_bt709),
> +	KUNIT_CASE(vkms_color_test_build_lut_table),
>  	{}
>  };
>  
> 
> -- 
> 2.56.1
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
