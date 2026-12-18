Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608708;
	b=Jy1dk+qasCd3KKxUYpeL7hyb/J6dVwR8Gys41NB3DZGGyF7j8hy/Er9QnvItNoF8b74s
	 FsQ4smcpmZyV9W3jFj1q2ZNDgoIvd2iRKlMaLM3wNALyyFyVJe0XcH1ZaIm1LHxJIElF8
	 FH1p14V41l8TI627U9l3M54e8NNMh9Bg67BYvN1oZu7hpQm/G6Tf2hbdS/pr1jX1zSu3/
	 3/oFPELBMu8sgCWEFgdTKa/G2eTC/80M1JE/3Ajry/8hng0bZMr78VPE8kzzA/yR5MK0H
	 Yj2U6RjxLB1GwDddIXf0KYQv5rYO8nBg+zW1U//TKj2MmKBfVP2nJN0ZdFmcqc41dHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Sbrou9BzSCn8BTkD1W6k2dpEttUT8vIh4k5EKtgIWxc=;
	b=nRejnxYb5hLCKBO0wtgjsbscABCwWG109SAAaBCq3JjKavZ+u84iL4gZX9H0d+nRZQBL
	 E+DMsi4sy0NDbY4Mi2DZ/jO17B8aJ+bf4TCo6MjeqyuwfRcL+qDE9nVswmrYVgbxGJFSh
	 25GDqNK5HSKw+2xTukxvY+rWCdKLmnmnMiGupjNQA+ByelLQQlGlQ2bDGcuM+jV/VJ/eQ
	 8q7zgYi+bx6rgjyuYYKIg5nx6e4J0vqckT4VX9abzhiJFotuKJNxh6AV4/rd45tMJVr54
	 34MKUQ58tDADCaXpEiOvOfBmuMyOJVTPF8XgN2GAqmQ6D6uHleUTgi8b6hnRXTk5pKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tZo0rhH;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26405606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:45:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26405606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tZo0rhH
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c525b413cceso371231366b.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:45:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797608707; x=1798213507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sbrou9BzSCn8BTkD1W6k2dpEttUT8vIh4k5EKtgIWxc=;
        b=0tZo0rhH/n0Sb1W2pt5ibSetcPdCPanpao7K34n7Qp1ukYjRkil22YWllNyzeavXyB
         HGPDi+PSq1W53QEPa4NuV/vWbTfrUXYvkfgk7kd8SLQ5rknQgRDDaK+2MTwUlSut+tEp
         xTe+8V4XkOTihBGL65U7eqLGKp960SPRgT2zhADlTx0dj0tsmLGuNY8/F67acnhqHKG5
         t5/N6S/kw7f3tmvNssRtkA2IsJP4fLCqiJI1jkJmZfi1L83NPykPoWyDdi58gsLhJw1q
         z6bVKpmITBrksr/+ykB5juD3BklrvaVIfwoFqhCU39wbAgji4bHCswJ7mdu7nvGZI8nE
         PypA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608707; x=1798213507;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Sbrou9BzSCn8BTkD1W6k2dpEttUT8vIh4k5EKtgIWxc=;
        b=jzmwJY1p7NLp7i9JkZ4xbjHvdcowzH4LakVWBJh4ZhMgLpY1lWtlCVE9WqOYBRjum8
         UGIPp+t4zl9L6ptLpYzvMdERHLotSG6QvK5IzESXx/jiMJDhj3daOZTHZ2APg/RsVzFW
         pZlolbNny/MC1liTk3a7ZlXXfb5e6+EdMjOEZO4An4IX4iO6QjK8yOjcwxeZ3qQj6euh
         AJpZE/hHKJOBBQjvBiDzTR7EAgUA3ga5hi/DSe8VagoNOMlQhkqCK5XLASZbzyk8POwB
         Ik9hQis1BrMScQYcVh6aCsMGQMmKwGODv549YxBrJ4HSyq+lM2Xjr1DefsUqS+lVOJHL
         cCmw==
X-Forwarded-Encrypted: i=1; AL+hErFfDVB9M0QHzhjPltXGNnCHei1syxdjKbXyRGrB6ZxqBzRaXFiB4U0yx3+Zypjp5go4oLRRUA9Z5tmVzG8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3TJoIBD79rVUuImrARvKjW1Jbi+WVgvITSvfCqnLraKVJTKDT
	lnKt0iRiVepKvPCD5eYv2UoXYEr3OMRLAo9wJGsOYzpSRDPRHonSztfh
X-Gm-Gg: AZFdTZeqx0heGWhKdWYJoKS9aBC0e9xdodRj1b5gXgt85GejQcPqbH2Z1NIF/F5yOEx
	efFlQ8q5Y6GTcdlwic+ilKKqpZ0/jJg2zG7q3Ig4bxZur9gm/4wdPmQYo6MOA0z3+ER0IevU3ot
	dZbykLypYKquUjDfOmt9F4o7LGTmittvnjsUwAnWHe6MTZ2P+++MgguCr76gy76TwIA8Sb0S6HY
	EnzfWMLVIW0+DFuDktmNNLqv5Iw4m8TMFwqNqgNDPOaRNsaypOmzLUgw27dCr/BVqI2Jc3sPLup
	86RvO8/nVH54rJGfXhxzGxEYRuCzzGVvVozbE8j7VI6lp7sgpU7J1oACdjL9BSstkBu2ld1xgFR
	+bhJtjxrQWGN1JkQMw1E1CmWqyi1KhgowixU1/wkCtxn7/Us0RpmnDE4npSPXK6GdD6DEDyavls
	tAR01s5Q5+dDS6jWj+2ReXNuq5ud3L8/sRDpMriTjeMeKrzdtLsBHbP3L7FIItEKT36xPAFAppX
	EfF4AcUsmoMoStwlpM4fR24tA0dJrg5TgHObLWhy2HoMiDIF3w9Q+X4NJuVNWCU4QeuekLOrY/B
	VncCctLgGMkrrb50dDU8ctrKd9f3QdZNkcnNuGWV/V3LBEDT2wVWIXLwTvhY+16HN6L8Y33ouuW
	B
X-Received: by 2002:a17:906:c102:b0:c31:8cfe:9a25 with SMTP id a640c23a62f3a-c56a35a26eemr425471866b.9.1797608706071;
        Fri, 18 Dec 2026 07:45:06 -0800 (PST)
Received: from lfs508-Zenbook (iitdrt.iitd.pan.wroc.pl. [156.17.90.253])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c1cf8386sm62549066b.60.2026.12.18.07.45.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:45:05 -0800 (PST)
From: =?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>
Cc: Ahmed Yaseen <yaseen@ghoul.dev>,
	Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
Subject: [PATCH 0/2] platform/asus: Two fixes for ASUS Zenbook S 14 (UX5406SA)
Date: Fri, 18 Dec 2026 16:44:54 +0100
Message-ID: <20261218154456.1745097-1-lsobala1@gmail.com>
X-Mailer: git-send-email 2.53.0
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

I compared the asus-wmi driver with the firmware on a Zenbook S 14
(UX5406SA, BIOS 309) and found two small problems.

1. The second fan shows the wrong mode after boot.

   This laptop has two fans and an integrated GPU; the driver calls the
   second fan the "GPU fan" (fan2_label reads "gpu_fan"). When the
   driver starts, it switches both fans to automatic control, but it
   only remembers this for the first fan. So pwm2_enable (the second
   fan's mode) reads 0, "full speed", although the fan follows its
   automatic curve. Patch 1 makes it read 2, "automatic".

2. Linux ignores a firmware warning before an overheat power-off.

   If the lid is closed and the CPU stays hot, the EC turns the
   laptop off after about five minutes. Two minutes in, the firmware
   warns the driver with event 0x6D. ASUS's Windows software hibernates
   the laptop when it gets this event. Linux has no entry for 0x6D, so
   it only logs "Unknown key code 0x6d", and three minutes later the
   power goes off. Patch 2 turns 0x6D into a sleep key press
   (KEY_SLEEP), as the older asus-laptop driver already does, so the
   desktop suspends the laptop instead.

I tested both on v7.4-rc7 on this laptop, where the files are still in
drivers/platform/x86; the code changes are the same.

Two things left out on purpose:

- The middle fan (pwm3_enable) also reads 0 after boot. But the driver
  does not set that fan's mode when it starts, so I cannot say what
  mode it is really in, and I have no laptop with a middle fan to test.

- ASUS's Windows software also knows event 0x6C ("Request Suspend").
  This laptop never sends it, so I did not add it.

An AI coding assistant (Claude Code, Claude Opus 5.5) did most of the
firmware analysis (EC firmware, ACPI tables, and a decompile of ASUS's
Windows service) and wrote both changes. I reviewed and tested them.

Cc: Ahmed Yaseen <yaseen@ghoul.dev>

Łukasz Sobala (2):
  platform/asus: asus-wmi: Report the GPU fan as automatic after probe
  platform/asus: asus-nb-wmi: Map hibernate request event 0x6D to
    KEY_SLEEP

 drivers/platform/asus/asus-nb-wmi.c | 1 +
 drivers/platform/asus/asus-wmi.c    | 1 +
 2 files changed, 2 insertions(+)


base-commit: 14d4d49ed486d30fc4f54c22d04ec50f249d58e8
-- 
2.53.0

