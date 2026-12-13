Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797169168;
	b=HhpjcltIM2BkQAaQGQS3SLBwfagY6ONgTZGibqmxeRlk8jxTA1GqKGoB28ySa+7l3T7j
	 ksDiE5wS6udWwZQH13CR+laQQI7F4GqKprf5g6LWVkBZ2andAL/Vk0FOJhV88uhYTewUL
	 TUxym+sEdV9r7eCa2Gz5fOhmZbLnrUeFe78U/JlETBfE9FhejrjBGLmTrN4B9M4x5bfxT
	 pPI+ow1bRYFG27RH1UVCxeOhUNELaEk487UOlkcDKvrjlMRdZPBN0gikLBpUMg/OHsRKT
	 uOwQvEH/vRyvs0CbfCk7fp3hS/dAimTSjjK0ZBHNsoAxwDYBKHVfT7mOG41w80l4X3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169168;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=zdYe2qXhrZJPIS6XMHIk5IBoxdJf8aKBH8Un0GMQ8HY=;
	b=Hf3PM6F8UrZcJYasxt81/yKyRlkMiAJQ2d/6TJWBpt8GQ9kr/LdDsoS+tDTvTJH6YyjW
	 bZD5ukEIGY8wOOIKIqX/Q41y5RgzzdXcxqDNOpcqb0guWOOz/KmdvSGsie656Rlp8bX5i
	 2eX6zmH2ahmes5V9keW+lDtBeS/Vi19L+rChidvWL706VsTwXrmQ+Gz2QKQda/43wnK0k
	 bY4m873EVeELXRiuXepCmqDUacZ3XahOCeLEJzzP/Z65AmeGpclVVtsqd8idiuHqPfe39
	 Not0Wzsg0W/ifw6V64I4fi8QvmtiDiiosSFwjgs9Qo1/PLTdCHSgtEbYeFMNuT5hnFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=ZvnHFY9C;
	arc=none smtp.remote-ip=109.224.244.17
Received: from mail-24417.protonmail.ch (mail-24417.protonmail.ch [109.224.244.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D75606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85D75606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=ZvnHFY9C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797169165; x=1797428365;
	bh=zdYe2qXhrZJPIS6XMHIk5IBoxdJf8aKBH8Un0GMQ8HY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ZvnHFY9CvZMtjibnkV0bYXI5BUtCwY48TIs0p2Ij1Ulo+KQ2qAP/uS/XQs25hbAC0
	 lURlaDbyIOD//9v+/DHag7OSBoNf5KY3vcz8ogo7xA0F7sHXl19G7LJLm/yI/Tv8fP
	 ScYhzWvidH7Q8zxbu5Xk9G5g8cuMzfsfWTtS8ZGA9ElAVaUmyG7bs/mRBMN5tKeEK3
	 omGnMoHCpAMlLmvpWSqdJDrBpnckAJjYL7AO3Ymi4272W2u9SaVE1+NQfDkEgsk9PT
	 O303aSTqYLOuLZyQpMV4HrfiAvHAFXy40gIFjzmx0z5HKBrEvCbEKOypP7lRXtJh1T
	 ouw2d1394SbDw==
Date: Sun, 13 Dec 2026 13:39:21 +0000
To: Dracen W <dracen1111@gmail.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Mattijs Korpershoek <mkorpershoek@baylibre.com>, linux-input@vger.kernel.org, linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] Input: mtk-pmic-keys - fix MT6358 TOP_RST_MISC bit definitions
Message-ID: <IaRGx4JbHFzzc-YZXGghiUhxxDQRcHKL-l3be51AZ8JQFEM59WAOoF0tmFKodGvYwPRxzd7kRlNPM-vybm8Lz_TdEdfI6HwFkbm1HQAJ9cg=@protonmail.com>
In-Reply-To: <20261213133433.19460-1-dracen1111@gmail.com>
References: <20261213133433.19460-1-dracen1111@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: a7518c7ceb1e5bef1a14f2c38952f80475b8495a
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

On Sunday, December 13th, 2026 at 3:34 PM, Dracen W <dracen1111@gmail.com> =
wrote:

> On MT6358, the long-press reset control bits in MT6358_TOP_RST_MISC (0x14=
c)
> differ from MT6397:
>   - RG_HOMEKEY_RST_EN is BIT(8)
>   - RG_PWRKEY_RST_EN  is BIT(9)
>   - RG_PWRKEY_RST_TD  is GENMASK(13, 12)
>=20
> mt6358_regs mistakenly reused the MT6397 bit definitions (BIT(5), BIT(6),
> GENMASK(9, 8)). As a result, programming the default timeout (0) into
> GENMASK(9, 8) inadvertently cleared the real RG_PWRKEY_RST_EN (BIT(9))
> and RG_HOMEKEY_RST_EN (BIT(8)) bits on every boot, disabling hardware
> long-press reset even when mediatek,long-press-mode was enabled.
>=20
> Define and use the proper MT6358 TOP_RST_MISC bitmasks in mt6358_regs.
>=20
> Fixes: 994673dc6657 ("Input: mtk-pmic-keys - add support for MT6358")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dracen W <dracen1111@gmail.com>

The same patch already exists [1] (correct me if I'm wrong). Please
make sure to check mailing list before sending patches.

[1] https://lore.kernel.org/linux-input/20261126000706.15649-2-iasnezhkov@g=
mail.com/

Best regards,
Roman
