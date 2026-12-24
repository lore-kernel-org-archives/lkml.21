Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098003;
	b=KhoC84ZkZXYIqTSAXbl7BoneRy7DTJlC9BwyOaOiQjPOOf5ZmlJ8fFgnYJB+KCfI5u/v
	 odrzqted3/TNSd5w+njmtE13ZRt6zk3jdQCJyX5XaMywnNnGa8hVrhSsUwBhk0o4Opyf1
	 oKWqJcbe2UMtcW9CvueTBgIjX+ccKINFEec34ZKzSajMQXA1FO8cc/AMCxkFTVqeO7R4k
	 GM/JGuTvcGwgcs483sOan59UbN+Hw5765lDDXy/ghpe4YBkeFE/S7WfxTRq+Sp0KJAhvJ
	 vNwnkXZdQ3PllHXPax2e1NeEfZJ3Cf43Wdlp74ikJD7V+MMqPV3JibWpBdzBvNeJhcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dquvR6AfU9Hl8JV2999nL2vV7fILrd851Cm4MBUPy2Q=;
	b=Jwgw/mYnffBiQgefXrGpsdpaogUibK2QRgo8wFhY/N+0oJ5cExg3UPoOEYRJ32UIFVKY
	 nXKNFGP5pBZKCGY7pl4Vv3bgA7vjw1aWEhHc2VTPU3DpQPOBZAcWTFK44rVU5xv3WgUsS
	 b7b1hpLp20cZzf09vTh2mSHVq1KpHel0NvU5iEAbxsNKzZl0wJENK+XKCViPBXjwN4ahT
	 KE5gwY1ntD5bh92+en5q06Bj1LaN7rwiO1zU4jSv8pdDqV3vD05w43kcctg6ufEiK0+ZS
	 /qkLwKKCEvMLavkfFdJ9OWTB+duitSskEggK9xZEMH7+HZbIYw0CGj+aqFUUhnvR90A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uh74aVqm;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F5F606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F5F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uh74aVqm
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so17896625e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798098002; x=1798702802; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dquvR6AfU9Hl8JV2999nL2vV7fILrd851Cm4MBUPy2Q=;
        b=Uh74aVqm5a4hwHw/gSIlIaLvGV15CFJWnklpB4mTUot7i0pb6Du2staOLQe6Cn6+59
         kqrRxxkCU6nOli/zL38dUBATXTuZBjxCMGSVGT7QmK+5evTKHtpKaI3fT2Bf1wM2bFv+
         gFu9KmeXw5P+lIXL+g551tNbT4871vOJHwxFAxEJiI22axJMBcCAdYPZJVA9xuWyDYi6
         LzbL6wn+N/UDfBW0YFkxW64pnVo9E2cnfDEUIJ+8LybUOxdgCcHFg7Nt1dj4jh9Ul0JR
         KaL4o/xKJDPTlOa4jWYtihttrMtxPen4IELIJwY3rFr27p7XbRxJMdFB6Rcr7Nh/NNqA
         v5PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798098002; x=1798702802;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dquvR6AfU9Hl8JV2999nL2vV7fILrd851Cm4MBUPy2Q=;
        b=SsEFnDIqxuSrwlv29mESaG63m6TadBuyIUGBoEPUQYOCye4ORMA3wcovZXs9gSlKZJ
         3SBYwWbRj4GbBDWon43ec5cl1zh4aaAlpk20Cun3iNOCFLjnVNO39FHBjp70GzZgNDiA
         223X9V2BCU9xtHyux2tThaX+QJCR4a35s9BR9rKzVKC21y/1Uay57RwuQ7Ot/JupP/kj
         cX4bb46RUBZCSBRA4lLAOfQg+rKRK39PofXnC7YdxpCEgFgTSYfYdjyOaK078AgddVqJ
         /0OduHcEXTtIeBaRxwgKZUyANnZZxs8MHZV6d2VgC2tL5gpu8Ad0cjIkbmPSdrx8lCTs
         hFsA==
X-Forwarded-Encrypted: i=1; AL+hErGWGZ32KJMpc1j+5pmZrMqeWKnU71ikOxEmZ37ni2Y/4KW1zdHTmsfPQ/iDUi5x5KLZZk9RW7VJ3hYpFVE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYXeMfuXBc0V4rVf2mzzHLmkFcIa1bKepcsUSsHYzenaE8Zl3+
	ZCItKh1ozhWFYhIVsbrrdBUrGy18VlhO3kObnzekewZ40pmgLuoIheiDTQEFypyx
X-Gm-Gg: AZFdTZe48bRyok3Z2TXfIRi+RIVUD+le+lKimu2XSl47NtAJit/xTutfQ0vSkS6Tn3/
	PLrQXBdrOAZ8irpfcMipPJrRj3sU2EVzSKYNecmbS2vmbuhsGjZ8dxnpfepT40Xe5CFpG1pBt5Q
	D37AwbDRQl7LAiMFl5A6qwLHURuIUklzzftPbhEOzz6f+ppd+LzGH70u1aMFDa2yps0K0RPXsiI
	2dcZzURGvEHnrTRXqJgM7toqLYoXKmnsQNitTPC53f9uMsYT8F24hGx/KfB0ZpnXrzEvxP7w5rv
	3DTit1n5Tvg2YFa6N0mSazGJgiwB+/KgQpEefWTM6ENrdaUEFRBac/3jvoQ8CW5uAKl8r1AdGlF
	iHLiJoVQDxyrYmZfZFYvu+be5j4hj7lsSyIdQub8vBFDB9pmT1RlyFxVZwsW1zdr7kK8dD6+YL1
	cIPABPFwhWPFcQPt33bjhA8Y0N7NVOCU4fCwiJh6+1Zt4uXepq0L3EjPzVhG11ov+j5r0fAQOho
	GAA9iwKKbLTBkgZGkB6XEV/HX5LRemGSomPk1C/4si/fd0QB5Ab5tlvU6Pubv5LhRi+0sdigkXD
	/h/6vXxVu26x7683uek9nvMg3p2E/4pzLYog/muIGXmujOUCoKH9O6zV4QBa7OGaypSuiZJzXAw
	v/9+cFS6OFEi2+GEwBkK9
X-Received: by 2002:a05:600c:34d3:b0:4bd:96c1:5643 with SMTP id 5b1f17b1804b1-4bdcf8b9583mr136671345e9.29.1798098001585;
        Wed, 23 Dec 2026 23:40:01 -0800 (PST)
Received: from laptop.internal (p4feedfe1.dip0.t-ipconnect.de. [79.238.223.225])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm304458765e9.4.2026.12.23.23.40.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:40:01 -0800 (PST)
From: Fabian Lippold <fabianlippold1184@gmail.com>
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Fabian Lippold <fabianlippold1184@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] i2c: designware: default SDA hold time hangs camera bus on HP Dragonfly Folio G3
Date: Thu, 24 Dec 2026 08:39:51 +0100
Message-ID: <20261224073952.31740-1-fabianlippold1184@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Hi,

on an HP Dragonfly Folio 13.5 inch G3 the I2C bus of the front camera
sensor locks up on register reads when the controller runs with the
SDA hold time Linux picks by default. A longer hold time fixes it
completely. I am reporting this to ask how you would like it handled; I
do not have a patch because I do not know where a fix belongs.

Hardware
--------

  HP Dragonfly Folio 13.5 inch G3 2-in-1, board 8A05, BIOS U93 01.17.00
  Controller: 00:10.1 Alder Lake-P Serial IO I2C #3 [8086:51d9],
              \_SB.PC00.I2C7, intel-lpss -> i2c_designware
  Device:     OmniVision OV08A10 camera sensor (ACPI OVTI08A1) at 0x36,
              400 kHz, the only device Linux enumerates on this bus
  Kernel:     7.3.10-arch1-1 (Arch Linux distribution kernel, not a
              vanilla build). The 51d9 entry in intel-lpss-pci.c is
              the same in 7.4-rc1 (bxt_i2c_info).
  Sensor:     the driver is not upstream yet, posted here:
              https://lore.kernel.org/linux-media/20261224071222.29042-1-fabianlippold1184@gmail.com/

What happens
------------

A plain 2-message register read (write 2 address bytes, repeated start,
read 3 bytes) sometimes never completes:

  i2c_designware i2c_designware.1: controller timed out
  i2c_designware i2c_designware.1: timeout in disabling adapter

After that one of the two bus lines stays low and every further transfer
times out. At that point the controller shows IC_STATUS 0x27 (master
active, FIFOs empty), IC_ENABLE 0, IC_ENABLE_STATUS 1. The line is not
released by resetting the controller (unbind/bind of intel-lpss) or by
asserting the sensor's reset GPIO and stopping its clock. A 10 second
suspend-to-idle releases it. I have only seen reads fail, never writes
(the sensor driver writes about 230 registers at every stream start).

How to reproduce
----------------

1. Load the sensor driver (it supplies clock and reset to the sensor)
   and keep the sensor powered:
     echo on > /sys/bus/i2c/devices/i2c-OVTI08A1:00/power/control
2. Read the chip ID in a loop through i2c-dev with I2C_RDWR, the
   equivalent of
     i2ctransfer -f -y 15 w2@0x36 0x30 0x0a r3
   With the default timing this hangs within the first ten reads. The
   driver itself only reads once, at probe, so in normal use it shows
   up as an occasional probe failure with -ETIMEDOUT.

Notes on the setup: the kernel is tainted (O, E) by the out-of-tree
sensor driver, which is needed to power the sensor, and by my register
test module. The hang was first seen before that test module existed.
As far as I know this is not a regression: there was no driver for this
sensor before, so the bus was unused.

Cause
-----

The controller is set up with

  IC_FS_SCL_HCNT 100, IC_FS_SCL_LCNT 200, IC_SDA_HOLD 0x10006

i.e. a TX hold time of 6 ticks of the 133 MHz clock, 45 ns, from
"i2c-sda-hold-time-ns" = 42 in bxt_i2c_properties.

The firmware has its own values for this controller in NVS (FMH7 = 110,
FML7 = 207, FMD7 = 30, read back at runtime), but the DSDT only has an
FMCN method for I2C0. There is no SSCN/FMCN/FPCN/HSCN for I2C7 in any
table and FMD7 is not referenced anywhere, so i2c_dw_acpi_configure()
finds nothing.

Measurements
------------

Only the timing registers were changed, at runtime, with the controller
held runtime-active. Each trial reads the sensor's 3-byte chip ID
register until a transfer fails, up to the given number of reads. All on
one boot of one machine.

  HCNT/LCNT  hold (ticks / ns)  result
  100/200     6 / 45            8 of 8 trials hang, after 1-9 reads
  110/207     6 / 45            5 of 5 trials hang, after 0-2 reads
  100/200     7 / 53            5 of 5 trials hang, after 1-11 reads
  100/200     8 / 60            5 of 5 trials hang, after 11-54 reads
  100/200     9 / 68            5 x 400 and 1 x 15000 reads, no failure
  100/200    10 / 75            5 x 400 and 1 x 15000 reads, no failure
  100/200    11 / 83            5 x 400 reads, no failure
  100/200    12 / 90            3000 reads, no failure
  100/200    30 / 226           3000 and 15000 reads, no failure
  110/207    30 / 226           3000 reads, no failure

So it depends on the hold time and not on the SCL counts, with a sharp
edge between 8 and 9 ticks.

Workaround
----------

An SSDT overlay that adds the missing method, written like the
firmware's own I2C0 one:

  Scope (\_SB.PC00.I2C7)
  {
      Method (FMCN, 0, NotSerialized)
      {
          Return (\PKG3 (\FMH7, \FML7, \FMD7))
      }
  }

With it the driver programs 110/207/30 by itself. Since then (one day
so far) I have seen no failure: 1300 reads, 10 stream and driver
reload cycles, normal camera use.

What I do not know
------------------

- What happens electrically. I have no scope on the bus; I can only
  read the pad state, which shows one line held low from outside the
  controller. My guess is that the sensor sees SDA change too close to
  the SCL edge, but that is a guess.
- Why a sensor reset does not release the line while s2idle does.
- Whether other Alder Lake-P machines with a camera on this controller
  are affected, or what timing Windows uses here.
- I have not run a mainline kernel on this machine.

Question
--------

Is this something you would want a quirk for (and where: DMI match in
intel-lpss, or in the designware ACPI code), or is the 42 ns default
for these controllers worth revisiting? I am happy to test patches and
can provide the full ACPI dump, the test module and the sweep script.

Disclosure: the analysis and the test tools were done with an AI
coding assistant (Claude Code, model Claude Fable 5.2) on my laptop
under my direction. I have gone through the results and can rerun any
of the tests.

Thanks,
Fabian
