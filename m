Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672996;
	b=5pCrvAN93oLdgp8lhf+RsJLnsnK8ihe3aG7MHfV5i4A1OG06scsrDc4N4ahoKLJRZ7PR
	 2GQEdbICcGdmr4EjiaOW0FzPuALlYoxpJINUKBYduZdnf6JC5zvN25aMpoWeHIVAd/yCP
	 1qeL8B1iaDoQiuC8eXgf6cq7lwb7xjX9tpm+ugAG/Bq/6atNMKFSYvddkKWFOPFpso4Dn
	 Haudg/wsuSyAmpXldl2wtRchSYNQXeU7XqoxLQhznvw+APHfh3jnE1BmHNPKKCPyAPpNu
	 o2/CXUPOcaW4bAl9AlpsNPNNWvZj3vpMDdUyAKx5aBT2g0UzF0yafE+vDjwRgsvnCIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672996;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lAoGAVDo1g0vdbHaZTWoRECGbSZkjWpowataGkmEic0=;
	b=qg+4r1F59/PJFpsT0L+nDXAHMIEkNnCuuXQ08RfMEI2eEhFbLOYiMr9czrXXWCe/MQA0
	 p+71vXWpIfsm2nN55AJVy/WLRfqDrR8LeuLDBIuhE3TFv2uEYBdzx+Qt9yRwlrPS9Cr0w
	 HA8favMhpF8uFpPJk+abch+8sul7jvFYKU7WC7aSyYpc/XoZFgXZxOkncI9NGynsVjLmb
	 b7NfxhEuNbnBdCjla4/VfJ7wmw4/LlT8bym8sabdkqiitCBLu5hbsRSO1nKyY71sjOKR6
	 SGUk2nNV0tzsLrCDXUDpBXOc76QUCBc8rR20otULPivEHuWfhCO4hJwICtcIkz6GmHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThZmhdVj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31CAC606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThZmhdVj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C84191F000E7
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:36:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797672995;
	bh=lAoGAVDo1g0vdbHaZTWoRECGbSZkjWpowataGkmEic0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ThZmhdVjLEHOXGspCSQ8TIxsZU02PpqA7qW0XqbTpJ/g0yo1bS9TrYR16i3WjX3I6
	 QgFUfqIwRgb+QsLq4Ju+UKXW2jUMxNbRQDxJ1so5BDedB80FKpyMW+dFsnmL92dlhq
	 gK9ud/Mv2UFATi22t5uyGlApRxr2DkPlkJx3ijSfj9m0JKRekXeIjWyUGibtlJ9qbS
	 1vLG2TGNvHF0dyvVjmB1KbKGg6pUOSoKeBG7AtxHz6v6UbZoX1x7PrOjtOpVNseb3m
	 gikbJ6STrTDzCN/uB5tBx7qsLn0a1dF5Z0de0hOabPfRxLXscuB1UBexabMz+WLENi
	 ZfJkOeIx7nHoA==
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c92a83cbb1so4127000a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:36:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFAVyjIvDiUtjSRf+F8WanuZeRr5lt9dZycxXDzX8o1FqXDCAvRdl14ktgqmrKpcXEpVVWjIelxfPtzSvs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXYr8i2Zy6WIwNzKftnlRJMx3RQ2DuI/PaGlOARzV9G1dk5Uey
	0gu8o33ORW+7uRpH7b0jh77suUVwudLR9/9zWDATyfPbTPUumzO69fdblelXi4fKe2tDZnox82y
	wTt97CytxHXj4YS8/PZPISHoc6uoI8Hc=
X-Received: by 2002:a17:907:3fa5:b0:c56:6b7d:e619 with SMTP id
 a640c23a62f3a-c599c78c023mr55602666b.43.1797672994443; Sat, 19 Dec 2026
 01:36:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <202612182128.E5969EB378@keescook>
In-Reply-To: <202612182128.E5969EB378@keescook>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 19 Dec 2026 18:36:22 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9i-bCWafNzVcaTB8+RENVEzjV0rfGs7gQAutvL28hyrw@mail.gmail.com>
X-Gm-Features: Aa3M54psU9h7xb2T4aECS6FoEFg__aDsCWHasH8WUOqv5tI7GQPCzjFYaee9WvI
Message-ID: <CAKYAXd9i-bCWafNzVcaTB8+RENVEzjV0rfGs7gQAutvL28hyrw@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: Avoid a false FORTIFY_SOURCE panic with Clang 23
To: Kees Cook <kees@kernel.org>
Cc: linux-hardening@vger.kernel.org, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-cifs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Bridges <icb@fastmail.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 2:30=E2=80=AFPM Kees Cook <kees@kernel.org> wrote:
>
> struct sd_parsed has several members of type struct sd_in, whose pointer
> has __counted_by_ptr(len). For such a pointer in a struct variable,
> Clang 23 takes the counter from the first member of that type. So in
> ksmbd_sd_decode(), it checks the read from parsed.sacl.p against
> parsed.owner.len, and three of the ksmbd_secdesc KUnit tests die with
> CONFIG_FORTIFY_SOURCE:
>
>   memcpy: detected buffer overflow: 48 byte read of buffer size 28
>
> The code is correct, and Clang 22 doesn't have this bug. Access the
> member through a pointer, for which Clang 23 uses the right counter.
>
> Tested on x86_64 with Clang 23.1.7: all of ksmbd's KUnit tests now pass.
>
> Found and fixed with an LLM's help, while testing a fix for Clang.
>
> Fixes: 217d4249c651 ("ksmbd: add a security descriptor decoder and encode=
r")
> Signed-off-by: Kees Cook <kees@kernel.org>
Applied it to #ksmbd-for-next.
Thanks!
