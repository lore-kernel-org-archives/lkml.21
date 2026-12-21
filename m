Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.32.96.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891405;
	b=g2wWtiTCWUzX69K2zEF/cemgiAesRhRojl9LISmHWJ6WQovENXPbERlU/+e23zclx2S+
	 VmiZcTJP6gFapsLpXYsXlcMa3uBlSVRyuUcB7tgmtSE1NmaIx1SmebLbA4tP2eEkW3auN
	 vupDyi8a7/kc2krBGDOtlJ0CX4fgIDs3n9qJtBMx12zDtJFkOgxtoN1k3uLtxWXfcmhz3
	 5XbbO0YBcjeMA5TlBOT9tWQ+/kAeHAogSzTaWAJqCHA/Cy0twCPWj2+ag+i/DzmN65JLs
	 3U2LkOpfA2vBdQBf/YVIbMfmHnMvxyzpg1zk5Jkca2paeCHUoAvTuEk+LE+iO/aCyew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891405;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:From:
	 Subject:To:CC:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 DKIM-Signature:x-ovh-tracer-id:X-VR-SPAMSTATE:X-VR-SPAMSCORE:
	 X-VR-SPAMCAUSE;
	bh=jEbGQkeGxefYFj5FpvtvOxf0L7agAnnWzyIki6iu1sA=;
	b=yRi1yc8L51P4G3rIcBy8JvX5xsXqDwH5q8AIBr7vUBpHFjsvDP4zcXhfTUZEBsuVcOYl
	 TqB0n0ZtN2h8sVtfB76L7Mrsh9sTFY2sbcouy0qLKfCBRkCqAujBCBKKNJ30RnPdLgpTZ
	 eyTixmJkl8UHvckNsGk1VcDg/sqU3A6ohJ2tF6/0IuzI94lxOQl0UfbqTUSSrbP2QbVb8
	 Ya8j93xEPtDNFXSYTehdznkMoJAB3OV7xAFbPe7gCj7DX3didqLIcsCFub0im64LxfeW1
	 pexZCufEgXhwdsd37pmPtE4D17PPmTofZCMtLYGBiIEuARlwxqhCPAT8ZdX1+SnTB0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aliel.fr;
	spf=pass smtp.mailfrom=aliel.fr;
	dkim=pass header.d=aliel.fr header.i=@aliel.fr header.a=rsa-sha256 header.s=ovhex24454-selector1 header.b=is+Tcr7b;
	arc=none smtp.remote-ip=178.32.96.110
Received: from 11.545.mail-out.ovh.net (11.545.mail-out.ovh.net [178.32.96.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C3A606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0C3A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aliel.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aliel.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aliel.fr header.i=@aliel.fr header.a=rsa-sha256 header.s=ovhex24454-selector1 header.b=is+Tcr7b
Received: from ex.mail.ovh.net (unknown [10.108.54.185])
	by mo545.mail-out.ovh.net (Postfix) with SMTP id 4jtXfW5qK7z9s3q;
	Mon, 21 Dec 2026 22:16:35 +0000 (UTC)
Message-ID: <d12c13f2-03a1-4958-a7f1-60462b7db9b7@aliel.fr>
Date: Mon, 21 Dec 2026 23:16:34 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Subject: Re: [PATCH RFT v3 11/11] clk: meson: g12a: enable rate setting for
 vid_pll_div
To: Lucas Tanure <tanure@linux.com>
CC: Neil Armstrong <neil.armstrong@linaro.org>, Jerome Brunet
	<jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, Brian Masney
	<bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, Martin
 Blumenstingl <martin.blumenstingl@googlemail.com>, Jian Hu
	<jian.hu@amlogic.com>, Chuan Liu <chuan.liu@amlogic.com>,
	<linux-amlogic@lists.infradead.org>, <linux-clk@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
 <20261217-aml_pll_clock-v3-11-a4a73d5a8d9a@aliel.fr>
 <20261219092954.916158-1-tanure@linux.com>
Content-Language: en-US
In-Reply-To: <20261219092954.916158-1-tanure@linux.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CAS5.indiv.local (172.16.1.5) To DAG11EX2.indiv.local
 (172.16.2.112)
DKIM-Signature: v=1; a=rsa-sha256; d=aliel.fr; s=ovhex24454-selector1;
 c=relaxed/relaxed; t=1797891395; h=from:to:subject:date;
 bh=jEbGQkeGxefYFj5FpvtvOxf0L7agAnnWzyIki6iu1sA=;
 b=is+Tcr7bG3ilJ63+BUE9lGe2eSUqIyTiGyrw8RHi8UX4cMBKalBBaDm6aZ9aZ9L/Uzq7Y5bVmLm4rP6a8DaB32xM256TrmcGxXYIs7imPmOWBwkkmc8vHVlFH+fwvIAUKl2v9rSD3oKkHJNJVD6dXbdtcYNaU+bnpm51ezy3ePPo9F8e/LB2oFfgYCi4YtsG9SKjSZMO9k3IGs+37Ty2Ono0RxGDF98DH12B08mU8ISXV8bz1K7qMEzLATIYDjFnwMxZffK50KMpk2uAYR4t9RmamTylrpx0E7/0ROsMtQij1YhQ3MSmvWztunWUUq4LDvieCnQbzV9N1wxeHfGlEQ==
x-ovh-tracer-id: 11908643317420592444
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGRz0PNYoNm3cguc+ShDKDrxY2YGe6RMfku8LxGxvy0Sq+j8SjoIBPTy3/NnE+Ccl2A8S2q8Gjcd1i/CYaiHXAgUPj6KlkTz7WpAnP7/BkTiFmjYF3f3wPBZxJUqOTwS0gi1Szmap/E6Tb/76NN7WkMQHwBhhl2gkjUHPE6I2C/gsOte6E3A4f7ppjNW/imesXyinRS9I9u3IXQacX3kyl7kQOx6RZCQMhUDudp5lvYHhG0sYj2548ikkorn42R5l/dZ7LEwaEsDwex+xQhGViyQ2tMZCB/jvLDqtey9DL//SO+S45Z3YOI6gSa98SE0s+fc2YUeePJYhlj64TYuEShmcAKlZ/qyxzD5EVhsdooh1iemjYIlstiK6WlKnbyMXwUTvQ8orJXx3VkNKWneWcn26vxRq1rOaBiCIxaGuGvS6LjW1FYrveB+TmYtPC92VXBoTg0LqJTXLtsfvQgBQkhVgMREQUqUJn4tZzQLeR9KOCbXnspbWuQdURZ1yGeGDMTrFPbQ7oylDqUGeSmtxwMnHSUDHxcTNLDBBZMhiV7w9Hs+aR0OrnN9M4yNT2B1JAmoyQ6UH12tCvfh+jWbt6qt+yhCfAJWiAeqXEnR/NSOmdcPVOCbwUlXA9BI0s1dARcBAy5vOPtaYYiYxBuwaPJW/27SIP3FrmKle1UiHgTNQ

On 12/19/26 10:29, Lucas Tanure wrote:
> Hi Ronald,
> 
> On 17/12/26 19:24, Ronald Claveau wrote:
>> Add CLK_OPS_PARENT_ENABLE and CLK_SET_RATE_GATE to make sure vid_pll is
>> disabled and its "hdmi_pll" parent is enabled.
> 
> I tested v3 on a Khadas VIM3 (G12B, A311D), on a4b9f7723cd9 with
> Jian's meson_refactor_n v4. DRM_MESON is built in, and the monitor runs
> 1920x1080@60 (pixel clock 154.19 MHz).
> 
> With this patch the screen goes black at boot. It is the High item
> from sashiko: at "clk: Disabling unused clocks", CLK_OPS_PARENT_ENABLE
> on vid_pll_div makes the core enable and then disable the hdmi_pll
> chain. The enable does nothing, because the PLL already runs. The
> disable drops the count to 0, and meson_clk_pll_disable() puts the PLL
> in reset. CLK_IGNORE_UNUSED on hdmi_pll_dco does not stop this.
> 
> What I see:
> - One second after the unused clocks are disabled:
>   "[CRTC:44:meson_crtc] vblank wait timed out", then "flip_done timed
>   out" every 10 s. User space comes up after about 9 minutes.
> - clk-measure: encp, enci, hdmi_tx_pixel and vid_pll_div_out read 0 Hz.
> - clk_summary: hdmi_pll_dco hardware enable is N.
> 
> With clk_ignore_unused, the picture stays. With only
> CLK_OPS_PARENT_ENABLE removed from g12a_vid_pll_div, the picture also
> stays, hdmi_pll_dco stays enabled, and encp measures 154.19 MHz.
> 
> I think it depends on the order. Here the DRM driver sets the mode
> before the unused clocks are disabled. If meson-drm is a module, it
> programs the PLL again after that, which may be why it works on your
> VIM1. 06/11 adds the same flag to gxbb_vid_pll_div, so GXBB/GXL with
> DRM_MESON=y may show the same. I have no GX board to check.
> 
> vid_pll_div has no gate, so the parent enable/disable during the
> unused walk does nothing useful for it. If the flag is needed for the
> set_rate sequence, maybe the parent can be enabled only there, until
> the DRM driver holds a reference on the clock.
> 
> Also from sashiko: the commit message says gxbb_vid_pll_div, but this
> patch changes g12a_vid_pll_div.
> 
> About the DRM part you dropped from v3: Neil suggested that my T7
> display series should follow your work. Do you plan to post the
> meson_vclk.c conversion as its own series? I would like to base on it,
> and I can test it on the VIM3.
> 
> Thanks,
> Lucas

Thanks for your feedback Lucas, very interesting.
I will send a new version of both series tomorrow.

-- 
Best regards,
Ronald
