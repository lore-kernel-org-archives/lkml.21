Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798337895;
	b=y5NdaWdGi0tcUnzufDDDOMTAw54SjAoy90IrijxcnwxwowsmrSwKzB3lolfj9mPSUzul
	 mWTglI17ZbZT3mgQJaym7V+kEaOJ44A8naY1HDcB9dY769T0t5hbpr2SVbE4yGEhHSKCX
	 MzwO506CZ9e+JUQCbsUHexQ/WEkuWh4jw06OOHfQN52bVMmRR9LIXMU0sxO5PhgQS735L
	 uEPql0wYV6tvbjoXtduggXFP7IAH7PcsKRkUdPe4IvL5fqZCrQV4VpeKXT6Le5kZSsRTd
	 WJxP1qjkq+8lPxhaeupBxNS/9Auhj3vnSFKi5tLo1x6T/nnErZuYLHBDqU+7GrqqBew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798337895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=CGQlBqQL0+NgSZjT29XKBnw3dTPO4eZFKp2Ar1r7mOc=;
	b=x/clNEXXEEvPHX62dCmHHVrzZvZH8uHsb1g7sMKdzTY9xQFjMijRl7GoZgfbjM28WGfW
	 npk9tvOLHOz7RNVYrLvn3jlvlDzVTLl91fHw379bvfMsf0AwdmCkAeM/Ivz95N3erZKci
	 UJ5+vTTM0WN43LaHkMa3ltekdLBtixjdPtZuiEcvgiPAzaJVyUOtQyZvKwh6jXpKqlh1w
	 5ni8nXwtFIIyk25kxZ0UW2H/ssv69TsNMBcQNaTFcEfIQPwk90U8P8WUhEmtguGQriZ+V
	 BB+QYO8bto9zLPIuoQg3H5B6bKthg6My1qh0wjdDeIW59QH0uM6mxEbto9E4+9T2iiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ipon6Aw3;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA57606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 02:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DA57606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ipon6Aw3
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1c00498b978so2284891c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 18:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798337895; x=1798942695; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CGQlBqQL0+NgSZjT29XKBnw3dTPO4eZFKp2Ar1r7mOc=;
        b=Ipon6Aw3mRtc5i8wirXVzNYnesJ5xK36AicVrbLwPNgNE3NlbItIXyqbHtJnKhEofm
         kFST9UZtyqMXznpsjRFpuT+bnHtbbgVbzkfWlWp/qcF6MPkynOZ9rjYpzCII6rf3rr5O
         H4MnWHpoIAhEbyV4OxTnl8T5OviMw8oN6zX/MtmW+ftNzvYP7N5NyUy6cJSoFL8CJ0nz
         ATNR9HT6foMEcml4BwU68Pi6/k0JAlwb5ma0Oz9GmEunB4ukQAZlvDB9uZjzlk3eCiCU
         1r+/t8Ytx39Di9hmM6cS5Lqxjx/bFAPGisSCMdaYe0uLl7oEjJF3MRuhHa7XjETzPFve
         lg1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798337895; x=1798942695;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CGQlBqQL0+NgSZjT29XKBnw3dTPO4eZFKp2Ar1r7mOc=;
        b=FXc+1cBUzp7qA7xLPBc922+yufN0YmvJJnL0UtXOa0RMLtNXXzdvlvaeOOjfFbNDqS
         oXcMswF8zeuBOO3qArJPUz0m0CDbs9LF5/WCr2SuVtIwwXfWXJ9ySCJxiIbOJqTEBvUH
         oZu9FfjQsdGPIsFfVYT7zgNEV8nHfN4uV726v0yWeImxEi0bSumF5PD8vCFMw/6Fdrmt
         bFSAxAlNX+Og/63D2hF+5SrPIOzYKSJfVQ4S0g06u91JtIujRFFUCtOBrnyVPnLIRWwh
         3Xk7OWCqQ0mwgTaVde8VkCbXtXc8tNyJ64iPApzm5ZRsEcVH8gUIh3ElKGjZuc53MfL3
         QDRg==
X-Forwarded-Encrypted: i=1; AL+hErHnoXn1UPIWTASiUmKD32YKAIeIvVmdH2AwsuVWdSAgk+jf1JCs7t+8EOSOp0w4cd0jmZ8A7N5UzDCWkr4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF30t9owhkFjv1tMmdN/XA8tvtPsqCjONOitItvAks34QXAG7cB
	Fkl5VN+m8rJCwaYmhlOrWr2ZmUEsq9SY4x2NMuzzran9h/m6yWCiQtGB
X-Gm-Gg: AZFdTZfvi7HTXyqpjZR/6VhqQ1bYEfIsSZo+S8wywdWVZpuKI5RVvY3297/l7//tcaB
	eNVcf2BadJwqsXXiDUl8uh23c+E5t9713VGe00LXnbLTdAHEL4tmNL/luHJa/iH+HIjWshiukbU
	7NW1Keudw4lbWGGvtPtH2sSaOaUXaRgGCqZI7ZtKhUKc+bHi3UxTq+WY2azUKZMyRg0es/7FtI3
	jsWDYWDHSy+vvD773FXFLZx84+IW7GBJBH8NI5Nsjc32cINc4OEU1MDbS+Ik2MTsa1IwQ8kF8wX
	Kutigk83k49sTYTPXfY6YZtNYH4U3gR6R8LsAAMflNNS0gjQCPT05I2N2rnZXu8BzL9JK+LMkDN
	Ypf/CXwCaZsEQHj8yIwiX408tg5QCPPXhzC9Yw+mEZKHqdOGcXWko/INeODDEjwyiECWHXtIUYA
	yr0P/BCtwsHDB+cPmoJ87gNxs+O6XX1oNIarQYLGWamlL336UrUmCMrt23bSmzOMB0xrgGAHaaB
	rkkVKPDcvXqP9MjXG7eKhD4x9kb6jYG2FpEKNw9tmzvoH2r42sDWnSrlrgFyFhP9eYhQ2Eadje5
	/MKx2BYlXw9TT26r9U1zY8bJSGF02iHR0qIgl14aFK+Qcoj/4TZUZ+DNnwYSZM1FKLMm3ei+8ez
	SWni0rQgtEKdFPilllr5OvC1ENLjQTlPGC5o=
X-Received: by 2002:a05:7300:d51a:b0:385:5ea7:73f with SMTP id 5a478bee46e88-38b278dc714mr26475483eec.7.1798337894603;
        Sat, 26 Dec 2026 18:18:14 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm39265911eec.25.2026.12.26.18.18.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 18:18:13 -0800 (PST)
Date: Sat, 26 Dec 2026 18:18:13 -0800
Message-ID: <d96bfe3961fb556571075aa517d9dc85@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Murilo Scolari <murilo.v.scolari@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5] Input: xpad - add GameSir Tegenaria Lite support
In-Reply-To: <20261226182055.78294-1-murilo.v.scolari@gmail.com>
References: <20261226182055.78294-1-murilo.v.scolari@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Murilo,

On Sat, Dec 26, 2026 at 03:20:55PM -0300, Murilo Scolari wrote:
> Add the GameSir Tegenaria Lite wired controller (0x3537:0x1093) to
> xpad_device[] and introduce FLAG_ALWAYS_POLL for devices whose firmware
> requires continuous polling of the interrupt IN endpoint.
>
> Unlike standard Xbox 360 controllers, the GameSir Tegenaria Lite firmware
> resets its USB stack and enters a disconnect/reconnect loop every ~2-3
> seconds whenever the host stops polling the interrupt IN endpoint
> (EP 2 IN). Testing with usbmon confirmed that:
> - Sending the Xbox 360 vendor init control message (bRequest 0x01,
>   wValue 0x0100) and LED output packet alone does not prevent the reset.
> - Keeping xpad->irq_in submitted continuously prevents resets even without
>   any userspace process holding the input device open.
> - Killing xpad->irq_in (as happens in xpad_close()) triggers a USB
>   disconnect ~2 seconds later.
>
> Store xpad_device[].flags directly in struct usb_xpad (converting
> delay_init to use FLAG_DELAY_INIT). When FLAG_ALWAYS_POLL is set, omit
> input_dev->open/close callbacks, start polling in xpad_init_input()
> after input_register_device() and in xpad_resume(), and stop polling in
> xpad_deinit_input() and xpad_suspend(). Also call xpad_stop_output() on
> the xpad_probe() error path before freeing the output URB.
>
> Signed-off-by: Murilo Scolari <murilo.v.scolari@gmail.com>

I went ahead and applied v3 instead. Sashiko's concerns about calling
input_event() before input_register_device() are theoretical in
practice, and I addressed them in separate input core patches so drivers
do not have to work around them.

The missing xpad_stop_output() call on the xpad_probe() error path is a
real pre-existing issue though, so feel free to send that as a separate
patch.

Thanks.

-- 
Dmitry
