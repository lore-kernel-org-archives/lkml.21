Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240209;
	b=ZhytfNJ8KJC2wUOCG7JZJPRZfydEU7hWopqox42lPTOxnFBXx7DgM7NpXunn2VSh2wdy
	 gQkW7gs4IjqvIoO1mh2RFOAM8Nef0Iv/H6SritiX2CNLRIPUssN6SHRSmpfeVS9u+t3D5
	 tSmSjrsblFJYBOgIkqDDHFymLrcLiNYhzTax4YtAMoJqoWE4/EGZBX9OMBN/kJiOkwBja
	 FVXvS6CMQjD/E7Mo6ur8otPw/L5VQKgtfXbf2J9Ts08TO24ywgt6WZgWAbKm6/EVuDjeA
	 tYiJ4bZkPj8L63/XOwkmpkeMniAEXfCFajBvx0cmSCbWSAK4zdJ9Vdm5TBvSoStvPxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=b3OWmVZQ+QI7XJ7f7X2wglhW7ONgjsZgfVVdaQ3Mfs8=;
	b=Ysc0+qDB8eSMUHbbivCcVhSMMghXj12a45YgFKvuc9hJFUlTqrDT3KxasRYSNUSlKKsl
	 POGOkq7TmRaw8V4Su7bunh9AZqOzMGlNO9FhWeelSidG7rR+fHwDxKMdrUEcf4IHHNVO4
	 ThDAYqHgHPTE8+gXX9Y07KyL/Ilofybgy9dDhLXhB+pfqKSWBqMHk1/TBJfOkUr0iOn2G
	 z3OqSMCnW5MzR0purykW4LCCIgaW3l7Pm8CduQ4rKdNwcevud1msVaYYd3V2HV4PH42q6
	 asLK1kmYCKZ2oU2pqTYb3lJxbw0jVq/uakDu2U0Azj39e+1+WISTJrSfr0OJuu9UdJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dI8g7+IP;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D61606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:23:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D61606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dI8g7+IP
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so31385195e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:23:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797240207; x=1797845007; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b3OWmVZQ+QI7XJ7f7X2wglhW7ONgjsZgfVVdaQ3Mfs8=;
        b=dI8g7+IP1nXzln2W8j3XPBY+6tJpRhc5QU41jEqE/9y2KBgC45g6ic7ccagFIdnpbY
         aMvt+uv4VowMNuu9ZXVQKmloH9nRudLOdrxQRWwa00VjHkfx0leYGac9GarR4AmalX7K
         if2vwpjg6VaiHhA25szY9Q/dhHNs4SZQJ7JxDwjv+5HrnM1+rZE+Tsqnp7kDwf/f+Gs6
         ksWCtHr60sVChRi/YiFYZ7m77CaIppN838WRo3790cQwn8M4NLOhCKZd3bWFjaSXko3g
         VhyiKiBry+n/Vn1kKWzo6uXP8T4SztODqll4XoVKGo11+4y2jwkUw+MCk6djPf/aEPHO
         E7Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240207; x=1797845007;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b3OWmVZQ+QI7XJ7f7X2wglhW7ONgjsZgfVVdaQ3Mfs8=;
        b=lkSA3iFGnykot9nyM3rsZv6mxywKkC8EMLtwIAyC2H2M30R59kZzRBVzcEVkmlOGZI
         9TPqPMUUq7vl/VT0HJ7/NI2Yu6y/k+hoVAOAor6oRdogGYsR3PmQupzZR2X71bcPmBye
         gdpPVbG7NLIYdcqfkgwm7wS6qhRNzil18s5EHoARGim/HRm/2pjjshMJhk79bjzv8RgM
         zm850KCDb97hMaWRhFEMYfHXLqFsNrEJ4VqX6moXUjIkuBO6BtMGdSx4ctZRgVF2bbBG
         Nmfvw7O74A1wtwz6P5bAaTGriO3iHtxbl06T0Csy93eJ4xpKo0ZYJm7eDkZOnPZ+5Lk4
         F+Vg==
X-Forwarded-Encrypted: i=1; AL+hErGXUnA7vkrQK1Y7llsYIXSMHw0AaKIaiK/teuRt6XqW5f8w37YJXUaF4rqvlf838QwNaogHeoyrrsZEsGU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JmDC9Y+gZkqAl886eI4u3rBZsRe9CL5S30Y1nycYw7jg3l5M6
	VHzPOW3sdoMq7Vp26kEJziyzWzpThLVxi1wWtf7VXwKCCrN64Lgm354FLCpPnwarLLc=
X-Gm-Gg: AZFdTZf7MzSi0XrxsFn7hKbPrbXnyJOb/nB7wAx3vV+JdZnpoBsr2n5oQmSNmx5DljY
	9kinahs32W04zYZtTIUo70R+arMYBNt3FZdK7MBdsa2AXdgnEhDyCGW2EF74DCab78t/Q5GXaJP
	adiTwQUvG1u2N9hc4y6XMyQFuQPNehU/96ZDtg7xmZG8Yhx5g6JnSqbVwrvQFKtfSjMcgEtOnOJ
	r1/2j5/G/udppZpHJ5TIv/i0tldDhtQdrzfCBIoe4mofawHuJAJNE+6FRucF2AIwHBAMvvID2GG
	D1N0sRgWSCBhW0nhcKD8AtdwbSWj+R4WT8AAqgMhbSLVDmAlH/5sTz84jKvx6LcsVtOs+GDVfK3
	K23//gEmrxE5l6499PNoXbT2t/ltKazHRj+MNFLKA4Hs8KGDxBevdb+9sxX6rPuPeQACJmLfNqG
	wX//KL0/VLR7evfewHUm95LKQqIThRuH8v6roIQexyf3CcRTZHdbVrrbzjPr29J66HmUyYCXwg/
	sZZDlO4/z++8KetKmRdALMp8dl9btWDOBx4wU3SSpB4Nunsz5zRy2m9ZHOW51OAtsVsua9FbFTe
	uJT7c35dXpRN0AiN4F5X
X-Received: by 2002:a05:600c:3b9c:b0:49f:e772:6ddf with SMTP id 5b1f17b1804b1-4bc368b2c7cmr119433245e9.32.1797240207239;
        Mon, 14 Dec 2026 01:23:27 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm8640285f8f.59.2026.12.14.01.23.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:23:26 -0800 (PST)
Date: Mon, 14 Dec 2026 10:23:24 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	John Ogness <john.ogness@linutronix.de>, printk@lists.linux.dev,
	kernel-team@meta.com, Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v2 0/2] docs: filesystems: proc: Document the nbcon flag
 in /proc/consoles
Message-ID: <ax-1jNwX3AfIjHtz@pathway>
References: <cover.1797013080.git.chris@chrisdown.name>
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
Content-Disposition: inline
In-Reply-To: <cover.1797013080.git.chris@chrisdown.name>

On Fri 2026-12-11 13:34:14, Chris Down wrote:
> Document the N flag in /proc/consoles, and while there, fix the example
> output and the description of p, as John asked.
> 
> v2:
> 
> - Take the example from a boot without an early console, so ttyS0 keeps
>   its p flag (John, Petr)
> - Add a patch rewording the description of p (John, Randy)
> 
> v1: https://lore.kernel.org/r/5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name
> 
> Chris Down (2):
>   docs: filesystems: proc: Document the nbcon flag in /proc/consoles
>   docs: filesystems: proc: Clarify the p flag in /proc/consoles
> 
>  Documentation/filesystems/proc.rst | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)

JFYI, the patchset has been committed into printk/linux.git,
branch for-7.5-trivial.

Best Regards,
Petr
