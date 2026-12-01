Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163019;
	b=s00DmByU1tiHPsD50R/sZYU06rorC5aVQY4dI2ZOCgoWUAuOFI46B6C8WsbNZw+zDQac
	 FGTdyTCeGSV1Qxmxpa4ORSUxmt48IGXf2PZPikHTE9bIBa5cqOSUVzNm2s3g+7LdybzhD
	 of8E+eaF2HuKNP+goj77/6m3flffccA9b9wlMcBxXy1h79os5MyKuMGsGg31f++ziKPC3
	 R05ezMMoieCNTmXnhT7o2PQLPmFYsRJNAdLHSKhWkNa33y/qIWnzT3daOyw0INeDPZZtO
	 7I6jF6m6vkP2Cg1tUkQczyIsoGg8ICDErEOMXWVGiZguCSX5yPBpBJGlsZJiDhvp+gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=4R6gUEKx7ulRCWksY8hEGjP7NzQtwEI3VKJ24QM1i1A=;
	b=PMczx57w1vCIPVxOKK4XDNqcioXNIG6ZYn2cKkvjWAt6Di8SXRHplMNCveG8n07KitlZ
	 Y4rpVfl4JbHgEZ18pTeUpTyhIXRJ8GNQILom+Teg0nGuYXOS6BnxKC3q8NMg5pARb6CBX
	 fMURETjLmMyHVP+OdHpYpjKQDUv6FdsMEGU50lnaIq4ov8QtmRzCYBz5NAU/u+QqeuV1h
	 6FoLaln83HFCIuifOr7lMbK81n3pQhrTD1d+slOlpuIBxzsZF8xj8WLqcvFu+iXvdGRlY
	 FltnEJqHxYXAY9HLvCTY0ovvy1pAfAR++IEG+U1u7KY6Aq15TzVHo+PswFclHm1XwUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ex1BEtKk;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E85B606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E85B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ex1BEtKk
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6650486c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:10:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796163018; x=1796767818; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4R6gUEKx7ulRCWksY8hEGjP7NzQtwEI3VKJ24QM1i1A=;
        b=Ex1BEtKkE5AOdCQlQYdSXXyAH4u/pxWQE3aWn2Fpl/FDJzrJkziUK1iW4J5mTG9xWM
         X7buiY+0pXQbrAKZ8kOs5RmubbKyGY13GE0aZyLGi3Yiz5qnnr4WyMYjRWqOj/Grbtyz
         AdId9R5SXSP+4BKYk6LQ+OyJ8f3+YVvXkyd26tTTAzvep4JvngE2cQ5Km14wjUAtXYsq
         MVeKw6StMcdCwid+3TGwpY3jwoKr0GK0PnaQt3apbtO53zQMMVus5T5TsXjEn5h4x+Rh
         OaIyar4BAoAcvVXtyQPccPr2YrusPXiigqDUb9CdTrkdr4sRbqsvSUbUDIfRR2qdZW4f
         qPSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163018; x=1796767818;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4R6gUEKx7ulRCWksY8hEGjP7NzQtwEI3VKJ24QM1i1A=;
        b=xbBfvEr9MWf8rQJ77o3t4rjQgOMaRYNvJX5vUd5f/+f79us+jiBsJGebWBPqjICPWg
         rjPMld9qzdDJPvlVvYyrtLnQBn2zzzVcT8W8bBWW159YUV40pAocvcGVQ3saGIg22v0T
         Vr4Zpz2ECqo/VoPmCL0gQQKvFvUDy9t19l4EJTUirHBKnNZ5HT0ObAjqcphUUdFMic8y
         Fp4eiiPcu1fcOkbCq/u04K4YicOv0AH1TSG3FxgQfnKSnHThyylL1e1sfivV2/yAc3ze
         w7GGvKHopnu7R1chl8MB8f1GoAzmYSjzSMxk19+NMTcd9izbEMi02Ir70GqiRukdzGHM
         J61g==
X-Forwarded-Encrypted: i=1; AL+hErH1O1s3P7UvWuRgu7jRkDHgaMs3hjYnbOnKy5RvroiL6BFI2u45gyIdQD4FXTxL1NIk2kWB3dQs8d8QM+c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aR45/t2QWMQRWjeoIPbVNEuw2mURYVpn9qz2Fh4oNRqysspD6
	TTP+vhQUHQhd60AW1dH8qVqYF1B0aHW4U5fuJn+7z5teUAt9r8saJ1KB
X-Gm-Gg: AZFdTZeKwa6E9eGUVTIxgBP1DNeASCE+/VVk/dCHsIBSfgIK9fTM+cVloAOES+6Jf0k
	PUIUmnSbM7+onJkDUBKpCSrWEtAKwvO5V3IML476aQcLPMxeUkMZzjYLA0Hb3dq/b+Ux0aXo4vI
	S0QMtUfEuhJQlKzPhGRhgjqG179ljdkYKOwZtga3+4QcirZVFZ05KKM0DVuBf0wW0S46na7zpff
	EiJTiCJxjeX/1RfU+y9DTjN5XYEh9ar7gTD4tYlD+NRjCsC6yD+0ExeqQCoFIc6JcsounOPITLA
	qKM+r1IdR7gKP9eJYTwLFm5xaO0uQOzxRiJ6lgyVGnxYJdhtQkd4PzQQDCFrGMcLzqFXMAjQ0Qw
	+zEdqbwuDII2ci0/189zANPfxhwKmydQBGCPJzxY1ea5xSR4PYppoEnMcMnX83wh2FyUeTNo97L
	hA6TXLW9opyvdkvno2rxK3sd7q1/hZSCY0qpHull1Qv6B9lMXT+EGCBQhb/xt3DCGr/zYY6WroJ
	7DyzV3eVkYheYldMW8SkupdnoPylaoVKQAh7rQKBGcRHE2C9pD80if2Ff793DaQwdXCg9+XeVoP
	hrrIpobmIgineoOqvrEA+8IVOLSbh8OPUySpvsFSgTd0jf6C05RJ/pklTRXc5RcT+MfB
X-Received: by 2002:a05:7300:a986:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-386c6e458eamr30965261eec.3.1796163017858;
        Tue, 01 Dec 2026 14:10:17 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2b2:524a:9b40:57c6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm48425085eec.4.2026.12.01.14.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:10:17 -0800 (PST)
Date: Tue, 01 Dec 2026 14:10:16 -0800
Message-ID: <99f5d4890e592841187d73efeb7f4fa5@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: "Steffen A. Mork" <linux-dev@morknet.de>
Cc: linux-input@vger.kernel.org,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-m68k@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] input: amikbd: fix scancode to key code conversion
In-Reply-To: <20261201164021.1170152-1-linux-dev@morknet.de>
References: <20261201164021.1170152-1-linux-dev@morknet.de>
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

Hi Steffen,

On Tue, Dec 01, 2026 at 05:40:21PM +0100, Steffen A. Mork wrote:
> Previously the amikbd.c driver passed raw Amiga keyboard scancodes via
> input_report_key(). As a result incorrect key codes were transmitted to
> libinput and the input event framework, while a remapping was
> simultaneously being performed for the VT console via
> amikbd_init_console_keymaps().
>
> This patch corrects the transmission of these scancodes by ensuring that
> the proper Linux key codes are passed to input_report_key() instead.
> Consequently, the remapping for the console is no longer necessary.
>
> The Atari keyboard driver atakbd.c served as a reference for implementing
> this fix.
>
> Tested-by: Steffen A. Mork <linux-dev@morknet.de> # native Amiga 2000
> Tested-by: Steffen A. Mork <linux-dev@morknet.de> # FS-UAE virtual Amiga 3000
> Fixes: 5fa28ea42f28 ("[PATCH] m68k: restore amikbd compatibility with 2.4")
> Signed-off-by: Steffen A. Mork <linux-dev@morknet.de>

Commit 5fa28ea42f28 was an intentional change in 2006 to keep 2.4 Amiga
console keymaps working, and Roman Zippel pushed back against switching
to standard Linux keycodes when this came up again in 2007:

https://lore.kernel.org/r/d120d5000705031217h64db0644qb1e8bc8d8af6e78c@mail.gmail.com

It has been the driver's behavior for 20 years now and changing it will
break setups still using existing Amiga keymaps. Unless Geert wants this
change, we should leave the driver alone.

Thanks.

-- 
Dmitry
