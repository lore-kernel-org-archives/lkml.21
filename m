Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308112;
	b=tppS/t8CJSRmztPf39WyLAZ6w3jYiSfpsgHI2h832iIp1/GOROWoHtsmojreBgsfbSWz
	 F07QusJ5k/Wxw01xQNpYkpsX8U4+FbqIvja80I0eiuu8z2ymeog3RAGpshbs6aLaiLjUe
	 g1pMG4SZbDxDUdjqpDslfGDVKGJZBz6x5RRhN05z8Y0sSD79oX3DxD1NXcS90FYFIryFh
	 LF8KZESk2L4ngoPmO9m93Nhao1/93qndxag6UIgCYYiqAL22cd2ylwiTBh4RSewgOpzlF
	 zGLKH+KhH1FwHOdjFTdsUTC5F7/wa62URCwQGh90dR/kPKpd6/DxkDLVMaNE/y6MY7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308112;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JkPNADA6ZwtWPzwM7RKxuWV4v9LxVhlhverLsfpTtrQ=;
	b=zzl8+fHl/RrcYhBCxDg+0dCrjfGdm6F/+oDeKQyMP1ylSuanikCJmmCBxjQ4qXzLqOig
	 XQzlrR90ao5ZCy7sKBqRBt71ba/BUpALKxFFVUle8MbFjtz2PcmwiocHsSe5DVpkCe+ej
	 K2Mvs0h2uA0OtI4HQ00stiC+K6ZNsl8QA2hWlL46r8//aGKczD5WRhpm8ipmDJqhf3QQu
	 emM+EbitkH104GMz9oSOiMSQ2ynqY10N1kaLkbkFA7uobeZNYZS6rvSRv8HMH5xjCTgmZ
	 3f7xAp4ENsaL1p6ZwXkhV0fKuEpuqboetDtlvIe5MG2qDf+dqbrRDDuvPCuDc+Sy8rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OeGLAbsW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3B0606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OeGLAbsW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9C6E1F00896
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796308111;
	bh=JkPNADA6ZwtWPzwM7RKxuWV4v9LxVhlhverLsfpTtrQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OeGLAbsWn39oiYYmp9gBJhRj2creSuSb8pLOTIkjeQl++vSf605FhP+Jou2D6KGRq
	 MrTKUD/5Ku0dzh/xbSNlfT8HhkJd8wVRRTalUE7iXJj+xjL9tEFLPJwMyeRSJxZ5FW
	 C5w84T4MwMwyjLmuIor2lPiYGwfHWyTYLnVUwNnlSQZBY5i/qIFRgWtUumpD66kwia
	 1VI3PGg9ow6/FcgGlKePUe7zmD+tZLxqhgVsdFLOioIAELCsn8Zjz1pHR+XBdhbzIK
	 Lb5OXVmNEyYM7ur91zWE24I85vzWcJsxNyXvRRdqDO2i0o0LRby/rIY5G0KilxHQUc
	 NMOn9FpfoplHA==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3aff917a861so3753221fa.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:28:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHMihN0C+rwU9WTq0nHHCIVBnviOaxkLiv4aDGwLhHWhssD9VZ1g4ZFlpKPTqMzBmqwmFaiHiJkrT6y+fA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jmulmM/8mf7H4ESEoZvtCsSxsA69Vu6YRpQMeKpG70GdYGqmC
	QVPLdXskqLRhPiejils/rFnng5FBpj5fm2QMhjoHxwVAB2kY7njOBI8wntbTlAc1Hjh+DFXpUzr
	RJl4wLKqMnL9iCIyFK1Sm/Vszlfobm1M=
X-Received: by 2002:a05:651c:a150:b0:3ac:df51:9c2a with SMTP id
 38308e7fff4ca-3ae7fa41486mr130193691fa.25.1796308110587; Thu, 03 Dec 2026
 06:28:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260623135159.38422-1-pengpeng@iscas.ac.cn>
In-Reply-To: <20260623135159.38422-1-pengpeng@iscas.ac.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 15:28:18 +0100
X-Gmail-Original-Message-ID: <CAD++jLmaHdxbpbggMcBr4XpuqBOYm2UEDt850PNbxOWz10cKGw@mail.gmail.com>
X-Gm-Features: Aa3M54oVTjcBN0uuGYnhGUtSyholt47nasAO2DukoNqtfkCphsHiopJ-QR1_oxo
Message-ID: <CAD++jLmaHdxbpbggMcBr4XpuqBOYm2UEDt850PNbxOWz10cKGw@mail.gmail.com>
Subject: Re: [PATCH] auxdisplay: arm-charlcd: propagate ready wait failures
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
Cc: Andy Shevchenko <andy@kernel.org>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Thomas Fourier <fourier.thomas@gmail.com>, Russell King <rmk+kernel@arm.linux.org.uk>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Jun 23, 2026 at 3:52=E2=80=AFPM Pengpeng Hou <pengpeng@iscas.ac.cn>=
 wrote:

> The 4-bit read path waits for CHAR_RAW_VALID before reading each nibble,
> but the poll/IRQ wait results were ignored. A timeout could therefore
> still assemble a byte from CHAR_RD and feed it into the busy-flag path
> as if valid data had arrived.
>
> Return errors from the ready waits and propagate them through the local
> 4-bit helpers. Initialization logs delayed-work failures, while suspend
> and resume return the command error to the PM core.
>
> Fixes: ce8962455e90 ("ARM: 6214/2: driver for the character LCD found in =
ARM refdesigns")
> Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>

Can't test it right now but the hardware exists and is used on still
deployed reference designs so:
Acked-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
