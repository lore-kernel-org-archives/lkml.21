Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198923;
	b=xV+LimWS+JucQE6zeiD4ojqGtEkXqY5ZMe7uwVXyzRxEU7eta0knGggnxmA9MmZLPmXL
	 g7txy4tQr2ttYrZjZ/U/EVsmVYg6wY+BhWn2YX/Abze7HpOTLMmyReHxptKhhFDzPdC+d
	 sbuDG5HtkgqbWDO6GknQWHnJF+LLSJ3adqtZFY88gffdcWGPcMUyX3ZFlvJaJAj3ja+C8
	 vAEhkmy3fpwQvWUVKpqHpbiTNnPVK+iH58z1v4gCryLROhO4vzzBXx8202aIj79Wzanch
	 tgZS23VSEPi1w90kruI/iVW3kjwgt5S6PsSroEvcInzoUvW2sNIk5VgreiSpfiemaAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=XnSW+hvPTW6E9Gz7NeKuBIZCUCgk/4XCttpxFmmSghA=;
	b=KTShBO2UFB+bGpwptve7xOHGOM7PvI5jqT4+T07PyU3WFJyebMxUwNkDdEDs6S2pbBXr
	 mzRZwE7cTw6eQHje6r4RQ4C8OS7sL5KWPKurK5TJ/WIKAnCJBIFsufr6N8BMH3q4GI+/c
	 kAICSW7tVr3Cdg8rIc8ZPseT8jNMGlNDY7g/UeJkUDpuzytLt5Kc8H09B0BtivA6SCeKV
	 fKxOrI8fZvh11QsQaFNSnejNubSoKpgM9MI4FEqoCKN3B+RnY2qYTEwJu2gyP6PKg5au8
	 H7Agx3FVjwa77fI2W0jWJJliW/whfDcmrueyj+4Q4Kxg6q+sXqUqzmaDCusIUPkJBPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnbBdmgA;
	arc=none smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F7A7606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:08:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F7A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnbBdmgA
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-862990b7bbbso3972117a34.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796198922; x=1796803722; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XnSW+hvPTW6E9Gz7NeKuBIZCUCgk/4XCttpxFmmSghA=;
        b=ZnbBdmgAXnWrrz65/DGo6fQM0VaahJBbgKFdBGyL+Y951M4SmH+YWAzAWZDtzdKZxn
         lLn+4iyhYYqXMEON8LSxupR3lzEWWCFAgr4uKdtW0h726hKLDlYeVwkiQF94oqrLvNs0
         mahJx6rK9OKG3phxp0J2JQTQXcMOyvnmhWnlz0zrVvocMrorLhADKH/o8zvOWqj4fomG
         gkGSZG2o2dvQx4Hgsaf1HMCoP6940s9V/nKRqMzaOP/IhkhcGq+r75sXnDRLxuRpamXR
         lwV+PIUIBKA4e909qFNH4wN97AesoljnmrXhkkifFb5DN5Xmw4kfIdsjJslu1bCcK7mL
         Qngw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198922; x=1796803722;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XnSW+hvPTW6E9Gz7NeKuBIZCUCgk/4XCttpxFmmSghA=;
        b=Nb8SMW7tclAIFyT5xk5u8Cs6CtFZC6Lxl617QBSxQicchg4QTiqvL58xeNT8nMUJ7q
         y3ILHGKDm0S6xKfgUUE09W9JZ0dHo+p5sgLpYVBSRH4ZzjCZORBiZdtbEJ3ys31Ye9J4
         scsrgEJsIpPGEPOa+PNtiAKv1bWDFcZy3nY/KLjA/qI+jObSyAB5sqNZNglLeWXJ4o0G
         /8zghlTH7prb+gPAON8vpKPDWjFL8v58mqaIKN2k+3e6kCkkrLgCstfASEYvi4ASe4oe
         SaW03AFUFXzQey0Pc8w3Rni/oKr4qfLCFf1o02pA/v+O9VteY1r1PKfnI8NSeTdckoab
         YK7Q==
X-Gm-Message-State: APuU4Z/VJNibmkrQMmWWsG7cC15PSwz1FudNUveVZ2VLt/sGQ8qWMFJg
	QtNkztfit2Sj2ukNmMi9nwq7NL77rFSrTvVOgTcHUuxY4UNJX2qqPrO+
X-Gm-Gg: AZFdTZfDICmPKIy9MpfIvcVIr00oiaZDAmqI+XYHv0p1/2YVxQZv2g++6scbQm5Bc0C
	HtUxpw3ueHABaV/IEf+zk6p+XGwgXQ4p2SZDorijrJuogm05VPJJQsr0KIs4xrsStsNzyOFA+Yi
	bGudZnAxdrnLQgYC0ho+/8uKHrgXg+sKTkczaTfNooDI5ByWooVTilIrNs4LVcYhnxNa42o4VVS
	WJRPuxrjxeIXnVBII2lDJBb2GjxOZiW9WEyW719OEv1r4Jgd5ql6tL5TcpBly9Vr5hPhzlRt4sH
	GBVrk98J+lCXLwbiiuGA65Jy2IL89QZc4wdSqumWYzyWt2T4KJCDTPBEBaS/dAVuYyvRSlcegaP
	27N7hlMvBwgLMsCfn1c/o7HePa+mTdYlg3nCEIvpllKaNP6jUYILeILoWw2OnPZTTunt/K2LBJZ
	eVPuDWpt2J0ZW4sK0nqZKe/zFD7d0QkpYZ3/WFoHHqbQJp8TlypIP93P6HuwNVDmvx4xFR6g2eF
	03FlWWFiGgn9/vrj1n9eEXH8NR8uO6+N8xKqiP9AwTm8/fN0u355FbEHBkx4vbYryiUqyjXZrn+
	bRyxHB2Be4c0L8f460ikLz0qeQ5In+Yzj+6JArmq8GoR/rbPFDTq+Q==
X-Received: by 2002:a05:6830:b13:b0:862:b3fd:3288 with SMTP id 46e09a7af769-863154ae7ffmr40107673a34.5.1796198922276;
        Wed, 02 Dec 2026 00:08:42 -0800 (PST)
Received: from [198.18.0.1] ([2604:a00:101:c:216:3eff:fe2e:ad51])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168f6d33sm27994989a34.18.2026.12.02.00.08.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:08:41 -0800 (PST)
Message-ID: <d6adb69e-85b5-4568-ba7a-75e53945683d@gmail.com>
Date: Wed, 2 Dec 2026 16:08:37 +0800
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
Subject: Re: [PATCH] reset: core: translate GPIO specifier via of_xlate for
 reset GPIO devices
To: Philipp Zabel <p.zabel@pengutronix.de>,
 Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Linus Walleij <linusw@kernel.org>
References: <20261128165814.740455-1-cyan2254650260@gmail.com>
 <63bac83829bb0662340d044a19e4d79cb457a9f6.camel@pengutronix.de>
 <jqqkkaphpuoxrn2t7xbymoqkgfw5vmp5qi6xfdhhejr2nj4cx7@vl4iym72nwge>
 <c810e3df80c4b56f3b17575d291953000590a2a4.camel@pengutronix.de>
Content-Language: en-US
From: Pufan Jin <cyan2254650260@gmail.com>
In-Reply-To: <c810e3df80c4b56f3b17575d291953000590a2a4.camel@pengutronix.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/1/26 9:49 PM, Philipp Zabel wrote:

> On Di, 2026-12-01 at 14:27 +0100, Bartosz Golaszewski wrote:
>> On Tue, Dec 01, 2026 at 10:57:40AM +0100, Philipp Zabel wrote:
>>> Cc: Linus, Bartosz
>>>
>>> On So, 2026-11-29 at 00:58 +0800, Pufan Jin wrote:
>>>> In __reset_add_reset_gpio_device(), when parsing GPIO arguments from
>>>> firmware nodes, the code assigns:
>>>>    offset = args->args[0];
>>>>    flags = args->args[1];
>>>>
>>>> However, this assumes a direct mapping between the devicetree GPIO
>>>> specifier argument and the driver's internal GPIO chip pin offset. While
>>>> this holds for controllers using the standard simple 2-cell binding,
>>>> it fails on GPIO controllers that implement a custom of_xlate() callback
>>>> (such as Tegra's tegra186-gpio, where GPIOs are addressed as
>>>> TEGRA186_MAIN_GPIO(port, pin)).
>>>>
>>>> This leads to two issues on such platforms:
>>>> 1. Wrong pin assignment or lookup failure: Since args->args[0] is not
>>>>     translated through chip->of_xlate, the GPIO hardware offset passed to
>>>>     PROPERTY_ENTRY_GPIO() does not match the chip-relative pin offset,
>>>>     causing the driver to request the wrong GPIO pin or fail with -EINVAL.
>>>> 2. Unparsed or corrupted flags: Devicetree GPIO flags are not parsed
>>>>     through chip->of_xlate(), preventing drivers from translating or
>>>>     validating custom cell flags.
>>>>
>>>> Fix this by looking up the gpio_device from args->fwnode earlier,
>>>> retrieving its gpio_chip, and invoking chip->of_xlate() when the node is
>>>> an OF node. The resulting translated hardware offset and flags are then
>>>> used for subsequent reset-gpio device registration.
>>>>
>>>> Fixes: c721f189e89c ("reset: Instantiate reset GPIO controller for shared reset-gpios")
>>>> Cc: stable@vger.kernel.org
>>>> Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
>>>> ---
>>>>   drivers/reset/core.c | 35 ++++++++++++++++++++++++++++++-----
>>>>   1 file changed, 30 insertions(+), 5 deletions(-)
>>>>
>>>> diff --git a/drivers/reset/core.c b/drivers/reset/core.c
>>>> index 1ae7ca1e8..ce524820b 100644
>>>> --- a/drivers/reset/core.c
>>>> +++ b/drivers/reset/core.c
>>>> @@ -1072,6 +1072,36 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
>>>>   	offset = args->args[0];
>>>>   	flags = args->args[1];
>>>>   
>>>> +	struct gpio_device *gdev __free(gpio_device_put) =
>>>> +			gpio_device_find_by_fwnode(args->fwnode);
>>>> +	if (!gdev)
>>>> +		return -EPROBE_DEFER;
>>>> +
>>>> +#if IS_ENABLED(CONFIG_OF_GPIO)
>>>> +	if (is_of_node(args->fwnode)) {
>>>> +		struct gpio_chip *chip = gpio_device_get_chip(gdev);
>>>> +
>>>> +		if (chip && chip->of_xlate) {
>>> Please, not more poking into gpiolib-of internals.
>>>
>>> This should be a function in gpiolib and also address the TODO above
>>> (#gpio-cells > 2) and the FIXME below (GPIO flag matching).
>>>
>> TBH I don't see much "poking" into GPIOLIB internals in existing code in
>> reset/core.c.
> Sorry, the "more" part was hyberbole.
>
> What we are currently doing in reset/core.c is not so much "poking" as
> partially reimplementing GPIO phandle parsing.
>
> regards
> Philipp


Hi Philipp, Bartosz,

Thanks for the review and feedback.

Agreed -- calling the deprecated gpio_device_get_chip() and invoking
chip->of_xlate() directly in drivers/reset/core.c is not the
right approach.

Before I prepare a v2 series, I would like to check what GPIOLIB
interface design you would prefer for this use case.

Looking at what __reset_add_reset_gpio_device() needs from a parsed
struct fwnode_reference_args *args:
1. The target struct gpio_device * (to set the reset-gpio auxiliary
    device's parent via gpio_device_to_device() and obtain parent->fwnode
    for PROPERTY_ENTRY_GPIO()).
2. The chip-relative hardware GPIO offset (unsigned int *offset).
3. The translated Linux lookup flags (unsigned long *lflags, using
    enum gpio_lookup_flags for PROPERTY_ENTRY_GPIO()).

Would an interface along these lines in gpiolib make sense?

   struct gpio_device *
   gpio_device_find_by_fwnode_args(const struct fwnode_reference_args *args,
                                   unsigned int *offset,
                                   unsigned long *lflags);

Inside gpiolib (with kernel-doc in drivers/gpio/gpiolib.c and prototype
in include/linux/gpio/driver.h):
- For OF nodes (is_of_node(args->fwnode)):
   Convert args to struct of_phandle_args, look up the matching
   gpio_device via of_find_gpio_device_by_xlate() (which handles
   custom of_xlate() and arbitrary #gpio-cells cleanly), invoke
   gc->of_xlate() safely under guard(srcu)(&gdev->srcu) and
   srcu_dereference(gdev->chip, &gdev->srcu), and convert the resulting
   of_gpio_flags to Linux lookup flags via of_convert_gpio_flags().
   This eliminates both the #gpio-cells == 2 restriction (TODO) and the
   manual flag matching (FIXME) in drivers/reset/core.c.
- For software nodes (is_software_node(args->fwnode)):
   Look up via gpio_device_find_by_fwnode(args->fwnode) and extract
   args->args[0] / args->args[1] (with nargs == 2 validation).
- Return ERR_PTR(-EPROBE_DEFER) if no matching gpio_device is
   registered yet, or the corresponding negative errno on invalid args.

Two related details I noticed while checking the surrounding code:
1. In drivers/reset/reset-gpio.c, reset_gpio_probe() hardcodes
    priv->rc.fwnode_reset_n_cells = 2, which would trigger
    WARN_ON(args.nargs != rcdev->fwnode_reset_n_cells) in
    __fwnode_reset_control_get() once #gpio-cells != 2 is supported.
    Since drivers/reset/core.c already passes &rgpio_dev->ref_args via
    adev->dev.platform_data, reset_gpio_probe() can read nargs from
    platform_data.
2. In drivers/gpio/gpiolib-shared.c, gpio_shared_dev_is_reset_gpio()
    compares ref_args.args[0] from the DT consumer (pre-xlate)
    against aux_args.args[0] from the reset-gpio swnode (post-xlate if
    translated here), and assumes 2 args. If a shared reset-gpios uses a
    custom of_xlate() like tegra186-gpio, that comparison would mismatch
    (though that can be tracked/handled separately if appropriate).

Bartosz, Philipp: does this API shape (name, signature, and header
placement) look reasonable to you, or would you prefer a different
naming or design?

Best regards,
Pufan Jin

