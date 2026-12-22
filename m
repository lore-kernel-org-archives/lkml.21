Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935422;
	b=d/qyLsWRA8ugs/rizPYa7M+5O7ojudDWoXiDqPp909QKmFn+koomH6k0n5V5N2yZWNl/
	 q4thDLkMixQoILuE21iBxNF6Pc25tNE/vxrNVBRywjr1R5wBKvY5SvAWXENlLrkHjiZFC
	 ldAdHw/uooPi2fXM3/QYR0M5jDJAlVV7okPMYAmKBVcEFneiaK00bB3fLv3TU/mD1bqXr
	 3dzljMiNWDjcWDjhFD1P1oQ32zxHWvFoEJ3cAjMkGVEbK/wWJwMiaCXTG8tY0lqcIRBkj
	 udfkSdPWlQDDuQxKTxmSEThNB2zFVbjN9/+Shw9CnHTKxdgMpEilUf6vfLt38rMiPuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935422;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9AqyTkl03UdPxkORnd7aQQR5GSM8Ida/GyRc8z1G7NI=;
	b=DEixrskjL5KVJnSS1Z7UcbhxiFO2HlQbqaGzOOSOc1/i3td/vuL0aBZXSdoGwt4mxPUX
	 w0wycryfxPnOtD/bQnwvRkBgjuF0v0f8KkYSG+L+fESYd1okpQFjM45BzmfoWJ8lGfhRH
	 b6qPfTMQUwifRrquRg/d0UsNzJ7xGbb1elfolBwdcuNqpzY6yjf5odbhk+a9Tr00P+diu
	 PFF7DXmypE4g+Qt3NpVUzkfXUPH7op7y5wtZDZLB9pNVLLxC9CHyzU8u1pl7ZFiSWbFJ/
	 6lM+V5J5mleb01DEagaKpkXty+EGZkSj0bdqbaP83dWb/pO4L0VhRRbbL1Gt9VBUYuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B26606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66B26606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-681ead3b7d8so640225d50.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:30:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935421; x=1798540221;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9AqyTkl03UdPxkORnd7aQQR5GSM8Ida/GyRc8z1G7NI=;
        b=eNxElSaDTKmov35az87KzS2MOKjEKfb2T8YVcq9lmhJq3yADwD336TUExS8FHad2IJ
         cVEw8v2Rk/sL7iz72pfMN49L0ac+BXcJssSqo4w4beiaFke5aplCBO/46r3gLslLdsEE
         0ybkMrBZjBC7JyZATUAq15LkIHDQJj+rsLpgXCUOw1fGJIGH5ccvnkKR7b9/WsBd+6ST
         gPmMNx2/m2nF+DTiqv0pJG9rUS9PInSLaUKfHI4FlaNpT6uDwz8tlchsm8rrXRxEX80h
         qnm2pBnBMfjthX1YGEcX6HYu6UlEo18ymhdDVH+59F2M9uSfvkKghh6ya9jFl6u+IWEC
         Tsrg==
X-Forwarded-Encrypted: i=1; AL+hErEO93gfQ8e/THCT+zvmNlxo63nxfHozKdkUIbxjI1lMCNnW3nmB7an/PV7UoKQBJ35nIapCYmVYdntJ7hg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7zInQ632Gxnj+2XTtE2SinFX7w6WYRwehC6FBk1q22aeCL3ek
	+Pwg6qVBCeHx0JoW9q0jOkXa8mG+Exvu0tQ1D8eKf/yboLnkh/PCN78yOZWwJuex
X-Gm-Gg: AZFdTZfZx1QQXZ5FBIQoK8/l24q4thiLk2Bz5MBK2nIS7NUCj1ivjTjrKBTCdgHYjzY
	QiwQkSO0+BoP0ZEywG/d3mxUbCLvbEFFxu9PtglXKkuzrbMutaL9Y3Z9hRaWnfUJfy36Fw7uUZa
	Bv53BUuSTipUoMUDZc1zB9v8V3RIuwlzcjMcvp5o48T9DRrFOWhhhhOfoBrbFhbdjzn1x2zgWpp
	HtjfNGJ31NSUZSLTB/8ykVMpNCtaOoJlUQzExD7RxCS1508K4QyZWZJQ0D2JGJ6yiIDsU05msnq
	2HiU44ZTxMs7IjaJxcq7fj6me6vpSxNjdvpkRqJ7O5HKvp3nrafb7i68fhG316ap2ilcPxBpDME
	GXXFcoIHiYhLLdNVo77DoJkTpkMxSfOP+vJqMWRur84xuyaFgfyuqS4vePyDkxEBN0gX2CC9cQm
	CBCa+hMyo8wFvrFohj7MuCgYYEXrHE5/P6C7QZFZIx/IPGaw2bgrtPaccyss3/0Y3NtRo+h2EGg
	azCHdgGt6fzM88hxFlMV65l/c0rSqNqAllPejw5cT+wsJ7nY3KR52H0TZLhbm4TIcKWtUCxFrg3
	d1V2ZO8YOc2XL5C/JwFHU1+0syK67iiDzjiEjv586Yrhngsk4PrB2Jl9Fp5uUFasr47DUDkqwtd
	5oO76aDC9m1p8ds7OQ8Nrf5hnwezp642G2hXxs43SUdymMjwcQJ6dRjSO8R9W9arHh1J4r8nBlP
	qPgdw=
X-Received: by 2002:a05:690e:12cc:b0:67d:be72:877b with SMTP id 956f58d0204a3-6820eb74f28mr395383d50.109.1797935421364;
        Tue, 22 Dec 2026 02:30:21 -0800 (PST)
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com. [209.85.128.180])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e5c522sm46754627b3.14.2026.12.22.02.30.21
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 02:30:21 -0800 (PST)
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b8f7e93005so5837907b3.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:30:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF/4beg/u+MHfpdDGxrCABvqFUMJ+PZ6sPjUYxQF9427Uq9pTg29JgFtb+vwgtXVhdeWT9WbGSsedXMP7g=@vger.kernel.org
X-Received: by 2002:a05:690e:a45:b0:680:1799:4875 with SMTP id
 956f58d0204a3-6820eb1dec4mr486607d50.39.1797935420905; Tue, 22 Dec 2026
 02:30:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202115324.269132-1-tanure@linux.com>
In-Reply-To: <20261202115324.269132-1-tanure@linux.com>
Reply-To: tanure@linux.com
From: Lucas Tanure <tanure@linux.com>
Date: Tue, 22 Dec 2026 10:30:09 +0000
X-Gmail-Original-Message-ID: <CAJX_Q+34zQPHvWyYxK4BXLTNe=BS9xm+ONYqX0FqEjETfWnjQw@mail.gmail.com>
X-Gm-Features: Aa3M54pdEAVrUzvSbHmX_XFAobyZRFX4QVy77SQ7tnmgJlquvPFSHhWCkyzHngs
Message-ID: <CAJX_Q+34zQPHvWyYxK4BXLTNe=BS9xm+ONYqX0FqEjETfWnjQw@mail.gmail.com>
Subject: Re: [PATCH] clk: meson: t7: keep the always-on PWM clocks running
To: Neil Armstrong <neil.armstrong@linaro.org>, Jerome Brunet <jbrunet@baylibre.com>, 
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Chuan Liu <chuan.liu@amlogic.com>, 
	linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:53=E2=80=AFAM Lucas Tanure <tanure@linux.com> wro=
te:
>
> On T7 boards the always-on PWM outputs set the supply voltages: on the
> Khadas VIM4 they drive both CPU clusters, the SoC core, the memory, the
> GPU and the NPU.
>
> When the PWM driver is a module, these clocks are still unclaimed when
> the kernel switches off unused clocks at boot. Each PWM output then
> freezes high or low and its supply jumps to its lowest or highest
> voltage. About one cold boot in three hangs or corrupts memory.
>
> Keep these clocks running at boot, as the S4 driver already does for
> its PWM clocks.
>
> Fixes: fab4d651b592 ("clk: meson: t7: add t7 clock peripherals controller=
 driver")
> Suggested-by: Chuan Liu <chuan.liu@amlogic.com>
> Link: https://lore.kernel.org/all/b16d8f3a-0f12-4e0e-950a-854d28481519@am=
logic.com/
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  drivers/clk/meson/t7-peripherals.c | 24 ++++++++++++------------
>  1 file changed, 12 insertions(+), 12 deletions(-)
>
> diff --git a/drivers/clk/meson/t7-peripherals.c b/drivers/clk/meson/t7-pe=
ripherals.c
> index 2f429ea86796..2876d9a5499c 100644
> --- a/drivers/clk/meson/t7-peripherals.c
> +++ b/drivers/clk/meson/t7-peripherals.c
> @@ -899,35 +899,35 @@ static T7_COMP_GATE(pwm_f, PWM_CLK_EF_CTRL, 24, 0);
>
>  static T7_COMP_SEL(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 9, 0x3, t7_pwm_parents)=
;
>  static T7_COMP_DIV(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 0, 8);
> -static T7_COMP_GATE(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 8, 0);
> +static T7_COMP_GATE(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 8, CLK_IGNORE_UNUSED);
>
>  static T7_COMP_SEL(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 25, 0x3, t7_pwm_parents=
);
>  static T7_COMP_DIV(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 16, 8);
> -static T7_COMP_GATE(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 24, 0);
> +static T7_COMP_GATE(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 24, CLK_IGNORE_UNUSED)=
;
>
>  static T7_COMP_SEL(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 9, 0x3, t7_pwm_parents)=
;
>  static T7_COMP_DIV(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 0, 8);
> -static T7_COMP_GATE(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 8, 0);
> +static T7_COMP_GATE(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 8, CLK_IGNORE_UNUSED);
>
>  static T7_COMP_SEL(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 25, 0x3, t7_pwm_parents=
);
>  static T7_COMP_DIV(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 16, 8);
> -static T7_COMP_GATE(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 24, 0);
> +static T7_COMP_GATE(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 24, CLK_IGNORE_UNUSED)=
;
>
>  static T7_COMP_SEL(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 9, 0x3, t7_pwm_parents)=
;
>  static T7_COMP_DIV(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 0, 8);
> -static T7_COMP_GATE(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 8, 0);
> +static T7_COMP_GATE(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 8, CLK_IGNORE_UNUSED);
>
>  static T7_COMP_SEL(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 25, 0x3, t7_pwm_parents=
);
>  static T7_COMP_DIV(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 16, 8);
> -static T7_COMP_GATE(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 24, 0);
> +static T7_COMP_GATE(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 24, CLK_IGNORE_UNUSED)=
;
>
>  static T7_COMP_SEL(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 9, 0x3, t7_pwm_parents)=
;
>  static T7_COMP_DIV(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 0, 8);
> -static T7_COMP_GATE(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 8, 0);
> +static T7_COMP_GATE(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 8, CLK_IGNORE_UNUSED);
>
>  static T7_COMP_SEL(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 25, 0x3, t7_pwm_parents=
);
>  static T7_COMP_DIV(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 16, 8);
> -static T7_COMP_GATE(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 24, 0);
> +static T7_COMP_GATE(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 24, CLK_IGNORE_UNUSED)=
;
>
>  static const struct clk_parent_data t7_sys_pclk_parents =3D { .fw_name =
=3D "sys" };
>
> @@ -1015,10 +1015,10 @@ static T7_SYS_PCLK(sys_ts_gpu,          SYS_CLK_E=
N0_REG2, 31,   0);
>  static T7_SYS_PCLK(sys_ts_nna,         SYS_CLK_EN0_REG3, 0,    0);
>  static T7_SYS_PCLK(sys_ts_vpu,         SYS_CLK_EN0_REG3, 1,    0);
>  static T7_SYS_PCLK(sys_ts_hevc,                SYS_CLK_EN0_REG3, 2,    0=
);
> -static T7_SYS_PCLK(sys_pwm_ao_ab,      SYS_CLK_EN0_REG3, 3,    0);
> -static T7_SYS_PCLK(sys_pwm_ao_cd,      SYS_CLK_EN0_REG3, 4,    0);
> -static T7_SYS_PCLK(sys_pwm_ao_ef,      SYS_CLK_EN0_REG3, 5,    0);
> -static T7_SYS_PCLK(sys_pwm_ao_gh,      SYS_CLK_EN0_REG3, 6,    0);
> +static T7_SYS_PCLK(sys_pwm_ao_ab,      SYS_CLK_EN0_REG3, 3,    CLK_IGNOR=
E_UNUSED);
> +static T7_SYS_PCLK(sys_pwm_ao_cd,      SYS_CLK_EN0_REG3, 4,    CLK_IGNOR=
E_UNUSED);
> +static T7_SYS_PCLK(sys_pwm_ao_ef,      SYS_CLK_EN0_REG3, 5,    CLK_IGNOR=
E_UNUSED);
> +static T7_SYS_PCLK(sys_pwm_ao_gh,      SYS_CLK_EN0_REG3, 6,    CLK_IGNOR=
E_UNUSED);
>  static T7_SYS_PCLK(sys_pwm_ab,         SYS_CLK_EN0_REG3, 7,    0);
>  static T7_SYS_PCLK(sys_pwm_cd,         SYS_CLK_EN0_REG3, 8,    0);
>  static T7_SYS_PCLK(sys_pwm_ef,         SYS_CLK_EN0_REG3, 9,    0);
>
> base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
> --
> 2.56.1
>
ping
