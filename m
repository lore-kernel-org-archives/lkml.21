Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582281;
	b=nkdP+c6+LXbWz1lpgMNelpjL/WnuDYCztKFJfJgZ9tvFo2f4k8j36V7WGDxSM3W3BKl7
	 QTS9wqHfvael5UOxkN9SQPC8j/3atHlgUwou2kpXzWrdES3+o0jD3dovU6CjorJSZ9jlu
	 kGxQTVdOtC4z83j/gqchj9I4MMkR1y9R2nptH0nvd9OKJEkANMt/Wtg9I9/x/GzblBJiZ
	 3Vx0cT8bjHn4P3U+IBgmHem8oYP1V7nuhtJzqF/QLK9CBEZz00E64O1pDMnSjwGw6+eBx
	 Z/zrbFJ528olvJvP/qp4uBR4oTuYSCLL3KFSBLDoiBD2AvYsU5f1R1s32OpYCgYFT4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rtEYNOVmKe75vPFuvwso2EwmhA54rM6vskPvW7eLJtM=;
	b=RWNapBBy6DvsA8J1WHZ1yl4JCws9n+Ax9pyjyXFGQZWDkGOzie1mVkRrFzYrw3/1323f
	 dicAzKpoiifrze9t7ok+DD+unr4/PUiqDTU0BL2yirTgKukveAkYS+2bDRCHoaw6wuRuo
	 /8mjbQgTSpi/l1aMVUxWzLyp1cN7cVzYRgtNwF/0OwAKeVQq0zIty89u2pUDF9yd+I4Ur
	 I26CgVGDcrzzSN6dY8/KIjouOiigyX95y99JBnD+EDJsiXiPkuW2dN4wLpQhUTQsZjN+e
	 rtbZarYmRc3bvV/rVIjMp8RSzmcwe99iuJ0kWNmPFE5RdLJsvNScRd+w7S43vYZH4Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pardini.net;
	spf=pass smtp.mailfrom=pardini.net;
	dkim=pass header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=ByK+6OW5;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17639606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 18:38:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17639606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pardini.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pardini.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=ByK+6OW5
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55633f9a1dso8475666b.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:38:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pardini.net; s=google; t=1796582279; x=1797187079; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rtEYNOVmKe75vPFuvwso2EwmhA54rM6vskPvW7eLJtM=;
        b=ByK+6OW5lPtcwpwr3iTLEGg6Aw+rh2oCiCT5siFXDbqNn62qcU8OZyT1YQGufeqIEw
         TcaW3VUDsylkCPzCXm6+KZxu8zH0PdeWu88heQAF/7e743wvSi9XmcIxcPRjO0bWOdGU
         vU7MZUr6P9do0tpRq5KwVBgGjf19JG+nKYk2RHbiIL9Hbco2TQl4Nx1ronJRs24PSMA8
         8D+TM7JrADVjCm5W06kwVDCgPHRB3KKTzYyLxTx+y7qfkpws98CYpqjZlhWcYMUI47RQ
         QMXTncHMZ+3rcY7ZwKNDBjDOHYUIf3ZABNhUhKp30E6dwp1QKH4GvWDz02Au2HFJ4o6O
         hr3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796582279; x=1797187079;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rtEYNOVmKe75vPFuvwso2EwmhA54rM6vskPvW7eLJtM=;
        b=pFZSu8S+b1NJb6LaCLK1kxc/nt062vRo84Zs0w03uG5WsRJ9YL5eDj35DeehbSPT8g
         NGkeAz/aWMj5gv5AkoDD5pxprEjYOE2t4GdRntsu5xc0ay5ZLNqwRmCM4ZfNTlj1uXAH
         smfbVhpEOlByZN8O71Rg2Yo8kw38RjiPscP0sJH6YcnUMrFsW8i8JznXcn+oc1FIWj0C
         9+mE44EgnDX31EQhHSBeYkceL92JzAKEknPahTS+1ra82sJp4S7mzT/OcG/tAheUd6S3
         VC9BaQGYT8qiClt5jv39KwtWa/bKIUlwJOVbaj6g1D00vFECUZ/Q44Zqi1JeV09FBLKC
         w/ZQ==
X-Forwarded-Encrypted: i=1; AL+hErHMwDpJWSuSskr+RCOiMpS9B+vMD2yZ+xvSdV5bqAY+3oukrl68sKeJnQ6rSvzY+cdGI2ydG+XD1z4Nzdo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1PultURC0O7joHf+5ekhGcB5eSlsegwhJIHNCz1IWj1c4P21b
	CFkn+IuiWa/PCkVVhtRTaffJeZn/7ukzSl0i3EkFiQyOJkl98393f5Vm7MLiS/UoFA==
X-Gm-Gg: AZFdTZeL5KI5JXYmSO8AsVQw+kiCQlm8wcm7HbuG8sdBYsaK6r20bZAtuLWeKXES0ye
	BB9h2a0zRWnFvqW6FXcKZPLEBHXcmCYdhZyyvgkjMr09Yo71I5oMg4ktyiR2RMkZpRbZ6UWYWuT
	sZPsvr1LAlAT78h/Xe7cfCg53tGm53opVARgvCbWTR5Rj3EhDyGbibgkDxQ3wbt4ipNy/2rVaZc
	EcmnQXkMmyzst+t8+cg4EN0gaw3vOiaHkVijEToXoew1ByaaO6PxkZBJ6vckUfOZG1Gz3+WdNT1
	Z7HQ43xD2sfoj6jMVD3YdYWEv7kqvbltk98XWLLWBr2n7dqTG31N0ZQgx85ci+ukGND3JvDFX9t
	Us7kD1B6DVZwFkj9NWYQIY0vuXGgbpscEm17aKOnHR90TnwBGiDozJWXBdxARuXzynD4TtrTNuU
	zPHkA+Aevp+l5kP9ejTNfYcOpDUKHmFJrYRwFcJiwvU9/sqMwRuXzs4wVCjkzANH3EcTLsUlDzZ
	b+HwEE4FwLIzjGdYNA/sGBR8YNrcQQI8sJqWexxuuifsQ4jdVkTIs9lZiQIG5TZhlYxGzM03li2
	BLq6HlR/fmbl7NUI33iHRbpfe54snVd+9PAAP6fS91JnGcuGCFRWcFf7ToM+uK+Q8UeQ5ysxyYz
	gz56atRRR6qCQsyWxD2GgqbZhT9yj30stZKEpxO8OhL+MG4GWwJcmzZBux02IZu84xmsD/bYo
X-Received: by 2002:a17:906:3718:b0:c52:6301:f577 with SMTP id a640c23a62f3a-c526301f6cfmr353308166b.30.1796582279415;
        Sun, 06 Dec 2026 10:37:59 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:8c4:d1d9:9134:b015? (2a02-a466-4d7a-0-8c4-d1d9-9134-b015.fixed6.kpn.net. [2a02:a466:4d7a:0:8c4:d1d9:9134:b015])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380300sm357124366b.23.2026.12.06.10.37.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 10:37:58 -0800 (PST)
Message-ID: <b5671e2a-c7c5-41dc-9b17-3f2f4d784a9a@pardini.net>
Date: Sun, 6 Dec 2026 19:37:58 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] arm64: dts: rockchip: Add Mixtile Blade 3
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Kevin Zhuang <kevin.zhuang@focalcrest.com>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 06/12/2026 18:38, Ricardo Pardini via B4 Relay wrote:
> This series adds support for the Mixtile Blade 3, a single board
> computer based on the Rockchip RK3588. It's notable as it has
> two FUSB302, and a U.2 edge connector that, with a breakout board,
> allows for PCIe endpoint mode.
> [ ... ]
> Patch 4 adds an overlay for a board-to-board PCIe link through the U.2
> breakout board, with one board in endpoint mode (tested Gen3 x2 with
> pci-epf-test). CHECK_DTBS gives one warning for it, vpcie3v3-supply on
> pcie-ep, as for the ROCK 5B endpoint overlay: the driver uses the
> supply in both modes, but the endpoint binding lacks it. I might send a
> binding fix separately later if you all agree.

Actually, Rob has already sent it [1] and it's in linux-next.

Sashiko flagged it as I based on v7.4-rc5.

Thanks,
Ricardo

[1] https://lore.kernel.org/all/20261109184948.477095-1-robh@kernel.org/


