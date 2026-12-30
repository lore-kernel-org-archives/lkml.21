Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798664114;
	b=fdB0rHZrKk5I8KXplXsaMBkCK312/JRRO+lylPL9jOqB8ZijXP9A739RAWgp36d7DOD5
	 rUti6yOPtm3TVAEkagEg95+in1IFp5UTtnkMMbn09GqjD53dY9moksJBXExt18P6ww0Kn
	 SdyCzbI7VMOTGvQhWoNBp8m0nxRFP2sp6mHZnZxgM5LGmjbgt6ZGILNpOgNJG7wWwN/JG
	 1gba82rr5FxJYDciLEZyX6Ti84RwHW+TvKcXNun6mQrYWMEacdX6dTrQD6Iy67XJDG9Nw
	 Pt1Z/RmykXHd1i3+je29KLF636f5P3+81BgxBMh1sZ70/7tVK8hBasn8YTQ8Xh5FDRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798664114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=PRGuEDHEfyVDiUk0+Q8kC6jaK7ye63KSYcKBh+kO9dE=;
	b=MtXUEKED3ZFAhApXpP6L4kaC8LS4TUWl3KkCAirroSfmpJrP7+4DK7Nb2YPRw66s6hGr
	 iScYHHVdHDr55tuIxMWLSPDbT9Ibi+PKVxq7ZGQCEgf/T5px9IA8M/TseQydEFBVEUvO/
	 jNYXnuIirzFkLg3hBZSgE+R4wraBRzTdHVwTsQo1BvQwJIaJHuJrPgtGz9w2LpdMvDCAj
	 6qgHEBYhuzutL4yauqLfUpLwt3Ki7BjaeRX2Fz4F/rHMCsWqRgOt7TwQdkqHo4ABzjpNp
	 PKqAMJpNNqxIiz1ojABP9lOVfnlQEsRjklVm2pjS39MB39WoRgNH6bvEIKFxi7DdV+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPWVGWOQ;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D95606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 20:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73D95606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPWVGWOQ
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55e785b41fso1165738166b.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:55:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798664113; x=1799268913; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PRGuEDHEfyVDiUk0+Q8kC6jaK7ye63KSYcKBh+kO9dE=;
        b=VPWVGWOQR87Yjs+ZqFx2xKVue1xdKyM7Amyfgh+k3KrCKuSg/PWA1hvGTdD7/ASxEA
         nFV38B9gbpM3aVtoumZwFK9UyYxZlcQqXZ0uJpRegZY8daZ26UN3UjOz12pLs55DMAxe
         KNN1E5+UW8Xf4dQDVjHXoHRluWNxwOpbxTJtPlPVHrO34bc+9+FzX+53dOpFnf2Mo8Nc
         I6VPZYPxgzPrQYxcTCcDxYMJt3NXQkK6syVNDUGxSth/9z/v6dFB6xrbELGkhFgL7TgM
         QOIeaEENPzaRu0Olw6TilZykr2WMmOA9jIs+JwNX2bfLEfE5tZ+wvj9U628WC4Kv9//l
         LpEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798664113; x=1799268913;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PRGuEDHEfyVDiUk0+Q8kC6jaK7ye63KSYcKBh+kO9dE=;
        b=oQUBT6zs8dPXq1G4Bjl4hHVhGlstI4Geusya7mW5FO4IfLmObmfdJanM+JUraXIHw1
         fiw7fLtqI7GlgG+d0DdWZjye/DFKfN5koU3Ria+HS1I/lV3u9bsnXT7o2Z0B2jyBjXvg
         OSp/8JrnrUAvEy8F+sk3osDtlg/h82Yqiqxvga3Kl0+kB3Vc6lN5RG5yAnWC5KhEuEcC
         E4UYZJxvN9qv6Jl5DV2WEsevIetmNG343pmn4skMKAgULm8yVg6WAqZwrLuWitJhH7Ys
         bIZLd6fMnC6fpryllnD58ejY2Ovd/2p1t1Ir7GrCohmL/DDY6qXmnXV+TeoqwmeSR/+k
         6rBQ==
X-Forwarded-Encrypted: i=1; AL+hErFn4k+DDLy03h/HEDsgGSBL0iBtcTVkJFT10MKYQtnIpvf4SWstFtduLNCC/w/MwY4yqBuDyCOXjtODd6M=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2BuY9TZ98gb76XhnsImSY6kwzRO4QJxBj7NtgQHkkqCjt2Gw8
	3WSSelSO4lPNO4mPKmTAbmPdS7Er9mOTOAs9B+PpceafnaUzZh1qvus7
X-Gm-Gg: AZFdTZf0KKaRM2niypIzio+dCOIjqVgKMq/uBsbButATxhFiXn1k5gdpvRZwTa14Imd
	8VWxFG/jOyyYnPuIjF7sm+NsXeNyXKDZNA7VqHnGD1tmAfEMuORCMwffzI+zGdwQH0vwQKcSnMY
	uUyHYRHgqjbE91l90vsfA/qvCqNfxHq7J1kggyMPr1sB/m/ly0FpEzckuBNRYucwxU/2Q8sP2mn
	7tV6lhs786LXZg87Q2HVEXwtZldFZBf8nzBraaQYtcnj2jqvH4Ey1fYxCQ7IDdSs6/sxGvbtBm9
	3V27z7Hfpyn59FMF6nwY08L1xgOn3ss8QZxTwkqiJprp2HiWTd7YB71ICRirvyFNvfbGQXySRmK
	i8WvzcASRUOzCr4H5AG2OpGux2M67v4hfO9gULLsGeMjECXU1N2G5aZK/psq5YEwLkPR0qRFR7Z
	KgZmqBLKcOHvo2ArOnKQ9PtVF8Z4a0uGPvVBEn2UK2hBj9ob8jsjPZHo8N34T3AuyPhuF9Ix4hG
	18kobOBhr2dBV5m/SRX+CPilbH6oMQZpr1e1PDoAXTuE/jrZ2TifbMf4UXXuXqO5+UIApII2j4T
	dVy4lvpwVVHJN44ZVcvsowb0Uu6DfDWKrBZJIBUkEmQCjJYFw/r+EyTupwqwKCeSR24zcPqj
X-Received: by 2002:a17:907:d40e:b0:c51:f967:649c with SMTP id a640c23a62f3a-c59ea7be693mr1581809266b.8.1798664112646;
        Wed, 30 Dec 2026 12:55:12 -0800 (PST)
Received: from hekasnap.home.hekalab.eu ([2a00:fd01:82a4:d100:34c4:da37:4e1c:e424])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440391sm1029712666b.3.2026.12.30.12.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:55:11 -0800 (PST)
Date: Wed, 30 Dec 2026 21:55:10 +0100
From: Troels Vognbjerg <hekatombe@gmail.com>
To: Burke Cates <burke.cates@gmail.com>
Cc: andersson@kernel.org, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: glymur-asus-zenbook-a16: Protect the
 OOB QUP clocks
Message-ID: <azVrVMEgNm1nfiE0@d846a13d4d58841d76ad46512da>
References: <20261229225524.52753-1-burke.cates@gmail.com>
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
In-Reply-To: <20261229225524.52753-1-burke.cates@gmail.com>

On Tue, Dec 29, 2026 at 17:55:24 -0500, Burke Cates wrote:
> TrustZone needs GCC_QUPV3_OOB_M_AHB_CLK and GCC_QUPV3_OOB_S0_CLK to write
> non-volatile EFI variables. The firmware leaves both running, but nothing
> in the device tree uses them, so clk_disable_unused() gates them during
> boot. After that, every non-volatile SetVariable call through uefisecapp
> stalls for about 3.4 seconds and fails with EFI_DEVICE_ERROR, which
> efivarfs reports as -EIO.
> 
> List the two clocks in protected-clocks, so that Linux doesn't register
> them and leaves them running. Writes then take about 0.6 seconds and the
> variables persist across a reboot.
> 
> The firmware TPM needs the same two clocks.
> 
> Fixes: e8fbbca94db7 ("arm64: dts: qcom: glymur: Add Asus Zenbook A16 (UX3607OA)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Burke Cates <burke.cates@gmail.com>
> ---
>
> Notes:
>     Tested on the A16 (BIOS 314) on mainline a79543c10b20 with no patches
>     except this one. Same kernel image, with and without the property:
>      - without (1 boot): 3 of 3 non-volatile writes fail with -EIO after 3.4 s
>      - with (2 boots): 6 of 6 writes work and read back, in about 0.6 s
>     
>     Tested earlier on 7.4-rc3 with out-of-tree Glymur patches and BIOS 312:
>     the same result, and a variable was read back after a reboot. With an
>     out-of-tree TPM driver, the firmware TPM's first command fails and the TPM
>     stays in failure mode in 5 of 5 boots without the two clocks.
>     
>     Another A16 owner reports the same EFI write failure, fixed by TPM patches
>     that include this change:
>     https://github.com/FixItFoundry/zenbook-a16-linux/pull/45
>     
>     I don't know what TrustZone has on this serial engine. The other Glymur
>     boards reserve the same "OOB UART" pins, so they may need this too, but I
>     can only test the A16. Would you rather have it in glymur.dtsi?
[...]

At the very least Asus' Zenbook A14 (ux3407na) needs the same change
as well.

I applied the same change to ux3407na's dts file.

Before: efibootmgr errors out with input/output error when trying
to change the boot order or when adding a new boot entry

After: efibootmgr could change the boot order and it sticks across
boots.

Regards,
Troels
