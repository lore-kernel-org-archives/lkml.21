Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418699;
	b=s3vkfI+0D/yqffMZbe0Fg2gSnlS/93Lt9taBPZHNNTg1kgjhNeBqAOzXNI8vtnVzTpuC
	 Woa/dahpKuXYpnJE0ICwVcV+X0xT3Ljmk4aC3ufXQU2c62WYbc44QxZdrCxYRc8dQXVOJ
	 pOaYjpCYySGz86xQCU8ybSfXFwRFDSpWpnALn8A/rCAHUkG9Fb5psyT8Mjis4VwLyl+7X
	 i5G/50Pb3pW++RVzH0jMuFSWRxisETMmDES4oqqQJeijgUEVgKfrVAHHgOivPRHgPOzdt
	 jpWnBe6IwMi9L+LVaXT6cfIVmUqqJb3bvlv7m65BsaM19N06oIgl5q2rrrUhXWE16+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=;
	b=upgPDF6ppHIH6RKtbOUh8ujOAOHH8DxXLlosfSHfOXpSaTeoGKkUghiQeLAhI8BzAiej
	 21WBM+sQtZyoMDmu/eggT8UJLpP8PM+e6i1ZVX17Odyo8gjZLuwgypEqG40IX5qAl71e3
	 3Q1jpQ1RJpdtoPnay2sRxUveYriyB4gLZzxLRAKuwQcdbBG0L8HKft6/29zBHkBZlLb+D
	 sle5EcC0OvHwzdMZbQowm+kdMmOZvpd0MGV4D4qY4zwNle1r4DQ1riiNmKqGSwpurpDn2
	 sAlxbdNZU0d0iCxzl5bvIWUNtORLHUslmxK+1pjMiKNPAj0Un2dubVDlxVFx89VX0kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g48pja7+;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB3C606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AB3C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g48pja7+
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so13510765e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:58:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418698; x=1798023498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=;
        b=g48pja7+ZemCczPsC5L7N4yyPqaT0konrMS3ZkSK8XmV2Oy9tKbgtQ9ZlxwM2FQiqG
         uDb8BBvNBXvfBbMXJlQnWgo7U4V6FqYrcYRWHuMiG/iWNRtrf+db61CQVdN0J8kk7xDx
         MWlm5AGAKmDKDu8Mfd5VGI+/Yt5MUaWtFIRrP5HT4nA+UjKovIKLodmh9PZgU76hNmxX
         2/sD9rMpaQChVO1SjXQUulPO1sTT1XtdomApoK0k6leuSlGVxwNX5nPBTz8lA7gkqEh4
         5oND9NTdse6sUQmZCzGQ04VS9NBtnDtfmCoAnSjK5gj0qZFXzGqNg5uSOx+ZVvCEJ3FS
         c6ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418698; x=1798023498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=;
        b=WOGIju0aIEWU93e4amDSGDXSMyN/wl6q8DBGYJ87B5K4GG6CAeD1r7VDSG+UGyAVmd
         k5f3z91Yn7icU2qKgehFE7MyzxLIt1gcivmKysSqyH5+/JtScZWKEOrr0Mg/c7IFl/ky
         /nmMCQhDXK/raXN6dAPyv+XgKGI6kJ16J8iGMxtlRVJ72Ki/iZTSqCPVv1LRFTx70h+E
         mKp5gCfL9hQ069JGDewURCcxdhw05R603K5fqoWPPniTNPv+VCJ/mzVsWt1n7pFl3n7h
         oRjNsYVBue/9XqjQQ5rAhlNUPgYRYsa5qv4+PO1z8k8i17FZVfoK85vpijGG4R2576Kz
         6vKA==
X-Forwarded-Encrypted: i=1; AL+hErGWa5+9ZAz/MruRJgW18RjQ74I4JEcWryWJN/0mJjZec+pM3nzG2OtCf3K7CPgsrBiHS3vCsmRkn48SRu4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVEvT+k/LsCxlyKgSKpgJPmbCBVuYtWl16teIxHfZGdbn5RYqX
	+zOc8+JTvDdNjQctPJsbNTJmvmEkJioFNbX4OIeBQbx6E6p9Wlsq8BvL
X-Gm-Gg: AZFdTZfJGHs+7M9XH/JYhJuAc3OA+wnjBjFsUQE1q5sM4KEQ1s7vbAVc4ivbHJve0Md
	e0/KEZnSPR++1ZCLVisnKdX5UsLG5Ix5HJuwZvEu/Tvz2+Fvtja2iSzWpEal6tzvBNG6o7i9TLV
	Bcc0uxblsll5bzv8B8iHyrvxgkCgk75LKG79cC7b+ZXZC6sQ2JCqLqqCmR4amlWmWPb8xWvy1pI
	7kRslyY/3QxZckN2y73N7b9npZxWwYOL7/eGmOoXVR2JLt+BOwkNefj+mGFljZJrLpKZQvqAXpk
	Kgh3oHKD2n6KOGkk/FlSy9v8omrSxXIVc6eyPNzWlYi8nJz8Zoyp7+d/BDvC+cFXg+D7TZ0NEeH
	ZJrLg878BJB/cpCWOS2EbE8itMaEXEF9KfyaqLfmMAPfCScTam6XbCM10q2rBYO03YEB2GWK3vb
	pbYktQeIwxjYOXApi3tyAVVxZPcUkaQrEK9nq12nIFcT+UI6jGfBqMo7X9fwU7jHUKe2+fXGHGy
	xiFsAEGYEA4SObTZdZ+y14CeWK0y7eBzrN6+EI1ceqgprXmcRrl+jYkV76kq4OsC5OC+sX5CkoU
	jEYAsbnzk0e6s3Aql5zkdv4TE1VwvNJO1vSBLQSmIJ0CvK31yjFOW/ohEbjzfZQM
X-Received: by 2002:a05:600c:8b72:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bd92e6297emr38638805e9.35.1797418697456;
        Wed, 16 Dec 2026 02:58:17 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.158.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm4799425f8f.51.2026.12.16.02.58.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:58:17 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Lee Jones <lee@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v3] soc: airoha: Add EN7581 GPIO system controller provider
Date: Wed, 16 Dec 2026 18:58:10 +0800
Message-ID: <20261216105810.154876-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAD++jLmMrot1mf9EQPeyZf7pzf40-taDz3eihsTs+gUgKhLCjQ@mail.gmail.com>
References: <20261209124817.322096-1-shanshanzhang711@gmail.com> <20261210074442.386124-1-shanshanzhang711@gmail.com> <20261211051729.542007-1-shanshanzhang711@gmail.com> <CAD++jLmMrot1mf9EQPeyZf7pzf40-taDz3eihsTs+gUgKhLCjQ@mail.gmail.com>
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

Hi Linus,

Thanks for the review. I posted v4 as a new thread with your four
points addressed:

  https://lore.kernel.org/all/20261216092244.125599-1-shanshanzhang711@gmail.com/

On the Kconfig question ("So if we have pin control we select sys
control? Why?"): the select is gone. As you suspected, the provider
already defaults to y for ARM64 ARCH_AIROHA; PINCTRL_AIROHA now also
defaults to y there per your "otherwise make it", so the select was
redundant.

On the registration: subsys_platform_driver() as you suggested. A
plain builtin_platform_driver() registration would happen at
device_initcall level, the same level as the pinctrl child driver, and
the built-in initcall order follows the drivers/Makefile link order
where pinctrl/ comes before soc/, so the pinctrl driver would probe
first and publish the sleeping regmap. subsys_platform_driver()
registers at subsys_initcall level, which is strictly earlier.

That ordering also answers "Have you tested?": no hardware was
available, so there is no runtime test. The children are created by
of_platform_default_populate_init() at arch_initcall_sync time and
have no fw_devlink dependency on the parent node;
device_node_to_regmap() silently creates a generic regmap instead of
returning -EPROBE_DEFER, so the provider must publish the raw regmap
before any child driver registers. PROBE_FORCE_SYNCHRONOUS only guards
against driver_async_probe=; the probe maps MMIO and registers the
regmap, so it never defers.

On "This never is removed?": of_syscon_register_regmap() has no
unregister counterpart and the publication is permanent. An unbind
after publication would free the regmap through devres while the
syscon list still references it, so the driver is built-in only with
suppress_bind_attrs=true, and the publication is the last step in
probe.

Best regards,
ShanShanZhang
