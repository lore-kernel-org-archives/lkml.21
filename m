Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468506;
	b=xMPAWG0NvXQHKKT6vd5ZjZ9b1SreSiGh9K4NNd8uTFu6NUWv8FLUq4OAYtwDUWsQHmFb
	 Y1Th+AeDYx/QJ4VtO0jEZ9F0eN6DN4sRUOQzIiu+wBmULTdk66GLEl0TfVitdhawssSFF
	 0ILXGMqJIJ5D4KDqfqa4Ac4kYv42bJmRLtiNZutRSNVYdLqS9fHfA0zTfYLJWkk2d0uGK
	 SIIFJ8qhFCtBA2sGplt5WBSm8V8hPA+2TFxGar6s/8vzK2BFBr/PSi62yurgUg1DvhJyi
	 sZbHSR2IaLtku/zlldKA2QliSng2xWUSuVNtwvTTsJIQ0oMFQml+z3+usGkVOVV3YUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uT4jv8F1+/cihP7x9N/uMfUbfi3C5TUIwFGjbrF9FuQ=;
	b=azZs9jkzupARL+oKKpdNKNpOEfNtKu3nG6aG4RkHKC7ZMeVpqxBxP1cm16gzx5zNWwQd
	 9qt4/2FAR/mz3Gy3iXBCpKHD7rwxNFM/vTl9vMwMD1xKtRnw6P481vSap+ldRDHFn1GWn
	 UV/dBtMPaCYXjXORLt+JdV0d/2KDWmx5/MzvhS7zuWJrDbF+H7xOA0fhEp8jPALXzF/51
	 5xZD83TmA29NAL2S97WPjxmV3qqk5SeH3P9vzbRwJYwPqC5kGDFGvIgSOvk4H7Ossyqwt
	 k3Z0ukLaOnrJhyCCAlePvJ5FXPCr9I/igu+hYxegXNoaPqYBQwlopN2jdsY32y+h+0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNMZhk13;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF20606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FF20606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNMZhk13
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so37520105e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798468505; x=1799073305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uT4jv8F1+/cihP7x9N/uMfUbfi3C5TUIwFGjbrF9FuQ=;
        b=GNMZhk13txI2t4l3JXBXMQitT2Ofo2k7/v2kuyKXZ9fXQEj3RM0GxhAIj7EU3sseDQ
         jZBnKk2MfnGZuXjY26dWj6ej78obeaeLrL7rKQyVGfh4zHU57hX6t6SmpUJg3upcvANE
         rF38jujCtm52HVXCRm3C35eqCwDwHNGygHpsnbSyY58vfToVLOH9vHSu3bbS16WV3/WK
         fnHB64aA2IqyQ6a7vRwhpia4TCoVGs67lFv0dD/zXsidm03p0SvULvrNHloaA8DcatSV
         CuN5L/8HansxCYpH5J8v1ezPKckKE9S/h5QMSE+2Q1Rh7Vsx1yXDVcL0BzwWF5TVd9ZN
         aRrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798468505; x=1799073305;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uT4jv8F1+/cihP7x9N/uMfUbfi3C5TUIwFGjbrF9FuQ=;
        b=Tn2khSVkLOMoCFv+dGY5uypnES1V8AsW1KQ/C6OueUyMFLgp2b31/bShyA1vOJfyCS
         893U/tMeELYbOJd7r69b0V7m2M7aLdOwtfC61AMeHA3wa2I3LtMdGpBqnsRl5uRLuE3q
         hMarvf+oIPrI1WA7vKNO9yy3vE0slT/EFibsr5Bg8Xcvmx60d2kbfmnzFaL3u4swddRd
         D/HQiUJyot2VIZKVkAswOW7LkoudXZ1+kj+SoNjxbU9cAgduqzr/BCDmz64BeZv8gNFt
         e1B2UinMLeM/wbgvxvbdHCxaBCW+UwOvTQ272ouR6g1byLwX4yxtVXhThs8JajFChAYd
         +FRA==
X-Forwarded-Encrypted: i=1; AL+hErHzkOddinWShWosJjJ53vyOPSE0o5WfM78xuyCdsw4lGOQaz3FgrpFgLimuJDNLI1Q+dVA2rxob47BUOxw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLxmNjPc12wiozErhSq0up7/gTfINuP490kM2sbq28rUJ7NdSw
	d94juF5VMGt3D3eZHy+RTwUT7JlUVvmOqvGd36e2iQjkTvU1Pl60Xvsf
X-Gm-Gg: AZFdTZcRRcvB03LJlnQk/m5K8Ay0ob/b1+P9xwsEnpSzGXtH6xk8iLtWD/dI3NO8dE0
	zMcKuKX/BMZLnOkwwU7aNj23s3MK1j3YS5A2UBzyYAd0nZ7cQMKvhNhYMoCISukDmrhjsM4NxXX
	pKhFquPgCWqkJhrto4YfLG8FGYVTsXwuc4is75Osf6tYUcK+Af+TRkNOyQVAHq160QUMjY0bUW8
	N3F7makFpEbvdyng3It4lwf+UAaCQOXtAQH3UHHWO18vpwkCAkGTTgQJvCCKQS/ZTu2FxkP+gIi
	cgeV1erVhXWeMMXr2cfePc2kYhNWrY7OpmXJgUosgenRE6cm2F003UW5NuhWqYtZXa8pt0toNtj
	Fv43y430C6JJusdU3w+oCFKKJQsSY574cSEo2BcV0sz+8xu0U2RjLk8ygjH49nYC+gWsnqxxFYo
	mZIpZc+y1lb6CI4+rRdvcrg+PPSz275184cOE3QCsZ0mMIuW2/L7Kvhn15c5zT/QbGYAgZ5bJnF
	0QXen0EYn7oonaY/gJmMHJhN7v/D4W+Hat6awUaR9d1YRQqH94H3Azc/Yk0TzG5y/dlV8kBUaZ0
	i0tch4zjOpIliK+09rimJ0UcHUTYiosEck+bSblPacN60LtoIH3+IXe6B2rrKxfzj0Q17AQcMqS
	7qnnz/JnqQVwagvQU9/SCt/40GqVkXUmWvx1G11AHxwaidP+4vMYvENx5BKy0Y5f5ObhTRi+VkY
	otcGiUNuyOKxA64hSTUWIAasa3MNWQA806gDFZ6/6fhRfSE9oD+9GGzOwPTR+6a8XagDib44LTo
	vQ=
X-Received: by 2002:a05:600d:81af:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bdcf8c0e83mr290047885e9.35.1798468504748;
        Mon, 28 Dec 2026 06:35:04 -0800 (PST)
Received: from sergio-82n7 ([134.255.160.181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm663236195e9.15.2026.12.28.06.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:35:04 -0800 (PST)
From: Sergio Melas <sergiomelas@gmail.com>
To: linux@how.dk
Cc: carvsdriver@gmail.com,
	corbet@lwn.net,
	derekjohn.clark@gmail.com,
	hansg@kernel.org,
	hmh@hmh.eng.br,
	i@rong.moe,
	ibm-acpi-devel@lists.sourceforge.net,
	ikepanhc@gmail.com,
	ilpo.jarvinen@linux.intel.com,
	linux-doc@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux@roeck-us.net,
	mpearson-lenovo@squebb.ca,
	platform-driver-x86@vger.kernel.org,
	rdunlap@infradead.org,
	skhan@linuxfoundation.org,
	xy-jackie@139.com,
	Sergio Melas <sergiomelas@gmail.com>
Subject: Re: [PATCH 1/6] platform/lenovo: Move Lenovo platform drivers out of drivers/platform/x86
Date: Mon, 28 Dec 2026 15:34:49 +0100
Message-ID: <20261228143449.1543042-1-sergiomelas@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261227-lenovo-arm64-83sr-v1-1-8e873b6646fc@how.dk>
References: <20261227-lenovo-arm64-83sr-v1-1-8e873b6646fc@how.dk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Peter,

For the Documentation/hwmon/yogafan.rst change:

Acked-by: Sergio Melas <sergiomelas@gmail.com>

Thanks,
Sergio
