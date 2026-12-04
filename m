Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418164;
	b=RHQQoWxIzDm+SLeNiBl5C1E8uVIro5pw3LewM9xJcsTRV20+ICdfPfP9bR2T4+p9e5D6
	 6P0rPxgw/UkIjYZGKD7+qtBAZR4B1zYDjin5s/T1WkC8tm8H2AzTJNBY/Q8q7RQP03ubQ
	 eKMO/rZf0f9PwZf1d61x7cxrqZ7v62c9fz3M/plcHC2OYoYEjKXM6vRK3ReYJKpC3vIUj
	 MzYaQwNNTkqFX5PI9jUj43XYwKycBqFflnpw06vc6TRWRhKGQTUN9+9YQWL/De1eq0/vD
	 5Azxn3CA4GR8+lV1d4QJc7M1NNjR0Jz5oNRseBm+MIRl8x8stQMnDWpYAHQfcDsC4HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sow3NX2bFiPzDSP6Sq8egKNyAJkNKfe665JWVQKEUmI=;
	b=LDxP5Z/SvyXyQq5CjEVRKaZVQO4DLecg+Gs8KW4KwZjSySUKzwFkPF+Ll2dqGodBvNZY
	 +TmBaWSbDoKq+Pxu26IOQPfsMkHgeMaGP2G35YhaoSsJ95dH2ic9x1cA7FB5F1lc23Hom
	 7oZVs/ahhmy/0iQ8MIsi6dYZEELqUNkpf5yDWf0A3vGm2XtSoi0MKA+EjPYfYPhTgRSw7
	 84UgX5Eo8TZvp+ekSb93aG5fAOZv/HaLFYYKvlGN1YWOSfJtkAY/3tup2oSvy8qzRN14T
	 Rl8NhWmsvFb6ytV6WjQKpdjgEcM1AtqxCx+eM4Sgx/Mj5rivi21I9Bmqr3MmaDmQTHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NxOFgkK+;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A40F2606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A40F2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NxOFgkK+
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso1280989f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 13:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796418162; x=1797022962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sow3NX2bFiPzDSP6Sq8egKNyAJkNKfe665JWVQKEUmI=;
        b=NxOFgkK+NEOBbUIwZLPxU8PzOxttAjsSJFay5B2Xt9YxOC6Sr1monwLEXn0yPhTMfC
         cl1CZGSotgszUjWj4qDk9SdGfRrY5CD/vOTFvFPgqvq2kdCehY4t+5Vuvwz9aFAfY+w7
         qPTGTOIWgkRMWGV6QtjePfJXzZtThOMAirR/T7F/c7uWy/Huv5J2yc8JT7yox6B5EXYu
         xI3AyRBFgifzelZnJFFZmkLiCJxC3LFz/fGjV4xRak0X9VZY6ws+UMibPCBx5p8qSyKH
         fiQHzoXo1DUNv3THfmJb2CdYofFCaD6VHo/VtmTPZ6UHHkU69jtdxy1+7Efi9NMPU+hK
         dgGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418162; x=1797022962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sow3NX2bFiPzDSP6Sq8egKNyAJkNKfe665JWVQKEUmI=;
        b=iuXYfk8xWfG3CKhboHXywW7YCs4vS+a18r6hUQa11wyuNq//iFHaShooz3DXdaL+nO
         YPavfIPXCISXOcCmJkMBVDOVoJv9HooGi8jjIwbiJxJUttGYSP1CQHhQh/YrPMKRMQ5l
         8xCab0x4/aAYGx7zCjyeKBCbvc/5tjMfnlPcMNdpiS+QhS75xRKc3tL6ifD2Dw/VExlw
         zN9SJKFZ1B6lFFOQWICxWldobtSLWgfwra0Olf+8FFFLBjk3S1XUWaT6EhjfcNr/MojM
         X2OH5MIWGh6Esykgd5sg47ISkCDT/HgSB3Mvf7EEfWjQ9u5MykW9jLNwKceBLh5uO7RE
         50rQ==
X-Forwarded-Encrypted: i=1; AL+hErGfVOt4ZeQL/IiTdr7TorQsrxc33Cz85Cx4eae/g38og7trRTiqWd6iMRSTMNpdYrpn/woennDiF10vuIs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGH+tx77O9y89ajmpAIfUumPvbJan0uxqClt5NUqsoTUqXbfQqD
	ST9Cf1AGXZbG57WfXMF/AUSe1CNqFDdPE4T7NYYNnka7e0BM5l6/ZYFw
X-Gm-Gg: AZFdTZcuXBtYBrvxorznzdP5gDfWK2cwZ+9zYFi3t50m1L5KAC4XpEAQpBawXZlvFyF
	RJsd5+Ko1W8qpmx2mmRLJH7QB4GujtT0zZSlp92fUc7f68L7H5ALxWQDIfyL5XeehUhdSXg52jK
	uAVGCN+TUEAptuKWEWDzO2QBGkC/OH50ngWrlYkZYD+thigVmLpPJW9veY6tJJx5qor4kxe3phJ
	0U59A04cSRrVRrKkXKwBe4yOPvFU18oqp5k/S9cqKNCm6rBITJO4wiunZ1gSyb80iJ8KbqL42V5
	IWGDCQm0Nbyt05JJJ5irwUj+QgOwkJDsvi0vgJvNrBz2uNx6fHREXMX+kMAZ+YtetCxEEFKH8wa
	ei/M2H7V2HUgoYAMo0N+tRx5PmCrUxbnIebTXj90bnZU0xHOVRCkiU0EunBPOR3jkCq79LVKgAb
	eXxmb2nMx6geuTYnBljKAHDUwofk0DKzaeDTlXUNGhQkOEqqeVtCn4YXBrvZmzCyLl7dgNFvniS
	dqA2fPcGKPDxEyaw4yJFSgFKIahXAA7UnE+0FlU4fagl2uwg83WJm+ilOKGbdJqNWcKWF6sUOv+
	uFWxVzgZiACydPn/KEw821xdeUuL
X-Received: by 2002:a5d:5f8a:0:b0:4a9:3fba:5eef with SMTP id ffacd0b85a97d-4d1e974df14mr6412927f8f.24.1796418161963;
        Fri, 04 Dec 2026 13:02:41 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4d168a63852sm7225027f8f.0.2026.12.04.13.02.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:02:41 -0800 (PST)
From: Michael Zaidman <michael.zaidman@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Michael Zaidman <michael.zaidman@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Raman Varabets <kernel-linux-20260610-80b7ab08@raman.v1.sg>,
	Germain Hebert <germain.hebert@ca.abb.com>,
	Christina Quast <contact@christina-quast.de>,
	Rio Liu <rio@r26.me>,
	Bruno Giacomazzi <brunoceg1@gmail.com>,
	linux-input@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 03/16] HID: ft260: add GPIO support
Date: Fri,  4 Dec 2026 23:02:31 +0200
Message-ID: <20261204210233.11284-1-michael.zaidman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAD++jL=ztsS+czHukvjWCPTK2Sw__=MZxy7YRt0FMbdUOW6YoA@mail.gmail.com>
References: <CAD++jL=ztsS+czHukvjWCPTK2Sw__=MZxy7YRt0FMbdUOW6YoA@mail.gmail.com>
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

Hi Linus,

On Tue, Dec 01, 2026 at 10:12:25PM +0100, Linus Walleij wrote:
> > Documentation/driver-api/pin-control.rst describes no such interface.
>
> I mean literally what I say, that you should implement it,
> as opt-in, per-driver, in the pin control core. I could help, of
> course.

Thanks. I'll look into this as part of the MFD rework after this series
is merged. Your help will be very welcome then.

> > - Patch 3 adds the gpiochip without the four files. The gpiochip uses
> >   the pin functions that the chip reports at probe.
>
> Fair enough.
>
> > - The four files move to a separate patch at the end of the series,
> >   with an entry in Documentation/ABI/testing/. No other patch
> >   depends on it.
>
> I would NACK that patch, so I recommend not sending it.

Understood. v5 will not include that patch. Patch 3 adds the gpiochip
without the four files.

> You are advising the HID maintainers to merge a custom pin
> control ABI that the pin control maintainer is opposed to?

No, that was not my intention. Sorry if my wording gave that impression.

Thanks,
Michael
