Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416101;
	b=b3v3wt/PGUZgjUJzyaxL5FPbz/OR74PLNqs7DoDLhndUiwN6th9fNgoAJaPQ9K+1tvr0
	 cb+4/0osz2gtdRmrBy8kk54/Mzbm6cwyV6wR/o+vvBYBmElqguz/AwaZQDD59HkmpJqtJ
	 KBMBU6vxctCjGchoqUb4TDdh8ZKR2QMcZ1HmIuBen5LwfCgDhwNpFmT9GUUEBM71L1QEg
	 lB5KKkI5MscJNXkQojxmuXuvbn7mPt6bHSgJY9YSTYWqyKrNxPkaXrczt3dA4nWceKSgt
	 dAMsUPcCt1eZyDuFvMDV6xj2vqtELv1xe01/WtGSWO8rJfwmlB7cYxKA3dPsBIx2QGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416101;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mbdD67nBmO5nq48mCh1ySTxFXhpJoZF9Zl1YSmo1/F4=;
	b=GRw2HTC2HcZ1RzRHFxhpe66XsELA61nPqFe/qsfUu0HDSzPZATZ2QZEJsJubXFkVZwh4
	 KV0llG1BFc7vBGhkNoFVwkcxMxzn++81a1H9rYZ/VRYSMVwD5GMwhg+k/xca14PqW3xQY
	 /brdX9nsmo6K9sHhovYGHXyMG0StvM+xBzXGM7eazoOXV8BrHssnnCaAq1AMtiblagD70
	 A2rMQ65sl11fbcFBNOc3ait/GNmq4vt37+a88lHZfttwb+ZFImgaxkCpzjJV39WnCkCNt
	 PzFtxg41qZBX+2ncZfejv2we99otYnlXlCEkL7wZzSTOlYrXcXBT7uyfm5q8gvqwv8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZh495Ce;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA139606A32D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZh495Ce
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85D551F01566
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:15:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416100;
	bh=mbdD67nBmO5nq48mCh1ySTxFXhpJoZF9Zl1YSmo1/F4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NZh495Ce85TWjK/TX+NFiVrnq/NjtQLWGS9giVPzaNvcIWJpoP6xbCTes2/cN1wm0
	 bh86/M+yDuL8lFP5cYxw5WXlpXdAQeUnPXoCNNxxGRfzDiUECnIMB20tf0NwKpXDLQ
	 m8r0QXBk46TMTsS9LlWe0wxUS7Gm2LsOJfQ7LV7ykJ71Pxs4Wfnf3jfbeudCDGaESD
	 OXOar7Pul0nJzHLNuue57yIErbEJSKUm58rkvdaa7qBFs31R7g0XfLamWVabIvk2Ct
	 KcNdFDJVLq5uaYGX1qamikNx3JU8qkbCmywr+gLOn77m6DnGGqKPjZmumPExSUhUeG
	 DzJ+/Q29AJjAg==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3aff917a861so15424411fa.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:15:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE/tYT7uwBd0reXcuF0u/tnG+BlYuMoB8EJjTjggksH6QA8TlntsnBDnINDnzmo2914YSBbjmno8k/U6cc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHlH7HZsYnwI2+RxoGrM3ONDZ+9IyOmCI7ZVX/WVgPH6b55xrE
	14n5VQ+q0s3olESFx2io5eBbxZYYW5LDTeps0nRROrsrkFE/I4k6R+r0Dq+ogHr6WXzx64osk+Y
	hp91AZlya+3y/UibxssdfeqIh7JhUO5g=
X-Received: by 2002:a2e:a917:0:b0:3b0:2e25:9f58 with SMTP id
 38308e7fff4ca-3b9c940356cmr6660241fa.17.1797416099085; Wed, 16 Dec 2026
 02:14:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206023035.36598-1-zhiqizhangg@gmail.com> <20261206023035.36598-3-zhiqizhangg@gmail.com>
In-Reply-To: <20261206023035.36598-3-zhiqizhangg@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 11:14:46 +0100
X-Gmail-Original-Message-ID: <CAD++jLkOk6+ft8JsC_onqSg6pcz9r4Azo3LjNvYzsgKAFOM-kg@mail.gmail.com>
X-Gm-Features: Aa3M54oL5D9Rd3Iu8iggDiK4t8TLa7muBwe_6qA1y06HqJLIvXBmOl-uKJqlqX8
Message-ID: <CAD++jLkOk6+ft8JsC_onqSg6pcz9r4Azo3LjNvYzsgKAFOM-kg@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] pinctrl: starfive: jh7100: Reject malformed pin properties
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Emil Renner Berthing <kernel@esmil.dk>, 
	Hal Feng <hal.feng@starfivetech.com>, Drew Fustini <drew@beagleboard.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 3:30=E2=80=AFAM Zhiqi Zhang <zhiqizhangg@gmail.com> =
wrote:

> The JH7100 binding allows each pin group to specify either "pinmux"
> or "pins", but not both. starfive_dt_node_to_map() used
> of_property_count_u32_elems() to decide which property is present, so a
> negative parser error was handled the same way as an absent property.
>
> A group that contains a malformed "pinmux" property and a valid "pins"
> property is therefore accepted as a "pins" group. Similarly, a malformed
> "pins" property can be ignored when a valid "pinmux" property is present.
>
> Use a helper to check property presence separately from array length.
> Reject groups that specify both or neither property, and require the
> selected u32 array to contain at least one element before sizing and
> filling the maps.
>
> I found this issue. OpenAI Codex helped draft the fix, and I reviewed
> the result.
>
> Fixes: ec648f6b7686 ("pinctrl: starfive: Add pinctrl driver for StarFive =
SoCs")
> Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>

This patch does not apply to the pinctrl devel branch.

At this point maybe wait for v7.5-rc1 then rebase and resend?

Yours,
Linus Walleij
