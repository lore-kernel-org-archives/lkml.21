Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148525;
	b=EVeqLKkTs63pk2Hh0WS4fzGPfgRdjcxZEy9bnrADGUMn357kmhLAPH63g2iIQO4Lh8Ww
	 LIaJ8mEDombDpqFvE2jW+k0lYW0V4QEB23oNbrf6R1DXmW8jDlK+CFGADayJInG8HoU/5
	 APRVK+Qbx8MVpajUhidnxLV9A5BnGiESyVuls68tKH2eAj3nhw9MKPAubNlDO7cI5VOeg
	 NyVlLyrIY7BCOabg/nIQEKJzFM8lnErHWp0Q76IGF1eR8AgQskyuzsbrmL0iFRlcXPXx+
	 /EYYUDNL9fajrYXp70XjUoebPC4veqZQ0NUJ31RQbfWLJYwjQ/1PkD8D1b3dy1P99TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=xgcj5CL51yU9ZGvjpoL4ymtoOLszbJDWnDQfjCKy0F8=;
	b=HHUz/B5JoHqI8MFj0xRkJdjrp0qW2jA4DcGPw+zDk+gGBjcMI0UY8qdQocypVhnIwqsa
	 ly8XOiTYDlXBlq1a2oDyClu4ThyftUngDDaRa3WAL3BpWKPfvogAckbbuy/o0tmdr46m1
	 yvIOVsV3mhmjhzMpoGlDazlEcpRMotMkSRYB1/o0WXU4PXt7csnI45RCHY6MpcjpHZ3Bj
	 d6lkOK1Zg/jQ7f0k+cz2Ygxty1teMX6dMq1BKi4w4mnSpl5DsRFbo25SeSWlOYSewt4T9
	 7xsc8HXSPqUqZnZa7k2o9EyXc2Yh56zVSfLAyTLeyiD3JFiFYfViukTIQFViaf/vprg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpxNBZ8g;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61326606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 21:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61326606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpxNBZ8g
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so28771505e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:42:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148524; x=1798753324; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xgcj5CL51yU9ZGvjpoL4ymtoOLszbJDWnDQfjCKy0F8=;
        b=bpxNBZ8gEqIuwQojOuTbQwgIadJSoJPgrOVlnu4ITxTkiUQ7k6OAlIQiSqKyBQniDA
         xlw9RcpUm3UMU3nCcbkQbpc7RhaAAfvrQ/6tfRusJsuifLK+dKaXotvWC8pn/sk8u/Lo
         QWeKJfkpk7UcIx6VVUzSaRjf1qngmWypqBXt0Etx91kjaEL/IFOhTN0E/+uwdvDthp5C
         3ojkPWh6FiPVIjlkZX36MZ5Y7NvU8MAZDloOYV30P+1IsQZjXLWJymZlrookQnOaIWSa
         Yx+gC9WWrOVK6iBLbmqKT5vWvhXiE6mLvIzUa4wAJVe2rf6tOQDoprQSNx54S1jW2tSh
         +JxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148524; x=1798753324;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xgcj5CL51yU9ZGvjpoL4ymtoOLszbJDWnDQfjCKy0F8=;
        b=QMAY2u3Xj9O5NvIwQ54GM7J5gxV2xGrKbYI52YVoW0NVdYgDikLqoZ//QGKhVh7Epk
         U9OABwvfO75NFlWGpNe+CQ36oc/vGWWQVsAx5lHy+EQJFzgkPZWKk4Zg9dJ+tdzrTAzD
         mO+qgUKqTb9w6AhSpNRnJseEuC7UScJbdc4v0hUsrkK547NFuZZQiA/9Zfb0Fh0iTvwA
         uNSOZhbBgHHEabAWkqwBscvNiVOcfN+GF6Q6kGcHk5BfMy6F6sJkRTjoSCq+7OV3cxq3
         voeGTRUTVUHMzKT3X6hLfS5oSU+uefYpRocoadqrefJ0zK40rhyrLRzVdLMjSioz6IfA
         y33Q==
X-Gm-Message-State: AB4q+uE9AnQPGbbq1gZRsm7SaeBXj1eCf4cFh+arMBA6nnRondTOBjZc
	JgY+g5KG+q4gEBId84bBnbs8eh6xOsg+S9MBGg3rO7LCCTRtq6PmsUNJB+pRjg==
X-Gm-Gg: AZFdTZdKxiP6Skx90VYhmKXmIWUQs+AEeevgTQO1CeCzzqbV9PXHaFOwlqPCU7Go0eC
	oO/wXu7k7ZY/4UHXUYihRoLGxWxNQu7z+Bgyrv+vj2XyUfVgkbf32VD5xUCPwvRlqeEtTBziJMR
	jYO75k4pXjdVdhcEpy7l0y6SvZDIv0OaLnXUxDzKR0cmW3iIYfb48ee/zT5KSQcH8jkR2xlq8d3
	UOJ82t+uWy8HgXrU7ZhHXhYfSB7+Zg/jZ2g43cub4ZgkN95dkFqSYg+ZbDWBGKrJVx3o0M5YiDj
	v8WeTalvvZtA4Q0EC8k8Yj6tOJSvXFQGTO0/+iR6ww7uOusPp7oga4Gi1QVXEmNgJP0rm31fCeP
	W7g9PYOSF72qcuaM/Z/GOUBD8NxYkbOlFsoftTJwiAnshnTe0Nqb2R0QwZyHpX8EKEQSZmZNJiW
	FOLMZhG+SNEbnyNGxZ8ejs3v7qC9X4NOXGELJK9v3SB0vghe7t3khGC+WvfZ7v7rKzF5tIpBopp
	X4e9cx4fU0Dv2zgIVLPQJMZz62lze9GZvEkfFC5bZRW7n6Y9zH2gnK/lIbAi4wcnIOXgXkGxSO8
	z+QPQ56rf6Wut0lEA5ReewxmEga++zb7AZj8Ry3jxDgB1mFd+g/oJdooH97e46iwRCWTIh+nwVY
	IUHawBuWbRSSl/znF1h6oA9tCuyw/Ey4d0B+c
X-Received: by 2002:a05:600c:8715:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bdcf8be67fmr163815755e9.29.1798148523666;
        Thu, 24 Dec 2026 13:42:03 -0800 (PST)
Received: from Abds-MacBook-Air.local ([2a02:3037:305:11b4:429:b066:4f62:ac0e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm501351805e9.3.2026.12.24.13.42.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:42:02 -0800 (PST)
From: Abd-Alrhman Masalkhi <abd.masalkhi@gmail.com>
To: Felix Huang <akafelixab@gmail.com>, Srinivas Kandagatla
 <srini@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, kernel test robot <lkp@intel.com>, Felix
 Huang <akafelixab@gmail.com>
Subject: Re: [PATCH] nvmem: m24lr: fix big-endian register value reading
In-Reply-To: <20261224-m24lr-endian-fix-v1-1-2451ddd31dd9@gmail.com>
References: <20261224-m24lr-endian-fix-v1-1-2451ddd31dd9@gmail.com>
Date: Thu, 24 Dec 2026 22:42:00 +0100
Message-ID: <m2mrpuxsnr.fsf@gmail.com>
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

Hi Felix,

Thank you for your patch.

On Thu, Dec 24, 2026 at 15:18 -0500, Felix Huang wrote:
> m24lr_read_reg_le() extracts 2- and 4-byte register values by
> casting the __le64 input buffer to __le16/__le32. That truncates
> the integer value instead of reading the first bytes from memory.
> On little-endian machines the data happens to sit in the low bits,
> so the result is correct by accident. On big-endian machines the
> data sits in the high bits and the truncation returns zero padding,
> so register values are read incorrectly.
>
> Use get_unaligned_le16/32/64() to read the value from memory by
> byte position, which is correct regardless of CPU endianness. The 8-byte
> case was already correct and is converted for consistency.
>
> Fixes: cd5c5e0231c5 ("eeprom: add driver for ST M24LR series RFID/NFC EEPROM chips")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/r/20261202123040.QucVF99z-lkp@intel.com/
> Signed-off-by: Felix Huang <akafelixab@gmail.com>
> ---
>  drivers/nvmem/m24lr.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/nvmem/m24lr.c b/drivers/nvmem/m24lr.c
> index 04bec3a5b138..6c0728d9ce54 100644
> --- a/drivers/nvmem/m24lr.c
> +++ b/drivers/nvmem/m24lr.c
> @@ -18,6 +18,7 @@
>  #include <linux/of.h>
>  #include <linux/of_device.h>
>  #include <linux/regmap.h>
> +#include <linux/unaligned.h>
>  
>  #define M24LR_WRITE_TIMEOUT	  25u
>  #define M24LR_READ_TIMEOUT	  (M24LR_WRITE_TIMEOUT)
> @@ -340,13 +341,13 @@ static ssize_t m24lr_read_reg_le(struct m24lr *m24lr, u64 *val,
>  		*val = *(u8 *)&input;
>  		break;
>  	case 2:
> -		*val = le16_to_cpu((__le16)input);
> +		*val = get_unaligned_le16(&input);
>  		break;
>  	case 4:
> -		*val = le32_to_cpu((__le32)input);
> +		*val = get_unaligned_le32(&input);
>  		break;
>  	case 8:
> -		*val = le64_to_cpu((__le64)input);
> +		*val = get_unaligned_le64(&input);
>  		break;
>  	default:
>  		return -EINVAL;
>

I think it would be simpler to remove the switch and use
le64_to_cpu(input) for all the sizes. And regarding size validation,
please check reg_size before calling m24lr_read(). It must be a power
of 2 and not greater than 8.

> ---
> base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
> change-id: 20261224-m24lr-endian-fix-212dc2cb4b14
>
> Best regards,
> --  
> Felix Huang <akafelixab@gmail.com>
>

-- 
Best Regards,
Abd-Alrhman
