Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797177823;
	b=mlTg0eONctOV/3kYMhoi4KiTgFcWs1rYt6AbcivTisvkUnqYLsDUqtbjI4LeMUcNhJmj
	 os+uVVD5UVjUunN90W1aINWQEhJHQQ92m51ytxq/3Co9RIGnlMV2VOAZS39ZyRMLvAsk6
	 DELLGsTALfDh19jTUzIZnSuTZv18LS8A8MlPPyXUG1v3PffYBuYHT5wDm3b+0/0bv7Gla
	 ONF8BIxgkkjNsugOqYGji4wTDt5iDMX4ZooDPOxb4JcGk7Nm/IdEqNHrJTRvP99GPxwF4
	 TWHbsjxSpZuIazareHuCc/ShLsyN/1Qmd2njm5EzMRIyAk8IhdIxkW+53P5xu414U2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WS3aS4f4OrnMC+07Z0KAt3S3NVboiJ0QsyGRFki8YwU=;
	b=5jvFKGGqs5kwaZv5qujt9Hb+PZfALfmaKvmK1opukOXxxvhWwsmOk4bgAjtkgeWGdDBM
	 MXQiBjc8rMIaNY3JT+q8AYBvyVeAZU/60s371zJGi1mFgbrIgBmC4EyHctHhAGSyNBUKN
	 yvXpQuiAKtFEgnT+9RmvkbT3UEvWgNAjUg4ZhjHuKq0pqYphgrP2bLN0lS7XDeiYeYiQ4
	 +Yx0uW580jJKALZ0HJJ5uDuspwjcdxaN/IMSWyAJ4bmBRRA+1/kBMt3J5RXfRV9et3K6j
	 YHi4dcZwJHzMT7Cc3leAFq7O5SALZmgz4CViuncFKqGkYoR2BNGLckhckfDcfT8kfrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jT1N3fm0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B94D606A339
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B94D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jT1N3fm0
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3874cf36e63so3871733eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:03:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797177821; cv=none;
        d=google.com; s=arc-20260327;
        b=gVNgKfIqILOp0t/PP5NwgaPCj5asvIgsM+XAVVFLPPJ8SDA3FNJ01FirFN7QLRNfN8
         gwm70GClNKMHaUKWC4chGXov5fX6JRuXOnsiYzCX3bwGbLAWftVADy3/R2hE6pCJH9AO
         ZcUpv09BN7fOD1dnVyJkOPy9TxlyVyFpMxTSr/zeq685QN4so1pRrZ37gAuUYNB/PV+V
         cY81V6pPhLGCdOdZf2e6zBWk4z8TTF7WlBJsgUq/+qIrwQwS/k8d+cpAfKcM2iWP51gc
         TLZYA/JogwvYdO0DYorI4ixCInyQM/nBojdSLPD98ucwBN871gMw4qINdeyDJXZ1LYiu
         WezA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WS3aS4f4OrnMC+07Z0KAt3S3NVboiJ0QsyGRFki8YwU=;
        fh=qIH91xFzyWJL5GNytwBkK3NCGF3IFpy8fQe5GestJOU=;
        b=i1pveF/kEl8JFvnKsuzlnqJhAmTtgQzYj17SF9YSSB4gUDjY8qxLyHpaGK+wrvL2ZF
         oaCmRQkXbdF7VmSn53nSFmULIQ0y4wM3IWtRrsGgImKGu+BacfUdVN5UUfKHyh7T44kJ
         bpd5rO9nqh37rYWlTDEAKDW8ciF+U/UOev6uGPqqBduRyP+xRFKnFk6tN6NPorBCdova
         JVai7gvBbZ4kztNy6U1ZP8308aZitw1Qme9krLTnAsVxqVxKjWrLVMynNU6buzIebuWs
         68Ga+edulRpY3HdqkmSoKcps/HNiauhaAVEDnv0XfTcgHOqpYyBzPnVSZqODmGzcvVyi
         N/Gw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797177821; x=1797782621; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WS3aS4f4OrnMC+07Z0KAt3S3NVboiJ0QsyGRFki8YwU=;
        b=jT1N3fm0IVSYHcjsrJF3GUN3s64FN7uytBXKkeb1OVyl4BQrcdISEjDHcQE3wmXIe0
         bJsnRbg6BUMp+Zg+LI/nUqcVdUCf3I2vZyXfMMbL2GnAP7tCAiBuewlC8KC9v1oxC+kB
         5oUFdKtNSy2+wjSMXYEqrRZijkL7J6o1cp80PDm2MekBsisFzoZDrVlVtF1+TD6ThQ7h
         pB8M8mEVF2eqZt5PdzLIZat9wkUrAW7Hs9l4qhZq623ULhNy0PXRBaF1OPhcDf/haG7C
         9U3kpyMoBf5DXWNgsdXX5KzJAcNDdHgBEQkYMlgQ0/mulMDUOSQzH41ZjRCQf9X5+b8c
         AGTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797177821; x=1797782621;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WS3aS4f4OrnMC+07Z0KAt3S3NVboiJ0QsyGRFki8YwU=;
        b=RbjO1Y1a+YI08P9kqQgCybIXhXfhKseYWWYvCXwRQY97kg5/l+6RSQwpY9iBWzen3G
         E6RNcMP5Anm5I6lzDOUcRjNptsaeJG3fy8vF0Xzfvm6IDfEMSf6HkocQr9O+9qhOqgrK
         gr0giudCuIh5VKHsMnjqoVV8nlQIF0Z2A047cLnYJhfexFubf3+qO2cGcVIs6BktW2Vz
         92/qXuOqNbWAHD3LCHHfZ0PXitGvdKozlKl08a9gwpXirh/OJfv97Ra9DNLk/6oMZgo7
         OwOJtSV/7GtQ54+5jk/5QWlYtNZwLQrvwfuWNcpoY7qr67I6vb1hs9NOtDTPr5JS/P27
         HV+g==
X-Forwarded-Encrypted: i=1; AL+hErHPSl4QdArcU98KG5KzslC13kGI0hs+KzUlExuTE1ZtXi6pELMf7LJLwPNM3Y8//tTRjaMnUSGUpmCR4EQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBRUApOiGRd3ZThkNDi9dLfg0bTo+9IiIhxvu1mQ4tvEjvD6wn
	2cBs1vxdwn7v6R6YkexARHYcA05e8njqfeBoAt6QL7fMQed9C+Nu8q5w8ozPZiHyC7EM8qRbyDs
	/mSJrPOe8B5IWcw+KWK3fWGyZyzeFLWo=
X-Gm-Gg: AZFdTZf20gd86yK3EiYYwbn6gEyHTWXdCXA4/1L84SXXLwFnx1O11y3J+WuaRmVJcKn
	/8UrUtfD70+F5XBuF08FabDVx3obPVJ0QsBusn+2Okmwsc9grwZeW/niSnV3ZBYzcnU1AkIinCU
	UFZY9Roa8P06Ohy6iAJN9GC1DRb6ApQQLgDLAvj/Q7cn7P7ZHy1s1r+E1jD6lUUGHb/K2oHGX6R
	DpzS4vksGyAfYKEXw11LVhTEt4nwZzgKMzOHkKAPhctLtvhTAILnWXBwZUB8S9PweoT4Cpo4WSK
	RqTFnUxk8A0Q2+Fp4o8IhRBEppOQL+rod+Af+UuVVxaT0h6uXlvlmg96XdVzm10Wq9JPsqhKVai
	TRML2UIWFe2iwj2UbdIy1IidR0pkPi6YW98eMyPADZASdxyxAIlxKjZazADtN5o0wrTEnqMc+/J
	lKFeHR5+DR/6CcOnz/qFmXdrCd5It1Nw==
X-Received: by 2002:a05:7300:5b83:b0:386:fbc1:95ca with SMTP id
 5a478bee46e88-389fc97a7c4mr4790697eec.33.1797177821212; Sun, 13 Dec 2026
 08:03:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213154802.5990-1-sidchintamaneni@gmail.com>
In-Reply-To: <20261213154802.5990-1-sidchintamaneni@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sun, 13 Dec 2026 18:03:30 +0200
X-Gm-Features: Aa3M54qNbxZ1ucP6yvXfG6Uo8QcdcEUzBW8ZW6O-IqYb5aung1P-QOeBKp7a2zA
Message-ID: <CAPVz0n0XiheJJ8w2xP2h10rFCrCW-0P1xFeebT5Rkky++CFk=w@mail.gmail.com>
Subject: Re: [PATCH] ARM: tegra: tegra114: add missing nvidia,sample-rate to
 the DFLL node
To: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Cc: Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mikko Perttunen <mperttunen@nvidia.com>, linux-tegra@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BD=D0=B4, 13 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 17:4=
8 Siddharth Chintamaneni
<sidchintamaneni@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> The nvidia,tegra124-dfll binding requires nvidia,sample-rate, and the
> clk-dfll driver fails probe with -EINVAL in dfll_fetch_common_params()
> if it is missing. The Tegra114 DFLL node in tegra114.dtsi omits this
> property, so any Tegra114 board DT that enables the DFLL without
> providing its own nvidia,sample-rate fails to probe it and gets no
> DFLL-backed CPU DVFS.
>
> Add nvidia,sample-rate =3D <12500> to tegra114.dtsi, matching
> tegra124.dtsi. Existing boards that already specify a board-specific
> value (such as tegra114-asus-tf701t.dts) continue to override it.
>
> Tested on a Microsoft Surface 2 (Tegra114) with the DFLL enabled in the
> board DT: clk-dfll probes, cpufreq-dt registers 17 OPPs, and the CPUs
> scale up to 1.9125 GHz.
>
> Fixes: 93ff9ffaf343 ("ARM: tegra: Add DFLL clock support for Tegra114")
> Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
> ---
>  arch/arm/boot/dts/nvidia/tegra114.dtsi | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/arch/arm/boot/dts/nvidia/tegra114.dtsi b/arch/arm/boot/dts/n=
vidia/tegra114.dtsi
> index a5958f3a965b2..74c35fa3a4187 100644
> --- a/arch/arm/boot/dts/nvidia/tegra114.dtsi
> +++ b/arch/arm/boot/dts/nvidia/tegra114.dtsi
> @@ -987,6 +987,7 @@ dfll: clock@70110000 {
>                 reset-names =3D "dvco";
>                 #clock-cells =3D <0>;
>                 clock-output-names =3D "dfllCPU_out";
> +               nvidia,sample-rate =3D <12500>;
>                 nvidia,droop-ctrl =3D <0x00000f00>;
>                 nvidia,force-mode =3D <1>;
>                 nvidia,cf =3D <10>;
> --
> 2.50.1 (Apple Git-155)
>

NAK, nvidia,sample-rate was now added deliberately since 12500 rate
may damage other Tegra114 devices if they do not overwrite it. See
here https://lore.kernel.org/lkml/12734451.O9o76ZdvQC@senjougahara/
