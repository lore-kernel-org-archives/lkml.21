Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659687;
	b=4EW1hz6OQ4SgrlIquoPUFy5yUBIk5znjeEdufOOHSUTC1E/IOEfjf1JdpgyypVP7z2/+
	 00aQhklToA3zXf1AsOX2eDw/Eqfol0faKmEbMzwU9JLA9s3iEi0iGKeBfpmGezlMD1MDJ
	 cjTo9YoqPk2+5et2LNEM+x4zD5ivdB90aQSsR9NtyrHRe1Ssx8+nDslsJLz0TrnoQeFFV
	 3xMEr6sEIU3UXn2EEAUe4EsOdTn3xBC5OcKt81Z9hFkQoIXvV8igMhX4r2zuMzSzUT+UM
	 u23RCruXdikEKLI+Li/pojlYJqGb3GjGAhOzQ2hZFydMwPAyOjpabGl3vYoQF/xI2YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659687;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fuEq3FPSgoYTrf45/9sIjAK2ponL+OecGyaETGTb8u4=;
	b=imHUfm3hC1ZS9u+mqD7T4EFRasM4QeeeiCkOtCtj5YN1K05S+Mw6gIuTBhSaL4hyFgSg
	 HF54gZIH7wSqlEYR58/IQJtahVCnBCat6huGAK4vKa0rFSb2EaYxpLCIuguu6NwBZErLf
	 ZWVN4K7kqlIy3msDC+zZ90WgYte4+6uDZ1Aoxa0VIvoVnjlty3H0nDmIzQLGK8Wh6PE9s
	 zEkgfLRmA7MCGURu6hE+oOqJR6+74jyXiVzuqPZV0Q67M9ZGXx+GHJqSxafNsRElCKIVP
	 rkM/Be/tH6oVOuMr5TNIMg9gMGV5tH+4J1fT8GF6YcWe57H7gY3YHxN6rR+JefEZtyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyIuw3Vq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B18C606A68D
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyIuw3Vq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6C261F00934
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659686;
	bh=fuEq3FPSgoYTrf45/9sIjAK2ponL+OecGyaETGTb8u4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PyIuw3VqpGN8T28E8t+HcHJfAu9PwlEx+KfLil61qKxa39/gPdh6la894zUGeXw04
	 3pCoWdYIbPxkE80mSK+7MNLYuvMEDpI9wl6UdRfXn9QW9Dx6M/d9KqtgAt8uDvj61p
	 dk1MnNzw3lCp0Fzr8/Hc+Y1E8exGevSbu2tg0+6xwtdwovlt1C3/PCcYSpXP/ruhL9
	 fIIp9mqmsS3wcPA2kSjBwalAkYfMghSEXS0yViM0d2Ifw3q3jZO8xeLrkXGhhTWiKD
	 iuGmbKD7ruROCJgcpV6RvMj6uN+tTKrqFm1hwvccT/Jvg/FVEcuQrnDBcLFlDvYMOY
	 LDY0OYjD5b6QA==
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so9152536a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:41:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG6qgrI305pJkHA4CQQ+ObexHtTXpeyQDm5O38eiOd7GNIEWa5W0iXvbO25RgKcTq2saEUoAN+apYNZoxA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH22n2vi7z/2NY3IjMcdsxAmMG7FONboqh/clyRBpvAKmlPWlqQ
	YE/y3l0va+QLUvorJkB6kib/PJAPoQiwhL6cv1zQKRu84eILXm3TLlzFk/7sT3XLAZnvJgdtjKR
	97Bfiz7/tu+7unb4sSjhS4AuuGQXbgg==
X-Received: by 2002:a05:6402:5106:b0:6b7:8ace:4be0 with SMTP id
 4fb4d7f45d1cf-6d2fed37720mr14120749a12.15.1798659685409; Wed, 30 Dec 2026
 11:41:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111-dtbs-hisi-v1-0-6c9f5f80716c@kernel.org> <6B0934D3.3020302@hisilicon.com>
In-Reply-To: <6B0934D3.3020302@hisilicon.com>
From: Rob Herring <robh@kernel.org>
Date: Wed, 30 Dec 2026 13:41:12 -0600
X-Gmail-Original-Message-ID: <CAL_JsqJ361PdokW76ZSACZKWYTYJ2_yLYTqu7Cx2iWDXAKyFUg@mail.gmail.com>
X-Gm-Features: Aa3M54p902_7e0LTZmndDwxYEcGAKMHHbbgedjRA-lloEHDoXVMUTK7bKh5CGOU
Message-ID: <CAL_JsqJ361PdokW76ZSACZKWYTYJ2_yLYTqu7Cx2iWDXAKyFUg@mail.gmail.com>
Subject: Re: [PATCH 00/12] arm64: dts: hisilicon: DT warning fixes
To: Wei Xu <xuwei5@hisilicon.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Lee Jones <lee@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guodong Xu <guodong.xu@linux.dev>, mfd@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 1:44=E2=80=AFAM Wei Xu <xuwei5@hisilicon.com> wrote=
:
>
> Hi Rob,
>
> On 2026/11/12 3:40, Rob Herring (Arm) wrote:
> > Another batch of DT schema warning fixes for HiSilicon platforms. This
> > fixes most of the remaining warnings on HiSilicon platforms.
> >
> > It's best if the whole series is taken together.
> >
> > Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
>
> Thanks!
> Series applied except the patch 02.
> Maybe I will send the PR in the next cycle since the patch 03 depends on =
patch 02.

Sigh. This should have gone into 7.5. Without patch 2 it just causes
some warnings, but it's still far fewer than without the series. And
IIRC, Lee picked up #2, so when everything is merged there aren't new
warnings.

Rob
