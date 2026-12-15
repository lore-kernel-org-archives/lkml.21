Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330074;
	b=qFEhA5UsvnM6B1Gtkd6+E03HgnsDfwIA9B/ufZ8OZV9XRsq1spjK6iIUp/d/286m0T7q
	 5aLdc7Xi0eTScYdsV8MD7NAYMRC97LG2VxkIWxuKgkXaBPoZC9zIHmj6BYygUykevRtVk
	 MtGdwlTJWo92bKDEVFKcHYFj3p9N9olkB6ojuc+IjPg5FivZDfZo++Vrh6/FSMqAV5Xeu
	 17xL0isFiqJj0w+QT+vJCF7uK1y40IgCyuzpuQsEIL1oDx5qUuGwMEt2KqBcrTSILr5tf
	 CQ90ub67O98FdqfWDQHluVIWLPl4jLOr/RXJGRRo1oih5zloFwJEbS6aBtbCuAdKusg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330074;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rtwy2i4VDB8KzrwxE1ebpGTLarUrlI22h9ETnroCfBw=;
	b=VSgWah+d6V6irmBnNi8HG57zh7QI8SYgTVJg8/OyDZx7e6q2Cs0frAv5lt2Nnf11NBds
	 CNbING6VKzhuMdJ8blG73KEPTFO42nDCUGq69K55f5bj0NOQ7tH7pUgeMLPG6Uylfy9mh
	 hb2CPaPpD7XXGKTpZy7bwdW3I4w/p7zlDdBXNGNXSwW+mPHt6C6kH1cgsAQP8sP3tuLDT
	 JMv8Q4YJbtr1E2RlPOn2iA4v3TRtEbatZbi4LsoO0SDin7sqTh5KySLUXiahq1E/52sGN
	 VYDW2+WA9r41rq7+LwXjQZeKGvEnn6n4D4CRQJOv8/lrlFf98j1mnEM/VP6IbYBLlIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odqY1UDi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD9D606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odqY1UDi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97F9B1F0156A
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797330074;
	bh=Rtwy2i4VDB8KzrwxE1ebpGTLarUrlI22h9ETnroCfBw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=odqY1UDiDJtF8T0CkzpFI3PzDk5xK61T4QV6yLOlJmmaTiDEW+5DnvmXS/BnFN8QY
	 V5OapDZ8Q98Ym1C8GMZ8SRtFmeU5OltDtsC/uacZ9b7IJ0k/Nngp7SkHjC3G8+6G5P
	 6ROwxi6R96y9JvVd2C0qdDrZHV218BDM1b1IBHPkYQbIUi17KB4GjFmQvn6+Cfekmp
	 2nrqryeBI8mXSztg5+5/lec6nXmsczhEkNobkPh0LFVXU1pJyU9BgQvOZieYPMuLND
	 VTTLL2/1ey8cqXtJsOqy3GPBISlvr+Karx6o3hR9zeCqmh7EQw64epwkJoDLECjXt6
	 OkCog7mL/QPvw==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3a8c2268eso420455e87.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:21:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEKRnVomGXHgKXpuNYlZ89gwE1qnpylCS++9HgIZk3WgdZJlP8/hvAvMlQG2lMPLyXKnWgS6jSxlTMl5ls=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0QxOCgFBOQ5Cj1loEgTF4IRueAEarNA1BNaZylguno8gIYJ/b
	6u8vbNiKyE6nthGqMjoWD++sPV+B7saxX9jcuYkaxcHY4dZoAdgMu3OJMEZS7IMePoYC9e6tHgv
	S3snirNtcsRhWAf4/9qfiXQ61hxQVtgE=
X-Received: by 2002:a05:6512:10c4:b0:5c1:5a36:b041 with SMTP id
 2adb3069b0e04-5c53f50f0b7mr621456e87.52.1797330073379; Tue, 15 Dec 2026
 02:21:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209165355.3775544-6-conor@kernel.org> <CAD++jLn0p+6w-x3jXxqP0MRYqsBcYRyKr5taywFS2OC1DMhzkg@mail.gmail.com>
 <20261211-showoff-whiny-eb1339f566f5@wendy>
In-Reply-To: <20261211-showoff-whiny-eb1339f566f5@wendy>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 15 Dec 2026 11:21:01 +0100
X-Gmail-Original-Message-ID: <CAD++jLmeFKcM8DcZEyoK8xzcAv7nm80-Vc0h3A1RW5AGTj=5yg@mail.gmail.com>
X-Gm-Features: Aa3M54oTH_LNzUmiaOz7V5ldwnv6hOtCEC5rpjFx-armNgDp8Z-KVNseW8iGIIo
Message-ID: <CAD++jLmeFKcM8DcZEyoK8xzcAv7nm80-Vc0h3A1RW5AGTj=5yg@mail.gmail.com>
Subject: Re: [PATCH v1 0/3] more mpfs-mssio pinctrl fixes
To: Conor Dooley <conor.dooley@microchip.com>
Cc: Conor Dooley <conor@kernel.org>, Jamie.Gibbons@microchip.com, 
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>, 
	Daire McNamara <daire.mcnamara@microchip.com>, linux-riscv@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 5:24=E2=80=AFPM Conor Dooley <conor.dooley@microchi=
p.com> wrote:

> Hmm, there's some plausible stuff from Sashiko, want to drop and I'll
> clean them up or is it a follow-on job?

Just do follow-ups if you think it's worth it.

My stance on Sashiko moanings is that when developers see them
perfect becomes the enemy of good, patch series are iterated forever
and just swell out to dozens of patches. It's better to merge first
and fix up later.

Yours,
Linus Walleij
