Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.164
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798830622;
	b=zT2Su0eiJJBsETvnffFPVHSK1RbnrFneQT8uGBMSiKADDndIq9NXuEWz4hiBQEnEYQ/i
	 9lVtzIMDLjLc9S+LiuYD19JOIV3adtZjDwb2D8XCsybLRBu4OxO7spagaV55rxI14cZ7P
	 f5yWqA8YT28N3Jy3awIA0H6cLHJAhkrCaVbim8/Diiqs4B/wiTID98UlX4uh8wCEgpL0m
	 bsZuetlBxA5R6zpKn3jnCHRWl3988kSchWUT1HdeK9bNerco/T6bgPEKgx6HO/NIh6DWw
	 AD7xtAAzfISO9JFjwtkKJgLlSGA9Msqb8SOU188HVx0w53gmd6RAj5FAQvCvfmV8kUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798830622;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=AhwU4XipoqCVDZbvXUwAb6QaWrTm2N6oduDP0wIVu+E=;
	b=k/VOjr6FLoLx6TaQV4pX4fwqGO8UATNYVwYkZP8IOkZtQ2yl2A8NBXE1lZYNxBpAv8La
	 AkR+OiLuwobmC9wuTrVorqNcOIN3IHzyQ/8FZzHf6N6Fvi26wiaHHTXBHKsyxS3w3aaoq
	 LLCAQBggUEpNOruwjBiECgMKBBHNxqETL4ixxQ/f1WB3SosVX3z7qfYalXZPNdqaNjaku
	 TGXdlujIpYatTNvxiZisvfUbsgwcHH8QXynrK+dvnI6Ghe/+RVneCrcr5l+F2G/45hs2i
	 j1QNTPnOn6bNHyRHPu1dGs06R2kgdLxdCMcNKR7++hgMx/URP3JHMkA7CqAZv5VsrTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=DYDKtL0c;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=lueB+bhs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.164
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4A8606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 19:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D4A8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=DYDKtL0c;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=lueB+bhs
ARC-Seal: i=1; a=rsa-sha256; t=1798830613; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=VHYSqKqhPREVmyzNkcQH2MDan452ErtN+1MHTtrUNhx2gsfkoG4WEJ6a0mi6/VSxSt
    1wB8Zsbe6PJAR9QFOe9KaX7RRhl2Zk9qZfDFjJY65OBZhuzRSlz9jvW4Yuai4L1tEcVT
    4ZbHcIGdVNNA5XXXsYd08SqcpV/gwxyHncHEk9UzHv7GTVDB47meNBwQ4s8hO+BDet1e
    oKksebJXNUE7AIvhIehLZcHHtRzwOEmhQE/F9g43WF1TtiID42i9oUnA9WnEw/rOZPOv
    1FH3lvokSk7MAIr/iPAT65ZT2474heojiZxoWM5Joa6ClfpYKCWQptsdLwTKW6GIaRRy
    j+CQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1798830613;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=AhwU4XipoqCVDZbvXUwAb6QaWrTm2N6oduDP0wIVu+E=;
    b=SadgkUpMQseqX+AjPodadvj1Nl1WCby9lz0UX+/hKRW4dJ0e6CqzEz1hN+17jPcLjP
    U5F0bNZDrgFUMbNl+uxLVBSjPvRNHpWzDXJ/gpPwd+0GOtOW1jmbZ3mcPPDz94ogy4ae
    MG3FK5wFmyM9GChRfETHb6qNUknGwO1vZctgzCVLd253f0HP8U7TAAjA5p8N+FqcQxaV
    eK2RTJVkLdLEQaXuEtJhXmVpxhmnIs9HYLr6yu0mXWsd/KIFMtPBp1IewOJtXw52Q3lN
    ylc7wGeSfF3R8E2ux22JAQ2bf+TDBATBIIK3/5NykXC1OpKh3t+IxltIxuh2nuv7Uhka
    kU2Q==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798830613;
    s=strato-dkim-0002; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=AhwU4XipoqCVDZbvXUwAb6QaWrTm2N6oduDP0wIVu+E=;
    b=DYDKtL0cyIi8qdGniWs18FuSi7yY+nMT4WCKfcsSSTPazKR3hBuDQZoydEJroubHUy
    8wyiC6/YWgtHPmoYBMUtztttd0H1iflCiGPsaXJMWUJBXrbD6HiEJvrdraIejt+KIkgM
    U84NsYQysOB93D010HRJN/m0pmgTDmFKYSqmlSGs/0aEUEqWlIAUcvVNs/KYdQaZKLX3
    /oqYHt4pCYRnKS1AYP2xeuKFo9gUFnvdg2HcL2UuDJFg88VcOSTr12WbYwbRNWDjBRzW
    YAb+ylwFHyk9rj2zGPaYkJNBvN5NuyKHtj22+iHZ38XwYk7BTPBWkiOo8BofNkAqQtdy
    233g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798830613;
    s=strato-dkim-0003; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=AhwU4XipoqCVDZbvXUwAb6QaWrTm2N6oduDP0wIVu+E=;
    b=lueB+bhsBx4dciMOJ6+4VB6OSHn6HYkPF8CWlfxcYUZ6z2vXkmDahoW2MobeCotAS+
    2CAq3p9l0+RbNu+F1fDQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [IPV6:2a00:6020:4a38:6810::989]
    by smtp.strato.de (RZmta 55.6.9 AUTH)
    with ESMTPSA id K2124d301JADchZ
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Fri, 1 Jan 2027 20:10:13 +0100 (CET)
Message-ID: <f5345a4e-39be-47fd-9fce-5a785b5498dd@hartkopp.net>
Date: Fri, 1 Jan 2027 20:10:04 +0100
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
Subject: Re: [PATCH] Revert "drm/amd/display: Enable Replay timing sync by
 default"
To: amd-gfx@lists.freedesktop.org
Cc: ray.wu@amd.com, alexander.deucher@amd.com, regressions@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20270101190707.4299-1-socketcan@hartkopp.net>
Content-Language: en-US
From: Oliver Hartkopp <socketcan@hartkopp.net>
In-Reply-To: <20270101190707.4299-1-socketcan@hartkopp.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Missed the regzbot tag ...

#regzbot introduced: b0b4928e1b28

Best regards,
Oliver

On 01.01.27 20:07, Oliver Hartkopp wrote:
> This reverts commit b0b4928e1b282017be0bb7049768d078d01e7816.
> 
> Since this commit, an ASUS Vivobook 18 (Ryzen 7 260 / Radeon 780M)
> freezes shortly after the XFCE4 desktop starts and has to be powered
> off:
> 
>    Workqueue: amdgpu_dm_irq dm_irq_work_func [amdgpu]
>    RIP: 0010:dmub_replay_enable+0xea/0x100 [amdgpu]
>     edp_set_replay_allow_active+0x169/0x1a0 [amdgpu]
>     dp_handle_hpd_rx_irq+0x4e7/0x720 [amdgpu]
>     handle_hpd_rx_irq+0xed/0x3b0 [amdgpu]
> 
> Disabling PSR and Replay with amdgpu.dcdebugmask=0x410 avoids the
> freeze. v7.4 and f2ff61f518c3, the mainline parent of the drm merge
> 361e242db296, are stable without it. Reverting this commit makes the
> machine stable again without the parameter.
> 
> Fixes: b0b4928e1b28 ("drm/amd/display: Enable Replay timing sync by default")
> Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
> ---
> Panel: AUO B180UAN01.2 (model 0xa3b2), 48-144 Hz
> DMUB firmware: 0x08006500
> Tested with the revert on AC power only.
> 
> Possibly related, same laptop model and DMUB firmware but a BOE panel:
> https://gitlab.freedesktop.org/drm/amd/-/issues/6175
> 
>   drivers/gpu/drm/amd/display/modules/power/power_replay.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/amd/display/modules/power/power_replay.c b/drivers/gpu/drm/amd/display/modules/power/power_replay.c
> index 6b1955ff2109..8e2fab1db13c 100644
> --- a/drivers/gpu/drm/amd/display/modules/power/power_replay.c
> +++ b/drivers/gpu/drm/amd/display/modules/power/power_replay.c
> @@ -160,11 +160,11 @@ static bool mod_power_update_replay_active_status(unsigned int active_replay_eve
>   
>   	*coasting_vtotal = link->replay_settings.coasting_vtotal_table[PR_COASTING_TYPE_NOM];
>   	ASSERT(link->replay_settings.frame_skip_number_table[PR_COASTING_TYPE_NOM] <= 0xFFFF);
>   	*frame_skip_number = (uint16_t)link->replay_settings.frame_skip_number_table[PR_COASTING_TYPE_NOM];
>   
> -	link->replay_settings.config.replay_timing_sync_supported = true;
> +	link->replay_settings.config.replay_timing_sync_supported = false;
>   
>   	*is_full_screen_video = false;
>   
>   	*is_ultra_sleep_mode = false;
>   

