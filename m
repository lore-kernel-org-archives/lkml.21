Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858824;
	b=5JbKB5C4LnPooy9ovgeY4rF60pvwnq1RrRblYH0AQBSdyOC0JaWncFx1kVhflbHCpeIe
	 KyBQijYn7j+0Ey4AYBAUC5d/w8vfXDynGnMAe+9p0leMcQEA8SGJRgxKcM5HkRB5uu9va
	 4ISQ2E1yGtIcpTJCGdsGRh4ZafVJlXdaAUZGQjym+nRoWc5Tuu1CbC3mdtIcIT7hGd49f
	 yNUKzgExiu97zSsmiu8TOs3vbnZfGVO82B9Ym98Djiwtabkm54TUYjXrY5Zb2G+FjznQS
	 3VJ38AZV80PxAGFoYpoUnnQrRxW9BkALdWf6sCk+Lv/dcAXcV67U5BTcRYK+a7+M9EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858824;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=+NXY4gBnuWG8k1vQNP2iQFcUHenXIbjKgvZTc9VuYgQ=;
	b=DgGtMG5FkZU+YwFlEstoKdZbVBpMBK+GM6Ggtq5BJZo1x2G68uObCYynqJuKiHj2zrK1
	 nnDef630XnnSFoyNBx5pRtIbbUVjojpi/IRkmOzEsMcni+SUQ3zA0WnwBrsqnf9aaUytg
	 hRTnuug4qCktcXCg1nFfgRfe0hmnC1niWxs/Eg4fCZK9v9Msb2xV3GJD4T16WlBWcEoI+
	 JsXe5xQsLh+VPunhpFjqyq30mGkT+H7P7sabsQ7L5NP5S3EuPhVdmJsxpx9j7wyLEwCvM
	 dpsFR6n8WM5FD0Iw6JPyZCLasoT9AciseYfThqGX1uH6OVpmhu3TiHdx0XrqG/1qkzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WCcxw+hL;
	arc=none smtp.remote-ip=91.218.175.149
Received: from mta0.migadu.com (out-149.mta0.migadu.com [91.218.175.149])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860F4606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 23:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 860F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WCcxw+hL
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=9UKbSwQTWQmXt6mwBxqhYrK7aPHieyLlTeSN4Z+0gtw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796858821; v=1; x=1797463621;
 b=WCcxw+hLq08FA7fWn6MnGtPa9BQzuwrYPTZAmdH3+uVaak2Ja0//huTSd7QUY0ngaoZ7/67F
 0Pbo5p4/PEluzYqKSSyYh0Q0xzfwN/lPhimVGmzqCqfLUE274H+PWLbz1fRsvex7znP9MC/FYeY
 tlRMYqpjJFoC9nNEKqwKbCqU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c93a1d489d16d057;
	Wed, 09 Dec 2026 23:27:01 +0000
X-Mizu-Trace-ID: c93a1d489d16d057
X-Migadu-Flow: FLOW_OUT
Message-ID: <8fbcbd0e-2728-442f-b76f-5e09be320ffa@linux.dev>
Date: Thu, 10 Dec 2026 00:27:01 +0100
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
Subject: Re: [PATCH] platform/asus: asus-wmi: Restore mic-mute LED state after
 resume
To: slavabirin1@yandex.ru, Corentin Chary <corentin.chary@gmail.com>,
 "Luke D. Jones" <luke@ljones.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
 Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
References: <20261208-for-next-v1-1-f1e8df2df195@yandex.ru>
Content-Language: en-US
From: Denis Benato <denis.benato@linux.dev>
In-Reply-To: <20261208-for-next-v1-1-f1e8df2df195@yandex.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/8/26 09:14, Slava Birin via B4 Relay wrote:
> From: Slava Birin <slavabirin1@yandex.ru>
>
> On the ASUS Vivobook 15 M1502YA the firmware turns the mic-mute LED off
> across hibernation. After resume the microphone is still muted and the
> LED class device still reports brightness 1, but the physical LED stays
> off until the mute state is toggled again, so it no longer reflects the
> actual mute state.
>
> Set LED_CORE_SUSPENDRESUME on the mic-mute LED so the LED core turns it
> off on suspend and re-applies the cached brightness through
> micmute_led_set() on resume. The Lenovo WMI hotkey utilities driver
> does the same for its audio-micmute LED.
>
> Tested on an ASUS Vivobook 15 M1502YA: with the microphone muted, the
> LED is lit again after resume from hibernation.
>
> The problem was diagnosed and the change drafted with the help of an AI
> coding assistant (Claude); I reviewed and tested the result.

Reviewed-by: Denis Benato <denis.benato@linux.dev>

> Fixes: b644c95598ad ("platform/x86: asus-wmi: Add mic-mute LED classdev support")
> Signed-off-by: Slava Birin <slavabirin1@yandex.ru>
> ---
> platform/asus: asus-wmi: Restore mic-mute LED state after resume
> ---
>  drivers/platform/asus/asus-wmi.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
> index 552080ff5..c57908e6c 100644
> --- a/drivers/platform/asus/asus-wmi.c
> +++ b/drivers/platform/asus/asus-wmi.c
> @@ -2239,6 +2239,7 @@ static int asus_wmi_led_init(struct asus_wmi *asus)
>  		asus->micmute_led.max_brightness = 1;
>  		asus->micmute_led.brightness_set_blocking = micmute_led_set;
>  		asus->micmute_led.default_trigger = "audio-micmute";
> +		asus->micmute_led.flags = LED_CORE_SUSPENDRESUME;
>  
>  		rv = led_classdev_register(&asus->platform_device->dev,
>  					   &asus->micmute_led);
>
> ---
> base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
> change-id: 20261208-for-next-185327782f30
>
> Best regards,
> --  
> Slava Birin <slavabirin1@yandex.ru>
>
>
