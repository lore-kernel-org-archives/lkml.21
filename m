Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797191148;
	b=Gjjw3hqploWhdwzRSubhKmvdMdS39cl2wZYvUh6Ku9ztHkzvSmEOrjlWx5T9Y86jta0M
	 V2IOfp8FasAWZ7bM41+CZOKQOjcHJyMT8Krc5SIFHweMM0CmrKsMzaq9oW1wJ+2QwBZr1
	 hDxVG/5YhmdH5bRDGlKKhdKAcuxtNLySAhkMAhTGMwyowbiPXx8ytSbJmmOEBNDy4Jutp
	 GJxbrZvRUBnvYeif5hlLZo57n3cBgckrcn5QDvF3BPxNQdgjoiJwAlACbcL44ZOmNcHeg
	 IJd+1lIW0sYa83LMkjq0daYUo2AJXCuiehNQWzM02xBd4Rh7R2HiSLp5/I2G3d+fPUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797191148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PQlA5Bo2Cx4zwKMOPpBrHB+3ASCaJXcAM5bUkjQzQAI=;
	b=e1FumpT21IENA1sb/i1dPDSRPBpYlXJn6W1oDlCDsyOlH86/z/QFXDndkjjLvf/6A8Al
	 ZwHLwgYmOjfePTlYGoaSDPKOa9FUMy7yAid2mdic+ze0JPBVnXOyFSORPDQunIwauV/n1
	 3MTSHR+/kUP31PIlbI01Qct7pjN7+LDQ5hKBwOcyb9NdMpO+R4cbhToKMLExj9volRR9F
	 85Urk0Xm4EfP4Hn7fZVEQZQC1797qHtnTwOWl1leGh0ZQfzWkWqOK9vg0zezFsw6TdGQK
	 az8F7kuRw06KQXZGDpfFyjqMjcAwiSNhEDl7MMFts0XZlVeuFK4OGfV9VE0GV0snNdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="E9/jHHON";
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B41C606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B41C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E9/jHHON
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-923e1902276so20517846d6.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:45:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797191147; x=1797795947; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PQlA5Bo2Cx4zwKMOPpBrHB+3ASCaJXcAM5bUkjQzQAI=;
        b=E9/jHHONo49dXxlUztvhbwmRyvMZIJtWGC1HA5eBdLrc1f+RhAdduy5huz7+TTfV+m
         Q5hb5YuFiEiJsEfNIn3Knbu2pvs6kFkGHaLCTxeDO5RSXdxbjdytv7zKA4Zq2CFpgS/F
         j216CqqXiQSxfBM7U3UhM0r9zkHcaFzvaedXsdOyZ8dRqb6j6vZBP8wiiesnDRcQy+y7
         VftMQTbTaVIl/MP3pvQChANM43BYP5MmtKAZTy/o86Q3qvnXcmi6EtaLxmQODSF0Grid
         8TM4w4Imu6gfnWDq8K0MYuGhff0BNaZkBPgXGJwhUWm42X2MwP9A2VqbHetY0PB4V/82
         y27g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797191147; x=1797795947;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PQlA5Bo2Cx4zwKMOPpBrHB+3ASCaJXcAM5bUkjQzQAI=;
        b=jF5Mnnz5MzIkOnCxeEJADUm7B/b1x9Q84Oj1EtXc49J8+idakV+Wm4+jlDAXgxt1Iw
         whwFxvZN8sf2By8VveVsdLhTb8duoO6ehb35JsM+buvi2fwcWkEKHtat2mA9qrjOqHYw
         MyeXQ2dJYe1gF4k3PmCI+P2MrsCdVSJxKqWBKNWww7gVDO75wE+lDrN3sBJCwqoYHBnF
         kikLWbKqsxeV+0dsx6qRQrYToK0jR0cyC5QHTNLTNs+LhWmkqx2rdXvqOQpJp87bBqnB
         o2HjrD+jEEusBmRucu1sM+NIxq87NinsXwypkvECJ1bFq66E9Rp+F6m2ravphKN4jjdN
         t2tQ==
X-Forwarded-Encrypted: i=1; AL+hErHGsDZMKJ7/2L4vnWKU4Ve37GboxPS7E1S+LiyzjTfpPHq7IfyDU0IRjWuhvN5kiyBWiwtLQiVIZNESipY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwg7otKfHkrw00b0zeZSfYu5/vbvUGhS0Ljgc06WQ/ee5voOJw
	/AvCTpUp7qvs3iT6JRYb3dN7QlNmHoaTghDnNPxtk8LdO20S5NoDDPJu
X-Gm-Gg: AZFdTZco8pC1JG6uVxqeZGhLzuEUCOLRqwZozn8zsJ1pyZkJo1gXEkQoJA7mb4JVMVi
	E9AgH+Pzc7MijaqD6MwS7kX2/xxIkRfylPblUis0mvu3RaLJ3nME6LE9bqpvSw39tmaiTyBZFr/
	7W/fGzgZYoDRQ2wZSVkhKiXX5K5sbJECm53WAzUejRa9k4wOmzlbfGfTBC/kk3chHikYNUIgG07
	gjhVIoqfxF8reYpcETzXmjnHySJa+4WlRRluw+GUs6gKwb6tC1yAl3TnRNJjBsnnhS2okt4FqWc
	LleyzR7ztQAjNAZ+AOVRuiJrjPJawEEIntQKXrrI6sSjhR5RiFnoWjdA5LwIO4HCvZkir2z6sBB
	2Uuqe3qCDajPFuTwAvzCkABJ4muSARZacco8bkK8x0uJGyDvhZJXvUCFB3+sMyQtcuotLb4XyXd
	OYqUS6H30y/oLN+DD2pTTsGG7hmuJihtSeS6DI1RzWPFtGaWivw2YJNK5JJFWkGV1UFWdhqQOQw
	TweBNaw8n64Z4WFrpvXxsfO+7BW+zkDGhXp7mIee3Qhf/YPcA6PMCrhtmtfV5p99BRUYq2N2p2k
	c6Zp6St0BYw09PjI9nBNoD4VZULM/UGMusRoNxTUFdAGS8L6vq0KOZuhhK78L1l3mAIIOOhrZtV
	W5EE0LuxTiaM+yzxQXxDroO5/3QTr+b/LsA/7IFqL/0eVUxa9fnO/Zc1CDaS0DhiHjc60oma3w0
	Xk2wTECITfIeKy3xiyAvE=
X-Received: by 2002:a05:6214:5f07:b0:917:bfa7:2598 with SMTP id 6a1803df08f44-923f5e0516amr103079726d6.18.1797191146972;
        Sun, 13 Dec 2026 11:45:46 -0800 (PST)
Received: from [10.110.1.132] (pool-108-26-173-186.bstnma.fios.verizon.net. [108.26.173.186])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407c6a392sm19141246d6.37.2026.12.13.11.45.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 11:45:45 -0800 (PST)
Message-ID: <642130c9-d5b1-4840-8b14-f3b8842580a3@gmail.com>
Date: Sun, 13 Dec 2026 14:45:44 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] power: supply: surface_battery: report the UEFI battery
 limit
To: Emfox Zhou <emfox@debian.org>, Maximilian Luz <luzmaximilian@gmail.com>,
 Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org, platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261212093809.505987-1-emfox@debian.org>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20261212093809.505987-1-emfox@debian.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Emfox,

On 12/12/26 4:38 AM, Emfox Zhou wrote:
> The Surface UEFI battery limit is a firmware setting: when it is enabled
> the EC stops charging at 50%, when it is disabled it charges to 100%.  The
> setting can only be changed in UEFI setup; the OS cannot change it.

I gave this a test on the Surface Pro 11 (Snapdragon, X1P-64) as I was
curious if it would work on the ARM Surfaces as well. Seems like it 
does, the same variable is present with the same GUID and layout as
your SP8.

On the SP11 Snapdragon the read goes through qcom_qseecom_uefisecapp
and not UEFI runtime services. The patch works without issue on my
device:

  limit disabled: charge_type = Standard,  charge_types = [Standard] Long_Life
  limit enabled:  charge_type = Long Life, charge_types = Standard [Long_Life]

[...]

> Tested on a Surface Pro 8: with the UEFI battery limit disabled the
> properties report Standard, and with it enabled they report Long Life while
> the EC discharges to the 50% limit.

When plugged-in with the limit enabled in UEFI the battery reports 
Discharging as you described.

A few comments below.

[...]

> +	if (status == EFI_NOT_FOUND)
> +		return -ENODATA;
> +	if (status != EFI_SUCCESS || size < sizeof(u64))
> +		return -EIO;

Looking at power_supply_sysfs.c::add_prop_uevent() it only tolerates
-ENODEV, -ENODATA, -EINVAL. Returning -EIO (or -EBUSY) here would? fail
the whole battery uevent, would this stop userspace from seeing changes
in capacity/status and not just the two new properties?

[...]

>  
> +	if (psp == POWER_SUPPLY_PROP_CHARGE_TYPE ||
> +	    psp == POWER_SUPPLY_PROP_CHARGE_TYPES) {
> +		bool enabled;
> +
> +		status = spwr_battery_get_uefi_limit(&enabled);

Would it be simpler to read once at probe since the setting has to be
changed by rebooting into UEFI?

The driver could then only advertise the two properties only when it
actually exists (not sure if there's models that don't have it...)

[...]


> +	bat->psy_desc.charge_types = BIT(POWER_SUPPLY_CHARGE_TYPE_STANDARD) |
> +				     BIT(POWER_SUPPLY_CHARGE_TYPE_LONGLIFE);
[...]

Not sure if userspace UPower might treat this as charge-threshold-supported
https://gitlab.freedesktop.org/upower/upower/-/blob/v1.91.5/src/linux/up-device-supply-battery.c#L468

if there is another way to implement this without charge_types so it doesn't
trip up userspace.

Thanks,
Haipeng
