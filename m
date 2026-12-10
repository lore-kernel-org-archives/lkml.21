Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921028;
	b=OtXlCOY++XCRqzvRwIwqdavfTlmotq9bS2PiBnlHCZcWs9Ts5d95hkDyglOPYPw4kKuz
	 sGvziAOhZF2ZuYe+nhdvQKv4d81C/5sZINpgdUvopU9rqY+jLAbbFDS4Ftl4NhW3fvV3X
	 spiLPAM83H8KoZOUFq1KzAkh8XRaiMhvDykUz0Z0hOMQQwApgzv6ZEWu5FXuSCazELsGI
	 Y7y2Nabr8xwHzhfqTk1h9p0R3WO76u/u2xjM5tlEwOvNCYIPX2x6tMTijxwHjQpKhXgc3
	 3aJtXbKQBkRdAvBBD6+UkbOa1AjwbUR+8111Sz3NyhwL7NaJ5k1Zi5JxPK27i3RX8XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=V9LYOzavyd/Zyqk6VpeATBbwwB3HvVPhjVGe/k1nO8g=;
	b=IbN6CYieuEb563mrZ81x0fVh0/WKwknPfXUaQi59P8d86Q8XS5ZChNqDblcl83YlD3S8
	 j6riatptodHav0nhOJoGmgx7+YWIeYBZsSfTuEdBUbYitk3xTCXTXXnRcE7Gjc89SR0Jz
	 5Ozi6X465sSyYiKAmb356V8mdF/Si9cJNgf0QDG6m6fPQTm1CkmcjJt0G+2sqALn9Fm40
	 kjcSdc2yiya0UJ28YcgQNgzXQvyXbauzvYVyPZq6jP5/QG01+yqbi1b3NBlEewuT2BXEM
	 rNQL/WAGdK1FKb9924ekiWurV+T9Z46JPNbwf/BvInGLFZ1bc2Fz+pT7+592B8ZUBeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="WjF/J31+";
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F65606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44F65606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WjF/J31+
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0426a65e0so14542865ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796921026; x=1797525826; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V9LYOzavyd/Zyqk6VpeATBbwwB3HvVPhjVGe/k1nO8g=;
        b=WjF/J31+t5Yas9An+mWF+mco6yrrVRflCex9uTah/018HUFptoJo0rh/GPYerffSn6
         pIwZZXoxNHlcbUPpmImw8TzZfz78S5x9ynqb1ZaEApsSC8+HPC70YUxlsliFh39BCVwH
         1naIC54A1hj9SKYmZ6G837JgUdw4qUFltIs0EjzjjitIWoj0t/Q+OdUB3r4U0QXcdZ2z
         pvudJP85ZdCAtZxMbGZ0THwENYPgRHfP39XvGhb6aETtfFDMEvmBwcBIzNsZ+QHObtlo
         17UCVxd3VcV/3Y+wXgUEj2SZKTx9irzqirsvLiPDKX5q4fUWqCh7m9+j81p2kA2BMpHH
         rFxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921026; x=1797525826;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V9LYOzavyd/Zyqk6VpeATBbwwB3HvVPhjVGe/k1nO8g=;
        b=nKDn+hIxxITn9A70ivXbcU1jAmn0xP9ncdh/VFG3oaJRkR2ro1b7bgzdBIR7/NUDqT
         lByxDJeYdQIYm98yo6A9I4niY0l+sg6MNn+F1OIMnfxhafR4rHmhpbqgSaUERMkPwo5a
         /orkTbBFwikm+EOlhsP0TVwSAo49PuMAjl5uQg9MbGZq8ZEkTg0VUKQ3KoDHfJvTgRrM
         O/RyuO3bVr+CG40rTfiWAft7l395xAnO0ZsgMLUZUvBW8/LGah0mrh8YV64Qkvh19JC9
         xr4+SWsYTUacLpVoLRWRx292Tf1DhWAh+Mw5S0Axh2Bj688gQjfgJTYHkRrdPWy5MYjV
         H5UA==
X-Forwarded-Encrypted: i=1; AL+hErH8mNERobeQboRv8r4GTlQTKDefB+D2s19C3yFbbhDReOBaTbhHGGWlqEc9VAB6LZVSF8/6my+gXABviw8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVJbfeZ3P0EagDTGIMcmzIPjjFs5GT1Ioye7m6d62fsiD84uyW
	WifUbyPAIWQhm84tdjANiBFzOffQKIm7B0QpzEe0uey8/tt4ihFiNtKcRIbwNIdAK3w=
X-Gm-Gg: AZFdTZcBMENk0fPLZUrf3fV1wfbhmLC/8oaS+3eBwdlIsW9siJP9SOw69FDADyd5m2F
	Aan8/fm43cyw6pmylgnqaJrX23nztdVkiyuTjqhN/y/4pak5HQcIKDPG3kwntNg1Qjct+qrCqoE
	IQScZNa/A0S5o2e9pQLZRkFiffjhJj2MmZlvI/+bIHxxla/n9tEUZpa4FRqMuq4Lq60HIqRzN7K
	MFwK1gOVI/wA9bvUiF8EUtur4o2Ltn1pcVSojf8mRuBfmQBk/8euVh03MAfZDu8KFA/r9XB4HqC
	FoSRCrvXYqn80dIhqLyv7hr+ZK/FgbwwQ8DN64Ow1DX3g9Ip+Mqd0zUM5ncR22TXEzUxre57wcO
	T+b17msDnV4Q6P1QT4XqnC012oKiSKy+Y06XLehgcyv2LAn30+hwnr79vausUYfsSRkmD94wIPp
	V1jjb072eoxoRx9jyxQyzrX49j2sbaXsCKnUZdWPaCqOTJ9mwOr7PPPSIQzGnlCBQCibyUlw1Ls
	SOG6pEW/fheL5UA02q7232Y7at7PKXaVKDJDrXGxiwzMM2Ah5NITLtD55sADMdhAjbKxu2BOMUr
	RIKWAyY3vcyYr6EbhPAQP9BD2h4dDBOv
X-Received: by 2002:a17:902:d48f:b0:2f3:fd5a:8d3 with SMTP id d9443c01a7336-2f42c576c49mr64410805ad.67.1796921026254;
        Thu, 10 Dec 2026 08:43:46 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:92bb:9c44:398c:65a1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3fc1fasm42681245ad.68.2026.12.10.08.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:43:45 -0800 (PST)
Date: Thu, 10 Dec 2026 10:43:42 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Fabien Dessenne <fabien.dessenne@foss.st.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Jens Wiklander <jenswi@kernel.org>,
	op-tee@lists.trustedfirmware.org
Subject: Re: [PATCH v23 0/6] Introduction of a remoteproc tee to load signed
 firmware
Message-ID: <axrWvrAW_Gxg1t1D@p14s>
References: <20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com>

This set doesn't apply to rproc-next.


On Wed, Dec 02, 2026 at 03:48:16PM +0100, Arnaud Pouliquen wrote:
> Main updates from version V22[1]:
> --------------------------------
>   
> This version drops the devicetree node describing the OP-TEE remoteproc
> Trusted Application (remoteproc-tee.yaml and its
> "80a4c275-0a47-4905-8285-1486a9771a08" compatible). The Trusted
> Application is a firmware service, discovered on the TEE bus by its
> UUID, so it does not need to be described in the devicetree.
> 
> The st,rproc-tee property now references the OP-TEE firmware node
> itself, followed by the remote processor identifier assigned by the
> secure firmware.
> 
> The mode is selected per remote processor: a remote processor without
> st,rproc-tee is still controlled directly by Linux, so both modes can
> coexist on a platform with several coprocessors (stm32mp2x).
> 
> As a consequence, this version:
> - drops "dt-bindings: firmware: Add TEE remoteproc service binding";
> - updates st,stm32-rproc.yaml: st,rproc-tee references the
>   linaro,optee-tz node, st,syscfg-tz is forbidden in TEE mode, and the
>   example no longer defines a firmware node;
> - updates remoteproc_tee.c: the TEE client device no longer gets a DT
>   node, and rproc_tee_register() checks that the phandle targets a
>   linaro,optee-tz node.
> 
> It also addresses Sashiko review findings on v22:
> - remoteproc_tee: fix a deadlock between rproc_tee_register() and the
>   auto-boot work, make the teardown paths uninterruptible, always call
>   rproc_del() in rproc_tee_unregister(), handle the removal of the TEE
>   backend while remote processors are registered, and validate the
>   resource table address and size returned by the TEE;
> - remoteproc_tee: REMOTEPROC_TEE is now a tristate, to avoid link
>   errors when OPTEE is built as a module;
> - rproc_pa_to_va(): use a phys_addr_t offset to avoid truncation with
>   LPAE;
> - stm32_rproc: parse st,rproc-tee once, fail instead of deferring
>   forever when the OP-TEE node is disabled, and keep the original
>   remove ordering.
> 
> More details are available in each patch commit message.
> 
> Main updates from version V21[2]:
> --------------------------------
> This version removes the st,stm32mp1-m4-tee compatibility string,
> which no longer seems to be accepted by the Devicetree maintainers.
> As a consequence, the stm32-rproc-tee driver, introduced to simplify
> the code, is removed. The STM32 integration reuses the existing
> stm32_rproc driver implemented in V19.
> 
> Main updates from version V20[3]:
> --------------------------------
> To address Rob's concern on v20 concerning resource declaration under
> the tee node, the child-parent hierarchy was replaced by a phandle.
> 
> Main updates from version V19[4]:
> --------------------------------
> Introduction of a dedicated stm32_rproc_tee.c driver and of the
> remoteproc-tee.yaml and st,stm32-rproc-tee.yaml bindings (both dropped
> since).
> 
> [1] https://lore.kernel.org/linux-remoteproc/20260414152904.1679724-1-arnaud.pouliquen@foss.st.com/
> [2] https://lore.kernel.org/linux-remoteproc/20260317180329.1207625-1-arnaud.pouliquen@foss.st.com/
> [3] https://lore.kernel.org/linux-remoteproc/20251217153917.3998544-1-arnaud.pouliquen@foss.st.com/
> [4] https://lore.kernel.org/linux-remoteproc/20250625094028.758016-1-arnaud.pouliquen@foss.st.com/
> 
> Tested-on:
> ---------
> commit b6a9fa34ce41 ("Linux 7.4-rc4"), STM32MP157C-DK2 with an OP-TEE
> build providing the remoteproc Trusted Application.
> 
> Description of the feature:
> --------------------------
> This series proposes the implementation of a remoteproc tee driver to
> communicate with a TEE trusted application responsible for authenticating
> and loading the remoteproc firmware image in an Arm secure context.
> 
> 1) Principle:
> 
> The remoteproc tee driver provides services to communicate with the OP-TEE
> trusted application running on the Trusted Execution Context (TEE).
> The trusted application in TEE manages the remote processor lifecycle:
> 
> - authenticating and loading firmware images,
> - isolating and securing the remote processor memories,
> - supporting multi-firmware (e.g., TF-M + Zephyr on a Cortex-M33),
> - managing the start and stop of the firmware by the TEE.
> 
> 2) Format of the signed image:
> 
> Refer to:
> https://github.com/OP-TEE/optee_os/blob/master/ta/remoteproc/src/remoteproc_core.c#L18-L57
> 
> 3) OP-TEE trusted application API:
> 
> Refer to:
> https://github.com/OP-TEE/optee_os/blob/master/ta/remoteproc/include/ta_remoteproc.h
> 
> 4) OP-TEE signature script
> 
> Refer to:
> https://github.com/OP-TEE/optee_os/blob/master/scripts/sign_rproc_fw.py
> 
> Example of usage:
> sign_rproc_fw.py --in <fw1.elf> --in <fw2.elf> --out <signed_fw.sign> --key ${OP-TEE_PATH}/keys/default.pem
> 
> 5) Impact on User space Application
> 
> No sysfs impact. The user only needs to provide the signed firmware image
> instead of the ELF image.
> 
> For more information about the implementation, a presentation is available here
> (note that the format of the signed image has evolved between the presentation
> and the integration in OP-TEE).
> 
> https://resources.linaro.org/en/resource/6c5bGvZwUAjX56fvxthxds
> 
> ---
> Arnaud Pouliquen (6):
>       dt-bindings: remoteproc: st,stm32-rproc: Add st,rproc-tee
>       remoteproc: core: Introduce rproc_pa_to_va helper
>       remoteproc: Introduce optional release_fw operation
>       remoteproc: Add TEE support
>       remoteproc: stm32: Create sub-functions to request shutdown and release
>       remoteproc: stm32: add OP-TEE backend support
> 
>  .../bindings/remoteproc/st,stm32-rproc.yaml        |  50 +-
>  drivers/remoteproc/Kconfig                         |  11 +
>  drivers/remoteproc/Makefile                        |   1 +
>  drivers/remoteproc/remoteproc_core.c               |  56 ++
>  drivers/remoteproc/remoteproc_internal.h           |   6 +
>  drivers/remoteproc/remoteproc_tee.c                | 773 +++++++++++++++++++++
>  drivers/remoteproc/stm32_rproc.c                   | 252 ++++---
>  include/linux/remoteproc.h                         |   6 +
>  include/linux/remoteproc_tee.h                     |  88 +++
>  9 files changed, 1153 insertions(+), 90 deletions(-)
> ---
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
> change-id: 20261202-rproc_tee_v23-b4-8e4faa0aa281
> 
> Best regards,
> -- 
> Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
> 
