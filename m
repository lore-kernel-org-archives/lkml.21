Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956492;
	b=tu6ZQ65e+bRQ43MWYeTLcFDzRlPJQzQlrdEzknLr3kLdEo6SLOCpVINkd60rrSklPxMv
	 Ep9O+JvEpBrkxaj2qxuZJ1vT4yMLinTv4IxdGUabtZqA5YsDtmBe0eEvhtCR0ykHAN/rX
	 EKsYQTo4B2KeA/BfmoLIk501wdHJjPUln9gVGaj9I3S4J3WtajGU9fiqd8s7xBiT3KH8W
	 pTkT9xDlCd9/j/ih5RYkzoOXK1eArxC8ZKFL/uCI7ILd2Nj/LdscnTwsKJYZffaAjtrPN
	 rkd18FnglCGIDEGQB9om0hPih4FHRTlmzUQ30l0q1e3MxxM1qi21w0W6tJGGyMtS1Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Zit0dFd0cvuPtndiNXcR5QNh/ry57lt4URg0/41gzaQ=;
	b=CCq0D9TeKieAo3gLuUTwUmBGku8R1HiiXsThtIWq+5+MPSyzhDawl6n+kqGgSRoUgvgj
	 ZFl3BzWIsshKKB97AuirTnM7k3v/29ix/iVFc6T6eB0NHGWGE3UPP739H4EoqsFQvmODu
	 wC3UERW0g1mXWRFGUfNNoAuFji64Gf6gPTjd6ayKvn/2ZnksdVuCBzzjbIZQgweA1RrXG
	 r+MSLIfvdiqI89qcMVGBF+ONDoAODpSVtxrEUar+P4O70YvAs6xKPbngWnesibMe7olPC
	 3tod/DJEaSu5+0iE9IVk+na2W9awpR1G2US405QIvH7jMUmOjS2E1hmmA4tZEdL5Ydg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=wElqPbcq;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDBC8606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDBC8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=wElqPbcq
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so748377f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797956490; x=1798561290; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zit0dFd0cvuPtndiNXcR5QNh/ry57lt4URg0/41gzaQ=;
        b=wElqPbcqQ7BpWs/yr1Tn5lWzgdBi9rcf9s2MAMnfxGOgPfGRqIu5zURPFK2KkVdV66
         1hkC5sNcBaarwQrfeu5DDIw3KulHaZkGGghrsl9k/FYO90VvC3v6281DbaAeEaRrczGl
         JQa9qwTU49RNaSL9H1Y9+DNe+DExXOgWn5Nu7R+427UX8Rudq0d1BALmZPt4DGCq8uJD
         ujOXrzhRSJv4nIvQnL2ePi+cKxMen7GHuPfsqmfQeFPMfkZZr1zf5Cbgg8N0lkyupkp7
         GIJoEiU6k+SlWl78uN7yKNdDPGLBpRuEehzOLZQZ4pH8s1rrxkBPXLP9f80EqxhFd/3Y
         gfHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956490; x=1798561290;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zit0dFd0cvuPtndiNXcR5QNh/ry57lt4URg0/41gzaQ=;
        b=IIHSUfl1eJlq2sZMwHq3WBylEw8utfPYCYEVZQXZm6bnUnS4apqFBsLlJGVTaICUS+
         CdzMGWsDA/x8gkWCCD05JbcepOSx6xWgLD24Sw7x6isPhHQlIKKVVMyLQAm7r8QOXDqL
         Ld5NDwP/kP5OUg9byr2A2q650cOGpdlJ6FF5gvfvCAM+1xn61MwOJ4Fy6o7pSWLdWSqS
         J74RtQd5jwB7hPYkPnKQ8f6UZAd3ODlqEFBLiaQNWvMW1KtDeIlgvkw4cQJi15/zF4yJ
         2TUqD/UeQNZRz5KsvO9yNYMwDx/wKFhIT/Dy+3DO0iASSpIwylojuRSnH0Sw/DVii0i9
         2OpA==
X-Forwarded-Encrypted: i=1; AL+hErGgNJqyH7OviM16Pe0AJXDHnY0LENKFCes9iFdYIw3u5IWclWyUhCvidiJMrXGMrzBeFOf7MOnFQz2tw10=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeLr+oUEJcze3UpFwkiHFbBvngDF1dVWGyumLHNH3RPH+KXfam
	ZJ8rieFwF+puCfx8hv1D74gdFYI2CqBh927T5R2DpP5zcpJhfM/GDDI=
X-Gm-Gg: AZFdTZcibjrNMLUQXXcerKEk4WvkUPX409maklKxalJkGXK0XzfCo4hoBXGlm2w/crG
	n9EL68nmCQolo4GiOYqygebErkRafDYt2vLz4pKaeX4YUiCay0Q5OZrrEgP/92w1xAvheBEfRAJ
	Kycv2Y2oDnOjklroeOAKvIbA2ouU77DlUVbjfgJM3jPY3YM93+fzMZFVEVhW10DIlcLT4hYHtcB
	mBMzyCMEYJJFp5fibbQdqL0tCrkqiQEfYWexcbSLihFcpvSzcmq11RXyI69v7S0HH0gZgow/i9Z
	hbm3OcZxOgp1MVQlvyAXtAoS//noI6f7cyhUMslLf80V/Ix4LYBGWuguW88zYITL/FwRJ2Tc5fK
	T56JsJkZhyHoAJ+VlMliBhUmHkzbIZXKai8qZROI71HSnuDAjMNhnFUq+oCtHCktuRSxoZNqYo+
	ivrSWek1Lk7Q3NQer8U8W8O5B8eo3cKY6AcxZPVSL3+Fq5kM9PASY9+AklcegGL/U5TKSpU4TC5
	TIERncuvrSecY/oC27b/7T1vLsGpajjnhw4lTna7jbTuudmBc28096F9AI2RjqInV6ZkVHKtHOi
	sQzEgxu0ts4aKRt2ZqBlG5aJV55SERZdLM/h7xBxJXsIba6VnVXwQFYKPS5FF6lItpbX/EQKZjj
	iJLs3AoVLyA==
X-Received: by 2002:a05:6000:2dc7:b0:4a7:35af:c83c with SMTP id ffacd0b85a97d-4f00dc04f6fmr5165557f8f.43.1797956489679;
        Tue, 22 Dec 2026 08:21:29 -0800 (PST)
Received: from [192.168.1.3] (p5b2b4a5a.dip0.t-ipconnect.de. [91.43.74.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ddb8cb2sm378852f8f.28.2026.12.22.08.21.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 08:21:29 -0800 (PST)
Message-ID: <c74d0ad7-3be8-4612-948f-305afc1337af@googlemail.com>
Date: Tue, 22 Dec 2026 17:21:28 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH] drm/ast: Fix the DVO and RAMDAC enable writes in POST
Content-Language: de-DE
To: =?UTF-8?B?VHJ1bmcgTMOq?= <8@tle.id.au>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Jocelyn Falempe <jfalempe@redhat.com>, Dave Airlie <airlied@redhat.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261222133045.18532-1-8@tle.id.au>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261222133045.18532-1-8@tle.id.au>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 22.12.2026 um 14:30 schrieb Trung LÃª:
> Commit a9fb41b5def8 ("drm/ast: Clear preserved bits from register output
> value") made __ast_write8_i_masked() clear the bits of the output value
> that are within preserve_mask. Before it, the value was OR-ed into the
> register as a whole, and seven callers depend on that: their value lies
> within the mask they pass, so they have not changed the register since.
> 
> - VGACRA3 is written with a mask of 0xcf and a value of 0x80 to enable
>    the DVO, in ast_2000_post(), ast_2100_post(), ast_2300_post(),
>    ast_2500_post() and ast_init_dvo(). Bit 7, the DVO enable, keeps its
>    old value.
> - VGACRB6 is written with a mask of 0xff to enable the RAMDAC, in
>    ast_2000_set_def_ext_reg() and ast_2300_set_def_ext_reg(). The mask
>    preserves all of the register.
> 
> Pass masks that do not cover the bits to set. For VGACRA3 this is 0x4f,
> which sets bit 7 and clears bits 5 and 4 as the code did before, and as
> xf86-video-ast does with the same mask and value ("enable DVO,
> single-edge"). For VGACRB6 it is the inverse of the value.
> 
> The writes are part of POST. The driver runs it at probe if VGA is not
> enabled, at every probe of an AST2600 with ASTDP, and at every resume.
> Nothing else in the driver sets the DVO enable, so a SIL164 transmitter,
> or a DP501 with embedded firmware, is expected to get no signal after
> POST. ast_2000_post() and ast_2100_post() can only reach the write at
> resume: the chips they serve only detect a SIL164 when POST is not
> needed at probe.
> 
> Tested on a Raptor Blackbird (AST2500, configured from the device
> tree). VGA was disabled and the bits were cleared before loading the
> driver, to make it run POST, and the registers were read back after it
> had set a mode:
> 
>                           VGACRA3   VGACRB6 & 0x24
>    v7.4                     0x08         0x00
>    v7.4 with this patch     0x88         0x24
> 
> With __ast_write8_i_masked() as it was before a9fb41b5def8, VGACRA3 is
> 0x88 as well.
> 
> This covers ast_2500_post() and ast_2300_set_def_ext_reg(); the other
> five writes are changed in the same way and are not tested. The
> Blackbird's transmitter is an IT66121, for which the driver does not
> enable the DVO, so the VGACRA3 values are from a driver changed to
> select AST_TX_SIL164 for the test. The VGACRB6 values need no such
> change. The effect on a display has not been observed: no machine with
> a SIL164 was available.
> 
> Fixes: a9fb41b5def8 ("drm/ast: Clear preserved bits from register output value")
> Cc: <stable@vger.kernel.org> # v6.12+
> Signed-off-by: Trung Lê <8@tle.id.au>
> ---
>   drivers/gpu/drm/ast/ast_2000.c  | 4 ++--
>   drivers/gpu/drm/ast/ast_2100.c  | 2 +-
>   drivers/gpu/drm/ast/ast_2300.c  | 4 ++--
>   drivers/gpu/drm/ast/ast_2500.c  | 2 +-
>   drivers/gpu/drm/ast/ast_dp501.c | 2 +-
>   5 files changed, 7 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/gpu/drm/ast/ast_2000.c b/drivers/gpu/drm/ast/ast_2000.c
> index 4cf951b3533d..9ba7a26c94ed 100644
> --- a/drivers/gpu/drm/ast/ast_2000.c
> +++ b/drivers/gpu/drm/ast/ast_2000.c
> @@ -65,7 +65,7 @@ void ast_2000_set_def_ext_reg(struct ast_device *ast)
>   
>   	/* Enable RAMDAC for A1 */
>   	reg = 0x04;
> -	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xb6, 0xff, reg);
> +	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xb6, (u8)~reg, reg);
>   }
>   
>   static const struct ast_dramstruct ast2000_dram_table_data[] = {
> @@ -139,7 +139,7 @@ int ast_2000_post(struct ast_device *ast)
>   	} else {
>   		if (ast->tx_chip == AST_TX_SIL164) {
>   			/* Enable DVO */
> -			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0xcf, 0x80);
> +			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0x4f, 0x80);
>   		}
>   	}
>   
> diff --git a/drivers/gpu/drm/ast/ast_2100.c b/drivers/gpu/drm/ast/ast_2100.c
> index 5cf8ad9c3446..6c73aecdc541 100644
> --- a/drivers/gpu/drm/ast/ast_2100.c
> +++ b/drivers/gpu/drm/ast/ast_2100.c
> @@ -385,7 +385,7 @@ int ast_2100_post(struct ast_device *ast)
>   	} else {
>   		if (ast->tx_chip == AST_TX_SIL164) {
>   			/* Enable DVO */
> -			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0xcf, 0x80);
> +			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0x4f, 0x80);
>   		}
>   	}
>   
> diff --git a/drivers/gpu/drm/ast/ast_2300.c b/drivers/gpu/drm/ast/ast_2300.c
> index cbeac6990c27..1fcfd5be5ad9 100644
> --- a/drivers/gpu/drm/ast/ast_2300.c
> +++ b/drivers/gpu/drm/ast/ast_2300.c
> @@ -69,7 +69,7 @@ void ast_2300_set_def_ext_reg(struct ast_device *ast)
>   	/* Enable RAMDAC for A1 */
>   	reg = 0x04;
>   	reg |= 0x20;
> -	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xb6, 0xff, reg);
> +	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xb6, (u8)~reg, reg);
>   }
>   
>   /* AST 2300 DRAM settings */
> @@ -1320,7 +1320,7 @@ int ast_2300_post(struct ast_device *ast)
>   	} else {
>   		if (ast->tx_chip == AST_TX_SIL164) {
>   			/* Enable DVO */
> -			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0xcf, 0x80);
> +			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0x4f, 0x80);
>   		}
>   	}
>   
> diff --git a/drivers/gpu/drm/ast/ast_2500.c b/drivers/gpu/drm/ast/ast_2500.c
> index 03a67ec9684b..bafa31c0960d 100644
> --- a/drivers/gpu/drm/ast/ast_2500.c
> +++ b/drivers/gpu/drm/ast/ast_2500.c
> @@ -566,7 +566,7 @@ int ast_2500_post(struct ast_device *ast)
>   	} else {
>   		if (ast->tx_chip == AST_TX_SIL164) {
>   			/* Enable DVO */
> -			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0xcf, 0x80);
> +			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0x4f, 0x80);
>   		}
>   	}
>   
> diff --git a/drivers/gpu/drm/ast/ast_dp501.c b/drivers/gpu/drm/ast/ast_dp501.c
> index 6d6ccfad1415..beb373c3e13a 100644
> --- a/drivers/gpu/drm/ast/ast_dp501.c
> +++ b/drivers/gpu/drm/ast/ast_dp501.c
> @@ -408,7 +408,7 @@ static bool ast_init_dvo(struct ast_device *ast)
>   	ast_moutdwm(ast, AST_REG_SCU02C, scu02c);
>   
>   	/* Init VGA DVO Settings */
> -	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0xcf, 0x80);
> +	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0x4f, 0x80);
>   	return true;
>   }
>   
> 
> base-commit: 56077dbc85d0f998062d59b2ae44ca01bcfbe7d4


I applied the patch on top of 7.4, built and boot-tested it, and I did not find any regressions on my system (2-socket 
Ivy Bridge Xeon E5-2697v2 server, Asus Z9PE-D16 server mainboard with an onboard ASpeed AST2300 VGA chip with 16MB VRAM 
and Asus ASMB6 BMC).

Working fine.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


[    0.000000] Linux version 7.4.0+ (root@linus.localdomain) (gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for 
Debian) 2.44) #1 SMP PREEMPT_DYNAMIC Tue Dec 22 16:39:29 CET 2026
[    0.000000] Command line: BOOT_IMAGE=/boot/vmlinuz-7.4.0+ root=UUID=3842ebdd-e37f-4e4e-afd4-d7eb79b41984 ro quiet 
intel_iommu=on iommu=pt vfio-pci.ids=10de:1201,10de:0e0c

...

[   86.016072] ast 0000:0a:00.0: vgaarb: deactivate vga console
[   86.017656] ast 0000:0a:00.0: Using P2A bridge for configuration
[   86.017659] ast 0000:0a:00.0: AST 2300 detected
[   86.017721] ast 0000:0a:00.0: [drm] Using analog VGA
[   86.018017] ast 0000:0a:00.0: [drm] Registered 1 planes with drm panic
[   86.030368] [drm] Initialized ast 0.1.0 for 0000:0a:00.0 on minor 0
[   86.195022] fbcon: astdrmfb (fb0) is primary device
[   86.290785] ast 0000:0a:00.0: [drm] fb0: astdrmfb frame buffer device



Beste Grüße,
Peter Schneider

-- 
Climb the mountain not to plant your flag, but to embrace the challenge,
enjoy the air and behold the view. Climb it so you can see the world,
not so the world can see you.                    -- David McCullough Jr.

OpenPGP:  0xA3828BD796CCE11A8CADE8866E3A92C92C3FF244
Download: https://www.peters-netzplatz.de/download/pschneider1968_pub.asc
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@googlemail.com
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@gmail.com
