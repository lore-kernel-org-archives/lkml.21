Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796714659;
	b=nOriIEW00PQtS9dNvn61A2D79xihX5olQhqz0lW3MhYHaS3Q9SU5W9CJ11gG/ZK8+zN5
	 J/lcC0ZtmxGfQSOlE/oDTf1YxXT/hjzEYYsWfFzltcSvOTZjQCImAe44HxskUNc2DrCLg
	 33rY49iDEBfy6Q6zaNSFlrp+UPDrxaEA4v5UkcwMoB+jiKf4Gmtqk0i+WymPdDDzxzVde
	 VEz5CNKqkCkSV7J7b/2W5BIf9m0ePPVHVI24U49EF5+9fXQsg4te34+MLpsRwJ414Y7EY
	 X+ZVJl+nYH6btrnBpI/faHdM0vS/N30Velh9P/S0bTiHPX5o3urIDnrARkJ1/MixW6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C9SFMCOTvMYWipTupxeFW1SQoG9mSFaHSMKZJJ949Q4=;
	b=lw4OlHWRyoq9rkzjn0FCe8YsKQs+iOS3wQUZ2OgpH499C16Oixh33+sQRiuKiv8/KK7D
	 05VvtTGObdyczjrjcXSbQcurp1dERpNzLZ4qTq2JFiIURANa2g6L9WStT8WnYXiLFeD2F
	 igdv03Hy96/PNk7NEDvPO6uhjACba23bir2jBitL7sPj67cDgYyzvKycIazbHncfbD1wn
	 gPypfpAPWqcuYz/vkt0cMw5P1sbcLpSAECTGqTw0Beejwlr7wSkpM6I9d7KOyu1cDkuEQ
	 kjbglfJ/44o7MWMB3mFirccZ2VzoHgOYrB64RKfvcRPAlBOOXPaAZEBFIceupzvs7jQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFpsmkos;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DAAB606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 07:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DAAB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFpsmkos
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso33825177b3.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 23:24:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796714658; cv=none;
        d=google.com; s=arc-20260327;
        b=mCdT0IibEY+/gFPMkVt/DudfCFWV1HPbygUF0+92muMGt/Iv2B+ljuxHfZ4s/s0066
         qPKmW+vWSPkGVPPu6E3TrFy0VJEAkPbSt4R56m01u8UIg8rby+rVEMS//OH19Q83HhEc
         7OSs/d8iSPflnmXFr0PmWpsKB821HJGsHImBnZsCQd1GcOoaK0ILGk9cozwfcuQhV5U9
         B0Puh4qpJ/v6UDkNabxWwYhCdHu9nbFAjUkKahZYR4Ijyf1MPiqD0AFupnQUNDDm72GI
         LkFoyPujUXWiimQGzyMYToa2fKUN2d8OIOMx8UfDOf50NC0VZUIt+LVy8wO2mca0CHkZ
         l8Eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C9SFMCOTvMYWipTupxeFW1SQoG9mSFaHSMKZJJ949Q4=;
        fh=L1rTLZDPcCt+jafw7tZYe6HvCnc/uvrzCSfpQVovf+g=;
        b=jNfvOS8GMofHYX6w0ZbTsZw3rIIc43VmVHlvnZIYKRZzOf576ufZhSMrFhi6rmzy5v
         DQfE/MU/9nEvG+muLq9KGKo7JTXXZE9hzx0Ien9U7q5/X8ZPHabVTHo2oeFAlqAThM4Z
         hOjPjqChdoEmFTkgldqBqqeNROTdA/7xOw+JAnCzruBIN7Mucs3u9PNBetlJ9DLNubDa
         aITxqPNxjnag35XdZ1C8+eM2eucoetIZJpzIbTS95QBlDDwYvHSnn05C8PZYeL4WOcZH
         AN3XgFyHPq0o9evr4Sa04W8FwUIkmvi/3Bi/QfNactXeTJuG+vM9C5PJm5twvyaqe86z
         tzlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796714658; x=1797319458; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C9SFMCOTvMYWipTupxeFW1SQoG9mSFaHSMKZJJ949Q4=;
        b=aFpsmkos2Q7t6QgLKIF7SfMMGO9kH1U42er6MLHRR1XAr1C0zB5iv3+zytE/TuIH4o
         ntiuScZEQ0uppVsX/SnsukcQue6Wy5y+Z8xh2grLAbJa7KxAVP8vaag5eAm95izdV0qC
         Zu9LcICUxKN8daE8hkuc4O5HYHz+io4e0daG9emSc+Xp/pm7y0STX9EWmW3rXzNn8G5J
         gdcTgoNqkQW2KI46TdxEtXXJQLz+xwR62c61YPw68LGtH3B9lHYAO13VduOt1LSHQyY0
         QHqSOhoUMBzj6iWX+Qy/zQRmVQS7qOvHoNzl1eZ16EqJ9B7Yv6bZ6AP2X6qu76r1meYS
         ArFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796714658; x=1797319458;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C9SFMCOTvMYWipTupxeFW1SQoG9mSFaHSMKZJJ949Q4=;
        b=bgGlXcmv4cGKF7j2y0RfdBf9ZKDhOJzx8TuHKurlaqllfK3Z6/qMzC5/3yPAOHlBVq
         HhZHf6AMgezPSv/kq5MMysIlxe7OOm5TgrJtd5mHK2aKb0KcFWqTDuzFAGrepFGlh+TK
         vImb7SQ0qNJWQURBf216yqe89cHFx5wGSHObXtDN8UCEdh/rvwGrQivTnVBgaIWI+KsZ
         UaauoFP/GCy3xZcLxQM9aHn1s0iaNHKm8ogzkp+orkTfCZbjXlErtcIgywtqIBJC7D5R
         wqAfpRZKIGtC5TK4C8GS5qBmWq0fANA+bLyO2naxZx5fKhTJoQ0HCl0I59VjHylD98h8
         KVkg==
X-Forwarded-Encrypted: i=1; AL+hErGSgNDTB9FQ6rjH5/rBhCzU7cy8IU1Yvnpe9/Gtrcw+WpKLkixpZkpsQZK2spczNzxiNJRK2pJh8tYsTGs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrEmfsjb/UNIgGr1xftH7t58K3ocb+CmPYsqY0INEH6qNSyXxd
	xUY6OhXQnN038hqAv10XhUC2JFISYmVl/hqnFx8wclNdDsIFFM+2dl5OWdg+7vTZPd8DanC71pg
	I192VWL6fYwmQp9forTQk1xp+ybw+mgs=
X-Gm-Gg: AZFdTZdQwMnKT06KpSVujZaKc5b31DnZxA5upcT5ad8MmA89cRnTUKypooiVPQaHFPv
	QifEvQIxTV3ZRKs6rREjwEMpnwkj11ZVv1BGUjJVB0SXF6qfxdXuEhLITyb4SYMVOTUpFG/6XpW
	wvtz1Me5K1dLkZp3UPUIq6sAq4cD8yVylsx/BkX18L5wRr9eypXUvGBRL2ydMW+t7RhKjUCuLMo
	KgobdCLhAuQBDwUcHBYN3gcUHHIubdStyo+LaAHg/2WQHQkY65sK+9ahfRugFc7zPldNy+xvgC9
	OZsw7Y/2DmeXI5BnN8THarHIV4r7sMxh36/Aeif5gZ5VF/IZ/HkegWtY65im4Ae1Xr4BPQBWt0Z
	zwOD6838ma4Jwf+m5C6tsaktB0T+ig15hQY0a+/SjGnHVNDN8j0bk7/c9H3M8rEpOPvAvi93uFx
	xlJroQheI3xO6lFDhzda3K3IFuZ/FnYX4HaWGsYxNH2+h4QOY=
X-Received: by 2002:a05:690c:79c:b0:8b4:e2dc:3f18 with SMTP id
 00721157ae682-8b659db80c2mr67438557b3.3.1796714658190; Mon, 07 Dec 2026
 23:24:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-2-5981a5a9700d@gmail.com> <20261207-haven-arrive-8f07b1223590@spud>
In-Reply-To: <20261207-haven-arrive-8f07b1223590@spud>
From: Michael Reeves <michael.reeves077@gmail.com>
Date: Tue, 8 Dec 2026 18:24:07 +1100
X-Gm-Features: Aa3M54rR0n5lgsnfDyARISqrTQN3UdKFnIgfo7JCxX3TwBw6WLy0WJdeoLNV5Jg
Message-ID: <CANpmGNtJeWGsoBi6C581Dug7PDz5nbJDeSg9jn71ezsET+xrVg@mail.gmail.com>
Subject: Re: [PATCH v6 2/8] dt-bindings: input: Add common HID properties schema
To: Conor Dooley <conor@kernel.org>
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, asahi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Conor,

On Tue, Dec 8, 2026 at 6:32=E2=80=AFAM Conor Dooley <conor@kernel.org> wrot=
e:
> What does "non-localised" mean? That whatever the device reports is
> accurate, and the populating this means the device does not report
> accurately?

No, the device here does not report anything at all. This property is
filled by the bootloader.

0 is the default value to mean that the HID device has no specific
localization ("Not Supported" in the spec [1]), i.e. that the specific
localization is either unknown or irrelevant.

In the specific case of Apple hardware, it means that the bootloader
hasn't been able to determine the localization of the specified
device, or that the device is not localized.

> I dunno enough about USB HID to know why this is needed, but it is odd
> to me that something like this has only become required now.

This isn't for USB HID (which can report it at runtime). It is just
the HID country code according to the USB mapping table [1], which non
USB HID transports (here Apple DockChannel) use but can't necessarily
query from the hardware.

It is needed now, because for Apple DockChannel HID devices, there's
no way to find out the localization at runtime, and it must be filled
in the DT by the bootloader (which Apple does for macOS, too).

It's unprefixed in a common hid.yaml schema per Rob and Krzysztof's
feedback on earlier versions. [2] [3] (in [3], Rob is referring to
[4]).

[1] Section 6.2.1 of
https://www.usb.org/sites/default/files/documents/hid1_11.pdf
[2] https://lore.kernel.org/all/3b5ac166-17aa-4418-bdb8-c7b9de22b991@kernel=
.org/
[3] https://lore.kernel.org/all/20261006160049.GA2406717-robh@kernel.org/
[4] https://lore.kernel.org/all/20260925121638.9F4B51F000FF@smtp.kernel.org=
/

Thanks,
Michael
