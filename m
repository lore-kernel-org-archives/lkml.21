Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100042;
	b=gJlA1QKoQ1DsijBcQyYox81CPEnP6h/zrg+guIqHX/tWp8fpzEAMp0EvptIkmGbtekVK
	 3VsmFzTlosz9bKnQyC+5qLtj3xYvMb7fky0oaaPgtaFBK/eE0+jxpjJ1RJWoFgFJW7X49
	 nzEDQvteYhf1oa4jPowBmWigA3kUGEvzcXuP7a7wz+mtZbjkp6gquEhzZ9b/zHXLkeFLP
	 2qHyl0Kog/atzySQzHpsOtNXYJpw56LaxdUjf4ZHmR1zZOr/cSULdLzHwtbtKyeD/fwcl
	 JZr2wrD/2MRer2/Syyr13pO19GBzMP12QD+tk+F9Unq7tTAWx1caPe01hGMWXyQxy4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100042;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Message-ID:In-Reply-To:
	 References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Correlation-ID;
	bh=7v0CilhftzdqQhBTBuKRar+qx9Oz0NYf7OpdO+PlTnI=;
	b=qyu3GjIamuDgujHjIccjDSg+gsKkiOMbz6BnTnoLy46gpeuK2S7RWIwOweUw6M7PNgtX
	 N6US7ysYIK7gUDFPF4YzHqLFEe8Qp05Uv3JOOMtkywnxS9CQEVc39WHq7Suld5m7x2iYX
	 nLuik5YuO/MphjVHfkvglmeQLArzsRf8DSrJF7K5EtipBaSCc/2WdCxjLpcFQVdHXNJz5
	 4uG4fVpZwll7RseuuCjY/0HhA9+Mex9lSfljDq5V8cWLCzbQmvow3tPMfEE8YtCr52/t5
	 XtLMhL2qVcXOSWcqzqPq4cBODzYGxF26f/G3oyjoraVJgUoR7Xj+xSoPNeUCPzLxTBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BSzeVPeU;
	arc=none smtp.remote-ip=91.218.175.45
Received: from mta0.migadu.com (out-45.mta0.migadu.com [91.218.175.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD9D8606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 18:27:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD9D8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BSzeVPeU
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7v0CilhftzdqQhBTBuKRar+qx9Oz0NYf7OpdO+PlTnI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797100038; v=1; x=1797704838;
 b=BSzeVPeUS5EjTyQcaDp/R8EGPO5cgExxvcOjs+Fi+uGEn/LHekrXK54OYcYxOfObF2dZc++p
 KgHPlQlPQFr2tH0rZEjrLlCisAnuOU53ORirKM4zWROKm3dyfDIQ3ymIrYkz0jNDd/dNYKN44Ut
 REHjOg0rBRC7/Xm32h25zQQQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b5c872f744ca9bbd;
	Sat, 12 Dec 2026 18:27:18 +0000
X-Mizu-Trace-ID: b5c872f744ca9bbd
X-Migadu-Flow: FLOW_OUT
Date: Sat, 12 Dec 2026 19:27:18 +0100
From: Denis Benato <denis.benato@linux.dev>
To: Fedor Rodichev <fedorrodicev@gmail.com>
Cc: Corentin Chary <corentin.chary@gmail.com>,
	"Luke D . Jones" <luke@ljones.dev>, Hans de Goede <hansg@kernel.org>,
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Message-ID: <b0df2b82-581f-4943-8c4a-360ffbc6e54b@linux.dev>
In-Reply-To: <20261212182323.894024-1-fedorrodicev@gmail.com>
References: <20261212182323.894024-1-fedorrodicev@gmail.com>
Subject: Re: [PATCH] platform/asus: asus-armoury: add power limits quirk for
 FX707VV
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Correlation-ID: <b0df2b82-581f-4943-8c4a-360ffbc6e54b@linux.dev>

12 dic 2026 19:23:33 Fedor Rodichev <fedorrodicev@gmail.com>:

> Add a power limits quirk entry for the ASUS TUF Gaming F17 FX707VV
> (Intel Core i7-13620H, NVIDIA GeForce RTX 4060 Laptop GPU).
>
> Without this entry the driver logs "No matching power limits found for
> this system" and reading the PPT and NVIDIA power attributes returns
> -ENODEV.
>
> Limits and defaults were read from the ASUS Armoury Crate configuration
> (ThrottleGear_FX707VV.xml, v1.0.3):
> - AC: PL1 28-135 W (default 115 W), PL2 28-135 W, NVIDIA Dynamic Boost
> =C2=A0 5-25 W, NVIDIA Thermal Target 75-87 C
> - DC: PL1 25-45 W, PL2 35-60 W, NVIDIA Thermal Target 75-87 C
>
> The issue was diagnosed and this patch was drafted with the help of an
> AI coding assistant (Gemini); I reviewed and tested the result on
> hardware (BIOS FX707VV.332, 2025-10-01).
>

Reviewed-by: Denis Benato <denis.benato@linux.dev>

> Signed-off-by: Fedor Rodichev <fedorrodicev@gmail.com>
> ---
> drivers/platform/asus/asus-armoury.h | 27 +++++++++++++++++++++++++++
> 1 file changed, 27 insertions(+)
>
> diff --git a/drivers/platform/asus/asus-armoury.h b/drivers/platform/asus=
/asus-armoury.h
> index 8a14c1a30..12297a647 100644
> --- a/drivers/platform/asus/asus-armoury.h
> +++ b/drivers/platform/asus/asus-armoury.h
> @@ -1227,6 +1227,33 @@ static const struct dmi_system_id power_limits[] =
=3D {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .requi=
res_fan_curve =3D true,
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 },
> =C2=A0=C2=A0=C2=A0 },
> +=C2=A0=C2=A0 {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .matches =3D {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 DMI_MATCH(D=
MI_BOARD_NAME, "FX707VV"),
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 },
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .driver_data =3D &(struct power_dat=
a) {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .ac_data =
=3D &(struct power_limits) {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .ppt_pl1_spl_min =3D 28,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .ppt_pl1_spl_def =3D 115,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .ppt_pl1_spl_max =3D 135,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .ppt_pl2_sppt_min =3D 28,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .ppt_pl2_sppt_max =3D 135,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .nv_dynamic_boost_min =3D 5,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .nv_dynamic_boost_max =3D 25,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .nv_temp_target_min =3D 75,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .nv_temp_target_max =3D 87,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 },
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .dc_data =
=3D &(struct power_limits) {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .ppt_pl1_spl_min =3D 25,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .ppt_pl1_spl_max =3D 45,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .ppt_pl2_sppt_min =3D 35,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .ppt_pl2_sppt_max =3D 60,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .nv_temp_target_min =3D 75,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .nv_temp_target_max =3D 87,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 },
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .requires_f=
an_curve =3D true,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 },
> +=C2=A0=C2=A0 },
> =C2=A0=C2=A0=C2=A0 {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .matches =3D {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 DMI_MA=
TCH(DMI_BOARD_NAME, "FX707ZC4"),
> --
> 2.56.1

