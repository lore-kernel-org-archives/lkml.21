Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936813;
	b=jos4HHczMw8ltxTbmp1ATepasG/I1Bronjfw34bNT9qiPV+HKkibLfpLh9mzNh7oTp20
	 wlZua4xChELlLmBqX4QlOdKBU8Vve1V/vLMsK1/FktZUUJI7+DzkjekoqMq94kvtQuDyI
	 Nl7X1vsrm7aWyzJZSHbmRBDYK7NNa+3cwmBAl578WMvuOZXXSuFI/6Co5nnkm6plpnByh
	 uEI9nnHrX+dyAlw31vZzRS8P4lSieXHEsIGyOpwiiBMXKG6e9oglFE+v4vz/GJsa2JCrK
	 cGSFpVWXJUCEdDjMF/i6q+pbm+cSySYzVx5gM/VD69H1Hopu6Q/1fHc6XauRq1/u+AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936813;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YbuvG5kTJvHPa2FJaQrB4/TzgEPg00/zCgDTIE1c224=;
	b=oe1520WfgCSPk7Pz/4iDXrHvV7L9iD7wIHPjl0mawWmMK5CG2FV3iNRJSNxTkLPGRFhd
	 DYiKqWFYhAsIUAWrfBpeb1atX80onFrwVcm3LyPQ6khNOs+jyvCFitBblGG53UbLQDOrG
	 UEev4ALrfWPb5D80K+6hdya4h8GSr5CCZLCU7IHZ50Vswk4/qCF8VzOPx0Qk7da/1bIKh
	 /FmrB0MqTUjXItt8pBx1n7NfkfS/5VYFtVU6SEX7U+KhrlTySolfS9lNyoyGggmEd4yID
	 jZaqn6aSLlRE8KFgrOBaXyEkJ8fYV2d0eN7VsRw8U4zN/jPWSM9IWY+iCNlBuA1cQSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOouyCiw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1959606A680
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOouyCiw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A31B91F00A06
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:06:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936812;
	bh=YbuvG5kTJvHPa2FJaQrB4/TzgEPg00/zCgDTIE1c224=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BOouyCiwnyjSuc7v3QU0544qeV2JPBM9eZdK0DWaObdq62xYIwPqMpqiyArcR8TaV
	 dr8pyBvKEkE589YOC2/g96QhoETAWN7dYkpMiUlgjTFbgsQnEPmRNambiwBJ/zRSKP
	 kTIVnoVtlbKt67qLhRQRWBL2bVf6tEtZHaF/teohx0gVrhQaBr5+t9eL6cTDQfGDjk
	 jldWmdZqCcLZupd7XWt7AwAv1T8WjO9WOZOpSUVQDGHcXGL9KSpfP/9QxASKFdZlO/
	 9vsZmiPs9wwMzJhcFEj+lvnNNbdwwFzwHLSUg6pJAQzryGqSHHVRzcpureJzz7o06I
	 T78X+BJ8bcxbQ==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so173237e87.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:06:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFfsfVvvcYBNdxyROjSYIXj/8tVKMDA1C1rmcgtou6RSijteVXyVYfEbhnbIgndtdTE0UlURKwkyijKgiI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbimJ0wZWSlqki1h3M2IPlYnGudgiPPkuH/maDXS2VLK9R0lgn
	H7tA5s/QzKbJuTgz62KgNo7q4L9GVRedRM0CY6UXgXOtznuMF+CDBY6OsOkMF5RXByNWu/SHMqb
	pclJOiGg8mSsIrldPy5QYPdhm0mynDVg=
X-Received: by 2002:a05:6512:3d8c:b0:5c1:57d3:efd0 with SMTP id
 2adb3069b0e04-5c50555ec1cmr102093e87.35.1796936811447; Thu, 10 Dec 2026
 13:06:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207223258926oB4WQHOpqHfx3OoF5FHCW@zte.com.cn> <20261207223303518hVcEQw1RB3tIjyctC0dYH@zte.com.cn>
In-Reply-To: <20261207223303518hVcEQw1RB3tIjyctC0dYH@zte.com.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:06:39 +0100
X-Gmail-Original-Message-ID: <CAD++jLkQq=BNeUFEF9b-MH3ngC9gXfjX+UsxgihQL5N4nBZxUQ@mail.gmail.com>
X-Gm-Features: Aa3M54q8sH4ZsdqLs3I6U9X9z52Ki1D_xZAqtr9DlQ-zFr5nMvTY-8GkxIdLCuw
Message-ID: <CAD++jLkQq=BNeUFEF9b-MH3ngC9gXfjX+UsxgihQL5N4nBZxUQ@mail.gmail.com>
Subject: Re: [PATCH 2/4] mtd: afs: reject unterminated v1 image names
To: shao.mingyin@zte.com.cn
Cc: miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, 
	linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, pengpeng@iscas.ac.cn, fthain@linux-m68k.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 3:33=E2=80=AFPM <shao.mingyin@zte.com.cn> wrote:

> From: Shao Mingyin <shao.mingyin@zte.com.cn>
>
> afs_parse_v1_partition() validates that the 16-byte name of the image
> information structure is NUL terminated, but the loop leaves i at
> sizeof(iis.name) when no terminator is found and the check only rejects
> i > sizeof(iis.name).  A malformed image whose name fills the whole field
> therefore passes and kstrdup() walks past the stack structure.
>
> Reject the unterminated name instead.
>
> Fixes: 32e68bea9338 ("mtd: afs: factor the IIS read into partition parser=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
