Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797432480;
	b=DLpGxQ2p4vBPGVm6AcYaP7TTOeUenUCDoHgghHlNA/Gpj5//gBRMp1HIsm7SgnweX2wn
	 qQEpJgmvIRiSgh1USfOo8MoQ69BQgla0jjtt5C37oMP0sbXOdwUh6zmPc+6hbwEKzip6D
	 7jC25XUUOL24K3l2Z7qYC+D5YIi8/0rjOwUteetqothRTCfFXHmzNw21O0ySghl+aKq+0
	 X3m6yNk9aVLZZRyJR5cGrEwVz1/xAiK0L3Pn2rBRedqJCtFg6NiHE4ZHaqlbetidIFGCJ
	 lLpOvM8bJOL0Rx2CN8BsfBGh4u32yeRps/hPwrlNmMa8Z2sNB9EGaIaYho5rSy0RMfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=NECB5FEV3YmAoA0WkKbBd8sbQ1CY32d1R3zSo63L/7A=;
	b=V5vIEFf0zQ/5+grQ+Mlbeu9l9m+Ir4lC4+nbM0AQfvJKe9tLjmqVNem8sytyC+8YHZxp
	 WBDkCNQMgVtw/F2s/Kpt7OVhV8HH19aMrYZ2AYuqNKGNjeBkNhHbeq7gY8WoPw4CO+ycC
	 ZptgW1Qtmte2tGM+/ILLAVvk75mcqWYAvc2t86Ldi3X+5RkaWJoFF9yoKpYlLNIXivfEn
	 3dNbGE6ukfnYTQGnvMlL4QT3zUxCiTQnEyzVjy9WZeIoHA/thAoGXLolrRdeFDMw13NBI
	 nlOoUw2MmBjVz+C/QFyuMAssnO5I4S1jUFMjFZs2fhZ/ZjaymnRLOuCdIHnwbAx17TA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Y11/J1/3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73277606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73277606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y11/J1/3
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b7ccbd5fb2so2261587b3.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:48:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797432479; cv=none;
        d=google.com; s=arc-20260327;
        b=HeT/GldiVsIkOQTjiSBdLLh8D1KUaCb9r9FUp37NMCj8/bZItwFejViCuzJOIPcK0D
         2gVxjDsrE2t4+ECJ5ERGGfwtkaztiCphq1xptP9GNoYYm7H58XnngRhZjMoh9gzRZWkR
         sxwiow3bFioL4/TYjxj/rO4GbNEt8M7Evcd1Vu8tcwXXXgsfj2I0I7VQyQ/X9o17M7k2
         4o+6Mq2hzrCFG0gxOOgrAMsbtJ3xGqOdrz4G2RZAT2FIL0eYsQzykGKf7P07kRc17Ent
         t5THOqiC7TywII3O0fN/TKC1UxTvr+m7hQF7kf01AVpuu5g7tuaiR/9WdHwo7BX9g35D
         Yx7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=NECB5FEV3YmAoA0WkKbBd8sbQ1CY32d1R3zSo63L/7A=;
        fh=0MHCvSVDkI8spZz3uQU9+snhFlCmHs/uVDLpL+otwIA=;
        b=b+Ldv/K/gQtsTsFboZHEiW93+x9550yDtDSzUWn09avuxO/kquAHF1ix9uq0MyiNNQ
         S1OxgF6JRjN4cPWu6KLmpocLct9XRPp+BYBbyqyAyQD102HI+duVxScgBcys2clBQM+E
         +9M1KSu91iSILqgLJkrmQr+MjEDmI14RMp3lE8J6dIdEYHmmAYCFuiIVzhWtFjxFpp3z
         4yZKwBbVcTVJVQUHIGxArcnuWRPzLXiE8DSCTqajwfr2+etxMGr0GUu7D6tezA0/56Zs
         PTpcCF5YIZ8BZzxtTVZ016CRQf59Ob2UMNyCmcftoce9Mbq9wFsOWFykleZvBEYUoChf
         XkHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797432479; x=1798037279; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NECB5FEV3YmAoA0WkKbBd8sbQ1CY32d1R3zSo63L/7A=;
        b=Y11/J1/38htwynemGcH3BdNh7bqMlha2mr+cbFxlPA25yd+eIkUdEhHunvTq43gm1m
         rMTkdNF5175oOEVlNzRiuYh/rW2NR6MqnG7OOl7ccTu0YghlgfK24aAnC/wT5ryQ5e2P
         PdxoWntS7p8n0c1CIz/Nxuje0tlX7fmoxFXkHzkhcW+uiRCg0MyOuJCDljLxvIECiTxA
         86IugdNkgyIXwO4tpSjAmqOUIHj5gXXzox9c6J+3J1Xa7zsRqpb7UY5P0U/IzG6SX+gg
         XI7UfZdqbjwJpC7JEamOUGJbq7VdeuzywR6EcnXbQ7aeEh/5xDf/e34OAaPqmNEUFcse
         42Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432479; x=1798037279;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NECB5FEV3YmAoA0WkKbBd8sbQ1CY32d1R3zSo63L/7A=;
        b=nGcA+mnb9GRjUkGcCqm0mpmqDDU5JkHaOLNuUjX3xtNqxr8GkbxdjVbhzQLajYpvLp
         U9sGcKHFhZ/WLD35IfQVrLKQFQ9S0T2p6UO25CKBKQaJYayueTEG0qQo66r/ygMdP4rX
         RBjheGblAkbqJ++ydbSybyRlAD18hkNkuxIADvbHsHfT8HPlFdfzlnKFdoBtWuty+NFP
         rGvt29dC3vH+d81xigt/Lcjw+1S9EtHX68JBC0zzTo6vAvZ01TWuTW6Mp7tU4ognXHnw
         xU9K4kBUKtsR74BslYmq0fSXdLWlFpQgcWPTYqr7OdIikD2VMqf50BLbU/lu9jUkBXBk
         kmkw==
X-Forwarded-Encrypted: i=1; AL+hErHkMNqPgphtVC7A2RorTg2GDFS2Sbvd0k9xjVGwVSrO/Kj08mg8BL03O9KD74pttXs002olKVCgaWAwyQQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/H+abiwQWeSZMeFVbHDOM6enNTOVBRQ0lSb77Y14akZ9omkZj
	diexTt3aHviEs1pQY977FxigFh9ayvwdDcHOz+VUuWk7B+8xe0fJf9bC6ZOSFkyjc35YdhAQHJT
	ius6vizsVoNC/1g0PhsSpn9kpXrvxrQkMsISbNWR/ixne9qtcIgtL
X-Gm-Gg: AZFdTZe5Omd9OaB74aQ39ViZLPhCTq4CDMP6QFaKoZU93RlUzgihx9lm3c+TTRRm4yA
	4AUcnuB2t0sFsC922qtdNsjohjqLDMGI8DXRn6NsaDnbbsm2bElKGgK61br2stlMxKiIFqniOHf
	wb+1vTPVDEXhPfHwT4J/hETLXnom1S3G35Y8D9RSGiYs8JiIRFj/giktYmBHryhk1LshUzYuC2W
	grdajeoV6fFbtUVlgLLt/5HTLEjSQhVevd3LfPoQm5FCT09bIIeQ33TpKjgQmOo19z6vBVtzzrB
	RVCDeASNiqOezu5dSL4jLOVIjjyClqr5i76viMqt0OpPkmEHZAtX2IRG+LdnsaF03GTadvtVqBK
	JpRQgsD+EKn4IwHytaQel+Hj+SMtVlMMtZWPNpNre5Vo0W12ZYTcFjD8jv9q8hSBIUi6/uK8cPD
	LtJowegYOoV0vA9s8q
X-Received: by 2002:a05:690c:6602:b0:8b4:c9f5:522a with SMTP id
 00721157ae682-8b7bf25104cmr11641397b3.22.1797432479144; Wed, 16 Dec 2026
 06:47:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
In-Reply-To: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
From: Mathieu Poirier <mathieu.poirier@linaro.org>
Date: Wed, 16 Dec 2026 08:47:47 -0600
X-Gm-Features: Aa3M54r84s5k53U1EBg8Uu1GUvH6UT6xuE8lYxtKafw3RpMN0bAEC7Y6cRB0t7g
Message-ID: <CANLsYkx4KQyuW7G7qN0qRZjPTXTJpvNzXUAAk8aSTE57ikJX4w@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/3] remoteproc: Add ASPEED AST2600 SSP support
To: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, linux-remoteproc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Although your work is currently second in my queue, I likely won't
have time to review it before the holiday break.  As such, it won't be
until January before I get to it.

Regards,
Mathieu

On Tue, 15 Dec 2026 at 21:37, Prasanth Kumar Padarthi
<prasanth.padarthi10@gmail.com> wrote:
>
> The AST2600 includes an on-chip Cortex-M3 Secondary Service Processor
> (SSP) that can run fault-isolated OpenBMC offload workloads alongside
> the Cortex-A7. This RFC series introduces the Devicetree binding,
> remoteproc driver, and disabled-by-default aspeed-g6.dtsi nodes for
> the SSP.
>
> The SWVIC mailbox controller has been split out and submitted
> separately as [PATCH v1 0/2] ("ASPEED AST2600 SWVIC mailbox support"),
> which this series builds on.
>
> This series remains RFC because firmware loading and start are still
> gated pending two hardware clarifications from ASPEED:
> 1. When stopping or reloading an active SSP via SCUA00 (asserting CM3
>    reset / clearing enable), is a bounded settling delay (such as 1 ms)
>    sufficient to guarantee in-flight SSP DDR transactions have completed
>    or been canceled before Linux overwrites the DDR window, or is there
>    a status bit to poll?
> 2. Does the SSP have a separate SCU clock gate that Linux should manage
>    via the clock framework, or is SCUA00 sufficient? (ast2600-clock.h
>    currently exports no SSP-specific clock or reset IDs.)
>
> Changes since RFC v1:
> - Split the SWVIC mailbox binding and driver into a separate non-RFC
>   series.
> - Reordered standard properties before aspeed,scu and added a complete
>   example to aspeed,ast2600-ssp.yaml.
> - Cleaned up driver headers, Kconfig wording, and probe validation.
>
> Validation (Linux 7.4-rc6 base):
> - ARM and ARM64 COMPILE_TEST driver-object builds passed with W=1.
> - aspeed,ast2600-ssp.yaml and its compiled example passed dt_binding_check.
> - scripts/checkpatch.pl --strict reported zero errors.
> - A prior lab build on an ASRock Rack B650D4U (AST2600 A3) verified ELF
>   boot and bidirectional SWVIC doorbells using a cooperative-stop test
>   firmware.
>
> AI assistance was used for driver revisions and patch text. Hardware
> tests were run by the submitter.
>
> Prasanth Kumar Padarthi (3):
>   dt-bindings: remoteproc: Add ASPEED AST2600 SSP
>   remoteproc: Add ASPEED AST2600 SSP driver
>   ARM: dts: aspeed-g6: Add SWVIC and SSP nodes
>
>  .../remoteproc/aspeed,ast2600-ssp.yaml        | 114 ++++++++++++++
>  arch/arm/boot/dts/aspeed/aspeed-g6.dtsi       |  29 ++++
>  drivers/remoteproc/Kconfig                    |  14 ++
>  drivers/remoteproc/Makefile                   |   1 +
>  drivers/remoteproc/aspeed_ast2600_ssp.c       | 146 ++++++++++++++++++
>  5 files changed, 304 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
>  create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp.c
>
>
> base-commit: 4083b4f1d813b8bf9ab46f41b85459b90a0e827d
> --
> 2.47.3
>
