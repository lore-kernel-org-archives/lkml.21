Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796103523;
	b=i4LlglsWiidvJJqekcravYFnhHPDC6aUzOwAwf7kPRLzoFzBRTp9lZ9Dkk1I4nS18TDb
	 Kk3clTG9Lncee119bWgCnzW2iBZI0XXpXRFf/KCQuGGgYn8KgLCO8Gy+YR+0SnrFViT8O
	 CNcHukHMh+W13qxY3iXPmIaQQBZblZByM1sZkL2aUacYULECshO1lw2vIGr2J4eZOmYFG
	 p1JrxaUPUsWaz7pLU3Ch3fcVdOyuTYxSaWDm8b1zi6fi5X0vQ36yzy+LIGSahEn5QN25Y
	 xVOFkxMB+0u+kU2+x5Glr8cGvtYQGTyBKbFx1RK0PRlCCs6FhVUWbvSrTnfoPxgeK9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PJnXiSISmrnXnnwVhguZm3HDZ/gnSwQlfi1VXAVhrgs=;
	b=5WuC2va9FV3dPVO3Cj1aZwGL2jts8/ZpK6Z0zD7a0npcPdFX1NBXEVPod41Aft6P1E42
	 jHfnGfEsKRn+e13Ob2SKZlTYfW6ijlK5Jx5gIze9FtfsNmRvNrvf7BwCD+eg2RKuwcrJZ
	 AesLnu9V2f1QMW1BPorjiLELRZKoeeNzyeu4X75rwTG6/qVIGh0zz//CEFMGlNa2E2Lfq
	 eyYTmouNuv+sLn/+dNj+ihoh6oZLhj8cI+ttQmsu6xlFPIXAgP5+Yrqq4eWcLIbP1nmIX
	 3uID4/vmtQlKwsWe2HTb4eiFYGsWBJWMkHAC5jeSH4NriLZjjZRVh9azQTP320P2jCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YglxnHCz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCFC606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 05:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BCFC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YglxnHCz
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c14b6ac47eso1214040e87.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:38:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796103521; cv=none;
        d=google.com; s=arc-20260327;
        b=KQl4bXlGhLEV4b+bESK0nqLJyeQOe+Q20v59Z9cpM3hveLlxw9q5NkzlM73Kb8dXpY
         N/WJr6VnvTq3i4ZgFT/6awTRGMRK4YqZPygNRf5kpG4F1DZzrJGbe/jC65CkWzwF6/h1
         indY+11ler3nJBKmd+mc+R/AqNSGdbf8GLWSka5Q+4Z5OSoniNHOlO2CV86/UDQrbmt0
         /3U234cuP58R6czeYK8sj+AW5XU/1jW6+uI2/Ra4oNyzA7h00+mUbTfv4BZIHAcc8kVv
         K8bdY+Y1k35TTGB1Ce4z9/sSc4L7Ju5HQp2H4BaOwgDwz1q5fHa9BzQqemI0M+XXAoIe
         ahwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PJnXiSISmrnXnnwVhguZm3HDZ/gnSwQlfi1VXAVhrgs=;
        fh=3qOFh2VZ/NGZJm+jqxT7W55Hxka+ZX/ty1apRhJGFSA=;
        b=JOMax8Rr37XqPwVwxRIXaI0oRxIEBY1u9hbBP4TxFWpl+2GS0qDJpvklSEHRnm00pR
         0Jrp0J8hdpvzIYQ4oJiuc4P3B0dsSCps9pFPX2P3N6QhmeyMOkvWKfGCp+9R00cj07XU
         TBqxqjr0Ja7Xk7QSz3W3SFEuc6j9QhN+mr9nMVzL5l1L4RoNehg/afpTyy3Jf3GIlPGr
         6Bpd9ZA65uUFEh7yEODet6T7O3bYyXniB6SebleTzXTjwQq/mnb+PQW5e1Syv3s9Z9sZ
         EMn1kP649q/Lcd9ZMzRPjcg+hRhbMI8dF3PAQbtZN2qntBpdZ741L7GXgB9FoGQTvgBL
         t2VA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796103521; x=1796708321; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PJnXiSISmrnXnnwVhguZm3HDZ/gnSwQlfi1VXAVhrgs=;
        b=YglxnHCzx6kWXQx7IerpJzi5s5hp5yJ2ah8v71VnCypgPOUqno6rRJYYdps4PoHWkT
         s3jGBXWz3BqwQUsOKoB8BDVFzVLgh2x307qwc1mXIGNQOPbu6GdnJN+UimaPKl62jzsM
         AIHch1eoymg9OfS7sdS8RjFWnnKllcA97fbKWYBc+I88jb1ph14+e3OKZ7yny+UIp0Aa
         k1o+f1kDe6kScmXVqZzBKPlYtM1FCWWSR8tUDPpAfVAC6mYBDPfRcWret8wpE0s/iMcU
         v5xzIBu9Z2FW7klTJOcMOAdjJuBXYjJXeB3seAV03IPIIH8BBNJmKtQia6Tjez9t4jiA
         gi8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796103521; x=1796708321;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PJnXiSISmrnXnnwVhguZm3HDZ/gnSwQlfi1VXAVhrgs=;
        b=f/VBQkSVxQNgnpB1n63q8k0GrKh+I6wxcpdkYSqpsLHEVkKccQ4y4DKiL98NggQkGa
         jbUaOVbc5l2VlCqSfw20IfT1Ovq7+xuh0/CV2Yz0oeQpYkh8cT8NivkH4sAHo1JNFLzw
         vYyptr14tc6ek623D70MLfT9ckIDA1pK0kstwmtw8R1/7s6sl7+MR0jrHxLEely58mHl
         9p5TL31nRk8MCkA3QPYpEtPNpCGamB28pGax6JIaftGswpVGGdFAPEecti6sk2UqCbdx
         gblK52zKmSnUIWC8lfSPL3gcgBPyvk4YfYzDaPIEuAwBCIV1kcngL5T8/qCIwBxANJGN
         PPeA==
X-Forwarded-Encrypted: i=1; AL+hErGci1ilbUcwT4y3OOY5rkTpyXP6A1kSX4vsejKnl69Y1SzdEWIzAgXQct5Sil21szVUIzFJBY64v1mzhqg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8y25hdCIVUQteTSF5pVgSu1RsVMRsSTPaAtd+HpGYkTY/kBxtc
	lAj7qhUNj3Odi26gnxItL/iWQ1rhWSumglHQ5tomag3n+CVZ4I+MEg7gH7ryQxGslcRdy++gS22
	t/HNEWJpuS+spvLgGzSu+0dAHi4bkvlc=
X-Gm-Gg: AZFdTZds0WETjGpFvaEQ/q9mZsu7atFzq5yQmMOho/Qu6kPGmmU6fpUcdnwe+o9lm/d
	Uw35WVs2R2c4N26iUk8X4CgJisWIkXGdqXiTwOdlxkqSTdbOE2nsc4Y7KFKui2KMCFnVZsM4RRG
	iblAY8XHA0dC4B5XQIlQAeGoocF6ie1JtxFKC4JcuEnyAhT7+KOD54Gh9FpdpGxYwioIpDOi4pt
	JpCYSYDtsS6Zq4NGp+fn5amnGauJdXJ98BnxkWNtWyqSUT6+NbocPhzfm1DfABQMXzw27RroGnj
	WMHOhcxPwWJgvPO3ipk0PlB2yaB6wYsaOFPVSzfHIpsSLl21hp6UysEFCVdBxZCkA0uIQCHtZ97
	MxMWZfQstQJlh8TUGycGdwYs6os1IwLGH/f3UxaZpZFsDJE0k0TuUAlZNUjwbTHtx83D+z/Sj3A
	I56hRyEYiYG+haJtOz6VnKeA8DzA5c65+IZ4y3w7tD
X-Received: by 2002:a05:6512:31d5:b0:5bf:f87e:3d25 with SMTP id
 2adb3069b0e04-5c1bc6b22b3mr13109791e87.2.1796103521322; Mon, 30 Nov 2026
 21:38:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130144132.619573-1-chenyou910331@gmail.com>
In-Reply-To: <20261130144132.619573-1-chenyou910331@gmail.com>
From: =?UTF-8?B?6JGJ5a645L2R?= <chenyou910331@gmail.com>
Date: Tue, 1 Dec 2026 13:38:29 +0800
X-Gm-Features: Aa3M54pC9KtWLDm1EDbtRSHU0cKZNRoZiqoAtOgiT4OHgBML3CxB_jNkuYee1c4
Message-ID: <CAKspUhKS8=PAEsDjjWeH9eyZ4vD1KYyS6vP_m6NpKTULtZfsRA@mail.gmail.com>
Subject: Re: [PATCH] usb: dwc2: Skip HCD PHY setup when a role switch is used
To: hminas@synopsys.com, gregkh@linuxfoundation.org
Cc: inochiama@gmail.com, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, sophgo@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Mon, Nov 30, 2026 at 02:59:03PM +0000, sashiko-bot@kernel.org wrote:
> - [High] usb: dwc2: missing Signed-off-by trailer in commit message
>   above tearline

Right. I wrote the notes for Inochi into the commit message itself, so
my Signed-off-by ended up below the "---" line and is dropped by git am.
I will fix this in v2.

> - [High] usb: dwc2: skipping HCD PHY setup in dwc2_hcd_init() without
>   DRD phy_set_mode()

This patch depends on Inochi's series [1]. Its patch 2/4 makes
dwc2_drd_init() and dwc2_drd_role_sw_set() call phy_set_mode().
Without that series, skipping the HCD PHY setup leaves the PHY mode
unset, so this patch must not be applied on its own. I only mentioned
the dependency below the "---" line. In v2, I will state it in the
commit message itself.

Greg, please do not apply this version.

Inochi, would you like to carry this patch in v2 of your series? That
would keep the dependency in one place. Otherwise, I will send v2 of
this patch on top of your v2 once it is out.

[1] https://lore.kernel.org/all/20261110070627.217946-1-inochiama@gmail.com/

Regards,
Chen-Yu
