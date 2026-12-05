Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796514537;
	b=fKv2QlSXE+v2Ffug/Af8COHOkALyXLemtyOnDoWahS/lEfv5oa5h45wO7fSmWj1d71fS
	 /WfrAyCMjjk1BUT+N9uK/eok3lpjqYZJfReUfqDHV+Alb8pO4xCcvwmKHeOv8jp4uGTLR
	 2GjaVj4hDnNw5O18unL9/yzrY3XV+KXWcAPs5EROqQDnJUotFhpBaZfFSrJFDLUPYvEk1
	 h1IJLK4X9ermdYUJlN8s9yJjEui+ooltR6thiLwz2v0wyS/BgMjh1olPirAuIpx1w7tHV
	 XT+L8PO4IQ7BdG51LQfqmmhWofBOlEqRb7qyD6ayj0q3yJnKzeuJsxYJjyHxbtFt7Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796514537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=AjMfjWLx/nhypBsfa3TBtWfPvmOs7bWJdJfSFcAcWDY=;
	b=Vpqs2W6BJ22lqotgsyEYFZWnulJ28tESvUZCzJaII6SEZn8igba3cA+jAhAyWiB3RXEX
	 3eg0b7mjcWZ6tolXimKlFA0LrAQUsCQp1Rt2uMabJcQ3HLdvzF3lv01PDincEhM3PC4Fh
	 MtKHZbyaCr9pbYIgUjvxoBzSjuxHS63dBDA0dptoeUCLWEMp6v4O3y/KnnEkZFeGEVDMi
	 KnWjt3EkgSxSu9OixpWyRJP0EP5U47oUmjz/oclRsTZo94WrsYUH5jafSUjIaCV1s2Su3
	 WlQGjQVRDlL8+eEAsCq5J14W8S1/Nx6J4G8fxCm8tGA1mzt18HLw1TjhdHmFudSguSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k97q95tl;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4409F606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 23:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4409F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k97q95tl
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-387506f230eso66776eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 15:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796514536; x=1797119336; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AjMfjWLx/nhypBsfa3TBtWfPvmOs7bWJdJfSFcAcWDY=;
        b=k97q95tlBselIW4RqdfupvYu26eEF6cZh6I31UEiEFcSeysbbasDDog1cEFPwBLO50
         +A9symyrrJU6BXZ1fMC3hSBNMk1/slBX23ixiq6xqYEFDz32EBtHh2ETLxn7wE/BSo0g
         xmXYfvxX96zCfO3q7vgcNinktDBMgpQvYQjvYXXkb0YLJEhS+sGM4IUML3ToPCEoOCqN
         dRqvPF57dNLJtpnrGMGqBs/huNloaaOvVjrVCD6anpTMN8J8r/SEPj1eag19w8JjqrJ+
         fsPHWBVWpbAUSB4sTFg3gKicBLNe5eZhISJ6ZJ0rZ9Yd/sTXey4MTQSWlerkKXGz3QrF
         +bKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796514536; x=1797119336;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AjMfjWLx/nhypBsfa3TBtWfPvmOs7bWJdJfSFcAcWDY=;
        b=YEDTdJjPtuJxHop8T837GuUve1Dgr4mrByJ4PvGISeK8V1P2+hJZhpTMlSzEE2FqQ+
         /8Tj21cdzX7i2qAV9JKh96qqEwShdfdesFWha1QszVyNe9W556vkGj8Gkf8CV8HXNeXc
         sshwEjqd75Xp9/nEWpxmyF9tfaIEkI2hhZHhhXjjNfi3EXtCo1dE+4fxVmxjUi3rrcTC
         RbnQ2q++R/sYeHZJ1iJ1khUjcUdELJrHhLV1K4H+OwIvnnY44Lr+A4Wxu5czo9eaEIHU
         PahUOreI4A51IQy7q5X34SJR7xfe0lXx5S5xQMT8CcPLpVsz0W7bRZC5GEHECi6vgRxn
         yTAw==
X-Gm-Message-State: AB4q+uH20JFj703RkXRs7vbCppeUHnrl/OCsL2HMek6l0BRwABGoHX4k
	v/ZrGdF2KChvWoGxoJ/ue6u//V8BwOgy2AfA0lWn0a8UYwZhDdv2PtwU
X-Gm-Gg: AZFdTZegGdVs/x8yJbJn8n35BSuVnG15Ob7TGPWpmmE8c/10uiHPpAYp3QloW5p7ca2
	3w8sIdNMnHO17mVn20BhenFL4ErB4BfmvJm0cE4mk+y/smo2RvkpMXe0I2PggWRocEfICMJvT1u
	gUFiR/wouOAXjkwQiCXkBcUDImc0OUFFD81XNpk81sz9DlDfpAciFA13vy07TSzt5ACLVPLshZ6
	lo9IIfohb1Qq/fwLuZJBkHxoru5EeRgwstgcK9ctR4sATzNoWKgDx3oJvFaMYHRC5OM6CdYozni
	HEC6SyF/scSBqLsHCa5gN5IzZlheKXcBdMRQVEw1Q/6bxr4WbDxrihDE0XcoqDaV2zZ0eIcE9Xy
	vc3Rgoes3LhUxln5PrI6XHU0RreFr9O+BNGthJn07oMDfdxH4OcOcXRvvh2O/LQwWxQOidTZWO0
	dZ6cqkB5CauyJTGbsNRAB0e2dWi2vrr+wPEsxo5PgezLQ+bx5Qd2lJQZkjIHHfeIkr6PUydroY2
	qWOhxkC+W+Pti91CJtAdsbuxceRg6ccKNiEu1gTXZq0uTjt8MT7axikwiaOq/aU27X+hzGWIt5y
	roa3tjXwqHrN2QuTZcP4G4XrA7rG96ImlvDXwC5RrbsMI7+wAtG9S03gcdxHV9NJDO4TavZn6Qm
	fM/xKgR4m2PrVH5vP+x9RaYQoigTpm+y/WZyvA2BEmBgUAQ7VCTXPrTvmJkwPoBx6e6p532HhZD
	BfvJbdg8oB7+ZXbeXniAUemjI6GjOULWI=
X-Received: by 2002:a05:693c:811a:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-38751fc26femr6339556eec.1.1796514536301;
        Sat, 05 Dec 2026 15:48:56 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm23776402eec.27.2026.12.05.15.48.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 15:48:56 -0800 (PST)
Message-ID: <6e65b544-ac64-42b4-a204-8bb2ea0008a7@gmail.com>
Date: Sat, 5 Dec 2026 15:48:54 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [GIT PULL] soc: deprecated platform removal for 7.5
To: Arnd Bergmann <arnd@arndb.de>, soc@lists.linux.dev
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Russell King <rmk+kernel@armlinux.org.uk>, Vladimir Zapolskiy
 <vz@mleia.com>, Aaro Koskinen <aaro.koskinen@iki.fi>,
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
 Andrew Lunn <andrew@lunn.ch>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 Gregory Clement <gregory.clement@bootlin.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>, Frank Li
 <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Daniel Mack <daniel@zonque.org>, Haojian Zhuang <haojian.zhuang@gmail.com>,
 Robert Jarzmik <robert.jarzmik@free.fr>
References: <7d052ff3-6d0a-47ff-a1cb-b7864ad2c248@app.fastmail.com>
Content-Language: en-US
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
In-Reply-To: <7d052ff3-6d0a-47ff-a1cb-b7864ad2c248@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi, Arnd,

On 11/12/26 07:47, Arnd Bergmann wrote:
> The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:
> 
>    Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)
> 
> are available in the Git repository at:
> 
>    https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/board-remove-for-7.5
> 
> for you to fetch changes up to 273a6e23f66433952300d1810b5274786e7e4a25:
> 
>    ARM: at91: remove samv7 support (2026-11-10 22:18:44 +0100)
> 
> ----------------------------------------------------------------
> soc: deprecated platform removal for 7.5
> 
> In the 7.3 kernel, I marked a number of platforms and features as
> deprecated, with the plan to keep these around for the LTS kernel.
> I originally submitted this for 7.4, but then retracted this because
> it was unclear whether that would be the LTS kernel.
> 
> Cleaning out the deprecated platform code has turned into a larger effort
> than I expected, currently standing at 300 patches, with a lot of them
> still in need of being split up into smaller ones, see [2] for a current
> snapshot.
> 
> The first series here removes just the bits in arch/arm/mach-*/, plus
> the portions that directly depend on the removed Kconfig symbols where
> these are trivial to remove.
> 
> The parts that are not included are those that remove architectural
> features and device drivers that become unused after this series.
> The RiscPC platform that was marked as deprecated is left in place
> for the moment, as there was still some discussion about reviving
> compiler support for it.
> 
> The LSI/Intel Axxia platform still has users trying to get it back
> into work order and will not be removed as originally planned.
> 
> Link: [1] https://lore.kernel.org/all/20260701212353.2196041-1-arnd@kernel.org/
> Link: [2] https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git/log/?h=board-remove-7.4

This doesn't exist. Are you planning to push the final patch set there, 
or did you mean to point to 
https://git.kernel.org/pub/scm/linux/kernel/git/arnd/playground.git/log/?h=board-remove-7.4 
?

Ethan
