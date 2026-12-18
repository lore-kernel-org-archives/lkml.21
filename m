Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620487;
	b=ILzCG52bzmZ7cd7LG+oVp/WDTk3WObrXw5nWYBFZMSrS6LdvsF4F7tqEUyfkigXjWaEZ
	 uOBX+sZFBOmAm7YzfF/1rIjEMMzYLA4OvPhJ2uC4ZeZaboYd65fDqYtvAK3o8gCygWwl1
	 qfljnOlcdW9Tchsujlh+QHVz9oOVzpbseVPoJ1CIpws6FjtZBgFliCfRqbYc+9x+jPwkx
	 r8J2NmUAw+x5ErcR8a4ZwxrxpPIJZDGFD5vY1tY4TKSj7PIHTLq10ArReUePrYudDCbzg
	 1ILkStwAw6uNBDzDK3h7pV16JHCK0Qy3neFMpP19SjC9a2907yoGg8m5b7JRkHqHQYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3xwtgPE5N0FoEYOVii7ri5gG0gB1Ctqkg8HsBmRO7ks=;
	b=pZrTiIAfFxmWQ3xbmoL4ytAp5CVjTxf01QNbCYabAyAEfahuSdGb6ic1OMojHa3xVvsh
	 SiCtzA0tSPeOv/ttTeIYxYaaqi4klBD9kWBR8/KchR6ZOIFjJFUkTjfRLEGSGHcpHG3bq
	 +EwaCCX8St32nt6jKMsXVFqd4sNO6+eAbADkU9QCi5vOpp2n/p7H9kcHJs5MbNveAqRn/
	 s0wFeQKpPstQPNgiZknQ5zFxYZ03W9uKAtiYMZa/5RFDzxEhvxXchihBNAz0WfPCTXhR1
	 nCxLByk8A+AB790ntFnMob53ShHzlhjna98ksv+wkxCEsnOo7gIi85OFGzhLkOOVLBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slsB6Cr1;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC89606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FC89606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slsB6Cr1
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so23133205e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797620486; x=1798225286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3xwtgPE5N0FoEYOVii7ri5gG0gB1Ctqkg8HsBmRO7ks=;
        b=slsB6Cr1hMk2WeCb/h9XTBuWwf/Rvofz10NohXtXN6mjAqMUjXtbCHvKiN96Cu3KUm
         SfRh4UV6eUbl7AIDT4mC/q+BFYLtQV3pVqvwUeZJ0gXcVB5swdVjOuNi8TizNFr/iIxg
         7X3HqwVWiFeBfxK5fiu188RYFVfp8igU2mk9or8VZ0cWuO8iVzJZTovUoNo0KF92QoSq
         CkenWuP3/joWd9ur/Xr3QYkvanuRXtNpnSgsyEtQtZymdZ+ADRupX8yUZdAQGsavW6Qz
         ynXSIMVHpzMSiMtDDvetA8cmIDkEhG4K0tvGInfevaslj+Gzj54ZjEg5vhfEPZQleCGO
         N8QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620486; x=1798225286;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3xwtgPE5N0FoEYOVii7ri5gG0gB1Ctqkg8HsBmRO7ks=;
        b=VM4a1TUd2vroVXpEGz174G2YpB8zzc7uJpdX1YGOvUwZSswDjTbkVwtEhammWHWX7c
         FwKC41vrbM8gze07Z2o/NNVk/4VwJ7jMu4eUNx+5ga3jl7MCRWGmm+0PWPCvQEe5n6ol
         ToNh7flASz4YT35t1Ew2fyMgHT0ybLq75jju//hvZTzn82ZdYcccUad1awIsVSM4EH4+
         qbc2v6touG3pnu0UcLIn7gV3vxDQIPYBWD4Osi8Rgh3Dz3ebSjOfrs2wj3KuP1QN1qC4
         qLhNDhyTNQkRaIihf1fNEixtIoH1Qotmpx52y5GIPyU7ePNemvlmzSNYLLznQjUXraot
         WK1g==
X-Forwarded-Encrypted: i=1; AL+hErHyZnWWZa4AQxLJjAaBl/aXHxY+RCNdS7HkSYntW8mFL5T6c5lDV4BigECTLH5094xUoiRCdL43WTTL+Iw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1lC0qho0Awz5PcxwDHDN8xUgJXBQFrOpT6Y5S/c0fKolf0s5b
	1gDiG5qYUE75pxpKQFykr1QtO05vEVakoK3z/UJFrB4EtNLAQ59nZMU=
X-Gm-Gg: AZFdTZd6j6xW+y4nJTsoZzKJLw6jO2qrApkhMJFPkhsawqRCe8Mfndr6i7UaiN6QtW0
	ytPllisInhNCyIJX0lJGMuwWI8CyM9nkoxwCNOvX3T2b/S/ediaEqOdI+qN/6867WQjwzXGEH4o
	kY9Samkh44SuX9scBtoTIm37hpeRqUVQAwvgv8CPl4u7LBLWdr+ORGa+62WBbXepOIFDv13WSHB
	NHhdx8lU09mdZtR0AXWwKAQ93EBl/4kj+l6FklcWNN4IqNiThYrHW2frDifjGAkhKZrsWpGdy4M
	wlcSOcbYtp51NMcGmwKXitVHEfnYp5J0Hdpm4q1GV++LbDG5z4Rdy292jSIT7kkhAEgdaP8ms/O
	UoDqH5JeNg0SLsVNqns5ivqXW6MAzNyUcdQI6iG9rDGTOdTKj9ZM0FIRZxQei34Dm1EDY3beDwm
	l0n9KDCvbt30vgss3Z5PFXPpAjIh84kcmEUZOEqk/fs1lcKR0krr5W+XQ2Zt0sFwGx/UeQ1PvOd
	QcxDlDi5oj1qOrdUHeKfdo7KyyQnasWPC85IF3B0ViL0SkFS27EbId3Fr5qm02DlUu244f5ZtfZ
	PsM760OCbXhx96Z9HAD9E+aOCUp7I50KWifybcKw6jdtqTT9ds//8B5OQIYg6dBDtiiupzfqazj
	YDieMeljG4HnjhOA=
X-Received: by 2002:a05:600c:4ed1:b0:4bc:309e:7353 with SMTP id 5b1f17b1804b1-4bd9e0a5cddmr119441925e9.8.1797620485587;
        Fri, 18 Dec 2026 11:01:25 -0800 (PST)
Received: from gm-5411 ([93.145.31.94])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2cc7bdsm15506505e9.14.2026.12.18.11.01.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:01:25 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: linusw@kernel.org
Cc: andy.shevchenko@gmail.com,
	brgl@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	emanuele.ghidoli@toradex.com,
	francesco.dolcini@toradex.com,
	francesco@dolcini.it,
	gianfranco.mariotti94@gmail.com,
	krzk+dt@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mwalle@kernel.org,
	robh@kernel.org
Subject: Re: [PATCH v2 4/5] gpio: fxl6408: Add pull-up and pull-down bias configuration
Date: Fri, 18 Dec 2026 20:01:16 +0100
Message-ID: <20261218190116.45888-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAD++jL=uWwB4w63v3pKP=n2qGp9iMxSvBSo+yWy-cpkVJu0jhw@mail.gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-5-gianfranco.mariotti94@gmail.com> <CAHp75Vd7eSK2ArEThxbrPY-wSOfNZR7MKjCcxURoW_Xe-KH9UQ@mail.gmail.com> <CAD++jL=uWwB4w63v3pKP=n2qGp9iMxSvBSo+yWy-cpkVJu0jhw@mail.gmail.com>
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

Hi Linus,

On Wed, Dec 16, 2026 at 09:54:13AM +0100, Linus Walleij wrote:
> I think it's OK as long as it doesn't start doing muxing.
>
> Gainfranco: does this GPIO chip support multiplexing around pins?
>
> If not, this should be OK.

No, there is no pin multiplexing on this chip, the 8 lines are just
plain GPIOs.

Best regards,
Gianfranco
