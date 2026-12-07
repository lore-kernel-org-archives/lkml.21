Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683212;
	b=RYJARQsu1KSNCKs+RWVLhUBQv11Xv9anibqqewvoQHDCOvZ7oefdO0Z6Fe6bWD1NNXOt
	 6DnnXXWwn7g+L+6lW6jiO/zVXwu6xsjcoklOkmyxyZiY8F9kb+6a1wkiizQP3hqsUxWM7
	 OAYluvT3jrMS1ODDto4Kt6ZszBEBL/acbfPLAo58m2Tx297u/w7hbxMT7pyc3eQj3W7eZ
	 ElVJJ0aea+mIdP4kNdfHqVGKQ4xa4iOPjX+GtXcC4ZNxPkpuDhccEGiMTUaT0WWkOuAhX
	 0LUT0Znz+LCFu60XKsPsnZXOY5A9VAkix/V4e35Kc7nKDxsE7rciVgZATWSW8yi4bsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=K0tz9UjTdGpf+/N5C4H9y+EOwEghRy6R4aMJCJYLRy0=;
	b=ikFND66KhEQAXrCPS03TjlMQvfOxJIyadlgRPHtfAzcH5daKkyGrIWfxwg8w5aYjBkRO
	 evgOZyBDoJ9shOYZ05JM+w7FpzmOZWwaeLsALFK3f3MYsi/jpxb2LyoyqmtO02EqAzqKK
	 SIdSDDNmG6t7xwdU25F8VXcsClSI+EDlmgVfx4P8RxeFGWkVPqaQDTe62/K6WIMvnUeXX
	 IGxCQjxSuyJQGSlsXo1Ex8kBDYK2JMVA+uY+jBzuy2VAfsm6tCbp/cUhkVFtu+2rV9uqC
	 bDW4h+vXl/uBeXpEATaAvOSrKaOZDkadPW5yKVvZMYN2W0kpgeZoFx/sbMGcUysyS/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pardini.net;
	spf=pass smtp.mailfrom=pardini.net;
	dkim=pass header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=A+EynF4z;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C606D606A338
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:40:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C606D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pardini.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pardini.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=A+EynF4z
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso4724480a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:40:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pardini.net; s=google; t=1796683210; x=1797288010; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K0tz9UjTdGpf+/N5C4H9y+EOwEghRy6R4aMJCJYLRy0=;
        b=A+EynF4zTXEdCKUObkFHCpMcgYJxw32J3lU4uKyycYmJMgu3MgBTNVaY59WsL7JqPU
         F6HKjPvp5HNv6ISF0hiZXFq8GeTkHsNi/VQ/O/6IUDmv7mOMGAcqLp0XixWaANYz1vNw
         9K6XKr/4QXGU+lAive/D9jKx8CG+51KRmRKC8AJECrrKl1trYt+uFpYALg3j0VswT7Bg
         KlP9aD0H6hGrsbtyVOze4ZOubqyT/cbQq1WvsaHzy6beqyRjQNshs/mgCeofNqbuFW/T
         o/1QXKZn/KV2ksQRV7o/4Oxx2BG36RnpBug4UbXa2fK0XyOkHIzBIyqecO4YYtSJ18AU
         QH5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683210; x=1797288010;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K0tz9UjTdGpf+/N5C4H9y+EOwEghRy6R4aMJCJYLRy0=;
        b=HQHihIXk0guxwCmNfgocJb4+yukDKtD++VL3qX9tSPvoBQo5ylD631L46D/hqlg9Ze
         KGqYGV4H7jjB+vD0gpxNgmi409LohnoB/Nz4bTTOxa211+uuiC637fy0O0WgDOW46Hdt
         kqGrY/bGhWn1w2uKYhGA9p5FOqYWGKNusU3+VzBePvUPAWQKuTbwFKuKq49F7GvZ1Ikr
         WnqIqyIYTjn04l0Z5XOiM6tTMP9ZmrII5qT+ctf5DpBlygbOeWeb5hYZra05JP9fhwke
         s7HT2oy8Ut/wVWBorbSiuokRRSBBM4CATokRudBvk9r3ZCYRooql4xRzLFz3EQnPl4nU
         3s/w==
X-Forwarded-Encrypted: i=1; AL+hErFnc5zxJy00E83nYzE0A5knOhowxgKoUeNmTFukejQqjmlj2YvxQtmWujwbrH53Dg6vjcJj0GsNyrZdrak=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlsokw2IcLCAhNNV1pEj9udNAfoieALlc/e42sR06w7BWhA0Uf
	W/Dtgrs5qRZN9PSXSuWs5x2oZfO2vXQnXe1gctZW7bbZRXmYEZn0JI+9SJ8oOBWXww==
X-Gm-Gg: AZFdTZeCDnhm4KqEyyR/NJBXhegVS4MP4rrEufvSjmqnYQhiFvEQ4HMGud6xBrY0Ynb
	tzMAdXMVpDXr7Yx+L7luBlDR7d4PueRR3S9v3/DHyZkrRCKBCEKl0NVd71HllyvovFxalnOJSfP
	g8qhWFHyAGgZZ+C7QZukMkwtQlNeDNCkxL9VMP3RqWwF/5720QX56XO6aQjmModGwHkznTPBliz
	VN3o6OMoCzaq841Ts9SH27MpdvQI13PCjK4TZYpJxKdyzHy95TGKToN7KRhXZbQLkf8Y4zqUwmD
	oZrhNqInIhh2kA0pIAoe4pMXAsD9TVhCxVp4Wh1CF8oHFzJq9jsXpdB5UWPqrmgFOKx5ZOSqmTk
	E0P7/ElWw5WnhJdHmP/wZGfQJp3OwHojtuyaKpAe8/4aCtLlX7FSCqAeuIDfo8GSoGmVOtIhdDP
	R6l15t1L8bVrcC4vkWRhvH7C1ficA3aR/52gvF1i7WLIEYxfVEmvzfZLi64bJd8IjCcc/YCwsKW
	mPz3s6jlRkb3s7227WUWxoPzmJCsQlRZiKZBVHKupejqKnb8+hlUsouq2kKPk1x6ajXx63xxYTi
	Cp4enP0rW3bua34XS3awBP63fMXhiJkeiHArj4C0LdFneT+f9WoA0eWMGsxr07s8U5utJ7mjoNt
	KJv/iDSuIFRusC0iMhHqc9WzIdHsO8u23st6EQ2HSAS867koNGsRsRJwklH6SftljVcXDrCLGLY
	b0
X-Received: by 2002:a05:6402:1941:b0:6ba:7b46:78a7 with SMTP id 4fb4d7f45d1cf-6bcc1d21a26mr6654294a12.35.1796683210100;
        Mon, 07 Dec 2026 14:40:10 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:414c:d22b:ed46:6cc1? (2a02-a466-4d7a-0-414c-d22b-ed46-6cc1.fixed6.kpn.net. [2a02:a466:4d7a:0:414c:d22b:ed46:6cc1])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfe3e78sm3192963a12.19.2026.12.07.14.40.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:40:09 -0800 (PST)
Message-ID: <7879086d-64e4-4369-b41d-b7666151cc4c@pardini.net>
Date: Mon, 7 Dec 2026 23:40:08 +0100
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
Subject: Re: [PATCH 3/4] arm64: dts: rockchip: Add Mixtile Blade 3
To: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>,
 Shawn Lin <shawn.lin@rock-chips.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Kevin Zhuang <kevin.zhuang@focalcrest.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
 <0543a8a1-b303-4268-8545-5fb0494b7f12@pardini.net>
 <8IeTV-QQQyyjx-y6fVOHOA@sntech.de> <vaj6LVKdS1KOGcoThJeXKw@sntech.de>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <vaj6LVKdS1KOGcoThJeXKw@sntech.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 07/12/2026 17:24, Heiko Stübner wrote:
> Am Montag, 7. Dezember 2026, 17:01:11 Mitteleuropäische Normalzeit schrieb Heiko Stübner:
>> Hi Ricardo,
>>
>> Am Montag, 7. Dezember 2026, 16:42:19 Mitteleuropäische Normalzeit schrieb Ricardo Pardini:
>>> Hi Shawn, thanks for the review.
>>>
>>> On 07/12/2026 10:41, Shawn Lin wrote:
>>>> 在 2026/12/07 星期一 1:38, Ricardo Pardini via B4 Relay 写道:
>>>>> From: Ricardo Pardini <ricardo@pardini.net>
>>>> ...
>>>>> +
>>>>> +&sdhci {
>>>>> +    bus-width = <8>;
>>>>> +    no-sd;
>>>>> +    no-sdio;
>>>>> +    non-removable;
>>>>> +    mmc-hs200-1_8v;
>>>>
>>>> This is redundant, as the sdhci driver already reads the supported bus
>>>> speeds from the capability register, except for HS400.
>>>
>>> Indeed; this was meant as a "HS400 doesn't work" marker from a while ago. 
>>> I forgot about it until your review.
>>> The vendor kernel (6.1-rkr7.2) works with HS400.
>>>
>>> So I investigated a bit; in the vendor kernel, Yifeng Zhao (in ed08d01ec6a94) 
>>> changed the RK3588 HS400 TX DLL tap from 0xA to 0x9. 
>>> That was only a few months before the mainline port, which has 0xA to this day.
>>>
>>> I've just tested, and on Blade 3, HS400 works fine with 0x9 in mainline.
>>> Unfortunately, the driver ignores rockchip,txclk-tapnum DT property for HS400.
>>>
>>> Do you think I should submit a separate mmc series for those (0x9 by default,
>>> allow for DT override)? I suspect it might help with other boards too, eg,
>>> Armbian has downgrade-to-HS200 patches for Rock 5B and ITX, and I think
>>> Sebastian/Collabora has the same (added him to Cc: here).
>>
>> The difficult part is, to not bleed controller internals into the DT.
>> Similar to the gmac's tx_delay+rx_delay values, the "tap" value seems to
>> denote "delay element number"s of some unspecified unit.
>> (and the gmac delays get flak for that exact reason)
>>
>> So for the DT you'd need a value with some sort of unit that you then
>> could convert into that register value. Just having "random" settings
>> of "0xa" or "0x9" in the DT won't fly.
> 
> should've read the code before sending ;-) .
> 
> So 0xa is DLL_TXCLK_TAPNUM_90_DEGREES, so I guess the unit is rotation
> degrees ... though finding the degree -> register value might get
> interesting - i.e. what number of degrees is each value-step.

Yeah, I had a bad feeling when I saw that 90_DEGREES, as it reminded me
of a clock phase issue [1] we had with Amlogic many years ago,
unresolved to this day; we carry Vyacheslav's series in Armbian to get
many boards actually working.

Either way I dug in, assisted by Claude Opus 5.5, which I prodded this
way and that until it convinced me. Here's what we found; take with a
grain of salt, as I'm not qualified on my own. Hopefully Shawn and folks
at Rockchip can confirm.

Going by the TRM (RK3588 TRM V1.0 Part 2, pages 696-700, mostly 697),
EMMC_DLL_TXCLK.TX_TAP_NUM says "Every clock is divided into 32 taps
equably. The selected tap number is TX_TAP_NUM+1". So each tap is
360/32 = 11.25 degrees, and 0xa selects tap 11, which I first read as
11 * 11.25 = 123.75 degrees.

But by reading back EMMC_DLL_STATUS1 (the delay element count actually
in use) on my Blade 3 in HS400, I can see that tap k sits at (k-1)/32
of a cycle: tap 1 is the undelayed clock, tap 32 is at 31/32. So the
register value N simply means N/32 of a cycle. The DLL locks at 43
elements per half cycle, so 86 per cycle, and:

  TXCLK  0x9 -> 24 elements (86 * 9/32 = 24.2; (N+1)/32 would be 27)
  CMDOUT 0x8 -> 22 elements (86 * 8/32 = 21.5; (N+1)/32 would be 24)
  STRBIN 0x4 -> 11 elements (86 * 4/32 = 10.75; (N+1)/32 would be 13)

That also matches the TRM's own formula on page 700 ("delay element
number equals to tap value * tap number", with the tap number taken
straight from XX_TAP_NUM), once the /32 it leaves out is added.

If I'm correct, DLL_TXCLK_TAPNUM_90_DEGREES (0xa) really means 112.5
degrees, and (I guess!) only has that name due to a confusion with
DLL_CMDOUT_TAPNUM_90_DEGREES (0x8), where that really is 90 degrees.

On Blade 3, TX taps 0x0..0x9 (0..101.25 degrees) write fine in HS400,
0xa..0xc (112.5..135 degrees) all fail on writes. Mainline U-Boot
already uses 0x9 for RK3588 (a3cab289f6f, Jonas, 2023), as does the
vendor kernel since 2022.

Either way, if a DT knob is needed at all (e.g. if we want to keep 0xa
for the known-to-work boards, while allowing 0x9 for the affected
boards), the mmc core already has a generic one in degrees:
clk-phase-mmc-hs400 = <in out> (mmc-controller-common.yaml), which
sdhci-of-arasan converts the same way (degrees * taps / 360). Here that
would be N = degrees * 32 / 360.

Regards,
Ricardo

[1] https://lore.kernel.org/all/20221110150035.2824580-1-adeep@lexina.in/
