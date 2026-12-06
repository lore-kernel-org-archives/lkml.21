Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796536994;
	b=GYynGitKitxC7VZ4GEbMoU8Bualj0Tor1TjcqjKCWsc9kAWMlbZapjdHVkbfQC/yQ1OB
	 XKfo0084OlqohYmhtVhIK/VMTriNGO7wctzvm4bEabzQDRMNJV2EgU+85zm32qBE8TRwT
	 P6eydZ5/EQmtyLVnrd9Sr5fFASdPYGVqWEy/GaVx5eLzL8r4+tiSqQcBzYfwxdIh0OKwJ
	 1egOdsVCvkoSXGejrEwUQPFpSD8JHKRLoXYQkNdRxIxf+MlGDh+E2QjgcKlLgN+uXnzPd
	 0oWy7kG//ftr2azavyhAMB4ch4KUsBGA2DqMcuc8VTzSIPfesZgdZNX/UDoi6ozVT8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796536994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=9LR4gd/qSmEyrWL0VYOyZU32KfMMuTu2BRYAU7CqVHc=;
	b=z/xePxL+oKMcM4QPm97u3wtMplK/hx4IDlnsziKRdzroWPs3V818jjlUoF8MrnloOrNU
	 sqtlWYZZpAw4bNkIx5XCeEu+o6hoDbNGusqX/iDArRXWi99if6inr5RkpvbaW4XMlre2c
	 jqhVhln2ymqWG0M+JNDmOmdsf1kArSr4K34y86eRRKettxsqtAb5GkPmcx9JjNWrAuURT
	 cY2C+aumfOHXXNBGWSpeMipPJkofa1mSlVMvQrrDM7/SPP1lfTefzApo7BRT63Cw8CZTg
	 PfkxQm3k+IKzsTR0sr2/I2UajKsjwjJ87aacEtqbX9t007SPShxnjhwK+Y8ZgyZiN7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VDAV4Vo8;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C11C9606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 06:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C11C9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VDAV4Vo8
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5eaaa9b1591so1776650e0c.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 22:03:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796536993; x=1797141793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9LR4gd/qSmEyrWL0VYOyZU32KfMMuTu2BRYAU7CqVHc=;
        b=VDAV4Vo8VucmKytF4uWaaHeg2PY4sH7mTQBL6Skna+tONN7GmOdJ68LZbtXmsE1jlP
         scdzDZXqYh0vECRO9oTDnMkmpJW4YHrqRHy6Whb3FYENPGzVrfBCoAZJIcnxTJ9mOBgX
         2gyRvHNHLNEiCneWDjUSGCE91cW1coMaN4X8QWzK1SL7gvulothbA+OWxU9o5b4uXtsn
         aR74O9vJWXyyKQiQPf90/afOh28H134IgNeUVhgyyxBADrm19jBtROBskFvYiAucNIMb
         7w7UhBD4P5PNGzXUM3TSj7CRmf6IKkFQmt6QsvsWE+Hp5gDmca3mCi/kSqWe3DTWOFZf
         CNyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796536993; x=1797141793;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9LR4gd/qSmEyrWL0VYOyZU32KfMMuTu2BRYAU7CqVHc=;
        b=CNAHUQIj23+WQlt00zOkPAyP/cNLAls9azm8LDvlzbnJgC/EfVuL8PLnndYvStOt6i
         CZThhkjAV+RG2bHX5yzBjGCRxEhFF7THsgHFKPCOu3e/cXF336uipvFnUWyriM8nPkj0
         P5VB0/C8MXEDVGJH0BNUK969TgujNBXezCbpeepsvYxvV5x/U23LMXoideDT1uE8iqyn
         66pF943jBaxR80nkBRb4RGkCLJlgCcLu2KmtKfdWNNWOGktEwuaYVavPboUPJ6mP9Py4
         6pR6swEF0p48onFK6346olkWZrjd2RvlZWfQPSqyFyEC3kl5tjiErlBJotD95Nz2INf/
         f2lA==
X-Forwarded-Encrypted: i=1; AL+hErG/9zaNFctkUtNdoI1laVCpCJcOmFev/bpntppK4Ir5XX+Cq/oZqef6H4sZopbcNMNwViA2/W5Jt55pt0E=@vger.kernel.org
X-Gm-Message-State: AB4q+uG09QJRloTWIxqIY6oUH+ThmK//zx/trVIaZ4daiEKeFhc8ARaF
	oj3G3F5UOPlTobyzMUkQ7rMvU4g7nM80hOsgrEkUaHzA6axXWK92DpRV
X-Gm-Gg: AZFdTZdAnyDIZVtUhqUcEmoGjbzF+dDU/3QNz8+dutZ0rL8FcrFDwUuiud4kpevAD0j
	S5MWIlEM92RUg2OHTRik4Eev7juYK4AdhdJViIYkXXZ6lf12G1dlel/SfSvWoCM2jo66Ag+/0xW
	LYIylC9OgwynnmOpDreXOfuSgzgvYUWFZR/cOkDekOtynFCJ7rHWu0mKL50mMOnAq5dCMbdeTS4
	VMksVo/M31KP0MTZqhUFRDmp0CbT7InxBRS8LGzB4vfhv3vvwlNhdXYkhBgk/w14UxtLH0MxnFG
	buIQ6eZARQ3WiVFlXEqClQN0cIv5qO3hPMFk7qJwNScM4hXnUOr3j+JFzgpOXhgyzkkIpw00zhB
	XdsobYP/BUQ7LWCpI+m0g9YNZS3QGN7PUl5+Ic9lQ+dyQtK4wNdN/P5FFcJqRwPD6VIGmp4VTjf
	dbmn4whv9cT7u+pcQHuJ3kC0MATmwAMrxYuR+f9ZfNjqmBOJiXIa6TOKUBquj6H+qp993vVdHNd
	3F5wqLhssh24LRPmlIsYxE5qEADLpyHX0/oxtXucdcSMDcrsW1QtcQhy6dEYtCpLvWYnYOAsSrI
	2oAEevfYZ3cRCcO86ZffuHDrm08K9//U+fhy8aFxUWVefRqWcGH7hQhPxZ2ZC6mcl0Dpmgr3YM7
	PZWnkfA==
X-Received: by 2002:a05:6122:431a:b0:5f0:12b6:1d8e with SMTP id 71dfb90a1353d-5f01ce940e4mr5999029e0c.6.1796536992689;
        Sat, 05 Dec 2026 22:03:12 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f0354d5201sm538412e0c.16.2026.12.05.22.03.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:03:12 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: wens@kernel.org
Cc: andre.przywara@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Daniel Golle <daniel@makrotopia.org>,
	"Alastair D'Silva" <alastair@d-silva.org>
Subject: Re: [PATCH v7 5/5] arm64: dts: allwinner: add Radxa Cubie A7A board
Date: Sun,  6 Dec 2026 01:03:09 -0500
Message-ID: <20261205-a733-dt-v7-11-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAGb2v643D+5GhVyNSfXS94VLsOufM65--WSspg=RYsvgKMvUaQ@mail.gmail.com>
References: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com> <20261203-a733-cubie-a7s-dt-v7-5@gmail.com> <CAGb2v643D+5GhVyNSfXS94VLsOufM65--WSspg=RYsvgKMvUaQ@mail.gmail.com>
Content-Type: text/plain; charset="us-ascii"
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

> > +                       dcdc7 {
> > +                               /* Voltage set by DRAM init routine */
> > +                               regulator-name = "vcc-dram";
> > +                               regulator-min-microvolt = <1050000>;
> > +                               regulator-max-microvolt = <1100000>;
>
> This is vcc-dram on the SoC side and VDD2H on the LPDDR5 DRAM side.
> There's no given range for the SoC side, but for VDD2H it is 1.01 ~ 1.12V,
> and nominally at 1.05V.
>
> At least we should align the max with the other boards at 1.12V? Not sure
> why the bootloader is pushing it so hard though. If nothing else comes up
> I can fix it while applying.

Yes, please. 1.12 V matches the A7S, which uses 1.05-1.12 V for the
same VDD2H rail.

Enzo
