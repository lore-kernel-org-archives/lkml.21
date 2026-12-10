Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914600;
	b=Qg4wb3sJ3B9zj9jlk8vb8cUYMb30Hvajx63ORLWp88qzqsNjdA3KuogRWr/ETskx322a
	 Z6KvzEaM/QIn/sKBYTQpNrgA427T97FDaiNI9rknYAT9ScuOBqslIYPWI/jUdVGrmn8o9
	 pR7kTfzBQYzT3I+RMuLCjBH0isXUlc7sqyg6guHBJFgZiLGtOtqaguFgYHwO8qzOU8zYw
	 XHIhFrImtiyF0dRDEVL9gisbTnDD2KPdKR8KOzwFO8SLZuhgdStI2SaoNwqHCV4ZOdAim
	 0gzCoQtUWQCDtTl/E9bPRs3PaLxWGS17zTl+ncELwL9RtAO7p1qJXVg8128PzNsHjvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=g13K3knLzipp4RTRl/GnEndSXKAcissHua2V88+JtOM=;
	b=ZzRjgpO49MatI8B7Hl00ar7iz9jYZkcFa+OIkLD+JEA8m0s5qw+4E1YlCU4v9r0XowZ2
	 URemLhFnp/a2idAWyMr8aMyLAQ4dPyyGpYyl8vZGHsbewZgz5Z22olczXjOmnq3kjxe4Z
	 BPd28bxuRLbUKZKnEcVuLPUsbexIVJWu/wypiFIoHq0OBZpDNXIpiIYRrFlaHxU0daVNg
	 CRB/GVeAEZN9QJoy6C8VWXxD9qLUDCgIVKZiSwPT8Fx1QeGZAV/cYAMHiBCAP99eVjjgT
	 9zqDvkZ9zeBF0EQ28IY9VxkvWa/G7R+N1d8D98pZyYPY/4/tK1TYkJjno5y/ZXbY4YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jmkrKIpn;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC7C8606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC7C8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jmkrKIpn
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so17555435e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796914598; x=1797519398; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g13K3knLzipp4RTRl/GnEndSXKAcissHua2V88+JtOM=;
        b=jmkrKIpn5hO++jQykzl/Nx8N1Nv6qfYa9Bef2mZMx9g4tu9UFhJndpp/zUJAW3OD3a
         mSEFZAibHwMLVzTe8HMDmOv+c/lA++9jK9uCQJzjRlv/VuTAcLS7ShIfrOX16iREcz2b
         JT4KqfHeTZ3g9hTNAtvKncibNviWVAqURkcBcsX0wVdw3i2aEdGBgGmiaAqoZhh57wL2
         nk36CEv1LoMxfu9LhAAB34tUCHZJKpkCr4huOWu1RLyLjXkJvIRR9YsG5d7ztcEWOzwn
         qUzwVzfR2KD3sGR4kijJCwWCeXgv8iYtbG8KPbvVC913n46S6u64MF12uNS1Rmotuor9
         Z0Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914598; x=1797519398;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g13K3knLzipp4RTRl/GnEndSXKAcissHua2V88+JtOM=;
        b=KG2fUJNLv3tr6Bc4V/OV9CB3LTcyU+SbwglnqATYjU7D5+6ICCkT+kn8qUsCFCPtgy
         FI1qBrYLHLf7HUw3/ECybjujPM/QtinpRXmQxfsqGfBimggOYXg02c25KL+jRIEmbNdg
         TigIYkyhYMj+SEFSildP37BIkG9zOcO+2v+yj2BGmFYXFZWbnLvdyXQl32U+vCml+Ktu
         Xy/u4/gUxEtcc9wzbFSw6dmarQoriD+iDNGEXjSii+Dmq2dfinkgtm7knkReEyq3WHFb
         ed+BNpfSbrnM1HbROpbCrBoM0AtnRemzBt+tNmYR2LMtQz/hlYPv+z+X97nDA8AIERFL
         g/3A==
X-Forwarded-Encrypted: i=1; AL+hErFamWeG5Xh8Kxc6bROvu9RneGbbvFXD+0bGYfgEvHglQstI3MTcFWI/FOqgpleMwMNx/jHvVM8A2I+VuIg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EPdVWaMygKMz22vZAsc8alJOvXIswk29xpN4kV6Ofe/7MpgjY
	fr132M9dPdu+34geuLPP7QbZ3vpVjiSaVQlhlKa56De4GsFFVVPOZQQ2rxiGii7CkjmVkgCSNox
	Okw8v8Ug=
X-Gm-Gg: AZFdTZcBWRjGRUBYi1ZOS+a4U1V/h3z8ZaXl5dued1WSdA8fmn4Avr10iTw2MWNm+Cu
	ocj/aihLKz2FaZ37lEC8JQ60JGVaYnUlqks/2Nk4h3Onh9qncP6ApIvyKzppDnTRTshjgDFZ9ow
	GWcsvNmAwTIvATJFhvmbF7UVqnUPIJ+kbvEkKFtDyzINSw6bgc88JJk3D/EN7/sJ1WQCLZFME+E
	XOT+l+LgAYcyo978CGj175KjFFfRnyGovKu92pPv7ceyziVsAMvJOhCklDQVMrDN2bFUe/fDYet
	NtoGwN4qCUQkY/bfM3JnUoYalwqJSHpNjcfBY6Yj6kWAuoIt9hsL2ttXROqTdR9ePU/kxwtGS4w
	XgOl+LctfMwvAAgUahP8rEf3PZ2OPj5YmxSS4CxHGI+NblHszDhqS0UKEBnBATO3AuMKQnKc5nB
	BlyLtW7mK4vXhKXO6if9tXOG9HMn8BHz1x8qHO2erM8/qpuUqPKFgLjIqx/GRpzQyj33+p2px+g
	ZH3JYxW0eg5dq7FpOmgUyahE1LRjMeEUXAaytpYJvinty/pO2kMqPD3wrrI2UXRb6wFxsODexeT
	L0fYLEIORZfzjg6rwhrr6WxAIJjWBHTMpWXtBB5TfuuoBfWC6y7Dc9/C0U5dbKwRnN6eTtS8nLy
	ZyO509FdWQG+yKFVSVlJEXRaPl5CIK3kdyv4Df9uvOBGI3onnpRD3uw7+og==
X-Received: by 2002:a05:600c:8119:b0:4bc:254f:5e1a with SMTP id 5b1f17b1804b1-4bc254f604dmr9136265e9.17.1796914598367;
        Thu, 10 Dec 2026 06:56:38 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02e30csm73291825e9.13.2026.12.10.06.56.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:56:37 -0800 (PST)
Date: Thu, 10 Dec 2026 15:56:36 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] Describe the Amlogic S7 clock controllers
Message-ID: <axq9PXZ3MC1KNUsA@macbook.tail959722.ts.net>
References: <20261123-upstream-s7-clk-dt-v1-0-95f46d67d8b4@baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261123-upstream-s7-clk-dt-v1-0-95f46d67d8b4@baylibre.com>

On Mon, Nov 23, 2026 at 10:20:44 +0100, Carlo Caione wrote:
> The S7 clocks come from the firmware, over SCMI, and from the PLL and
> peripherals clock controllers. Add the SCMI node and the two clock
> controllers to the S7 device tree.
> 
> This series depends on the S7 clock controllers series [1], which adds
> the bindings and clock IDs used here. Jerome applied it to clk-amlogic.
> 
> [1] https://lore.kernel.org/all/20261120-upstream-s7-clk-v2-0-856cece3b9f2@baylibre.com/

Hey Neil,
I'm going to push a V2 of this series because I need to fix something
that just came up while working on a platform derived from S7. So feel
free to skip this V1 and just go straight to V2 (submitting that right
away).

Cheers,

--
Carlo Caione
 
