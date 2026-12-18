Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621393;
	b=qsNFFE0B7l112Z5Xa7TJvhAnFqns9ROVlX8FasAZOk+fzRHALJ0spDOQoviRINXRuVj+
	 BSHWeOy0Z/HPrb3kzdNXvSVTj9stXUMSOr4YBIxYEGqQbs2kznmmjB8fkngKtY2h+/wy0
	 xsiB00ivYDaKS8qIkFfdnI3CR6Mr5/bH3LXcGkF1SZWIkPIRmXzvSvLP7NQqv6QPHzai0
	 QW4I6XdDvcTL/HMd7w2wa0dkM4Sw2DCDkKBiyp0MAPQRNKhwBZojcvJgartte2ipwOHfy
	 mSdM4JCfK89L82zWu/xclsCs97io+vRzHY84TZtiuiyyyA8aeyV2B7ChDqUtikmuE0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CrhFqS0M5bOresk/pc/oRSc0e1UToS178uzGdHvr2OY=;
	b=hOA8vnqelz5cJmpZCHGBI0Mmp2cxywDtDnW/W7HSDxi9OWjCkAspHnKbkR0oWc/uxhNq
	 9oMqwt2SKgVH8Tlwemxnob/RS9S2x5LnqORimiPHs+QOe0KQTY8/RSAlkkeqYIIBohWJY
	 X9Ah8YMUnnIiT8p5UYMjYEXzN58m+ETczwyPGb401KpijMWJppOLwWXVZxMVtMS0B5SyR
	 XPnWtDCuJwJif8CU2VLUeWHXuDN7EbLMb960JTgFekpRiffe/Xc7Lkk8gKOBkFP2C9/5M
	 HjNGwKKZGWCYHbvn+1/latWvF2Ut4o57Z8HIH7120W9q8Zrg3XNwxCWxkNZ0kXV9/AQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="JXQ2pO/h";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B87606A33B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53B87606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JXQ2pO/h
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55eba406428so25708431cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:16:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621392; cv=none;
        d=google.com; s=arc-20260327;
        b=LR3e0UaOkdSlijn4V0fcYsf5wNwE3ovc5MpgBUJk95KA8YvaKllvCVmUSDRp6jbcSj
         SmBo0iWkRdTYHX25HGAM1LOFekiV6mmzAZoDpDpJ8YYy9FJlV+B87DpUQUtV6fGiebl6
         TjKorgbbfpLjXFpfuUj9kyu9iixVL5hx+nQWWEdLOPMPlzblKmlX9++nSm8capl8e15F
         R4uXuhi/ujXoB2ieR4ZR9znqjikzjvbl96SI6dnmHkPk/OSxlP4xRgc5L9lGaVttpG3y
         7Em8eWnKoxDwLOo1gyc5I60Vhl6HhxMC8ddQIeWBsaOg5yFBcPYxcu/gYKl3UH/Kh1os
         fhrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=CrhFqS0M5bOresk/pc/oRSc0e1UToS178uzGdHvr2OY=;
        fh=MaemrBGYY14Ep66JnX7VWNoJW1k0y+f3pkZ8lZueYfA=;
        b=iJ8OLxz7tytJaPOhUhE6bAcFDAOjvzTsZobN61HE7xVp/1mvr/aHK6TlrV7d50ZQI/
         l37W1JqKOFLofvcHbwx4bI//f3dRoIab43O/ymR0llXC5LxZ1YMHaElAxSPqT5Hq+bGT
         a2Hh1KQHGiphagOKhsy9Xea5dyt8hRnH3cSzGTvD3H5zI1ySSXpu5X2xJ0/X3jd/sGGi
         FCjCbkqUbQDBOxOIuHXPqYG8BI/07b7l5KyaFG80BcaBl0vMLTNltRyPssYGr3jA+GTI
         2S0HdFHm7LFBHIn+I7cL20fze4ruKTMwxhrEh62iXfFDmZNPgNfIWWu34S2PfkYi0kaM
         L+nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621392; x=1798226192; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CrhFqS0M5bOresk/pc/oRSc0e1UToS178uzGdHvr2OY=;
        b=JXQ2pO/hRTrLWuET8jtQwRLdNYPfhMtegjixmcADdVMyIT4mcy2lko7XlgpWqf1tWR
         ipVC72Jgn1gCzcY/zu24qzJpm0xsRGHeV16iYII/CWp4DHzXHnB7RIO/dx96Zaxh/fNe
         e6zZrEjj0QVP7YpPkGQN9cZJkXgSyDTRylzlHhWkIEQnqrPwhx2fkvQBKhH+H8wpcBhx
         UQvyWY0ahtrXWxPznGf/Zb506WW2gj6ziEUVbgOCCiUFGsplcfZR/6c+0GTCb4t//Dbw
         Gw3GixmHFiSUMraN5iv58f/YPfPCZ9Wt7tgbv9/2QWd0Or779vf4i3Ro040iLsiZ//t8
         hxVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621392; x=1798226192;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CrhFqS0M5bOresk/pc/oRSc0e1UToS178uzGdHvr2OY=;
        b=dCUqt5AKjgqQ91fK666+p18568OfUv8wShrWdIS0srqHhx2n0PYiSM7G7ZLjpdkBWN
         EcnzvlI5yhJyn5DIpzHwXNkcQ9/6ou2M/CrOAoQuVCCAXQyiZ4Puh+DGHYs67riblagv
         4V3OkMk4jSRmReDV8p4m2nFJzo4otoOPlvRz1stFxkjHR2ffAgX/2JlGquuUEObyr0AT
         PQkT92ExaEPG922Y4MboC1Rw0kzfwBgzZzzq1a4ghsDOdRVbYpNRYJ6mlCSNhHoJopRL
         vTIe2h61P5bVzJs9mdWkYor82SxHuFtyOHdPYRPsXOm/z2YuuhLracg5uKCxf9tMRtKp
         eOjg==
X-Forwarded-Encrypted: i=1; AL+hErHs58RA9lxyIdDCSP6X3BWAygPGD2VIR+EC7BE9WsuwSUofWrLT0zvPMIxtUxRwNcPQiAZVPOZlRV3sjqM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnM5msgBGN0vt1RGIr7bleiZRnjbMfLs3GDlHeDkGIBLLTZKJ6
	aOFWTkF7AsyO1fzsc79x3oaQJ5c76RC6iuJxD7WLWKX9NkwVz8egMl/zu04r0fCOH8cozXBfet5
	xH9XaENspt8/Unhtpcpvb6mKUN01IKD4xScvp/AwB
X-Gm-Gg: AZFdTZftUnYejq8ZtOfBiK6mZ7rCmKUJ6C9VsnnR4Se6qRB1UGpfE3PsQBf2A/U5T5k
	fJmrFXZpClq+eygXOvr0nyrPRwv85DJsrxU5owOkiKMOAAqXV5o1QOvvjzfXFF3ywpUSnGs5bZc
	lI8Jsm2S1efDcpv0K5s38QUjdLS5/alN85WwZdzuAgacZjkiK3WRCU7DT9opo2A/b2l7br7e778
	b3hKiWBHpnq7LnZlg3U2fy7fx+htrTpJm/6oQp3q/GXMT6Utw1uLSeeF/SvfgaT2JOjIbLOCG5o
	UVmDWDWzjyYKjU580ieEuEWrjfcTpOmAO9M6TviW6T1fK8yLDuvQSwjDXfRbl+DjpZTog2FaEF0
	cQ03gx80gd36HP43iIBmUVD7mfugAc3E1hRy3x5f9ouwleXKkkASXP4bOxxzR56mcm4U4sm7V7V
	pmc+ZOcev7IZ2PPo65xpLOQQRUok5z+wg=
X-Received: by 2002:ac8:6904:0:b0:560:24a8:e14a with SMTP id
 d75a77b69052e-56050aa18a1mr94321481cf.27.1797621391686; Fri, 18 Dec 2026
 11:16:31 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:30 -0800
In-Reply-To: <20261218-vkms-all-config-v8-14-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-14-009c1c59b71a@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:16:30 -0800
X-Gm-Features: Aa3M54pbKcRoJ_FY57vpBb4UkwdxiIi-69aoPRzz7-5x-LFpZxy-hlrl3dR_i-A
Message-ID: <CAC0gqY6FA7cg3pgOEOpPjF1O08gMjd37B9Y3+jStMGspuJrVfg@mail.gmail.com>
Subject: Re: [PATCH v8 14/42] drm/vkms: Use enabled/disabled instead of 1/0
 for debug
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Melissa Wen <melissa.srw@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
	Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
	Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>, 
	=?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Kory Maincent <kory.maincent@bootlin.com>, 
	sebastian.wick@redhat.com, victoria@system76.com, 
	thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev, 
	=?UTF-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito@redhat.com>
Content-Type: text/plain; charset="UTF-8"

Hi Louis,

On Fri, Dec 18, 2026 at 19:28:03 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Subject: [PATCH v8 14/42] drm/vkms: Use enabled/disabled instead of 1/0 for debug

After rebase, vkms_config.c already uses str_enabled_disabled(), so this
patch only adds `#include <linux/string_choices.h>`. Could you retitle it
to reflect adding the missing header include, or squash it?

Thanks,
Mark
