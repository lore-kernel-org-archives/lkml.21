Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168232;
	b=skB/Nb4Iob6msJl0gbH1N6/1TWKwQUOel4Ojwebmeq9NwDDYwEGLTNFNjqvaMx90BPnf
	 nlGU/B79kfFCMeBWQBJuVYDm/pvhP5AkQYHm/yODnpGhaw5WL7OboLADHUAZwrAECfKKF
	 MEwUWop8v+UNXEaCyBZvfUr0JXmdcn5psS2PXy7x0Quy5Lx+CznKRyjAamM8ui+yhAiu5
	 xkJPfnM/RR5PbmOoIrH6YWsi8eqgjTbgNpwsMiGjEflr0k4GK+NaK8Y2AOFV6qh9PrrE9
	 fSejX6PoOqeSMnBrar/Vi7E9yL/lzwuQkxjXy4ssSafbL93jsP7yaCO/ATqNh/bFzZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=nVKa0OsJZEwmfPYhCP3hsnXzM9V3HtHbQSjRfSb5PPo=;
	b=H4nj189/24Td4lesBYY9zDTIMDdHyxHV1hla2hXr7pZ6U6YGgNV2qf+iBVnNlsbVRIAk
	 mpeFk490Ra6nNwmnnp2+MJUiUewjpnPexnTaFeQ3jw2xB9IH/g4u0Q24rxiiPR+bp1gGG
	 krofahBodlGNeoIGiVJvtlztErLFYm6PmsdN2Oe2J5vUx95I+CUQZGck7QTwnsmZz0/UF
	 1HZ5RGFJ1gFD0e8SgiYAEcdD+PiWKwswmYT/rxQ02oD1DsNaiVmd98vgcp7gi2tca/v2b
	 eiRhiEASmCFVPcnO1roWsrXOg7dYZQkG6O/mx72ej1jm39D3jDJBciihvIszUX//0xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dROQ8FPt;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EFEA606A6A1
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EFEA606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dROQ8FPt
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386ab9ab619so3940738eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797168231; x=1797773031; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nVKa0OsJZEwmfPYhCP3hsnXzM9V3HtHbQSjRfSb5PPo=;
        b=dROQ8FPtgfbfUk1bqeSqKPdo2K9ZjBN7aV/Nj7nXXibg4+gQCdsw2/74VlTAFte7LX
         bBAl5w3mHLtwTeTOcsvj8NBG/AImc0HW09oGjOKH9NvlM0zKdB0a+CWQzBV4Ixc7aZWt
         Yaoa+kJ5MBrmTZNve+fpUnIuXi8AeSP6OIRNhvfY1aG95VKuSksMHGU4b5IA+4qcALZL
         6kAIHJ1h5RKeIm8XbpbKdaSC2HRlubGd2oQ0lz/9VgJVL/tnqWJRVhslD5+QNGPaAiVN
         vmmFjPOvrOJT2AhkjqAed4ndSSHas/SFMbht8U+jlNKiEsCinON4X+cKdxmxTYj1Kg/Z
         hr9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797168231; x=1797773031;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nVKa0OsJZEwmfPYhCP3hsnXzM9V3HtHbQSjRfSb5PPo=;
        b=lpu7bmdOWG4yyNdkVeWz0DNBfPgs7Hawa2KJ19tZS4qf5ZkG5QzDx7xXRGTBpctQQN
         V6P4Rva3owD47NukNHqsFo6khJfgFdUu5gzztZ+7j2bmI/LKWxyHIVPnUuGsRRqYZFkz
         N3VTkmgWcbVZAmRIhCaSda/PLfgnFK1NoOdWgxwvwHiDIg7f77XAMFGMa+a7tLs38HUG
         x2IMDRFb6J7iMii3qh+D4pECuT3Mrq4nPX5MVUjmOP5H4CnQXYB4jRAPCiNYycIsDjHY
         ljXY+tmTn1cNU21caJ6OvkpCkIXJEnmm/6gk/HcfGX0feGbQaG9fZm6526nRwUDtq3j4
         6yKQ==
X-Forwarded-Encrypted: i=1; AL+hErGj228SSeRonJMnB0iWmcRM6UwPIq5Pm/5dW4zxmi65Y+G3V3h+a5U75iQQzgXUjhRpa8iCLe0H3qWXM/o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHmQlbnbpczC/Oy17Acl4psivkNhvMarKSJSsaWbJwu4b9kixA
	R2y2h8C92W9BS3tiAU/x6bUINHpSju+24e7eE4nPm9Rllm/tO1nyDT8s
X-Gm-Gg: AZFdTZdgcZMmyo1zBjM0SFCb6TBY9aqvqVo6MghfPHaGXb4eXrOYZeM8gOOxlnZpyJA
	23LdWr4DlsRfeA8iW8EOiiD9hKXgAx68IvkhX/assCPiCpXahKhTNnbUk7sVKm7X1Zxk1qyJsME
	7E5W7apghX+p19Z+JgfujITeU9iUyvfdXqK77tJ0Vg88gldV62z0rxUdAd6hZ4sX8x2Ad1uSV5O
	XxZq+1WcHvsBAYUaK/saErlFFUUs1ctvUct3cF+61IEVziheDxfiZ9Zz7eQpiGQ5tZCDYjvZVo3
	0TdOqCD4P9knNWWHI8CRC7AyBy3ky7RJor74K50B7wMuVvpQpet1xAZ6FQMClWDVd7ZxvkVC1xi
	uhyeAzS7kjiGpKsBMluuICFyUocM80sknvYSUjWPDNitclbcJMhcWF76rVLOv3ZNpOrptaB3kAF
	Rl4ub+NV12OQrd7LT1364/wgmB5HF4CtW6jq0SS1ZiwC5S/VR1GSvrvQMAk8efI+08POT0YGTbZ
	MIEfsxVPWvkcQ0kVvQqT+ItbNwAfJlp53f+U4jsCOgveBpfxI2Om9XoCWia56AhDpzs431C1YwW
	BaDcGmR88k/I30Wuac9ozeg=
X-Received: by 2002:a05:7300:6c2b:b0:384:df31:69fd with SMTP id 5a478bee46e88-389f6343d26mr5160893eec.14.1797168231172;
        Sun, 13 Dec 2026 05:23:51 -0800 (PST)
Received: from localhost ([2a13:edc0:18:16f::a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm17745257eec.5.2026.12.13.05.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 05:23:50 -0800 (PST)
Date: Sun, 13 Dec 2026 21:23:43 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: =?utf-8?B?44OE44OQ44Kt?= <tsubakui39@gmail.com>
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, 
	Hans de Goede <hansg@kernel.org>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH 1/4] platform/x86: bitland-mifs-wmi: Skip platform
 profile on echoed GET
Message-ID: <ax6a0ngjf6o-lwEd@qby-laptop>
References: <20261213-huaqin-hqwi-tm2127-v1-0-1b315d8dd4db@gmail.com>
 <20261213-huaqin-hqwi-tm2127-v1-1-1b315d8dd4db@gmail.com>
 <ax6LQPkMqt4zK7uH@qby-laptop>
 <CAA=we4_rDALH4BcPLq3N+puH3FYHKiPxn3jVpdzm-GiGfbPTwQ@mail.gmail.com>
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
In-Reply-To: <CAA=we4_rDALH4BcPLq3N+puH3FYHKiPxn3jVpdzm-GiGfbPTwQ@mail.gmail.com>

On 26/12/13 08:58PM, ツバキ wrote:
> Hi Mingyou,
> 
> Thanks for the review. I've seen others contribute without using their
> real names, and "tsubaki39" is what I go by publicly. Does that work,
> or would you still prefer a real name in v2?

Yes, the kernel community doesn't accept anonymous or handle-based
contributions -- the Signed-off-by tag needs to use a standard personal name.

Also, please avoid top-posting on the mailing list.
