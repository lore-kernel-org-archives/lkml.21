Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798014486;
	b=vp+KXZmJGailPKD3BVgulpv+BAUDWe+0L1fPYf5lCVHpw/98GZ9VC5J3QsloMiY4BmwW
	 z0mqCrB14ItkYdYbQ7Q2BJ7P7UdBILQdyhtvSv+va2Bk1ysMucTN4m2gwwUGvYH/EsGmV
	 9G1gYEdkV5wXTDlrfIRgdSZZy/MurpUnLvOBVIK1ioZiQ0J+Xi0LDPkPfXT3uwbqaoHLi
	 hnx1Y+i2yQ569P9SOrarr0LaNFv4tSoIklhsRYGz0D0k+A80MmNpM9ZjUD8psd0IT4RbR
	 FAVvU/8cBxFO/3iMgT0Dn6hJXG6WTLzawae+xCRvKiHORrEx/ZvDISSiSHR+2zEBXFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=qjCxVyHvShztq4oQTigJQsqh6iXKWm5S772LL52gXaU=;
	b=HooFY4Yi4S/rA61IoeMqqwamcqViJzMLD5nemxJSwcTi+bqbCMe4em1MFulctGf04AvW
	 7Jx+BPL9M2hgyIDL3Xp5iW0nDFCK7mJRxCb5CiiTsdYwzYj0tSPS6OYkQTCdp/jwVrgjR
	 CQVyBBwPk60LTeLHOagyuWWa1UxxFfe+f89IuXU2kkUQhCn+ZWrqVH1knhkv8LZmUr0pc
	 +79R5MxmIC1byzQ2xP8mrzvvon3ora0HXdDwEz89LqkVZyKFIPUWyLBjMe9t/d6p0BQ0q
	 xD1K/CkcsvhuOk8IlC9a7fo9Tshmu/lvI0zfpSYcpgQci1eQytvyCSsqt/CgbSq1Q6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0Gky+97;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B84D7606A686
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B84D7606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0Gky+97
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6d20e63de73so1621994a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:28:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798014484; cv=none;
        d=google.com; s=arc-20260327;
        b=izezZfOUBraCT3pibSa57wpQ0LXG3wQpyF+oPUZipin5Vw49h2NF2rOzkqu46N13wk
         A6JvmffjakqFkHTqC7fDGTTdjGEFMB3JjWELFXyN4Fh/y42/mH5DLVwI6HLRslklrBDl
         Z/U8eSw2lWE97nNNHhZ2ooxdwa8olyEvMfOwcQAzYV+SbWEiULsJGUzen/yizAn8ect5
         EnBKKanpHpEMcqBLZjq5jcsZFoBcdSRv/UI/jPhMwEF+5onAToq7KPovNA1DBkkLGZnT
         sbkZaFRv8D+06A+h56+zRw56/4/+MPhBVUAipd94oUdv7zvWyMIfCq7ppaet5ftEjU0t
         32ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=qjCxVyHvShztq4oQTigJQsqh6iXKWm5S772LL52gXaU=;
        fh=yKUvGdZ3hpmpYttbzAlTW/Jxd0+YNw+H6zZpP7hO7PE=;
        b=groul1d6nH2hNVbZHgcN0FXN02sdHRID07goTBDaHG0ccbfTvF8L+s831ufsigUSLl
         AtFinx8e1HI2FciADo/XmcWxTlgOqSjF2ONjH1UPU1XrCnqHydnUbHtPb36gb0MdEqdC
         1H58+rmU/tdXq5RKU8uIuHKREqRhyLDwf0bmu9IocbW8CkbJyoQ+Cqy3Tsxr8EftCf28
         Eoh3kk4qyDk7sxKFhLWrFZSanwrLbYV/2BzUIO+hmWtdD7gME6XqzyDB+fOtluqNaYPa
         e0QMnsr2bUQbQp9PHd4QZJwrujy86ozRyE94hCO6C2WX2sdqJcvLK4Cm8Z5Q4XbGW/2y
         MVWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798014484; x=1798619284; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qjCxVyHvShztq4oQTigJQsqh6iXKWm5S772LL52gXaU=;
        b=S0Gky+97hMa294pwHMbjI4wplXHilbPEaty0zlcHVgFW9em0ozxdxo8CiuXIYSvJba
         EB0/rGN9/BDI3RE7Y7MCx3XJt8Q9BVYnye6URjipXUblnW1Cau08RTvWMyaJ9QOFUWeR
         OG5LljZGNWk3Dg3iHLPtI4Rlio4gS078OS5+JSjrPtyznEG/+MflZPWVDZM7FK44gcM3
         lUa1+7lb42DW4Bf280IgcFsEleFMsR0otuzc0PkZCCM8uSbLxJ3iySKC+Kt6e4Eny40I
         h6q1oFobaCo0m0lJEgn9IlKShGy4Uzdcx2IzK+8UKMi8ldYWqPk+CFoCzBwU6eYIePJW
         +Gnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014484; x=1798619284;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qjCxVyHvShztq4oQTigJQsqh6iXKWm5S772LL52gXaU=;
        b=J/JCf1bCyKvAIk83O96JXaNwxkZrnPrRbDlx7Av5lZzz0olPEax6bASgzrgHyGzNyu
         8UqwaHO/xdtaUiT9jnunFRwnLu6Hhz5bBxTHat1P8iex7BF5wEpW/lzwkuZyKBKa50PX
         SSzGaDu9Exd2a6e+Yq+fdgVaNuN4L/Yp/ZiFGdXyns+g60nwEMgylFHqoXQSHdreqjrK
         ekvrOVT0s+DnW6XRV8AZelU3hXbRqcR93LCzf64R6lwfEMuiNLAs+hfLOvXikHz+MmO+
         SwQG+Jhf0FlX82AQgNPjP5POT7wpCEMx2NkHaeeqqToQqZOxgmtmu67OmvL+QN2+GzqG
         MwYg==
X-Forwarded-Encrypted: i=1; AL+hErFDnqC8nJX0NlDQvrRV0H3Pk9ntl/AmVacCdityaB9KaN2ayfbpaFegyLULBxO/LaDPIKbCsHunBmd/n/8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKx5sjN8prqncQXMWmttazGEvNNsNbqCcRuWHFI+I618hqkOnh
	1hRxS4n5nDycxOdxLGYaC0sdGJDxEbqfBLBx2hQxQzLzI5Yfhx9plr1hQFZ3WphnmGW3HGj8opW
	wPnuhhuuyzmmPzh48SXOEHtXYXQMNoLY=
X-Gm-Gg: AZFdTZfrvq6G/2gFkIsE6TmjBZvbaoYxatixQ9oN8f2iVTt5MaaaUA5uUPVVN1WVfEe
	kiC+NNB6c6DUiXUNDFjf61AKsofmGGQadE9Mb1Ri9KzyoL4K1TAZ6dlWVr5ozNBazZL84hSWVE2
	dEvCXYdCHlYA1thcA9nyy6U7iJ/xWRsdwCNZvMca+vlEpRb13KB5KSSHr+3zYMU9B32D6E1V/aF
	CMeEmlZ0IclY/YELDb/zIlhIZmd4yuwiVLGrgBKaO0jINJM6ZVbk4QB+E74FTxWZY2kuJI8kWk8
	NvkeZ5TCIt9wtTizlPza2ppND0IrFFOwg6bLnn7IcKTQQQBXbomQfgTOrydn2Cq3adogxkuwHVF
	sjhSnrlJkpuhejy7+xgynxUWTAPFncURfbq2kdroonTPwVLqYYmYAf2TJAOn9XRNVHxqqkwmjeU
	nKP6TwaDLmGRji0AEUjnMvShfCYIiklKAgFaiFYToouEPueZomrmcOxRcvu2toIknAavw=
X-Received: by 2002:a05:6402:3646:b0:6d1:f290:a91a with SMTP id
 4fb4d7f45d1cf-6d2fef25e69mr2578802a12.10.1798014483929; Wed, 23 Dec 2026
 00:28:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Olivier Tanoh <olivier.tanoh19@gmail.com>
Date: Wed, 23 Dec 2026 09:27:52 +0100
X-Gm-Features: Aa3M54rdcfyrpl0-yk1li90BYFQjTHPi-3wkwA24P_HyuCtsUpTKz22Cg02cemw
Message-ID: <CAM49wQuG9Bj+zvCteoBRgmJFV=c_F7x+PNkUf44UC1jFJMz7pw@mail.gmail.com>
Subject: STTS22H temperature sensor: hwmon or IIO?
To: linux-hwmon@vger.kernel.org
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux@roeck-us.net, jic23@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Resending in plain text, the first version was rejected by the
list because of an HTML part. Sorry for the noise.

I plan to write a driver for the ST STTS22H, an I2C/SMBus
temperature sensor. It has no mainline support today, only an
out-of-tree IIO driver from ST. I have the hardware, so I can
test the driver and maintain it.

- accuracy: +/-0.5 C max (-10 to 60 C)
- high/low thresholds with an ALERT/INT pin
- one-shot mode (1.75 uA), or 1 to 200 Hz output data rate

ST lists wearables, smart home and HVAC as target applications.
However, the feature set looks closer to hwmon, like sht3x or
aht10.

I intend to go with hwmon. Any objection?

Thanks,
Olivier
