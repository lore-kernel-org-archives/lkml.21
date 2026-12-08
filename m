Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796736227;
	b=M8vrZwdsaOFzt0v8pNJshC/jgnEg6F0gCgcRfXuueEIhSm9qfpBNDZBbFK6QQ8LN0jHj
	 owllHOI6NAV1cbgOvb6s5h4RFz3b/jPdMGPu4dIGr28kg3DASi+VytKuFZgopLFrm45ct
	 BQuLUu2ZrMiSiCrnQ6kXIa5GGIcokTYlPCYXRi+cEamNAOzWd0DfFRFT5Uvb14BjhAJP8
	 fUka3MrhksTQu+P3vqlfRmpwmXj1fYhSWL1RhUdF4L2Uz1m6YKyY4myxGGFa4/e98kYME
	 MGNw4zAe2iF/5QkVGo9PwB/8VXc78Inxt+9qm9jsAR0hP5HNqS3C/GkrGXMPzzCxBlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+0EfhdjiO1doPMhwKcLew7OSIfvL+2ZhIadhpkraqAU=;
	b=mQsoKh3soXqKePbuPCBW+LdG4yj6easpVgf87cSYJt7F8FcqIvxylEzaPxiHNjjZM+ys
	 cBaL77QYgSOjZx3/ofswbd7DMYE9jKq5ENKtiBikRcjD4InpYeOOad+GlsBOjbg2cXTQA
	 WyzccJafn0Htsbu8QbaumladXGjqpqSfSSsa3gA5Rot1o+1Y/8m6XYfAP67f4afg5SAcG
	 8OzeBYgkWgN4Txph3JBUKPAxhb9U3wKA+wSRqzS4bVFh09Ru6MEcM1CrvmumHLmrCEhWK
	 SaX89Mbis3jcbMeysazSznCeJ+MXcrB/carpxcQaofmtQQeVTvsXtKWVeMz1MIR7pKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="ClsVjO/E";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE7B606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEE7B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ClsVjO/E
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b439e37813so3068685a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:23:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796736226; cv=none;
        d=google.com; s=arc-20260327;
        b=QjnZYaPqebDh5baKLDVJbwX3BP1qoaMAo8fe1pLz9HV39nylIyhlYrFblnSBwWfAdT
         jTIFg8cxSPq59Gm08SuVgDKi1cbwFLd6mporjDCdoBw8KR8oEG3fin8IB1EMsK2FjqRi
         D2MFbgVoRTnwXSskUFvX0mvgS7ChCI2918FXZ29WVaQ6ol2saS4ZpbMZTBCjXm+ARB7T
         57kdsQHO/6jjw26rbwc7wnlmpq7CIr34/MmVh7BF7AZ8lWoPrr6EkJynBO+eaQDSGGm4
         1suZcoj7m/6WyjZWeQVY1o9n+phykVya0J4NaXRtQ0VpRiHmeu9aotBmqtWSfItLB017
         0tMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+0EfhdjiO1doPMhwKcLew7OSIfvL+2ZhIadhpkraqAU=;
        fh=wCq4oQzO2yXu4z+pEtxP4I7gUpPQhXe9ZH+QVJ/xls0=;
        b=hD41uNL/1QwUJhO0npPJzZbo0vmecu+pYOi8rXAWwYSNsXT6fkEI4KeCDLfU5Ec60V
         ycCK51ngQusFOgydtVhdalgooXKTcTBINYzjtBWpyuzuvK9uepEawQ6YMvSpuHPMgwul
         gJLVjBpnb8MZ0h2+5ms/HDgvGV8c7LrVyZrkYjEqSyX90sjuZVsOvG6wm0vcneP/eoYx
         zo31qYq32x5IbCQbglG9Pr6tJkmbnb0IBHEJG800qKAkG/501a+Uh9fofkucqeRgje97
         qYwGiOlqAEE9UKO/w5WVp9EB52dpHKKGXv87RPsgCPtgxEdn0U4kkgvWLh4WUqpEOKX3
         Nt8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796736226; x=1797341026; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+0EfhdjiO1doPMhwKcLew7OSIfvL+2ZhIadhpkraqAU=;
        b=ClsVjO/E//S95Coo4WDtqkIOGthAg1G7dzqs32AC8XxvX08zXT1g7R9Mb4ZoJBCv4t
         S/tNijz1cSqKOmmt+wZ/ZUYNeWOjGXXnKyzvyQ9eYIYzw/fLMZAvR6d9cLGbJUkCJPtr
         pZxBHKMkzkQDvkvFnBn96VxFlcNe+5ZA0W4bM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736226; x=1797341026;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+0EfhdjiO1doPMhwKcLew7OSIfvL+2ZhIadhpkraqAU=;
        b=HhFrlNflHZXpxvfeqzCL9dRV5+spUElBnABZjn4oZH4t3qICBznhyP9e8/+V4h7u8M
         edFuRrOtDu3redzQ0Qgnz8JpDGoshg3Va2HccIyduMEIzwHhyfFRwllsNC2YU24IIylf
         SVL1cdOEHb+hdzb4KOZuifWvHfjuwTEwMB+Ue8doEmdBRCY8uvKEeOQaUsnFaLshNyNM
         JPzEFdBHXsoB505bpKSH9ZvSGeNUv3ga2OukRjEILigYRb8t4gNY7s45DIlTzFrVk6F9
         UxR95ety6ScOufszPWwyWA9Kbg8kUo7dyDLkkv+vCYx9Mr3ixBcIMBIp5KlBcGhK+dBQ
         2fHQ==
X-Forwarded-Encrypted: i=1; AL+hErHepIaVaypb6HP0v2MwnGZNalzT6eitvyNBQBjy/univ1lgKEHvmOD9E/+dis8fua/obR6uw3VaWGSf0nY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYXFoxsefsZkAwwBcTgRpzBGf9exBQknMexXLTLR8L+AbAsv8J
	ViV2mFcslMAc6qtglySEuchaRQRSpcJy8F1S7zmYPwbJZzhUlyq33R6kOXt/fLIAXVzc84wqpX1
	TwD2awZRQZgJ48lesh8UVKd7JmYlYfFJgt5L9Vnmh
X-Gm-Gg: AZFdTZcppEHWm/k5GKHtaaySeRVLxCSRfgaegqJh5sZM330xAYxpMcIWiI6kAJtsU7W
	AaiiJYxdrDZ+3yY6chNAsrICu511y6sdTJ9g8oEG8t4rxoy6ZWlFfHoEcCmJT+2Y2QxQBsa7JWB
	nE5Sv0pT4Wso1i6tBa4iHlsZMJVJX4FEY0zyM1e45BLEPmOWaFsvmg81Ce6HGjMC88euw2quJHs
	+H6MlaMUfoCJuF5gLGtWrbiO1RORAxkK47508fK+1Pv0L+W7Vi9oSYKVan8ma3TXfBXTO5T8g+0
	WFGRVw3xXUOkVejaO7PHgLSqmLdS7VApO4ICRmgpMQonURyU9Xn18FNdJAAUDcGCfePW8yM8kG9
	VeIbMrxVRfCVlUnvR4JB+fCzLOaOgZHHKcNgdTx720UEoQQDdmob3sUlO1E2bIdmrmJVD
X-Received: by 2002:a17:90b:3d8d:b0:3ac:17c:6e89 with SMTP id
 98e67ed59e1d1-3b5e0603ab7mr11034492a91.19.1796736226138; Tue, 08 Dec 2026
 05:23:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207105439.380-1-luob87709@gmail.com> <20261207105439.380-4-luob87709@gmail.com>
In-Reply-To: <20261207105439.380-4-luob87709@gmail.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Tue, 8 Dec 2026 14:23:35 +0100
X-Gm-Features: Aa3M54oi7w0m5fMl5GpNwsmHI5DHZv_iO08YBdu5RPpaGZPp5-4mXIeXix50C54
Message-ID: <CAMMMRMdk1vfR1wfyc9exgyymHDEdemGEeT-spqB7QsjaoheUoA@mail.gmail.com>
Subject: Re: [PATCH 3/3] platform/chrome: cros_ec_typec: disable altmode work
 during partner removal
To: luob87709@gmail.com
Cc: bleung@chromium.org, tzungbi@kernel.org, abhishekpandit@chromium.org, 
	jthies@google.com, groeck@chromium.org, chrome-platform@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:54=E2=80=AFAM Bin Luo via B4 Relay
<devnull+luob87709.gmail.com@kernel.org> wrote:
>
> From: Bin Luo <luob87709@gmail.com>
>
> When a Type-C partner is disconnected or ports are unregistered,
> cros_typec_remove_partner() -> cros_typec_unregister_altmodes() calls
> typec_unregister_altmode() on each partner altmode while the paired
> port altmode's cros_typec_altmode_work() may still be queued or running
> typec_altmode_vdm() into the partner altmode driver (e.g.
> dp_altmode_vdm()).
>
> Because typec_remove() clears adev->ops without waiting for an
> in-flight typec_altmode_vdm() and device_del() then releases the
> partner altmode's devm-managed driver data (struct dp_altmode),
> cros_typec_altmode_work() can race with partner altmode teardown and
> trigger a use-after-free in dp_altmode_vdm():
>
>   BUG: KASAN: slab-use-after-free in dp_altmode_vdm+0x312/0x5b0
>   Read of size 4 at addr ffff88800a577448 by task kworker/3:2/60
>   Workqueue: events cros_typec_altmode_work
>   Call Trace:
>    dp_altmode_vdm+0x312/0x5b0
>    cros_typec_altmode_work+0xd4/0x270
>   Allocated by task 66:
>    devm_kmalloc+0x74/0x230
>    dp_altmode_probe+0x156/0x710
>
> Add cros_typec_altmode_disable_work() and
> cros_typec_altmode_enable_work() helpers and bracket partner altmode
> unregistration in cros_typec_unregister_altmodes() with them (also
> resetting DisplayPort per-partner state). Disabling the port altmode
> work item before typec_unregister_altmode() drains any running worker
> and prevents partner driver removal from re-queuing it until the
> partner altmode is fully unregistered, then re-enables it for future
> partners.
>

Thanks for pointing that out.
We already have a similar patch under review.
https://lore.kernel.org/all/20261018023438.3902617-1-mhun512@gmail.com/

Thanks,
Andrei
