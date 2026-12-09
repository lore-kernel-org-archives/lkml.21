Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810519;
	b=ObO5K2P88IvrA/4KYGB447b8DvayYAlvjMQzBfR4/aY6fgrw3KXh98p0cgbRXelWr05M
	 p3JWpIGrbX1TsbL7J5L1C3ekLg6FVVetRgV+B3Fmvto6WVr0YyM+yiMHZargvmvPZdQX9
	 WkBmqDmPLqgrNN+H/Ehsv1RZtOAPbkdCj3Xzsy/csLhpMwQLD6MynqTbfy3L39AbqLmfh
	 kjJiNwVIJN3jHdtaU+GN1d2WvA8DExmkwWhmVNC3ShfBfYhYaG0g0EZFiBNxa2P3dMEC/
	 CL/7gQfddzQviOwQfTTz65VwkzctukVNBNBN+lB1C//g/I1sfMXvVkWFvFpU3MKeW5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810519;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vHHgVo46Mpl6yFMpYiAv/MHOz1ElvhTo+poiDK6LaeU=;
	b=NvDnEPGsI7/AeTcONziIUQkAg0ntgIq1aBq7nXzmDb63tG2KgWZbqqTVy/BrxSqR54Xi
	 ZCRoGYU2HhsnS4qjyc0AzxezIEUHWFLOSOsuTOWrY/Nz3HArVvcnHPUcWnsY2Kc0ivZ6W
	 vG4q54EZhPlY1jZdL8Eu1L1XufTc2Rz576dhBrxrHrf2XVjIZ08sGT8U/nBWiwKhBLJv6
	 E5DMB+8VTAT/lSOKlDBZNkjMGhgLoDy7/bUZrkYYf+aoVFIFnhsdpMmjkVtGtLlnyhtd9
	 azx05H/a/wBAVBwjHEZqLsi2kFpB23zVe9RI/iY5DJPewPJYYWUASyD9AtMCfxfa38Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXtV69Ka;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB291606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXtV69Ka
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 960FD1F00A10
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:01:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810519;
	bh=vHHgVo46Mpl6yFMpYiAv/MHOz1ElvhTo+poiDK6LaeU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BXtV69Ka5mBhMe6h0BaNpIb3vmWZTUjRGZQa8WYiHjxnEaNO+XBtqONX7cayNUJ9k
	 yOP8UM6+FeFjAG0UDbMmvZrZEcNtHJViuQfs756Ai9nO2GnYuN1MgxMbsNiH4uZwrJ
	 7fYdlFa1uREijdtybeHhQTRaXpi/wt3A/TfpcXKnEDJdIcFPOYdLvRQeTfplhjGk6y
	 0xODTGNyPjIYkP2JXCHjtrH1bIPWM+4rDE4RjR5KzFYkcmHKJQANvLlCGwxjbsMONr
	 UOPiC0hC5ICDle89lcCJurg7jyNFO5WJDm1VvTZvPqn3pOisKf1EvH1TNKMtL7qSp5
	 VZ/aE+J8dVJFQ==
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-921cf98f9e4so4123256d6.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:01:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGCYFLx/ECWTwM+DGPnuqluxYgqvBCiGsE+ARTWOgdI97g7WmLcTeG+ky/wW53+mVsoBLPF5fpHU+mYVWg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVC85aAgFNkfc1/ujBBt826mFvr1B8dS1JBRivuNA37ulDbMLe
	SvDq6G2HYZNRfIwQAliJ6GV2qNjPLAcBsNGCMcyxbnwtXtHuuzq8M1wbwjbX+eai3/Zi31bLaKC
	yYBigsUH3Sfwhufb1vr2XByFPxfnFJS4=
X-Received: by 2002:a05:6214:1c0c:b0:91e:8a0b:c2ca with SMTP id
 6a1803df08f44-923c3726d86mr26419016d6.58.1796810518752; Wed, 09 Dec 2026
 02:01:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <5cbfef77032c2c5e69ee7b4df68d209c8e4f26c3.1796808953.git.baolin.wang@linux.alibaba.com>
In-Reply-To: <5cbfef77032c2c5e69ee7b4df68d209c8e4f26c3.1796808953.git.baolin.wang@linux.alibaba.com>
From: Barry Song <baohua@kernel.org>
Date: Wed, 9 Dec 2026 18:01:47 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zUR6aeaECfZ0uUfcU5Df=7Z+S6ttE=7B5yPsxeWQ8Umw@mail.gmail.com>
X-Gm-Features: Aa3M54rYNPUiNSRqQjKci4ZrfwJkgoI6pvOJdtdygoar9xqN4ujxI3boMIt4XDA
Message-ID: <CAGsJ_4zUR6aeaECfZ0uUfcU5Df=7Z+S6ttE=7B5yPsxeWQ8Umw@mail.gmail.com>
Subject: Re: [PATCH] mm: shmem: don't expose 'deny' and 'force' via the kernel
 command line
To: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: david@kernel.org, hughd@google.com, ziy@nvidia.com, liam@infradead.org, 
	nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com, 
	lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, ljs@kernel.org, 
	linux-mm@kvack.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:43=E2=80=AFPM Baolin Wang
<baolin.wang@linux.alibaba.com> wrote:
>
> Based on the previous discussion with Lorenzo[1], the 'deny' and 'force'
> options are testing-only configurations and shouldn't be exposed via the
> shmem kernel command line. Instead, they can only be configured through
> the top-level 'shmem_enabled' interface now.
>
> So drop these debug options from the shmem kernel command line and update
> the documentation to make this clear.
>
> [1] https://lore.kernel.org/all/6e4aae7b-2c71-4109-945c-6481efde3636@linu=
x.alibaba.com/
> Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> ---
> Note that this patch was split from a previous patchset [1], and renames
> the parameter per Barry's suggestion.

Yes, I vividly recall your original patch:

https://lore.kernel.org/all/eeb806b057f2097a4d8d2edcb9ccf850aad8f38d.178970=
1677.git.baolin.wang@linux.alibaba.com/

Glad to see it come back to life after nearly three months. :-)

Reviewed-by: Barry Song <baohua@kernel.org>

>
> [1] https://lore.kernel.org/all/cover.1789701677.git.baolin.wang@linux.al=
ibaba.com/
