Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316039;
	b=MpQTel/q6HZ9jLo7k8SqCLSxaikKfeE9QEpxX0rkXFnWgTG40MTOOvYp39T4grbQlchy
	 +ocOBQiqUXCpUuY2iLYxuHrsxdwxj1vhoeVHrp6IqKzX49pGxHCSOyME9hH4zzz4cQJLl
	 buVQT3L6O1Exd7akyB8DUcnkKIMOopvgav30g50yud+2fmJRaL6vtyLfyv/LiJK2x3fxV
	 qBF7Lzsux8YTPucWUD/OFdBVRGJCCu3cRZX7FSyAo66X9UoQtPRgOy2o+symsFaOM0pt9
	 NY6m/K2mxVZcrE17zTk0HM+GxuuspQC+KuQEqGyM78eixQh2xBBBA+WLB41GLTZKFXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s0KxolOL1x+4orDJkLc2YVOdMTF5IcW0pOky6giTkiQ=;
	b=BnY4clKCfqlCdUnOpIXugsOVfPDK+K1Z8lXxYAXG4cpBLg8hepyQSp6TgyamRPPrSK9H
	 kpU7++49ZKxCGIKbZsoRBeHAEN9gevN1Pv9y+UINBXrnFHlJqQ1Vqdr0cgFqHFs+CeKhC
	 LTpXVfj9RiF79gyJKmkCiYSGq6SviHMVoi9dVGZyyEY0Yemn1cdlxWvIFs9gUeNU3hpUj
	 1ry2zECHDSp9miZJ2SIm1Sn+oAjxiS5BZHU4bs7WGC9WIeaMFZAgtijuDos9XHVuG1ftD
	 99L96sT3qENOypokAm11OZA0jrpRkMyCC1wSpChIoYvC2Q7k6jGLK3xipAMudwIjJnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODdns4N5;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C34D8606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C34D8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODdns4N5
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f052ae3c86so502125ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796316038; x=1796920838; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s0KxolOL1x+4orDJkLc2YVOdMTF5IcW0pOky6giTkiQ=;
        b=ODdns4N5MdgqltAskElDK1zNue3ErzyFs0K6Xf5bpMC61Yj1g4quaT7aNhvR+H3FSR
         57PfU9PHJ2g9hJ193IKwaFC0B1XAHEFatjAtoCPEfisjBsOATGvOHXXyojOZMHhgWqCD
         2LzuvaUoDJN8ycKiMqlQ6X+lTPRnFZ0uSKoAMAvRgNne5juvt5Slh3IiiSR+ORGB8vJP
         VkwMgrk+G4E1w9m2R8X5/vdWdTmR5vMiOJNT+OE+A9Rifl1tn7shdmHOyk6bS39CuIZd
         cj9CSH5+mqvYMG4eeRguw2h5CUATTBuaz94pov4RqwvWH0cFyVnaPXS07LRMG48xpGcH
         v94g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316038; x=1796920838;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s0KxolOL1x+4orDJkLc2YVOdMTF5IcW0pOky6giTkiQ=;
        b=zvIRqmbqnxQUlGc+sZaAFVWBRyWQg/Eo1QsXicNCeHzNhSR1dHzrmgYuy5XV+QDnVZ
         kXKX7Y/BpvT/qh8TURp+Hx/XkDE4orlSNAsrXjgbjeQ9dB8FeK0MaAZePG40XmD1FY9y
         tUFw5LsXy6CKttx+0igSQQrSjdLSC9Ns/5wXSlrMFMs3ga5r6VCmbmhYCDcHlbHQ3Nzd
         N5UCFjQuP4q2wR5WBCIV8KRCmFNEG6gmzLq1eomcsfA9yeciIbPtUpHPPN7SF2I506si
         0dntylS90ZaWUD+V3kHl/W6KqzWScQxION5QqP1GjT+A7UW+OmYNRJaXKHjFQ0zDe+fJ
         ILew==
X-Forwarded-Encrypted: i=1; AL+hErFomgFC0zyZ8lqTW7+K2UIEsQpldHIPJyH+fGMTiioAl3dT+uRXZAt8FVHgCjYjLceggXT27M3rvbOq0JE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Q4iBhAtj0g679C1mkDerpZhqn54q0CpuqQKJi+1IlgdC6XUU1
	NM22RWUc8GPXSYPcC7wlRx7C43J/MraivK15HPvnnSVumhc05JwaT+bH
X-Gm-Gg: AZFdTZdkyI2LSieugFnEY0To34MtRv/FsJbrqVnJSCeprp1ICjtNYcBY86I/NUnMQ7r
	FP7dkRIOH4slr5fPi4b9aQporca1DgSMNVnb77zWPlezSVOqlNjMdZABrdq7zX8uIRhWX7ylOVI
	iCpgGbywwYD1M0QrAvf68QzoouuzupS7eA0Fp/FToOhK8kFh4ADgg4bHvpm46gOQetr49KAkG+6
	25mUyDZi50ILcB/yyCbs+Ag3zxtZRCDZiCoIHwXohUgF6Ly5pth8vQC5QGrNgo1mV6Vgm4gi7m7
	TQohxCHXaQXdi4ijPrV0zLoQJfGidS2TYerjqs7HEMV/ya1NxHSF9CUEH4F49gKWqQ5xyOgEJCW
	fAbYoWxV2eqcNcBEMWev67e7lsc8+b8ly0mVGxShjGOTVz0F8dFixY4C2Ntqh4FI9rfMdOF8BMg
	Kwucav/HyrYw+1s36LDysLSmv1ZuCMoBHh6LzQGv/nG8NvyJ2BqdRYrEx3rjmkjW89abUTXuIfM
	29USfNC/CYHPnogi/pQ0SCMN/KaTL3H1Jt+fZ8pIF95vd+8bxt1iW4TpTiSq3223zA9R3wD34PW
	KtexjXRnCQKhSqwuQ9LPvb+arAbXyMcpWPhLnCknRpIHrzYLhXU=
X-Received: by 2002:a17:902:d507:b0:2db:733c:fd1f with SMTP id d9443c01a7336-2f1a82eeafamr14229175ad.8.1796316037840;
        Thu, 03 Dec 2026 08:40:37 -0800 (PST)
Received: from G7XWH7K1F3 ([139.177.225.224])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f191464sm229475305ad.1.2026.12.03.08.40.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 08:40:37 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Brian Norris <briannorris@chromium.org>,
	Jeff Chen <chunfan.chen@gmail.com>,
	Jeff Chen <jeff.chen_1@nxp.com>,
	Francesco Dolcini <francesco@dolcini.it>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] wifi: mwifiex: validate event lengths before copying bodies
Date: Fri,  4 Dec 2026 00:40:14 +0800
Message-ID: <20261203164014.62652-1-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203031152.46546-1-pengpeng@iscas.ac.cn>
References: <20260731141600.2-mwifiex-v4-pengpeng@iscas.ac.cn> <20261121142254.99326-1-enderaoelyther@gmail.com> <20261203031152.46546-1-pengpeng@iscas.ac.cn>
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

Hi Pengpeng,

On Thu, Dec 03, 2026 at 03:11:52AM +0000, Pengpeng Hou wrote:
> Separate RXBA_SYNC fixes for mwifiex and nxpwifi make sense to me.
> Both mwifiex event handlers pass event_body with a length derived from
> event_skb, so changing the SDIO copy alone won't fix that mismatch.
>
> I won't resend v4 or duplicate your parser fixes. A transport-side v5
> would still need to preserve large events parsed from the skb and handle
> a rejected PCIe event without losing its receive buffer.

Sounds good, thanks for confirming.

I will prepare and send the standalone EVENT_RXBA_SYNC parser fixes for
mwifiex and nxpwifi separately so they can go in independently of your
transport validation work. Feel free to Cc me when you post v5 for the
SDIO clamping and PCIe receive buffer handling.

Thanks,
Zhao
