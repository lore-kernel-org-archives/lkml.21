Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135771;
	b=aYT5d6iJjnmorCLJbB5zkYlGOFj4Au9+xWF8m/b3vsd0FbDyNtl9W1yZpFggAsWcTMT3
	 xsnKGp1GWWTCb6hbJeueE2bQUqiRGsQCHMlmt7xeJuq/sbopyputvJyI7H4hJln3Xsa76
	 WYxbVnWWZQ4PK8+NWYEB0iv7mydA1GomgIek7UqKEYQYFDLHuWt9tLADJkfw+5Zvvi6C2
	 Rsdngb/JLO92BrHHKMge67rhBed8/1TT35v+cIpjl+o/jdmM8qi31D4GkFfoRwDzqH3o2
	 qeLLCgI/ShhxvgsXId++XQqYY9AiPa75vlczVKSXcaIAgZkYU1QRtdkLTj2/DRKu4Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135771;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Cq6Cque4ef8i6yuIg8lTbs+sbVNLQeFcUe+kCfuNqYg=;
	b=BtKxDyR5ALW4lPlhioDxCAXRYbZnndssJNVp8gsFB0aewlHhjGiNUM1L3pELH8eh7gGB
	 uvmiDoWwelJHxSqfL/JGIjUMT3X6GvxEMPoKVxOrIos+63NeQ2IwPCHyUZ/HFQBfqJbLX
	 YshHY2pvMK4AAFHk+928Tgr2kubK6g9qq5Bd8Oky5OZPHj/eWz5abhgZ+pAdmy/XqrZ1L
	 Z/kmb8m+KVzG48XGLuKeLDxs3D81wIFq7dcTnHGuyYAiMEcKtByoZeNP5r39eXpNC9RmJ
	 5Uz/Uqp5yF1XYqYQaML7ATcTcqVJqL4riPVFXplmzKTiRdRJPToyIpM0VYe1vjqd2Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7qk5ABR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D41606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7qk5ABR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BD6A1F00923
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:36:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796135771;
	bh=Cq6Cque4ef8i6yuIg8lTbs+sbVNLQeFcUe+kCfuNqYg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=J7qk5ABRnfbzS7c+RKpljY4uX/MhyyvJqswcq31nKCWmhwW3kfgsqUjVo3SsBqZZ/
	 q1SKtzG545+Yyftrxuxgr+FWNScC6aOONZy1Y8JL7M3E5SlVPeWyRDJv+6PCKzehf2
	 Uwm8YvE30URG1o27w6+7D3I7Y+3WZaBEGU8eH+Gg1kq6M2ZX286Nenn6qx26XrU/Hx
	 DM3Q2wENcJMVtf5zUMCRm8jp5GubPUyZt6BK7mTkfnv1WvtEQSCCcHTPocyUzq/Pj7
	 +S/Bxx/JfSyKZhdsSvki+NXz4t6QfGOAsCtmACFZQZ+Rusu5RDiF61laBOWsFnee4l
	 slEwbVn7ATFHA==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c50e26763a4so1047133266b.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:36:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF0iiaQTvOTdpFHsAEUwT7IaeNF094vlSKVfAOG+tZnnBtWNW5Bvfg5I72FToKDura5GObAMswhw+rYLXc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Fg/o7ld1PWBR9HnFx8oHjrNHL9VrEa2XlTOq5xyDqfV6YZon8
	fQ9XPwklwoIaVHCN46/Ifzw2y0gqaoGPMRA6ZcXSzpf/ysKHyhIzmhJSekStufz+Frc8PVuT9Ls
	9dm7HXgXtXezRbnku2cklcjQyaBr4T5k=
X-Received: by 2002:a17:906:ac9:b0:c44:3006:5c3 with SMTP id
 a640c23a62f3a-c513ab0768amr2162927966b.28.1796135769874; Tue, 01 Dec 2026
 06:36:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201034720.2178803-1-icb@fastmail.org>
In-Reply-To: <20261201034720.2178803-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 1 Dec 2026 23:35:55 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_40-6awJ9CDfB+9fx2zmzNaOtG=dOL+Jdsr8-++A31Dw@mail.gmail.com>
X-Gm-Features: Aa3M54pNkJ8zfpnTs7aWItho3cSWuzhLko_oeXYLZvUN7Rq4mCvx1J1cHZQNMcs
Message-ID: <CAKYAXd_40-6awJ9CDfB+9fx2zmzNaOtG=dOL+Jdsr8-++A31Dw@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: fail FILE_CREATE of a named stream that exists
To: Ian Bridges <icb@fastmail.org>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:47=E2=80=AFPM Ian Bridges <icb@fastmail.org> wrot=
e:
>
> An open with FILE_CREATE of a named stream that already exists
> succeeds, and the client gets a handle to the existing stream. The
> stream lookup ignores case, so a name that differs only in case also
> opens the existing stream. A client that uses FILE_CREATE to make a new
> stream cannot tell that the stream existed, and its writes change the
> existing data.
>
> Fail an open with FILE_CREATE of an existing named stream with
> STATUS_OBJECT_NAME_COLLISION, as an open with FILE_CREATE of an
> existing file already fails.
>
> The handle gets its stream name before the stream is looked up, so a
> failed open of a stream is closed as a stream handle. When another
> handle of the file has delete-on-close on a stream, that close can
> remove the stream that the failed open named. The new failure would
> then delete the existing stream. Make the handle a stream handle only
> after the stream is opened.
>
> Suggested-by: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
> Signed-off-by: Ian Bridges <icb@fastmail.org>
Applied it with ChenXiaoSong's tags to #ksmbd-for-next.
Thanks!
