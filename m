Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016826;
	b=meQYBDxmsoD07VxLw8RgAzr640uFRIb4vrGQ4pS/ZI3sH//rMrcoJLxDD5OcS0MnoWJv
	 +pDKG6gQ/jOE+oV31S0OEsXRnhKEid7+2Gb9KtO15xTXdxXrgmx+CxQ8Jzs7YBFVqUz8c
	 mr+MKdyGGRq5I4k1n0RWN2PfoPUnifkxdI0s3eGWgOzJVuEwoqs7CPze3i34ILJfBVnFh
	 g+NmBmpd+cZ/tE/MRaRw9DSPGFIWIYA2CtopkdbD+jAGxcj8fTfnXSYQtBL4hCe9vBKyd
	 6hLKH0Zmvom9s/UEqMU+yqlxaBrdXFBX2NETxeqtT9hDT/abYjWRSEJw5d2sLUoptcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:X-Rvlab-Draft:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=uKQQzqXqFSZnKCxECYzOlZecigBJ3Q20BVdk6EqGL3c=;
	b=LjsCuQnomF6eZnl60QymVETOQbdvhaKZKv+v+473vIiXMhK1wPMLnosNoUVw4ckiOAhi
	 Ij0o36/fgaR0mDqBX30IpAJ8FKA3i7ojVw5WRUro+a2GhkHgA1tbOwa6GcN75VLCuvVda
	 WqpXdD60NYiXYU6B9z+VZv4zMGX0y9Wlx06Magj17i9vsjPySg2KcSFaxw9iJ963MS/5N
	 ju/zvnV6COf/uLkLhLC3IxYaBjypc6cz4+Nv+/Iife18qInwlCNQHk8vIIAI4+9dLIive
	 Ox0n4MYuvha7lowBxAFOd7j/dr8UqPycNI0P5KHWyEZYQcwgJFsZrQ+d1gmEItbEeyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XXpNoSOL;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACFB5606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACFB5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XXpNoSOL
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso608817b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797016825; x=1797621625; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uKQQzqXqFSZnKCxECYzOlZecigBJ3Q20BVdk6EqGL3c=;
        b=XXpNoSOL7yXExosCD75elqI3kwF5FQU6mRakkcRGpwyH1sy6kgbXXVc44FWEcjeUsb
         DPLh+G2Xx6b7/yt2UeDPo+NeCryerc9/z8WhrOPTe84/C9d4Ub8nGluaWmzgKa0pC545
         aPErbdJFr32z81ucbblJeSXBfoFNvkh+WTAgJA/mob5C98Y5b+gyPnTJtjlv4LQJyF/2
         z1QsunnnBq9lEpCGzeJBjVxuNRyjZLl9cV4sJ1PY12e8JPtE82VcX2rk09TC62kd0lFT
         hcQ5iSH/INFgfDsdpCAHIvTqbE3YLFu4dkGc32hVplqCGaETYVhis1gt2S6x2FM0caC6
         fQjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016825; x=1797621625;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uKQQzqXqFSZnKCxECYzOlZecigBJ3Q20BVdk6EqGL3c=;
        b=l6pMMXHWYyZ4nys4yTCdycx5VkYS9KZFb9Aq4oiG47cYWoiaa39NevJ9hCVAJpdFEG
         d+RvQ4abifXWObV+6CIN7WO7+1hHQWdHaEa53HprpLUBNSMoB+3GwN/RXMjAlIMuBEqV
         V3CwoDIKv/z4aNTARY4Xb2Kn/yUscDwsDm9TXwCPQlVpdfsgKlODm+n3NjxBzXGKZzvf
         1i9XyUt4/hGaiO8ti+DdUm+nvz9DuJvdInvhiPAOL4MG2y07Qzfc2JNfVi9t41v7/baf
         awMIDY2gAH22w+zJU+oT4+j/MJFPajQ2hYZ0SF42/a9STBlNyfDLXDyD3fYCBCLZo/ar
         5Oog==
X-Forwarded-Encrypted: i=1; AL+hErEFIBWpFRoXV0nueVy0ekg8Z3/6y9RYlyzUAxa2Gt0IFC32GCJ8ieRu6Rln1Ls3pu4ahhZcS+yD6+ypYoc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdbKLZfq8Ccr0u4vke1Nm3bYShTSzTOiRhW9wRc2PPjiFWmJ8x
	MRE8weNoc/8Aud+KlZhNM0QD1hVsUrqX61NIP5NhN9x42DNXfOA2VnTvQQvF/B9lkQI=
X-Gm-Gg: AZFdTZcx5x2G0iPPxLQfubog1uHFwlIW5htpAfgmz+bNxFeOt4+9yHC8bj/xJfpUjAm
	v7ARYCCt9GVnm6/fxQeuTQa0nJdJ8z/ws4eFLqz7lx0/T6eYFfULGGugyWZA3/JknY4QLxWk5dj
	eaE6f/PclWS3wUhRUZIb6mtvpj0d16Pz7vJ0jijCc22WRHDDJOG5ijllZzt3WiURKp82l+y2Ir9
	r0Qjw8CBflUaehbuvxIA4j04k3Jo5MzIjZ2j0pLfJHHbWClP+PvSeci6svLqDVcb/xgKC2tEO4W
	A/UI79TjhTBxigpq9h+ia3j4XwPNTYnZZHV4wWaGGDklK05JpgRreEJr95cNA/TDNGqr5fq4hHO
	TPV4AHk5jDW+8GzXr5W3PexoHrziwAE6GDGLzgCzxfhbsn58Mvktw23pKNBJfaCrNlIdU+/marH
	0wAH0vdreObh0jX3xXfdSks0t3HlQML+hMBH1a2QBXQGSuxQicffQd92DBw4Z0p66V2A9NID/9N
	w9YDBOgmRDQAXTPJo7nVYlIc4J9WayIbBJgodGi8om+RVYnMxpvrSZEUBsQ5+HFIso0iDqAMqVH
	XFQ3wPx32czhHoQw0qymvJJ9rslyK737Q5if3saruvuOgfc=
X-Received: by 2002:a05:6a00:17a7:b0:8e0:bf84:7187 with SMTP id d2e1a72fcca58-8e93ccaea07mr203397b3a.9.1797016825044;
        Fri, 11 Dec 2026 11:20:25 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8e7f1f781bbsm2432774b3a.29.2026.12.11.11.20.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:20:24 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Owen O'Hehir <oo.hehir@gmail.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Emil Renner Berthing <kernel@esmil.dk>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Hal Feng <hal.feng@starfivetech.com>,
	"ziv.xu" <ziv.xu@starfivetech.com>,
	Conor Dooley <conor@kernel.org>,
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	E Shattow <e@freeshell.de>
Subject: Re: [PATCH v3 0/4] rtc: Add StarFive JH7110 RTC support
In-Reply-To: <20261109154501.63762-1-oo.hehir@gmail.com>
References: <20261109154501.63762-1-oo.hehir@gmail.com>
X-Rvlab-Draft: True
Date: Fri, 11 Dec 2026 11:20:24 -0800
Message-ID: <7h4icjmxon.fsf@baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Mon, 09 Nov 2026, Owen O'Hehir <oo.hehir@gmail.com> wrote:
> The JH7110 has an RTC in its always-on domain that mainline does not
> support. This series adds a binding, a driver, a MAINTAINERS entry and
> the SoC DT node.

[...]

> Known behaviour: the RTC loses about the length of a reboot across a
> warm reboot; the counter appears to stop during reset. After the
> StarFive vendor kernel the first boot found an invalid time.

FWIW, I see the invalid time too on a VisionFive 2 v1.2A after a cold
power-on (hwclock: RTC_RD_TIME: Invalid argument), so it doesn't seem
specific to the vendor kernel having run before.

Otherwise, on top of riscv for-next (v7.4-rc4-26) the RTC probes,
setting it from the system time reads back the same, it advances at
the expected rate over a few seconds, and a wakealarm can be set and
cleared.

Tested-by: Kevin Hilman <khilman@baylibre.com> # VisionFive 2 v1.2A

Kevin
