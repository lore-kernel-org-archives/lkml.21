Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622971;
	b=qH8D2qwFjFRYdsfLTwvo8TCXXS1yol7G1B9IcpF5J9zm100pB5xHWO7sKtGgsr+2FB5w
	 WLCL44e3DXQSil7wk0juUFGOBLL1hq1N6GXCZoBf/s4OwOO18KgohgH+mIy/cR6+TSLP4
	 FNrFKhgXwd3dFFw+2sgmvK8Pbs3o9st7tYFvoEtCKGo0aw3k4pt5Cwi/t3u/XC9orSeYc
	 KIN5fo8zWT0nOWfIT8tMvQ8RQoRTBXrDoeZFNYg9ayNmIKkG4dMjRsH+kmQdd70/0JTt0
	 ECiMD6WJ1z/9AgVGp7BsKc9odFfZAOG1qBHsd+4vP5jGPuAAatfy6gcu9uIBPkhzoqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+RU4zQE70iN6p7iJG2xK6uqD19VbkE0udiPxszn0lqE=;
	b=vAHSWePealH0E/V3IDon6fhMASc6+SH7rqnBdFwEhuw+2YC9McZ0FL518Ip8P1s3H4NC
	 iYDU2qkU3JJFQG3++zpUW+NFl91Idj3LDVKsb6wcUg2aiSRyVIvR8w7UP2au6DX3Dfbn4
	 l2Z7SXZZ6GjdyEVJBG+bbE68uqtHiu80jnSog2FaBp9pcm22+OYnNex+Lj6V4HPZpIJpz
	 CH6dV1OjRIaO5YKVPqk9iu5kPbS2BPsWAbZieT9w/qH9DaYtCwqFUrYCshwM8BipbOXaL
	 dZfjqz14iGk9naaysCFVqwaFH6hS1no8AFN+St29RUDzOS8piNDUa+eV0ybtD7JDTSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=fGS+Tzyh;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5921D606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5921D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=fGS+Tzyh
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce3ecf37de5so1738695a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:42:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797622971; x=1798227771; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+RU4zQE70iN6p7iJG2xK6uqD19VbkE0udiPxszn0lqE=;
        b=fGS+TzyhMB/mH6k7RI64dYEz8F4i2+EFTQ1CnN2Gyu6AA+XruOHLQMyBjD/oRzHHTd
         T8Ktj+cvqp+2adz7AzDfk0xLZxP56RThnSgI9x3N9G6Fs5a/63EZfxbc2QYmGJer2ffu
         qzd9BeOGcZxCKqZugaSWsmNKMgtBnQdPixVeE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622971; x=1798227771;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+RU4zQE70iN6p7iJG2xK6uqD19VbkE0udiPxszn0lqE=;
        b=Dp+5H1pH7jsHYDBvetL+LsCBdEJjwI1pGyiHua4hdNXUicjbHwxSE2N4YMrC5RMeon
         ul6HaNCI1JaGPbYamflcVK2Cn7ouaYsMP/nyHlFgm4oH5aLg2KkGp4xoPw6ow4R2WDO5
         MAE1farK4JD5Eg6/JlUcOgxguVYWLIEUoZ7mr0mlvwuEq31Shr3CEhajyW3cFXiF5xH8
         YGcURddOaD7xJdMvswcOFphltVwmloxCxgsmxZlQHmgHvsDdOIyivB/NgSVYWbIalG3F
         AfHPseRq98x7i7QB2CnslxgKB4mloEVRdRqxr0TH2UUl8QIwa6Xsygv7mxHmpvXPm0Ch
         1iGw==
X-Forwarded-Encrypted: i=1; AL+hErH/MNqzlc2ySH3o1P6pY8SU7/4Mal01d9Wm08popyKgN4cGKQeB8XCPWlzjJpjihIhdgzTtgFeDNwjHhSE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSCm+JYmUXXJKlVas6n8fTxaD8PkwjZjkp4HyatlsVBKxTHed/
	vIXuqs4UE3hWICkZxe0DwwGny6y5x7I4fBgTC7jXTfaEk8bL+RimPeJsQEvtWaX5SfQVOhbNj7e
	A13I=
X-Gm-Gg: AZFdTZeEebczWXVmnM8+K7dzFxbhMn1JmEMihpGXr0gF1hjym0l7vHYblBJNoY1RH/d
	NlbU8cjNLol5S/24dxsj7xAKEvL74C+tPJCH+bG/UC/fGesnZQIEwBEejiSkIhL45oaiYxof9gq
	IF4++bEl0T8XVhV4BbQ6E9DFMSfUqkPknCVeKck8E5JrKLe0aTk0yPppr9pgcwtcPb7eMLDW0XN
	uKwV28gCK9TISiWsLKnC5pWf2xbYqYv1GPVxSr+OUqUge+mbGjMI4ewIx75RV/+XjbXZBbnn4+c
	W9yBrdyEt/KU0jhD2dGsgrA3XO5B77gXIjQeV/CNN89Z45JVWnhflA5DpyqsFTtPLANstlUuHzv
	mpLU6X4pgYAX9xUrC/3hzXObASy6X1SB9diwKDLDvS0kamMRTsoWN5A/1h49cqZIbsGvz76q/Rq
	7cEjXZDy80qxFAB8ZbPoC+tE9YHbUdNe5lyiLTptPO+U2ekx1+kao8UolJFu9RMm7KO0pBg7X7w
	1nLsuPVAi/eKzB/lV/2x9kCZJ4aZzIASyAHrLq1VboI/tx9YvDcvyCypbqPqerlJezetUIgwTKp
	rdudNU6lQ1WEHQpT1FY5iQUa7uZkTE8Hs33mD5H+hb9HIWuGoqyEMppZ3it3Zho7xL4j9iEfhLC
	AUS5lXPtWZ/U=
X-Received: by 2002:a17:90b:53cb:b0:3b8:b73b:732e with SMTP id 98e67ed59e1d1-3b96fff27f0mr5869587a91.51.1797622970632;
        Fri, 18 Dec 2026 11:42:50 -0800 (PST)
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com. [74.125.82.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a9a72c6dsm395005a91.11.2026.12.18.11.42.49
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 11:42:49 -0800 (PST)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2667591c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:42:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE9s2+Ungnv9R37j4WU1QLHZ9knbduWYNZraXORDayxsN2z1oRKRkM5HJJK9OawtXx7M59a5PpuQbdtbyI=@vger.kernel.org
X-Received: by 2002:a05:701a:cc14:20b0:1b7:78c9:68c5 with SMTP id
 a92af1059eb24-1bbfdb9320bmr5650235c88.0.1797622968236; Fri, 18 Dec 2026
 11:42:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118223746.2251358-1-rrangel@chromium.org> <1797489673.d383a71ab1149b26@kernel.org>
In-Reply-To: <1797489673.d383a71ab1149b26@kernel.org>
From: Raul Rangel <rrangel@chromium.org>
Date: Fri, 18 Dec 2026 12:42:36 -0700
X-Gmail-Original-Message-ID: <CAHQZ30CaweHaEiwsHGgn3O4o9nVcEp0bKiPOOQz8P5gKfOzkMg@mail.gmail.com>
X-Gm-Features: Aa3M54pYhlA3pclIwl77VMKUkNzTfFUUb8aMz2ELo7rJAe1MbOnmVqtlkMOyQlw
Message-ID: <CAHQZ30CaweHaEiwsHGgn3O4o9nVcEp0bKiPOOQz8P5gKfOzkMg@mail.gmail.com>
Subject: Re: [PATCH 0/2] pstore/ram: Fix error-pointer cleanup and region
 bounds check wrap
To: Kees Cook <kees@kernel.org>
Cc: Tony Luck <tony.luck@intel.com>, "Guilherme G . Piccoli" <gpiccoli@igalia.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 12:31=E2=80=AFPM Kees Cook <kees@kernel.org> wrote:
>
> On Wed, Nov 18, 2026 at 03:37:44PM -0700, Raul E Rangel wrote:
> >   1. Clear *prz when persistent_ram_new() returns an ERR_PTR in
> >      ramoops_init_prz() so the fail_init teardown path does not pass an
> >      error pointer to persistent_ram_free().
>
> Sorry for the slow reply! Andrea Parri got there first: this one is in
> mainline already, as commit 70fec428c8452 ("pstore: don't leave an ERR_PT=
R
> in the ramoops zone pointer").

No rush :)

>
> >   2. Check remaining region space ahead of the record_size division in
> >      ramoops_init_przs(), and subtract from cxt->size instead of adding
> >      to *paddr [...]
>
> This one still applies and looks right to me, so I'm going to take it.

Thank you for reviewing. I'm sure you are all getting flooded with
patches these days.

>
> Thanks!
>
> -Kees
>
> --
> Kees Cook
