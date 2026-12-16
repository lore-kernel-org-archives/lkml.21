Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388940;
	b=f4q466Cm+9CRJFBkLwDAMpm90O/ThvimjMPY2fKqT+Vuth2uG7sA75dItw44g/GDw6F3
	 +AjB7ksrOc4/gvaqIA2pHMUrGXr4Llbnkhx7WliYeRyoXm4UxW9GOY53A4mVZtyQhRjTe
	 wtVOb56olMwlZBXz6fdRUla+/b1FPxd8JjDfhM6AGzOqUX4TUJXCVnXemGel/RasRbxbp
	 TPKnZQsrILv56IgV6jhl7HB6tutL/9bTx6FYyTQAjm2j+vF+3kn/kY3LFwm6cHCyv5GVZ
	 mjjDYCKAmJPlhhEm9T8AKNWug9iVrVitaLw4DKc1emOIUQo4AnFGmf6LP0FEgAjz3Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type;
	bh=R0pJ9+kdSrHArHWnxW++rz/KF+YUsf/Oto729iAWarc=;
	b=dGzGnyeOEExBr1Uwz2vKcZRoQ13NJ/7b2g87aeu8jZdOOd+l90oxNludxZ2ZWC/KWaIo
	 TN7sVnKsDKghw+QKAjTM9M6lSgL09Tl4HSW3rd1L8fKvx63vO3ylKQKZkiCu4BKwmmXhy
	 5qRQMSZVBqu4G98lXTkUz7LvAahIOAFB8GqIj0kZ3cbJ8NoqMnnId3Vks/NyC/riJbS2g
	 chHeW5anDzAEJZLmSlExvCgjsGILVuMvyMv61CY3Ytx7TBJOP/Zx3spHMJwIGnG0pn3Tv
	 Uxmxj2kDvzdlFvM0B4s18lBsjtqn/CY+oS3BGdsqHXHeru3gohuA0VA8O/xKcvrLK6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P9TaNDfX;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E02B606A33C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E02B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P9TaNDfX
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2af4c8d00so2676537c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388937; x=1797993737; darn=vger.kernel.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:date:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R0pJ9+kdSrHArHWnxW++rz/KF+YUsf/Oto729iAWarc=;
        b=P9TaNDfXagO9y+Bc9kFL08VVKgBtKAXUX+N9abOsSe6GSo2R/m8MfSm0W+r/YvtEPM
         QgV5Y74FdkC8IVi3baN+l9W7g7P3mZGg57NrS7rgQen8/4/Ts7mnvGpOFO0Z6FwEQBrX
         ZKEZlwpCBbQqR/hB21Cfdm92AWKzJbs9Ad2yhxAZKQWrazvjLLa1pvU3DGbn+I4zneMr
         J6XNKVIlM9naQCl9WjfWmHOC5gc/P+ZIIYPs5f33hytMbO8Ey+zM1C2FtqaQ9lTtrNx4
         LsrIq4D/YinkePWz81zoQbivZBZnYorrehz2H0O56+/tkLjGs0LhGhjHAMrzgsC5wP2j
         gANw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388937; x=1797993737;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R0pJ9+kdSrHArHWnxW++rz/KF+YUsf/Oto729iAWarc=;
        b=ybjbaJ93O7Kr+mcj9QG6wChCqe6CJ8vqMOwFHlOSnETOhLrtNulnqeyFCl59Mt+eiE
         XIlsWbtaP3IQBBoSoZOd92GzeWv+cIfIv3bGVqpC4MYuL80q0OmP9yR6kjmtqvY5c2fC
         ARQqRRIMaIMEcfPWgbgaytTvMDvPgay+ZKoJrirmBK0KMnVCUsaLQNxABR6yNqrPoL5g
         jWl45mIijaUyvhED3Hem/7OHDwPPUGRM54rGeByS3VJuk5+2XQUbDawIkplzL/P2Cun4
         U4k1zkD8AiF0vRqBIYtje6B0qK1VhXc1PgprY9v0ZrNVkikSW39AJ/+HG2NTw/HUd1q7
         5upg==
X-Forwarded-Encrypted: i=1; AL+hErFtba6gJ/eQHq2RndMlHR4mZORWE23U0BvKLOE7nJ+zY4SddMyATbUsNbjbCzMGl8vHUBBZAAF7mKR8xAE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiGm0NIygBoVSz9gwULG348itIO9q87s912xziUp7NJtM/qBHR
	q3fKRnYNmzYoGrkr5gCrIbpyOI/VNPqVZr5K5YRk9DgR9TvWrgOv+FjIkm5yyw==
X-Gm-Gg: AZFdTZer+smTdwHp4yAbV/mL8qxSktdRRcE3SGJlGwKioIvG+vgCyO+vxNs6ppfOQ3p
	xTN1sx326lbgszPBVCP6Jf9jFrQKrkaG7UccxgjaGpYy9Xtxci3+GrjXEQt8wWRZVeEUekY/fnz
	Xb470tXLtKg4L6weGNLNxFkSdOFXB54yrctQhAj5uspZpk7nMMrS2FFABCKs8xAzDyc66oxMDH9
	Lw0sgH+QX80GFdx5QbFhBVZc9nr/4LhDam9vjuZGRBzZaucEB49PjiGLO62Hc8NJGP3bJm0Emse
	VCsHD64eMLwiFIfv2a2qt6wc2KeIKGFxM3jvp7JhtTUfcNv+7UeEzVlLBaScDzW6vak9HiY4U9q
	iLXj3+EV0pxPzSsNY08WXey+GRwnqhs7Ze9kG5/UlAmqSz035+TqTBgXsLJsUb123oDSCvcYZU9
	XQlQrJTxcgr16+u+i/tqvx99ug0aVgYZPKPvDykmU/xKPsoKA9Gi+txVr7WsrmKadIZypKWnPrg
	rMdLn+C3r+1+P1ujUwxOZSgDFXiyCDdn58gAIz6fxRfR8ypFo6utrOGyclfEcDT/Yne8Jc4/GNz
	XSqis1rBSJVAKYYyBwqg+3Lnn/UqKjBf2YdrQ4xSd4wuVBLXbk4q
X-Received: by 2002:a05:7023:cc9:10b0:1b5:283:79c8 with SMTP id a92af1059eb24-1b8e6e7d9d0mr843794c88.4.1797388937096;
        Tue, 15 Dec 2026 18:42:17 -0800 (PST)
Received: from wg-vpn-sf2 ([138.197.218.192])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm7707743c88.6.2026.12.15.18.42.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:42:16 -0800 (PST)
From: Vincent Li <vincent.mc.li@gmail.com>
X-Google-Original-From: Vincent Li <root@gmail.com>
Date: Wed, 16 Dec 2026 02:42:15 +0000 (UTC)
To: Huacai Chen <chenhuacai@kernel.org>
cc: Tiezhu Yang <yangtiezhu@loongson.cn>, Xi Ruoyao <xry111@xry111.site>, 
    loongarch@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1] LoongArch: Make ARCH_STRICT_ALIGN configurable without
 EXPERT
In-Reply-To: <CAAhV-H7NA=-bdQUjRwqpX+H0J1qi2yOcbrzqiWBh98-1crt3iw@mail.gmail.com>
Message-ID: <a65732c6-95fe-4ee-c297-45b4c3551e2@gmail.com>
References: <20261207102129.29681-1-yangtiezhu@loongson.cn> <CAAhV-H7NA=-bdQUjRwqpX+H0J1qi2yOcbrzqiWBh98-1crt3iw@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1446115190-1797388936=:8008"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1446115190-1797388936=:8008
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8BIT



On Thu, 10 Dec 2026, Huacai Chen wrote:

> Hi, all,
>
> First of all, as I said again and again, don't mix kernel default
> config and distribution configs. Distributions are free to remove
> strict align if it is supposed to run on UAL-capable platforms only,
> but kernel default config should keep single kernel image rules. As a
> kernel developer, you may meet any kinds of machines, a bootable
> kernel is very important.
>
>
> On Mon, Dec 7, 2026 at 6:21 PM Tiezhu Yang <yangtiezhu@loongson.cn> wrote:
>>
>> Currently, the prompt of CONFIG_ARCH_STRICT_ALIGN depends on
>> CONFIG_EXPERT, which implies that ARCH_STRICT_ALIGN is only
>> for expert users.
>>
>> However, most modern mainstream Loongson processors natively
>> support unaligned memory accesses in hardware, making this
>> strict alignment requirement unnecessary on these platforms.
>
> Even if 99.99% processors are UAL-capable, a single bootable kernel
> binary is still the most important thing.
>
>>
>> Removing the CONFIG_EXPERT condition makes ARCH_STRICT_ALIGN
>> a regular configurable option, which will always be visible
>> when running "make menuconfig" even if CONFIG_EXPERT is not
>> set, allowing normal users to disable it for smaller kernel
>> size and better performance.
> As Arnd said before, CONFIG_EXPERT means "you should really know what
> you are doing", which implies that if a user build a unbootable
> kernel, that is his/her own responsibility. But if you remove the
> EXPERT dependency, then an unbootable kernel is the kernel
> developer/maintainer's responsibility.

I recall I need to have CONFIG_ARCH_STRICT_ALIGN on when testing BPF, but 
I am not aware that I need to have CONFIG_EXPERT, the config I borrow from 
Fedora may just have the CONFIG_EXPERT on. I assume there is already some 
kind of message clue to notify user to turn CONFIG_ARCH_STRICT_ALIGN on, 
user need to turn on CONFIG_EXPERT?


>
> Performance is a goal of distribution configs, but not a goal of
> kernel default config.
>
>
> Huacai
>
>>
>> For example, disabling CONFIG_ARCH_STRICT_ALIGN with 64-bit
>> defconfig reduces the vmlinux text size by ~583 KB (-2.35%)
>> and total size by ~602 KB (-1.17%):
>>
>>   $ size -G vmlinux.before vmlinux.after
>>         text       data        bss      total filename
>>     25396168   25552384    1788916   52737468 vmlinux.before
>>     24799352   25542121    1779700   52121173 vmlinux.after
>>
>> Suggested-by: Xi Ruoyao <xry111@xry111.site>
>> Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
>> ---
>> Previous RFC discussion:
>> https://lore.kernel.org/loongarch/20261205100121.3605-1-yangtiezhu@loongson.cn/
>>
>>  arch/loongarch/Kconfig | 2 +-
>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/arch/loongarch/Kconfig b/arch/loongarch/Kconfig
>> index b5ed4881d3c0..0ef660594022 100644
>> --- a/arch/loongarch/Kconfig
>> +++ b/arch/loongarch/Kconfig
>> @@ -603,7 +603,7 @@ config ARCH_WRITECOMBINE
>>           You can override this setting via writecombine=on/off boot parameter.
>>
>>  config ARCH_STRICT_ALIGN
>> -       bool "Enable -mstrict-align to prevent unaligned accesses" if EXPERT
>> +       bool "Enable -mstrict-align to prevent unaligned accesses"
>>         default y
>>         help
>>           Not all LoongArch cores support h/w unaligned access, we can use
>> --
>> 2.42.0
>>
>
>
--8323329-1446115190-1797388936=:8008--
