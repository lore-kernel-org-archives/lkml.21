Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159799;
	b=y8GW8wLHpDARPHb7Mal3gXgxyv5ErHxA5pfsunnqYWpUnPTL8ege7lBvPPiT3DsgaFRI
	 Wx/47NmIeWMyzh1qaIeHbhE1DqfZotUMiSVfPA8OEmpwQ5LxO7l6C3bkrlPEhknLkbpJh
	 XHxx1vKN1nyu757RuT+XVX+ZUCyZHDF6Rhs8TiL/hN+MAfU9X4SjfCiKIBQthdfj7BLg/
	 GPkBBnYhT3KmIaHOyVtZ0qyOxol/OPqYatSTKIJrYk6yO5GHmkGyLkl1nyYoo0q2tFNRR
	 YtmXnHCOsJ799E+AGf35D+k0KLaMWUSNv+uLW+GqbuhfCd024z/HrYX+Ie9IkWDL+lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159799;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+G5D3148VpWogiYn5yXhUpkkBIoNBQLMluB4LqGkkCY=;
	b=q6cFvfk+T8cG/AzMPjFB+yxM9zm06hWjEUxmnqP5+VrcN1+P4b19YjeCOj0ipb/Rc373
	 UdBjlqh+mRVFurHNr5OXm1ptnfDkZmfUQE/XP8Cs7c0MqlzYoRWPkXPSaJYtohoPadDN7
	 pveeONVYpBiZw9UaxnudT3dU+AAHM7MXZf2TeenWky4SdhjFeab5UqpTxnsgupHanS5ak
	 k7rvOd1IBIeaRZRTGpUkfmNOQmDlbMKESt4ekQONXoWgqROWyboxpVxBe4zcr/lbuNcdR
	 LcHmE6bNP/e5lFuAHNcfmqiq5YB3QnO5KXk1EwP8T/wgv4kfKXjwG61OtDg22eIl+Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jL5S6XIl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38AE8606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jL5S6XIl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 101D71F000C1
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:16:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796159799;
	bh=+G5D3148VpWogiYn5yXhUpkkBIoNBQLMluB4LqGkkCY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jL5S6XIlYJb2xRpnZ/at/Lf6Wxd9+8na2B5hzQszbZAbFDZsZQ4B+gWq+JTOKZQyO
	 7HZmTAp/YuJag6ZGxstZaeopcvmHLL4T+XhxJDwaJhriSWZGIK9V0PHfkrCuCPuXrX
	 lFz4tjiSz15q875i2rUUrtoYXtrbKL24dD+F9e40EF/TryZv5+bRQSDXZTp35HN3EP
	 brniUGvZ/iGIHe+TrJ0cL24KkXLrLPkIFzYLdRm2ctRQw+xgeRxYdpczLrP+BQdl6o
	 Bco1W4/JyxCW4FHxuHe2hCEndZBGEQ96GIu80PHfCjoqMexlUF/a+dOnpaqxYQH2jb
	 FKssd0hoFI4Ug==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c17ef1e18cso8021299e87.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:16:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFHDX00kZCFzWWy5puV+tIUGQVGuNTJvzud856NLtvyjWFPyOf6JNvLyipEwLpzE0BYHWSMBXMMzP58y2g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+IehbHn6ikYno2dZHEyZ62QdE6iCAl7rkxYBXRMtFck027fOM+
	3xA5zTSRCdaQL6R0b3xeMMXcvq65PQ3lc/KtNSS27W70MYZg/C9uv4RZdro6qz2sVgxJmUm5zsA
	dGLY5Run5VnQ86AZU465aWNHRtW/Y5/s=
X-Received: by 2002:a05:6512:1391:b0:5c1:5a23:ec04 with SMTP id
 2adb3069b0e04-5c1bc85b7b6mr11006135e87.44.1796159797840; Tue, 01 Dec 2026
 13:16:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-regulator-devm-gpiod-fix-v1-1-24f25d1486f3@gmail.com>
In-Reply-To: <20261130-regulator-devm-gpiod-fix-v1-1-24f25d1486f3@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 22:16:25 +0100
X-Gmail-Original-Message-ID: <CAD++jLkOqFhpz-yHs2i_F4Mte0fhyV6qABxvfkqcPTMdNP-3PQ@mail.gmail.com>
X-Gm-Features: Aa3M54oCj2vVsyTQOxJq56x3aZ9qS77DuYkMDBJW5U6UcSUXGYmaA-p8isSdVVo
Message-ID: <CAD++jLkOqFhpz-yHs2i_F4Mte0fhyV6qABxvfkqcPTMdNP-3PQ@mail.gmail.com>
Subject: Re: [PATCH] regulator: devres: release enable GPIO on devres_alloc() failure
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 6:52=E2=80=AFAM Dmitry Torokhov
<dmitry.torokhov@gmail.com> wrote:

> regulator_register() takes ownership of the enable GPIO descriptor
> passed in the configuration and releases it on every failure path,
> including out-of-memory errors. Because callers cannot distinguish an
> -ENOMEM from devm_regulator_register()'s devres allocation from one
> returned inside regulator_register(), they cannot safely free the GPIO
> descriptor on error without risking a double put.
>
> Release the enable GPIO descriptor when devres allocation fails in
> devm_regulator_register() so the ownership contract matches
> regulator_register() across all error paths.
>
> Fixes: 0edb040d416a ("regulator: core: Track dangling GPIO descriptors")
> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>

Looks right to me!

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
