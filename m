Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882963;
	b=UIytYryIRdybjwPtOOPGL5O3MXhJ0irKVDb2aNPNzZdS2Kj8Qs/9HrHoSkydUHAtouOP
	 7svQ094nutgVU1bRK33b64FrvMNZiW5MxUbCgMqkvRKDtO8QWTaScsE+9AgMi1+o9Qf0K
	 nliohZx9i+ZSNPGhJ3CjGNnUmJk5b8Po1NgqH5Vak/ZAF8MrCwv9jXqGLRAH7xf8H0I2J
	 Kl7QSejzE2oG7Lp0NaPmaCBSak9z4i3JGULVGiV8LzOANUy+MSmry2HkQurTSEv8h4/Z0
	 UuoWBnzEtXm5f+O7yIUNBR9zFyOBjk+nNnX0nDpA67TJ4uJo0TCEBY3NFw5CRf7H5VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VjO4IyhSX1+afRHsHTiIkOnfUGvlg90IhBVTx6AGRVk=;
	b=LzmD0jgzdzCwK4uHX1mh3t7/J3GS/NgWlp1cukeWVZ7ONo7ge86Dlr4hIJ0BWSiM/TNK
	 5oDWcsVV9OKqdLha2MT0PomhQAZHC+ydTxgh5Qlmj1kkqseawiYACkjGeRJQ053Xdpkgd
	 uHnuc7T5kCCboIqfxM7j9P4UvR+DDQbptI8DpOkrd6ODaXnAMxpd2ECr+lgOzcrgRwQBH
	 yMCnSKshmTZ4JoZ+lNAOIaCNfgVZeneMsGYu2xglW6AFfYqGP7/67ogO+wu0tZDxDeZ3Q
	 qWGzHFrTvmNYEP4knpzeS9MKXy2oCh2quXNKIFEdcwgI1enJYyU2KD7nXBbIqQ87AIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JM8UOlnh;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8977606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8977606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JM8UOlnh
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b2f59de176so242985b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796882962; x=1797487762; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VjO4IyhSX1+afRHsHTiIkOnfUGvlg90IhBVTx6AGRVk=;
        b=JM8UOlnhCwnZlVVHN4Mnvc8NiPOREaED5wl6hFJi1mBa6eC+3QXE5AwmmRSI/UueBE
         iBeZWKF2fg/yq46xfjEGpF/xeLt8/Bb72XYAECY/yU4cLS+Dh0yiIvRzHcMaRad0AL7Z
         wdkPWr7wzua9t9i00F/Eyc9HWBVJp+ywsjb1JRvHSY6UKs+MqDu4t5TtRjRjGNz277S5
         g5Eb5UjmXJrcu3BHW7jtj+2jG0cEITvFTFsJO41rFQhTICrVxuxR2Ic7B3U6iJJUlFZZ
         o5GSoMqwDL8nYdjWSDBuKgHdOuSn9SUXiALOf9NtAJ0g63mSMQ7Gn+To/s/3HFuyQaSI
         OZEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882962; x=1797487762;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VjO4IyhSX1+afRHsHTiIkOnfUGvlg90IhBVTx6AGRVk=;
        b=LCGY3HZIf8/UY5KjGCTOWWUUIVbleNpBPaO2d+sDvxKrLFGE4ffI0f5zkkpsqVa5B3
         NXDNsESjLzdlkcVHPLuVomMctv8BSGO7LkvUyG/xHPJYqHD7WiOgmmu8j+AjlK5LlLRa
         +WNsZ/+bJ3xPljf562CNOoXQi2xay0ysB/vV9dkIGJia7iAQX4UJp+KsBNrULOOAKamv
         WDjEM4/5JOciWnyBPW34MO/d5+Q7+d6SO4PpCOhLWeRBDBm8qjr/euO8H8ew8P23rcZW
         lJdV8bQOS/aZYdkgmn6w5yEmLl8afVhz24knWsjSBeKBX4Rb1IzbfG5Be9B1CEt13yRd
         ZPOg==
X-Forwarded-Encrypted: i=1; AL+hErE1/iN9OnwTJ6zAwks48Tik6KXFRr1AR+rUKG5TbG8gfsz7Q2FxriQl/YHP2NivTu3SUqk6/oUkVoEEWhE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOVxug/K7bLdbIcT5v+LgZkFmfU4ADc3PabYuMvKDIFh+rrNl7
	577tmqXzB7aOanNVges+jVzIkmjcxflnisp0T9IwE1M8qRcM92czrKAo
X-Gm-Gg: AZFdTZekNUsyzvU1raMCTatDHs/se9LkScR3r1ksyH6myNnFHwGYknRmhGM/LaZV71M
	auKXzrDc+JBlErJD837rPKZRyq/8w786yawNaFwYC6Ubq4dsODZcd4MDe5s8m6pYckfDilQYZVH
	Nbv/Y4pa1A5sjVxPvQ062XyFNs4/Uv6dPAhYLc3eihx6eDxqDTrjvUBIPi1Ty1WtxxTdRetgqkb
	2iv2Eu+lttk1HQRlKO5yK/7j8wJmioAFFoMj9buNI4sdMEgc2jIxxcI3oCBWybo2BfdhMLo5b5F
	5nGHc5Si3wh53PpL6Oz/wdTd7ruxqlsl6b4/2bAvQO9aXXuqp/Z87ctM1qfMKlKPpiSJY2+THSX
	ad++fF84Guw1pMAdZDIqIzsrsfwAN90riVixXpZeRMVlLhG2X0oL2QenC+6kk+ZlcIBLzmgkYnr
	lXoBt9YZzmvZH2Slt8pZNP0vn2oHl6M6jIIjGtvMFUyInkMmHJKc+/fAojVKwPIDUsEO3qNqKXl
	UrEArfmSOsvnNV6RA0990LjbScJSONwto70CcwnGEq+ziPSorUlas2GE8bjLGz6xSSZuTvlSXeb
	foiMENQnaC19vfupddWIZZBjTU06CFDOsg==
X-Received: by 2002:a05:6a00:b43:b0:8b1:e8dc:c894 with SMTP id d2e1a72fcca58-8e4f718564emr5386945b3a.5.1796882962397;
        Wed, 09 Dec 2026 22:09:22 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f5ee83cbsm3035112b3a.0.2026.12.09.22.09.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:09:22 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: catalin.marinas@arm.com,
	will@kernel.org,
	palmer@dabbelt.com,
	pjw@kernel.org
Cc: Ping Li <leeonion.muyu@gmail.com>,
	cyan@meta.com,
	mark.rutland@arm.com,
	alex@ghiti.fr,
	emil.renner.berthing@canonical.com,
	masahiro@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] arm64,riscv: boot: emit standard LZ4 frame for Image.lz4
Date: Thu, 10 Dec 2026 14:09:16 +0800
Message-Id: <20261210060916.4190227-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261126030233.2546274-1-leeonion.muyu@gmail.com>
References: <20261126030233.2546274-1-leeonion.muyu@gmail.com>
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

Hi Catalin, Will, Palmer,

Gentle ping on this series. It would be good to know if there is
anything else you would like changed.

For reference, v2 carries a Reviewed-by from Yann Collet, the
author of LZ4, who verified the generated images with lz4
1.8.3, 1.9.3 and 1.11.1.

Thanks,
Ping
