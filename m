Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251564;
	b=nd0ZDc00dKuJVaK+/OeQJc5uH+R9mGSIzisGOalVuavjGQtM3I+YoXGymLF0Wlup/lN6
	 Tv2p+Bl4B/VRgaXCSP9F29gvS2XB9azD9SeLb27l4dMPq/gk8msIxAhTjA8GWJhB+zjVp
	 Nd+f8z7+1/xYvS290JzYSHYnvO1glFuxeB3hINvCUs9IMhenHcND1a2h2SPJxTMUj+qmi
	 O7jGa6PXiQ5TvAZT+PAf1jlrFBneDwRgm5af9sWA/81UCE0SItJwd3VYpOVL5X+/JQi1U
	 z1bzO5Gft9e5ft/Xo9JXztRPkwHofOKxyWVPJFBk9xe+z35ElnygTxw4A5y/4c72d1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V7I6w30zjsKSupxoqI90eQ4XPRjyZozndAWsrQ4lnek=;
	b=EwZxuuf5CfCvyEGcYr5Qqx0IQtE37gLZqUYgtOscFNeVXR1mbBXZcGu7TtuMhu5JQCsH
	 1cGQILUV/GS3CLO3C7x6v32tXEjjrnjsLKCql9s6XzV2ZqRbg5Dn3ykuf+JPbOJ1DD1qZ
	 PZtcnsQ1LcMrkgn+j4MS2L3dSe+9lQ17H8UnocwT+i5uQzoSKGUThFWsBGzb7U36ZxbxO
	 Qj8INrJ70f3JT23moqO6AirvVxUtUpa4+4okC9XZ9W8q+XrlviVKsG5nDTSzZsH9thXQB
	 A0zSIjLqPH4a/7wo4IDYwBy3PWhRyG1LZ5r9ZIsKU4JM3tiGisNk61pC6joPUniGMsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NdKYYOGB;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD9D606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AD9D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NdKYYOGB
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8551821eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251564; x=1797856364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V7I6w30zjsKSupxoqI90eQ4XPRjyZozndAWsrQ4lnek=;
        b=NdKYYOGB//B/GaAC+EMGqyK4EyS7xD7oweF3m09KjxBsGn3Bv89ME/Ml89mOsLEJtI
         UwL0k12nKJ05Bb4oftDomJoPA+1PMmHfR60OhfebcE8Fx6FFipB+z2DYKAAJ9qUBuleJ
         EINkkTzQdkd07FYaz2K5ReUuhLdsy7YNehGlHkDoncOk9MiMwGuy2Y2fRh8Z+H4AM11d
         sAK9ZHeiWpmWE/CNwtU7CyAwfTfUlajT0dQY5cVCPfTYMZaZXsP9Q7UMujKKK1r9YM9/
         n8exvhwWgaW0oStQinsLOWrKMj7lY12aY1NDpJc0ir9rtu+xZYncckJm4efJQPhfjaWD
         yMmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251564; x=1797856364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V7I6w30zjsKSupxoqI90eQ4XPRjyZozndAWsrQ4lnek=;
        b=GnN2GAnKT3+ZxCMZH897N5aquWaRLPH6lrnKq06dLP+xU7M42HnUOTzrAENSpBnjqZ
         bKRqqxKk9prcdQjzHe29iMZZQqmb5WOxZMqffhWlJFMFR8KmLvSMDIrKhZQFClHFy6vM
         L2A8bfSNIUfoeLm/cTwUj8i+pLma4X9lnHqvoTQU7mbOXgSbMOB3c3lteZUemhrSS5au
         TCobkRC4OPKZ8o6VPiOvmYzPmKzL0aiPpq4L3W0mZdNOXydIzexGF2sMs6TAiL0K5Bwm
         nErN0hMx2+vK7R6u5GpaWUSMHrqRh/xHhaKIgR8fSgqQStKFuArs1tz8Lq8IQZd6fW23
         MK/A==
X-Forwarded-Encrypted: i=1; AL+hErEP88gdrFeC3zHOizrgA5QTqYgAHVtQ9soXdypz6TmgaxnI3Gead9IdUelmdv0CRIm86BNComXiueoD+9g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrpUAiFqU9sq+DrW1TmPih+HmcFbm0tSmbWK8sv8l5opRftixg
	YgCKK2ACGzoE+ERj7rBvNM55C/fPPvSMX9LQdKoxGYr+trt1LdBirxTK
X-Gm-Gg: AZFdTZcf7/fFJavPMgvoAGcrE1hCv9NotHwcqiUWP4WWT1cOW9i4Z3lyNbRBt3gGFiS
	zP+rDi0Bdsy8jPvMKQGlNfavYS+yXYtKJOEMdg4g4WxPgOQ/GelizAgErc3FWce+PcpE2FdkMgR
	zzDbBjSIoisnTcBggp/0WbGPj7U1TLv0M5qE8wZIlBNIjGpfIkfILFFuybTGC07woNV09dqiuLa
	XuU9FsI5lb0ZGU9kyPXYSbxxFKDzwMT+uSAbg6ABKgxU2xPzYHvQ6zlIRi8CWuFaupZFOA0p+GS
	EVUp7H2c6lPgPptBI4/D4DCgRvargs4OHIed0Z+peipV4TgAWPKhhyyhZHrSlIN4FbMEJNi+JaR
	eB/J0ERUrXEQNNNgaOvFQntC2SbGk+23SMox9h2rrsTwxgSfFp/SQZx2qNjCl2pgb3IvW8HfVu4
	eTjGjgCTaYzBvHbi11VsurWJ9qJVkBoHCOmM/3dNXDWadVltOW5D0Qx4TpDjMhic7ZFpq4Xk7ab
	Q+L8wc79Ilo84dD4MGBXMG/FNrsFyYKdLg/fcl2K5sVCuDxwTf6o/+XnFqT3suu82bCgMM/zldd
	C15+X34+ugEnE56Def9ZzfMGItdbLGdqJmQzzkcgKjhHZatHTdRsfwjr4fJ0MQBeVk/bExEXf4s
	=
X-Received: by 2002:a05:7300:8cac:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-389fc95355emr7129485eec.26.1797251563295;
        Mon, 14 Dec 2026 04:32:43 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm31531636eec.19.2026.12.14.04.32.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:32:42 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Igor Paunovic <royalnet026@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Robert Foss <rfoss@kernel.org>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Diederik de Haas <diederik@cknow-tech.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Nicolas Dufresne <nicolas@ndufresne.ca>,
	Jonas Karlman <jonas@kwiboo.se>,
	Guangshuo Li <lgs201920130244@gmail.com>,
	=?utf-8?q?H=C3=BCseyin_BIYIK?= <boogiepop@gmx.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 00/11] accel/rocket: DVFS for the RK3588 NPU
Date: Mon, 14 Dec 2026 12:32:26 +0000
Message-ID: <20261214123230.1896182-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260922080114.44662-1-royalnet026@gmail.com>
References: <20260922080114.44662-1-royalnet026@gmail.com>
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

Hi Igor,

I ran the series on an RK3588 laptop (YourLand CodeBook, all three NPU
cores enabled, vdd_npu_s0 on an RK806) with mainline TF-A v2.16.0 as
BL31. Tested-by tags go in replies to 7, 8 and 9, the patches whose
behaviour the runs below cover; details here, with data for your Q2
and Q3.

Base: v7.4-rc6 (292ac9b693fa), where 1, 2, 3 and 5 are already in, in
some form. 4 and 9 needed hunks moved by hand, as rocket moved under
them since drm-misc-next 8ef59ee79407:

- 4: rocket_open() now calls rocket_vm_create() (was the IOMMU domain);
  the probe error path keeps devres_release_group(); rocket_job_open()
  already keeps its list in rocket_priv->scheds and frees it on close,
  so the n < 2 kfree() was dropped. Not exercised beyond rmmod and
  insmod, so no tag on it.
- 9: rocket_devfreq_record_idle() in rocket_job_handle_irq() went under
  job_lock, after the stop that now sits there, and in rocket_reset()
  before iommu_detach_group().

The rest applied as posted, rocket built as a module. On top, for this
board only, I deleted the 900 MHz and 1 GHz OPPs: a laptop's cooling,
and 750 mV is what the rail ran at before the series.

User space: Mesa 26.3.1 Teflon, LiteRT 2.4.1, MobileNetV1 quant 224
(Grace Hopper) and SSDLite MobileDet (COCO, QAT), one process; times
are the median per inference. The CRU selector (CLKSEL_CON74 bit 0)
read through /dev/mem in the middle of each run, as in your cover.

Pinned OPPs (userspace governor):

  OPP       CLKSEL_CON74  vdd_npu_s0  MobileNetV1  MobileDet
  200 MHz   GPLL          700 mV      13.46 ms     39.06 ms
  400 MHz   PVTPLL        700 mV       8.47 ms     24.99 ms
  600 MHz   PVTPLL        700 mV       7.20 ms     21.68 ms
  800 MHz   PVTPLL        750 mV       6.79 ms     20.37 ms

The same top class (military uniform, 230/255) and the same 12
detections above 0.5 at every OPP.

simple_ondemand:

- Three processes, 5 bursts of 3 x 800 inferences: 600-800 MHz on the
  PVTPLL within 3 s, all three cores active, about 7.5 ms per
  inference each (some 395 a second together); idle, back to 200 MHz
  on GPLL at 700 mV with all three cores runtime-suspended; then up
  again. Five full cycles, same output, no SError, no reset.
- One process, 10 bursts of 1000 MobileNet inferences: it stayed at
  200 MHz throughout, while your cover had one client at 232 a second
  under the governor. On Q2, maybe the reason: here one process's
  jobs alternate between two cores (12943 and 12900 interrupts on
  cores 0 and 1 over 600 inferences, none on core 2), so with the
  maximum over the cores each one shows about half of what the NPU
  does. That's inferred: this build has no dynamic debug, so I
  couldn't read the busy ratio devfreq saw.
- rmmod with the clock pinned at 800 MHz and the cores active: clean,
  CON74 back on GPLL, scmi_clk_npu 200 MHz, 700 mV. insmod again binds
  all three cores and runs at 200 MHz.

Nothing from the kernel in any of it, and the board's serial console
logged no reset. The cooling device registers (devfreq-fdab0000.npu);
the NPU zone read 31.5 C after the pinned runs (trips not checked).

Two observations from before the series, with Rockchip's NPU driver
(an out-of-tree port) on the same board and firmware:

- On Q3: with no driver bound, scmi_clk_npu reads 750 MHz at boot on
  this firmware, not GPLL's 198 MHz, so here the firmware leaves the
  NPU on the PVTPLL. That driver, asked for 800 MHz from the DT (read
  back 750 MHz), reset the board at insmod, with nothing in the
  journal (no console captured that day). Rocket powers the islands
  after assigned-clock-rates has set 200 MHz, so on this firmware the
  property looks needed. I haven't booted Rocket without it.
- Powering the islands down on the PVTPLL also reset the SoC. The
  driver set 400 MHz with the NPU powered and the NPU ran; after the
  probe, when the driver powered it off, the console showed nothing
  more from Linux, only the next boot's DDR training. Once that driver
  put the clock back to 200 MHz before each power-off, 400 to 800 MHz
  ran with no reset. 8's message and comments give the power-up
  failure as the reason; here the power-down needs it as much, and it
  is 9 holding every core while raised that keeps the other cores'
  islands from going down on the PVTPLL before the last one restores
  the rate. Maybe worth naming in 8 or 9. Not tested: whether one
  island alone going down triggers it (that driver powered off all
  three).

Not tested: 900 MHz and 1 GHz, thermal throttling, system suspend, the
shutdown hook and kexec, unbinding single cores, RK3576.

Thanks,
Weihong
