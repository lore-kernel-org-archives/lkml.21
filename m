Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565161;
	b=T71/m6TdSECzh+2G3NEmSxTurylEBfvfMuZQIDUpk4tDEZF1kHBFl3s72vfJptOYFIlh
	 T6/+39OwcYgyqiBLJzyty0rtFlUA9o4FStmnUisvaZWo+9DcUclJdmeGJwY39G1DGbv43
	 X/wcK7mG180MhpNlqJ/zQnuHa5ZD9Znaxf3hQl+D4FgM1DSN9A5apZfTqUtNcQs+TPMa8
	 3mUFgbg58j3Lg3P/h7Yb/kRS/yl42xrbiYAeZZD2aFVAmH3BB2cdRCVphv4dh8DXAJwYw
	 ettKR9aHS7ErhemiwLCEQ8A4CK+G1CGZQePP1m3UwQqzv0j8sb9zirypIzH0LmA7pYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jIT3C1R7MM3NBaTdxTxN7YrpBMXryQBgmzdcbrHOuwI=;
	b=HOwl2bWPiFD6CZ7bVdwCnDQbcduHa/b9B2K68isC1fjnflHdrhZaj9P8FULk50mES0zy
	 hMo42/4FaJRXsrexC2ymFuWfkS0KbPeYQfORlbFA0Mu+tm1po7R6BfQVr8O+LQJ+vyc2w
	 ZU9NtHQuC4omikUyW2/Uq3jlNwKscZY5LybkITATs6O/1xBRVuG1qRqgqCHzKZ1TAW3Ul
	 pjHQfCafZlNsCc53oU3IB1o8c8YMkr5yMwnR/0hmxFiCkQb7L1SfZNXl7WPO7hgcJK4q8
	 oMgfFTkW57NAEP+lmAtAvHbgFs1UJX8kDcIQQfGGwToA5wXfCJr1p2oAiXOxraDjlCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RL89pwwQ;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB3CE606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB3CE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RL89pwwQ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so1754005e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:39:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797565159; x=1798169959; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jIT3C1R7MM3NBaTdxTxN7YrpBMXryQBgmzdcbrHOuwI=;
        b=RL89pwwQ/HmvSMCrkPbmqHlTrrJxhpfCzQyQjjr8M0dYrMhJfwcLGulEXewtqmPSFc
         pCecHCMUGxEar5IOVI4bwDVB6fVZsEcx47nhdZrUT50czHtpryHAwZCt+C/qcwyRSm+/
         rNkR015ddbL20/h4UB9Hbdvqlj6Gpw3rkIJur4335DefctBWHOEfrXbQ+Y9CZaIWSpxR
         uJ6E7bYJQMe9Q+6Ne69SMGHQDx/5GPrgzAqzneKxzzvVW1TVtSQCAx0la3KHoAjseebA
         rNNEJcD355l5Zqrrsyx7TyvAqKuI8saUTNFDxqXgpmoW8gHMW/4wNUcwMMmaOqaH0ILq
         xePQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797565159; x=1798169959;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jIT3C1R7MM3NBaTdxTxN7YrpBMXryQBgmzdcbrHOuwI=;
        b=2ObCLVO2tajp6wNCT5o+3wH2LhuqwGvK3v0m/slR6wfF31KeeoTagJV+5sZxlGyJnU
         YFB4B95yz3K7eWFQ+qIpeO1OcAT07GqvwoyOqQs3NonzB4PzBoaRQrJDzXWNX8ekNdbM
         XkBVhlTVC4DalZmA3KTVc06nydOAGntubi6vAzH2wnr4G7aLN0evQPyBW0TDlG+WjVta
         jn+bwcZ7aRIEeDQvssoJemb1nRYBX3dwnd12cZYDXR2pZvS6qHauayvLNkiTPJTs68ir
         7bMq77QeliLxo/l+dt7aYSUt7lkOtRJs27rdwz1eczLCZFY8LHnow3PMCqZAJZyGuG5k
         WZxQ==
X-Forwarded-Encrypted: i=1; AL+hErENiIaV+kOWTTaerzN+DZ7DBpL9cQVxQREjmgHgTqBxkuirDLAHhifQkvMuG1ckW52InRuSjbhfbVucJak=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+khfEY9ZhIu70/GPxWTXT/68o2Zd4DWgIjlNcFHxneYncFF9h
	/VMOAYTJ6FQmYJhcypAQFed3Zrslsn+yN5OW16BsrlYiB268I394oQiIk4zrvRgWmsA=
X-Gm-Gg: AZFdTZfJ/xOuf3GOhybgCfoFI7Tzochol4qiHnxh/N6Aw9j0VC2ZWzUEQeppRYAs7la
	y6GLljxqdRLp6M/zsHShTM9kdbElcISCNouQuZnRLl4wA1ZlENoWrstZI6b4xQaF2ccPf94+PNe
	5/F5xtXAWwkD4KNs5aOt1YFGdB8Fsx9EDZxXieMoLW7kKiQxHxvP2cEMAkyvkdUUoEg5TUgE37R
	rCKFL4Szryf87BZUaBgCwCajV+whXU91nX6qlvO5/i3JLs6ShPi6dcbwSk/5A5a8peMslb0D/0E
	WyU8jkV+vJdmlAbD4GSZz5BtZhxO0YR/1uRGsDwkeckZDtvkyDRF+8d/877W1jf2e09iCO0nN/R
	jcdt22oQy8byNko82Rk71fhU2jRpg76S3efvW5IJuPfUq5SsReok+RUn2K662YX9++jto6kAtcM
	oZU3pQlTsAynxR4mqCAuETCmCaoH8OaO/iItbesCO79U6kyLYgUJw7bZk+Vrx48uOvnQWZPGVxa
	hHAxg3LHmaJEv0iEiuYpJdni1A/YQ202Ib1vQ/JJ8GoslzQkrlX4h5juEzWtaCqpXCY6jcX/+ZQ
	ETZ3ri6VQsegTf/uu7zH0wmenrhWW7pEI1th9x1v338L9gTeKEaS3D/8tL1MBgGzpZIO2uqs4O6
	OQlXpL+S2hs5JPhHzSPE0qqjN7kVHh+ay3/Z1svkTbVM8V6SYLnFahBD70npn
X-Received: by 2002:a05:600c:4c17:b0:4bd:8d60:42e0 with SMTP id 5b1f17b1804b1-4bd9900e904mr72252625e9.11.1797565159242;
        Thu, 17 Dec 2026 19:39:19 -0800 (PST)
Received: from u94a (114-140-112-199.adsl.fetnet.net. [114.140.112.199])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e34e1asm19417689a91.2.2026.12.17.19.39.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:39:18 -0800 (PST)
Date: Fri, 18 Dec 2026 11:39:10 +0800
From: Shung-Hsi Yu <shung-hsi.yu@suse.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org, akpm@linux-foundation.org, 
	linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org, 
	lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com, 
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org, hargar@microsoft.com, 
	broonie@kernel.org, achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 6.1 000/540] 6.1.196-rc1 review
Message-ID: <aySqbkxkb_VejTLT@u94a>
References: <20261216145245.998752809@linuxfoundation.org>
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
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>

On Wed, Dec 16, 2026 at 03:44:17PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.196 release.
> There are 540 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:49 +0000.
> Anything received after that time might be too late.

test_progs, test_progs-no_alu32, test_progs-cpuv4, test_maps, test_verifier
in BPF selftests all passes[1] on both x86_64 and aarch64.

Tested-by: Shung-Hsi Yu <shung-hsi.yu@suse.com>

1: https://github.com/kernel-patches/linux-stable/actions/runs/49864576032/
