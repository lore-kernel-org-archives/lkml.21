Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672600;
	b=sCJaAste6v6MSr8ICrtb1ObMdS3ztgz8w0xgnPulvYufI/GLYhGPhqinrJpcvUIELCep
	 JY/krtdITwDhgDdN8prjK2HqTJ6L8XxEQqz8clv0h6MVzzsItIMr57w0jhpCGvKngBySq
	 pW0G7kS0/kL4Ol+woMImTj21TezFO/K1JoJ/A4yrcglVQS+n5EHv63BH79W77gcObLQvH
	 JVzTWjJdb4sYxF0nZq6a2WLYn2Ef94kNaRuuodHO4ySyGTDPA/tQbRUSbtMdlEyzYinuI
	 +B90qliOObDqed09aLeFMkSZpJr8fVjkmgVjX8hrNOEVpYwfQhASLEiPObGTa2JTqEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672600;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=UA8FkxdgjWvM1KVaOTUKbcBEtY5RYeS7KgbHAgt4458=;
	b=tkCRQDqsZFBXs5wmaQFUjEoCzM3qBit3Bl5oiifDplHkWgTxqC6FKCc9N/JRElBd+bnD
	 HzdKYJqOidvoX0xnLk87Ew5Wl3YjuSa1wzTCF85zkaLU4kJCNduFWhfhBgpsYtN5uZo3+
	 6rJcUdkH8S8f0NLMpipz53fQM3WcQmUc2Hpnt2Q1QWWfGkQzOllXF00NjIJN/d3vLi8tU
	 dK5oTt6JT+we7vxruXpcDs20UY/OnucP8e8Qc6X77CcCBj6mUf4+7wZ4AZyg/DKCXnrx3
	 vAm3ngNrzSAyUB6dsdBSYviksFtiStGMyXy6Q2AUIMmojU6Q2Os/DFcyAS6Y/xgiZKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC5C606A336
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AC5C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so970883f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:29:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672598; x=1798277398;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UA8FkxdgjWvM1KVaOTUKbcBEtY5RYeS7KgbHAgt4458=;
        b=buK+8/9VjSbJV3gA0hOW3xZ4muiN4ZIJYkfZowUJTqZ8UNXrLx77rGJxnQ/BzcXRRZ
         4cvgNfkajXDow93ZKMMnepgCdzhYLFyL79d06lZqq4SqdQSsLdWjOXfo/+8yZ1wKTPsY
         nlkv0cGxXvH8vMaB5Sx6HRzM6ozaRl6rrOtNBH6YDUSNZSW6HZuIAt/ry4w2G3hP8kq2
         tjbxHXpzmYE0fifwuYIS5R8efHMySjbt+qisU9OtIuxx31FXTNAZQ5QggNITxhLGBTQe
         7Xypnjr3aFA0tPe0e1I9xoBeaHoWT5AzEHsTPBzTaf4+0e43R2PFN5N984giMJKI49u0
         TSyQ==
X-Forwarded-Encrypted: i=1; AL+hErFPUKZOwKTMh/50WBvXVmFVKmMSrwB9Bc2p3n+q5ULPCHyD08YmJCB7jaSaKVqGKn77d9iDJ1spuNJpUG0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6+jtVceFUgW9U3DlQc+ddqDNAmKgeIC4unVd0D2xxImE6+HJ6
	Ru4YOVgc9K3Fu9K3IVFEi9wIRHZvihnweOL3vIh5Ei1Bchte0HR02SKk
X-Gm-Gg: AZFdTZenzNgR3mvjbc9TL7Ey3zrGN+RmzsfiI+VMWZlYkeCA0eMgge9VITjuSnEJezQ
	3aw0a55hkHYhhhMBYt9w+/SWsD9EBogakD6uLzUbFnt0ybaDG+TkOzuCmDIkZCVkgSecneP7FQa
	gO0MlD05F4w88XSNUD/unLki9vJnUxgCYPkHiqsoYkAYWpZ3Dn1T2ynuFDfClqEqSB/F+Z9kCow
	rmXxq7TEiSGlvRpi13NRe9/iqFsueItv+iTf1tiU9LEydoRQa7jfOTUOyP8Kct1c9Glz0/VYJfK
	LBrUg9Ycwm7DkiJxh5v/9sCWRE7XkAW1HluwpPZ0RVPy8+oHL0QytLEjxDeIAtj6qfK+vTsDHuO
	7PoJdUynh1s3nS/PkSVydllGXafL5Tzv7WdcmAEdeNk7byOHZWa8/al0lq5ikrAZ/cI7JPoH/Ld
	luQSJvXfu9lmZktwTZcOqpyZlPLZNt4lxztllINA0JpNVtfRvoXsQGYn2Jk0qt892wxKquZLA+V
	/he5uS5x0llsK0Qj3JL5H03Ov74vJkN2dD4yKfiNylooMas3N6u77I5ElntWHl7PgaxjTx2ATYb
	QPVjITmdhHZw1afpMHJ/XSTN+8Q4J/eXbs3pwUyn5W83lh99UlAe8MJpB4lR8iTjXQ5abtU8Vwj
	r0nOUOHHz7TR8Y7EOto6EMNX6xy0AI5n4fe5Ll/GT1qSWGw==
X-Received: by 2002:a5d:5f4e:0:b0:4e0:24a1:6428 with SMTP id ffacd0b85a97d-4ee5383e049mr4904386f8f.26.1797672598331;
        Sat, 19 Dec 2026 01:29:58 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm2595105f8f.31.2026.12.19.01.29.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:29:57 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Chuan Liu <chuan.liu@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT v3 11/11] clk: meson: g12a: enable rate setting for vid_pll_div
Date: Sat, 19 Dec 2026 09:29:54 +0000
Message-ID: <20261219092954.916158-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217-aml_pll_clock-v3-11-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr> <20261217-aml_pll_clock-v3-11-a4a73d5a8d9a@aliel.fr>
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
Content-Transfer-Encoding: 8bit

Hi Ronald,

On 17/12/26 19:24, Ronald Claveau wrote:
> Add CLK_OPS_PARENT_ENABLE and CLK_SET_RATE_GATE to make sure vid_pll is
> disabled and its "hdmi_pll" parent is enabled.

I tested v3 on a Khadas VIM3 (G12B, A311D), on a4b9f7723cd9 with
Jian's meson_refactor_n v4. DRM_MESON is built in, and the monitor runs
1920x1080@60 (pixel clock 154.19 MHz).

With this patch the screen goes black at boot. It is the High item
from sashiko: at "clk: Disabling unused clocks", CLK_OPS_PARENT_ENABLE
on vid_pll_div makes the core enable and then disable the hdmi_pll
chain. The enable does nothing, because the PLL already runs. The
disable drops the count to 0, and meson_clk_pll_disable() puts the PLL
in reset. CLK_IGNORE_UNUSED on hdmi_pll_dco does not stop this.

What I see:
- One second after the unused clocks are disabled:
  "[CRTC:44:meson_crtc] vblank wait timed out", then "flip_done timed
  out" every 10 s. User space comes up after about 9 minutes.
- clk-measure: encp, enci, hdmi_tx_pixel and vid_pll_div_out read 0 Hz.
- clk_summary: hdmi_pll_dco hardware enable is N.

With clk_ignore_unused, the picture stays. With only
CLK_OPS_PARENT_ENABLE removed from g12a_vid_pll_div, the picture also
stays, hdmi_pll_dco stays enabled, and encp measures 154.19 MHz.

I think it depends on the order. Here the DRM driver sets the mode
before the unused clocks are disabled. If meson-drm is a module, it
programs the PLL again after that, which may be why it works on your
VIM1. 06/11 adds the same flag to gxbb_vid_pll_div, so GXBB/GXL with
DRM_MESON=y may show the same. I have no GX board to check.

vid_pll_div has no gate, so the parent enable/disable during the
unused walk does nothing useful for it. If the flag is needed for the
set_rate sequence, maybe the parent can be enabled only there, until
the DRM driver holds a reference on the clock.

Also from sashiko: the commit message says gxbb_vid_pll_div, but this
patch changes g12a_vid_pll_div.

About the DRM part you dropped from v3: Neil suggested that my T7
display series should follow your work. Do you plan to post the
meson_vclk.c conversion as its own series? I would like to base on it,
and I can test it on the VIM3.

Thanks,
Lucas
