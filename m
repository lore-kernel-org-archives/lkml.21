Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215134;
	b=Qr8TtVYPEqegC7n4iZNVAY4A+8G8ngo5h5XH4OlO5/AJHh9fRM6euAT/I8eYiXnXhKmZ
	 HitlRyRXIfFuyYYy7eKJ0QE0sa5lOlFopceA9iuV8X8tROazHicc6uT2qZjylNp4ahK27
	 wBMGOg9hd/W69icWS1gNJ/H113v08jBG4Zgp38oj2E91bNk7S9EL2s5MNOwrvB47kmpGJ
	 R6aX9jnNk8o4hG4B/JUqtsQr7xR82l/EWUUypvC1GeWuCIHzN8oTG38cBFWhffrPZbCc8
	 cnGY7nqobs5onxOBrn95J8MTqEyLL/+Pb5pSxM53yJ2EV7+fao4jeYsghi3fKzX5Qhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2mSwP6ExQfZIGNM+Syig0y88oaqkX9mEeOZEc300Mow=;
	b=XGY4TXPX7WA/szA0TI5CP0pfPfC3vqzCTsaqdSc2/M2wOyQRuILhoJ74YD//Jw+aSIGm
	 a8CP+0tAu7xCDCtzqwjUaDjCL9yxgu3oJYj9JumqKDb0dg2lqKbDBDnnRkB7XrtdxWH2O
	 gXrT5SNofI6qWs7cY8jHx7wg6HoIJ/k7YNGSTb5fOoopopWyEbAYhI/JypEDNnxxsdjf2
	 MvPssaYLNaI/YOqsWUrOljSVNRJjLbOLYLhfH+x00pqzzj/us248WEn6WzTPl8GGvVIaj
	 xCinTnrQdG82JYp4WcryP4iUO4nfiCx0P+uD0AzGeQSSufJJdHkp1GguuyqmRNYdwUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JmTT+9s3;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A74606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2A74606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JmTT+9s3
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b62e916f9dso2072567c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:25:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797215133; x=1797819933; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2mSwP6ExQfZIGNM+Syig0y88oaqkX9mEeOZEc300Mow=;
        b=JmTT+9s3bgg20Z9+2hpXjBUTK8YRvI53cA136oir5zACcAL+QfcRv3wLfVK72UTPVb
         apOMqZqxDNq6QSC+kBbLVkZZDCl9U4XARHyg4zJYv1mI/dvKRwrtrSSQkSPmxYEyy9iE
         uj2l/AYvPlMjkqhAZX6lggvJnJrMNGHgWzJP4hD+VtVLWd13dSV/jrrY8rqeuFKZbpjA
         W+46PYuUbAhCSN7cMxrrKTE0GytABJQKIO1xp6PiZdn94QxFNckzEVxrBmaNgT1MNm7K
         ZWG73RoE6dauRrzKzYNOyy+4hX5p2ec47fI/Kb3/k0GYTlFVVdiayw2F6SrI4Vq+hAEz
         sf3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797215133; x=1797819933;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2mSwP6ExQfZIGNM+Syig0y88oaqkX9mEeOZEc300Mow=;
        b=HRfsl4MHdRJe716diqE9znDrfsKW96AwovasRFOVDX+tuzgFAMs64UhIAH2GZ1imAA
         DRjb4VmRj8HUzSLZY88Cli8moaEkUJB86GoTtL2MyB8vdMEcHPub06NaLeiIEtOKVZR4
         husjLQ0RTSlh7ixX7bfxzy+1F6WnSZvNJ9WmWEOwQNGfY6wIF9MaA/h0/mwa9ApQbr+r
         soT4REQCulKdvQaA6E5Lf8NnBhzFDX0fPcOb6CJcHFuFvAih7FZFU/UfM3q4N5FwFOUB
         QEp0qZQ/ay8G3mAuON/IMevKwij6n4SyvJ1oxcGnYX/sJBfxfRYgFwZgN51WRUReCg0R
         J6lw==
X-Forwarded-Encrypted: i=1; AL+hErG7WQ5VLu6M1IjQYe6QjxT+WMN8KxqeG+dqbhO+ppMMUJq/f1dxpkT4y7vUixGhNZSLbhV9Hwdgrtm37yQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqZYmOWHw8SDVavr6DHsc549KqjImyETz6scpJqi7ecsgpYOLI
	JCMIQhjCmgeDviropupoh09v7vMYoIgRXrQyG6hU5DsWj/ENgZHy7mNu
X-Gm-Gg: AZFdTZejzZZBts0FrQJQyKp+d1nd6vJ2pM7dVOGb9ay2Rk4stzpysWoK+10kQtKdF7R
	1iLRHSarhJ0JD8nbwbCkSStTkGAjfCvrgsRosBQG4Mb7fX33Kq2i5lf36jQjPnAlonC4zHMxYML
	MaJViUIibnH+0/wHIemATj8S+5FnQA0MF1D/xZzchOhIAkGwsgdAOB0Uhpwcw8qAly0QMNvI8ae
	ZA76OR541dpVHiwuwqO+io6Re3+V5SC/6oXKljui6XWACu9nIzwJA2fRgPCVapqn1ocBubqpelg
	QSxJM8sPtX5bgLgjH7UU9f8RYNLMufwD298wRQG5hzPW0hExOusOycUdnCrAFCrtxEMpnzgtaGp
	ydM4URDo5K4JtpErFfHC99kc42RDy6AUQN3wUFwiCa7wMxNeSak4tufg3mzd6srlT2fBn+7b9rA
	VicEDdPAomfmhO4iEQqanL6O1BinpyKC5hLMlFYAoIzdjIgOuUxfOlx6id9d1bG42MfrZbZvUKx
	KV4MJs1I0xyO0tNslT3OQC0VA0BG5mF0fJ2KuMCKOh1Il6zN5hwUJZA2FOx6yi57EpI06JN7fB7
	KXVv0mSLZ1AXQ3D+FVqPJncm/8u527RrmoEI2ufSOFADCwq7fLhbN8SHv9laGEkInalzQJgwS7e
	hb3ew7xPd9nsWcEZrMCaGSGW/yPhQMN2+x0bMOkb1R8WW9zxC/t3DIhyfat29
X-Received: by 2002:a05:7300:b214:b0:385:cf42:9b9b with SMTP id 5a478bee46e88-389fc912834mr5926861eec.8.1797215132689;
        Sun, 13 Dec 2026 18:25:32 -0800 (PST)
Received: from lenovo (r167-58-115-135.dialup.adsl.anteldata.net.uy. [167.58.115.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7729041sm26966749eec.27.2026.12.13.18.25.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:25:30 -0800 (PST)
From: =?UTF-8?q?Luis=20Felipe=20Dom=C3=ADnguez=20Vega?= <ldominguezvega@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/2] Add Bitland EC driver for Lenovo ThinkBook 16p Gen 2
Date: Sun, 13 Dec 2026 23:25:19 -0300
Message-ID: <cover.1797215076.git.ldominguezvega@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213145730.1770845-1-ldominguezvega@gmail.com>
References: <20261213145730.1770845-1-ldominguezvega@gmail.com>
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

The Lenovo ThinkBook 16p Gen 2 (AMD) keeps its fan and battery charge
control state in Bitland EC RAM that ACPI does not expose. This series
adds a platform driver that sets the battery charge thresholds and
creates an auxiliary device for the fans (patch 1), and a hwmon driver
that binds to it to report fan speed and duty and to switch each fan
between the EC fan curve and full speed (patch 2).

Both drivers bind only to the BIOS and EC firmware release whose EC
firmware was analysed (GXCN50WW, the final release). They share inline
EC RAM access helpers from <linux/platform_data/x86/bitland-ec.h> and no
state: each fan access is a single ec_transaction(), and only the
battery code uses the EC command mailbox, under its own lock.

Changes in v4:
- Split the hwmon support out of the platform driver into an auxiliary
  device driver in drivers/hwmon/ (Sashiko review of v1 to v3, hwmon
  subsystem policy); the platform driver now only sets the charge
  thresholds and creates the auxiliary device
- Move the EC RAM access helpers to a shared header
- Probe check now reads only the RPM high bytes, so a reading the EC is
  updating cannot fail it
- Add Documentation/hwmon/bitland-ec-hwmon.rst; linux-hwmon added to
  MAINTAINERS for the new files

Changes in v3:
- Reject an out-of-range end threshold read back from the EC before
  deriving a new start threshold from it (Sashiko review of v2)

Changes in v2:
- Clear the mailbox status byte before each command and verify the limit
  flags as well as the thresholds after setting a limit (Sashiko)
- Only clear a user limit, and verify the clear; writing only the start
  threshold without an active limit no longer touches the EC (Sashiko)
- Clamp the end threshold to 50 before deriving the start threshold, so
  end=49 gives 45/50 instead of 44/50 (Sashiko)
- Block pwm_enable writes from shutdown onwards under the hwmon lock, so
  a racing write cannot leave a fan at full speed across a reboot (Sashiko)
- Move the Makefile entry out of the WMI drivers section (Sashiko)

v3: https://lore.kernel.org/all/20261213145730.1770845-1-ldominguezvega@gmail.com/
v2: https://lore.kernel.org/all/20261213142924.1736593-1-ldominguezvega@gmail.com/
v1: https://lore.kernel.org/all/20261213014233.901273-1-ldominguezvega@gmail.com/

Luis Felipe Domínguez Vega (2):
  platform/x86: bitland-ec: Add driver for Lenovo ThinkBook 16p Gen 2
  hwmon: Add Bitland EC fan driver for Lenovo ThinkBook 16p Gen 2

 .../admin-guide/laptops/bitland-ec.rst        |  54 +++
 Documentation/admin-guide/laptops/index.rst   |   1 +
 Documentation/hwmon/bitland-ec-hwmon.rst      |  45 ++
 Documentation/hwmon/index.rst                 |   1 +
 MAINTAINERS                                   |  11 +
 drivers/hwmon/Kconfig                         |  12 +
 drivers/hwmon/Makefile                        |   1 +
 drivers/hwmon/bitland-ec-hwmon.c              | 281 ++++++++++++
 drivers/platform/x86/Kconfig                  |  18 +
 drivers/platform/x86/Makefile                 |   3 +
 drivers/platform/x86/bitland-ec.c             | 427 ++++++++++++++++++
 include/linux/platform_data/x86/bitland-ec.h  |  42 ++
 12 files changed, 896 insertions(+)
 create mode 100644 Documentation/admin-guide/laptops/bitland-ec.rst
 create mode 100644 Documentation/hwmon/bitland-ec-hwmon.rst
 create mode 100644 drivers/hwmon/bitland-ec-hwmon.c
 create mode 100644 drivers/platform/x86/bitland-ec.c
 create mode 100644 include/linux/platform_data/x86/bitland-ec.h

-- 
2.56.1

