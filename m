Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937004;
	b=Vj3MbmGM62uNzLzDc396YEZ9IAFNpw9vc6fMqMoWGl83qyRyAESnvPauDXuo6oUUIkmt
	 5EchUzZXq26vOFQXfecph8HSsDrkjNm86gvK1GaGs66UbJFcsUoibMh4WoSzqh1ckkFmG
	 lBUtc9j51ximAdVGD9MaUcZUvnt+EwKgLOS8d0JV/j868uN51s51ojgKeNLJXA5q9wi5j
	 9P8ZkL9bGExtBZ17w8eOTYy3k6ZnW4MNylLrt6KxHc8QmIqsiUVHXDuqy5gObjS0/diXI
	 gZ1KBf0m2SlWpcPFTZzRKZmi1/upYeRUze1/wS7MMLuKguZx9n1indbHu+1xjyLXs9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937004;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=42Qza3uS5Hj87am45gQIO9khP1lAUftFYTLhij8ZzbM=;
	b=QLjoboXXK/VFzuqQ0WNEREjCBB+vZe8J1XXhJvLkdeFnCbbAFXbywewYwuoxTyIZ7fuq
	 vH5KILPoQPA/exd9qpBulQAQ8qFWl/kJ6afRkXAPF8yGuJ1oD4PX97BKauFxl96+ocjN5
	 M6JFLIwuSJbJpImdWPx0dM7Tt6XieFoNSny5QXJQqOEIE0G2GLaKXpycZQ7L5h9uuaZP0
	 xt/f+vMHzWfPNU9P6AVe7URUNWBxoaxzDdwngTUGJrgoetYQCpiH1CWcw7U0wlH6V9bwW
	 fZlrs2+v4yAdPQWfs9PF1n76glZGPm1jI/L0OLL5E9FET1PB0qVn/MJ7bBGErIjeIuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K+gY/lud";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEADF606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+gY/lud
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B037F1F00A13
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:10:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937004;
	bh=42Qza3uS5Hj87am45gQIO9khP1lAUftFYTLhij8ZzbM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=K+gY/lud6QaKH20b0JDf2bT/tGKrnnggsuZoPLOm+Lm3sCKah2xG1cc++ahP4lrDv
	 wE1Lfcu1MhCBJz7wOMUBdfRYh+Zkpda7zCld/n2q41blp4tGSfFImqoO+C/Hdc6cpl
	 YEKTRa9ew8TxD93GzROI1XrxBxSJlTfZ98FGzeEfOhZS0XOUkD1awdMgknxINM+0aT
	 gC2kK5pLP2Ym7QgGb0ZW8fCdY5kpIfRvEfXXqafH5w3B1VRy7JZfy2XnRnaNAo57/+
	 EWFCyN9I1pr8MRk1GYO0Y7GhGJZqRrx3rxZdOKYQXwio1DgREz0Kyg8yRtng8czzUA
	 BJJVM7IEopq5g==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c39c3bb0d3so92274e87.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:10:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE5YZ8eMf9KbF+lBakKWzxeJP/74K63bCMxzwCdJIHe0P8mr4qoiOlbIRAlOvedgcvuZfH7fSv8fgM3hGk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZpxQTotM/u/mwOTKNfuf6YoIsTF1OsvI7CfkzsR0wgZUnSiKH
	uDmTKUBWzxNzxiG/9fc2WcrL/5SlowceMFPKJ1HptkSwumKL2lAPp3T5DS9kwpGzNulMPClAUvv
	mLDHVCFMQb45+rqzkLIwY4X2Vi9wWI2Q=
X-Received: by 2002:a05:6512:b9a:b0:5bf:b144:fcbd with SMTP id
 2adb3069b0e04-5c505536404mr98691e87.42.1796937003496; Thu, 10 Dec 2026
 13:10:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124100746.3887616-1-john@phrozen.org>
In-Reply-To: <20261124100746.3887616-1-john@phrozen.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:09:48 +0100
X-Gmail-Original-Message-ID: <CAD++jLkRqhVg_QZLuuct9k=kUJJBQv9EA_7FhOBM9GbNdA4pPA@mail.gmail.com>
X-Gm-Features: Aa3M54qw9F0ouK1_T4rPeaES9Hk6mkJpV-1IKvvpFfXZpSGslo7sKRLY7W4y_Sw
Message-ID: <CAD++jLkRqhVg_QZLuuct9k=kUJJBQv9EA_7FhOBM9GbNdA4pPA@mail.gmail.com>
Subject: Re: [PATCH] dt-bindings: pinctrl: airoha: limit the conf pins to the
 largest pin group
To: John Crispin <john@phrozen.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Lorenzo Bianconi <lorenzo@kernel.org>, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	Christian Marangi <ansuelsmth@gmail.com>, lei.dong@airoha.com, Linqi.zhang@airoha.com, 
	Rajeev.kumar@airoha.com, upstream@airoha.com, Weifeng.xu@airoha.com, 
	zhengping.zhang@airoha.com, linux-kernel@vger.kernel.org, 
	Conor Dooley <conor.dooley@microchip.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 11:07=E2=80=AFAM John Crispin <john@phrozen.org> wr=
ote:

> A conf node holds the pins of one peripheral. The bindings allow as
> many pins as the SoC has, so a node can name pins that do not belong
> to its peripheral.
>
> Use the size of the largest pin group of each SoC as the limit: the 17
> pins of pnand on the AN7563, AN7583 and EN7581, and the 8 pins of
> pcm_spi on the EN7523.
>
> Suggested-by: Conor Dooley <conor.dooley@microchip.com>
> Signed-off-by: John Crispin <john@phrozen.org>

Patch applied!

Yours,
Linus Walleij
