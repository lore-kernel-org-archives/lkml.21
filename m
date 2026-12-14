Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269282;
	b=D39wcXvC/nrTQGC3RJJa1qXnUVw4YJb5BTz3McOvbj5a+8yMaTP18aiKcJt72EUAyRM9
	 SxhI5bf1g3qmZYJdXLiBtsSJxPl3pTt/Ipo2DPAzGH54NzyZZRqUjP6eILPkbYQQA+2rY
	 jM4CG3sQ8mDiTCiyqfNVyPj8Xs/P98kioCoBsUKmoCZzDMXZB7tb4UEhVk0XA2zF3GytK
	 NvCc/Y99uNwy1eXqXD7QFj0bTk9qvpaUGayVD7ihApaIzVzr+vUAuVS+Bz4KGoKnJyUYa
	 pIH1uc4HNdtCFfrkWmshH5nxJT0rbNg/MxssEA73p4aVmtXcVUhL/2EH8aNA6+FSDiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+iIjqIzddxSSE1zRDiKUT07jX8gRZW1J6sXzrfLXTtE=;
	b=1leN5mLGOzTKOe+5nhQp3FKkViDGGjKQ8ADQ7MxONVUV0Ie7IF+jCoW/wjj29K0gETAQ
	 LHyGJL57dLO10WKHaPTYE/HCpZvdq+lHyifTSRsKOcTcxk+ksnI/rFSQBMQJWKTqKZSq3
	 ZYrs0EVQH+sCt7EE6/vjgJJ9mxdlp52cnWbJhQhTZJvA5dnJ1joL5bsWbuc7qqsBPNiQB
	 rOTtmnEqHz/UCGrI71snjrWetmRLdgPG5H8XWgeNuhPya0WCtktJ1D2eOnPLumRH0G19U
	 UkbxKC4qnvHspJg65E3ujYCfwPB33l2SqqkYcHhxRGU1UXbRb8PffpH40jptYF/2A4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bjgpkrZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BAF3606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BAF3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bjgpkrZ
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67da69e7c31so3524848d50.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:28:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797269281; cv=none;
        d=google.com; s=arc-20260327;
        b=GNnhwGHaRmMPTkc0tNiksEl2TMxxp71caj6qMCulTUVVnC1KCPk9PoOiM2aqkcD8t8
         TxeOws3g78Cs2jWho1M+NCPndImToWJULH5h7fk+mPZEgGeqL5SC0l6DlbsG5PpXtiqi
         6I1M6iDYgumkGt8mRX/waK3REkgER3pdnf1//qHVywqBGUlYB+zjKzy+8jwNpBjyu1+A
         HEzA/jKRjK47b2A7FcGf3WSJlk0G7eXKbSF64bGEBG20BPS+bB2aY+S1CJnJ1DtuQ8ee
         OxuLKMX+CC8UqBDsKZFwd23+XJ3RanARrQD+hmp7E0nd1n1F12WpS7OrfTaRE/Jlj8MW
         r1Pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+iIjqIzddxSSE1zRDiKUT07jX8gRZW1J6sXzrfLXTtE=;
        fh=JvH1OKeod2E7L+Al1H7J/pc5pn75ZLY+4wA37/nk+6k=;
        b=kLKjgTvfCmun6rOYW4bsR2+LJRmZbhY+fxui3V8mnP1ZBCgGkbKVxwenlBEQjilytp
         8oPflEuKevMZpQHbng7ocQEj8Hkjke0S65V9ichpPYdtrfT2h6Svru8H5He0rRW3fvUR
         y6iLRMNosyWtzxBY4ckvRLRXv3HIlRFDoYQlo56QHrq8lMWkfvRyL0GymgHzuosTFDXd
         Klx5wi5C4WNI9gKiJD9st6MrxNA0PbQdbMuLHJ3ffsiYudRcowa+lUl7VZbMmq2dH754
         45+Vt4p/u/bpmCkS7PWPPZ41Mjii6QCBUSBI7FKtgLt8jtZGQ/Pyjp7v4cEI1yg1E1D9
         IKgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269281; x=1797874081; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+iIjqIzddxSSE1zRDiKUT07jX8gRZW1J6sXzrfLXTtE=;
        b=0bjgpkrZpXnojy7eROSFPO5qcNilUmeXTFXHYUnxug/ZKH5hJFeH3zyNhNwvEbTfRu
         k+mnAR53xaiRtjXqQgeUaSbWnnECfBjbgjmLUc+j71qNjvdHPThtDX1IWx7Cyx/Azv+Q
         n/N3FY4IXBVTV4+OrNkUvZzeNFdbeWvQhM7D+k44ricCJBxk9zvenxbB1S/glh/jCZBw
         1MW3+IZzy0NHir4sEevPcSwagJJt3OYPWN7+Ahw1AcaEByRVC4TFmwVT+WPXw3Jp73kH
         rubwfKvPgVmOvNTISzc7a+YpbCdZccHg69wipkpAPAL7iuRA/OKshed5chjXx1RkJyt8
         Qhmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269281; x=1797874081;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+iIjqIzddxSSE1zRDiKUT07jX8gRZW1J6sXzrfLXTtE=;
        b=B9yrjrx04QpVYN4LU7ErolfFL5iJYp1qhEMEnrOTTY3BXVT24W7Rs3rk4MpRwoPTzu
         yn0Rw9b0DaPyNtPeq+DXUmeqU9e0FcIadmWiErnCbmSN0JzDPFQBLlzwsLk1xkksuCK9
         m6c9DieSF4Utnc3gXxQ6hUu4Oqhm0GscM+FDFTJaqVEfzdbR2FuWbJedTeI4rUoYhcRR
         mziOizP7aHyWCQwwlJ1TT73vMFq46JVKm6hdt/4LpqyHSmoT2DIjOXec6svS+e+AN3N/
         7wJbgIUeo5FD/Et4gQG+Xd01QOkscAdsomuOpduDe1J6Sz0d/yLI4fTdflzLpqO/2UBT
         53dA==
X-Forwarded-Encrypted: i=1; AL+hErE7KMLdRxommOUljqHD1HV4B48pvmNlpDoYeQ/WJt/YLGNWj8q3D+HN5bTS8tXH6sbFKWsPkxjMuNnw9PM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNjJdDKXDdZsNyjyCxeUf/pyvOHKmZjEhyFLnsab9C0tOzdB80
	DQ6BOoPJGY+RhV3LljLlBjnCJCk3ohRJLjZh+ba+mOj6bkugV/nP723HAsWzSJh2lUklohrOsYP
	bO36RC5koRlFEdUsIZPjUkW0h6iaXW34=
X-Gm-Gg: AZFdTZdc2CC42xgp0+QeX0+pjnVgcaZjRjiqMBJwwUPQ02klQdJax7drDTgwyTT/vxc
	IcP6Guskox4VTJyrgN4jlqdFNbUb3rjv5WdVoPGteeRNwF5DnV/HgVwURZ2d4g8VVR7Y6yzc7Cb
	wzOtJMPUwGiK+jOTOBfU7nTT+7fdaGPJS0nXWl/HhTYb7EiJsZroXv21sIaZ02EItB/HBH0oCWi
	LoF9ImZ6yGA+ccSr5OZJPFuSXCpZGUWuJB5tOjtcivniL8UPMDCJmiVfwE6xOPFHOikdsFMzI8q
	NIE7uDPHpbgc26a0xAVUmXnt6RUzlHg57VCVB0bmLqIYixa7P3fKSfDN3KUppxDnuWdaoTaFC10
	cq/rnWm4lj9TPNeYieomMmIouwGdXyPcXvzHa6N/z0OmqcULNMburMdRrKJbjsVuJEpqp2DGxGu
	YyWUy2wjEQAKVP8+pjIORV//Q4q3/36mAttTPySL/HTu7mJyghtx/3ULOWa4CzG9jmbtg8Z4u51
	K1QYoOQ935MXXCNNNsuZdfTmdF9jgLVYD07zHD+8bcP5rNfBwpKwCZaJFNDYA==
X-Received: by 2002:a05:690e:439a:b0:67d:99fc:2e40 with SMTP id
 956f58d0204a3-680645e43efmr2064483d50.88.1797269281589; Mon, 14 Dec 2026
 09:28:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-2-gianfranco.mariotti94@gmail.com>
In-Reply-To: <20261214170603.121255-2-gianfranco.mariotti94@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 14 Dec 2026 19:27:25 +0200
X-Gm-Features: Aa3M54pRR2JrO0-8KXlA3qi7yfvJQHpnAtrRGGq-LWRVYyhyOK8jAXgpS01OpMM
Message-ID: <CAHp75VffHUre=AeXp3f5Xb9mVTH7=sKBW5+fuv+WWY-w+dviyA@mail.gmail.com>
Subject: Re: [PATCH v2 1/5] gpio: fxl6408: Fix reserved register access and
 disable burst transfers
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Michael Walle <mwalle@kernel.org>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, Francesco Dolcini <francesco@dolcini.it>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 7:06=E2=80=AFPM Gianfranco Mariotti
<gianfranco.mariotti94@gmail.com> wrote:
>
> All valid registers on the FXL6408 are at odd addresses (0x01..0x13),
> while all even addresses (0x02..0x12) are marked Reserved in the
> datasheet. In addition, the FXL6408 datasheet explicitly states that I2C
> burst read and write modes are not supported.
>
> Currently rd_range and wr_range specify { FXL6408_REG_IO_DIR,
> FXL6408_REG_OUTPUT } (0x03..0x05), exposing the reserved register 0x04
> and causing REGCACHE_MAPLE to group 0x03..0x05 into a contiguous block
> that regcache_sync() attempts to restore with a multi-byte raw I2C write
> on resume. Meanwhile, the read/write OUTPUT_HIGH_Z register (0x07) was
> omitted from rd_range, and setting num_reg_defaults_raw without
> reg_defaults_raw causes regcache_hw_init() to issue raw reads across all
> addresses 0x00..0x13 (bypassing rd_table and volatile_table) and to
> snapshot pre-existing register values as hardware defaults, which skips
> restoring OUTPUT_HIGH_Z on resume if it was already 0 at probe time.

I read this, I saw in the cover letter that you have a real HW, but I
still didn't get it. Does any of this (except maybe Hi-Z case) doesn't
work or work in an unexpected way?

> List only valid odd registers in rd_range and wr_range, include
> FXL6408_REG_OUTPUT_HIGH_Z in rd_range, enable use_single_read and
> use_single_write, and drop num_reg_defaults_raw so the Maple cache is
> populated on access (priming FXL6408_REG_OUTPUT during probe) and synced
> unconditionally on resume.

Yes, yes, but no reason why. Datasheet may list reserved registers and
so on, but is it not working?

--=20
With Best Regards,
Andy Shevchenko
