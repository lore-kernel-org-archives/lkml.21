Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046593;
	b=cUv0i8ja3PiszCCe/RSpvndiINoK8ZH/WaaQxxmauJWkuEngoRHloD9he4d4I/GG8Dmf
	 jTlu8dd0YgdSEIZ+DY64E37eyoPdkfGb69VUiUnx6qf5I5+T5a1lIs4ZxyPpTEEpTW12E
	 5bcn2BW4ehjKhdQzOEN9khrHk6iYhPy12ZAYDOj7DYEglKilvlhZvZmI+cNW1TS5OnCis
	 LiYPKKY6FKzemx9J39CPHs95/00wB9pNWxmpuUUiVG9DXj+9w61DoP3KpDCNTrtgVVXDl
	 f/XI5VFt1sDJwaFISVvEZE9gP1OOhTUaVh4AvrZ+DkKL/owkyTShakIWaxX9wKSZLrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=ftw3QP6v5nheN8IkNbK2x4eajCjIDzeaMKo7f6ekF3A=;
	b=Zl9bhw+6qkFpBnYiy+JbXW5DnyG6zPxQrUbdTKfLzvZI7Xt/HpG3EwJGKBB3hS5qeLo1
	 RI7Q7sb4o+6nyNlLsrYIhDcFUKY8WQzLeZYuMG7/xVHVdA4SYjmeoM/9IzK+wk/ewD4kc
	 USEItoUx7H666TSswA868EE1Dh/rLqnmSmAQ0xTN80gfGxarJrCtafdE9232TMy4qNySg
	 DzGVMRs9LSlnlpaNLcAJWzDMPABEMgaIMj63Eis6toV5saBO4wkoSCZPkD11c+gh/1pFQ
	 LU7ajER1SLrSRaAM1eqrsZXBBhmz2ECu0VbadNM1AqMqSMHJjXZxFSdCsTLB8XqsjPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=h2sNF4S9;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8EB2606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8EB2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=h2sNF4S9
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso3895125a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:23:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798046591; x=1798651391; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ftw3QP6v5nheN8IkNbK2x4eajCjIDzeaMKo7f6ekF3A=;
        b=h2sNF4S968bbPee3bC6iao+y7wTkucXA13DbiBGlFjQgzKWlYc9A/zNdwLvSAvZwTB
         T7tK2SmiAJ7k+E2w9z43p9VSpNFs+eMv29WLsDSGj6yxELERsGgzLZIX3JZ6h5pYRWKX
         fnx5KqWm9hd+ww1oLA4GR8710GJV/92cQuNOY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046591; x=1798651391;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ftw3QP6v5nheN8IkNbK2x4eajCjIDzeaMKo7f6ekF3A=;
        b=yfKHA1BjQC64zrXXyqftQX+9uGj7pCst1lykJ9jwfumsrDo71fYu7akv/Jrt4syiMg
         KOEiyGIRQfnpk19Dg0WXoOtvJDgAm9M22zXC22aCAh3YTa1YFgXjDkZO0wUcAdcVSCNx
         CSlStxCstzFuVgQw5B5QXqhs9y/mMKAS8DT17w1Xll2DR5MS4FW2g6NvpPyXueO8osGq
         z1DqTpvRkZzsNvLrIJZms9liRtTndJb1gTc3SfDnY58F+MnnpCkuS9VK0Ftt4ovMukd+
         R+LmGmpfVkwhYtXBwosWERjogtTvIoySf2oJBy8GV4OHyI0oSd8Z55U7ZDoop5IMGDxp
         DaJg==
X-Gm-Message-State: AB4q+uH30pnGU3osxpzX9yrimGaR+DoMpEC4Mlwwkzcb2yeJGF5X/OCH
	xKu5SjSCiOBWd5PGTTc/mobSK1Iu6bl7tvHfcHZK5vLngKwfyZOknO/14sQmfHKO/6T55FYEPFl
	xvz2LCWc=
X-Gm-Gg: AZFdTZc+kSjZYhwDcGo0IEBGEjTYWiMX0H9oHH+uC4wC272rlCLNIcy3OrciVpuw7kV
	BQTqtEez7Bfu1Fm5HPqOXkJiejYujbGjj0mrXJ2KndKrVmtVnJQrqqnjH5ln9dkG+FdqCzfwpNF
	Axfz6mi//PeOU8hF+pOb0Ly67PyQa7gMWoqDWzdsT+tMowu8cSraacUMTTLXR9kbr4iHYHx++iP
	DkwJN/17pCELew283N0Cgp5r7VXdd+PwZhQut1oc5Ro7j3X7lWG4FnC+I8iZU5NjPQV+5m+HQbs
	IRB3cOGrV6oZwDlf2LGSvIpQP+KywUXwKgrzGhh95ZbR+72zQyKQP+oq39CykB4SEQEVvKNeaZP
	sS0V/3BgMWjr68xWmNPe6gZiax/q5JRVKpfaPPzCzDoIZd1dPXfOGij+qv6Xk4VJ+sDCp+9pNCQ
	0Op4UbcM5Q6pHd1QuJyFBOMQYxTrEekk36u2Gwgrvu3/cf0HKLy2E075Xxzda0Fr2ayXegrsJ9F
	MlnlJFYYrCylVjQ3r3IPnxG1Z1/UV20jALerzUKyHU6ZD8dZCymXO1WXUQeaGDhl78C7v/fB0Yt
	HDhovGTjTyjN+sB0cSVPDVK39u9QrRiX8QUOiAxAVUSUVRK4plqqS4gHPTilCmSt7uJ0vO2KbN5
	dXvQPi4AYFCojMymiZ3AXp2FE
X-Received: by 2002:a17:907:2d22:b0:c59:d735:95a6 with SMTP id a640c23a62f3a-c59ea7f8421mr460251666b.10.1798046591194;
        Wed, 23 Dec 2026 09:23:11 -0800 (PST)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com. [209.85.218.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440391sm346909166b.3.2026.12.23.09.23.10
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 09:23:10 -0800 (PST)
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c56c8410f28so413956466b.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:23:10 -0800 (PST)
X-Received: by 2002:a17:907:9d11:b0:c59:ec12:fd8f with SMTP id
 a640c23a62f3a-c59ec12fef0mr413429066b.26.1798046590406; Wed, 23 Dec 2026
 09:23:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223123538.GH13269@kernel.org>
In-Reply-To: <20261223123538.GH13269@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 23 Dec 2026 09:22:54 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjsM7qN=TU6TwTwhzyXwkVkCC2L3KJeC-MXJiLKvsTLhA@mail.gmail.com>
X-Gm-Features: Aa3M54p0Y9F8GHI2_sBNH0KEvZjWltYTbg7zwt0IpWMeK5RQ_EBZDkv-_WbGAHg
Message-ID: <CAHk-=wjsM7qN=TU6TwTwhzyXwkVkCC2L3KJeC-MXJiLKvsTLhA@mail.gmail.com>
Subject: Re: [GIT PULL] Backlight for v7.5
To: Lee Jones <lee@kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Daniel Thompson <danielt@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Wed, 23 Dec 2026 at 04:35, Lee Jones <lee@kernel.org> wrote:
>
> Good afternoon Linus,
>
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
>
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
>
> are available in the Git repository at:
>
>   backlight-next-7.5

Not only don't you actually list the repository, when I look at the
one I know you use, that tag doesn't actually exist.

This is true of all three pull requests of yours.

Please re-do this properly.

            Linus
