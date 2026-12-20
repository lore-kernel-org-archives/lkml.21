Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797765042;
	b=rsToRoQGaOxO8NHWQxT0nqe/98NFiI8RWCMSM7a3RoW0hLlfy0Y03/7MEQZdqmi7TuOw
	 dT5oRGZwzgON5R84Q6GMZoJcsNO0HkDy/5hgm5bPcslYcMkrVGqoAHfwLyb0eLpOJWdlH
	 45/bKtkiJ0EtBmA9b2W8NLVVOKR8QCjVK6CWGV+E8n8i3i7b+knE/Cb5Cg5w/QNPeesUG
	 CdgiZ8B8iCzJGuy59rJXK/MKUr+flu4opYpUzoQ94jUdoo2jgQLkXp1qoVXOHJTeF0w0r
	 wbWK8BlFBn1EjdrZc4ecoh6nm7uENAhhNf3QUSL0Et/fSUZi2LwwZ3PB5ZNOgPTqORA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765042;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=S4EnA6PNlgzdNHK5nQhxaNyeuDT0oun7g6c4pUQhWO0=;
	b=iUqHbxHy8nXrKPUliD/cRAmwgr3O+Yogg+5uCgFUrt8Ru0fVeWFxeDQJ4wUAN454cnpC
	 JHmacSYSmNOT5jvNUPngddgPmlpxZD4pHSWYSLKMfKD3KtUz1r4zRyegUiQ7DUkf1pw7e
	 ssMaOMl02H5/QAQzE8Z75AEei77hHmc8xwRTsRaSpRU9Et8ne6gWWiTcRqRzLlrSk6LNX
	 Fq8fKNoBlKYAkj4WG2+qbj+MDRi+0n+lT77Jflzy84IgEFkZR/0Fi4arJ1kJ7dzsAJjrZ
	 Mf5sVSIHmy2PTH9aCxLD0Z67XNU0NJBpsGgeN7WgNJ2KTg9mI5y1XnWCYFF35YHuN1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCL3Jb5z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D948606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCL3Jb5z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 243A91F000DA
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:10:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797765042;
	bh=S4EnA6PNlgzdNHK5nQhxaNyeuDT0oun7g6c4pUQhWO0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=aCL3Jb5zK4aZkz3RBtSNpNnCr/2xDiBuOsVh7RVeXqgXkzC/avplYoxFX7BeP950D
	 hVlN8v54NDuiPSUQmFz4Hb3AQpD2f8tm2V/keQApl4nmPrb7Kg9mzbvoRzdwaaRBtd
	 M/q1pyi+1X49eTUaGxFpsWeivxQcLwXFHGJ3u1MMmFO6ENT9UQ9uvIu6NepxT+qFhD
	 Ut3rNO04k0oDtq4jw9x3fth8OvKOUOpqa7laWvjuJ+SnBL8jIES4ZfIZHumF/kynGm
	 ueFB7dADnCNIQqbBwHGDiXZeq05n3JT841VWmGpFIa8BYnZuefA6IF9+LvOa2Dxbam
	 VIazUofLFc9qQ==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c559930c761so450090766b.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 03:10:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFKZbcf7S+3q5+T53w8DU3CiJ81I1bA9ySa/8zijN6IDuxIEzUr94RM3sKoKQLOXb8xAYtKuAptXi68Oh4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrN5NOZJjl8VUX7wdpvH+ngtISJhy0zsC5UgmncTZTTMEq5kwD
	k38YTc2Os0fBnR6BkjnS8Dt4Q9Bz0V7criiZbFnfJhCanwdtXbQ2CEq2wEn4bWRktT6ddJzTOAQ
	RDe6Iw1IrgduzxMtFvzC8/4CXb5JG1y4=
X-Received: by 2002:a17:907:1c93:b0:c59:890d:92bb with SMTP id
 a640c23a62f3a-c599c694ed3mr217757366b.27.1797765040821; Sun, 20 Dec 2026
 03:10:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130014448.2114125-1-dedemorow@gmail.com> <20261219114659.83985-1-dedemorow@gmail.com>
In-Reply-To: <20261219114659.83985-1-dedemorow@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 20 Dec 2026 20:10:27 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9xD82vda8GYNrjX-=Ah898V7g=JQb_RboV1Qhh=Gr8nA@mail.gmail.com>
X-Gm-Features: Aa3M54pgAJyaTBbmE6im4MsVL1de61nHhM0k3ZHKM6lBvxW-vFwuCqAgG5ZFe-Y
Message-ID: <CAKYAXd9xD82vda8GYNrjX-=Ah898V7g=JQb_RboV1Qhh=Gr8nA@mail.gmail.com>
Subject: Re: [PATCH] exfat: add KUnit tests for checksum and entry count helpers
To: Andrey Zakharov <dedemorow@gmail.com>
Cc: sj1557.seo@samsung.com, yuezhang.mo@sony.com, exfat@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 8:47=E2=80=AFPM Andrey Zakharov <dedemorow@gmail.co=
m> wrote:
>
> Hi Namjae, Sungjong,
>
> > Add a small KUnit suite covering exfat_calc_chksum16(),
> > exfat_calc_chksum32() and exfat_calc_num_entries(), which have no
> > tests so far. The tests check that the skipped byte offsets depend on
> > the checksum type, that a checksum carried over between two calls
> > matches a single call, and the boundary values of the entry count.
> >
> > The three helpers are exported with EXPORT_SYMBOL_IF_KUNIT() so the
> > test can be built as a separate module, as done for hfs and hfsplus.
>
> A gentle ping on this one, in case it got lost in the traffic.
>
> Is there anything you would like me to change or check? I'm happy to
> respin it, split it up, or run it on another configuration if that
> helps.
I'm in favor of adding KUnit tests to exFAT, but I don't think the
current test coverage is sufficient to justify the maintenance cost
of a new test configuration and three additional symbol exports. Could
you send a v2 with more meaningful test cases and a clearer rationale
for introducing KUnit tests here, including what kinds of regressions
these tests are intended to catch?

As for your questions, I'm fine with using EXPORT_SYMBOL_IF_KUNIT(),
keeping the tests in fs/exfat/ as a separate module, and adding a
.kunitconfig file. My main concern is the usefulness of the proposed
test cases.

Thanks.
