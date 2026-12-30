Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798608114;
	b=pVXNexU173VkPkdrb78WQx0+7wNOAeA7Ffs9diBcyZYogclk+LNV9efezxIQpxo5opm/
	 mRgQsJgc9VDx7FQmnYP7JDAJT/zKcBsMJEujyutjTouYZu/4tR/U2bA4GJF+9narii5SF
	 GaGWetz/ZyjR5O2ZA6aQQ4NfVkleUrctRjbQ1zb4NM8O1HaeD7gLKXk394nAEi10WfJQ1
	 br5TFkDfkCLICCHsaicQKNmUBLa6MkOJsZ6VW3K9c3rg0e3fIiMoYgpY/L4yt0okawYMq
	 YsyWK5uLwn2drTd2lkdJHWn6v6eHNdsNtzCxGVqjTEePBlsOzaudWJ3BaH0zfro0XFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798608114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2B2VqbsRJVBS1JhTgD0YURHlAsuDRVEnybkVAQ5rCNU=;
	b=ZVl7T2RIeuFYv3JoMQfYiZJ9fxW99KBgBs/Llai7Tq566LLW55ROXPrCy/vNVV0MMHoD
	 gUux+EAE0Zui1CAvXX+NfiVrUqjBTl7xvN+9Yg2pxP1hvgpAJv8Xgub5ANm97k2bAtDJ0
	 0VTdDpboKa2jqFGS8voRzsOCsb0fYucysSt6IvMfFCUSZhw6OECg5Qy+vM6NFbStSUpNf
	 ZeQpbofaBpIHzdyKOTTeftaEYH8IrUatNsSvXMINDm/yrZf/TzPYJVp3Yybr8NOyN0ayY
	 e+0H+gBaWoNB8funbirRsT6Ik0hEo5Yg7GYvp2hRQBDivs3GfojDUASqZVIRUeP8MJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c8pXNiH0;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ECF8606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ECF8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c8pXNiH0
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-866709790c8so3867143a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:21:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798608112; x=1799212912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2B2VqbsRJVBS1JhTgD0YURHlAsuDRVEnybkVAQ5rCNU=;
        b=c8pXNiH0puC6ioqsJTh43qFslKIC4QL8H6ID47MQiiaqhYibmXDLnF91ajsFmK05lF
         r9i4mp5nFVVbE8V5VDEjMNlYTjnr+zroOKeSpCndGWd3esOS3R0ptII3G1lkX+ypMN1v
         NOhumx1+WExP3cgRwIGnabqqM5zUlnuCleeqna9Fg5+QV+B4HougT+NW5nXWzW88F7Or
         Vdf+M5FbAF4BXb0WoE61FP2F+5TgyZll1czDvPuQGJvd+2oGBbIw06jN0rt4uYBJTGtT
         kvw30dUyMh2DDOMo+7e5/O4Ej+QfAP37IkXTFTv8brlOK21OKuMKgotmVCZZWzp0A/rl
         cfxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798608112; x=1799212912;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2B2VqbsRJVBS1JhTgD0YURHlAsuDRVEnybkVAQ5rCNU=;
        b=2OkodC9w/zjvA7C2d3sVMjPF4feB3pfh8yKfOlaLbCn3biYdPtuh3Q5ntrfp1A+ZVS
         OYKsAER4rZ247dmayrdhL905H5RsZpFDmgcqz2KKPHwirFoPhixQQ9+8t8hNu+QNVMnW
         Am9RNDGvA+hJOczaRhC40rcak0RFBmb2uHyI+kC2u5BY22f1sv4iNs+NR3kf/zYZ/+Rd
         yD+H26/JZYDObdFmAlvQ4wqzo8ZxOHyZrdFY0X7wId+PSV015if7UvNLES9vJgOXqSJl
         zicChNBByWr0joTIEJmJ1jjlOdKacxIUhb7P7WGMarIXqVwnW7k4vwkpkv8vnveh05Jw
         vhhg==
X-Forwarded-Encrypted: i=1; AL+hErEWtNcpd+zIXVBUnvH+AQwBdqbhfAcqMF23fVuJVJP10RMLvIukHQjL6JSk7TvwB0xvWSpB8T8ZL0IDVqc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvh1gDwfL/pek+qAYL9YSQM3q+cBWAQM2sjamHI4kz9j4TR0PF
	Ba9UYAubnpiils+ACPwuZhZuBaRUIijVXiMxAvDC0mnedgVoApvTM3sx
X-Gm-Gg: AZFdTZcRcJ0OIz1oQWMG7DMaVf6d6Y9+yE0WvPDOntxAcWbe6oivpkFJfhMpYq0cdCl
	fg/gEI7fHEFP6uJ9vWSPv5sgPl0roSAAeF4FXDtm76IZb5ACqe7G59uXvESZ093VRg8+z4BK2DM
	g7QVRzxFBDq1S/DQioDr1RkmsJ5f7VTxAwXQtSUZjmbIUUjgoFGekUEIatGcA5aRfqUSdXbqirK
	vnUDxBMtAlnlsI94cUeSN8rRHrgCi4BJzVZ5nkWQPwD97Q0yz2676d91mXjHMTKK2hQrvKgcB99
	05NAjx9LfWvwDTQFBf9Ib7U4em7I85HjBPWTEjr9+BbH5YOzUkDEHytwBid0kBynse6aQ56v/XK
	SGMiRQYQ1XahhFWzTtRe7qjEebNRs6Q3jXUfqpbL3JF6SPeArLNvuZjjejddl/cEoOj00FJ/x2D
	A/gPsFzj5XGyk0oX37l5EOsLCoKPF7+LgTo3inBaz8IxnaGgoVgZPFk1yppThB6sEPKNmLKAkfO
	GIMLfWldtASCpqURd8cicNm6E0Xy0hi0vQicuiSPn4dyX7fQXX+hFi0LT5vmqoejh7cPlDnixQk
	kNQtElwq/i52/kA+XLoDFaS/Ruo+j5fBSG0+sd9F+B6XPgc+ZDESSc4DyKj3ZjmAqYX6c/dGCMt
	8+VQlJ2xlbErzEpNVlm1zTkH0bjqY696gsbXZaTU6Jkm2hh1Q5P88Nl+haDjYG0Xxiw52YsbIiR
	3UbOjx+T6K1dC0xavLP6o/p7fRCEruXr0k7J4=
X-Received: by 2002:a05:6830:2e07:b0:868:6891:4e6c with SMTP id 46e09a7af769-868689150f0mr8442597a34.27.1798608112588;
        Tue, 29 Dec 2026 21:21:52 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1dbed4sm32576098a34.17.2026.12.29.21.21.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:21:51 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Crt Mori <cmo@melexis.com>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 0/2] iio: Disable runtime PM when registering the device fails
Date: Wed, 30 Dec 2026 05:21:40 +0000
Message-ID: <20261230052143.663096-4-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

pa12203001 and mlx90614 enable runtime PM before iio_device_register() and
leave it enabled when that fails. These two patches undo it the way the
remove() functions do.

The patches do not depend on each other.

An LLM helped write and run the reproduction tests.

Tested on next-20261221 with KASAN, on the QEMU arm "virt" machine with
test-only fake I2C devices and a kprobe that makes registering the IIO
device fail. Before, runtime PM stays enabled; the next bind of pa12203001
fails with -EAGAIN and the next bind of mlx90614 prints "Unbalanced
pm_runtime_enable!". After, both bind without a warning.

Yuho Choi (2):
  iio: light: pa12203001: Disable runtime PM on registration failure
  iio: temperature: mlx90614: Disable runtime PM on registration failure

 drivers/iio/light/pa12203001.c     |  5 ++++-
 drivers/iio/temperature/mlx90614.c | 10 +++++++++-
 2 files changed, 13 insertions(+), 2 deletions(-)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.56.1

