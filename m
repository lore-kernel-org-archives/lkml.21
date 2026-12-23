Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030829;
	b=grnPMUhngzEClSonhgYiO9yeRAMF7vc43daZWnCYYM+bZlcb2bK0iS2F3w2k6Cgfn50O
	 IlqK8V0ZYjSn6NpsMyYpM+ypjpkkXjV16PXlCsqrBXosngrzxFLL4zqwqa1bwyAV58ds6
	 dr7cqY0lBr2iVaZE7bhu9tq08BowxHDI+Z/+UAo9Vi1H7UOEpCpCtS4K/00u92UOhAgFy
	 ilUtV4pidKwS1kB0VYi66IliF7+ZZA6BANghQjggTDKOjOLVHxiyuWFrr0CH80Yddm4tT
	 hKtfFX1lYX2RStLIY4dmmvpDTw5KEDP5gPUBDWPlLcOqc7QRRkmDjByOFZZo+rLOlYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+joDg14uAGwuEWZgFM+cD3Yt8uDNUkhrZiRHic4yS5M=;
	b=2ORCQzJpxtki2WyankWNgg3cf2g5PyXAlZ552Vwv5OxokB1/NfZqbVuDVo7y+ix8QuDa
	 Ez3yetvuBE3ErtK3FD3MTUCVh83+vc5I7GSz2+7bHC0ajqasxcHR/5WvzYaLM5/8ByUcS
	 M42rqVlQocj8586tFT1MmjB/Eyqq3gsQ1C+zxi204yWlz9RHfONqm0eTZ5rJex61QqG15
	 zOwVdKx+rmb4JHXJzP0LKQ2vuxh0k9ul2KQfuRtzT1zzuU7ZKZG2redWuun8FGVtUfCGI
	 VvFwgK46yfON3GlvcjhgV0caVRzZIzsywbYgCwcX51y1XnDOFMBucEVcuV+DY/fUaVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PQn0dog4;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F42606A693
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F42606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PQn0dog4
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-89d6bd67045so968116b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030828; x=1798635628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+joDg14uAGwuEWZgFM+cD3Yt8uDNUkhrZiRHic4yS5M=;
        b=PQn0dog4dqeIJl/X+HCZlCfMXD9ApuZpB/nzVJNsI7lFB1S9ec49e463hh/1PW9J5Z
         wc7gn2Iiu6lB2bF6kgzlclFVDlMutyhOsAHo/pK+dvzY8pYQp0os6Zfmn0CxJOxR3YVU
         yYxcLkbxciq3xqb+s/TxSqHxnBOAnXU31AN3rdCWKBxrfX5UnP+QtswwJuwK0dsPnOjS
         bxL5r8hZ8rgb2p7Ep/O1YP6Zxd8m/eyYtf8K140SXt8Zvb7iyrIH1OLnOppGwH+hPW6f
         eZaJ3R8uIqt86dE4eGD0OEMCIgUzKduGmZECkmE0P+vBrKXLv9pXXs627ZF8cSK4F7JX
         El4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030828; x=1798635628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+joDg14uAGwuEWZgFM+cD3Yt8uDNUkhrZiRHic4yS5M=;
        b=mLnxcqYdc8Icms7X0HAgxkrMtWtfHSi+ajXhMeiwv0HbqcDUzx7vsllMELPf9vGBBU
         5NyVIle/6CA7PCLF2tnKw/CLDMzKbruCrLT/LGeidjnk7OvtVTqNxuniH+fXN7FzFifK
         riKhMqzOPSdoMdB9h2Edje1ctgZtJVcOt8gGKHoUXEZDi2D/czPy+5YelDEAaVYSDabF
         GJI4dsNzb+L4s66A+zqdwv+DjPASafzVyvM+mUXKqFRllr1HpugmT2A4aityu9PPkM3u
         5nbXc+yQw1Wc3s3+JW5srZhPXO9ZqYYKG8vTPYL17BiDU8koyqKhCQgEG8CLwC5gGNGa
         4NuQ==
X-Forwarded-Encrypted: i=1; AL+hErFw2wnKr6nLvOopR2YhLxX6UAg4jL8jRzLha5NZJZDp0pJWBEim6iadzKWBzYu1jsBx4DGRVZXyuz68msg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHM+byQJtekEVbbmTlqQ1ZsAvRj9OQuxTgJqw+LowRSXHJOwPP3
	xzjRPTGMBWm1M7j+pTvM4jI3Dl8zo+ehqSnvAv9AP2jRVw2gUym1RN6I
X-Gm-Gg: AZFdTZd1EkPowuFY0WwQxFL20qmWSdVuUw43pNb2WCzo3pWuIQFlYuXER2itBYpcLBX
	EYo08HMZNeWG5MXXlUDG7HilifzLua7BHrSehtPW7LPDLZM8kunn7ZeJlbjjBQF5QcfWUsDTBC2
	euwx89Nfz5iFkP+l8rr6ttVZhl5pXwpQywkwXGujwTF5vmKpQn5RDSGunNdfjOBNRcsdKUZESaT
	H/xqyFBbknI9KGJu16c0NEYjOXYYbSa7rTibLYMxJiA4QvFH5x6Mx8/GDHcYrO7VvysXlHukSsP
	Qd2DF7Q8lP/J/vmaHOe1LyfV3AkM60wydvFKiotUaD4QkCCD23p3lUFYgizBrR38MjrhC2El5G8
	tFzR1hdrYG1LU2U+f/tmoc2OXURnI88UwdLYmLniHGLfqqtKXA6QPP06LG0pmYEu237OSJt4OZ7
	W6d5hBdr/5on0Rrjv8IVA7Q/bUA/TUK80avKtQvz93b19QRbMtDs2BTwAowJGFais2Gt5SaDV0w
	ApgT8/umdzZxnL7nOjZpi8n6F6rk0MtwepMOoz94e85Av7P+pf8H0y+cnCX8onsXhiSxIRk1d2M
	dAgJKb7yVyCIiK2SIiYunyE9t13jf9SB1GbQ3IrXe59kIylk19bSxKo=
X-Received: by 2002:a05:6a00:2d86:b0:8e1:e0f2:4f5c with SMTP id d2e1a72fcca58-8f274dfcd9fmr3397593b3a.20.1798030827658;
        Wed, 23 Dec 2026 05:00:27 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626801bsm10888295b3a.31.2026.12.23.05.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:00:27 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/1] arm64: errata: Add Cortex-A720AE 4679312 workaround
Date: Wed, 23 Dec 2026 21:00:21 +0800
Message-Id: <cover.1798027350.git.leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223021822.934843-1-leeonion.muyu@gmail.com>
References: <20261223021822.934843-1-leeonion.muyu@gmail.com>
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

v1 is available at:
https://lore.kernel.org/linux-arm-kernel/20261223021822.934843-1-leeonion.muyu@gmail.com/

Changes in v2:
- Use a weak-local CPU capability so late affected CPUs can boot.
- Update the shared SPE RES0 mask as affected supported CPUs start.
- Add the ARM_SPE_PMU dependency.

For v2, I also tested the SPE filtering path on an affected
Cortex-A720AE r0p1 CPU:
- All six positive and inverted reserved-bit filters were rejected with
  -EOPNOTSUPP.
- No-filter and event_filter=0x2 captures contained SPE AUX data and
  decoded into instruction samples.
- Active same-CPU observations confirmed the expected filter registers
  and local CPU erratum capability.

Thanks,
Ping

Ping Li (1):
  arm64: errata: Add Cortex-A720AE 4679312 workaround

 Documentation/arch/arm64/silicon-errata.rst |  2 ++
 arch/arm64/Kconfig                          | 16 +++++++++
 arch/arm64/kernel/cpu_errata.c              |  9 +++++
 arch/arm64/tools/cpucaps                    |  1 +
 drivers/perf/arm_spe_pmu.c                  | 37 +++++++++++++++++----
 5 files changed, 58 insertions(+), 7 deletions(-)

-- 
2.34.1

