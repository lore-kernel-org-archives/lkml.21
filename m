Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796477815;
	b=DqMOShL8rWbz29SpZa1stSDZ3UD/e7RVS+2DaCE03ozdvkooHDDMO2Dr4vhc8SBG4ue8
	 YYCSa9mCYgCUtU3Vhqte8OAdQQs9nMb4CNzJ5WZXY7u6dVQxy8n0u8n1QbuBOIFyi/oNy
	 m8RfEq57DRrgUmB6J8OlOVOtayPNfzdBaSR4YVc+0t+UKj3zKZ/qzPP138HJe1aQLccXg
	 LwngjCMdMYkkyjM9VJWf5AKqGkDxLJBmBIIwMtdCBSEVEKVlpw6+V24LeJcVuS0zRXgso
	 We/Hp9X/O3V02CIQKtCE4+Vsf28yJvHBjEKl4ACtDJhO7h5OSahFykZnlVPvy8Y90lQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796477815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Dw2JqX51F+sLzOFRgCKfvjEzu+QAtdw3zyAYHCa6MWE=;
	b=X3xblnoqSukAPqU2Y0IvgxkgxSwf9dWotJ30sqifOSB3wQMhlWKTzpTa0mNaw2vY9RXP
	 /cnTX0rfftqRyp75QLDD5n/jVYxDRcyChlm+9EilFhQIDHvTU+QmxFf+0uTiAdc+wxBOG
	 BZAaIhwHT4w7JWgOyXsWmMntsyfSv/vsrY/YWHzKCssCCpSfOrKgQWwX81eMsTUwAm+0Q
	 MhuMgAHP1IXsbwzANkukU4yOjPxICB3TEqGRLpMh/KsjkBnPgMWKGK9QYJjwo3W0bhpBg
	 SR/a3h+7qtL0g4V9/GvUKwtOGNcVIErPCWsTPITzRP3d3o8IkkuUWszh8Sa/wfgbNKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ezKuUkg5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8294F606A683
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 13:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8294F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ezKuUkg5
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67be1e468a8so1299751d50.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 05:36:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796477814; cv=none;
        d=google.com; s=arc-20260327;
        b=Ah21+jGG64/vvc5FP6GqFPcHnkgJ9KyXIrBP0wbqtcJyIMn3yluCvEol+UNAtYcfHo
         L3faFFlZRkd9OzJq+dAkEZTDgMil8JW5LTAVIEtJaQFtpzQ18YYCi3o2b2faYvxanjjN
         rfMfATvi2HqZ2SCNZiNr4tphxp8VdZuSMSyYAP3j6pC89nibFNVJMOwvGPT/uNPL3sM7
         bVBMlDSNVOd+Cbk6n9IAb7QGe3M1RBSiSi9s8TW9H4rHWUz88KW6fXgCGz4cWbQWcIf4
         0dQ5xMYapDPs7sE1gBuXptGJd7PW7/tXKc8PEaf7RJP8h8sZFbgDe3gz/crVKcbUTd8s
         YKtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=Dw2JqX51F+sLzOFRgCKfvjEzu+QAtdw3zyAYHCa6MWE=;
        fh=y3ghTVoSBQi2xSTByxdYiitnW8kUyYCeS2jtPeFi3u8=;
        b=nx/JlV6iXSdcxKhecrKtvUvgGF14f0ugEBOm6vzqIdbBKhsgUNOsDMCgPRcKbkNeHF
         k8LhxczL/mFMtxzBq/IQ/m1Wz6HvqxwuOFQriP72qc5gCP27ncYSFF6uo1gBBfKUuwfa
         KWKIL41725W6MUOeS9PBCsu7iFO3B8c4T0UK+m+PS9mlo3BPOeCzk09axggG9ILpOotW
         7FvLZxujb+K9varehIgdAV4Kg50wcaB6TO1X/fgILDn1SoVV4seFqc/osLpkyi6Ob4Ph
         zsWzNE/FZ86yJ+PLutSwL0vsd7CzQ6sTvmgViBCgdK5eijPU5wqpBgvKAr55f0Cd1KzK
         EFaw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796477814; x=1797082614; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dw2JqX51F+sLzOFRgCKfvjEzu+QAtdw3zyAYHCa6MWE=;
        b=ezKuUkg5Ly1UZ/tGJKWI6uBC1u+4nKpxzHLZ5tBp4YXDquuZNmxzOEQGk3DfIkPhw7
         8/ONB/Jkx7AylsFIceABkAnyeTTWFhIxfdwyX9otUWINZDYoddTTqvwy+yFBqdPFNi2n
         Fpi0hWN0nELfCtGq9DIqTgLMZA2OBlm/15NpyU1bFCLHdEwUUJf9id3yebPRkq9XTgc/
         OQK3cn7vhV5Vh8WfoGYjFCgbjfh3D5dzavcq1tKmcsIq0aG0RELfPjHUE9v5tNr2O9TS
         LsqN+fa78a1VyPAQMaDBa7/dgw63GkFabHtSIywQmqqiY0inULqrLu+1Xl85jBNQeSro
         pDdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796477814; x=1797082614;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dw2JqX51F+sLzOFRgCKfvjEzu+QAtdw3zyAYHCa6MWE=;
        b=Uj5xBylQUlqGWKGcghJcijHBSPTM4PRLj6d1ybp+k8QXOkcp3b3gkLyOMBjzbCmyWK
         mT8TyQ2usC2iQg39kLDZX+VUVf8NhcV408z/0oWW9pdpcGrdfkSACKoq24rBsbv/l9e3
         SHbtvee9AW3pcMdqHaPa6ICQKg4B+3jEgoM1rDwQM1s6NbNL8bIeypplD9rGXG7LTChS
         DaYSKHG7Im+pvnFRrLe+BM6d6b8Jz7rMxb1Hidlv9bieiiQtwU+q0ZQaykAJEakUWwbx
         w3aPu6wWZE1IzmYMJgM13oUEHI9fq69KNrInYfD1KldIi7gQ6ipKuiegCjBIogfTvJap
         9f6g==
X-Forwarded-Encrypted: i=1; AL+hErEPxhozOhMwKfW7nguAPkjCZjqq9BxXaR5e/KVtp/MPGib1e0T9j7SUaYF38t6Yf/+ogJmTTK4aUnTp1vk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIsBOs2yZwTdhtsUzxXbxfz4fCdwibrs4tPtYNcny4WsHtUr7d
	BP7ikyvlGQPscn46dgjCymaHqet8gyPIxm+7mroE9Z9HFJ/XmZbAjjjrv58dAnJhXeK+1GfQART
	II+liYH8e58cTA6NvloNimsbVN1AdV6U=
X-Gm-Gg: AZFdTZcLA04AHybOFUFdTXryILag2kXjdXrUXTobBYzCZwaArnAynH3tKllpqgYhkmK
	dwZhuL7Lx05G1NW9vQ6cbiuQp7dOXSJS8DKYB6HmneQDVrd75nZikOcwsfabBK7XTeMk3uNM0p7
	RRWDLKNYaG0o3dJCCbt+IAuWj6Vc2IQi8ZiiR9Kq5qXxg1s001x4locdEaXe2XvSmEmBubTrEMV
	/DXiB+dXyyfm0O7RnJ3kjspZ7OZJaRnGR9UEyDmNXG599Nl7gwMX3S5z0jofLjif7UtB7he9VZH
	XsY0dEQIXuiiaQ622Jr0o1zjugq4rbA5TUSCFZAJa3KfrpUT3LZo5qFwxfYCkKA7XQILC5Bsjgk
	KmeqzF7256lEQ01WW37T7z8Q+YHRD7J8mwg==
X-Received: by 2002:a05:690e:168a:b0:67d:a676:2623 with SMTP id
 956f58d0204a3-67f7244f236mr2749890d50.98.1796477814604; Sat, 05 Dec 2026
 05:36:54 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 5 Dec 2026 05:36:54 -0800
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <938c3025-deae-4fdd-a262-184052392f35@amd.com>
References: <938c3025-deae-4fdd-a262-184052392f35@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 5 Dec 2026 05:36:54 -0800
X-Gm-Features: Aa3M54pxFMhvfxMeODwUcHTGONrL12NknSRDPdvYmTUq056OkWoFNggvMU17Bu8
Message-ID: <CA+gYdc040oMOPWYFTsQUbjYW3fF0heE=d1oMxgcEbi0xOpFs-w@mail.gmail.com>
Subject: Re: [PATCH v4 2/5] ASoC: amd: yc: share the ACP6x DMIC board list
To: Vijendar Mukunda <vijendar.mukunda@amd.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mario Limonciello <superm1@kernel.org>, Venkata Prasad Potturu <venkataprasad.potturu@amd.com>
Content-Type: text/plain; charset="UTF-8"

Hi Vijendar,

Thanks for the careful review.  Let me explain why the check has to happen
before the PCI driver binds, because that is the part that makes the
placement look wrong.

acp6x_init() is not a passive step: it powers the block up, takes it out
of reset and selects the audio clock (ACP_CLKMUX_SEL = 3).  The damage to
HDA happens on the other end, when acp6x_deinit() runs from the runtime
suspend path and gates that same clock (ACP_CLKMUX_SEL = 0).  That is the
CORB timeout described in the cover letter.

The machine driver probes only after snd_acp6x_probe() has created the
platform devices, which is after acp6x_init().  A check placed in
acp6x_probe() would therefore run after the hardware has already been
touched, and returning -ENODEV there cannot undo it: the block stays
initialized and the next runtime suspend gates the shared clock anyway.
The bind decision is the only point where not touching the hardware at
all is still an option.

That is also why the table lives next to the device rather than next to
the card registration: it answers "does this board wire the DMIC path",
which is a platform property of the PCI function, not a decision about
which card to build.

Note that the final state of the series does not export anything: patch 3
evaluates the predicate once in snd_acp6x_probe() and passes a bool to the
machine device through platform data, so there is no cross-module export
left and the machine driver does not query the PCI driver at all.

If you would still prefer the policy to live in the machine driver, the
alternative is to keep the PCI driver from initializing until the machine
driver asks for it - a small power-up callback invoked from acp6x_probe()
once the board list matches.  That is a larger change (init timing, error
paths, PDM DMA dependency) and I would rather not fold it into this series
unless you think it is required.

Thanks,
MuXian
