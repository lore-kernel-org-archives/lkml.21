Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797639111;
	b=p58voNhLnzfAscqS2ZXc30ll2dXxlSEtBjY8uh6Bld/Z1HWveU78EAOsL+m0wXOOydnk
	 HKNYOwCtETSzSQVu2+1Dz0YvAr8vUBmnVv9SlO+HKDIOMOHEMPiA6m2ObAAO9C5SkGaDJ
	 n59qP+7RI7XVXlL6kEtoU/ppIImCZfIdL3AAsZ7ydnLsv8NYBc+321D2nHsjox7ETjFkm
	 XZj67a8iC66F0E3WMxNvAxOQpAQjdKfQkrhnV+Y6GTkSRdTW+oHK4kEYw8vSc3MTmhK0h
	 djy9bssWbElY2GzTX7O5F9U2amcKa6pzox76El5GC7XEKJcI414aJR2omIrLf98cFtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797639111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jsif6vuRDuKPcatbn/NJ73XoEwznnhCJxbegcVl1V8w=;
	b=lW/xqd17ToReiWErlaA71qKjooYloilzUtnRLTDgC9QK6/vTAZJxrBwEkUJz+mhEaS5A
	 HwiTjnnMdX1dXx7oWhbOXHs+XX7FJZAp6A4AvKKoe+FfnG3osLbRPLdgpWndhLwIJIosj
	 0Vq0mJn/WgTD5vTKBMw1PkqdSQ8s708uDyASP765WQ/ExJ2Khr5zdzFevqyIrpcFi1JuS
	 urFV1kcZyuRCi96JPDuu7ekrgP8iAGlHcZigf0BegWKDbGoK5uVRpS+yXRHkmOBQ7IPTz
	 yWUKAgfybP/lb1v5l+slO9dcSt2NCwKuQ4C2yX7QfwH1njbHnJ59ESG3U4M2Wya4ToQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DtgzdcXp;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5DB606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF5DB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DtgzdcXp
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5603d476bc8so28006201cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797639110; x=1798243910; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jsif6vuRDuKPcatbn/NJ73XoEwznnhCJxbegcVl1V8w=;
        b=DtgzdcXpQBd1NQ47sx/BCqjjchiNm+ouAKDpx1yACbcZMHf8Gw/jZuOb2KraKefvOa
         jFYojzn33N+sZBLqMttoUZj9SsuAxuaXVhIg19967PIPbAwJqIv85jO6xX9plQ7bwSzs
         oSuoH2+EtegTOfod0CJQB/AT/mwe6qSI9zdGcIb2TZr0dmYLWTpDKS2njwIdHBw1IbKy
         +29xTd3B/++jYIhk/Ytil6v9F1T0Ozw3bdcW3Mupn1rSqMXI9dQZtvSP3YAY5cbkX75c
         dhaEXuJsV2uvJFcWms1ZKNsIoftbzt9Q4yc2BywbIXA3Dx0ZGTaXimlqCTGTy7ue6lDE
         N11A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639110; x=1798243910;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jsif6vuRDuKPcatbn/NJ73XoEwznnhCJxbegcVl1V8w=;
        b=Ooqa3Vri/N2wnGE4ddBr0HVFAv6yvmjCMdZGig0fVf2BihkYCcaNvL+KjWqXVSisPP
         VMA0p30Z0AxB+Hvp00PM6FAaBYHOCP9aj6/iWeMor0SqRSWvHBNTFUROueDdUFsVzRuu
         Cmpjk72bBjFcygFe/y3a1zL7Pbnfjh2ziyWX8kITBlxDrSQ2SDE74RV5Qldc/L1nYoHw
         WQjXU20x5hotkPRbqM98MFSvy74cfml/Gmw39OBgTt/fUyXkPmdm8FG749lADYMAF+Jd
         VDBcWvoHW/BPyhFgAoFVQ263BJMWNAl7ACQKge55HGYYTMREeeG+Ha4ZokzVkIkc8m9O
         MZWw==
X-Forwarded-Encrypted: i=1; AL+hErEmyI0apL3re+TjtepydIz0i7BvA3I4lNy6/Otk71Gs0GNKNeytLawIiE7YlkyVlVJUTTBSzDuNV/NUOvw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyULRI835BmvJHaBUnxFEesArwAQUoxmYLeZk0XwSAyip8XbBx
	QsK2AG2M1vh7xI6iPB2cP1NB6hRekk1OO/LzZg2O+/Xc8e3KTx2/jHW3
X-Gm-Gg: AZFdTZeJjPo21sZu2+KYzGnKNxccZNGxMwgBsTfTJ6Y2L6gl8m1lqnEVkYincovZfAn
	5z17rIfdSEaFA6bidbFLBC+Pe5TuRywpP0/TEO43C8OC22bKkZjiTmPTB29xwNmHstYyUU+VRp8
	FV8EX74YQQ60oclwxQi9oMSTBboHXIolEluiOAL6TZIEclu20q3ayGOhgL0KUPDxBVz95ZAZzHM
	HpWDxrCiuMuM3uuuAVBs1P4c6dBXawx9g734mitRTdiA+uh+v1EuVRJ3AF3mYULq0wg/J4c8/p2
	rPtSx3nN+hIVK3JJAB4KEG4xP52O2jV9C2/sdiOayp+ui0B4n5NSJvRk3AoPHPUVCCsEaHEUNt5
	BO7ktjQVwbcKsYVX5hpn7f2QV6zvOfMEpRCfNuV8L+lPa543rdYu9nqGZDgbD8njjZqWjFxRSrx
	VDt0UieDfIq1uFl6ZfKz3Eeqic/bYVxp14SIYnTjeep3zcA+UwgzSn1ZFRr4bPE7aljWA3DK00y
	adVMZVBmyVEJnvqa+4R/yPnN4srTrpMN2zYu7p1Zlz7cfixUOgNcFYHEGxWGyYOKjMCsxeat9jj
	DK84/7l/bDX8/WRGXg7ZjN+g64tQzc8vKjm3iFMhzO3boV9EAdBh2CxGMQXvh+n/HE89K5/NriX
	oziIw7OL4UFufpGnZCyhhRbcWmRc4S9fuYbISVkw3bWYmI0pAurGfYY5gvVVKTPIOml7k7oLZ1F
	t5mSrsa6etoUqCFb9C2n7SR6GBpSw37NFtq/Tv8wr2
X-Received: by 2002:a05:622a:1390:b0:560:3c3e:3453 with SMTP id d75a77b69052e-5606a63cb90mr4014641cf.72.1797639109689;
        Fri, 18 Dec 2026 16:11:49 -0800 (PST)
Received: from [10.110.1.132] (pool-108-26-173-186.bstnma.fios.verizon.net. [108.26.173.186])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a66bfb4sm1444861cf.19.2026.12.18.16.11.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 16:11:48 -0800 (PST)
Message-ID: <a9a96817-cd7e-4e33-aa98-c434373901b0@gmail.com>
Date: Fri, 18 Dec 2026 19:11:47 -0500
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
Subject: Re: [PATCH 0/6] arm64: dts: mediatek: add MT6835 and Motorola Moto
 Pad 2026 (sycamore)
To: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Sean Wang <sean.wang@mediatek.com>, Wim Van Sebroeck
 <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-watchdog@vger.kernel.org
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
 <uVxkJ1daXO59Ijfx6RkVn1sB0MmJF5gIKpwDC-XbWAtZykHkui4Y-WvagOhKJrIg11DdJM2aNlfqVYFHfabZYm4-JXYpF6ev4nngi9wBhB8=@protonmail.com>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <uVxkJ1daXO59Ijfx6RkVn1sB0MmJF5gIKpwDC-XbWAtZykHkui4Y-WvagOhKJrIg11DdJM2aNlfqVYFHfabZYm4-JXYpF6ev4nngi9wBhB8=@protonmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 12/18/26 2:52 AM, Roman Vivchar wrote:
> Hi,
> 
> On Friday, December 18th, 2026 at 7:02 AM, Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org> wrote:
> 
...
> ...
> 
>> Bootloader notes:
>> Lenovo's build of MediaTek LK refuses to boot unless the DTB provides
>> certain nodes it expects (SCP, VCP, empty emicen/emimpu/emiisu nodes,
>> and /product_region). Because those do not describe mainline kernel
>> hardware, they are kept out of this series and merged at test time with
>> fdtoverlay [4], alongside a minimal placeholder dtbo overlay for LK's
>> dtbo partition (details in [5]).
> 
> If you want to stop LK from polluting dtb (with, say, their downstream
> properties or android cmdline parameters) you can replace it or shim
> with uniLoader or U-Boot. It should provide better experience than dtbo.

Thanks for the tip!

> 
>> Testing:
>> This tablet has no accessible UART and the minimal series has no USB or
>> display, so the series was tested headless with a small initramfs that
>> checks at 50 s uptime that:
>> - all 8 CPUs are online;
>> - systimer is the broadcast timer;
>> - both clusters enter the PSCI idle states;
>> - cpufreq exposes both cluster policies;
>> - mtk-wdt is bound;
>> - both PMUs are registered;
>> - sysfs cache topology matches the DT.
>> Then it reboots the (originally Android) tablet into fastboot at 70 s
>> on pass, or later on failure. It was observed that the tablet rebooted
>> into fastboot at 70 s confirming all checks passed (and mtk-wdt was
>> correct or the watchdog set up by LK would have restarted the device at
>> ~31 s).
> 
> That's an interesting way to test things. I wonder if simplefb works
> for this (unless you have a command mode panel).
[...]

Thanks for the suggestion. The panel is in video mode so simplefb does
work, but needs a non-upstreamable patch. LK reserves the framebuffer
as an ordinary reserved-memory region that arm64 refuses to ioremap(),
and LK halts if the DTB adds a nomap reserved-memory node overlapping
its own. So there's a hack early-boot patch to read the range LK passes
in /chosen (atag,videolfb-*) and mark it no-map before the linear map 
is built. All of this is of course not needed when there's a display
driver but that will come as a later series.

The interesting "headless" way to test probably is a remnant from my
frustration where LK kept halting until a specific set of things were
in the DTB and so on, so I asked a LLM work it overnight autonomously
by booting blind and catching the device at preloader to read the LK 
logs, and flash a new boot image to keep trying.

In hindsight, many of these quirks probably were already known, just
not to me :-)

Best regards,
Haipeng

