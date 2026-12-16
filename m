Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436051;
	b=lDQ1ss6nRE37SsYC7fR8OH8OOc+F3g8gXcalWC+1ci866a7BHXFyE/7eAlknb5aoRZn/
	 KDsPDlXaMLZlpbkGwJR3E/28b9XZJpYTGOn+iLOwZV0C1sLccIgsR7LScvl6TvgOF/aqm
	 Tp/J9kPXXA3FgvKR4I9FTr+ZTel+arMf4ns9Qnfnyx8hQXhzHqhtjR0psCl7oOIsiXGUR
	 mTDV0mAthhJOpyAX+FdtNBnThvpgxOiddrWLUcLnJONEUEqAFmNBxWDwm15XokcRPpeyC
	 4/V3Q6MwUu5g69rkPYWn/Vx+qWve03JdAGvpcoZsF2ACXBY3ecXI01YppsMaMZ/NEIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436051;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Yf7saH7Jf1lpgjm1dkk5CoEzuj/1nT3jN+v1cGKQTDA=;
	b=r4VhzH4eT1kiqF2/dFl2Usu1s0rghYXYlGeW3J4YnixdbPVt7Gvjm965uAmcNTn3MJCu
	 3WiriFYiu5gkkmjGeJdlk5XcDwosPOJksaDh/qtGui0ohFa+r9wnf/M6KgKfaViGqxnEb
	 pe3hh0txlZp5a9Ww6m1ATTODoz8ArGnslFPLIADz439mJCuf1vVYWK9LKNBtjlgvRFhkS
	 ANG/u53rrGmAWSrWjIvDchWC4F4coEZuW2CRTMJ0n4n3VRB9nJluxLQn5PqIdiq6kY29A
	 4qZ+55dT+LMKaR5ZhZ8p0uo0hjgZQs5aXPKtF7KR36T7uDBLFIIIGcIWK9S9dGS/gvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2692B606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2692B606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491846221ffso1522657f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:47:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436049; x=1798040849;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yf7saH7Jf1lpgjm1dkk5CoEzuj/1nT3jN+v1cGKQTDA=;
        b=ydXMDoOlYFHnvtk2YSJyu8+qKH2ZtZ8SF9Bvaye0efuZmSRpjCzVl6yU7oEpNGhQ8F
         dYAJvsb4jPjPgtH/wAarcFPB7hAdtUo8erWd0VVZr++0iPBXell6JyLvknB9NqN8hEqS
         QR+KfCCDC3YV3au4IRsGtJudbP+CkWxZN7+zhvBaQ7LeODcXCBqvc4er5uv/ETfRXbU5
         DRJEzHqN6czHVA1AO+51wvMurCCmhfeoRauGetSgu4niDfuiGt02Ie1D7juImWKoRzPr
         Om3h7I57/1ISRW5l8oQuldwjncs+K5MKTJiunG8InENG65U52w3h3ws2QvGszETQoCyp
         2Emg==
X-Forwarded-Encrypted: i=1; AL+hErHRuPnAJJyxYu4X2knm06NPlguRTK0HjukN3eDoZ6kbSxMqB3DICnPfBUt40+m0EAbY0pR2T+DtBEtjJ6o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvvwP/O3cq5i1GwnkmXzKFQsZXSE0NfJmk1SO1u+ys6oUY92DH
	mOTMyeajkyBU3Z0vLD15zwJDNdU4RDHNNUSlm3L+Dd30u3R+2jq1hJ//
X-Gm-Gg: AZFdTZd+TRxYKttMPk6gphp/c1xI8JNzZt4vYzTShNc+iZ1sI/1YvypIRoY/l3yotrt
	NajAE38t+q4xSduatuy8JWA/fOpRCx/TGIYpGJfaXhxfEmkGwVQKfZ5WV62eTyMT36oFskt6EQX
	WMPU9aFAm63xS3uSj961PIkx53zAuU+wFDH9n+PDZu8fHfN6Y08lzfYFmkCAR5+JWZpr6wJ5aKo
	59lmCV6RxirhVOkBjLNvHtqVxFQhV1k/X347X8gHCPeO4cXnSK6XR3VmSN7mEHDk9FOZrbquW5Z
	1Pa9GJ6H/siLj//2QGG/cGY4SMlBkd9+zqsciKJEDy4lEW4iZ5amZK+9qArIq47miyQ/YCLj1f6
	XwvLqRXB6Ns74F2bjdy20bcns2nMuS1X35qcjORdxcRAESQgNTwtxw/KN8Cvw28zFtdveUqA7Ez
	jEiqC61z6Z+OBtrC+1BVCm5tSUtnwaEHhVC74Ukifepqb3Ka8RUj74yp2m2DHPSMMY0LjxJxuUC
	GpnKMFwaPMD2oxy+Zmp8qeCGXnokN+LY5ohznw4/enWiF5dE4ZkrSBtBok/fnbN9EKKh5nQ/SXk
	ReLMNY4XSwwL7V8/hILmUaF0UR698BcwPjHFkUkfMmIdKy/qLfEOWgfpcJIKtQlE3QJoSqnRy4D
	xVYyG+NIIH9+ihKW+185W7U12YCKJOOUVYzy3LfhAq8qWLJs8rKNRaXdCT5XYe4EGKSI=
X-Received: by 2002:a05:6000:18a5:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4ea5bc73449mr6258038f8f.11.1797436049390;
        Wed, 16 Dec 2026 07:47:29 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327ac1sm6830402f8f.36.2026.12.16.07.47.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:47:28 -0800 (PST)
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
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH RFC/RFT v2 03/18] clk: meson: vid-pll-div: add set_rate and determine_rate support
Date: Wed, 16 Dec 2026 15:47:27 +0000
Message-ID: <20261216154727.1485022-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212-aml_pll_clock-v2-3-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr> <20261212-aml_pll_clock-v2-3-e23b60e8a3d8@aliel.fr>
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

On 12/12/26 21:45, Ronald Claveau wrote:
> Add a `preset` parameter to `struct meson_vid_pll_div_data` and implement
> `determine_rate()` and `set_rate()` callbacks to allow changing the
> divider ratio at runtime. Export the new `meson_vid_pll_div_ops`
> under the `CLK_MESON` namespace.

The T7 needs the same ops for its HDMI video PLL divider, which has the
same val, preset and sel fields as on GXBB. I wrote a similar patch for
my T7 display RFC [1]. I will drop mine and use yours.

Two comments from my version:
- recalc_rate() rounds up (DIV_ROUND_UP_ULL), but determine_rate() and
  meson_vid_pll_div_get_div() round to the closest. As sashiko noted,
  the two can differ by 1 Hz, and then set_rate() finds no exact match
  and returns -EINVAL. Using the same rounding as recalc_rate() in all
  three callbacks avoids it. Mine did that.
- In this version g12a_vid_pll_div still uses meson_vid_pll_div_ro_ops
  (sashiko pointed at it on 13/18). I have a VIM3 (G12B) and can test
  the next version there, and on the T7.

Could you send the clock patches (01-10) as their own non-RFC series?
The T7 clock series would depend on them, and it would not need to wait
for the DRM part.

[1] https://lore.kernel.org/all/20261213100421.907799-1-tanure@linux.com/

Thanks,
Lucas
