Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798104056;
	b=oHUjHsnD+QbN6UdTtkN6wvlNBSeg7l4ig4ffQxYAeSmKyrmtX+/iDphEZCfUxozZgC2G
	 LGRy9Bzfc847NJqszI0fDIMbCIWui4tdJ0UOu1z4YNFZek5RVtw6fogV0Xr2e9cpY3t92
	 s0UBEwVWQ4UOn4kb/HaKcno3pEQBB8GUEfh4HW49QwR44hQ1RnJS0pQX8ipNAAjv2vWPW
	 f5wImXVLG/zQ1fHWy3j0xt09dxP665snS6m3ggGvLKj4Ba82fQbeBd9AU4cKJDwLVTURL
	 oICEDu39YCExntNAb2X3VuW7j8s63Fqji3DTPXM/sQ4joemeSHxly9m9ES7H7logmGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=QOg5/jXNWPQai/sPO2pk1LyjmCxGSmW4mFu9TCquNTA=;
	b=L0c6+APOYbpOAMvD9ONTdT9iO7j5EeScEOsYI2zA3SlC/SKSXY7+EHnlj8TbK14cuxac
	 oxubkxUlqN0eyiJha/tNtcsr3W5Zlv32CYH5ucllpiGFYVMwH/4S6Oj+M1T8ZuesKAK7/
	 56iiUAS/sGsXk3b90V8DlUEzw/XX0d1Ii2cF/hAfYZsOrrtisZGBOZ3T9eemN2Oj+LJf/
	 Ej3zhOD49bgmRKin8pREKKXd4Gj5Sf/qSzoB5AKNFS8Am7K4Q5DaRFNZ/3hKjB2LCmBlx
	 uChreFS3n1rZgqAws6/xXZ3UC9dC5LwyZwZYAKB80UxiEdVb3HsjIds88uyCR+mnsnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YVm7TDrU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8107606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8107606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YVm7TDrU
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9265cc57429so2672186d6.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:20:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798104055; cv=none;
        d=google.com; s=arc-20260327;
        b=K8R3ebSlomof67RpVRJO6pTPH+Gnbbr5yOQEQs1WvvcUaX0/gaJIIwxp4bCZV5Y7Gm
         eD+gBoPKRvBGX7bFQ27omfO4KGiGq5X9maEMj49qS36N6F13NzqzlxubJ61RQvQHg1I8
         GWhWngQ8c6lgKIMESFhNc9kMDMGMDakFqrqeAj2cVVmr79NkC6v965tVXMGFPfu8uhsK
         rpLhvQ+svaewnEFLpTE+pbmpmps7OGXyGPdgtPlyA0IAz7GVRAcM9cc+l7qYv/svqXxt
         uI8HYQTB79B6fcHG6zgvBmbI6LrTDRgwZKJtuq4rRZSkTPOmvmrrMLpbkTNnG0iZoNFb
         F0yA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QOg5/jXNWPQai/sPO2pk1LyjmCxGSmW4mFu9TCquNTA=;
        fh=CTaLi84bbCCu0dZoVMq01fQdbp3evX0ZeU7C6O+IR0g=;
        b=XpueQrWLkR9QR9woaLeQPZoprS49hxXITcPTwD+k93k1/O52Eezc7Ma9W367gxtOLO
         m/dNvN5xkRZqZBjbclJnxhvN+o2Hzj4JwmEZQSw1JaHFxjsks4czpBnGYJ6PPqM1CKvN
         IEY/vqHJPTR8E/zUnIZc4FBytP17yE1NDbrUsfQedkmDkUuBtU2qhNVuIZbeRBL3Jth0
         n2OgTR3wPo/PBJa6PQidRxZcXE+N6lcrQxcYdgt+87ANRelP1pHCeDiL4933lav1nAXE
         uOCAN8HkGQNTULYacQAS2M73KSO+lW80UM/x3T9zDWwnM7vOouf/k91azAMjwaVb2tC1
         rjLg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104055; x=1798708855; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QOg5/jXNWPQai/sPO2pk1LyjmCxGSmW4mFu9TCquNTA=;
        b=YVm7TDrUxL6OobaFWEK4ZeBzz+4VHmFxiZkzrTAEfYSJ9IpJDPXqZmqOl1oLC80upt
         6CFmwNHzmk76ugGMvWYlJGBjaoZkWgGZzpwWVzqdZvEEJArAECZAM97EFfrTPdQUV8y2
         bZtSn8OSz3LVOr3rbsK+la32NSmmgduQHB3V/xMWrRc2n1puPMpvxHtJdoG0NcNHoVxz
         XvXWGTO17YR+Hl02MKJKEerhM35t636IWamohygqwhpdKZLg6IRLBG1yaFf/LOJ0E1KR
         YwnEpKB5+B917JT6wgbALBUCWR+qohGCz2y2JssU5+zPyd1M4Zhbd/geQtqFdkzlBvb+
         FCHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104055; x=1798708855;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QOg5/jXNWPQai/sPO2pk1LyjmCxGSmW4mFu9TCquNTA=;
        b=YP/26v/wsleKeAh7TaHNgsayw+6WkYFM5u+8LOySjz3LG0chn1pinFaYmPz9HDEGWS
         jhB3kimAsqHgSn9WiiQAbEOwEUfO5nsdtKLDqUt7oUCYiIpTlDDPUb1QOthumV9HfFlQ
         136nvGu2tJseQQ/BvMCotgLvT6Vi7bXHxC6Lt630OnLIcJYGMJ+UZ69THKPCBYDLIDsO
         IxGD/2HLxBiN3DqQwy+oB77KXYXyHgAa+/JQYudgJZTatk6dACIP1D0zLi9eS1OrvPVX
         B8vBJIRwva9sRrZ6VsDG3hjorPeLORuhz7O/rF261Xc+/ppn6kvl0C2upA4KSEWVYni2
         YqLQ==
X-Gm-Message-State: AB4q+uH41I3YSyd/nZr15mJvMvfX1IxUt8hmHgKt/G2WpmANvcfIord7
	1WQ3Q3UQ2UCuDqG5vkqvXMY5OEnIBUnXYTTdouESyUkDmk/MbLF8POTtvdDjDuNpxOkSgf2INPy
	LXW0gAjoPf5R6eSzIv5+HkjXeQI0ro9YA2EpE
X-Gm-Gg: AZFdTZcDjSHB11MH1Q2aC5rYqWEAHYLjOhZPWaei9zjqq3mvMNdVpU7Ol2H95jzccqk
	VU9FTcnSFi6lDblTdC+VvWb44vQTB9xlDtidrpQhcO+mF/jCY2UlLBqHMB6bbgaW3YhdWqwHjR+
	th25LUP3aWWd0sn7c+9h0Vzo7iUZSeAgbUDlO1ib1oOP07kbhEWS5TuDZAK0XN1+0N4J2kNikZv
	YH5fZ+5it7NRSwqD7XWWHnx/60fMjeCo3IdnxsNwCtl3vuLLRmwJktIVpzfREdaWETF102HsQMM
	A1xisoKTX++yu7U5dQdwflgLaVJ86ssqroBe8KB0WUxIrj05s3NxAYfJMqicHMFzBudHTDl8zqh
	Hh2g5DGTjgjG8DDP/DpcbNIKK/QQIiHaINpKmcnAQrmUAX4sJQ+CXrmzw5bf8iqbM61j6V4dSpe
	8/oGNx
X-Received: by 2002:ad4:5f4c:0:b0:924:9f1e:1438 with SMTP id
 6a1803df08f44-9249fc97e40mr145740616d6.21.1798104054829; Thu, 24 Dec 2026
 01:20:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210091813.2572606-1-a0282524688@gmail.com>
 <20261217105029.GT87716@kernel.org> <20261217105118.GU87716@kernel.org>
In-Reply-To: <20261217105118.GU87716@kernel.org>
From: Ming Yu <a0282524688@gmail.com>
Date: Thu, 24 Dec 2026 17:20:43 +0800
X-Gm-Features: Aa3M54qoNQpMjnTv5DkQADqX5LzCqikFs9R4AoUeVhl2JA_r_Aw_2dolDnSzdCw
Message-ID: <CAOoeyxVahPqMzELi7bsRF6nayhyvmiv6Kp64rdkHV71Xkt=w1Q@mail.gmail.com>
Subject: Re: [PATCH v11 00/13] mfd: nct6694: Refactor transport layer and add
 HIF (eSPI) support
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lee,

Sorry for missing mfd@lists.linux.dev, I will Cc it on v12.

I have replied to each Sashiko report in its thread. In short:

 - 1/13, 10/13, 11/13 and 13/13: most reports are valid and are fixed
   in v12.

 - 11/13: the devm_regmap_init() report no longer applies once regmap
   debugfs cannot reach the bus, so no change is planned.

 - 13/13: CAN_NCT6694 still depends on USB through its Kconfig menu.
   I will move it in a separate patch to linux-can. The multi-IO-APIC
   SIRQ case cannot occur with a valid ACPI description, so I only
   reject hwirq 0.

Best regards,
Ming

Lee Jones <lee@kernel.org> =E6=96=BC 2026=E5=B9=B412=E6=9C=8817=E6=97=A5=E9=
=80=B1=E5=9B=9B =E4=B8=8B=E5=8D=886:51=E5=AF=AB=E9=81=93=EF=BC=9A
>
> On Thu, 17 Dec 2026, Lee Jones wrote:
>
> > On Thu, 10 Dec 2026, a0282524688@gmail.com wrote:
> >
> > > From: Ming Yu <a0282524688@gmail.com>
> > >
> > > The Nuvoton NCT6694 is a peripheral expander that provides GPIO, I2C,
> > > CAN-FD, Watchdog, HWMON, PWM, and RTC sub-devices. Currently, the
> > > driver only supports USB as the host transport interface.
> >
> > Please at least respond to all of the Sashiko review comments.
>
> Also you missed the MFD mailing list.
>
> Please make sure you Cc it on the next version.
>
> --
> Lee Jones
