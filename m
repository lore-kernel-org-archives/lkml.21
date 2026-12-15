Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797343002;
	b=Mxxj2QM9/qdY51E1JJ0Y2xGMNQ8PkWoSTHO8XV2/7t7JCNIH5fXLQRPL09cRgARfurlh
	 Wopyy7Tf6V++i1oY7C/f0BYXYw56DpA+7heaxRFFce9AbehwyHzJgGBQzKQX+2YPHOaDS
	 +aoH+WnE/4roCSjyUI68+p66I8oK2e7QKP1QL9riAu7H0LHxA4c5IeVByzYbQv0cH0zwn
	 JQLYuiOlREqQzAkHUxRINMUqY181F7zqe+rdijcL/r6zfequrgCtCoXbUxfWUBOrsi482
	 HzIHSJOEPexfjaj8g+4Fn0Miggoq0mBomR7senBCpVF7DfpZ1AvRhJ4zVuJtZHHGb8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uSKJENHnMAC2wpDpssC+QEwVWJWAIy0tpygCT+IccYs=;
	b=nsQFcztGno2fIQRZ2Gq8JiC7hQtPC+nzrqGfLckl5t4I0Wxzn75avOk9keKD4A0G7SNU
	 /sZjuJ2m/wuXHVesv3KSHKx79XwU/MP4BxUvVq5pk6TnHfAXb7DHvpfOoEcye1yU3R2RT
	 Bm6c/YSdmkviAFnU+8sn1ACXRoq/o+Y4ZgEIcD5ZLsP9ARjiObSeWi8ZRB/LYENVJwR8Y
	 pbOSx1xJUYUxnthTqKnS94O4GklhzrFEfGjXfaot/+7sL7hvIG6N7MMFEEgD8ZCvgmo46
	 Oa5d3fJAWeSGVgEaFEB89SqkO5KzUvEBln8fKxeD2EOKPz2iEvwGHKnlELzBxQ35RTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GX0FJS1B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A15606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27A15606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GX0FJS1B
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b6fc6923f7so7250937b3.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:56:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797343001; cv=none;
        d=google.com; s=arc-20260327;
        b=pjeNiNZkrbk9FmXCX8QgPO+LmMlmXQKDegbEFS56U40Omv3CxBbVSnI6mbwq/fivVU
         03dyyvLyM0cUs4M9L0SgGpGuU2VYeHeasxMhxsfEDZmPsmzfliTuUTGmRk0RkgJQW1fh
         4lxIuYV7+h7ev2eivb8VgVCgZmiF0+qdwrZvlxnZAN75HV758YEVvXxlyXijZq0OPdTL
         QMsydU9ULTYDxTGWbRx00mtcQua9nK99Cw6UP5HpjHVCDomQkvurywB/dm29GhOd7S6u
         EUlCcsrCR57A7zLtijOZmcrkJaB75bMkw1v4aHCWtr144VJs3oSS4+HZ6K1OEOc/Obwe
         EdJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uSKJENHnMAC2wpDpssC+QEwVWJWAIy0tpygCT+IccYs=;
        fh=qRF9yJSa6pepnEECqdMb5++f2/zc2wn+ey4e9p3A7V4=;
        b=Pbdad7VNaoTqHVET1oDv9eL75OmqjbxZV2c9xDMszQBmw+l6ReYK61pX7FANBzU4hl
         hJ7QJLa79/JtKVBHDY4Hb60HvZnjcTPrfnyzMF8xZbHGs7iZo5RGU7gueiY73fjnnfab
         5sgaZoczGJShl+5xe6Q5yeTiQt/EZcipn4HIhU5ChbU0wm/xFk21RZ0ucaAewI/srOqO
         2h7zvvnNipgl/XigBoXxx7OuwISPAk0T4nufTZzhgnK1ucy1tJBO/gDMcdJM4o3aHVg6
         /fGUteQxVjZ/hhR/gjfX31GtlEkLoayOM3Fyr5ywPMjwyYAkrSUkxHnLW0yk/mjjNZRD
         HyBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343001; x=1797947801; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uSKJENHnMAC2wpDpssC+QEwVWJWAIy0tpygCT+IccYs=;
        b=GX0FJS1Bztq2untUVEjZqKk2haCqQcUUq/2/HNzIzHe8KXxgGJXfn2TBRPhSLVGotP
         sMYLctb8QLRnkQKAf0vFaRJ/TFG476khw+l1EdsSBYvDumzdcEkoTMXHPfiWY+t4TBBK
         Yn+YzPLwAFqgPBhC24iManMamdep+H2mFy7gCJBpzxtrLsi17YyzAAOs8fHBTAgRJaDB
         mA/i9SM8HCPG/7v64Ju7XySE1IkSnrTSkgcK6ossctN7F3VpYIlOziMWadihl+4NHLwd
         b/HHAIoxG7/aMWRLGDDo0WFJoyHq0iS98xRzkWMDPTFLLS5XpKLdiZ4gXjtzAov8kvEz
         RyJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343001; x=1797947801;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uSKJENHnMAC2wpDpssC+QEwVWJWAIy0tpygCT+IccYs=;
        b=rwj5wpAkdJJSzwRgUwyc3Wgu2V9/bs3RPtI785O/rwvxtbupqt7y7Mh4+0QcKizhPS
         Tl7KPAkOUcm/LuPZ+PVdhmRULK6dDjmGa7SfhXXg764jA7SaPFsjCvbtHXnOfcjt6+TV
         d9vL9fswb/ZURL5ReLMo6FWNpGcliDh96SHoBRmRzfXzDe2OY0sJuYN8jT9zLP4s3N+C
         O0zTWx5kd9FxxQs5SYO59zPqHJiRsW2qfcaTzOEmENbS47SAa3MBxbu4bNIwgn4QpUv+
         04DpDPZqqOPDWoQcEWo1YLb15cyCc6q/dy9cH+scd2BtDwiEeyMlN4DTTsz9A6Vmlmcc
         JQNw==
X-Forwarded-Encrypted: i=1; AL+hErFVQKPVet50u/yhpFGFTAz6JXaIfqcsEnRwVTL10ScZhjbOSD5OH8uMclph+2KugGUbb0WmsOjorET0O5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRwpfAxqw1tYpw4QvaaFprFTM7+aRoy30jEMoSQUWFF+7Q4Rgy
	qIWfDjx9ZVr7M2nMwGUBW640oGrr8SDB/nkiSEMtkRa42TLSZfrc+jSZBdBJpFdKFI4ChZ45SRA
	ngzgYfscPLKLGS51MfWYqyI+Ui3bls1k=
X-Gm-Gg: AZFdTZfYN6y5b1bbNmyUrMO0vZNvigLwNoHUpH8f4NOCvLVqVVmAcuo8VvJcQ2qjU9p
	51d2j7V7sM2XNjd++9psxj4//QoID2PP9XfRI0+2Rg0MJPI67w2CLfN4obS5n9gKuQw5SQeclc6
	N2vAfsnrGF8BXe0NNWStZqJ70m2c+QodqXWzQzbSw7uxC5OvyUZO6fwzjWpiSmUyFl+SmNbLDGL
	/kr4FVfbRIQyJdqgpxqqn7wkH+BfKru5Gt/5W/xEUdWCQciQxFpEtdy+7aTzge0Eo9Mdk9P4CPV
	L2WMdiS1Wj+848SddQ7jTh9WMTkQjo7geUFXx1W93bPMgQOEh+k9YNKrOnp9C0XEhvof49IeUjY
	NjW/SeySczrThIWh34MZHzLce532ahWTc/LR0y53qSTPhkrsO+zZh1BBVjQ==
X-Received: by 2002:a05:690c:447:b0:8b4:e51a:c4f7 with SMTP id
 00721157ae682-8b7a5552495mr9251847b3.60.1797343001062; Tue, 15 Dec 2026
 05:56:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
 <20261215130347.3369-1-work.ashmitkumar@gmail.com> <ayFCjVtUqUwAv2_a@ashevche-desk.local>
In-Reply-To: <ayFCjVtUqUwAv2_a@ashevche-desk.local>
From: Ashmit Kumar <work.ashmitkumar@gmail.com>
Date: Tue, 15 Dec 2026 19:26:29 +0530
X-Gm-Features: Aa3M54qLSCbEY8Dd1nKgWgHgvEWw7S97RMVb4CwapoK2rxlcmHxA6b47vnyAx8s
Message-ID: <CAPDQrT_EOyO1YrhV__qQs8Ht0dQBJO+UASe=GRFQeuxNrWX7cA@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] staging: iio: addac: adt7316-spi: Fix DMA-unsafe
 SPI transfers
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Michael Hennerich <Michael.Hennerich@analog.com>, Andy Shevchenko <andy@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Dan Carpenter <error27@gmail.com>, 
	Mark Brown <broonie@kernel.org>, linux@analog.com, linux-iio@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andy,

I checked adt7316-i2c.c, adt7316-spi.c, and all chip->bus callers in
adt7316.c:

- adt7316.c only uses single-byte bus.read and bus.write (multi_read
  and multi_write are never called).
- I2C uses standard 8-bit reg / 8-bit val SMBus transfers, so
  regmap_init_i2c() fits cleanly.
- SPI doesn't fit standard regmap_init_spi() directly because writes
  prefix 0x90 ([0x90, reg, val]) and reads do a separate [0x90, reg]
  write before [0x91] + read (plus the 3x probe writes to switch from
  I2C to SPI mode). So SPI would need a custom regmap_bus with
  reg_read/reg_write callbacks and a DMA-safe buffer, though regmap's
  own lock would still replace the mutex and struct adt7316_bus.

Would you prefer I fix the stack-DMA bug first in v4 and then send
regmap conversion as a follow-up, or replace this series with a regmap
conversion?

regards,
Ashmit

On Tue, Dec 15, 2026 at 7:07=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> On Tue, Dec 15, 2026 at 01:03:44PM +0000, Ashmit Kumar wrote:
> > This 2-patch v3 series fixes DMA-unsafe stack-allocated SPI buffers in
> > adt7316-spi.c and removes the remaining spi_write_then_read() call in
> > favor of a per-device DMA-safe buffer.
>
> Can the driver be converted to use regmap APIs (SPI and I2C)?
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
