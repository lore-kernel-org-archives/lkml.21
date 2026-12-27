Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798357084;
	b=AMgR7G1fr2aPdA7cIgkl2nvXlptQ35jFYHQe6wPBMqdpGvBxkJYovYPquN1w6oGoaH3v
	 Je4WKSehr+ceCUvZ8/3ukt++lEY0kC2CbrS6kWWdUM3ezBXj2c+Udm4fUKiuPAyL0Ox11
	 EnfNlXaOzBSTQfhaZOX4HDDTqMWJkN0AjcJIbl//e1zenxAs1pOcuAocNr5kl/AIAiQ2u
	 PnsTxG+qjutDUzVX9bqQUDaMIrBTH4MJm41kDUryS9iataZjjNPtZSLr1JOIWKlqG9aTp
	 mcpPM8Olo1bpewJXpDKJVfSEMyWSJ+3vAUQ9WPBFXtoKhhuZVNDOQblcix5WePj70MA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798357084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8HioMGyWJG/Jk94zU8yexUOZoFyqp/WIHGyU3HyNvug=;
	b=LMoCSHcC0JIbhEWEOKbievCaKa8D44QqnyEnEJLjtN9JUrHUJwwoKITFjIjHivyFNBWe
	 XzC4uhpV2/w64DXUV3UAfxqaY1MWiFKzwTwPPpx2Bu7hy+fkZ/Txaju0YIpfS0VK50SKD
	 /VJofckC33IhOYVnPHiBWcAm3PD9JGNXLC8Y1HCCm1I2gtqke/80Y/G2dLKm9g1sUW9KV
	 CV3xLj9WPC3xNsM/r0Y9vi+7DTiTWFGqhb5OMQLgEz5pLMkgg6uF1DpR1jjI0wCAGQgRl
	 AsYS6fUPAAvccPO4qIn50cDgJGp0n0dIJ+i4/SrD+a+eJiAHonXbDPgd/WoBly8+j9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pDg5I0DK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79D9606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 07:38:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A79D9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pDg5I0DK
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-6821834c848so2948621d50.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 23:38:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798357082; cv=none;
        d=google.com; s=arc-20260327;
        b=eK2yV0oxAe5UaLBBrAzbHN7ng/rNVxiYj9rNf7QYiRg5lXPl/zBKGgPB2kFOp0rWPx
         sReo+qm34WsrZXbEHoXi9/GVSIEjKZ3u/a6PBJCq5afqMytsWjCKGfwG5ihflk9RYbA7
         3lYwz0CpFyR0zuCpZUsWewY+V4gwVOMHS3RqlHTf0IEc38Sk0s/ntA8aRL0NXOmMmuR6
         gkNZUjBN7oNNEdTQ99I8rDENEua/wu9t3k8j8X9VT7YKNfuogN/TyHfS6EORBhsWNssD
         D0OlFQVt/Q+EkrfdOpD0PHnWASwKoBmKdHbV49IWCIQbmEqXK74Z6Yc/bYhruKXhKakc
         vafA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8HioMGyWJG/Jk94zU8yexUOZoFyqp/WIHGyU3HyNvug=;
        fh=K/VpjlLSCXS0hFxKfPGKsbyJBz/4WvI7+9v4j5hBfs8=;
        b=D31Dnrr9LustSxqCcShISq3RCWDChNxOvWD8FMn2Phbt2cTIOwLOyfyNT7L5XHtM5X
         ohqoSywtglAg+m9vga4/yrCu4N43MsGlt9XpOkbNMu2LVo9zcLV4iK1OF6AFJtg365t+
         CskZytKSnxhqbL8tpbnZOaaR0PYqorHVMw/7B1BktCvUW6pIA1b5AbXTbcNdZ1GRAE4k
         4W6/yyRKGTzIIyiCBQ7MWlgWHXdmfBaoVL8A+aQr3M58aY6/VmCjBydGTtoAndb9F8lZ
         QykbU/K4W//9ekhlikHry45BdoEgKLONCJ5LGmO8HPw6Gc1aCpnCpdq4bCbkXkufVQM9
         gdVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798357082; x=1798961882; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8HioMGyWJG/Jk94zU8yexUOZoFyqp/WIHGyU3HyNvug=;
        b=pDg5I0DK6jeUpVxh3KevwnR+HbdnQ6fTABGkuVa/hUAxAMh+Gspnm2H+B82CwkLdmI
         VTr6K73uKD7xRIBZZ7KbPMbrGuzkIjL/D6p4Nxf28Qg2oqnShbXK8VoaKDVxYqHu7c4i
         JpSLacG1bh6PfPbwdx3A165fFfYf4pNWRmowHpDMOoLr7fYeg3PJYLQ8bt/xYblOTcxN
         u0UI5rtz7sIBq68X9xTCYk33MSI5bt0pynn9iH9WHI57V9E2wDjh1XntJZmKnCnt9wz0
         SxoQY9SiMupDLxKY0C0EMXZQnt6BBewaLmKYu/M/anXFBaIeR5WXidaZ3Oq+CURjb49N
         BtAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798357082; x=1798961882;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8HioMGyWJG/Jk94zU8yexUOZoFyqp/WIHGyU3HyNvug=;
        b=R1gHNA0JbKfFOYNgo/b4bxwBemJA6N0uFvlPEAU+2mz9spE/kbb4lGW/GoJMG6KKPS
         +J2nsEID+yhduByo6QmA9a6SscksfAdTOioXps1WElkQiOS8LZlJgWrvwj51Dh8N5Qd8
         /lWTpWuN38tkcMpSaVDGl5fraGJcYl4gbzaMNmNDgQ6EpYNuX5wh8r47YLqTxyl+iQ2v
         F5gsdVxsVmYChOcMU0pMCX3s/Hsy/X6X0/jG8Yzi4W5cyLDdZWkGlvE9/Qfl8wGcNx7A
         U0COgGWmittM06IswwCwLOX3z9sFwxmM3s66k4auy6sbDLCIZhu06DhzhxKw+HTkSMhm
         yRMg==
X-Forwarded-Encrypted: i=1; AL+hErEZyo5erdN8rPaZ0AuvTCeNTmBZhEO7owWboDUGuPM65qKIbVia6DGOjIUmn6WqZdn07RLqnhshczj1rY8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtqxoz9FQoYaQKn5o8g+QbxgdO0qvyylXN6LGCD3qQJagVtwJh
	S04JZwfZTcpalPvF03iIfVqBgAMecoNZAMNYVdEyt6mlkWoDxyq35bQytHyAOV8CVX+axs5MmE5
	9TDF2HekJiLuRxJ0zVpPJHm4mNspZ9Js=
X-Gm-Gg: AZFdTZfh8q3Jnj4bd2ldM5+mwucs8/5cAsF1YPM1kXGWrJfT1if3GDLxzxtutbtfb8o
	RMtyT/HSSwNVR9Ti3NGlpxtGrRRsA/ttp8eyzNIiu/6Z8zSsE19BhSsDTEMoszXMYGT9W89UUhz
	a4fqQa5ESAM6mptLgjUwOQWk9N0PXScADEzE1J96Zr3akYPX+k/qvPpFKDzJS3DIRZhkb2CNNL2
	vPmWhsw3gagiNM4adyuDiVdSvDu8OOj9cZO8uCwrvYTm8xwVqN/MNfpQICO4mG51QCZuiQ/2eWk
	mF0ng4wJfT68o4v3gu5c4aqcVKZuAqHOt7a+oZKd2XiAzl7D0xE0bHd7q/oAUlYgVtFE1mmYMQa
	LYmKVXVfLFcWK6aLUZFXTCodmSI4TGkW7OI4+NANLrQOrlQNaudYuGGUJGvOmeg==
X-Received: by 2002:a05:690e:1247:b0:682:3091:c0df with SMTP id
 956f58d0204a3-6823091c4e1mr2083516d50.161.1798357082523; Sat, 26 Dec 2026
 23:38:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
 <20261218-rbrue-suez-pvr-pre-reset-lock-v2-1-eb74ddfaa7a7@gmail.com>
In-Reply-To: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-1-eb74ddfaa7a7@gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 27 Dec 2026 16:37:50 +0900
X-Gm-Features: Aa3M54pCDjqJ6hu_eoM7ZBXjXqrc76zgUOk7A679OBX6KE4Jv8Th0Ivoe1KqMFY
Message-ID: <CAKbEzntJZuQOsDM-pr-Q1z=CaD+r=mcxdCAET2gFh9Pnn0CQXA@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] drm/imagination: Release jobs and free lists from
 a work item
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Alessio Belle <alessio.belle@imgtec.com>, 
	Luigi Santivetti <luigi.santivetti@imgtec.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Sarah Walker <sarah.walker@imgtec.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Donald Robson <donald.robson@imgtec.com>, imagination@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ryan,

I have two questions about the commit message.

On Sat, Dec 19, 2026 at 2:32=E2=80=AFPM Ryan Brue <ryanbrue.dev@gmail.com> =
wrote:
>
> Releasing a job or a free list takes reset_sem and waits for a firmware
> reply. Neither works in the IRQ thread, and a job can also be released

Why don't these work in the IRQ thread? It's a threaded handler, so I
thought it would be able to sleep. Is the IRQ thread also involved in a
deadlock on reset_sem? Could you describe this in a bit more detail?

> with reset_sem held. Use a work item on sched_wq instead, and keep that
> workqueue until the DRM device is released, as jobs can live that long.

What goes wrong in that case? Is it a self-deadlock? I think it would be
nice to say that explicitly.


--=20
Thanks,
Gyeyoung
