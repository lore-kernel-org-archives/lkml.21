Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797119236;
	b=qgInSOxH/a4MeG7jT8AVQILoZ8GNAZHyeobgHFzbfP9GAKSxlRsz5OYxxooxEzkmlPIq
	 gPwZOtX7yJ+DBcvvBHQaRLSGqPB2sHukbcePFrS1ApJIeQw8WgUrblKz6/UU5gnLCHyCA
	 oP7ObzgpTcXmEe9P6T8DYEmVy0NxGgI+F2P4PzdwRkg+1GHqur6n5Ogf+8+9RmE5hkNZR
	 loc/oxYk6vuAhuV2fjOuJ8bLAhOUySRsTjyx4KX19FrLPJuHklBrP63/sxIkl4g9T1XFV
	 CLstXliM/YJiUUd09AqgUZF3p1vQx/DXOTlfFGkzRCS04ZfsDyhbXv7KV/jYx2jndEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797119236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VCVFPYWf0CxRyJuzGiflJ0Vn/DxnppUDw0U48d2Y4eo=;
	b=yRAsRpAql9kqqV5+9KtSNY7EZ6opn3/hUthG6I1PbRwAiRZVQa8A427gq4tAzcVaf7RS
	 P3SE3UygRKQtlMRlII+wIl6Z5PLpj6aOEiqVrGZrpcYhrHbsZ4Xu3LD390blVjS0v7qQ2
	 F4UMCR7NzeNMGYEWU1TwvAM+Q2p56osokfFU/J1ICko9oBZvCg8yo90Hv5H+GNtOlObQT
	 r98tIl8IRkm2k814AyXe42lFG16C6oevc2qDUCCsAkVOgTxedPHclK7l+vuHpsLjbuA1K
	 FGsBoRcHY+nxx2KVOMXrYbAbQhoqMmlGOMhaa6EThhRRHT6Ad0OJtllRuykONrnAjUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=SSS5Rwy6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79670606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79670606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=SSS5Rwy6
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b2d14968c9so17578307b3.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:47:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797119234; cv=none;
        d=google.com; s=arc-20260327;
        b=HCX+J6Cu7mxDglez/22qL7cYAGlLRemIfadw2iAclYOK1uz/Qo+FUrMaFoETd6AZjT
         kl2rnQUwLzu+a0MghBcd50DJarICG+Xu3FDw6Hw6DaJMczNsZXT8QjBYdHW1KnLHvgFD
         9b3fEcnmmH/j8QysGdov29+2Qhi7WukwCYB6cPkXBacK5pRBdfC7Krbpp5KVaLhDJH2q
         Ci+qZqAdCdY92inkoVKlDDWrQLYS6Avf17MBsGHfbJ0dRynHO9EH3osufCygcnf2UFZl
         Gsv8F3AoHM0AKo6zUVJqRG8EESMcpP7M2TakzZ6tTKAmG0r2zcHA47qtVuPu4YWoWOim
         f7mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VCVFPYWf0CxRyJuzGiflJ0Vn/DxnppUDw0U48d2Y4eo=;
        fh=KS2V2OT/ykvjFuRyJUzPH+nSdaTTlRpr7oT8IXG7srk=;
        b=olv+dvCP+UZrS03BsbBtBkmR8XJCTQXXcGIE2OjEbyMKu55sTYdEM5znHM3WkMg0I2
         tJlJ5EUGxF3FUe+r+ekMf6jN4vGf+N/oFAmWImUdYG67nJRsosMDvmwv+/Oo7W4I2ZhB
         hkZ9HDzRsV/MUL3dJFgs4LPTZKMmBvG30GiuEAifYkKJ28SnHQjnzx1ghH6Rq9E7GBIs
         n7/MJMWqTkzErmxS/masHpfQrUCs4Ig8+jJTJq0ocvpyZV/AN4b2JrZwnHPO2f9L4310
         ZKZ8I7oMvrJDJzzY7lUQniHHTc3BbTeEodfxfQGPvhQlFTWYuvdHH8BjNWi6WCbveGUz
         FM3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797119234; x=1797724034; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VCVFPYWf0CxRyJuzGiflJ0Vn/DxnppUDw0U48d2Y4eo=;
        b=SSS5Rwy6q+0p111VUakvGpNcceiNecdabs1I4oPgb4h9aXAbUqhK151bXGXcrIDQd/
         d4ipq83eTtfa9yWfiS4TCQdE+PG0pTIiud9WjKF98ZRexGbbkR2cfPzxdfWPKsWJm7Js
         YUadWp9dEQ4dNWMdF1GXIeQmL9wsRH36aLznl9EuCoeGqB8plaiXZpn3OoRODLeI9D5+
         uWJ0MgWkjjlBDQ/Mh56cup94YjfAGA/jnHdp8db45aFr1MGMyicvxx0NqGf26/ARw6XP
         onVM9azT5W3Zc6WYVWQ1YAaP4s/HxpEAiFgJ98VvHRuNJ9Onqmw7rU4hOU48u4UxFE9G
         E2Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797119234; x=1797724034;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VCVFPYWf0CxRyJuzGiflJ0Vn/DxnppUDw0U48d2Y4eo=;
        b=fZRPuVehSfyDIT/KAlaP1wlzSnfrUlwzwCKnEieFvZB1/rR3ClJmvzLrKF72P7Or5E
         Q2143Qha0xnVM5BN9fFMZieb7C+CElKmq3r4sYayfvNcqEPKr4NMXHn0gv18Vn4+isak
         PJdsgbL8vWqjPAieMZJm6O2+9zSqf+pshuaI1zKMi7S6y/6RflvRszhk9LZzIyog9eeV
         p0v1ksGgOFjBpISImTlruRfgxFKfE3iJOj3QsS00gHBRkpJRKdiEhDcJmMbYZc8Ql3LU
         VlI7VRJGKlGmZA394IwhycKDXZgZaRMpi5xhTYVdi2xAOOoWDW3zFtxNXR/r8CL2WTnY
         dgQw==
X-Forwarded-Encrypted: i=1; AL+hErHIU9mcNuHOuEOHaZZ6CEHCCB2IE8xMFOXsfvaLpn+Gxf3S9LScTwfuiwhcEsU4crf2Jet+/Bhg257jnds=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZjh/v2Ac7LOoobmKJIvnLsbhl3Msz1sXTKMak+ljl7VKIaqbO
	MchqweMh4pJxmUPukQAldBUUHYYq2SrelptJ9jNeFVfrtNV2OcEK6Ue5I36OvKzyICzhNlM+v2V
	xMh/TEDyHFccTjzZnds50+DF8JzIX7w4=
X-Gm-Gg: AZFdTZeA7Ej08EEeSNY4sNTmD6S2mjvl7PG7pEvsIYN4wcn8K5+BLXCSMulHCccXE/r
	NMtzPRkzmR4Flx292m2mODgz84FflFFQWoKDVnKoqix/um2EyoKjkqJQD6xA+w3hD5yQ+OmOqDP
	vxxt+PHDbDw2RNo5eGTozLsgO1J5W3CFHJ4GrzUNjsBaAEH8P8ZsvH40N3/RzhCzgbWePs8qZKG
	H4uxhaR2+qoxJeKHtMjXo0Yht2CVtwfXvbN8zlis9/feTs6py1f2qhcQioz8K5X1rLxAga5CkTK
	K1cl3fGhsFuLPWIlKZGGQV1QREFLOMdIB8hqgICLaJKAv1TkQf5QFcB2/yxkelgY8QNd+GOPnfh
	4hxQi0KpEF1B3/jusg09bUaigyAbf3JEHdPhpRSbyLNunRsChShmSKaxsA8ISgdtt6KMFyg==
X-Received: by 2002:a05:690c:6893:b0:8b7:6073:2114 with SMTP id
 00721157ae682-8b7775757acmr6327797b3.28.1797119234508; Sat, 12 Dec 2026
 15:47:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr> <20261212-aml_pll_clock-v2-11-e23b60e8a3d8@aliel.fr>
In-Reply-To: <20261212-aml_pll_clock-v2-11-e23b60e8a3d8@aliel.fr>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 13 Dec 2026 00:47:03 +0100
X-Gm-Features: Aa3M54r1LOfe753yBKdWQiUmQQdxNv9da-5e1E7E56udmu9KyNji_Usywq7hn-c
Message-ID: <CAFBinCCFR5PFMz2jGqFQ9y_Ca_i2twbDfHaq1sPbGyysPjQ8aw@mail.gmail.com>
Subject: Re: [PATCH RFC/RFT v2 11/18] dt-bindings: display: amlogic,meson-vpu:
 add clocks and clock-names
To: linux-kernel-dev@aliel.fr
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jerome Brunet <jbrunet@baylibre.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Kevin Hilman <khilman@baylibre.com>, Jian Hu <jian.hu@amlogic.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ronald,

I'm happy to see this!

On Sat, Dec 12, 2026 at 9:45=E2=80=AFPM Ronald Claveau via B4 Relay
<devnull+linux-kernel-dev.aliel.fr@kernel.org> wrote:
>
> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
>
> The VPU driver currently programs the video clock tree (HDMI PLL,
> vid_pll, VCLK/VCLK2 dividers, ENCI/ENCP/VDAC/HDMI-TX muxes and gates)
> through raw HHI register accesses. Converting it to the common clock
> framework requires the VPU node to reference the clocks it configures.
>
> Add the "clocks" and "clock-names" properties describing the 25 clocks
> the driver selects, reparents and gates depending on the output (CVBS
> or HDMI) and the video mode, and make them required since the hardware
> always has them.
>
> The driver keeps looking the clocks up directly in the clock controller
> node when the properties are absent, so older DTs keep working.
>
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> ---
>  .../bindings/display/amlogic,meson-vpu.yaml        | 49 ++++++++++++++++=
++++++
>  1 file changed, 49 insertions(+)
>
> diff --git a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.=
yaml b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
> index 3ae45db85ea7..98f955b2a9dc 100644
> --- a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
> +++ b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
> @@ -74,6 +74,37 @@ properties:
>        - const: vpu
>        - const: hhi
>
> +  clocks:
> +    maxItems: 25
> +
> +  clock-names:
> +    items:
> +      - const: vclk_sel
> +      - const: vclk_div
> +      - const: vclk_div1
> +      - const: vclk_div2
> +      - const: vclk_div4
> +      - const: vclk_div6
> +      - const: vclk_div12
> +      - const: vclk2_sel
> +      - const: vclk2_div
> +      - const: vclk2_div1
> +      - const: cts_enci_sel
> +      - const: cts_encp_sel
> +      - const: cts_vdac_sel
> +      - const: hdmi_tx_sel
> +      - const: cts_enci
> +      - const: cts_encp
> +      - const: cts_vdac
> +      - const: hdmi_tx
> +      - const: hdmi_pll_dco
> +      - const: hdmi_pll_od
> +      - const: hdmi_pll_od2
> +      - const: hdmi_pll
> +      - const: vid_pll
> +      - const: vid_pll_sel
> +      - const: vid_pll_div
Can you please include CLKID_VPU_INTR in the next revision?
This is HHI_GCLK_MPEG2 bit 25 which is still poked by
drivers/gpu/drm/meson/meson_venc.c
It seems to gate the vsync clock. IIRC with that clock disabled the
vsync IRQ never arrives.
