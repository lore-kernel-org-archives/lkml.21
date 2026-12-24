Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104226;
	b=erN9L1D9mflU70oU7apb5T5IgOSPvXpIM3+zjd0StAiDeGf5FBSLkKNv0gy4ZD81aIV+
	 YcP4SdMA3tPvYjfZHlzdSVMBDAJtPeSsV1T4pkAO0SPil3y1ujfDx6/krp3G2c0ChczN0
	 5q6igwmYdJCylx5h+/Fck7FCqAVbkYVg5R4DvDP9c4bFapiDUWnjQdOqLx54CN1ZQlX2D
	 KJW1yvF1r97hgPrf0aSe4YI6NpoA2rZJlpGvq8dQZiS95wPmlVhO3Zcg09usWSR08K4/7
	 iULNgTCD6nCFBuFSQQom+K9rlwLxpkU1BuhA/XHoMIz3/qymNT4diU0viOMnElgKmFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1L++hJAkrcFzqM1CtM3nqlXyVWqerFdQl77ZtaMnqgk=;
	b=XYTcdlKHKrS1amgY2+RMga7FX4TM3aqKOFa2ejuNxN0j6zyCQ6Tfa5Ms+BC+yvbn8nOA
	 372uX6R7p2mXAeUjFgQOEuff4AtgD/92fjzIPd9UQ/kPvH7/OnPYo/G3m34RLrzuYqZ93
	 b4nntkPyltuVERF4QUa703ZhGrIv9wZB98S/Ome7myrYURpzYS1r6lP8TMwCkzS/mTADS
	 qOgCmkGksRSTWYgFKWI9peVp3V+KnK2i+cFbezspDYZGhvWg4KsH9VzJzZU6rd7L+sQjE
	 Uu81yZfW56rEZ0xUqRxE86KgfW4QtcUsMJYFN9I2clii9h0xw7WEamSQLGR1ZvTPInw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WunNKiTV;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14559606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14559606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WunNKiTV
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce41378f809so2081101a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:23:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104225; x=1798709025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1L++hJAkrcFzqM1CtM3nqlXyVWqerFdQl77ZtaMnqgk=;
        b=WunNKiTVJfSCn1K1qdtFYt5nkLtTHweAjUUkty9Hsl4SG/XeLsIHxWhpJ7lfHjLuhi
         zH56FhVcbU3nsU6RQnwmZ2HZXZi3VrvXJQZzg0iHjJq1FK3aWENkDLDAEFwlgrDyZYG4
         qDHhzmItOGK8YTjD+n0s8skrujyiZ9CFJI7EH2fsfFNgtTqlPZgOl4CnL10z/3moxrB+
         Vhdso3zeQUj6lEWXn6g1504QpieEDDt67Z9G2U26BHslC/USDuBHV/GbV/2zZB/QwW15
         XgP34JWI8YPcyWd6lUXftR3FCYCAuKdf5CqSLGw289qUR+PQx4urcEV5OfSZyoa5678d
         qaaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104225; x=1798709025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1L++hJAkrcFzqM1CtM3nqlXyVWqerFdQl77ZtaMnqgk=;
        b=wkO0wNCPFz1vC88LklpWt+OOKhjL3fvSXEDilSjCry4atd1EZMSUvwXMjaqvrIBAMP
         xQ+Ckegu9i0aqIJaKnYG8eM6o9iAx92XU6KotBs6aWvTZ4nblBqPJvkzDnF3IsrIXG63
         BKW7G8CiO3JZUCfEqBzSAvDG1+Zqu+fGdkxcvC++EUZcm8U2HogAvHsd+6nuEPLsSqdZ
         yfbArAiDC8Ysprm/9jptSgeUtBxYf0b3pkMOB81ZUAJENCY+hOjalkXlv5MBtSsPOsCD
         BRy0kUo0e92J0ZB6Nq59tTK7lQjeWg1kLg8q+o8A9J8VKWAHhkgQ8syAGaZqLbaxt2tA
         cvYw==
X-Forwarded-Encrypted: i=1; AL+hErF6d6wRTKaRK+78CE4qbmhP14eDG2J608uetHmdE6LOy/RYw2oMGoGdjAWw9CQiD95OoQ9VLA9JVkqdbMc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyrb/E8OVjjVvTgh+b02d/bN+2cvLv0MEIReIu02rmlEI8bW1p
	zIUS+bs1lL5w4wd9Tkqt9bHbe0LexuXIUTY8EV/AgPjDHmAf9iIA5uj1
X-Gm-Gg: AZFdTZdUetxddMl+4A7zsi1BLvogt0r24vOsOQbk2olA8azIkSjQPOWnrBjSrGG3z7H
	gSHloPJt++PcWGDFeCX3z96zoiDcQE9d1TDUZyAXGoKJv5jScW1eKoEbMiJVMrp4fNjqniIWXfi
	LIH1mQ9ePHJ7yOu6mzdYG4qkg5olqz4rA/a1exadJMOYo+EZUgN6giNFiz0x0XfrPMiE3jy+sgF
	4jiTL6aMxAEBbLSQ6s3Lso1SYHsY6/+gNbIJWSJWWEWamlx0qXTnatDeJz+Y/JUGHW0R2r9t0CD
	OWnVYUi5F6ncR7CxIjf6mqbbjdn1KZhjYKC/RKeGNidVZ4bd/nu5h5rClCDj3k9QovR9z8xH0Ya
	Vx/aDTvH9PTn9bt60AIwRwdNI/R93EAJH7aaCVJmw92vhw7bW1YyLm2l5Zww7ZoxHGxHn8qchG8
	1JDEt9Ft+vZwb5i8tV1SJY8LvRJ3pylhlwuBIyG+g1/0a06AnX4D5KT9tqsi9VekOPT1yPVXSIr
	uyvbfgfNVBOyzCZrGcbj8JyAuRCsfu/ji52ZwDcrjfAH5fADXf3BQTNuYkg+Smkqv/GC/cEkNhP
	h43hH6FuCNDacPrVUj2bQ0djsqlagR9vp7e0rOTZG3vcmBYG1lTaUrFI9bYwsIxAwuMbAr9aeVa
	A
X-Received: by 2002:a17:90a:da8f:b0:3bb:7744:67d2 with SMTP id 98e67ed59e1d1-3bbbb7e0de7mr7190103a91.54.1798104225410;
        Thu, 24 Dec 2026 01:23:45 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm12701815b3a.7.2026.12.24.01.23.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:23:45 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v3 0/1] arm64: errata: Add Cortex-A720AE 4679312 workaround
Date: Thu, 24 Dec 2026 17:23:39 +0800
Message-Id: <cover.1798094270.git.leeonion.muyu@gmail.com>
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

v2 is available at:
https://lore.kernel.org/linux-arm-kernel/cover.1798027350.git.leeonion.muyu@gmail.com/

Changes in v3:
- Skip the local capability lookup when the shared RES0 mask already
  contains the erratum's reserved bits.
- Clear the event and inverted event filter enables when their final
  masked filter registers are empty, avoiding CONSTRAINED UNPREDICTABLE
  behavior.
- Reuse the event-init temporary for the shared-mask snapshot and simplify
  redundant probe and inverted-filter handling.

For v2, I tested the SPE filtering path on an affected
Cortex-A720AE r0p1 CPU0:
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

 Documentation/arch/arm64/silicon-errata.rst |  2 +
 arch/arm64/Kconfig                          | 16 +++++++
 arch/arm64/kernel/cpu_errata.c              |  9 ++++
 arch/arm64/tools/cpucaps                    |  1 +
 drivers/perf/arm_spe_pmu.c                  | 46 +++++++++++++++++----
 5 files changed, 66 insertions(+), 8 deletions(-)

-- 
2.34.1

