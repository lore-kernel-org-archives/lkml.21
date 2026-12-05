Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796478341;
	b=l36W0pHEahbpNjVkEjCTcKgrGDdvMxoaT314XhL1D8v43PDGG1ZNSdHcHDA6S8ja68j8
	 HiuPk+33S0Wz9+G+rmB3E3ERE+hGXCgMiKsNgj9Si4QQI2XJphi+SmzU9X0xkwG6eQqGY
	 ryYkcMeUJHkM1kd+fsyQ0MT3PSLPQ8e/09gwh13rq1jo+6yPnvQCeUWzzMpMmKqxrKqMq
	 hitR8J7yal3THgPlM85f6d0qqtnvuo+PDV+o4ULnhz/OT/VGfWzZoRpOJxaQg31FmR1Pw
	 RZ8N7PDcxHXuW7GD/N+Z7PON0MN2mu6CcspXkDQ1rg8sY8b8PBZfPTVJpNmQaB8ieeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796478341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:User-Agent:
	 MIME-Version:Content-Type;
	bh=/PAwCR0QrVLGvO8bHsYkQ2wJVoxACsH5HOHIxkZ9GZA=;
	b=g8swel1eI/oWSI4g0cfnhATFq4wBOB+JRaTkjpjNxKuIvcwFI8D6EklDcMoeGrX68aS1
	 DzNvj5npvm4FvR/0yBktrUkcX/Q5r7Zo4Mq/4KmHLl1NjmGXAzJCdGz6EOXHLkv3cki82
	 exgd3K6+CUnCq3LVByc/Sbr2GR/ZRqQndUvHHT3GgIB7MYL/zq9htRlR2+dgTS82jdw5v
	 sIpYCU4hN9h6vY1mgXoj+DWHoepDkUpqhVjGPTEx/sZTls8/v8vgwAlsKrnL5CIl9yklQ
	 zlVY1faSZc1Tpy4oE7MmXOl0/ogfmOdNp9urEqDGscu0HKUjPEa6LAW1uOoONTZHKcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=beagleboard.org;
	spf=fail smtp.mailfrom=beagleboard.org;
	dkim=pass header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=YtPbfTR5;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 329C9606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 13:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 329C9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=YtPbfTR5
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38431138772so2647484eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 05:45:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=beagleboard.org; s=google; t=1796478340; x=1797083140; darn=vger.kernel.org;
        h=content-type:mime-version:user-agent:message-id:date:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/PAwCR0QrVLGvO8bHsYkQ2wJVoxACsH5HOHIxkZ9GZA=;
        b=YtPbfTR5fG8tLMCONaRRkHgWiCIAEK6Kzpkc2+c8vHyBTYECWFt6J3HLPYXFgZ9Hs9
         C5VaxMbYizTCN0mY1NL6lFQwo8LdgsrkW71Ewa+Ge0Q2s162U4b8iWVdmFxu9QYZgZuW
         3M3Qk8AvGydoL8ZKXo5b9yEPyGF5JmFK4YmYPjemD9PZmfHp7irISqIzeCk6HJkYASh1
         dZAnpDAVW6shwhoim/0Rl7s5o4b2s/kiYHhEg8+O9FHFqi/mjnEKJvkzi8eaqPW6sTq8
         2b+zV3zfuOY03I3tWmUXC+IeHSrjHnW77R43vdTWGZ4M8heDTv/rlMdVUVnqbISCNgtw
         Ex/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796478340; x=1797083140;
        h=content-type:mime-version:user-agent:message-id:date:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/PAwCR0QrVLGvO8bHsYkQ2wJVoxACsH5HOHIxkZ9GZA=;
        b=2fdQVeayHFS5Bm0XSYDmdDMRab/lKLjqiKyKUOykj/LnooySw3Q/SYDEYWh50aJ3sv
         qZCIw2yavFKlZ9+vXooW2GhmLUKUT7pBWIEd1uJ2U9jjM1clfXkpSUXh/VipsoXm0sG7
         /6PQ55+SuNm2CA8GT6dxyScmPXq7xFyYatt0joXH7bNxUiRsBv3S2GXN+2c//hgdDtg7
         gbwmFqyfR5vIkHUT77Zobh7Ov92mnTc75LbE5P2n502anCKF6ic3dpkwy2fNCup06m1C
         oeebDr5LLRLodAIRSn85ircPOZUDaAmAkmMnOfMzZgtTNnudWyXGn6T/5V1BMLJVWQJF
         8/3Q==
X-Forwarded-Encrypted: i=1; AL+hErFEiaDOTihWcG6GZvKAr/kGtxFz/s4FRShvBOcEVp+JxkY6Hh5uNxalG7DLfdRo8IdqlQIV9eFgUhm+374=@vger.kernel.org
X-Gm-Message-State: AB4q+uGugKDl3Pb4pX+DDcbCqzeTO8mgFREvAl1XGTKPlZCami2w3d5S
	2Y/0SjwNaKFGHGDFULY854fZYkbtotJTlv8DD2iJw4FsZ6UQsEw2KaGRY/eqrf+9WW3828UUDDx
	LsHo=
X-Gm-Gg: AZFdTZfWMSI9DcSJM/NawObcTZbeP/uE/S+WoKL6j/sW+GgGA9hn9iRtNf1jS6KwhIq
	slNEL33k+A2bPkvgNFdMqJpV8ZgsCzZ6uAufN4JjAhONVNpVnM+1E2PKEgvD5TddpX5BLtu0c/0
	62OSp68HeABnmLSTd+LYh07ADW3nRnPpi7vtL+UKAoaltiggfLy/mB5gWq10wCcbB6MI7cM/kye
	AzVbEEwus0Z+e8m/FZbDMVjjtZ5fwJTXwPzHV27Ye1wZPh2ZUQ3RAweo3SJRC8LZoJKb5zVMsNh
	/3zydEDVu7TcHQtKBgdo2VEYa8EmorKSy5RVjau2hgj9GzxfhvTLVKH+1YKlbWgTntrVgfcIk4w
	IyDKuE+2fjQW2knOUwkGQAbKoG4qtN5qdiPAiWlxr0sH665+6NIR19M0II+nzGkeE/i8X23QGcv
	sWTYNpKckznFzU2VaovLD6lQ+RfApiRET4yrdnrrd6/GMg2kRuw2W4I78yAM4Bkg9ZlAWtdIOMn
	jnJS5YASuy4a/PqkLzQnTqjVfIFMD1QEhZJ1FC3EiV//orDLB+ceSaSK5Y1vPbbLyZ362Abi8DA
	gaYOJMCuuIaYnYNKZRzIfWXKxYeT7g==
X-Received: by 2002:a05:693c:884f:b0:386:de41:be4e with SMTP id 5a478bee46e88-387521de421mr5013582eec.27.1796478340187;
        Sat, 05 Dec 2026 05:45:40 -0800 (PST)
Received: from lpfedora ([2405:201:2044:e837:e8dd:ccc0:b676:593b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm20461967eec.28.2026.12.05.05.45.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 05:45:39 -0800 (PST)
From: Ayush Singh <ayush@beagleboard.org>
To: Tomasz Unger <tomasz.unger@yahoo.pl>
Cc: Ayush Singh <ayushdevel1325@gmail.com>,  Johan Hovold
 <johan@kernel.org>,  Alex Elder <elder@kernel.org>,  Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>,  Ayush Singh <ayush@beagleboard.org>,
  greybus-dev@lists.linaro.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH] greybus: gb-beagleplay: Pass jiffies to
 serdev_device_wait_until_sent()
In-Reply-To: <20261203-gb-beagleplay-wait-until-sent-jiffies-v1-1-e821aba69c25@yahoo.pl>
References: <20261203-gb-beagleplay-wait-until-sent-jiffies-v1-1-e821aba69c25.ref@yahoo.pl>
	<20261203-gb-beagleplay-wait-until-sent-jiffies-v1-1-e821aba69c25@yahoo.pl>
Date: Sat, 05 Dec 2026 19:15:32 +0530
Message-ID: <87v7576dtv.fsf@gmail.com>
User-Agent: Gnus/5.13 (Gnus v5.13)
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

Tomasz Unger <tomasz.unger@yahoo.pl> writes:

> cc1352_prepare() passes CC1352_BOOTLOADER_TIMEOUT (2000, meant as
> milliseconds) directly to serdev_device_wait_until_sent(), which takes
> the timeout in jiffies. With HZ=250, as on the BeaglePlay, it waits up
> to 8 seconds instead of 2.
>
> Convert it with msecs_to_jiffies(), as the other users of this constant
> in the driver already do.
>
> Fixes: 0cf7befa3ea2 ("greybus: gb-beagleplay: Add firmware upload API")
> Signed-off-by: Tomasz Unger <tomasz.unger@yahoo.pl>
> ---
> Verified on a BeaglePlay (HZ=250) with a kprobe on tty_wait_until_sent()
> while re-uploading the image already in the CC1352 (the driver skips
> reflashing): the timeout passed from cc1352_prepare() is 2000 without
> this patch and 500 with it. The arm64 object code differs only in that
> constant (#0x7d0 -> #0x1f4).
>
> An AI coding assistant (Claude) helped find the bug and draft the fix;
> the change was tested as described above.
> ---
>  drivers/greybus/gb-beagleplay.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/greybus/gb-beagleplay.c b/drivers/greybus/gb-beagleplay.c
> index 13cbd8c5e9d4..22bdfc8e5f4b 100644
> --- a/drivers/greybus/gb-beagleplay.c
> +++ b/drivers/greybus/gb-beagleplay.c
> @@ -978,7 +978,8 @@ static enum fw_upload_err cc1352_prepare(struct fw_upload *fw_upload,
>  	msleep(200);
>  	flush_work(&bg->tx_work);
>  
> -	serdev_device_wait_until_sent(bg->sd, CC1352_BOOTLOADER_TIMEOUT);
> +	serdev_device_wait_until_sent(bg->sd,
> +				      msecs_to_jiffies(CC1352_BOOTLOADER_TIMEOUT));
>  
>  	WRITE_ONCE(bg->flashing_mode, true);
>  
>
> ---
> base-commit: 4f6f0ad4a3322d445ac6cc8bba32cc35b4372a4a
> change-id: 20261203-gb-beagleplay-wait-until-sent-jiffies-c4fc8dc89a7d
>
> Best regards,
> --  
> Tomasz Unger <tomasz.unger@yahoo.pl>
>

Reviewed-by: Ayush Singh <ayush@beagleboard.org>

LGTM

Best Regards,
Ayush Singh
