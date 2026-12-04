Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796404804;
	b=T7jvz6KH7gJHEOnqjRC2lrBCSSqOYzjE7Vpz8HoVPhGi9cHLHhA7Z9areC1ZTmBs3SmP
	 oh99F4gV98jeI8eWW4il6jNLp0fvinPJUaPD9GCoETbtllIOlS/5UzWo4I5IHJ4s8ERcw
	 /3JN23kAbdrd1OMMzM2AgParpP4JPdhwQuIqCvZx9qw/WFLX4cU1Z7p3mT8N4GAudFWTx
	 EPqon9GxaKlSOS0enj2TU+sgV5gFCbnQDMEVWugsfvrDKgFp3LB3apr3y8QYx0VsSD/OP
	 fWqSpnerqtj9vB6ImXWGGflOX6yS9bhc54tmsdoVsc+GJARlKUMZ3ETCtpV8vz3U8Kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3OuBKJJLnv7kGjXXLm+Cz2nK7nCE+EfplO0oRWFRmr0=;
	b=k2ijoW/SVfQLhGSnwT31QC2X56UUoNKYfI3kxiuIpJRTpLkDvN4KfvxmC0HTx00ht7mv
	 VOXuLeA2eHMww9m6FEB+rGJ2V61Ahe5kXxIdN7QdwbXZxUG0yxo3MUbs1K5yErerLr1TD
	 Jmf/qnvC5WNr7JfZ8IpavVCSqRSQgYeLTubVcWr20+K5Y2Q6gFRF5aZvhy6T3emY2rIV9
	 3VQEHlg1lUmsrmAXvABLNyFyET1b82TFgOTJQhQQPNlyH2aW/mMAXffW2HD6+tBypNwq4
	 Pf7z9jk9dp145vsuNYUMf4X1cOSlI/aAeM67z1JtTxvRGoSYLY5hJaQP7JkWeeywMuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PcFHP9CW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D4DD606A339
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D4DD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PcFHP9CW
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso1492499a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:20:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796404802; cv=none;
        d=google.com; s=arc-20260327;
        b=LS7hMuQKR9eV9wYZ/UlYa8rhInQBt6TSGafohXOYMwOhnIzZitP9Ppe3VLPYL+bErS
         5uitBippYlhWj2m+5SBiLowqcuDjHgDYb2DsZN6juyG9/NujbvNgzYgpCnhFur/Bu65W
         F2uq00W/Q/1HBz8PK1iV3Pq22V659nMYLbobe/Y4aGIAYmIVFWutvcpDEHQZ0M+97WvT
         dDwPzUFMlgeUUT9qT/x9m3kWmPsQ+OVWbBB6Av+T7XJE3qpG3IMVgQ1YM4mDS+aBhRnV
         cbHeTe/v3fkGWLkSRXAAhKe2aH8/RN6UjltkhpYp38DVsJGk67Ubv9wiRX2wAvuvrVTR
         M0hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3OuBKJJLnv7kGjXXLm+Cz2nK7nCE+EfplO0oRWFRmr0=;
        fh=qvezbowi0QHPc02DJa6ld8qvIzu2Kq4cSAYNo7wOeJU=;
        b=UGDKiz6+gXXG/ctx2aDotzHphUH/KEGf3Xdc03BDPH1z0F4tWrRDd1mdXL54dDMDhN
         +SiiD6Eq2QJ2OkvR9O7ue70D5zm5GVDtTrhWJxWPm+Tgj3w2QZ/3wuMSuW5TOJ5yqiD/
         +hu7cgpUrQzPxfcV8+cciqQTKvYB/uMFcAyYnJWWKurAsnNHR9QT/j3o6F2rsQ/2rB0h
         7TEkKMgyMIlea5kcHw1mrCibjOKDwcQUiixWJE6nCzgyIZWTygD5YIPjpvlB8DFXmy/k
         BJpLYeBrasukLHFj8cOj+UXDiX6RISc2XK00aDsZ7eYIqP+4pbiG+W4Z0jTjYEv6xR5a
         Z1zQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796404802; x=1797009602; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3OuBKJJLnv7kGjXXLm+Cz2nK7nCE+EfplO0oRWFRmr0=;
        b=PcFHP9CWj2NP1iKplgqqmg6tdWOuhxKkvccsQZPVt2flZld7n5DWcViqYpyVx67r6i
         QxDqZqhhj8AKJfh5T3K1z88nCHAEJkW37wkZJXrDof9X2jXfIQJZIo8XvxJ/gOSeSDcv
         ZssTFaxURjJf9IHXkBdAvEQd/wqCfazufCv7ynwOI6kwOQCK5Ds4/LJrRtn7dl2YGP8M
         RzEkjVxh0snsA4IZZGGusN98hePbmo0qDnB/ZnuOm5Zn4A2UfvojXtKva+P6eqfnDbQl
         wj1E9nkl59NWdGiYoKC2NYp2i8ge9W84CSv1p6uYHzV/tg1lo7IpwQa07P7775GjlEv8
         lVMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404802; x=1797009602;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3OuBKJJLnv7kGjXXLm+Cz2nK7nCE+EfplO0oRWFRmr0=;
        b=wgdHNdOCWBW0tjs4kqnLFtdI5yL/LjCSAapFKatyJxB/iaYEDI45SuVnRfoUTQpfIx
         AO/jAbAgKu6pnK47ZzEkd0NmqOfkZEgOhpgFOhv2ssuqD2ngHl6URZe0tzDDUOxYaafn
         uc76mpLMePBuhqkyVcEJ4V7K3TFZvCTmXAy8mtCv/0F2IBvib7ZwlJrWjMxmo+3ntPf5
         tdlcR2lyuUk7rz29Wp4hACgDOIULMv6losGXJJGCyNwnHM+sHE0V5kdE/9BhYroKJGek
         fmm1fbV+HW7o66YgoyWpjW9cDcoS/vgf7N2+yETH37zrUqbO4xVf5eRjIRBixZRrAe0k
         CA1w==
X-Forwarded-Encrypted: i=1; AL+hErGPFVxfA7H/IrBkGxmRTwfX9gICTmP3f4LDbzZVW5pz8Q1r+b64iRN8ZxrpEYf5w0dZq2zPv6oEUrN9GAY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hKW8PVa3HVKeBzHaxGBSSvQYtR9VFE/tiojMOebl3yZNsK1YO
	U35CxeLCSJlpTBa50XYmIoORu1+LIdBtS7tsvVVYJmYDtyesWY67tdiB7zpnnjfLJAcxwsS6IAn
	Y7BrhShsFX47TKHsijlpCDPwqjKcMbr9EtEVolC9ksg==
X-Gm-Gg: AZFdTZf4z5QPoh1xD9Wd3PD1HsKcmHUremKUtYtGCGGFXoxg+IA9LEXa6rpd+zHRvND
	llfKrKpzTEDAqDwA2tssbB5F07uTGytyfutS+fkuxPFUCa1DVsdnBAvvRmt2/aIj8UaR57Izpjq
	lcW6Vx5xDJwttxnR6m6fBxD7IRQ6sfesd66HwjnkOtVXrnIjA42yWRneq5cu1cp9q005Z4IiDoY
	hK2btGvb7OUtFvJfsHG84CUDIWTvLGIJJQnCPX2EoDKdGnOijVaTfobWmlErR08/mz2qlTG6WAN
	r9o9lip9gjAH/TykZuJEsTREL7t1iCgVOPBRKRTpFcqVnuvUg+F+Ls4eFEIaObrhAbRr5aFh7aF
	5pS9MwI7E9RfT5PNznfeSmYTw6nvs0dI8eRQdmcD6TCe6wlafFsY30saHqWqGkvsbzABsP2L7
X-Received: by 2002:a05:6402:5d2:b0:6bb:db98:d963 with SMTP id
 4fb4d7f45d1cf-6bcc135670emr1763122a12.7.1796404801861; Fri, 04 Dec 2026
 09:20:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CGME20261203145336epcas5p15df887955fa75c8fa2d41fc0790703e2@epcas5p1.samsung.com>
 <20261203151046.1562399-1-raghav.s@samsung.com> <20261203151046.1562399-10-raghav.s@samsung.com>
In-Reply-To: <20261203151046.1562399-10-raghav.s@samsung.com>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Fri, 4 Dec 2026 17:19:49 +0000
X-Gm-Features: Aa3M54qIf3opMFUC4rRDRHP3-Ml8ORH5OAmPCN9xbzyzS2Cg7yE2FM6VlA-Qf4I
Message-ID: <CADrjBPpt+LngE_8VKbHHeGuDi9wQB7tBBfVc7bbUHos=j8fh1w@mail.gmail.com>
Subject: Re: [PATCH v4 09/14] clk: samsung: exynos8855: add block hsi clock support
To: Raghav Sharma <raghav.s@samsung.com>
Cc: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com, 
	alim.akhtar@samsung.com, sboyd@kernel.org, bmasney+clk@redhat.com, 
	jbrunet+clk@baylibre.com, robh@kernel.org, conor+dt@kernel.org, 
	linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com, 
	pokala.reddy@samsung.com
Content-Type: text/plain; charset="UTF-8"

Hi Raghav,

On Thu, 3 Dec 2026 at 15:12, Raghav Sharma <raghav.s@samsung.com> wrote:
>
> Register compatible and cmu_info data to support clocks.
> CMU_HSI, this provides clocks for HSI
>
> Co-developed-by: Alim Akhtar <alim.akhtar@samsung.com>
> Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
> Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
> ---
[..]

> +static const struct samsung_gate_clock hsi_gate_clks[] __initconst = {
> +       GATE(CLK_GOUT_HSI_CMU_HSI_PCLK, "gout_hsi_cmu_hsi_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_CMU_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),

This patch doesn't seem to follow consistent name mangling. The above
gate looks consistent with gs101,  in that "ipclkport" was dropped
from CLK_GOUT_HSI_CMU_HSI_PCLK and gout_hsi_cmu_hsi_pclk.

> +       GATE(CLK_GOUT_HSI_SYSREG_HSI_PCLK, "gout_hsi_sysreg_hsi_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_SYSREG_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_UFS_EMBD_ACLK_HSI, "gout_ufs_embd_aclk_hsi",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_UFS_EMBD_IPCLKPORT_I_ACLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_D_TZPC_HSI_IPCLKPORT_PCLK,
> +            "gout_hsi_d_tzpc_hsi_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_D_TZPC_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),

However, "ipclkport" is present here and in many of the other gates.
Can you please make the name mangling consistent throughout the
driver?

I prefer following gs101 and drop ipclkport part (leaving it only for
the register offset macro).

Thanks,

Peter.

> +       GATE(CLK_GOUT_HSI_ECU_HSI_IPCLKPORT_PCLK, "gout_hsi_ecu_hsi_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_ECU_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_GPIO_HSI_UFS_IPCLKPORT_PCLK,
> +            "gout_hsi_gpio_hsi_ufs_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_GPIO_HSI_UFS_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_PPMU_D_HSI_IPCLKPORT_ACLK,
> +            "gout_hsi_ppmu_d_hsi_ipclkport_aclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_PPMU_D_HSI_IPCLKPORT_ACLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_PPMU_D_HSI_IPCLKPORT_PCLK,
> +            "gout_hsi_ppmu_d_hsi_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_PPMU_D_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_S2MPU_S0_HSI_IPCLKPORT_CLK,
> +            "gout_hsi_s2mpu_s0_hsi_ipclkport_clk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_S2MPU_S0_HSI_IPCLKPORT_CLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_S2MPU_S0_PMMU0_HSI_IPCLKPORT_CLK,
> +            "gout_hsi_s2mpu_s0_pmmu0_hsi_ipclkport_clk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_S2MPU_S0_PMMU0_HSI_IPCLKPORT_CLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_S2PC_HSI_IPCLKPORT_PCLK, "gout_hsi_s2pc_hsi_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_S2PC_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_SPC_HSI_IPCLKPORT_PCLK, "gout_hsi_spc_hsi_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_SPC_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_UFS_EMBD_IPCLKPORT_I_FMP_CLK,
> +            "gout_hsi_ufs_embd_ipclkport_i_fmp_clk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_UFS_EMBD_IPCLKPORT_I_FMP_CLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_UFS_EMBD_UNIPRO_HSI, "gout_ufs_embd_unipro_hsi",
> +            "mout_clkcmu_hsi_ufs_embd_user",
> +            CLK_CON_GAT_BLK_HSI_UID_UFS_EMBD_IPCLKPORT_I_CLK_UNIPRO,
> +            21, 0, 0),
> +};
> +
> +static const struct samsung_cmu_info hsi_cmu_info __initconst = {
> +       .mux_clks               = hsi_mux_clks,
> +       .nr_mux_clks            = ARRAY_SIZE(hsi_mux_clks),
> +       .gate_clks              = hsi_gate_clks,
> +       .nr_gate_clks           = ARRAY_SIZE(hsi_gate_clks),
> +       .nr_clk_ids             = CLKS_NR_HSI,
> +       .clk_regs               = hsi_clk_regs,
> +       .nr_clk_regs            = ARRAY_SIZE(hsi_clk_regs),
> +       .sysreg_clk_regs        = dcrg_memclk_sysreg,
> +       .nr_sysreg_clk_regs     = ARRAY_SIZE(dcrg_memclk_sysreg),
> +       .clk_name               = "bus",
> +       .auto_clock_gate        = true,
> +       .gate_dbg_offset        = EXYNOS8855_HSI_GATE_DBG_OFFSET,
> +       .option_offset          = CMU_HSI_CONTROLLER_OPTION0_CMU_CTRL,
> +       .drcg_offset            = EXYNOS8855_DRCG_EN_OFFSET,
> +       .memclk_offset          = EXYNOS8855_MEMCLK_OFFSET,
> +};
> +
>  static int __init exynos8855_cmu_probe(struct platform_device *pdev)
>  {
>         const struct samsung_cmu_info *info;
> @@ -2344,6 +2516,9 @@ static int __init exynos8855_cmu_probe(struct platform_device *pdev)
>
>  static const struct of_device_id exynos8855_cmu_of_match[] = {
>         {
> +               .compatible = "samsung,exynos8855-cmu-hsi",
> +               .data = &hsi_cmu_info,
> +       }, {
>                 .compatible = "samsung,exynos8855-cmu-peric",
>                 .data = &peric_cmu_info
>         }, {
> --
> 2.34.1
>
