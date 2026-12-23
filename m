Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798050265;
	b=oldFIq6duS8OPJKxpDmQJoxZawJ2+9vT50zgZ6PIWEOXJZGhM2Zlv3h5JEd9jyrFvXxk
	 PaK/h7wFNmLgBUmoaJ8wHWNcbvSJIox9HYpX6ILwes8V9o12Y1mFYz+C3x8ckPRYxgMgp
	 hyquTUi0meDe2yfiKM6v/QHvzCGLcqDiZ8NgevaRJwyQSR3vyCUbVenk8PeQt41qyu4ct
	 u9UHGFarz52EqpQyPi5A1XIIaj+PVGz8XD5eQLfqttcXBd5tG5TEpk3j9so8C4LSZZ+zA
	 8Qt+B8XhFePhOdtvJc5G4uSLAn56MUWLchVWBwhiqmULS00mmOicrNqY8VgijPbG2uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798050265;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=NvT2WH5QlFoIzti/cWJB1NeNffvIE+bcUumWae6YP84=;
	b=gGqJ5xCyJdcd+hl0uxvSNqD/URjR3EpQll1UQe/Jh1LXG1CwvQ8PfPPJ0q21XFQvDt5M
	 dZ4cb3lHcvN3dvXtC3r/P1PgRydd15H+V9MbzBz8JY/0HYbdizu6VbntVAAsW8+6P9mMK
	 DnAnxFe7xUFoUka1x8okG1/79W2UfzBH9fuFKfqi+Szhhk88umtflyFiPGUcNag5fHr8h
	 EHYD83nadJJuopax1Jr7LLpABUP4NOC9TZrQr9RBR6LssxCeoYNvC1KldjyLqKjaor0lP
	 5KTV2bAm4VRmZaRw8H9ofDNATEiCcosAaoMv9hx+j+ALTLeXCdGBOL8kFZeJz65KQwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fpXEXqYn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A968F606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fpXEXqYn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 397811F00AC4
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:24:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798050265;
	bh=NvT2WH5QlFoIzti/cWJB1NeNffvIE+bcUumWae6YP84=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fpXEXqYnx3he3LBTevCaxRH62rgl2sZnaFLiXAeKTHXFwgrj9HaNHWrTSClUE5O2A
	 J/Aj3cQa7LPqDqhxvIUtBERnXxSHp+VSPbZ3OjmM7ksSO+neyrG9RJec3m+nXFPWX4
	 NX38u6zlahSXK/eoaOdNU/nmYsXFkpMHfZRON+n4poLTMkVY6n0V7pHTvpddEo25lp
	 gftlHXsHH+Y31DGXlGdFzAvM53W+9CTdnQXc+2xGvO9lGd3djpysnyg/TGehMQKl2V
	 CXlqaIqV7TFaupGZs1odojMCIyBM57EKFK1AlINf6Jos3TbaogRdgvxPht5F2gEkNY
	 /AHPYd4MtRXxw==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c5c37147b6so829476e87.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:24:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG1/HwMaHK1QKO0PoTGQHu6rObRLLPCkt1gQHffvI3am241uh8TmhXq9oZwCuQSHn1zx9wCdA9zeLvK6ZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGchUbefgTQlkJomqkpoS4XoNDIJspySmix9gjaGzQG7MvUhlIO
	bJgHxZJeER29Wn/IZFlTJvXdYOefdegTkhNxNW3/o3HFCfq4wOU+4F+986aEg07hZdn87rTVJ8P
	WczNWfGL1VceAERNmdtBfgU0LxZaI3q4=
X-Received: by 2002:a05:6512:3a8e:b0:5c5:83c4:74d1 with SMTP id
 2adb3069b0e04-5c5a401378fmr2320427e87.63.1798050263861; Wed, 23 Dec 2026
 10:24:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 23 Dec 2026 19:24:11 +0100
X-Gmail-Original-Message-ID: <CAD++jLms1KpqYMKgBKC7+zTF+Ya5tYkOVETb-Qc7nDF78oPWkQ@mail.gmail.com>
X-Gm-Features: Aa3M54rQUNWhSDm0b_Tsv_8PlKHiAzkpSJ2gwjOTBu-PN7STtCUpgzfdgrNWNj8
Message-ID: <CAD++jLms1KpqYMKgBKC7+zTF+Ya5tYkOVETb-Qc7nDF78oPWkQ@mail.gmail.com>
Subject: Re: [PATCH v4 00/14] New DRM accel driver for Texas Instruments' C7x DSPs
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Arnd Bergmann <arnd@kernel.org>
Cc: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, Randolph Sapp <rs@ti.com>, 
	Jonathan Humphreys <j-humphreys@ti.com>, Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, Tero Kristo <kristo@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Jani Nikula <jani.nikula@linux.intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, 
	Markus Elfring <Markus.Elfring@web.de>, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
	linaro-mm-sig@lists.linaro.org, linux-remoteproc@vger.kernel.org, 
	linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tomeu,

I have just one high-level question:

Is there a compelling reason why this driver has a custom ring
buffer and isn't just reusing VirtIO:s ring buffer?
<linux/virtio_ring.h>?

I recently experimented with a DSP and to use it for offload
with mainline kernels settled on VirtIO rings+rpmsg for an accelerator
without its own operating system, to download and execute
firmware with very fast datapath.

VirtIO is originally for virtualization, but Arnd Bergmann pointed out
to me that it is actually great also for accelerators, i.e. anything
using shared memory transport. Also I think the original OMAP4
remoteproc/rpmsg is using it extensively.

I can provide more details if you need.

Yours,
Linus Walleij
