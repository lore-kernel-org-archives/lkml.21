Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798532117;
	b=MkxDqKg3M9jd3gCkVlXrnTyS3ECoLIlKOThkIFTtwWDh4aeXxi1/uX5OILxrUGMFPm5H
	 7pmk+TnXAktLhK2LkjzNX7lgqhL2IzXxj2VaU8hu3qebxJmM2S1JjQIUT1CSSrXsZ8fkJ
	 bIZ/uninIhakFKuujil0l00hLhTOnkEY8fA7NzyV7d+m8O64VzicY6cmKpU4OoGD6m0bO
	 eMajvHhqpoPh7vBsOeuGzS4vdzu6WCEhQLFDLpbX6rwKC9jFAiVnIPGXV6hmFYmDwfIuv
	 0RdBJcPXRGwqax25qxMGI+Ee3HqqBRars7zU8q5wbVnTCWstoZLCBvCct9b+q/vCOjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=jW9SI88pse3Gz2b8NC/IWPYljCkgvko/7bNs/9mUjzM=;
	b=kV8gf/T0sfNfoj2CcmiBT9mU+ELRr9wCdkAfLyuAO4+MXM7O1iu5jHTIAjYFX+tDfWGn
	 9V9LsAQLSDwtl3UWlSjq1ulK6vOT4+puQ+Mu5eWtbIf/NJKDj5PTLI5DiDuK+6rgSzGCj
	 JUpKSzUWerE8hHAnHLbExBRt3k0fBWrLeKOIBkjcHrmol0ffIr4NE63PX7w+fmtkrTNcC
	 hh6gIyGjGliYKuA9Wpz1eu57AecNqNQnVofh+eAtbAvRg0c0TtQAtQij9NT02Yx5vR3d8
	 bnGftN14poM6YJLmagbyY7Cw0m7ZgDbIvvI5z14n2tEJbA8453X1MTHu3hQj1ef5X0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sxccwHxO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0187606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0187606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sxccwHxO
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7dd924f6485so1596409137.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:15:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798532115; cv=none;
        d=google.com; s=arc-20260327;
        b=dNR9AL685LtQTxHoOvBjHtIhAiV6Bn8IyT2NMNCm+DGpJNTDvzjT6shCxf3W5NttqK
         cpE7lYF5OpGexKYXlU3M20/mQ/2u+ux5Lo75BMewX7aomQIPR4WwexgVq65hmU9jfTFv
         uX9KqHvnGLK839rmPTGQ+v7jgnP9KOQfz7ob2rz5ALKajPHarBC622LxPmtBBFLbsz26
         094VYI2JpYVwxVkgdz6Wr7gZcrmjQ1BNVTAHc+K8UNkC3pQatMZ3jtkgmXwJGLD/BgPP
         oHKj79gPZQAUNv73dcts4jr9mYc3i1OtvFpJn9cttBHgjwulsWZVr74bpadZJvVQ3z/6
         QbIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=jW9SI88pse3Gz2b8NC/IWPYljCkgvko/7bNs/9mUjzM=;
        fh=BdivPWL+OokSMDT4ALVbg5NOs3PqbO0mUaP1hqGWlCs=;
        b=GSYy3WcZH1L5xJ59gF6FW4qlK8DFc7xRTdpJntE5R+aHNRi4jUiiCTwPH/e6OK/LOm
         c9BZOD6+c64TYmxB3IQ5k77KrAFgbF4ZGJ6YB90MBPCX3uUZfVzbnC6Jce7FJGMRoRho
         +0l2nUWZRwxHrj2rNnaCbNk1cTOBT5k1aNqq4oRWU01kKeaIsUB6Jb1it2ZChn76eq9S
         FlWMAgITsphWOP4451XtTaWmWmShA8lpNIoZrvbfGRc8avmH0UP9yvY5sXXsuHekwLF0
         ElHpHbEufQW/3QnWOwVFD4DM2q//7C/uIl4vI2lCHYDin8TwAOUUIbo+UWMCNwhGlzVG
         agCQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798532115; x=1799136915; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jW9SI88pse3Gz2b8NC/IWPYljCkgvko/7bNs/9mUjzM=;
        b=sxccwHxONP+FLykzuCURgjkLlxtdXh1T/nfdmri5AAKqYWLF3yvQD9JGVWkjf4PsEq
         OcTH2L/hLc7qut0JvAQtHE/qtCpigd4xIEl7FTUYMr5iP1E32LD+z+LXnZ0YD3XgZBTs
         Afcuo4aKTwaZeBvfBtQHGn8U0/3D2/AxmUOv/R6REyHeomDhEvRUsCfsDodGbuElqOJm
         +wCAgefWxgWvSPNw9u1QW08S3nW/8SFuFypClLtsKqMbhQEqKyAuKucqU5sGDxZ7Ro80
         80CSURJLlf8cTGCbNVS1ROnEI6uRwOJgfEJPq2A7ZB2Pk5jq4QdKtNjt14kIfUtTbXpf
         B5tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798532115; x=1799136915;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jW9SI88pse3Gz2b8NC/IWPYljCkgvko/7bNs/9mUjzM=;
        b=LKvvLWb44sO0Otu9TN0GcXNxXe144CxHJdv0kIVKuEo0xxWxdkvi8DuNoa7JHTLYpF
         JBOOkq4JGAAPACpvRWL1CoZFL/Gr/rGdNWvCO+ApDECRsIOsel63R4Rthwz9Em+ywuGU
         7M9sm0IQbmYXZG200kYcITO3NzjkI6EfKSOuaJC15eRYx72mBklPbJxgS1EbXOOIlpu9
         FN3S6uZ+sSj8YtyjbHud36gyMQoOFuQIa//bVvQSlVJCBDWi92ou8DSgqHyW4BF27HkE
         A0JZ5RyWxc2bSltLC74yaYFAyS8YqgF13cAtS/fdrSTC4Wi/pXxKCV/P+YSvKvK3Oa4U
         AxPw==
X-Forwarded-Encrypted: i=1; AL+hErGyM9JgfCOmMBXzD0SwzoCbiH2QfHVSc+j+Napxvp1OGwmcyfuUnB12MoVJrRgbqtEvo6L26dy4i9zjVsU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEizIe+5KS7SZynN29WAwrM0FgXnNB4wfaCxHJivUxXUqWKHTxi
	769Vr3s1Lmd31Hp0CAIihpBY+3WjaieFV8h4ZqfdQCb7ByK6fyihKiuGfcHnk9v1+AbtrmQIrOM
	1m/dEJPQwcsuHDN+FXbiWAXrvcBdAXkI=
X-Gm-Gg: AZFdTZf0bC1LsRvujaRBCH6Tia4ZNVHl/nZFBR0Yt4LHleycMLcAvyRGdNQgom4lAAw
	7nJC3mf5t5hMFfzMN7e7nFEK4IOa4ZeBB0rWFHigqKHhqDQfQUxCfaBPn2e8ht1+sYlelGYroYz
	yio0YdboywY3qzJ6vC5+J2PG3xK4wO8M0+X4+fmALvZZ8ioXzD22RxDd61AsAHu/aOh4x2aPquZ
	Mohp/g471PPbCYn8yXk8txwWOs0V3CSutAXD/oR/o1I53dg2gZ5tNdL7PZFVmTn5tKVPv5deASw
	67Dj/iNL5wuBeqMmLQhiPn6SwRt7DNwA2u8zDEBktiKoTb14IuHbK9SqJx7E8zCervtWf1Y3DFx
	rzu+vp7LVrvbO9wOefmOPpAdxLVR3jmaQVr/EnGzZUuMIJnt1bPxcDChoH0HsvfV/eGKdi87zYn
	8xk7IgCWrY4Zki0BR9JnlAZR1NyVx7MXNe5VWDL6QUycz6D509QVbdoQ8g/yh7rhjkim9cFM/2T
	DZynB5SnD1cfBYwI9jYCPowCg==
X-Received: by 2002:a05:6102:148a:b0:7cc:118e:7bfe with SMTP id
 ada2fe7eead31-7ddc0010f49mr5698979137.19.1798532115558; Tue, 29 Dec 2026
 00:15:15 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 08:15:13 +0000
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 00:15:00 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 29 Dec 2026 00:14:59 -0800
In-Reply-To: <fc56cee6-63ab-498b-a586-5188bc856419@oss.qualcomm.com>
References: <20261221-perf-rcpufreq-static-supply-v2-1-7af1cc2ae89c@gmail.com> <fc56cee6-63ab-498b-a586-5188bc856419@oss.qualcomm.com>
From: Peder Bergan <peder.bergan@gmail.com>
Date: Tue, 29 Dec 2026 08:15:13 +0000
X-Gm-Features: Aa3M54pdO_rRuCAWZi_vrGm_5OsHUVGzWO3iuK_8hTmSdrFLxrtSHS08qNEraZk
Message-ID: <CAKHwh-GXNe3Az7OX-240VSw8Rk7nn7tfUCTK72nTL8cjpyhiLw@mail.gmail.com>
Subject: Re: [PATCH v2] cpufreq: rcpufreq_dt: Propagate supply allocation failures
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, linux-pm@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 23, 2026 at 10:25:03PM +0800, Zhongqiu Han wrote:
> Nit: maybe it would be better to split it into two lines.

Thanks for the review, Zhongqiu. If a v3 is needed for other reasons,
I'll put the CString conversion on its own line.

Cheers,
Peder
