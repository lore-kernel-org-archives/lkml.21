Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796065471;
	b=vsxRylQsnaq+KwBE7d7cvnbZoYRl0/qzSVguCuuwCbCav+6CnISTkpcY9KJ0/pUamwJk
	 3jJJFAmvTjAnfDzEML0BLHyAK1RMtTfe6ZWkGH4fDR+HKYytqQjXeY45uXPL0ScRsL6o9
	 D4yk9HST12iFZKISTWh8qNtFRHH9eEC5E0LSxl+StgmWSK7Ijq0k61hQ5zi9BJ1Go1Eyv
	 JTPrRVg07/bYour2jmTFPc/f4u7D3saSFYzg9J+KonUJlY4vBmvMihQEscZN87BfMInso
	 PBysPfLYsG3/lV/oO8U133DGJQ2bcvk9rAYTeTryrkKALwZsHg4tJ1WiGpVx8y2+hOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rS6AQcluJWbPWd0PxHncOe8VqvwXJ5uIm3SjwX1AC58=;
	b=DcCepnVS92KSydb+jYW2ghpvvQzJBQHcAm77rJ8Vm7nt9PhJs0N7Q1IwHEhytt8arWlj
	 lnan8MWrBJZn+M5OotCjaHHfI814AG4NwVtRdPfdA3miXloKRFxoY0vRG0ib+ODADXm7n
	 nmQpCNCP2hwGmRtFCMunDCCC8Pfx3a2nPOjqFUOM7uSshqzZVaVQqq4+3vIdrzE7YNyqj
	 WOHzFgsLgu92p3Ir3ycQZJzMXrL3Un3RbZ92lp0a88T4v2uJUo5ulOWjfNIIJId8FIhej
	 v0EVziJ9lNhD+s59uZSYilL7Tx7/kmGwQBW4bJATWHooyYd1LZ8F52O1KQlbirpmlJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xF+IJa+s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9310A606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9310A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xF+IJa+s
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso78095465e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:04:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796065470; cv=none;
        d=google.com; s=arc-20260327;
        b=pHzMYDwwCWtSO7h1HQHw8ZrMs01H4r9mf3VSmwA6Pai3Ug6eQuhg0jMj6be3wKmfv0
         4atTL5b2yvlH4lJZeBtI0mo7EfIRrXu84vVqZgHFCPjL25Wxq26N1GFAB5XchXEqIWGF
         1KdEy2EHkCth8UFxG9WhMIClaurnMJLEFWzHyKfTRz5o7fh94XV8cwp/B5C/Y4p70Hq+
         Vl33dUPFnf7vqSVn04KXeurzgi03eV493ma54Jm98t5bOqtGW8+yQxqOHyo49++px9pt
         Q/kALT5R9VJ753cGB9bNji0D7bsA5Swr6yElvafcYfvF1XuRJZ60LzgCs6j/d9sc9pV9
         rhAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rS6AQcluJWbPWd0PxHncOe8VqvwXJ5uIm3SjwX1AC58=;
        fh=gET3415W5AWqRh1zqpS55LULrRvRtPELSkaoPmGYLbs=;
        b=bwCxkHGYh5IjfayZ4HG8csga/vLIqT0BYaSbdPvUdGVkmtIq9q0WDDzMvG2L+H7nhr
         rFQVphgfwKZEAXoQ2R+JOAGBk8KX22a6vEaXGuiR6ykn2y58WBoDtjkIv5o998bCPNuC
         b/7VFvq2XOnK8j/hebl2rGUEA/qSs9fhhsYqpoQGmCbCM/u1RY4XG8UVQDJMr9pmm8cn
         Y6+JScXdqiLMg51VCe24qgspyZbjTTbzTy7/A2doJAWMpfWXZ7PIUp/I9X5FVH+EYEJv
         l/WUv6LZqYMe/bp5Psp/BS5DnXSsK0ZhjkfHcyFr6bugRVB6Qd1mS5DllWG1mlbbF3lP
         qf2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796065470; x=1796670270; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rS6AQcluJWbPWd0PxHncOe8VqvwXJ5uIm3SjwX1AC58=;
        b=xF+IJa+stzWBQQSYMkRthck1hkdB5uQ8G5XHqvLiIeKxV9NeoHFXBK7zm9buZqXsea
         h+FLCD+kHWR0/FXR9Xf9Yj0vllSTW6yaF3OX7RDJCQ7QurElLh1ui86MGTIRXRvgVAaw
         u+SytGhPEOFNa/ij72Add0tP7vIXEuJxhsmxHDQgmpQzuJHICXLsw49oK/FzQDPNp4FC
         W69qVWbZFkk1ICajaP/WoSm4n+/jgvJU1bho5OlZmIBx7HYqCPqDKcY0NsqOq1ZhQRSQ
         w5X7kivQYU2nxBSPN9FKSMFEn/+wWgRQoYUBFQkITP1RpXMGfznj8Ic1X6k48xrsgd9K
         xakw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796065470; x=1796670270;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rS6AQcluJWbPWd0PxHncOe8VqvwXJ5uIm3SjwX1AC58=;
        b=kR9MusdJWm500FT94tc2Q45Wn6fHa1INoLI1Z/H6IkYFydINoogWi6RVX6r5QnxSaf
         vIDK5cuaP3UWJNTqGN2gqSDxpgUGQMspZW2pXD3pV2JUHMdefrTVX0Hy5zF7pftwV48n
         knSGETykjkrO9y/eIGm6xaQQNg0/X252or+zeileDK5k6rDU8GlJRfoWbf6Egjan4OUA
         bZ4dF7wDyDV36IPQXJdYGTE7sA+/K6VOPHtS8gzRBUonh8OfwS1cyDBJM9/MhHmLbcQH
         R69jLwdogmSe8cFOdnNi0cZu+IvAk33N9nu+sVV/VKsTnaqueBWmQ61smzMjJeftzIzF
         3zQw==
X-Forwarded-Encrypted: i=1; AL+hErHHetYkhQntIsId8PDv/3G/Pf5VnTNn3e5wGc9Zwo0GbIMoHovQTzuavfGcOzGn7IHhOFOkxCx1Mb9RYmc=@vger.kernel.org
X-Gm-Message-State: APuU4Z88jKlooZ86dhmT3MH8auF4qzh+JGtbBzmZxmMa75d2p88y1m0W
	7SyfShbGRNJJDCf9Uv94f97flbvWc6mdpMpolKRAVMXoIjNSdgZ3LvCe8CzsZE9q4V8mCCrGETG
	5Pj13tZyjLi4TQGRkJoY98tjFVJdK+lU=
X-Gm-Gg: AZFdTZc+2Ov14qB9096F8bHhAxixGOg1fakBWVcUW/nMlp9pdCNUbRCfUIKITHD+9eE
	ny8rPAjdmK+isi9bDRM7PlXApfn9Z56/n0Mh8RhZVSK9OJv8nC0Sak0KDY4FN58vTJtaM8gONMp
	y0X20tWBHkTo/cn2peJk4aEWurKrUJRZ5r8PqAvzU2063Lzrc9GI7KKqInpnMo49De8bezDtra+
	s9IKMW/rGbSqmTYd6MrC7uZtlSHwMmyM+pep5iJFzr7oNuw5OCqFtgD251AFG39FtRLKyDtcPWf
	5CzgpBAIUCBgtU3bKJxN5frZRBrZh4AMaby93zXXXsPzZaeq5mPa1zIhR1So/LxiWw2EqKO6aUw
	SvcfjH3DsCU0zJxiPAobQznslOKrKbGE1e4SNgQox
X-Received: by 2002:a05:600c:4514:b0:4bb:6823:3d3c with SMTP id
 5b1f17b1804b1-4bb888169d0mr750256925e9.20.1796065469632; Mon, 30 Nov 2026
 11:04:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
 <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-2-2ca1440b4e5c@gmail.com>
 <aw2w-bvtadKtZfnO@ashevche-desk.local>
In-Reply-To: <aw2w-bvtadKtZfnO@ashevche-desk.local>
From: GaryWang <is0124@gmail.com>
Date: Tue, 1 Dec 2026 03:04:16 +0800
X-Gm-Features: Aa3M54p-iLSC7MI42GbKR2IaAfu6amYLHmGqRwr8Oyo_ZrL69LSIyHwtfc-a0nI
Message-ID: <CANYHO6qbocc3Os4_vXc1xEo2fjV_6yf-yX0osVD9o7F3NK+MRA@mail.gmail.com>
Subject: Re: [PATCH v5 2/5] pinctrl: alderlake: add some groups and functions
 for INTC1057
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	Thomas Richard <thomas.richard@bootlin.com>, Daniele Cleri <danielecleri@aaeon.eu>, 
	JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
	BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 1:23=E2=80=AFAM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Mon, Nov 30, 2026 at 07:25:35PM +0800, Gary Wang wrote:
> > Add ish_i2c0,ish_i2c1,i2c0,i2c1,pwm0,uart0,ish_spi pin groups & functio=
ns
>
> Does ISH have a single SPI interface?
>
ISH only a single SPI interface.
> > in adln_soc_data for device id INTC1057. The pinctrl-upboard driver set
> > the correct pin function corresponding to these data.
>
> Note, I'm going to apply the rest two patches, this needs a clarification=
.
Ok, I've checked with Intel EDS document.
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
