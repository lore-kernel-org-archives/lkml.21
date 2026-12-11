Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980863;
	b=GBhQKYCAPyKN0hL9ItJGdsh0IzjfkITbNzoEbd7humd4miUrLlagtfp1UJCwEGWSw0lu
	 bNb+Me9gzTJvdTuxMuOnWT8IqA8xkrLE+C4kGeZ4Vj47jMOFU0zTxvVnHjOv6oX2kc3wN
	 BX0pKwQf/3tf+183KYTuHHdE7oDRnu7vRTQ4+/e12Dkfo0d52urzhlF+Pmwp4uanJ2Mca
	 ciV39SkaLE6Uev9QUaE4w3c641aXw7LkMKy8VLknRUngIkixNcgDS9j7GmR2gsZdgHCbL
	 ZpkxNk+ntybsc17pDGWZ42Wc9GAs9PcC6avTOzlUZjl8C7FR4JXr0YieayrG1897a9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4oDu785aMQ/W+FpEnQs4SEamqkUUnGSrcQn6MpIqZZ0=;
	b=2IBcAfIsQY2yggUjV4qUJ05REgC1ByW8oaiONNmpwwPQINAVxicEr4L8I72rxvfXbmsS
	 NxgduN2YnXh1+GkoDU8Cf02L6+RyejMTtqDlR5JTaOtX8jPEd4daRwgPY0AHLo+ZhKVlf
	 tN3NsVi1G5jtKTmUMbb9mSFzw4I0TRNt0vtz+U7Q2RQrTijqnaz7GnJc0ua/JbqoqOxSk
	 RoOtB4Zz/MuftpPuWywLP+GilZrJyXpKjLfQu12VrvuvZdj/BanxNEQQl54qawiaUbKj2
	 9hPGkpgVXnbymPbm+EJyTVWlKw3J2hrPwgZN1SjoD6rKT3vgWZ9IBVHDjWVc9R3l8lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcjUAUy1;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E495606A330
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:21:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E495606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcjUAUy1
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1b81f073so242135e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:21:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980862; x=1797585662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4oDu785aMQ/W+FpEnQs4SEamqkUUnGSrcQn6MpIqZZ0=;
        b=JcjUAUy12Ag1KLmwvF247/Qs5LZYuYxHNHLSLtTsBTPSb/sEoINhw4zmEKZkZouinB
         Q7F1d+MRSDY/6/Gya7Fwy4PoGZwBpZ82zSfB0Jyi9C6HYN+6MzkbuFl5K7BKPA2YZt/N
         m0nqRXihG1ymTcxRUXk/SKmt8HI7wZrtltO3sdxpLSWbry7USFpNFkgMeJfk0brTOK/E
         GtRlz/bmZKTYUAhj2UYS37q2EIncXWOB0lci/i/Po6xwQhkH2UvullpDW93me1om0l6f
         etKE5CcStvXvXBNhxXcZf7zX9YzRr3Yqax0QC1T/ep7k0kXSYdma48ty8mANPQG4wyTm
         1rfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980862; x=1797585662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4oDu785aMQ/W+FpEnQs4SEamqkUUnGSrcQn6MpIqZZ0=;
        b=gIPth1gyBDIFKA8tTYtIDCgrNWrg8KI8qTJa1fMdcxlJts9NJJSvY87ylHS0cZ40wO
         GBJCZeN20S9dLJPJ+OdD3xVCUhKqG/K3wUX7AzOMf67shrVobmdzYj2jPLuTsCW5WGyy
         aq77t5LcLPRovX90kCrjKazjwoh2eOccHqwU8bbjPXZysF06dqv/5OcbeuIoYAEYZkLk
         MK1uP+nU42p7sjmBVNvKR5OB1+Q8xYwPAzo+dGmSmuZTN9t4CDX9oocN+c1PqY+1Bu6r
         ExAraLCmAJppYcKqQxarer0oRQWdu3lJQ0bn7dP7uPEct5jpqMztXDc97/SBelsgDzcx
         ZIMQ==
X-Forwarded-Encrypted: i=1; AL+hErGFhTH8DZ064HlnvmHUsFbP1g+dmM+pV4WJ65sO6M6o3bCg8VHvg8xnb5jTIdpwrJ3UMBkEXyTHaSoEGgI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdRvjyK1zTQd1AdaLy3FZShfRChErO06Ks6vpmiJDW7/REwz7W
	hKqaopQw9iwg3pHjuIgJcyGhiK7nU438BFyjDqRTnUU9aOrojyEiNUZu
X-Gm-Gg: AZFdTZcn8IGPW3I3cmCgfNESKrtULs+z4I6i9vTO+9oK/f5BM8iWZgBU8DHHqTyYUvS
	wmQKu302dm73tGulxuDaRLhqGxqHQFNR+SB/GbKGihb788xyhIzqbpXppg/tIYlslaNoyeQD/sP
	V0LY4jE4ov6DjOkHvB2uqIYSL4zPzKf1A8wPf810K447h+W1BEGNBhC58gCLW+B7VAhYEQOhTpL
	tlZmxpLSNip0I2eM8E6RVacrtuFx1b6EQRIa7qh0I24o3NZdCu36z0zCLuKyoKboiPghBOMiWxv
	60SmeWaqoFrOzbois+m9Gt2RqN5taafcRnw/eHpwChvG4qH5dmHkF3mb5GQIX6mXuJSPth+8snK
	Ui+/DCsVmvVnC2AMsozBDyR2VZNC2kCsqq45ue8qaNWMDNmaQO6nzEOhUSyf3ayO+yrLZOoj9n6
	fBP6JoYmbDc9knBoHTSvUHE7QD+xkOPjuRmG1On80qdwuEg4+lCT0S3JQkxcWodEK9Hn73xWgTx
	NXUNRUVVaZF+BQn2Cau7tQEmrQVIE+kP68oZ2dnjAWES8EolieIENk9l8G9Xn2HaLntFVge49KX
	TxSIVrndWHK9LTytm2oBAM6nXdbUB0E80UmycBzB5S9dUPN+8xE9uh5t8jkCATLC+jPbHDU/gpV
	Zmu12amfxSY1JWwJC5V2rlR8MlM6TjEWors7K5vR+/68Do/7uHFJRktovsX8vvlLirwScQkx6hk
	MIbMcdRA8Wmb8=
X-Received: by 2002:a05:6000:24c8:b0:4e0:37ef:334a with SMTP id ffacd0b85a97d-4e3e30bff91mr1261723f8f.3.1796980861647;
        Fri, 11 Dec 2026 01:21:01 -0800 (PST)
Received: from esteban.lan ([2001:861:8c93:c8c0:2cc8:b7b3:c821:c746])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430ba3eesm3996756f8f.59.2026.12.11.01.21.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:21:01 -0800 (PST)
From: Antoine Pichot <antoine.pichot@gmail.com>
To: Sebastian LUCAS <gomme600@gmail.com>
Cc: Brian Norris <briannorris@chromium.org>,
	Francesco Dolcini <francesco@dolcini.it>,
	David Lin <yu-hao.lin@nxp.com>,
	Sebastian LUCAS <sebastian.lucas@actia.fr>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next 4/7] wifi: mwifiex: fix races between device removal and the iface work
Date: Fri, 11 Dec 2026 18:20:59 +0900
Message-ID: <20261211092059.525618-1-antoine.pichot@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208-mwifiex-host-mlme-fixes-v1-4-ed6d16639549@gmail.com>
References: <20261208-mwifiex-host-mlme-fixes-v1-0-ed6d16639549@gmail.com> <20261208-mwifiex-host-mlme-fixes-v1-4-ed6d16639549@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Sebastian,

Thank you for the series. Your patch 4 overlaps with a series I sent to
wireless on 24 Nov, which has had no review yet:
https://lore.kernel.org/linux-wireless/20261124005935.290010-1-antoine.pichot@gmail.com/

Mine covers PCIe only: I did not port it to SDIO, as I have no SDIO
hardware to test it. I would be happy to work together on the SDIO
version.

Kind regards,
Antoine
