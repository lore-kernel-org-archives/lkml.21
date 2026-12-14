Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283516;
	b=KXoINIQarEV2OU40N2uZjITaovmZLrC87iGn6CJfoLVAOp27JanBHe8mdcmbxAsl/f4e
	 tMUMvJU8YAOQcpRcSwC1yQeXZITjuK1Wq2Bl9yf1819rLXANMVBMe2NcI8qO2njoNwF3o
	 7CNCAtZlSpGxf4Si+wRmTMOIS4Qpgm9E6USMULZE8qKSBxJj5DCo/VlcJh2KTXzH5cn92
	 WW3+0VgGs3J9DFRbbMhH22wYCgE8wXpbB4KwPNvPJ99HzM/myMbnKP8Y/AuazYf+CFG8V
	 Y4nUQxVyuAcFONbFQYmyuWJih8aAOJfJIv+DJcAdg7MMreO429X7BaUI8vfiPin8P/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tXoLYAi6ghE8NArOqp2nFk67X9N33VQtWghDfKEjG+0=;
	b=owzEpysroln9CpwWe2kwZ4Vn5akGDF8PMCg00Zh0YHrMzkvK2ku6wz5XmXmJRkbshoHx
	 3X26F4oZvuTP+oeNC5rMRAi8bnNrNOBpxmSTwNx2cU38rzYDzBHSeFzKWYObNgWJzAhQA
	 3lNPP8NKTx8/Hc/PdKdIOXalcUfyaCsdubg2MQUC2Y+k1X+Jt74E9dF63z2SZZJPhZpzq
	 DJ5jBjnwUfSyH8tQnViHAYyBUH3eu79WHIGYvF4nXhXJi6/VYcse2fDkwOpBfi+/eZse9
	 IepGrMFXSZ4egCZ/ee1dqMsrvSRVxLxMrpiNrJu7Sy9c3E9HQcI7bgqQ9qFrubd6RgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pr9vz1IX;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E44F5606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E44F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pr9vz1IX
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7486eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:25:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283515; x=1797888315; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tXoLYAi6ghE8NArOqp2nFk67X9N33VQtWghDfKEjG+0=;
        b=Pr9vz1IXR6AUZq2hIGyQm0WOXtXUQu+6Pco+e2RzOhJt0gO3AQrS0LxuXpBW/iTdab
         uX+20FjZDuZPiRgs9ONFaoAv/4XG5CbeOR2NtCmWRVV68lmrVRLH3h6EpuNM5Ce+vyEL
         mUscsbO+Sa7wGvZ6GRKqG4urw9WY9di0U857hR29dD+Pvlmwe+/UbRLYppU4vQkMBhzn
         LDzHO06NwKviAVk2a6WvRlNqe/VvgKL/rpuZFyYEp2ysi7/tZv3db9oVEaa2YZiAXFHQ
         T4SA/oNvBQ8eCAPZd2xmSi41ndP5Mj24i0u4gS2ZtyqqcZpb3tUbeTfWiROYgUzX6J24
         BoDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283515; x=1797888315;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tXoLYAi6ghE8NArOqp2nFk67X9N33VQtWghDfKEjG+0=;
        b=gjJ2a7SOWa8oiRAVl8U59rGnJvKfHGLL1/TRAAqfJedgOIr3BZndAHxoyyGgNXG7Bl
         OvEUYCA6I1TIUJwnKKHaB4+pxg3rOFMH/jsJh94GQD/WyRgIdDzGvEcijXfXkIkP749L
         qqwDLh9NGNfdVdhGTFQXTqAXzNrqkHXY3Snz+2SfZIMuP7cpGYxaSKUgvK9PIAixDDj5
         kWdLivJA77AucJXHQa5gkKBeKy4gDylJNu5uN9dj2T5IB6RmpgoF4So/C8c0Ymzo/wP2
         pesgZ8lYnPpgj2vcxKESIzf2TyNeCEWntsDUYeuIUZP7h6B5nY4n/ICnyhsbHD64MGaR
         /NWw==
X-Forwarded-Encrypted: i=1; AL+hErHB5Va50WJeReoEqBreXMPb3uPy/d/OK/tBFh0Cvskf0a6KMH86ZWZT7yosSaN/aKJkU/4g66tbYp0guOM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFk+2o/6VtABXR5y8n8mbwi9MJTeshWo3TrkBg7/psuZqO282eR
	KQX+kPlX527E8Yy8NeOi8YZnJEfzvvhjCr7f0Ys1m9dXELR4BOlI1bu5gci5V639KSs=
X-Gm-Gg: AZFdTZfFUSxtOsYztwkQaNOyvRBoGyA9Oo3FOaLLLt9V4hKb6pHiiDT40xLbNj+75n9
	7JfzlV4/2tcvmmYBOOyjh+R8TQj/rBiciD2J8YhXmHCoGIXq7aZDTLc42gvvvlB9xTJQsepJ01L
	Xnz8kZrKmAEQER682SD8JIjG9xytqsz26SlWoGp6TQkmaNYVo/8HpY7b+QzJmIVAPxuLW6wIQH2
	u9T62VxiHLdOARh1Avhn2jIjtWNuHCak3WDlK4vlXMaLWdvq0SVV4ncsD/oLdSlSjlegCr55aTN
	ktNPQ2VlUjw/K5Y3YIB1NzJ8jZ68Q4Y+5iH+Wm6oHE9PGvjITPoU2VQXrt7WTaG66Y87jOXZx33
	Y9rw/xf9lC/NrfGdpBAEUGq8oJrIMs3psuYuO8EMsYeSQIPp0s4PuGYDnzAv91IiVHMWluLa/JS
	dBVwcPWgKPwxXZOk/FkVv4+iwJ4JD35sou/3k3ZHX5Dj+FdqffBDcIYe5m3ErHS7ylDnAlSvPrp
	/ZH9V1n8fgdprtiRNaSEK5z+cXBVRaZOnHMc4NSy/dIeBA+YzAQe4PCKfeK53qJmRmaS3qClMiO
	dANJGwUtpv0iN/XZ4/uujSbo+IYzwGlQ7e808Fn/486k7E/9doHZlYvqcRHOJQzplAe+pWEvw/X
	nStyVtjJDruLmHQkr0TPXvg==
X-Received: by 2002:a05:7301:619c:10b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38a3dcd17d2mr440232eec.31.1797283515032;
        Mon, 14 Dec 2026 13:25:15 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm30827605eec.28.2026.12.14.13.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:25:14 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/8] Add Allwinner A733 USB 2.0 host support
Date: Mon, 14 Dec 2026 18:25:13 -0300
Message-ID: <20261214212513.6929-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
In-Reply-To: <20261213013127.3204917-1-alastair@d-silva.org>
References: <20261213013127.3204917-1-alastair@d-silva.org>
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

On Sun, 13 Dec 2026 12:31:19 +1100, Alastair D'Silva wrote:
> This series adds USB 2.0 host support (EHCI and OHCI) for the Allwinner
> A733 (sun60i-a733) SoC and enables USB1 on the Xunlong OrangePi 4 Pro
> and Radxa Cubie A7A, A7S, and A7Z.

I booted patches 1-4 and 6 on a Radxa Cubie A7A (V1.10), on top of
v7.4-rc6 + sunxi/for-next (c9700803) + Vinicius' sun4i-usb v4 and the
other A733 series this needs.

- A USB 2.0 flash drive in the lower USB-A port enumerates on ehci1 at
  480M, with no enumeration errors on ehci1/ohci1 and no
  clk_ignore_unused, on 3 warm boots.
- 150 ehci1/ohci1 unbind/rebind cycles: the drive came back at 480M
  every time.
- With ehci1 and ohci1 unbound, mbus-msi-lite2 drops to an enable count
  of 0 and usb1-vbus is disabled (PL2 reads low); both come back on
  rebind. So the host controllers do hold the clock, and 6/8 switches
  the port's VBUS.
- PL2 for the lower port matches the board schematic (V1.10, page 14:
  USB0-DRVVBUS -> SGM2576 -> VBUS of the lower USB-A port, whose USB 2.0
  pair is USB1).

Not tested: cold boots, a full/low-speed device on ohci1, and the
A7S/A7Z/OrangePi patches.

For patches 1-4 and 6:
Tested-by: Paulo José Rolim Braga Filho <paulojjj@gmail.com> # Radxa Cubie A7A
