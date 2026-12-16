Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390007;
	b=RPxmOGOONN/u+VmwDU2k0yM3rU3IjZ8UR6sbYrEr00T7vo0UYXb1aIKV23cqueIYBo4z
	 vHrdt3m4nXFIQDUD/58GXBX/6tscK4Z9TtDZgj+9eBWJt4FHrut1oSEO+a39VAMKY2x/V
	 09+Gm/alk1YEbn4Zr2u0UiKmXlSBmqnosyHzw0Y6K1YLmzy7BHDwjkqzXx2C1Td5cvvkn
	 mHBxmJNnun5aylsPOCgBeZcAubuk3DF9OxNLO6fkzDtkOxhrFlCVptwPG3SxyMNP2Sbx7
	 e54VivJY0jW9YXiJo0I8DNZey30xgYtqQRE70zVstJilaj1BHsYGK+6LJd+xSGQvVfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type;
	bh=f5TbIIJcWZjrIlei2TnCtuVvRLOrogXDSOBsrftOjUc=;
	b=oPrsWOQTXWOeVUERKsbCTTyI/aSD/UAe1Eyzukxkc/yM81G0HS61gDGfITGBjczJu0U1
	 9QTasyFaNICdjNp/gbcNQzOAuuHkwcF+FmnILa9hXmjE/8x5Ti/27A8k042I92CO/qyeV
	 9i75osVJk7Y7874vyJxXKa2GjeEPbcwOKKMLPF/8+XL1ygiSvU69Ln1StrpG28eErg6wi
	 RIKSx+gbR5jmw25CmHVR9V/CQzOf9eGfCf74pzR9K8EszQ2RENDZc4qYAx791P3ZMz46Y
	 ejGlDJ4ydWB0+1Z/GR6BV9UL8max+bPOHFVtr9DP1lcK2cfWlT7qQju5Du4V7rw4rug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkRzHA+a;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D5A606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41D5A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkRzHA+a
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a43c0b706so2315377eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797390005; x=1797994805; darn=vger.kernel.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:date:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f5TbIIJcWZjrIlei2TnCtuVvRLOrogXDSOBsrftOjUc=;
        b=hkRzHA+aZ4k3DlJJHrB9l9UTrs8M6AWbE/X2ktbKjrK8ISYDILgshGlyZFQI4T8jTg
         vX64PzuEv1ofCnM7g+tOirwhdD2iQ60YhQhORklx4YytPxUJbM0Pp76U+o1cq2Tq+0lq
         Bs+rP47okoZGF3CkuwanLEGvNlMfrF0GusHJ7OdmiigDev0yEjIASIn2AbXOZnEpKpPl
         HTf+tX5ePVYzGDHD5XYB8l2Qyn3HUJO6bVSfDeKJrxd8+VPlamGp0aCNO5qMcACXpvKX
         oksycZRUaOMyQpny4z1edEFAC4fta4sp11G/h7Unio+z3/J9tlcUouwm847Rsu2cTWo7
         b0jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797390005; x=1797994805;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f5TbIIJcWZjrIlei2TnCtuVvRLOrogXDSOBsrftOjUc=;
        b=2AniF+0Hi2K+I0JZwNWJincMcAeyjVVis8yzjwE/Kt+3RCOJhwVzWntElHl/xBfy3K
         2g4NW533dg/HF48bzyTGODdCSjiTFLEr/F7WHy0PiQr81lh4I3dIR2aQ4xh6P9DQd5tV
         cPSFG3kOqz8qt+ooV5vh9BqB3CR4Kueo12k2wRFX45kTR+1jkQ87QwL591Ayf1Ajheux
         zyJQWgYq9o1hFciMltu+SebaSZF17c8Q9SlGOaBplKkjhIAkT8bNOSOlf4Vexo0srr+d
         llLRzQx9wiVRXzkrisOt5vHFgETwEucgbjQW3UlUjZqDgLguLIYFULhh/hUllIZxfOJ7
         HpAw==
X-Forwarded-Encrypted: i=1; AL+hErHpxojI/XsF0391e/IHYK1vPvSihjjdGqGEI345Ct/Ybv8kyVxOi0TKT2qLvuJUKWq7L9N6U7gUg6La+K4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbmcVkM4XXW6yKJET33mbsN+pl8Y0kerVYzBc33RQSQdJk73/P
	Do/PTlO1Bv1EaDbag8oZWqeEmZ6s9ehIji4p7ckN9UN8fZbUzd8S6US9
X-Gm-Gg: AZFdTZce8VD2+KRb3BncjaMHNtWlJoK67fy0YZiU13ghI+vZoxuZbSKsxVZFeJsY5hP
	ncxglfyTL+pAmGhYy37cZcePpHIoaIhQCQNeJ5LZdN072FYvdhssxcbZp0HcYpzLmLQad2+ytkd
	3cQukxW9znoLlIaV2UxNNyl2NUw7S2qI8L+wAvy6nyiWa+3nTA9dDSWFCqbq1K+QdpHqFkPtKwe
	uD8RCyA1GdPvZYPpAQ6dWmfl5T1WkPVoXjL5Z2tEm3OeqU2WZTZ+LuCVMzjKYn0OUz2uheU09g7
	XIWOf/C1MZGv1Rha+MguwwVoCn6d29ll+wqzPgphA8ZCgcROlTOXfw+InwKaI1N953GNLSlLJCX
	KRZeB+mSdwSkhk8/t1OiaxL1tJOCYCbHlXqsPZ7IzFjRzDpffz7rPaWujdJ86iy9evcfp3tquD5
	MxR3h6g9tCvof0BgClGJxXP6BnT0LZ437adIJlghnytTqJkcVV2rLwN/Ru0vjtmvMWHlPIhbVKE
	TJxZn6NDtmj8xLSd3V/yDC1Y94859dYof7Q7KgG/IVGBI16FOxae30WVEO+6A58zMNtFyBwieWT
	VTilSZ/bnGuXWPrmsN/x+I7fKXSoSO9FL4fX1rviRKE8xT4qqtg=
X-Received: by 2002:a05:7300:c86:b0:38a:3d57:ac0 with SMTP id 5a478bee46e88-38a57151d86mr960753eec.0.1797390005038;
        Tue, 15 Dec 2026 19:00:05 -0800 (PST)
Received: from wg-vpn-sf2 ([138.197.218.192])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm8614775eec.11.2026.12.15.19.00.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:00:04 -0800 (PST)
From: Vincent Li <vincent.mc.li@gmail.com>
X-Google-Original-From: Vincent Li <root@gmail.com>
Date: Wed, 16 Dec 2026 03:00:03 +0000 (UTC)
To: Vincent Li <vincent.mc.li@gmail.com>
cc: Huacai Chen <chenhuacai@kernel.org>, Tiezhu Yang <yangtiezhu@loongson.cn>, 
    Xi Ruoyao <xry111@xry111.site>, loongarch@lists.linux.dev, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1] LoongArch: Make ARCH_STRICT_ALIGN configurable without
 EXPERT
In-Reply-To: <a65732c6-95fe-4ee-c297-45b4c3551e2@gmail.com>
Message-ID: <6223a842-594-13a7-ef83-d023be7dc656@gmail.com>
References: <20261207102129.29681-1-yangtiezhu@loongson.cn> <CAAhV-H7NA=-bdQUjRwqpX+H0J1qi2yOcbrzqiWBh98-1crt3iw@mail.gmail.com> <a65732c6-95fe-4ee-c297-45b4c3551e2@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1713394806-1797390004=:8145"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1713394806-1797390004=:8145
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8BIT



On Wed, 16 Dec 2026, Vincent Li wrote:

>
>
> On Thu, 10 Dec 2026, Huacai Chen wrote:
>
>> Hi, all,
>> 
>> First of all, as I said again and again, don't mix kernel default
>> config and distribution configs. Distributions are free to remove
>> strict align if it is supposed to run on UAL-capable platforms only,
>> but kernel default config should keep single kernel image rules. As a
>> kernel developer, you may meet any kinds of machines, a bootable
>> kernel is very important.
>> 
>> 
>> On Mon, Dec 7, 2026 at 6:21 PM Tiezhu Yang <yangtiezhu@loongson.cn> wrote:
>>> 
>>> Currently, the prompt of CONFIG_ARCH_STRICT_ALIGN depends on
>>> CONFIG_EXPERT, which implies that ARCH_STRICT_ALIGN is only
>>> for expert users.
>>> 
>>> However, most modern mainstream Loongson processors natively
>>> support unaligned memory accesses in hardware, making this
>>> strict alignment requirement unnecessary on these platforms.
>> 
>> Even if 99.99% processors are UAL-capable, a single bootable kernel
>> binary is still the most important thing.
>> 
>>> 
>>> Removing the CONFIG_EXPERT condition makes ARCH_STRICT_ALIGN
>>> a regular configurable option, which will always be visible
>>> when running "make menuconfig" even if CONFIG_EXPERT is not
>>> set, allowing normal users to disable it for smaller kernel
>>> size and better performance.
>> As Arnd said before, CONFIG_EXPERT means "you should really know what
>> you are doing", which implies that if a user build a unbootable
>> kernel, that is his/her own responsibility. But if you remove the
>> EXPERT dependency, then an unbootable kernel is the kernel
>> developer/maintainer's responsibility.
>
> I recall I need to have CONFIG_ARCH_STRICT_ALIGN on when testing BPF, but I 
> am not aware that I need to have CONFIG_EXPERT, the config I borrow from 
> Fedora may just have the CONFIG_EXPERT on. I assume there is already some 
> kind of message clue to notify user to turn CONFIG_ARCH_STRICT_ALIGN on, user 
> need to turn on CONFIG_EXPERT?

Never mind, I just asked AI and AI gave the clue.

>
>
>> 
>> Performance is a goal of distribution configs, but not a goal of
>> kernel default config.
>> 
>> 
>> Huacai
>> 
>>> 
>>> For example, disabling CONFIG_ARCH_STRICT_ALIGN with 64-bit
>>> defconfig reduces the vmlinux text size by ~583 KB (-2.35%)
>>> and total size by ~602 KB (-1.17%):
>>>
>>>   $ size -G vmlinux.before vmlinux.after
>>>         text       data        bss      total filename
>>>     25396168   25552384    1788916   52737468 vmlinux.before
>>>     24799352   25542121    1779700   52121173 vmlinux.after
>>> 
>>> Suggested-by: Xi Ruoyao <xry111@xry111.site>
>>> Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
>>> ---
>>> Previous RFC discussion:
>>> https://lore.kernel.org/loongarch/20261205100121.3605-1-yangtiezhu@loongson.cn/
>>>
>>>  arch/loongarch/Kconfig | 2 +-
>>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>> 
>>> diff --git a/arch/loongarch/Kconfig b/arch/loongarch/Kconfig
>>> index b5ed4881d3c0..0ef660594022 100644
>>> --- a/arch/loongarch/Kconfig
>>> +++ b/arch/loongarch/Kconfig
>>> @@ -603,7 +603,7 @@ config ARCH_WRITECOMBINE
>>>           You can override this setting via writecombine=on/off boot 
>>> parameter.
>>>
>>>  config ARCH_STRICT_ALIGN
>>> -       bool "Enable -mstrict-align to prevent unaligned accesses" if 
>>> EXPERT
>>> +       bool "Enable -mstrict-align to prevent unaligned accesses"
>>>         default y
>>>         help
>>>           Not all LoongArch cores support h/w unaligned access, we can use
>>> --
>>> 2.42.0
>>> 
>> 
>
--8323329-1713394806-1797390004=:8145--
