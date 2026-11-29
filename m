Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795993289;
	b=M37P2hRHRivTZL3nA8VQ6Krzn37J6RLFCrjlXMHLh2so5pcUarBsoIE91VV28peiHreo
	 ZKmf6PoKPwovCe3QvnmKZt/mToyoWFsdcI9rd8fwvc1A6KAiublYF8Js2Xw4i8fTEk7Pi
	 PsiTvO6iItg9CMRcfgpT7CaUXEEnQ5sfjEkbBjJyyFXi2kCGLB9O4qD0qF7c+WveDSkD0
	 bQlOC7urRJs5DgNo/6bp3lv7vnRPyxji9UpJa4MoGNIcm+YI6bmtU774rGx6sS9i8Ssx8
	 UlQqM56ytsWZUHBNljcDhwPT/tvOw2XQMNS+OtiDD7YBaoBRE1R+Bbu6IgPPEhPK/NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795993289;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aUt3a+9OalIdgT7xwOf9bk+f6lRpWuU3mvhFskDyVtA=;
	b=FVYLeJvYF9VvRW0df6pSIWJeXPBnpCDWuvTm9G9FvuFOmAqEvLpTFgeitQMQPOJXXTrM
	 Psqx1XzfDoeU0mMwFjZ6VQXg9US/cap5u42nssxA+NlgHDY9UPZ2K16nEW8X1Q4gK9YJc
	 fNWGYC6YmNjhwhowFBt6zeAH6pXIDMxfcTNfwOSoVudW9VefjBackK1f3h5PTNlhwe0N+
	 dY5oJNDZps8/861MKNRcD1QscgFBcDl2K3MODcfBWO2T6w+NzYsZERImrE47HF9MjVD5K
	 Fb2GuPy72aMjRGpqByziaX7fUiBJIzjUE+53X+8l42ld21onSiLdwEpWuUD+Chn4P+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DILp+H/t";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B727C606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:01:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DILp+H/t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 523351F00929
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:01:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795993289;
	bh=aUt3a+9OalIdgT7xwOf9bk+f6lRpWuU3mvhFskDyVtA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DILp+H/tKIUtocTVARA7VSCGB9JOpV/FooQpb+c7n81QSovDc5aGXTjlQlcgYa32M
	 /CLh3dg5I2adkBl5Z6d/YkGwepHK1nuqy+KUeqT6kAE4NtaUZOGP9bATlpK4JCtBTk
	 nXGxg5QPpzRCER0Okqt12xV4kh2evC3Hp+seHfpOss1RKpmHQSz8aL1ddEmoVjbjYe
	 Wn6LQfziVamz8bW7qQfPz52KYW7M+wwUtgU3ny698RYcWrYkscdbXlO6rxAvA6l80c
	 X2bDiOSdbEJGyRayvmIWobAcoBrapJTA56gkR7RqS+YB1XRg2XwUZIa3gVe90c6Azp
	 qKg7ob4xk4Kmw==
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so75020861fa.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:01:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH6GLHgMLd+ewCnuapUS2hvfqs9vweZeugvsMEgrPcgYjwKIf7Cdh3UqcnGk3PDkrfcQYLuDG3nXMPgtpo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ejsiohrSY/Uy+NruqBZtAXcu9PYtfiLNqiQAxNiPZtCvTl1Xu
	ULqGYrMaSod9A6OE7i6uO2aQAvFj12G1ZLwyHkIfjf6DWOcxIAa9aT4liA+eNBMSt8VEc1CIoHu
	Kkypb6diFtrfGbOkW8khizeMTLea4Mmk=
X-Received: by 2002:a05:6512:3e1a:b0:5c1:4f34:922b with SMTP id
 2adb3069b0e04-5c1bc8726b5mr8329650e87.54.1795993288085; Sun, 29 Nov 2026
 15:01:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123171557.140944-1-ada.coupriediaz@arm.com> <20261123171557.140944-3-ada.coupriediaz@arm.com>
In-Reply-To: <20261123171557.140944-3-ada.coupriediaz@arm.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 00:01:15 +0100
X-Gmail-Original-Message-ID: <CAD++jLmvUg_Qd5AEie9tEWWD3qMBQXpp-BEP=nniwhkh0hfL9g@mail.gmail.com>
X-Gm-Features: Aa3M54r-XfSK9PWJSu797yniYEUwrLhDSwNrgsNAzOW6cbvDdW4ewfG-Bk8xF3s
Message-ID: <CAD++jLmvUg_Qd5AEie9tEWWD3qMBQXpp-BEP=nniwhkh0hfL9g@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] arm64: entry: sdei: save and restore PMR for pseudo-NMI
To: Ada Couprie Diaz <ada.coupriediaz@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Vladimir Murzin <vladimir.murzin@arm.com>, James Morse <james.morse@arm.com>, 
	Usama Arif <usama.arif@linux.dev>, Marc Zyngier <maz@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
	Breno Leitao <leitao@debian.org>, Jinjie Ruan <ruanjinjie@huawei.com>, 
	Doug Anderson <dianders@chromium.org>, Peter Zijlstra <peterz@infradead.org>, 
	Thomas Huth <thuth@redhat.com>, Dawei Li <dawei.li@linux.dev>, 
	mrigendrachaubey <mrigendra.chaubey@gmail.com>, kernel-team@meta.com, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 6:16=E2=80=AFPM Ada Couprie Diaz
<ada.coupriediaz@arm.com> wrote:

> When using pseudo-NMIs, the PMR affects if IRQs are disabled
> and is not updated by the CPU on exception entry/exit. It must be saved
> and restored to/from pt_regs, as the DAIF bits are, so that
> `regs_irqs_disabled()` can reliably work with pseudo-NMIs.
>
> We do so in the regular entry path, and set it to a known value
> reflecting that DAIF is masking all interrupts.
> Do the same for SDEI, as it can interrupt the kernel at any point
> and does not mandate firmware to touch PMR, but does mandate masking DAIF=
.
>
> This makes `regs_irqs_disabled()` reliable in the SDEI handler with
> pseudo-NMIs enabled, which is critical as the return path to the kernel
> depends on if the interrupted task had IRQs disabled or not.
> This also avoids returning to the interrupted task with a different PMR
> and a possible DAIF/PMR mismatch, as expected by the rest of the kernel.
>
> Fixes: 133d05186325 ("arm64: Make PMR part of task context")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ada Couprie Diaz <ada.coupriediaz@arm.com>

This looks right.
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
