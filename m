Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696379;
	b=cM83J/Thqf9suubL+5LoX/tm3B+eJfB8TLjJnSrPa+asbCe4fiV9XjRpM2AHJ6XnzGsO
	 ooVlhcSY9ulopTLiYAP1ATKZw/4mxwnGtNf4kyakggTlRfx80tR7rrG3c5EBF+DVU/8FX
	 +Q/74r4ndlCPiGhJzJ+a6MyeyKmgsfdATMuN/QHOPbbCKwUgp2IbIytOgLrGcF/Gdnu6o
	 vadHbOqhqAn/fWCHaCgiZ/5k7AY3u0ffcRu02MdO0eOzwy1bzvgS0VST4RJw2sq0Jh4+S
	 fe+j6+8gtGIyDSLyjfK/i5Q+xaa0tpjaKqurZuY6tB9XA4nN7ncEYMfAIMELFj24KmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AsVq+Eh77gXZs9EGrB4a/gJVK0cW8ZT8plxqQtbJFxY=;
	b=Wx8oJh6GI1SQO/u1uj+LFwN8RPyYe+yWXoGE4w3ds5Lzj//rfQzJ4eTGBub1RzxZlua9
	 x+5MP8Um39Byufa4IDgCzkviBPu7qgimZ9lx0zIQ1GzdxpBPOeoZTdnhEzmjjscL5UQU3
	 LvZPKkK6kGWr5Laeo5ToCorBiHXos5opqvpeya8xfM42FFBPBjXmHWnwCAt+mMtUuoVNw
	 HMI+JDd949Y1aaFmvsw0VAFUdy0c/8PGAd6JA/qX/UYdGBeUCjTTuoO9JnTB9YIb4ewyI
	 aoapbGNPDaPIqpIEAm8k92Bz0sYHxD46mGF72aAel2LPTYw3EKZBGn6/Y+6aY/fb0gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jS4k+PH8;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6F5606A338
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E6F5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jS4k+PH8
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso325324eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797696378; x=1798301178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AsVq+Eh77gXZs9EGrB4a/gJVK0cW8ZT8plxqQtbJFxY=;
        b=jS4k+PH8/fVq9YrNVXRb9mhZbGs/0AfN0yUiprpfzctIQje6saJ3psWRkmdofZ/o2c
         4Y4ZZvHriL0jGcmTzyNP5IHbX1B7f8jUrl4OAKHf7+iaKsJNza2WXyCK6fu/se8G56o+
         Q65lpiAUK8+FfIUlKkFh7b8fYh9FdWKlxzjINNgQiGgtwgzMTfGYYGfs+5N2ES+WosJI
         Hx/h425WmaRDrbUcblX+XGb4Anv5Q3GlxUbxdGsaE8DigxhDYwtcjEIUXAmD72X9Bolr
         34ICo+Nt9g5h/fdxotlo+cEtXpdMP4BC55v5JSu+IO9aRTD8fs/tkqFYlkX79PEuH82L
         ha9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696378; x=1798301178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AsVq+Eh77gXZs9EGrB4a/gJVK0cW8ZT8plxqQtbJFxY=;
        b=XRbc++AmQtS8rQxIKuvpzmCdqQ1e/hnyyPCFH+u7KM7FutucnlRrRWP5iAvwTwRG+m
         dbgzQsfnKHHcwcsybF44K04J3ltWwpWJYvZLxsixBSoLpFfHEyAJR5CPHUnUE0gn9vWB
         APY7l1q+c2aVPUCPgDRgd/wE2J2vDGCn4SaCsNHjZOiGwtJFzp9goyRsntukmYRnpUC7
         xmEkuhdQeZGalW4+qImX88UHRmVVBta1tZC/1lrb0vc6WfZiUXJi29x0sYJwKCM55uH+
         x14cmCVzwdPymvMH5NCS21TdVUKYFCsuHYHN80l2tnOuYeXWXUa44UedLVPFiTcoaLZo
         /bAA==
X-Forwarded-Encrypted: i=1; AL+hErFEzn8Ftwed9NckVold5gQdfxwcAH/iXTj8+WFdNDbm5HQWXrFBKz3X4YVN74+RlYm+e8wQuhrmhFdan5I=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2vEzE7HkL9zS9ILxnBKWwtRQ2MR4OMPMe4wcARp1oiaQGhK2n
	oDS017JVgv2Q4D4YSQ9Hd9EGEnixuTbOT8oSjV36oP8AhiYFaEd35Is1
X-Gm-Gg: AZFdTZdsTQnoP0KA2Pcwy4/VvBIRo5MdRriX8X/1guEupagJ/NgDcy8eB9u79a6RAoV
	HnFPHw3R1v44IAXZogD6D3OT6vkErgAlg1uFtksNTQMB7lQtolzOstHYZitSLRwUjrw3W3SpikV
	uFdRf693sKkg4aC8YWScUu/L3AZPhjG6eMFRBXGLSuVysd4hb6529YDVJhXBssVAJSRe0+cvfiS
	4J4aotwaJ/B40t//x7XbWRy3BHy84B64H8hXkRQsjENNKS2AK6XCBiNXmB3bmoruaWK/9eT/dsx
	lzpIjZynBEsQDSbBzw8PQfPHwjsC+zLxEtUW3sAlGa2tio4ToQV7werapOWNqbunQCHoYnvEzJI
	4KRNd+OjQ5yMUeQiA65qRhwfEtDVHpCyzMQMO8Q5wcIStWejxUQXVpPfm/7qTBHhmeXSeb4QnxR
	LVnqTo9mjhwXVntQH27eoSN0fMRTckg6974hKfsM3PKVutCXta5goCLiR7sZ7hFdtyxHKlQdYJ1
	60/ECHYTaMguWS+N8L3OW2QxNS3okplVHZF8IueMgh+WpAoJ3W0CHhxnqWuGG90a5Fyr/KR8Oyo
	OSbSQIdEtFzN+VOwIr4qsuN4stG7ZoIWRcoIkQpqVEzbR1zMo+1/Q1rnS3pSifbNebr1R7Q3JTt
	iMc7M2JKH0ZDPkTxmql6h
X-Received: by 2002:a05:7301:2f8a:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38a9a024e3amr2992400eec.2.1797696378156;
        Sat, 19 Dec 2026 08:06:18 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm7640315eec.26.2026.12.19.08.06.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:06:17 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jakob Unterwurzacher <jakob.unterwurzacher@cherry.de>
Cc: Quentin Schulz <quentin.schulz@cherry.de>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Joseph Chen <chenjh@rock-chips.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-input@vger.kernel.org,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 0/4] Suspend-to-RAM fixes for RK3588 + SPI-connected RK806 PMIC, enable PMIC sleep on RK3588 Tiger
Date: Sat, 19 Dec 2026 16:05:48 +0000
Message-ID: <20261219160550.2496966-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de>
References: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de>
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

Hi Jakob,

On Thu, 29 Oct 2026, Jakob Unterwurzacher wrote:
> Patches 1-3 apply to all boards with an RK806 PMIC
> connected via SPI, which includes most RK3588 boards.

Results from another such board: the YourLand CodeBook, an RK3588
laptop with two RK806s on SPI (its device tree is in review on
linux-rockchip). v7.4-rc6 plus the board's DT and driver patches, with
patches 1-3, Sebastian's dw-rockchip system PM v9 and inno-usb2 v5;
mainline U-Boot v2027.01-rc4 plus board patches; upstream TF-A
v2.16.0, no Rockchip BL31. For the NVMe, the PCIe SMMU is disabled in
the DT and the kernel runs with pcie_aspm=off.

With `rtcwake -m mem -s 180`, 5 of 5 cycles slept about 2.5 min each
and were woken by the RTC (HYM8563), the NVMe came back every time; the
power key wakes it as well, and its press is reported after resume
without "Failed to ack" or "Failed to read IRQ status". CPUs 4-7 were
offline for these runs, see below. Tested-by sent on 2/4 and 3/4.
Resumes also log "xHC error in resume, USBSTS 0x401, Reinit" for one
idle xHCI controller, which I don't think is related.

No tag on patch 1: the power key does wake the board, but
/sys/power/pm_wakeup_irq stays empty after it. Mainline BL31 enables
every GPIO0 interrupt as a wake source (WAKEUP_GPIO0_INT_EN), and the
RK806 interrupt is on GPIO0, so the key wakes the SoC whether or not
Linux armed it; these runs don't show anything about patch 1. Happy to
test its v2.

> 1) Upstream TF-A does not complete suspend-to-RAM on this board yet, so the
> tests used Rockchip's BL31 (rkbin v1.47), configured through a small
> out-of-tree driver. The plan is to get suspend working in TF-A instead.

Upstream TF-A v2.16.0 does complete it here, with one catch. Since
d2d6928641 ("feat(rk3588): report actual measured PVTPLL clocks", in
v2.15.0 and later) the SCMI CPU clocks return the measured PVTPLL rate,
which is never on the OPP table. At resume, the first A76 CPU (CPU4
here) starts its cpufreq policy again before the SPI controller has
resumed; the cpufreq core's initial-frequency check (cpufreq-dt sets
CPUFREQ_NEED_INITIAL_FREQ_CHECK) moves it to a table rate, which needs
the RK806, and fails:

  CPU4: Booted secondary processor 0x0000000400 [0x414fd0b0]
  rk8xx-spi spi2.1: Attempted to sync while suspend
  cpu cpu4: _set_opp_voltage: failed to set voltage (725000 725000 1000000 mV): -108
  cpu cpu4: Failed to set regulator voltages: -108
  cpufreq: __target_index: Failed to change cpu frequency: -108
  kernel BUG at drivers/cpufreq/cpufreq.c:1536!

Taking CPUs 4-7 offline before the suspend avoids it. With the four
CPU/DSU get_rate hunks of d2d6928641 reverted, 6 of 6 cycles resumed
with all CPUs online. Reported to TF-A:
https://github.com/TrustedFirmware-A/trusted-firmware-a/issues/203

The warning is the SPI core's check for a suspended controller, and the
CPUs come back before the noirq resume phase, so I'd expect your
spi-rockchip runtime PM change not to cover this case (not tried).

> 3) The GPU and NPU domain supplies were kept always-on. genpd powers
> these domains on in the noirq resume phase, when their regulators (on
> I2C/SPI) cannot be reached yet. I'm not sure what to do here, yet.

Same here: four "spi_master spi2: Failed to power device: -13" at every
resume, with this stack:

  genpd_resume_noirq -> rockchip_pd_power_on -> regulator_enable
  -> regulator_balance_voltage -> rk8xx_is_enabled_wmsk_regmap
  -> regmap_read -> rk806_spi_bus_read -> __spi_sync

The reads come from regulator_balance_voltage(), which the regulator
core runs on every enable of a coupled regulator. Here that is
vdd_gpu_s0, coupled with vdd_gpu_mem_s0, both already
regulator-always-on, so always-on alone doesn't avoid them; vdd_npu_s0
(always-on, not coupled) shouldn't reach the bus at all, from my
reading of the code. Nothing breaks here; the GPU renders after resume.

Thanks,
Weihong
