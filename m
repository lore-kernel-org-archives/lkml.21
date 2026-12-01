Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126798;
	b=BbfOU/dY4nCz8RKKQpU7oZ3EUocF0+Q+pqgNrrbpj1qwzc3ZVLVDcTsi3Mbk/JQnXB6B
	 /GgSYrCtZKO5sbgGlyMl3w2Yyj1+os1vYongUSEm0SN7hrYzpYZe/NFJMUwJQ01/qNBAl
	 UxguAkcuSV7o9B/Q4iiefT6CiKo2HWsMjNZZwJ0xX3mbU0ep/AxOW7+OOrQBxkKno6nPA
	 xfHas4PyMP8m0Xo4BpdvmP40bd+o53T2fThYZD1ZM7NtXFm7Y13GOuP8NMD92u/f5SOwb
	 IjEDgizW7gFpryHkDRFakGx5qp1DOuG1TbyXXcmwD6pXzXWvfhm0YbyOqyUJI2LvNlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AVzLHUegydITUwi19dXNws6WL3c+ifrgGjMdNkxhZ40=;
	b=gpKbo6OAUWHSLB5pzaHNaj84feVNWkuEUiAYSXi7dygIRTWCzYnXHkWvmkWdiKEaOngQ
	 c4/Pv0jaBHetY5CYw+VUQ7Kt/VKAXaE9Gq8FuaysnkijN7OFDdoB6wdS27opmykI5Lo29
	 PZUYClI/l1TH1AF+1JT4t4Pib24BCQLLczxirGpuYlCXWeA8KIGLL0eXTxJmFd2KmCN6f
	 aUH4Atc/if9DyvfTZPqSgKM73mjTpnLdoWjOwndGu4yfCNQjzmQkGB0rpVfgWBqlyrclI
	 VfsT6ZQbPGI7a5yLAvVJB/g41+6pWMJEp32MNKrrl6y6G4SZevP7HIRs1fRLBM1cSMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DSJa8H/D";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B4B606A332
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:06:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89B4B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DSJa8H/D
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4b467581b98so108917155e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:06:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796126797; x=1796731597; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AVzLHUegydITUwi19dXNws6WL3c+ifrgGjMdNkxhZ40=;
        b=DSJa8H/DOriwhW+JbWaeCpSil8wnb5vuoDkSkoN0ULOBiOcn8z76wPfO568tzp607t
         Fis0ck2uV6FkVeofvTNbJ7Om0S7a2i7HlA6DR1Iduq2crNiRAQ0TqMJPPXDH5LLRzEhm
         F3RGHkGGBz48QeGPuBFxKy2jaliYWHpOByf2lAhjDx0doG2O1Nq/ZrLqbUMZNKsudMvj
         zTZphxbaq575eRgzLsIQFAiwXr4yi69O8J54w+gYZAVisfXuSa3vgvpmToLoZaMF3lY3
         piWjaLNIDG1eIZKcujzK/825e9kEsL5tfxnYIT425xFZ20+glASS8vWZj4YSTY1+AmrC
         xCFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126797; x=1796731597;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AVzLHUegydITUwi19dXNws6WL3c+ifrgGjMdNkxhZ40=;
        b=HvJKdWR7Np3ykj+pDyhbYyY1H9fb5yQTsRgOUgFQeqQU925xoEjrZ7rBn6FANyy3cO
         ydyHd12sQLXbaIiSBPyfUFGtdz7PIp4K1xQ7HSZemtT0pG9ZodNrOcZ1HqX/5XddJQcr
         J2bjTqwDxSHulzJqH2UDcZLPSgEeh4fCE0M0MlqrX0Flyjqup3l6xacZb9tNQX3vwazt
         c2k/8yWSnT5ma7A6nI252wLKtoH2pkPetzTGzksIVc/vLyegSE8qHlTnyjuDxqrbATIS
         TcLpqJjynm7jmcMttSOPnVpB4cF4yH798KLxHjmuJF9OI9sAWWfPGjSQKMHIrhTFbw+r
         vuFw==
X-Forwarded-Encrypted: i=1; AL+hErHHj86sP3tlJR17JqNTng6Ziq1Vof/jjSkTF2XGNJtghc31ruxYpbZHbgxCNRixSded3a3EGNp6AmO5iXs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+u0v4TBpyuq4j0X2SI+wMUcpxGFrTSFNkBCgRqZcQIiO73JAID
	JPTDh3XHvpFcqaYEqswTFID5TX4BajDKlgOFArNo2TNnww/Jp9/Ew7kn
X-Gm-Gg: AZFdTZdp9i21BZvDqDwv7u9CVg6QqmR+yNyPwUaCtpsGwNLouK4yKZk6UUCLvSznD6r
	rpBlMMak4smq5vGNIEjbCFngzRmyPZksv57/1V8LOIp07mnl8MPVXPAPsFatStE/TP29g2MJaPQ
	5Lz36vnTbGEzMZfan8VkSoY8ybpZYvU/jXiQ//Nspf0BR0bWUQ9DRiDEwumOkLGf13oaWvXwgtX
	tU3yV5nh0l6A8jF3j8a7U1TzlFTa9X3z2kD9lxEUvpPLX1RcQT/IKFERKsYldZtTrKezLoEl//Z
	Aoh5ZJooCb/6FiLoZlSPKdNQt5g7Qa2/fMwEdFYSNWBxls8hpwxl7gmwPkLyIeLH7A/5lwGNDhk
	7cwmpyePZTT88JA7pcckGYQiLC4BV7ZnAZwRISTWzSswqcKxsmeBfj8+Y5O8h1kHVsjUUZF+SKY
	bJ1xmVepH5+Oc5W/D0AWC8KD/HuNxqCZ+QaPVNnIoGw2yOlTHiuAHwfI0duQJKva4Tac/ZEgf7H
	OepQoHBCR75Iaw9TAAkz2pNOTPFH4+hPvqjs7Rk1TZ615c+86vjShp5pSNJFbuEncQGNNL1qqmY
	XxOba5vU/vSOwTOlBdV6IfF0OsjOVa0NnIzHP2tuHPjjg2BHbDmrdK/eWripW3n3vC8WyfK5LP8
	Ro5/u9gGpiYC+HTQ1gk5jKTBkVcZbuqhHa53gGxN+ROrE+8LGVfpditT7gB6cW7MqdIYOC1o=
X-Received: by 2002:a05:600d:1b:b0:4bb:ac7a:23f7 with SMTP id 5b1f17b1804b1-4bbac7a25f1mr282463075e9.26.1796126796629;
        Tue, 01 Dec 2026 04:06:36 -0800 (PST)
Received: from fedora-portable.home (2a01cb0082e4ed0003fef01df0cf8b0e.ipv6.abo.wanadoo.fr. [2a01:cb00:82e4:ed00:3fe:f01d:f0cf:8b0e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884c3063sm959077875e9.15.2026.12.01.04.06.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:06:36 -0800 (PST)
From: Ilan Bonneau-Zamon <yolezz.secret@gmail.com>
X-Google-Original-From: Ilan Bonneau-Zamon <ilan.bonneauzamon@gmail.com>
To: Borislav Petkov <bp@alien8.de>
Cc: Mario Limonciello <mario.limonciello@amd.com>,
	Yazen Ghannam <yazen.ghannam@amd.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Ilan Bonneau-Zamon <yolezz.secret@gmail.com>
Subject: Re: [PATCH v9] x86/amd_node: Continue initialization even if SMN reservation fails
Date: Tue,  1 Dec 2026 13:06:34 +0100
Message-ID: <20261201120634.5191-1-ilan.bonneauzamon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130185948.GEaw3HpPbI3DhI6BRx@fat_crate.local>
References: <20261130185948.GEaw3HpPbI3DhI6BRx@fat_crate.local>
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

Hi Boris,

I haven't hit this issue on a specific machine; I noticed while reading
amd_smn_init() that a single root failing pci_request_region() wasn't
handled gracefully and would abort initialization for all remaining
roots. I wanted to propose a patch to handle that edge case properly
before it ever becomes an issue in practice.

If you feel this isn't worth changing without a real-world failure
report, I completely understand dropping the patch.

Thanks,
Ilan
