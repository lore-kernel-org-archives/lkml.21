Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797438004;
	b=3Uof2cXgN4tUQYTwf3R1eK+6zPhw9dmekGIAGK7lLg2Cm88SvsBFfHr9yeG6OYPabUSN
	 U9ePvyOM9hMu03lbGnn3dyeYB7nlAOyr3xO9tmhbbOBwIHNmMPueEnud6PDPuxvh+Fkad
	 KBD8yC1/ddjl+DscZTM56luhQ08ChDTy7b3hGBcZT+zpqHXxSbej1BMHii/+9B/FsUtXP
	 WLco+LfstEA7E6Ok0yX9OVRgQQlX7LaID8KNJkSfbmd47mRUU83Yg67yYv4YF28bTYUdH
	 SEd7x2HztIXdqBcQEr4DcK35j+1OQqiLnrN81SqpTp5Faw/oY9dcXilK+6vVfciixXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pR7F6w8zA0+FGkVvWLmE3cCLzOeqnZ3PvJ7fl0h4Nxg=;
	b=I6gWr7Y5xYcSu76zQc62qz072CW8S2o09OGaIF6vWNF2CWysAEBqXVyo80ujnd1ZkytB
	 ulueZOsyYUyiP/8e2z1uHjizqs36aM+9kNcjP3xBjrs+vRl980KTmW3aHHvmu2yWeIeu1
	 mORyNNKzSfeHcQ2hX64lNtprQPp/r8ZHcAudYSPMAfZJRvkO8d6LjpjUubzS+kSMjpprH
	 DRf7AwEb7PQ3EWF+/fbxv8HJ9RTopC4jcQe926DU76sx8V+7H6TyzYLxkipjH1+Ueblaf
	 CX1kZaH/83mrZpKOM/RvcB5yuRGVSCGpYiFscT63IyN6ctuS5qVp+yltblwMf4rJvsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pxgFG99c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BAF4606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BAF4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pxgFG99c
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so3328577a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:20:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797438002; cv=none;
        d=google.com; s=arc-20260327;
        b=PSgSTzH14Bqq4Gkme0pY3ipDq/IZHO9M1VNDd8d7m0A+BfxGXo6ADsSXk7emXpj3zo
         tW1z1oqxnACNhTRVG8cP9iy4tWNbxUrh5Wl2gyaFLcHrZ1X9sfC9jdI6BNf4J9HB6nQd
         1xSPXMoMcHiZlahQJDM5ZzOMGITMq+JgSPGRxkHayTkOcIm1+lSTm1bCy+CzgTzkCslH
         CZ4Pqmc/gHK+n9ACNjKwvnrzbKn7siK785XtBBGpmOTXpoDeA1HzhNEk7sNw27O6+qKF
         HUFas/OH60lVBuQheEcx8EnhcYAxnv+L1/MChcRwsTzv2IPCNdIb3zg/gls9FYvMq25G
         dBrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pR7F6w8zA0+FGkVvWLmE3cCLzOeqnZ3PvJ7fl0h4Nxg=;
        fh=dbv+bhZHk8CTilx6xKi8Qi5d3OUbGskY2SSu9+jFPEM=;
        b=Qcp0efDtrwgt+fhp/dFJOQKlU2YtVXlqPaS1H6EDNiTCD0P7gcJFszr0DVwgqJ5z/t
         CVOZsdbOgr86JqDmNftQ2h19xXfK9A8mOFrLqjmGq+q1UVcEPHcAFJ3cJKR/za7WxUyg
         hlvERT47c1L2ggN0QCSPfhVJMW+1ZKNAa7DWsTdSzIfH9j8abqPSTC65KJEXTtSSN9YP
         NEKMSQFPbhQlV81E1zeo49WhepW3DZTHNwIj4kaXcKINVPJNGcMnhUN47X5Rpv2p5mJG
         u39AEVY9i+4DsQp9GjTVbm6nPzNj13yOBdEOrn0qpTU77r+mwYAN2EJJSkh3HyUkF1Ix
         HXYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797438002; x=1798042802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pR7F6w8zA0+FGkVvWLmE3cCLzOeqnZ3PvJ7fl0h4Nxg=;
        b=pxgFG99c4H2KKYoYCL1vOWXPZ4BOROdADWvqnKWbWIQ9Ipg7lRlLWT7X59uVPF3J/N
         NRSYhAp0NXNgazTD5BjxUtoYLrT/9iNaQmCAIjO45Dv8OIk1kCi/YHoaPwF+lqnjqY3i
         pxOgx7kVq0x8omT00+zb677186kEukAaaB1hBMb2DhTHM1gvLNtu++f3w/uW5+1sTWix
         Pm7xfvtJqczfOdXR7AiFpzov7Km0/f/Ioq7RxPSEk+/LkwQCX5/Lihf7ayNH4t/EW9o0
         hmr6Hmpdq9Q4v70XvKYQbBDf7UxIhfs9xlcZl9tIcIrqE1ZnnoVVBaRHwhXCskU1g3DM
         xs0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438002; x=1798042802;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pR7F6w8zA0+FGkVvWLmE3cCLzOeqnZ3PvJ7fl0h4Nxg=;
        b=CzAse3biDFeRdvpq5in2Cy2DJxueZKVxgaS2MOFX1n54MMkx0+Ba14S39VAqwoK2U2
         gPfJCJ2ZUd0bWYGJgt1Z/O757D7a86Dm9RUup5X85nfmr4+ihEzx4RaiMMs8xPwDnVPZ
         vPJh/PCYqHjQTFh2DNMKQNy2kF6jdNziWCcpZANp0Pw2UC4sa0KRm/OUN0y1GckLeDpW
         a+tYJjh+iO4FrxtSrK8lO+fcUIMG9ejZCp4hhu+ynNB8KHs58Ub+5HpqkINDUb1dFCmE
         qY77gSJXHpkpBjDMq7/WfFUlHZOlOsPYfWksK0pwV7vY+ckOzjMgBHx8GLaxxNfz4l2M
         yhig==
X-Forwarded-Encrypted: i=1; AL+hErE3BUR5LhCv48WBRUqIITjAWru3fNFudC7VSTQH80dGatUp8Ivh7b21PyVfFleoi8yHN5M+MNiqX/qPz94=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/HGeKIcsoV/USPu3vHVEIV/Nu+ViDGUulMdrTdl8xaKO4k55T
	vpHToe5LyNzC/OmWlbjCzdW5t/vZ7g8bLsoS8CZ44Sba+fchLOAA/729Rr3bE02yym41fVB6mBx
	45AnSKnuoYlzC2L/K5aKebkRq1Evo223+mBo5bLsXaA==
X-Gm-Gg: AZFdTZe5xTVbz6qXJ2tNGlUcHe4IMACk7S0EMy0SqG9Yg7w7aSyWc73NNRmgWAZS6oT
	xHBB9cWvSFlE4hZAWQWOYXQ1hY+oU90nlBaYSHBMHgoNpjqZToWMtV8hLKGDQB/0+guN0f+2kcl
	EmoTQBSA6g6eT5O4vmHKxUSsYjgXo3sBx9MwPTdVRshmZO/A7Q9yuYFuZcBvoPCs5R3P36MZdiu
	FgFfGXcV7kvGLk1cX2oJ/z5YCcAbaxW4QIHeNg0geVD3nOy2Zemu3powJazbnMNJg2LYm9rakBf
	jo+jnqrG6PK5Cv5bI4UbPuNeSZFrP/Kz05iEuhLPmtB5JUaRc3JvBCTPc/DwVl/RWfIc4ftYWIK
	AiHJsvJhHVHl8QGp1TQRwUvElrt8szZA4Xl7giz77eTw0dMHEsRGsB7R4FuaAq+ESIIzN7GVPik
	Ljvny5swVGm2s6WdMC
X-Received: by 2002:a05:6402:60c:b0:6c8:4534:b242 with SMTP id
 4fb4d7f45d1cf-6c931ea9792mr1756258a12.13.1797438001803; Wed, 16 Dec 2026
 08:20:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org> <20261216-sec-acpm-fixes-v2-1-6f20d64def7a@linaro.org>
In-Reply-To: <20261216-sec-acpm-fixes-v2-1-6f20d64def7a@linaro.org>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Wed, 16 Dec 2026 16:19:50 +0000
X-Gm-Features: Aa3M54rXfmMcHNBrFrRk3Bwsj3Gpz3zvkeoDQMbwcC4LF29dYx9xrlIh22hLd_4
Message-ID: <CADrjBPpxdZRgqB4Z_sPUZnEjy9FZB_==y2ZcRL5wc+iWP-h8Cg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mfd: sec: Mark s2mpg1x METER_CTRL2 as volatile
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Lee Jones <lee@kernel.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 16 Dec 2026 at 14:17, Andr=C3=A9 Draszik <andre.draszik@linaro.org>=
 wrote:
>
> The meter regmaps of the S2MPG10 and S2MPG11 cache the METER_CTRL2
> register. METER_CTRL2 contains the ASYNC_RD and ONESHOT_RD bits though.
> Setting one of them makes the PMIC transfer measurement data into the
> readable data registers, and the PMIC clears the bit afterwards.
>
> With the register cached, regmap doesn't notice that the PMIC has
> cleared the bit: it skips the write when the bit is set a second time,
> and reads return the stale cached value. Measurement data can therefore
> be latched only once.
>
> Mark METER_CTRL2 as volatile.
>
> Fixes: 5338709089b7 ("mfd: sec: Add support for S2MPG10 PMIC")
> Fixes: 3a17ba6557e2 ("mfd: sec: Add support for S2MPG11 PMIC via ACPM")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/mfd/sec-acpm.c | 18 ++++++++++++++----
>  1 file changed, 14 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/mfd/sec-acpm.c b/drivers/mfd/sec-acpm.c
> index dfba9e08e09e..b62372235a88 100644
> --- a/drivers/mfd/sec-acpm.c
> +++ b/drivers/mfd/sec-acpm.c
> @@ -187,6 +187,11 @@ static const struct regmap_range s2mpg10_meter_ro_re=
gisters[] =3D {
>         regmap_reg_range(0x40, 0x8a), /* Meter data */
>  };
>
> +static const struct regmap_range s2mpg10_meter_volatile_registers[] =3D =
{
> +       regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits)=
 */
> +       regmap_reg_range(0x40, 0x8a), /* Meter data */
> +};
> +
>  static const struct regmap_access_table s2mpg10_meter_wr_table =3D {
>         .yes_ranges =3D s2mpg10_meter_registers,
>         .n_yes_ranges =3D ARRAY_SIZE(s2mpg10_meter_registers),
> @@ -200,8 +205,8 @@ static const struct regmap_access_table s2mpg10_meter=
_rd_table =3D {
>  };
>
>  static const struct regmap_access_table s2mpg10_meter_volatile_table =3D=
 {
> -       .yes_ranges =3D s2mpg10_meter_ro_registers,
> -       .n_yes_ranges =3D ARRAY_SIZE(s2mpg10_meter_ro_registers),
> +       .yes_ranges =3D s2mpg10_meter_volatile_registers,
> +       .n_yes_ranges =3D ARRAY_SIZE(s2mpg10_meter_volatile_registers),
>  };
>
>  static const struct regmap_config s2mpg10_regmap_config_meter =3D {
> @@ -336,6 +341,11 @@ static const struct regmap_range s2mpg11_meter_ro_re=
gisters[] =3D {
>         regmap_reg_range(0x40, 0x9c), /* Meter data */
>  };
>
> +static const struct regmap_range s2mpg11_meter_volatile_registers[] =3D =
{
> +       regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits)=
 */
> +       regmap_reg_range(0x40, 0x9c), /* Meter data */
> +};
> +
>  static const struct regmap_access_table s2mpg11_meter_wr_table =3D {
>         .yes_ranges =3D s2mpg11_meter_registers,
>         .n_yes_ranges =3D ARRAY_SIZE(s2mpg11_meter_registers),
> @@ -349,8 +359,8 @@ static const struct regmap_access_table s2mpg11_meter=
_rd_table =3D {
>  };
>
>  static const struct regmap_access_table s2mpg11_meter_volatile_table =3D=
 {
> -       .yes_ranges =3D s2mpg11_meter_ro_registers,
> -       .n_yes_ranges =3D ARRAY_SIZE(s2mpg11_meter_ro_registers),
> +       .yes_ranges =3D s2mpg11_meter_volatile_registers,
> +       .n_yes_ranges =3D ARRAY_SIZE(s2mpg11_meter_volatile_registers),
>  };
>
>  static const struct regmap_config s2mpg11_regmap_config_meter =3D {
>
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
