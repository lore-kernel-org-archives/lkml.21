Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907138;
	b=rQELwQ+E1txItiVLfaMNh97ZrtdFobsXaGY8jpIdx148iqj0MEIez0NBu8nigX4buNeS
	 k4j3+mF/uHupTKjPDfyzja1Ff94ZBikiNBLYTIkYsvBiRCiQ0LEHOjZOkF7uAT1vFXKkI
	 WkMYdQ4LS6BdKavGjxtr6S4eWc7zV8ccqL6EN8nx3cCaTWc/qU+2NTrRvhPgKe3BMDEIg
	 Pwm8KukfJ9OdS6SWeYJT3+ZkMvjYM55gmBejaQr0+vj9ItnHv3eM7d7cQpzYHa9yo7RVz
	 DIv6A5X8zDhAy6pDK03HRf1j6CruGtuPoKoDTR1qmL4ld4lS889D+tE/U6ffFHFTmqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tY6DiFw+rotEEEqp+zSfG/p39W98TexoQ/3w63QHSsw=;
	b=Lc/vd0tPCDFSSkDPeR3AmKpyRl0WPSk+EKKd/eg+OozrSmGkcdMt8QF+ftVaCOXtgGzT
	 KyI/P8L064XcRK+Un9AhM+Ak/J22TyMUFeETsIKpgyJ5JuQgA0TTCNLzzKwY7Ch0fxOd5
	 V6AJP1sNqjyP1MWFM5+7XYEoaYbug7UzuZ2jezqjqV1fikrEASTp/Byy/XDwuigLImjti
	 V2RLHaDYyPv4HBhrOWDoJ8UgH/YmU65n5y+CnWbAbGuLIX3q94cHRwj0ndMgjn2nnZjLl
	 Jc7H5cXPwZz4P2idaVAsCP1orW98Z1wY4jHvM7TRJxjR52uxVbFME8VgDj3FC8wvacw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lO6q9/xo";
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA8A606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BA8A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lO6q9/xo
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-560203069c7so3179531cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907137; x=1798511937; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tY6DiFw+rotEEEqp+zSfG/p39W98TexoQ/3w63QHSsw=;
        b=lO6q9/xo0Vqrw/xaUDHOZ9cMtZdYkUNWY5o4GR+1QkIIcxMeRfTve1RNX/lQnlFzd9
         wHF7qfdiVPAWlwWzsr3OVG4dZbcGp8qo46PcRSFCK0CAP2MjFy0R5UUGkF8IJXjS7CVe
         M83Z53UydJ2mkhpz2s6clQbj0sBeF3h81TdjebZySqzehygbQt7kyppKcX8xF5gyD+bR
         gIeHgKKyzHUE189ypXTaQhRQCnL7HBbbexH/QybEhd1SgkJ5wMskjVuSfmKHZzT4vBpf
         OZlThctgUfJWtDI9nyqeOhzri2r2qfZQiJQF8GD9KdgWLexokIiHphzg8va0TiOJB0I8
         bzfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907137; x=1798511937;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tY6DiFw+rotEEEqp+zSfG/p39W98TexoQ/3w63QHSsw=;
        b=cAh5iytbVcjk2uJgE4xat/Ub3SbjHyXSfKpe+52ygKIwMZl1hcfnUBSVZxE57SfjQx
         XKKj9BV7dsJquLjaS+gj97cwVApID4mdbJ2N2m1rAlvnOWix6Fpdst23+fz2Bzc3PZk+
         X5WU9F1MwYbN6fEl3ytW71WJOHb1HHwoHqs4s7ZhPm9X74sxiaW/rJYmmPojzEs8CIbU
         E1x4/3FePO4UmAnfpTtjrkoyKekSlC9l6ife39UGWupsbVvb4I2BtPfAw67kRxh4/E3x
         RcdNomIj19m2y8eaqUvEQ90E++Dj3he5JFPCLkm5/ByMZS56KX1g4uF8KxUH9PJabNG9
         g50w==
X-Forwarded-Encrypted: i=1; AL+hErExk1NhAPNIyOcjw4Lx48Rc0nGtyb2I4HJkzsKAHmMJkwZudCaNxN/3Tp0+E6p/cyexyf1HXDHlMg2KL3Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFttMJHmm1SsF2ifloRzDrFJNKBsep4LgflT/c0Sa7vNB2m+qPK
	j9vuf5k8ZoBArEST6iWDy6XfBwEj/QtMRNEdTx4bjrFpphgRxQTDg9YQ
X-Gm-Gg: AZFdTZdp0I4p2B3UDZsywo1TNt4YT7gr871WID2/dm1caVIbBrjjkHwXZqPM5orBkyo
	SE8eF0i7ZZu/S4mAB4wUk5LEcbpbzd8cXxyXHHD34t7Dm5bc4LhrjAwoASNp5u7RM6AGEyyy8DH
	VlwnAt151Yu8UDfxuTMFZOsui+BHmuWkdrZ7rNKrkr2ygw4zrehVf95R4EThdrT5merBZjiiys7
	w8RE9OpZlxw/Jp2DanEiIaz1OVcKRJUmByKhY6Emy/97U7NrQN2heSj6HCGCLpNUVEH0WKPGt9Y
	1U55GlPTh8c+e6+KAI7UnQOKLmTDMVK4NJzeD/I5qSPurUUOvVAjmDvA2JVnxvrGwtO7kkfMOfw
	3kk8aw1/ml6o2hBqwVdyTtB9wC3dZjCweEy6IWkfIHknlZOQuOYq7NVJGUJUiMFTgg1XHHdIq50
	KH+hr3LKEi7ysbWF0zkyR3KGlPNpRHv4Rb0jBi5O+ZEatHyL54Zz0lsK53IY2TH7w/2GI4/DkCf
	P9XK1X6+gyR9LKbKVtis4695UIrgjeZ5dMxCW3EN6S8oEpQaA+vRLhah317v82xzOUGjnTnPjAb
	EHYGsipUmLxVXF+3I1Zho7VG1ESUWvokoppKpBpAFIEr9aL2gqBFsVgrqLTMWrp6rHR0eu1wGO1
	4C2SDQR2eZhkpZowY+7l+sKN/hps11z1kar9ih3YHsih4FnXfeAWXk26b9Q/vfBuuI5Qz33Qz8A
	==
X-Received: by 2002:a05:622b:289:20b0:560:7e30:7eb8 with SMTP id d75a77b69052e-5608f4b4707mr12240141cf.77.1797907137169;
        Mon, 21 Dec 2026 18:38:57 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247e60325dsm57240806d6.28.2026.12.21.18.38.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 18:38:56 -0800 (PST)
Message-ID: <23b857b1-a77f-4cb4-b76e-cd736de01231@gmail.com>
Date: Mon, 21 Dec 2026 21:38:55 -0500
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
Subject: Re: [PATCH v3 RESEND 2/3] Input: aw86224 - add driver for Awinic
 AW86224
To: Gergo Koteles <soyer@irl.hu>, Dmitry Torokhov
 <dmitry.torokhov@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Griffin Kroah-Hartman <griffin.kroah@fairphone.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht
References: <cover.1797256849.git.soyer@irl.hu>
 <376da0046854828608e85c15b19d003629b57a7c.1797256849.git.soyer@irl.hu>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <376da0046854828608e85c15b19d003629b57a7c.1797256849.git.soyer@irl.hu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 9:17 AM, Gergo Koteles wrote:
> Add support for the I2C-connected Awinic AW86224 LRA haptic driver.

[...]
> +/*
> + * Sine wave representing the magnitude of the drive to be used.
> + * Data is encoded in two's complement.
> + *   round(84 * sin(x / 16.25))
> + */
> +static const u8 aw86224_waveform[] = {
> +	0x00, 0x05, 0x0a, 0x0f, 0x14, 0x1a, 0x1f, 0x23, 0x28, 0x2d, 0x31, 0x35,
> +	0x39, 0x3d, 0x41, 0x44, 0x47, 0x4a, 0x4c, 0x4f, 0x51, 0x52, 0x53, 0x54,
> +	0x55, 0x55, 0x55, 0x55, 0x55, 0x54, 0x52, 0x51, 0x4f, 0x4d, 0x4a, 0x47,
> +	0x44, 0x41, 0x3d, 0x3a, 0x36, 0x31, 0x2d, 0x28, 0x24, 0x1f, 0x1a, 0x15,
> +	0x10, 0x0a, 0x05, 0x00, 0xfc, 0xf6, 0xf1, 0xec, 0xe7, 0xe2, 0xdd, 0xd8,
> +	0xd4, 0xcf, 0xcb, 0xc7, 0xc3, 0xbf, 0xbc, 0xb9, 0xb6, 0xb4, 0xb1, 0xb0,
> +	0xae, 0xad, 0xac, 0xab, 0xab, 0xab, 0xab, 0xab, 0xac, 0xae, 0xaf, 0xb1,
> +	0xb3, 0xb6, 0xb8, 0xbc, 0xbf, 0xc2, 0xc6, 0xca, 0xce, 0xd3, 0xd7, 0xdc,
> +	0xe1, 0xe6, 0xeb, 0xf0, 0xf5, 0xfb
> +};
> +[...]

The best drive frequency seems device dependent, e.g. on the Moto G 
Power 2026 a 205 Hz (117-sample period) works best with the same 
aw86224.

The built in 235 Hz wave is quite weak for my device. Could this be
a devicetree property or some other configurable way?

Thanks,
Haipeng
