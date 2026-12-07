Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651353;
	b=fhy1Gdpnv4KwOdCnR1khdCqoD2yzMVp8eL+3Lh2g1xbsUVADWOwV9s1i5jxeT/vQ1loD
	 vWNvwWLZrKwR6wFnO3nN73RlVnLBhpJoxOagbfi80DVigmn3CtC6iYRbJPcrg4x2p59xS
	 zuqMGNKQp9Ixvr2bFXQ5LuHLqwxyWx5LJgk5P6MkytdyACl+Fa8lqDvEtAXSKrHpIwN8s
	 HCCX4//8VaVWmgKuWrjbJcgAcWsEMowApybw+CNL2WKw5eV0CIO8Psqpj5gishCY5natf
	 wJ9P3JSc8Xr/c9pIlK71rpEaS25DJhpKkrEGGGtpEtk1obWHnyfuZ9dAyoQBbFu3P3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=yLm302L+zcajE3cAo82gJwQT2Y/+a0egN+/saWTos80=;
	b=gWDi53o2IbDzKqH5KV884oioe+GToTh2uVxGdMI3w9bhdWKuUBMkNe+Xm95aBSOey3f5
	 Hpkf8/V911lBamdBH1td3Thy1BeL1d5sWl2LYn8CcbVaaShiBeT4PtDID3s7uI02g3qaA
	 pWNYMg/CE/RAQI9/FgmnCJLsChSK/FdgG9dSHDqdYi9AZFl5oUGDM1XYIRnw6DH5vuJ05
	 rDVRozwtHVSEgRZG/OIYE+mmahex4Ncv5rZ/QcSEW4XaR78KhU1bL8Q777gWhgJy8v/oG
	 i3xgblq+KKiEP2DBLIWkZHpxLCfp7WyHzNzxhtTD0TA0EtpzQoP3Em3MESJJ3R33whQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qd79sclx;
	arc=none smtp.remote-ip=209.85.221.72
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E92CA606A33F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E92CA606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qd79sclx
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-48e0fc747a7so2390140f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796651351; x=1797256151; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yLm302L+zcajE3cAo82gJwQT2Y/+a0egN+/saWTos80=;
        b=Qd79sclxg/ojTAoME6u6hBMZFrVUef1JZaI7hn11uUVtrl80Rb33jfJeNuST6/NYkT
         I/zqyTPgszDb4pzTudyDPJAgclxyrC0j/5PwDx1DeAJj2whbmSDbZIsT0o8P9VlufzuO
         it109pj4W036tCTp77LecEb2M7ncXXkImTlC7IyoWO+z6TlV1N49KYGWjdc4YZ+7ITUg
         pBdMawujjmFaB9gimSNNzEhguWp0rdhPCf/bAP49PCM5gDg5PiMFCFg+aiyYb1kLnHZr
         TsWXC4S0Cwo9m8PkwGCSbj5qvTb0CHwB75H5UxT1a7awXTAuGgHc2ypK+loa8ejfyZCW
         vXcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651351; x=1797256151;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yLm302L+zcajE3cAo82gJwQT2Y/+a0egN+/saWTos80=;
        b=N+t0Q7kZHMMkt8k2acUmOtGhlZBBAbD9yQawdOvPD8iKuKviJnyJ9x/z8kdde9fZmP
         tPEJPoYzKB9Ga95bR3r1tipZg/KHWCpNDvXqT56CtC3+US5vg/PMfR5RUUTkD4wjiA4+
         RSVKT1iNI5b1PEuvQwSfzPr4XsskcC+BnX1426vZEU7N/IEyiBT8nvTBl3sAkSAUrEdT
         NdGwPVjFIAV6k7wtgxU2LaiHJkW8NdHnbOsvccnqCK8Qnh2YRZjWB50+OqccjU9ItF6U
         uoo55a/12+4XrYMQnMGOp9Z7GzvxetsL6TTvrLpwNT8Fwxys5P2EVGEUrD+HzMEWgy3I
         0l5w==
X-Forwarded-Encrypted: i=1; AL+hErHj1yrPhgSuEmDu9jX8M2qkvbEoMQo1nH1FRxSlAOXD4gicZrY0dKntTBWC7jfIydGcSEuQd0CBloJJzlc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4OzJdLg+52YMqaBJPNKjo1+8yKNLHYLn/VsEGOUUd6KC+QEE2
	QLpuuz6MklVk+zndRQCEHDSW//ungcgYEWhlUv1aaX9wInQur6s/JO1axym1C1w+RVDP+cWeApj
	9m1+qKwwYL4iu3SRFdQ==
X-Received: from wrrm16.prod.google.com ([2002:adf:fa10:0:b0:4c5:4468:fd71])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:4812:b0:48f:88ad:7b54 with SMTP id ffacd0b85a97d-4d4e5406c4fmr14406633f8f.19.1796651350007;
 Mon, 07 Dec 2026 05:49:10 -0800 (PST)
Date: Mon,  7 Dec 2026 13:49:08 +0000
In-Reply-To: <20261206193147.618146-1-dakr@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206193147.618146-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207134908.3591254-1-aliceryhl@google.com>
Subject: Re: [PATCH] rust: pci: let drivers opt in to driver_override
From: Alice Ryhl <aliceryhl@google.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Alice Ryhl <aliceryhl@google.com>, bhelgaas@google.com, kwilczynski@kernel.org, 
	alex@shazbot.org, xinmengs@nvidia.com, ojeda@kernel.org, boqun@kernel.org, 
	gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org, 
	a.hindborg@kernel.org, tmgross@umich.edu, daniel.almeida@collabora.com, 
	tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev, 
	driver-core@lists.linux.dev, linux-pci@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 06, 2026 at 08:31:03PM +0100, Danilo Krummrich wrote:
> Expose SUPPORT_DRIVER_OVERRIDE on pci::Driver, defaulting to false.
>
> Commit 9472d33e3998 ("driver core: Disable driver overriding by
> default") introduced the support_driver_override flag for drivers to opt
> in to matching through driver_override.
>
> Upcoming VFIO drivers such as nova-vgpu will need this support to bind
> PCI devices through driver_override.
>
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
