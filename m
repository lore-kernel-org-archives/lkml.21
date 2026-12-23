Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798050895;
	b=ZTItSJSXrOHQliTmhP9tjyTHmm8Dsr+xaIcyzL5+cVXujBYpVYF0rVfOFl9oGwCKQ63v
	 CMYkJRRVqZTpmjZjDWqAxJapFpG45ApdXqqr8Vqt+CzK0Z4DclYi/wM40DDTKUy/5sY3j
	 ieIy8t+uANjld4UidOX++WEpfX1aKfUr14wz3oGeBn30AfBTszoYVKpM8+uQ34KKIyuB0
	 qxVToTJ38GH5O0koopHpQg70BbCJqm8RLLQk/YQFwkPnmQqVfMlb7qp5TGmIBxPN01SCq
	 RVjbAjljUhtXPTg97SGWbPtUWmp+r3Y6J2dNvNQI3fmpZC2elogSJRffQMIJaD1ecLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798050895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition;
	bh=apmXsCyURkmvMaGJS+bupWrDR/9V0c84vkTrPc9ZAWw=;
	b=WKFQtvr1PZBAcBJW8kKxFYlbzV/LZ4wrwOy8/iyH2OsUlJYn7Cp0h7o7lCybr8sxaq3/
	 8/4s2LeV5JTMne29naPqEj5/up4Jraq+q6+qJ5GpbRR4BqWUhL7TBVSnRo9fg5yZhks1y
	 3AjjLymXhWOHkuT/ehUKTxg6CqnH3hQYc5Mb0I+vHpPi7NNLvvbmp+E4hmnU2+sTmGs9V
	 k8rPc1X+54D/HvP8oyvrt2XGsUXiKZ1SkBPR0A5cr7pTavgnHPejI/u8mC+v555J7V0BE
	 lM2Eko+HCH9SCzfgSY1mljfRHoLcih6VMVwj76EhP9SLeyxdnxbnsK7VU9T0t0JIQaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EuSmUja2;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1954606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1954606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EuSmUja2
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d60183f9so2056387c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:34:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798050894; x=1798655694; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=apmXsCyURkmvMaGJS+bupWrDR/9V0c84vkTrPc9ZAWw=;
        b=EuSmUja2yY7G7cBiMXlOTn5I4Tvt66cinfSZCf0wjPNPlFPFV3LDe+6mcBOKiBgknS
         vrh2gfvUuKdGp9K0UlpgVAY0pnu28GZSD9Pui7ajDv2CrCla4kP8S/dxMLp5DmzQadfz
         +qrjTLT6Gl+q9n+7PlCIvFh/gePlDYfPIoqa3dt65EFdnG//jHKlC9+LeBAPjhj/HuAn
         CUa5Fk9kuTLkJXA1n71lwxcfXGlG+tcH9ugN+xpuZ8bbIRbhcrav+pATSSdMuY2pauuu
         p/uZB8Q/feTx0xlMA3FTnwtsZlRD72WX3BWqZHajJ4RuLK+ZlMN7yhPJrql+0Gfx+ULu
         HzsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798050894; x=1798655694;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=apmXsCyURkmvMaGJS+bupWrDR/9V0c84vkTrPc9ZAWw=;
        b=hX7Yxvy95Y7FeL/A7CfOthBA4eTCavMbHAuZaxo/oXm1CSLKXbkIK6ONO3VcO+bOic
         /HEXNHZ5Rx5VXQIyK3Q0gqN+gDh7LrtzmQaEMNrQbsvdAHzEj8SIxTJ7rGn12lPXMcp2
         AzzLM8kFJkpWcA/nWHbX5m5bEbafzV0BNXt/1GpjVU7Dy3MUEK6bcMAYCzRwQ2cXVKZr
         xXgv6RhDDJeTifElV0q1A062CzXhlOuYPN7SzIN49ExYzRYMhrNSni5g4BlV+t6Xo2f5
         o9vjVF/0OqAYkoQVEOknXieZbRwEJ1/2LD2aHq2SzbzQPo95gUEdvKu3CIgI7P4IF2Ny
         wvdg==
X-Gm-Message-State: AB4q+uFRVnVB6JgzxSZF/1EFTfIhsThx+O+HT0R3m7eJtxlCDF7FpNo0
	sfnSlVxDY7v+oFmfcyl9mvlKHYnnCHstjPqSMd3ZT6lxd+Dk89YDvLTn
X-Gm-Gg: AZFdTZe/B6JYlMfEyEn3NaIDUxxbljFmdk/TcGljuvhGgKCVLAZZgRrFaCstCqGZVaE
	kc+iMG6qF99GfPfkF0SkjBHXzHMyxs4uKa55D6zqTdeTCisLswmB7gH94NsROt8BACyepUoFeKz
	d37z2zYVAPvxWBaTdLyk/wjMp0h6VqTcGEYthxUgxx3Fh+B0ntOEus8Cz1xhfPhvDlVtwGKr+tx
	F56C3RsaU66LthemQYNo8WsNqt5BdWW1yMe1SMlq0vFuG7S5GnSCZuZObDRjn2uPZGXldUyy25q
	u48XjB5zsHF0zCiwwVXesuIdhbkYJJMrJO8xMXYAukEIFIAuO3eOOF0+qy4odxtyabXYTJYyQ1Y
	xnGONvl1uxPRbqXxeWHSE5ZwKm9COp6qUhmoGTwShXHpUogOMdaR0EbuFss15upoYXbxuhbIGR8
	XmvnFbMqbXDKAgRA+Hck1coezzbtgfAI6u13YiL6gtDgr3JPbeEjLmQwviFlQhuuHW+FSSUARk3
	Yw83F2ibdz9R7KZtHA+mwSPUkEFk1cmDWXB2DzPi3Jc5FtcUKzLLpm/dddJpllLC+sM67si6Wy9
	gXVox1BoquMP/xSkB9HDLTBGZkEqR+X4SeS6nSSIR2ggDItc51DzNuEuxzK3eXoLq2k2LvkBFso
	CWCaEM2L5XNYUQyR+Or/4Pya5fgWRhB8vcebl
X-Received: by 2002:a05:7022:b1a2:20b0:1b7:5df6:a606 with SMTP id a92af1059eb24-1c9b80913b4mr5642614c88.13.1798050893837;
        Wed, 23 Dec 2026 10:34:53 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:4f41:b0b6:750d:5ed9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm47872427c88.8.2026.12.23.10.34.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 10:34:53 -0800 (PST)
Date: Wed, 23 Dec 2026 10:34:52 -0800
Message-ID: <f0255bf2ffa7ad6b212576b8437d6aef@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	"Pierre-Loup A. Griffais" <pgriffais@valvesoftware.com>,
	Adam Buchbinder <adam.buchbinder@gmail.com>,
	Christoph Fritz <chf.fritz@googlemail.com>,
	Dan Murphy <dmurphy@ti.com>,
	Dominic Cerquetti <binary1230@yahoo.com>,
	Elliot Tester <elliotctester@gmail.com>,
	Franz Lehner <franz@caos.at>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Griffin Kroah-Hartman <griffin.kroah@fairphone.com>,
	Hans de Goede <hansg@kernel.org>,
	Ivan Hawkes <blackhawk@ivanhawkes.com>,
	Jan Kratochvil <honza@jikos.cz>,
	Jeff LaBundy <jeff@labundy.com>,
	linux-input@vger.kernel.org,
	Marko Friedemann <mfr@bmx-chemnitz.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Oliver Schwartz <Oliver.Schwartz@gmx.de>,
	Pavel Rojtberg <rojtberg@gmail.com>,
	Steven Toth <steve@toth.demon.co.uk>
Subject: Re: [PATCH v4 0/5] Input: Fix work teardown, suspend, and SPI bounds bugs (batch 2)
In-Reply-To: <20261223152259.2165114-1-lee@kernel.org>
References: <20261223152259.2165114-1-lee@kernel.org>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Lee,

On Wed, Dec 23, 2026 at 03:22:27PM +0000, Lee Jones wrote:
> These issues were reported by Sashiko.
>
> This series fixes five remaining bugs across xpad, aw86927, drv2665,
> drv2667, and goodix_berlin_spi covering workqueue teardown, suspend and
> resume regulator/work synchronisation, and SPI transfer size bounds.
...
> Lee Jones (5):
>   Input: xpad - flush presence work on xpad360w_start_input() failure
>   Input: aw86927 - cancel play work and stop playback on unbind
>   Input: drv2665 - disable haptics work across suspend and resume
>   Input: drv2667 - disable haptics work across suspend and resume
>   Input: goodix_berlin_spi - validate SPI max transfer size

I applied the xpad and goodix_berlin_spi patches.

I am holding off on aw86927, drv2665, and drv2667 because all three are
working around the same gaps in ff-core and ff-memless: inhibiting or
suspending an input device does not stop ff-memless timers, and
erase_effect() still invokes playback after the device is no longer
ready.

I am working on untangling FF lifecycle in the core to stop playback on
inhibit and suspend and move sleepable playback into ff-memless. Once
that is in place these haptic drivers will drop their private workqueues
and suspend/unbind workarounds altogether, and the same fix will cover
the rest of the haptic drivers too.

Thanks.

-- 
Dmitry
