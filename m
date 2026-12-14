Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797212299;
	b=uKsssL0fHvCkXPDO4Rt+ySFcGO7hMaa3LSg5KUVTyLxk1N6/83QLC6ejv+JXbPc5usax
	 uBawnQesxRbuAgDNtrUz2xSo9V2tOvz4NwD37LOZ3BX45wMoZ9WjnUoG8bxMljmN+kJLJ
	 7Te/uqx7jnM59SZhiiGs9UI1zuqe+fOKZsFmaBMyouUqyMXMwEcikx7F+87gpPi55VH5s
	 O/edHHuj6+RBu/u3nk9kAX3S/ZN+061iGsbTFb0InUpOkhIjiClLjs/MddU4jdmvnqoPu
	 6Tr0Br/Svj2K0P5fWopWCaSESYZCdybzSFl1LCUkjkAZg7Fq3iugV2lYhAjA7ywz6zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=99t1PJQXsUEIDvNYlu+9dLeOV7kcbrp8gr1DjYwvj9I=;
	b=EzKqVvrcgcA25HfC5d/vvZrY0cOzO8AyT5f8IT1Bhv+D+B2MQKyoQfgOIU18kp1X8jxZ
	 yGVX9xBStr2/169m7YzKs6UnAkxY7k+w3b/ZtPaPeKbNev8VUCRhRy55UatLy5Ui4eM0W
	 hN/VwYj7sLIdYwYmkGFQ7hg6g1UR2qUlLko9AcVDZPAy3POHK1qvD37T/AqfUeLm7lI9I
	 9WOxnOpf0S1dRO7aMXVGfkCogr/JLJkJMemUdMgki79fya24ahJUkp2/TTmW0sK3Hegi1
	 h/atkqP5w5UzwS57fT/2sESGgMjBvP4SzK7IkqtmnJastfjVxwLuREJzNZqMv/m5KWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cUEW+j8z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA277606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA277606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cUEW+j8z
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55df91cf1e0so236821cf.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:38:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797212298; cv=none;
        d=google.com; s=arc-20260327;
        b=O4kTEC8rlP0WsOcYspUkFK3biTD7CEcHuqgmip2SRgwvaICopvsM6b+7l+9+z68xZl
         i9W5+PdHPwmGh49GRlQfMmTecZDi6N1RGPt7cRIHcrwpenI+Jy6NfPaqwrcevrkjjAw1
         3eC+qBKbYeVkoveop+IRw84bTs2xtsXP/lCkmEnWhiI5qvoEIpX6hKOI5f6jL8lqtRdc
         s2c7ttEhYn8fCSNwnM7P+i2/a9TsEPKXvlspKA8Seg2wdj3MSPbW7RobPvSl4sRCRKlg
         DOhNu/zmDs8EpjF9R80agLYWktxR626tuWg864eVdhcX13+MULesrvgyZmPBUtPamTg0
         kRZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=99t1PJQXsUEIDvNYlu+9dLeOV7kcbrp8gr1DjYwvj9I=;
        fh=X7zC1qWgfo+K9MaSfjq9p8xZb5RQbCGtSbllW9so6z0=;
        b=Rd+arNukjzkEO3nD4ZJivrcktsDIBn/7AQ2XKKOCSwWk8zInHCioUVwp5ZsZgfy44M
         eGrota0uBg+BZFZm6/AACr6EoaOAa1PN29q6XLH/WxnfRepsOdUb/A8ixcDVOeS1y+f0
         dTpk/OR4VjOJIG9mEL5QbzkuArDsJnUaGsRVcPbdEFsEoaOVUpQJnlYrFAncwxrMEuw4
         Gng5t8Kp++1X6kzV3jGRXhwG0WKqLELRuJWqzPyPx3JicCa8uvqyPWOdPV0ii/1ElLES
         F3Y80P7jbmWdj9t7SsOEz2T8fP4aeqgoeJ09wU6jFgmzsosB3gnVPq50y7vPxMWu8FWy
         Hk7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797212298; x=1797817098; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=99t1PJQXsUEIDvNYlu+9dLeOV7kcbrp8gr1DjYwvj9I=;
        b=cUEW+j8zgvPiURkTKCIuzDqdmrTq3J9qRm89kVZkRcgxxX4/4OlXIItidDhZ7yLIeW
         DxQn0atbc1t0yRtXtMvr9FOZ4+QiNnM5Z0YsHUo0djUNfJhZyYEndhB3AJJvMMmAMLAO
         mZ1vUxVt1TXULMEzY05siYxeT5LsbXZHnclW1x9Qgbqv8XmoLubakERmIjvUs8kvgDbB
         FSnqStr5yJTsxt/qRXjiorTeiFS3ZnterclqClFuGWjHue6FOcNlmTGbeZdQqLKVUG3z
         uk1nYZgdTuVvwi2FkV0ewYrwKpGznt5ynLkei6Zt8w7bnOYa1dvhDPpOyspgiAiLrdFL
         Qftg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797212298; x=1797817098;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=99t1PJQXsUEIDvNYlu+9dLeOV7kcbrp8gr1DjYwvj9I=;
        b=wTSWANqgr4KzyMsqtUlv/FHJ5LexHiIMoOO0ai75E5Y7inDKALHbTGLcIdKH16IfLS
         GImjkN4xcEnqAKezyWOODsCKr6uTulYjnRh5/wXJVTkq66v8U6ImvbLc2zhOci0WRfKX
         qG3jvvkjcYdhRvIxu7b/YmkmWX2p1uGSo/VimzFcUa7j4OEo59d7pDVKSUL/+8dH/5/a
         JsBAd6dnkCpUGryDKg+OTiNHeapHxhx+6pMRfg3Y1uM2AeMWBG7pjBdr6ePz/TOBI7Lo
         XOzWIRaVepVzxztD9iUy3W51VNnX1Fx3WHYAk2ZyzF7+TB3/IyvadOI/Rcx94oG4lzAw
         sCOw==
X-Forwarded-Encrypted: i=1; AL+hErE2kJEF14iEob71hNgarrW8vKU+tgAzMBTwQvisPRnfo6TE8xCOvwyWXDsaq4dYKZe2/IvlyW/Mrktq0mU=@vger.kernel.org
X-Gm-Message-State: APuU4Z94CASX+vFkIvzaoBqU8t8hi+SjlwB+KFtQyNQ667qn/y/Y/gzO
	AyMfLD3PAQv7mprznH7h38dtJWyR+V9ZlSBqzaxJHZtxxwD0Y/lcoOWcuLUmFF4PoERYzmo7lwl
	mlz5ryBt1HuppQN0Pt+1GrORIs+7LEj8kTyTVsyxw
X-Gm-Gg: AZFdTZeaq3mfs3w8vQKsN692irh5L2f/x1cWFn9CPiiQ3Wdm3iim6NXm4fJxW8kvmww
	13oEnr5flRVaJwOiV+B03G5chLYA3kGhGaKYdO7at5XqBwK82sklLas5ZZFXyUTTu6b6S4K6JvD
	5+sEiIewJPJAj90TrelP/PAoBRNIVx1VS/fVnHULqacwx+xiLkuWX0Ae3fMmSKqp5A2suV54H7U
	JHHZ214UbWVmn3uFX7pmRCLchumaFWU2uRjtfYQMkHUI4Ko3Z6scyOagfVxj0J+5JibZ1WjcM8M
	1tz8Clp8xpBO4ZS6fugfzi+q1guH8RNP/vvtLqd/PT4Is6BOB5YABCpKreXvzCq57a+H2E4Q6Ij
	xS072iq2Jeyz+0x+GRJgunFqgjR8outMLMCPopyeaAkGiCreyh3sYOeb8sKNVU6CEwDA51CT5w/
	N6cvQ=
X-Received: by 2002:a05:622a:1b24:b0:55e:36f3:8152 with SMTP id
 d75a77b69052e-55ea6d32195mr13386251cf.24.1797212297340; Sun, 13 Dec 2026
 17:38:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109080126.417161-1-irogers@google.com>
In-Reply-To: <20261109080126.417161-1-irogers@google.com>
From: Ian Rogers <irogers@google.com>
Date: Sun, 13 Dec 2026 17:38:06 -0800
X-Gm-Features: Aa3M54p_3x2lLWLch5P5DUE4ObeCzw6LOUMj0Iq51DSTQfguks3dA9Jbq2q7gG0
Message-ID: <CAP-5=fU8BcGXVUW3J-t+XSR8Yes9TOSopgxiHwnxQKABQgeH6A@mail.gmail.com>
Subject: Re: [PATCH v19 0/3] perf: Add Raspberry Pi AXI PMU driver
To: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Dom Cobley <popcornmix@gmail.com>, Uwe Kleine-Koenig <u.kleine-koenig@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, bcm-kernel-feedback-list@broadcom.com, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	devicetree@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rpi-kernel@lists.infradead.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 9, 2026 at 12:01=E2=80=AFAM Ian Rogers <irogers@google.com> wro=
te:
>
> Motivation & Background
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> Currently, Linux lacks a standard perf-API compatible driver for the
> Broadcom AXI bus-watcher performance monitor blocks on Raspberry Pi
> platforms (BCM2835, BCM2711, and BCM2712). Prior out-of-tree vendor
> solutions relied on custom debugfs nodes and ad-hoc kthreads, preventing
> integration with standard Linux perf tooling (`perf stat`, `perf list`,
> etc.).

Hi,

Friendly ping on this v19 series after five weeks:
https://lore.kernel.org/linux-perf-users/20261109080126.417161-1-irogers@go=
ogle.com/

Current status:
- Patch 1 (dt-bindings) has Rob Herring's Reviewed-by.
- All three patches passed Sashiko review with no issues.
- Dom Cobley tested v19 across BCM2837 (Pi 3B+), BCM2711 (Pi 4),
  BCM2712 C0 (Pi 5), and BCM2712 D0 (Pi 500) on the Raspberry Pi PR,
  and another contributor independently reproduced the v18 multiplexing
  timer starvation on BCM2712 D0 and verified the v19 fix restores the
  100 ms polling cadence:
  https://github.com/raspberrypi/linux/pull/7671

One note: looking at the list archives, Patch 2/3 (145 KB) did not make
it through linux-arm-kernel (likely due to lists.infradead.org's 100 KB
message limit), though it is archived on linux-perf-users/devicetree:
https://lore.kernel.org/linux-perf-users/20261109080126.417161-3-irogers@go=
ogle.com/

Thanks,
Ian
