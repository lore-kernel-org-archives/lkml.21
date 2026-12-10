Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895707;
	b=v9/d5KV9M2LljhAighQPwAGpxMK0YfKCe55SuCSXJWlMVD5+etRk7x8lVSJLBkVI976t
	 tIrZMhxKyBxo1Mer0Vol9m/zVH3l0HEimaf1IBquofpRYDp74x9caPy1OJ/DdJkNph+0S
	 x1jjkOhIjE2lkcnvTpdHTxvuvA9K8ih+9O+56aEPuMp+zMTyKBisEPzmXfK0OEqAejQMg
	 p6FDFQfK5qL+GYkBxSO4I9dxLWVN9ZBN61k1yfD+U/hwAXxOlP2QH04kMeeTLBEm7rgHC
	 27s7QV7XXJ0VhK2D3wzuLlE0V4g2by0o+5kV8G9ce8q1LXcz2myBhHr2ukdAqcu0oFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5iy2Aj8aSVpQ+mUZfRy6CyXYvgmGdZoSVFXcEDSqrIs=;
	b=PzHGT989TbqcwP70mNyHxG4hra5S/cOfeY58yXrWe7+8ftxxatlcR/gjZDjkUU5JreSH
	 tIrBO5v9dnuobOCQeaRDsdjveTO7kFjBJ2YK+7pwUhLuGrhqqAqcN0SkXFU9MoKR9/5Lb
	 6aWePgFLxp+leQhOjeZIqdnbcPoR0dON07WgHy+LPLqJNl/z5ERatf0LNG6UZQXMRck09
	 zqWSzPyho6IDgzWH/5ym70npaFXdPGS6VQBI7HwSTYt+jpSWSANSv/bIjQUVAFObys7q2
	 jfK3n6590klQZyfdE/QG/6TlUiM1GbATeGsnAPGBDS3908unSdoBRgyTviwTh44yFtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=raWT2TUR;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F215606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F215606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=raWT2TUR
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f066274caeso12193125ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796895706; x=1797500506; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5iy2Aj8aSVpQ+mUZfRy6CyXYvgmGdZoSVFXcEDSqrIs=;
        b=raWT2TURrm5GsfozSk2k50Gdg6g6sR3dq/aomu3N5QqUasivh2tvskH3ska+xICPqU
         YANafBVE8jMrwI+w8fPL1bX1uADv0OkFaHx0uM919o9+U8QqvB02RxJEpCOeeKZtFzkx
         jyGS80RJuaIrYWOY72nznuGGrqcq5lg5s+1jF177mjY3UwPsc+C+2ntwsbvsHPzQoqeA
         Ir4MRXsbUN0bbDTDXiWMIl62xs+2+jpEOgpnnzWA4KfS5HiORGVMCGqXW8T6JTDsiaAa
         R+Ur5ryVZoWN0ylUv1l+85N7K7XneiftHQ2zIl1l0wnL/fLLPBgavla50kWykUnXd7if
         hSoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895706; x=1797500506;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5iy2Aj8aSVpQ+mUZfRy6CyXYvgmGdZoSVFXcEDSqrIs=;
        b=kYzaV35jwK1NW6+sCNYSEfv/us2P4ykcsyQp+S3eDz1lfylTLhCs9JjEwNjybdHgfx
         uAOWxLizGfY/sh47aCgM841euKdnEmJq9R3XF7+vRUuqovMo5cEBZEGjJ/7BVwOtZU8H
         DRhORnL8VtTZzPN5w/UKtb/VPZQJc7tG2ikCasd2IVMBV3IAyOp/t1EEzRdWNSzd1ec8
         ZyVbPB35cTbK9JNQ0C/ATLVWXwvwqRnawocrTJ9t2K7Skuns5pJRo7kr7bElMDoq5tOQ
         mrCAzsgPidP9WmL/X97SfXuYsFO5DnMkRWOK6NbgeJdEadtGV2a7DMwimQF8qQN29ezc
         XHVQ==
X-Forwarded-Encrypted: i=1; AL+hErEQxLz/SlKf7C3qWdmRe6z0N6HlxALzLKYWeE6eX3yT8u/VOsUO7T2XN43TjE8Zf+dkAsKkrLnRqpY+kh4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqfoCDSgXDHN1XrqowwKeD4J8t4ht+GiuCmI+xb+MZLLYOZSwc
	sX2cYDkw0+mLxFIxi2Ue+YZRFnlTHtWJfWb519EmrIvfr7aKCPE9kVh8gJJPuh5FdA==
X-Gm-Gg: AZFdTZdvYxrEJ2HeIW/QKRETbOHdRaZTn0wKMedKFvD5J+wCcO08R8pVEUdYo5uXvci
	kxwRwCmUuaChBCzbnp4orxSsFnCwDJCv3ytvMx69tLQpOORXDM4xt5i7ZkS1BOtelijLVgpkqVZ
	nXpC/Juw2M77ET2AezTtyGyzwCneSHVbrDRY8pXUg7g12bgFaCbB0Z0u2xR4loQFy/rSUnedcG/
	g9Ajz10alglY17bvNU43T5qvH6nBxl0pnUQC/R3qdPNr2iC0HLF6Wf5SDK+c+kJHpSROOzuxTyr
	AaY1KPsOh68eV4uah/YaqFUdRbUMUXPSDuuOYUiWrzSXA6RLn6LA6XvPSdGI2Mzxtq0UOrorgCX
	nrrRUFfAwT2qaxbf1QyMlJBIfca8M/0AKofavw1CgD36jvmu65fd3/EW2SOmQFsNplXXaYoh2aE
	3ZDqCL+iAtvFdF/Qwr/hn//zZ9VFyXdqrokCzhkW9eSIluxqMLog0+Hc8/XUVfCylmro+vnOXah
	Oarm2crzzUCmzTovSQCQ59lt7mwtjOT16GbzDkopsxxPVq/SyDBOrFyWGygsLDyCmN1p0jurBhb
	NUUectzqNm5uEadJLvDOnh0+BgYZztRced3j2xeVFvVR5fYjfShFLFWg7oM7KWQuPbDtgpRIMhW
	C7o62qwRe0Gj2VdHEy9Ls7sdreYbAaImqM89NkDaP
X-Received: by 2002:a17:902:e788:b0:2f0:25ea:8fa8 with SMTP id d9443c01a7336-2f42c55e88fmr54329695ad.19.1796895706593;
        Thu, 10 Dec 2026 01:41:46 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331b65sm36450655ad.8.2026.12.10.01.41.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:41:45 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Linus Walleij <linusw@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>,
	soc@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
Date: Thu, 10 Dec 2026 16:41:39 +0700
Message-ID: <20261210094139.870791-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <c6316630-b3be-462e-9ac0-293b0be99dcd@leemhuis.info>
References: <20261202103853.3885406-1-jjc@jclark.com> <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h> <axFXhmo9SIPVT_F0@arm.com> <20261209080241.628879-1-jjc@jclark.com> <2d4fdbbe-39dd-4a4d-b19a-08b6d8ece81a@leemhuis.info> <pfnvfic3dxtcldlfmlmiatnutnmwcx2ghydbyxsdrfuiwqokb6@dmcssndl4qau> <c6316630-b3be-462e-9ac0-293b0be99dcd@leemhuis.info>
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

On Thu, Dec 10, 2026 at 10:24:57 +0100, Thorsten Leemhuis wrote:
> > If a revert is what happens: can I ask whomever will take care of
> > getting the actual fix upstream to Cc me on any discussions and
> > preferably include a patch re-reverting the defconfig change in their
> > series?
>
> Sure. Can you maybe quickly mention which "defconfig change" you mean
> exactly, I looked and was not totally sure which one your meant. Or
> James: do you known which one Bart meant exactly? Then it would likely
> be good if you could submit a v2 that with a second patch that reverts
> said defconfig change for now.

Hi Thorsten,

Arnd has already applied the revert to soc arm/fixes (2b7dcba3ac9b).

I think Bart was wanting me to include a revert of this revert in a v2
of my onboard_usb_dev patches, but I don't think that works: the
onboard_usb_dev fix goes through the USB tree and is a candidate for
stable, whereas the re-revert belongs in the soc tree and should not
go to stable.

I'm happy to send the re-revert to the soc tree myself, once the
onboard_usb_dev fix is in mainline.

James
