Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164439;
	b=ZgRav+qpWv6G1jDa4WtcJFkAPh4XQA0BO5RYVC2r4018Vw2dZz+l02a+h+7J2hFP8lcu
	 ux1fRel8Xdial2ySVkR+3voG0ITDlWq+JkblSXpshVxl2GJmgavGbobnaQeiKgspfRN9E
	 T54mIqvvxa79QzH65pOq/vZ7QizNTbp76MmGocoUA9VxIbznrVFzjeXVlJ5qR6fLlGMjr
	 vr3XEUaKCf2tWaakQXneEfiFecl0bKpSJUe1izV/H876RnGEf81rTT4cK7ew/uTt9cC5c
	 fJGl+V4oy4yHTOF8WkMjJaRSIZ0XjAP6czfunO9kGZ5+fo/XGTnJscDzFk8RfaMO1PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164439;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=FqmEN0VZlMMf4QrdGrgfGYnIomg6lfH9KR9BopXN9sE=;
	b=mamNQ8uLtlDdglhKgJAt3KVLfz8s45cTGmMzKYDG2ub2X5+IZaRVHr+PfxxTj2yOSD3n
	 ajwXTT7PucAG88iasR1TchCAF5mqBE096dDgnaWxFLmlyx4p+9fNpf2HBCk1LlJaa0qaW
	 x9cUZZ/bt4GyL98efd+CWgLbIRGRhGAiPM24HVPQIXlRmZsgzLENZR+Yg4jv1TGpeQW+D
	 iE2jHF8gREqVAHsEBO19ZXng6NLIWdg5caKCE7VIItWuxHv85scNr1yhp+mwq1bgTYYHn
	 b5ZaoWclsDJOVM4MvH8Pd1JVuOni9mhcUxdTqlRmqtH8oiNp34mW2DS5xmufra5fIFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9332F606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9332F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f04ad2c46dso74033785ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:33:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164438; x=1796769238;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FqmEN0VZlMMf4QrdGrgfGYnIomg6lfH9KR9BopXN9sE=;
        b=0J6tq9Hddw0e7IeH2QQSnk1T/kc439CLSpMZ7P+Y3W7+61EuLKaN5UeG1jkIt+9GfT
         cBEEdzOvC1maKjqConDiWQD+dl22sV5OGiKy1mItinGhhsc3Fha4RGPHpbfI6zfpmO5O
         Z5O62oEi4tTuHrv2XdJ29Z/FjVeRv0qAi4/MOQMwt2y/SMiVI1Q9QAdS752xWMzE9U6y
         gXRr1jCjnErFILVvqiuQ4SLRnkxGRTmvYZjhWVap/phQSmG4jeeOVO1NjRyvSQ/1Zprb
         B7m/5TyTAP0w45SPx340OoMpcLXLcy6kys6Pj48+GMU64x/+hpGufst8askJQjaOGtvT
         PEaQ==
X-Forwarded-Encrypted: i=1; AL+hErGKZlR5yiatoF2r47r+7BeDo/YvvHAmnCVb5wQCjc4RbFhQweS4e8S7hocwvjhwcik1aftZiF9alvtWUGM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KAVdUvEe37GeV0n9coYZBsrF3nyqlV7y9gdWyuBJtmo9EhHlR
	zSDWSVNC6ZPghv6VQoP9LTDNBnyeS8FGultRykDKlZ36XTd5SLuQcJU/D2kcLfyM
X-Gm-Gg: AZFdTZcYVRidnHTGGV1xeZe2aSK1Bq8j0ljFXu3OGqVSC7mn1TrkYnlDcsCigLPlVXM
	mrtcih95H/3q0lgRFd3yGnGAI2GulI9EA15Z0bqDUHwXWyKrHFVEeYRjNEpNua5+C9quCtDXYlh
	qYpeexct6WiLw95UUVeU19YhQewOzV7KmgoXFzqt+NJOmsm7qaoJX99zXdWIbPZ6mgACOQV8NIG
	fd234h69j7vG8mSTbHQwnnesn3tB5SNDFPVcWvToy8Ij83gCipD2leWn0HJ7Lmm9hb1F+3Yd/9H
	3CquylLSlGIlNhIjJ+1cXC/CGKJviSkl191aUvegvb+RGX/4HfHY3UqRGIuj3/K4xdLczfuLnAU
	kqboVVYs4vs722vOKF9So4mivJY4+Ae+u1BYNorG6Yqn1cJzpBMtZ7F+McpEr7wo9frrBlOMuGa
	BiAn8LxD402DfSmsuNslEJ131wMsQhbpLNvEoMGP/w7puSYKq9Efs7rKqNz6e/k8aOwg4h+Y1kt
	hGCW9sAwc1NiNF+nUKaOMChjz7p5FBUPx+OIMm4lGq084WTROeGB1R6uiVzbEr5OxlahdOJlemK
	mWR9dJhfOWwSSvlYk7KQw+KhAxaRMURYjE4LNkLBdjWK8txSzS8JUmRjEpNS442PYT1GlsSztwD
	yVOs4klQuFeFJkzNMAO8JaSvpCXrcJPCzJU2FX6QZXFA=
X-Received: by 2002:a17:903:32ce:b0:2e9:7ff5:5459 with SMTP id d9443c01a7336-2f03f17d17amr436077905ad.15.1796164438503;
        Tue, 01 Dec 2026 14:33:58 -0800 (PST)
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com. [74.125.82.182])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f16e685d36sm11233005ad.48.2026.12.01.14.33.57
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 14:33:57 -0800 (PST)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386ab9ab619so18613289eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:33:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFJwc1DqegBO8bMtpPKTLstWAlyG1xfR/ZFf2LXeHD1Ot70XNwV3EsNpx3xs4TNws4xemajkN9/YZYbMss=@vger.kernel.org
X-Received: by 2002:a05:7300:ce11:b0:385:4608:5679 with SMTP id
 5a478bee46e88-3857141ad51mr39594745eec.40.1796164436883; Tue, 01 Dec 2026
 14:33:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-omap-mcbsp-tdm-slot-v3-0-f2ab4752fb03@telaak.dev>
 <20261130-omap-mcbsp-tdm-slot-v3-2-f2ab4752fb03@telaak.dev> <abcd4b07-d108-4c9f-ac63-42a5d2b4a544@bitmer.com>
In-Reply-To: <abcd4b07-d108-4c9f-ac63-42a5d2b4a544@bitmer.com>
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 1 Dec 2026 17:33:45 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ5X9eMj-BwVW52VQRkCY8-KgfVk+mKF03YHC2AHUdUEaw@mail.gmail.com>
X-Gm-Features: Aa3M54o5M8Vg1TovGF5dR42R-VsSMgQ6IUFQQ6JYjxk5ffmqloACNR1sob8wMI4
Message-ID: <CAPY4CJ5X9eMj-BwVW52VQRkCY8-KgfVk+mKF03YHC2AHUdUEaw@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] ASoC: ti: omap-mcbsp: Implement set_tdm_slot
To: Jarkko Nikula <jarkko.nikula@bitmer.com>
Cc: Sen Wang <sen@ti.com>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
	linux-omap@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jarkko,

On 12/1/26, Jarkko Nikula wrote:
> I think more cleaner would be to store clk_id in
> omap_mcbsp_dai_set_dai_sysclk() as omap1 is already validated there and
> no need to check these register bits here.

OK, in v4 I will store clk_id and check the fclk rate only for
OMAP_MCBSP_SYSCLK_CLKS_FCLK, which drops the OMAP1 test too.

> Is CLKXM | CLKRM test needed? Those should be set when the mcbsp->fmt
> has SND_SOC_DAIFMT_BP_FP?

set_dai_fmt() sets them, but set_dai_sysclk() with
OMAP_MCBSP_SYSCLK_CLKX_EXT or OMAP_MCBSP_SYSCLK_CLKR_EXT clears CLKXM or
CLKRM again to take the reference clock in on that pin. That direction's
bit clock is then the pin's clock rather than the divided SRG output, so
the slots can't size its frame. With clk_id stored, v4 will check for
those two IDs instead of the bits.

Thanks,
Joseph
