Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796256485;
	b=YGLRuhUm0gQeGPjMZZbS/UloNUr1tqJyX5yXvQ7l2Y4pSH9lLmwj7cTkm6ddASGbjOe+
	 C9UozggYyovGEEFzSX/kkv6q2iVA8EZLCHJgzDGtfIJdmOOqSE5Axc2fY57JSpwwbReao
	 yXUsn90Y50tAQgT89dvSUFzsCtushiIXsgcofTU38bOY4q0Oe8nSD0TreCMfKcwyulZQc
	 Sgo16tuCtFqYtV7SSWVGizHfVCrWWZm6XjxTNVEE3LVM5XrJ450MckxHUmHcKEXTPGKlb
	 S2hanPIyh3Gv4IyhsRPyKCMsX2ABdh3GIMG+JNoF4L2BxV5vjgLu/3y4WygDhpwQcyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=UJN83YR2ErvZSLVsgt9+gTbEFxDl6qAurhH17MuRJ/U=;
	b=MWdnF15VsIl7qeUDoQwI3QL0bGepzKIRdwGmDdEG9nZlM0hVj5c1/y9pUykze9cFNvW0
	 BxitV5556xUa3jfIb05L6OCxv2aS/g3F8XusMysKLyb0DN9nsA4fXXXtbss8419bnF0Is
	 O60Nru2C4Yd9GYreyZuUm3yaoST4aAwB/Ig57yV1wqKKXyd+MT2ab8MH9f+JHWd2gNImF
	 Jg+Fym+rHLXCv/k5fBHUCQXCvtiMiMhQ9wduZ0YNKDzsJQiWdZflBtc7uTtwe35oJxuHz
	 L2ojZ+Cv7fyJYsxMWrRJh+4pzO8gRq7gMcnaHX/RVfhcsefmyVQ6yM8V1gGQUsxRtCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dpi8xDwq;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E26AC606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 00:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E26AC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dpi8xDwq
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so2739338a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 16:08:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796256484; x=1796861284; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UJN83YR2ErvZSLVsgt9+gTbEFxDl6qAurhH17MuRJ/U=;
        b=dpi8xDwqQFGung0jqzRf/74K+i3L4/HJRbQs/X/d1B5QwAWk0z+xYryX1mngMD0jZ0
         EVjMdM3XFYow/S35UTgfU9T092JdKPqcG88zPf+RjWacFc8nkfZZPg0W1Rdp+WlSTq3n
         8h5EJbeBNx+lkhzs3e+gn/875zrR2uCKoYC7IUEn4Gb8piID+WeXz4NLFmdYgp9zehdJ
         fG7fs9H/JpAXxa91DESSyrlxZXVSwHVzRrkqs5Npyb36F0iqORrKo4c67sy54jLV89L9
         7NqTBuydlQDiE0VnrB7OVJpEH39yOi1jR0T/3zWUIQ+tAMVnCKWfwnK6uNuVrZ7Mr5O2
         95xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796256484; x=1796861284;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UJN83YR2ErvZSLVsgt9+gTbEFxDl6qAurhH17MuRJ/U=;
        b=pWZVN/shOnleHV58hFri8iY8Dz4Sk+99wp6Ph0PUpv2eTJXuqk4kNsa2oz5UkgJ1nl
         7NwQit8cujgS18Ofh9NyTNkFuzwPFbB4e4ejc6tzkeLS5b1pij4RckZdSfV4Kp+FpCf0
         EDV6wslKHsGaGcIOLjzc+toUEx9PqqxnQA9U+y5Qwp5+GJlxPb6Aaeiz0wJhlrvTJJ3p
         +3jYkx5QHQ79mE0L64b6PI42omSV475oAScPUMO2A/8kn8rBFbQZy8733RLd9G4XI8a6
         mjTrY2wdJhaX28RhEOQB1QmgCnNiNzJXSJuxHIkGOITdajjY2K8FCo1JWLYMkr5LQx2+
         eLjA==
X-Forwarded-Encrypted: i=1; AL+hErHrNz4HvhlMmYNAtvcU712i5uR76IVYk/rpBblSyiPcdO6aBsKlD0FQnASrdWmfiegl1DHH6sO1k7j/c9c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9P4yS4Wz3XZIz/2xNduSXdGrCrBrt51wIKo+iS6orcybUTMlXX
	Rm2Yxf9piywyRyoHE30fzQBehz8Q184xw8mvZefIAd+QyEC9fyXVLTOteSUQHs5MUS8=
X-Gm-Gg: AZFdTZf/PPY+pEWoUGhaKCbqhZvSDEe/R7UOwRa9kgRN71DfDireNMajwn25nkbDWXC
	5IbvFvVWL4KFpeTdf2H0xmrj/Vdha3zZGMjyL/5nVtOhqfSKVmnZQ5XSEkYyzeXldeYoD3mJTZN
	DP6Io40peTPzCTvDnABlot3Tg9C+v9Ge42yBY/nOgtpJGdEWbSjKsMIMpX71JN0EINHA3AwuOnU
	moCQdyKoV142Ap+yyDb8VGgFXE0DKZWrkFex4Je0MUah5pDuBkY+B5g/XHRP+O8uDVbp5S8UkB0
	rKG59N7jGBGqKg+kWuB/TAzzf1zOFHruRucyK2klSftwr8m0tYh5WzCPjoX8VOD1p2pS86U2vU3
	7QIvShtSjL8YuS4J7ryFxVPYhDyTW3goNRK0lLz74VaLKc29muCBlucBX4aOWPdj7vctO1j26A4
	825fcGj5wGEZvTh/DsSQzTogtAKIDlJqrmQ4xldYGdUlt6r5oqNOgzKnt7Zi6W6oFL9mDciv43R
	RCDJLBx2adqKjHvZwXs1Ypf3Ohk0mW4cDNynQ7jeRRSM8FiwpMlQtj9vhJefBEILDjtv+P4QXzD
	MbguO/xdKnvWWFg7EQvU8mDm0g==
X-Received: by 2002:a17:90b:3f0f:b0:3b4:1b37:ac89 with SMTP id 98e67ed59e1d1-3b41c8ff71dmr60337486a91.34.1796256483985;
        Wed, 02 Dec 2026 16:08:03 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5c784e74esm1406921a91.6.2026.12.02.16.08.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:08:03 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Andreas Kemnade <andreas@kemnade.info>, 
 Aaro Koskinen <aaro.koskinen@iki.fi>, Roger Quadros <rogerq@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Yuho Choi <oss.patchbox@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, Pavel Machek <pavel@ucw.cz>, 
 linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261124151012.333306-2-oss.patchbox@gmail.com>
References: <20261124151012.333306-2-oss.patchbox@gmail.com>
Subject: Re: [PATCH] ARM: OMAP2+: Fix CPCAP node reference leaks
Message-Id: <179625648309.815688.504241279146903775.b4-ty@b4>
Date: Wed, 02 Dec 2026 16:08:03 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0


On Tue, 24 Nov 2026 15:10:06 +0000, Yuho Choi wrote:
> omap4_cpcap_init(), cpcap_late_init() and omap4_twl_init() call
> of_find_compatible_node() to check whether the device tree has a
> "motorola,cpcap" node. of_find_compatible_node() returns the node with
> its reference count raised, but the callers only test the returned
> pointer and never drop that reference.
> 
> Put the node right after the check.
> 
> [...]

Applied, thanks!

[1/1] ARM: OMAP2+: Fix CPCAP node reference leaks
      commit: 2e258945598d64477824ab81f510fb7e856da5fd

Best regards,
-- 
Kevin Hilman (TI) <khilman@baylibre.com>

