Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796484986;
	b=dr5hCue3FeUu9GvkYDpLA06clA2ICc3BmOIDo1VIN0TnFaY7H61V0J/stqmzm76CJv80
	 //qXWf2EC1msDBZYyUUKmIDxeQIjx3ZNCYUD/L5xb+QtnkU5BX9l3TrdeK6kezEfDyztY
	 bc4MD0nIZshn3hHzMkITU6vcdYC+uaQFCpG777qZt4q9F8lArGjSWeEZjtzhMqRqF/Ra9
	 0anUiljlq8jRgtu2CMPEWrdMCzdfyBvM6AZzA8Jn4qUXxtX4yz9K+d8L4uwNOXOQU1Wx6
	 Ivc7IS0wb6mQ0BYZvBYcR0WrFauc+47emrtLMB4UK+y5E8OD4PIJpO/VU8Gtu7y6NHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796484986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MX74/Y+WiXO5hir798WGlz7R7upG4d92AF8FE7nIYRY=;
	b=oWJpE9SWSpKAMpBYrb9aHOAW2k4iINUvm0T/rmKHEHsaOfsAqW4ULcPjk4piXGvQji19
	 KLIX37L+wCTZtYjboaRKllCh+B2XL4/uK7Y8X/wTglSYWpxPcAzfJ2u/yqq6Lgr+qpq6x
	 XhtcRI7zp+OWakdiiTWb1JXMkhorRGQ+RXasjWkYV2v1EYSR+wY5ayC6njRHKdHYq66iF
	 yI5EgySbcdHz9W6DMKJ9WDSznmOQ9Mx66e3IrIECY16qPBCpekd5P9XKVguz2LR9mT0M7
	 +t5enlU2Lm0yFAwdQNQ6pdT8gMP/FHaHTsfu63LQcJW8ZSaALKXT0DtYdz+rh7hT5Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mgcrea.io;
	spf=pass smtp.mailfrom=mg-crea.com;
	dkim=pass header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=HwuQrkTy;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E93B606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 15:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E93B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mgcrea.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mg-crea.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=HwuQrkTy
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so18232615e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 07:36:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mgcrea.io; s=google; t=1796484985; x=1797089785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MX74/Y+WiXO5hir798WGlz7R7upG4d92AF8FE7nIYRY=;
        b=HwuQrkTyNCEtAhR7cn6UsP6lcW/Vpn5o3hkc4h/6rlIpbm0V7OOzOc8oW4sLQBtt/N
         UsbRoMZZ5of/aa+QVTivXEiQ/553ikDS8cQGCCv2vq/FaeWn0ojncHE31eLvFP9gAZtB
         7fzmNmhpSIKnIz/F8pENU2rljEnKM4B6wLNZyKoQB3kDMBxA3Zg8RGhPFKPTCYdqHvBe
         gPpgTIojDP7KZYFc6k7GqP+Uloqc2/4E2LS9XBhrwcUDw4j8Wol55/C4sgWCMEvRLFCy
         RfEn/VKdsSwvXKRfZtZvTtqYetRJDRFOQFWiEeKw8J5tvpwqjkIPxlcr91pnAtYrTH8D
         KLeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796484985; x=1797089785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MX74/Y+WiXO5hir798WGlz7R7upG4d92AF8FE7nIYRY=;
        b=08SgtFKUnDjTbVRe35U1re+lpIeVIuOIJVPjbJs+1j8GGWypdimPIGS0YK5ftGzecf
         Fj2pq4XRohuTzfBcp3RxDQnnl+ed7iIcodCiotulu7um+/lRraxqLm7yCQ1oPBNZ163p
         DHuol7Z1EnC1nXor5xbRdKMC7KLWretZUkU2oFQMK3SnTSPbvQaImwdUZkiuoGlGgBQS
         S3ERDMLXkv8d6AwZAHdYl/24Bj1u2uunrPE+FTldf4AO3cIa6g4Am8nypQHoTvEyM+L+
         Kixi6KBXWB6cB6wk5kBCHsW1bDksD88OWoaEUUnLxnikl85IZj2S2AxURXPfUPTrq+2f
         BuTg==
X-Forwarded-Encrypted: i=1; AL+hErEjKoDlx2CXNtQAUt/bOQ2eE+bhLTF6HGHtRVQeh6q6o6+OcUggO4oNHtnlG476Ykpdngvr+bzJIdB0sSE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gEVcL0J1Y8jR7bjR+pee12N29Uv2oJd8urXVEajD7aLXFvapS
	h6J34wVGo+FaS2BVWkiWu/BouE9/Z6gJz2Gjyud+zXcoLaUR6jZfczO8G78bIJpx09kEhLx21Wb
	g5p27
X-Gm-Gg: AZFdTZfQR3NuZlSZmZLAD+TLLiC5AS+ytyt8mckhfDsTIobIw3NcxBxnJp8+72wqQlQ
	G63WwQNXLvenxxbipJQrTpjoRYx3KeifAL1oa/zokqnB6n2H+mZN42X32wvyP0fDmBbcSh+9iT8
	pe/uz9zWfSFe/I5AFHpOtYzQoVcjy77Kw6TFxhTAqA9mF4G/y2Xweo5O5/WdxJ/svKtuAoVsfx4
	t0stlarf+I7tHFWDOws6mLxBF1eAM+543Ykge+BQ0GNYsbgDIgwmU5W2nnRdROlhj2J1cT2xtYN
	vvE8Kal+W7zGuvhE/GN7bHfKmeTuibkWXfTBTSBn12mElZ0yrhNARCB5gTDKK65w6VCblLZuoSR
	c5No+opBeOQjwgk5/kys7LXyex59NDe4ym4ArdJi0/ch/CVB68lLIylqES7lJpldBEn9Fy5LREg
	VMuyHhlVYLRC4xCICB+A4n8nMQTH1SvAqYdN9eBBVllVDx10y4vvqVsqD0/cPJ0AUxXIxlFEcNA
	RKu3igcfK9tDRXJr1jVQbXVYVDktHYBH5qHERMzhDCxKs22FZ+6gENbvynPgx3zXMZCuHudE/we
	oyif8Z6tFEtuAVohM7A+s7ktCZcmolHFyqgb1Vw/zmDoRuN9S3uymQl1wkuqhpib8rMDvYy1zvc
	3VqNAcJhS
X-Received: by 2002:a05:600c:474e:b0:4bb:69b2:d3df with SMTP id 5b1f17b1804b1-4bbeb8bef0bmr105033095e9.25.1796484984460;
        Sat, 05 Dec 2026 07:36:24 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:9d2:5a71:74aa:cda5:f023:2fa8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm244108185e9.15.2026.12.05.07.36.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 07:36:23 -0800 (PST)
From: Olivier Louvignes <olivier@mgcrea.io>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/7] mfd: axp20x: Add support for the AXP2101
Date: Sat,  5 Dec 2026 16:35:07 +0100
Message-ID: <20261205153507.13527-1-olivier@mgcrea.io>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <CAGb2v66t9kHLNdp4PkOrtVWr0qWF_PU_5TPUL7+06MhRRjun-A@mail.gmail.com>
References: <20261115171150.64431-1-olivier@mgcrea.io> <20261115171150.64431-3-olivier@mgcrea.io> <CAGb2v66t9kHLNdp4PkOrtVWr0qWF_PU_5TPUL7+06MhRRjun-A@mail.gmail.com>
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

Hi Chen-Yu,

On Fri, Dec 04, 2026 at 12:57:10AM +0900, Chen-Yu Tsai wrote:
> So I actually found datasheets: https://github.com/eggfly/AXP2101
>
> And there are two variants, a linear charge and a SW charge. So
> first you need to say which variant you are targeting.

Thanks for finding them. The R1 has the linear charge one: register 0x86
(DCDC5's voltage, absent from the SW charge datasheet) holds its default
0x13 and reads back what is written to it. v3 targets that variant and
says so, in the cover letter and in this patch's commit message. The SW
charge variant has no DCDC5 and charges up to 1.5 A, so it would need
its own regulator and charger tables; it is not handled.

The whole series is now checked against the V1.0 datasheet. That also
fixed DLDO1's maximum (3.3 V, not 3.4 V) in the regulator patch, and
capped the termination and precharge currents at 200 mA in the battery
patch.

>> +       regmap_reg_range(AXP2101_IRQ0_EN, AXP2101_IRQ2_STATE),
>
> There are holes in this range.
[...]
> And this one. Please split them.

Split in v3, both of them and the others with holes.

> Missing AXP2101_COMM_CFG, AXP2101_GAUGE_RESET, AXP2101_WDT_CTRL, and
> AXP2101_SLEEP_WAKEUP.

Added.

> Please stick with one ordering for all the objects you add.
>
> Either it's between AXP8xx and AXP15060, or just before AXP717.

Between AXP8xx and AXP15060 for everything, in axp20x.h too.

>> +#define AXP2101_TTE_H                  0xa6
>> +#define AXP2101_TTF_L                  0xa9
>
> Datasheet does not have these registers.

Dropped, and DCDC_MODE_CTRL (0x87) with them, which isn't in the
datasheet either.

v3 follows.

Thanks,
Olivier
