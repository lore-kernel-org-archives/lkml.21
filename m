Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798393935;
	b=ruSAYNXb+nuo1/F0mBrFe05vii0B5aMzZ3YhPaesOUjJwQJfuI64yTkpdnk8hLcswfQV
	 zuSLOKJ9TZN0kzCssnug8JYTDXnZbPbNr0ztk/V/QOCFtqEK/NtyF5nPOdcQDCwckavbx
	 VhztnYFIyIVpmIAq0wrg5qAZDwFmKKygAGMKqYU9oMDrd2bPHTTxcPIJSlLppT+ujSg0L
	 IBW5jg4/Gf5oAvUbxDlYVbUBY4LE7erlhPrt+VbNmOJGnDGJseuxwHZIRg996oHRQKn/k
	 5ItDfVMXyvGlw6H++BkX/tS+jFuFFK1E4/jAbvH8ABVovdi7xFX2hwtUKSf2QkfeE/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798393935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=cBAIonUbMvesXPoCGf5AKuZzd1z0zbQGwOwZp1Pe2lY=;
	b=aUl8HJvTCHlcmuK1mj4D/smM2Mku8xkOgi2HCo710PNPUG1LaG1LH9ShuB9XZaWn8vFn
	 /KzyZlir19tbUYV37dRmFq9wzSbTI6JyqXxAFymb6hl7CCQABYGJl+L3iQVrNa5vbQHnV
	 91bEjRCwDcNvS8ECVLIL6u/5EAAQqied02uShv8O8nEEz7jAEA3xuUKgug2Gi0MXnsbbn
	 xcs+vfYkHjt0QJop4GM3sHHz0ugwmUAZ80F2DFz1+O0K6RbNyqXbUjEJqzIoIOaROgglp
	 y8BCL8MNxbbnSpNFz6UBt/dU914Zo47DJQBDXCcGuUYqs+2GdBk//f9gk1Gp1JLfh8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="l4/ZZG4B";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C0A2606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 17:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C0A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l4/ZZG4B
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso2061973f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798393934; x=1798998734; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBAIonUbMvesXPoCGf5AKuZzd1z0zbQGwOwZp1Pe2lY=;
        b=l4/ZZG4BMay2wWT9L5mVY4c0phPn0ihLrMh1N3v4V2eqqu9xkY44sNwKdZkMI+uYMx
         swu0YcxhrfyzwLPKZE3/JxNOMa08iJSNjq1Koz5LMW8eICZHTCB/NoZu8I/Jj4KC49YB
         Qtkbn+w1XLeIENJ1e/SMKXmatPcpSrDe2CxPaO8jizi2cGPGkKTeTDSYpjd8yy7lhENZ
         a5GDMW5+dTsZ8hhsJY15uEZiQvbJ/h5+IjC7FJeMRcmQs17Wm2FHq/mp/WvhVtPExeAb
         gZbklx9vbUuYMiFtxtuH9y+aT5G/4t0bVoqlBrpxp2PJST4ox5rimwemTVw/QB4Ygc2n
         iL5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798393934; x=1798998734;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cBAIonUbMvesXPoCGf5AKuZzd1z0zbQGwOwZp1Pe2lY=;
        b=z6VLEDnCMIjB3hZWXH+MMDIreJGp6/R47B8q/43RIlESCFkdA4/Umjvz5aqM0HEIn1
         YSyGnO/i5oOmGoqV0c/vI2COWUJw2o8VR1W9iCJ4upQGAvF4dLuHQSW06B8xal68YmQe
         ckaXbwOmVOOHlnR0lkpGJXNXwDDSu7cXggOIg0q8QwUah9FY5P7bPQWVWp9aZ3TB2DtD
         5w621rVvx95AySvudgC3b61eICONHw4VK8czbn+pBclJfaWmEZdMtCB5adPaBB1ebdaj
         poc61W0MOyZGXZO3Q+TnZ2ePzpRKtRtS1rpfoXnXYVSe9kvKNIChm8fhNIKfaAaeEiho
         LDeA==
X-Gm-Message-State: AB4q+uHsge/ymZYVtoMAw6FhtQsts5acJHUsVnP7N+0Ju43SGE3yrn48
	ElQ5LwmMAsYo/5AEQLAWgwM2Hq9If6jzCFcfOzvlZHGnnSzNegpOyrve
X-Gm-Gg: AZFdTZf7kRLP0XmJpwLaNbyV0tF53aP9qU1Dz1Ckn4vj7RBUzqtx/G5+E+JvQET5AGR
	IT5uxvV4IRD9gpAcrCc3STOhZadhKW8L2MKXu4Rq3K0FIoy1Kjm3+YYqagN19OBnQPHHpwZZ5i0
	dz380bVGmkyxOkmpjS/HhlyMEGiGQ0N8wr5O4OHdAORIlnLcXItZVWBA/4DR5obPteac8xvfPJ7
	3OMVEisF3dDY1tvDNpDQOZ8HjQJa49VBAA/HLrtQrCUYvKe7AD5fFZLefeErimR3r7xkRWgHDVc
	4pquQnwnIH11yShb/BLdKY5LanA9YPnVEiQcZGKyTBI/MywwazRvkJ/Pz2G8/efZonIS6hWRz1+
	eaGR97KLVkZnDmgNwNvqg6LT9FQ2EGd1hk3L4TJhb1vFZt5ltunkwxBIEYQccg0h3oYqeufsIPM
	FILyKfmVar7tJG3WxehmZOiqF2rfNeWdN9RnO5MkTPBRrNqrTn4Rhjqo8MGDKhuDvxMPTmCm8Q7
	t6cswpcB8fEteB23dh7aTkf5LaCxmus5A44HTf3OZc6RIspHfwcaJkNhkI/QbD70m828TnQqihW
	/0dXtNbmNbRUioyWyesA7W+zgBe7VpqZXJdIv+3BRGjvnr+sjnevtN1/EFUmu2BKPWjYJpfsQ6i
	teZLNN8v3zBVqLRgVmC96+nC/1Fnbixe8acodTA==
X-Received: by 2002:a05:6000:4511:b0:4f1:5e4f:8b15 with SMTP id ffacd0b85a97d-4f15e4f90fbmr5511244f8f.34.1798393933663;
        Sun, 27 Dec 2026 09:52:13 -0800 (PST)
Received: from Abds-MacBook-Air.local ([2a02:3037:202:b991:4cff:5e0a:b02c:5f28])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm48140390f8f.24.2026.12.27.09.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:52:13 -0800 (PST)
From: Abd-Alrhman Masalkhi <abd.masalkhi@gmail.com>
To: Felix Huang <akafelixab@gmail.com>, Srinivas Kandagatla
 <srini@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, kernel test robot <lkp@intel.com>, Felix
 Huang <akafelixab@gmail.com>
Subject: Re: [PATCH v2] nvmem: m24lr: fix big-endian register value reading
In-Reply-To: <20261224-m24lr-endian-fix-v2-1-8b9af00306b8@gmail.com>
References: <20261224-m24lr-endian-fix-v2-1-8b9af00306b8@gmail.com>
Date: Sun, 27 Dec 2026 18:52:10 +0100
Message-ID: <m2jykuy5kl.fsf@gmail.com>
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

Hi,

On Thu, Dec 24, 2026 at 18:50 -0500, Felix Huang wrote:
> m24lr_read_reg_le() extracts 2- and 4-byte register values by
> casting the __le64 input buffer to __le16/__le32. This truncates
> the integer value rather than reading the leading bytes from memory,
> which works by accident on little-endian systems but yields zero
> padding on big-endian ones.
>
> Since input is zero-initialized before the read, a single
> le64_to_cpu() conversion produces the correct value for all sizes:
> the valid bytes land in the low bits and the zero padding stays in
> the high bits regardless of CPU endianness. Drop the switch and
> use it for all register sizes.
>
> Also validate reg_size before calling m24lr_read(): it must be a
> power of two and no larger than 8.
>
> Fixes: cd5c5e0231c5 ("eeprom: add driver for ST M24LR series RFID/NFC EEPROM chips")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/r/20261202123040.QucVF99z-lkp@intel.com/
> Signed-off-by: Felix Huang <akafelixab@gmail.com>
> ---
> Changes in v2:
> - Drop the switch and use le64_to_cpu() for all sizes (Abd-Alrhman)
> - Validate reg_size before m24lr_read() (Abd-Alrhman)
> - Link to v1: https://patch.msgid.link/20261224-m24lr-endian-fix-v1-1-2451ddd31dd9@gmail.com
> ---
>  drivers/nvmem/m24lr.c | 21 +++++----------------
>  1 file changed, 5 insertions(+), 16 deletions(-)
>
> diff --git a/drivers/nvmem/m24lr.c b/drivers/nvmem/m24lr.c
> index 04bec3a5b138..a892a0ecb95b 100644
> --- a/drivers/nvmem/m24lr.c
> +++ b/drivers/nvmem/m24lr.c
> @@ -13,6 +13,7 @@
>  
>  #include <linux/device.h>
>  #include <linux/i2c.h>
> +#include <linux/log2.h>
>  #include <linux/module.h>
>  #include <linux/nvmem-provider.h>
>  #include <linux/of.h>
> @@ -328,6 +329,9 @@ static ssize_t m24lr_read_reg_le(struct m24lr *m24lr, u64 *val,
>  	ssize_t ret;
>  	__le64 input = 0;
>  
> +	if (!is_power_of_2(reg_size) || reg_size > 8)
> +		return -EINVAL;
> +
>  	ret = m24lr_read(m24lr, (u8 *)&input, reg_size, reg_addr, false);
>  	if (IS_ERR_VALUE(ret))
>  		return ret;
> @@ -335,22 +339,7 @@ static ssize_t m24lr_read_reg_le(struct m24lr *m24lr, u64 *val,
>  	if (ret != reg_size)
>  		return -EINVAL;
>  
> -	switch (reg_size) {
> -	case 1:
> -		*val = *(u8 *)&input;
> -		break;
> -	case 2:
> -		*val = le16_to_cpu((__le16)input);
> -		break;
> -	case 4:
> -		*val = le32_to_cpu((__le32)input);
> -		break;
> -	case 8:
> -		*val = le64_to_cpu((__le64)input);
> -		break;
> -	default:
> -		return -EINVAL;
> -	}
> +	*val = le64_to_cpu(input);
>  
>  	return 0;
>  }
>
Reviewed-by: Abd-Alrhman Masalkhi <abd.masalkhi@gmail.com>

> ---
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
> change-id: 20261224-m24lr-endian-fix-212dc2cb4b14
>
> Best regards,
> --  
> Felix Huang <akafelixab@gmail.com>
>

-- 
Best Regards,
Abd-Alrhman
