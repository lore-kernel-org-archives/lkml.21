Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857474;
	b=rxado5WY+LYf6OkTzpp5W6zA7LOlmpalbd+KUde9E0wzvDF73fxZrVWt0OVj0HIjwvQo
	 UEAJ0G8MtkOKfUl4z9ByFNbJVJzkE6RI3EyBDBVLX90HJuRRJECYVPc9w5ofG9udTslqN
	 1S3+wLRb8G9GLmuodWp7Doh5dfm1Yc51R+11yjTtPgGYJPeONkGGkDs3QPiOY++YrIKLn
	 oPQOPzs7PwGhIetn6Oqrss/qluCBWCAo60CyES6rQYSkvM1+2QIkQza7l3fuFtUn+Dyjf
	 soPfigCCb4hDsaLzridaHbkukUIvf/8ww8AKMcynXHjCPi+dugpj8D78iOMMKJTf2dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857474;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=01NsStWX+AFI5oSDP6DTscfVbw3MEhLBQEANkhJlCNg=;
	b=VaX2RcYxDtOcTfmUZZWD4oQQJJQB+bnBybmPpykccEGSzXk9lL2R4wKr3TUADMC+EVk8
	 T9x3xPk1yk8ODO3xXplwPUCCWQelUIpkgH33OazWOlipQGjKwQWr2UuD/iSikp7RGwRte
	 Y5ZtnEWSMvDEv36CmD7VFGIDdA5BhUK4c89uca+c6d4c3nDTDHT6cmEFPsRXf7TI+9gWc
	 4BiEpHQDaeelv2He344VsymeaHHXO0jCNHd6qKk6rgNaGey75Rv7h1FrDygJD+8fcPXXN
	 1B5JPkNDklYevMYD1kZy6DgfZrf8vMsU2PXlzFDY7duzTVhPDro9orHkbY3ZHwnwvqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ShF1TKb8;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7482606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7482606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ShF1TKb8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797857471;
	bh=Y7/wrsiKjILshNPJ5vHx7nVsRlKZBgPNMzAj1BySV18=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ShF1TKb8kPMuZjFfk6qY+rx58ELuwbSvS/qtSFuE6jfA44LIf58GI3p6O9QIyO11V
	 VZ9cueKTQfvQDn5YfeHeZfjq4ZIOh4qJCRdGD4IrbTUTy+obz0kz3rYB8NmHF1hgOe
	 pz5zn0wzfe40EffQVQT6YUfh6XDvcoX0pgv8THrnEVFWWmhmCoWf0wUGjkNtou+Y2R
	 uAUMTrZRBVU97hN8OSxSf0uUemwbESpfIjySJ0JBxDngv51VTm/OGEiee5YyU36PVY
	 BXrCKUCTR8QLevuxSn9Fzt8xrVe3nnZ6fiG6XXWOfCpHzvWGvbNjucDRhozYxgmfGP
	 2c7tVcyA2jpwA==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id A4A5D17E04DD;
	Mon, 21 Dec 2026 13:51:11 +0100 (CET)
Message-ID: <b49a21d4-aca7-4558-b106-839a23fa9b2d@collabora.com>
Date: Mon, 21 Dec 2026 13:51:11 +0100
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
Subject: Re: [PATCH] ARM: mediatek: check ioremap() return value before
 writel()
To: dave mad maxXx <davemadmaxxx@gmail.com>, matthias.bgg@gmail.com,
 linux@armlinux.org.uk
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
References: <20261220153805.26011-1-davemadmaxxx@gmail.com>
 <bac3374e-e05f-4377-b957-ca425a739d82@collabora.com>
 <CADy8qZisoJK_MWHgp3H=8MbjPNYoYadr6KPT=VRZUjqwdVYu=g@mail.gmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <CADy8qZisoJK_MWHgp3H=8MbjPNYoYadr6KPT=VRZUjqwdVYu=g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 12:55, dave mad maxXx wrote:
> Hi Angelo,
> 
> Fair point -- I actually received similar feedback on another early-boot
> ioremap() patch. At init_time, if mapping a single fixed page fails the
> system is already in bad shape anyway, and skipping GPT6 enablement would
> leave the arch timer clocks gated regardless.
> 
> Please drop this patch, and sorry for the noise.
> 

No worries, it happens.

P.S.: For the next time, you should use your real name also: fix your mail client.

Cheers,
Angelo

> Thanks,
> David
> 
> On Mon, Dec 21, 2026 08:15 AM, AngeloGioacchino Del Regno <
> angelogioacchino.delregno@collabora.com> wrote:
> 
>> On 12/20/26 16:38, David Maximiliano Hermitte wrote:
>>> In mediatek_timer_init(), if ioremap() fails and returns NULL,
>>> writel(GPT_ENABLE, gpt_base) dereferences a NULL pointer.
>>>
>>> Warn and skip enabling GPT6 if ioremap() fails.
>>
>> How can that actually *really* happen?
>>
>> Cheers,
>> Angelo
>>
>>>
>>> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
>>> ---
>>>    arch/arm/mach-mediatek/mediatek.c | 3 +++
>>>    1 file changed, 3 insertions(+)
>>>
>>> diff --git a/arch/arm/mach-mediatek/mediatek.c
>> b/arch/arm/mach-mediatek/mediatek.c
>>> index fd3a8834f..b3d22eb3b 100644
>>> --- a/arch/arm/mach-mediatek/mediatek.c
>>> +++ b/arch/arm/mach-mediatek/mediatek.c
>>> @@ -26,12 +26,15 @@ static void __init mediatek_timer_init(void)
>>>            of_machine_is_compatible("mediatek,mt8127")) {
>>>                /* turn on GPT6 which ungates arch timer clocks */
>>>                gpt_base = ioremap(GPT6_CON_MT65xx, 0x04);
>>> +             if (WARN_ON(!gpt_base))
>>> +                     goto out;
>>>
>>>                /* enable clock and set to free-run */
>>>                writel(GPT_ENABLE, gpt_base);
>>>                iounmap(gpt_base);
>>>        }
>>>
>>> +out:
>>>        of_clk_init(NULL);
>>>        timer_probe();
>>>    };
>>
> 
