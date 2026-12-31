Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798738880;
	b=aTLNJB6Rz3yNSqvIS+SRZdOCZrQbePlR9yf0pVSuuaRKT0lNSiq5bcPmO033vTlgh2Xr
	 qXIY46ydyVx645ZjJELk9kIQp3xYj5vj5PHM6nYuahR3yrybBITOduCinrIbWtQEw5Wir
	 Zvzw6A7ImV2CKUz82Rmu5vd2IYz5R0UIZ+8CQYLd3kThEm+mwHozOnNYRAHMEMvqHxVwL
	 mugri08+mvBFYtSshNDIgxpFxyqmg/p+FcXN8JJpi1hZTBMOuk8i+YfKwJh50adCBsw1u
	 2LkrwIajXggFAIekRV83g7cHpuFH7sqiRu1f7XqOudJgxPQXak89Me6MQ1yOKWM88Qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fvw1RcCnGgLTQe7qytTKuGnLneJ2sjsWKlT5K49kvwg=;
	b=TElRJTYBvb5J8ZJZ2cWe7lt/RwzQ8JPrsmR0R6wzrSLZV1yW/OT4kiMipeImpMywj9sE
	 DZKt9FK6m9uOSZmLaMJLoPnz7eRnPCdPHFITJiqj1fEFSvkNI1JhYLi2RW+nWX2SyI/Hv
	 7S8/u5jETkWwV3otqdkTi3uzZ20IoCg3MxjnROdK0+8/bRsdULbd+ZNOWnh+E9PrK5R7C
	 qyhGt+z1Rfrz1wRIkcs9kLCXPCQNKfwKGojnegCBVbLj2qRuQH9EiNJ/oMj5wvFYjP5iP
	 xP9xeN4h/0iDbdIqcdvMIdk20PqM889mA0Yml4FsD1S6DfyvNRG0WkWJRm+hIGA74lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xPo4wWJi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7BC606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 17:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D7BC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xPo4wWJi
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6e37784cd88so261432a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:41:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798738879; cv=none;
        d=google.com; s=arc-20260327;
        b=RQvDaCAW0M9sCupkduGHlvEl+X7PSAoPYM/jcZ7eUGqSkvPAxdtGxXwUXh0mFP1ctm
         LQoHxpGcHRwfL9c2Mal5YPgkQPZluG81V4w2FUCvhrLBLLPWxm8rj9DNNHKKOghAqvrc
         EvO3QvG8J6knBQtxSbO9Gn9tn2dWs81p/9UdsH8vX40mpIiZG1BPE+d1ziaUvSV3ADY8
         KO4S0OC+Jb6fXUMpZetVUHOIPN3bIyn7RYTdGk7L5ngrx6cn4kLgEgQP/r2jmlvBvcBi
         B3CswcVV20LfllGoabu3tVNBlSC10TDfZByPEM4NwXBBff5Z46zXyK44K2FNnqT36Hvl
         ak2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fvw1RcCnGgLTQe7qytTKuGnLneJ2sjsWKlT5K49kvwg=;
        fh=imqBfxKqJqOHwvnSLvwenPXpVvOrMIF5ma3mKkFHTr8=;
        b=B2287UI+XH1CKlqTciwo/xZvfDW/eSJIwPB6Ej/PmSYpCbCEHeq3yWru2QCVUwXYyu
         quokIUv53vEXfYfmKlh5n8oX5XTT0uWyRkY3srtsajc9CknEgf2uLSARW7oidpD95EWD
         /cjLG9CU4eHgHf21EF75VUNZTtWNSSzS5CeORX/XXvM/1SxsHxwhrCyI3Rl4AWh4jPLY
         515yFNZqQd/HQzdSZ8JM6dgvieRx7ZxX+JjnamTsFdmloe4AGPNw10zNclipYn52acMg
         QlxmjoIuh6GoXYidhcZv0gPKsz51KfbovjKqzL3M07jpBAuwZs5tqqw0Xaz4sS3vVSj9
         IjCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798738879; x=1799343679; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fvw1RcCnGgLTQe7qytTKuGnLneJ2sjsWKlT5K49kvwg=;
        b=xPo4wWJiFnzTOsju+G5zEluQGF3sJ43lS/QAIMpBeRkLKfGzl+a5uA08gu49KrhBVC
         5YNPi26QNUss0V0hET0wWjGDGwIG5/t5QQJsdd/F3XxGWXQHw1wVr3YJ4CVEuWM2gq7G
         eHLUCK+azgMw6IZaP88x3MNBytthMYLiGt0LsVxpqFKQWyd2QHuJhqwJDCL+QYHdgl8R
         ZbMSJ1I6Dtumaf2b6GlCXQZzjmP0j/x7Nv06iS7DPdy7/H3AYfq5pTYN8XGFaNIJxMVq
         eTDcrkVHE0CoNp7s74gwRB4UbDZQ2GAkA4GO1RySsw3nmZboLiLKrb5qSeIMKSMMXIt0
         Up8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798738879; x=1799343679;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fvw1RcCnGgLTQe7qytTKuGnLneJ2sjsWKlT5K49kvwg=;
        b=zUb6+d24X4MQRzHAYkMlURorSn25s/jetlycL4WVw0jIE9yboHpnGOxvJHkYpepp8C
         DgRzzrkc1wU6V0TCkURXazhqcTFebs+LPvenSo3FF0MvdTGkd3W0EmxTVTHuRmRiX/Gn
         5gYrW3bnwwYxNfrOHkWOAQSkLZ4ZDSijPSZ+AUQVk3pEMR8MgZr6VuvDzVCdda1kwsBQ
         hz6cQ1WPVvFsGRcJjoUp3ICIjv4RBVY+PplFr9dqG+FzAickipbpIgeScl/yWqwZZDHi
         +OouQpemogeTgfxxdTiim5A7Tm3ojTD1yY/Kr4u3Zjg1Ju2rWNPBa/6cazcATIpOLd7V
         E0qQ==
X-Forwarded-Encrypted: i=1; AL+hErFwdVSpCe8jgN/FnhN8FgoDIroGSNX8mTNA0+mfktfPfLwpgryQhPPnG/hYEpeYn64UAJm0JAvSoRB4tw8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgF3x6FWpGMmMsIsX2UvKYEp2Z0zu2yEWYdYhw0PnChFR7hE6c
	LHXggKA85+0cumogdMT2jlPTHTBozb4k+MaaeaMWHMMpR26lalxsJnYTSX6qf5azUS4zOUG5Iz8
	Ia3fBdOrWJ/ODt6TpqErJR5DCiEWVEZY=
X-Gm-Gg: AZFdTZcS6jw1Ush7/o6RSuHaHI8ZBqthpt7lR6mLzJJTAzDm4KoetZgUJfMFnsRevCy
	+/2AHp5Vx1nPtxbVHqsBU1bkwa7vrGmpAw9oOJEV338z7WrhEhF/pfINxhRifkQz+lEb88xzWrD
	XvvkmfKxpPcc/HwjJDnBVZfMbC1pg6Ob/FxSorOgUwwe26DEdKlDwL5TTQd9XGcriE4Wk8CTnF3
	nAXcVkxKVtlyTEMJ1VaQx8TE80PGZhR3XOn4GS51YopNz6UOiJG3X5hJkuerX2ec519CUQtXFqa
	V1GroGDpIBTGl/nn7pIA3svIRoahs/KmEEydj+m1GDOfLoJWlIKopHpcnGnXXWGfuGxrN23AvoE
	F7ItdYNrtjcQzdjowk4C8qHlF4X1gXMpGLtepjdlfxEWlob7DcWOk7/nsw6N9jjtw609sNpXmqB
	mdh/MxWYUZqLuJYh0eF7ENEIOY5g7/Zlv3EoerK4QueYIkmHeDIKfx1J9N6gEmM0Q=
X-Received: by 2002:a05:6402:3511:b0:6d4:6896:c6cf with SMTP id
 4fb4d7f45d1cf-6d46896c99fmr13327138a12.18.1798738878636; Thu, 31 Dec 2026
 09:41:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231222258.78200-1-muhammad.bilal@linux.dev>
In-Reply-To: <20261231222258.78200-1-muhammad.bilal@linux.dev>
From: Muhammad Bilal <meatuni001@gmail.com>
Date: Fri, 1 Jan 2027 03:25:07 +0500
X-Gm-Features: Aa3M54pSVWqvW8uyhM9rD13IHOlFW2bJ6c_MaVg6ezudvFzZ0UYJvKP6Z4naWrk
Message-ID: <CADqcGBnQ1VuWm1RNKHG4x=M5+HQKHTJsLFf33ddzTRDurDK0rw@mail.gmail.com>
Subject: Re: [PATCH] MAINTAINERS, mailmap: update Muhammad Bilal's email address
To: Muhammad Bilal <muhammad.bilal@linux.dev>
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com, jorge.lopez2@hp.com, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 10:39=E2=80=AFPM Muhammad Bilal
<muhammad.bilal@linux.dev> wrote:
>
> I now use my linux.dev address for kernel work. Update the HP BIOSCFG
> entry and map the old address to the new one.

Acked-by: Muhammad Bilal <meatuni001@gmail.com>
