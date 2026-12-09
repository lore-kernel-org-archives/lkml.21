Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789685;
	b=hwrkBWvNXjRlvXFuOM67bIca5dtf5XPCmuONUd6Ryul/c23kXeH3tqGPZIo/Qtbj81Np
	 7utkU+2Hl5Bs4ntK40BVflm0R6VuW8UB9boU24TXmhljIoJb17XIUDzXyqUadktiOG4s0
	 drQdGw5bWUq/JxTF331APDJvQXkhVY9PBq/zRLli2qzJHmyRh5/vtxvi8NmAMu9jrioko
	 ppPqEYOOl9hbK8T+eaQ6hnLz2bh4z/aAclGyTKYYTmcdE7Dpl8IhY8bn5B+sz4dHBTDjC
	 PcXRi67BUtABIuM4WONZdQI7IjzhTnqUrB5YQXchpTxbR0krc+oigcOeWCOBCRhIH+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=CUHMWalWg+z3LFlRMgMNDFIRFZpuWM0LY0cK4oQmgHQ=;
	b=yh5YAI6KTCpb+vEbmMna+G6g1pp2aLyPT3IiozCA9P5Zv49gdXuidBpDMI3U08so14sL
	 oZkwaBM7eak/vrquZKFFqp4OwNtIKJ06VPaMkkpNMcD/SrxOlJXGCjpDVO3YN0W8+iAR3
	 l2qfvZkxXGh/q2DMqL29+yEuFC+mFoX0y6SC4Rn9ymyahdEGztUA3rtz7Mt7Mr8xyd2bK
	 cIiaX7iqaHBKnrDZ4lW/SV3puwr5XR6wAzQaVQhyFzkxMtDSh64y0rY0k2Ck75xjIaFU/
	 0gtbCC5v2U+H8PxApQF7YbRngs+RRQoUQLT0sGYVVmvu0WFBkekVjKg7GCVO8Gq8Z1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=dKVSxp+K;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09912606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 04:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09912606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=dKVSxp+K
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso262103a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 20:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796789684; x=1797394484; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CUHMWalWg+z3LFlRMgMNDFIRFZpuWM0LY0cK4oQmgHQ=;
        b=dKVSxp+KxNQGnHvZL62i7JZySLhBzc8xT0BSeXf+0Y+SSgaPrqs3y3mzc7WzSziAZP
         UO2dbpEjZSEswHtQFwPtqQ+K26SD7BQssa4tmr303AuWb05aCIeb3MT7m33YUtE/2CW8
         wfEvHiHrlyKj2JQ9j/OH/OsyEEJBmvVnd5z/G27YrquSEnEMYu1p+sU80BV0k/Y73u47
         ELDQ3FINRVygF93uFyRWVH/g60X5oIl6soFXyjNlmzx204rlmqVpT/g6zKFA4iqshtO/
         C4FHr6T9InvNjirIHRXIYUQ+JlPigLAkixBfC8768XlLbxtoniBkmrsBpRXFuggLrFTx
         pcUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796789684; x=1797394484;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CUHMWalWg+z3LFlRMgMNDFIRFZpuWM0LY0cK4oQmgHQ=;
        b=tE3yzAT3tq37T3NH0mYJFOXRjy/GLvS7ye2syRtShtVfG5rf/xiMcK6X9hJ61/S/4W
         HW49dejBWxvFctm2K3ccEyZ6zj1sq9GDzcPh0iJ4WjNW+llb3EcB+vB3L1B03pJx77Xw
         ZyxI5cWyxfOhg+heJrCxlMaEe3E+34XrZmDu/gny3x2+R4nWc8CUsW5VHh3prFAImFmG
         XOkfinZkNFqrgKXy3gnwAqu3pc3Tz+ris90ATJ8K95SNF/RVKA3fqd8i647wNw839/Za
         UGB4LAGaAEba7GmsmjRkdaehT/TwtTyuwwsvZ8M6dn7MHucPgbsI+K4r8pSVhgIIZSyl
         Vs0g==
X-Forwarded-Encrypted: i=1; AL+hErH80Cyzv6/KVPiRh+QjUdSQawxhUV/MqzThVpNgjPVAg3aikyphBg5fSUZKXZfUji/hoBkSjqAJcJsY1xQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcOnMI+sxGJSq64tgm6OYEWNXU8arizuTGXwyTXTZM/qBfNNWs
	pDijdv0h0Oyq4vEgEr01Ymc+H292qKKIaLhrgrfbY9U66XWK7DWceGFcF1+iwQHB0ME=
X-Gm-Gg: AZFdTZcU2NfKGAWFEvQp3gG2Hqsiosdqqp+AST+vZ1+Z/Gio8V8sLC1xP0LGDLq2LuZ
	ZCVr6FF+tkSv4H66ZcaH/o9LWFWFKnKgsN9KsYSurvBF3/3BKRbRdkCdngqDhWhsFUBGFtU6F9W
	Tl3Srpvw6w7A7qexQ67tYXW6vEjeMglorn3cTMzh1LQw+BdkL9V3csf3qCnK0d3OOVHMDRvrXsv
	JkwOk+eMUFG5NNxaAbeqzWAr7KpPILtO42O6XSt1sezeLAt408aY8F8re9hJD52DrYp54fsKBMX
	8ho/gcFkY8CV/A7GBL27RCEF3OJUuGZhpEyaykER/RXBUcaSp69Qztr+DIGVO48GEIfOeSq170X
	lf1tJYdZ7aM7oVwi56khgPH40eH7vRHlBlQfKFuufzYyJDi5osWPFzaB5T2+pfZGu8YJ3a+4bHi
	pW3PA3BI5wqvCIkLGzjuz75pETkpa4tcgfWudbb3pGhHZmBve9u7L0lBuMWjX++sE72TvXzX90W
	WNV0uZco4Nw+S/gZ5B7TgVycbkiealfPliXrBEsObdwaoZP574hdcmCGyXym2QvQEV0hqp4OA3s
	RsudU10FSTzlyLQOYkpa5+NI+V4LslFcgodNoNs+ISCs
X-Received: by 2002:a17:90b:3848:b0:3b3:a1fc:136e with SMTP id 98e67ed59e1d1-3b86f378f89mr1826906a91.58.1796789684278;
        Tue, 08 Dec 2026 20:14:44 -0800 (PST)
Received: from lliang-1876.localdomain ([136.226.240.166])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8848218c8sm147794a91.2.2026.12.08.20.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:14:43 -0800 (PST)
Date: Wed, 9 Dec 2026 12:14:38 +0800
From: Leo Liang <leo.liang@sifive.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Raul E Rangel <rrangel@chromium.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4] serial: 8250_dw: preserve BUSY-safe fractional
 divisor programming
Message-ID: <axjVrjG9_njPxGfJ@lliang-1876.localdomain>
References: <20261027-submit-serial-8250-dw-divisor-v1-v4-1-41714a75e15a@gmail.com>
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
In-Reply-To: <20261027-submit-serial-8250-dw-divisor-v1-v4-1-41714a75e15a@gmail.com>

On Tue, Oct 27, 2026 at 11:10:57AM -0600, James Hilliard wrote:
> dw8250_probe() installs a divisor setter that makes the UART idle and
> checks DLAB before writing DLL and DLH. When dw8250_setup_port() detects
> fractional-divisor support, it replaces that setter with the library's
> callback. The replacement writes DLF and uses serial8250_do_set_divisor(),
> bypassing the divisor setter's idle sequence and DLAB readback.
> 
> If the LCR update fails to set DLAB, the subsequent divisor writes can
> reach TX and IER instead of DLL and DLH.
> 
> Expose the library's fractional-divisor calculation and DLF write as
> shared helpers. Install the BUSY-safe setter after hardware discovery and
> use the shared DLF helper to program the fractional field only after DLAB
> has been confirmed, alongside DLL and DLH. Keep fractional-divisor
> detection and calculator selection in the library, preserving the core
> calculation for integer-only ports. Let the shared DLF setter check for
> fractional-divisor support so callers can use it for either kind of port.
> 
> Fixes: a7b9ce39fbe4 ("serial: 8250_dw: Ensure BUSY is deasserted")
> Cc: stable@vger.kernel.org
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
> Changes in v4:
> - Leave fractional-divisor calculator selection in dwlib, removing the
>   platform driver's DLF capability check and getter assignment.
> - Preserve dwlib's existing getter callback through a static wrapper
>   around the shared calculator, as requested by Andy.
> - Link to v3: https://patch.msgid.link/20261026-submit-serial-8250-dw-divisor-v1-v3-1-7dbd194e1f38@gmail.com
> 
> Changes in v3:
> - Move the fractional-divisor support check into the shared DLF setter,
>   allowing the BUSY-safe platform setter to call it directly, as requested
>   by Ilpo.
> - Rebase onto current tty-next.
> - Link to v2: https://lore.kernel.org/r/20261024-submit-serial-8250-dw-divisor-v1-v2-1-032ca5338359@gmail.com
> 
> Changes in v2:
> - Share the fractional-divisor calculation and DLF write through exported
>   dwlib helpers, and use them in the platform driver as requested by Andy.
> - Select the fractional calculator only when DLF is implemented, preserving
>   the existing core calculation for integer-only ports.
> - Link to v1: https://lore.kernel.org/r/20261023-submit-serial-8250-dw-divisor-v1-v1-1-f452d4bb1b1f@gmail.com
> 
> Previously included in the DMA cancellation series v4:
> https://lore.kernel.org/r/20261023-submit-serial-8250-dma-cancel-v1-v4-0-e759de1839de@gmail.com
> 
> Changes in DMA cancellation v4:
> - Keep DesignWare's BUSY-safe divisor setter after fractional-divisor
>   discovery, writing DLF and DLL/DLH only after confirming DLAB.
> - Link to v3: https://patch.msgid.link/20261023-submit-serial-8250-dma-cancel-v1-v3-0-d78f9e4c4932@gmail.com
> ---
>  drivers/tty/serial/8250/8250_dw.c    |  5 ++++-
>  drivers/tty/serial/8250/8250_dwlib.c | 24 +++++++++++++++++++++---
>  drivers/tty/serial/8250/8250_dwlib.h |  2 ++
>  3 files changed, 27 insertions(+), 4 deletions(-)

Tested with HiFive Premier P550 board.

Tested-by: Leo Yu-Chi Liang <leo.liang@sifive.com>
