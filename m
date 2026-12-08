Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750870;
	b=l5zvqP5ob0KUnagcYGVnm96yN/Zv1W57mopL0ShpcrWoHBHCutEl4MkRuRC43jKn8S6e
	 ihvYaWYhxESbHn3jEaGTDPqAeOXS8omX2Rq34UTeGUaXTzpsOdqCkLFv8yWwjNUBL+ZPy
	 Punp+yRVL4sqb4JqV567l52C3DE6RUGlXPtSeH48L9BNC91whd2AEhY9/CMjejwv4h71+
	 Z6ZwmjZiJImN75aGBdRvjawSWxX+MSD/7get5yUAv9y6AhQN+Rrj2vLzMs4LxiHrboLXZ
	 jQFBx6bRt3IFX24w/19vgTS4baWc1OlZ3Zm+RKvrtQt04q3BC5fLd2Kz2wqjRlGb3aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=q4VFAq2X+K0GVmV+/bGEgYkaIHN6WtPfgZRiUc0RKSk=;
	b=K3/loXbqu+V4C4FFj2OazeKOKRUM4SRxVGubM6FwS8+xMaAOORwOXib5UrQrTx5Haf8p
	 RRn722vJjbBjOPptAN+aJk8DutOPzeBjKLEBlohwrh8gN/Ht2q3u8YjGXYJbUpbBCHytI
	 31SVBOUahSxKHY8sUtPJcLpGH624w07MViAQtKTzaE+K/OvI60WtOu8/uxKm7c1dER2d0
	 BDMFlnNVBuHHtkjW9OasyUFJKLG+WdV7uiT8xaBM8OYkgM++OCu+nRSALutrGHbfqInL6
	 fXJJGzFyZ/qFcgQV0BNLc8o/irS36Xdml5TgpCMBOtUs0CFPJCLTocyxCcL5iLieLIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKiz6Flq;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34726606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34726606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKiz6Flq
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so367115e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:27:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796750868; x=1797355668; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q4VFAq2X+K0GVmV+/bGEgYkaIHN6WtPfgZRiUc0RKSk=;
        b=fKiz6FlqEiKdiczOBtu2PjER7DSsSprk5O1OMGdCLMGS/lyr79iWXP7fUYs5aUY10e
         yRQZAY8as6h0xWRXnPgj3SiBsrZCbBMolh0llfp+g4BkGehaMJQgRznSrykSOYpiuOdZ
         lsV+h5LWYZi1WKxCih4JSYGSZVavOwQiFN6SP9e5yj6cnllWVXe7B4PFAJjvLYfHf+bA
         mXvJvUiOQyikIDRzb9WENZqnNoP0HkcGmtxEPz4Csqp3+WikUvl+abKbNMW82BMjFGDC
         XaJGktlJzKdvBxKRMyq/k/OyF6lU303p+emEN1WL+mh6e6Pkh8wEhGKXmCyAPXbwg79m
         CJWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750868; x=1797355668;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q4VFAq2X+K0GVmV+/bGEgYkaIHN6WtPfgZRiUc0RKSk=;
        b=JWF6JMPey1DFaceewxB6St5H19PqFF1tVlboRmXD6Lpoa0qr77A48CLAR808HLUGsh
         3zHItOQm5mqQuekzmZ/Kd/NziE4Zh60nFEeAVSix/zLpPEDwL72WBd9FORtVPS6E0cNr
         HR2F5mmv5qWsINfKwvpTRTgleXkDo983VN0ZpJs7LSqgC9YI27/JItooZwxPlxlxbwU0
         TEc1I3+0K4VlvT+fJcwt7ZzvuED3GRkZJwev/xbHyeg2JMoC4M/bpbF1fRKw6WgzTLpj
         BEDXSwZD0CME9B6QZ+LMbGHZdGfbsh8C+O2lMTisxiFPES+cFxSO7AMbzJphfyw3V/Gh
         cZlw==
X-Forwarded-Encrypted: i=1; AL+hErF/LbgCkRqJ3z5Jl2tCGiJ8X8Gx2Pfyw6kJ78r8F4eAUR5SXbvJV2AyOjYLW6X1ocMAzJw/ldAtAFa8eP8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZG/Z40lwobURrkvFFfP2yj2tcxEFR0dvkDlStBzlwgqHPmsM9
	tTAtrixGcy6UaOJq90tSgw+/s5cyJsifMQtwSvI6v4UppNLK36Etg/r4
X-Gm-Gg: AZFdTZchyTaV77UU9uaYZOgaw2tNL+csPD4lkYv8QHtLh4JFfqhMb7WYQbOEdyezViV
	VFHYEi3GXm/zWUab+ZEI/Ak/cP4yxChKZfVjJ8JiFitlOCh+uKk6cyHGsaW9It19HI2xgcQJHu2
	IC+dJ2T/nJc/7DF4J+c7zWy3mpNDKwZRV5AO8H5tXfI5qX1yTeAQ+u3kHjZVi6yVrYszuNkx1/p
	E7D4ZSBxNZyKpF2To3Ig1VshWKbyom8aRPJ9+PD7aryTJwenp0MmVgMEojWUSBw3Fx29jv9WCY3
	gQ5QWeBwy7m2oMbGYMOQcsJxOe4ieNBIQZySURju7rGaJNKQb8snJY770VqyPQmBxImssbxMQMq
	mESONbCjgRaRmY1jHucPTKlf3atA0te3vYnmhVgQpekQROyr5kEp4yOzPaH+/8VD1XcXiLe7abR
	kGQ48i28l+I8xB3xL3Q8y6xSGQLgDfK0L6pAkeHH4v5+mhKVyLn3CGCfUMR3iniVAlJaEltHlfW
	EMvi432OD8sgr6nHuRYcJmta3VhUK/XbpLYFaF0pICxNqLzlLPqzyoYjoPC7wttvAOrY7ilA5Zz
	eTIH08z59z/gjyOsc4HZAsBXn92LdSqXERxi5dME+bx+YeNDypQT3VJ3Ddx6gj7Fuhhum5wjYBS
	4GhyMbm03EiCDeg==
X-Received: by 2002:a05:600c:4e15:b0:4bc:866:323 with SMTP id 5b1f17b1804b1-4bc0ed277c9mr212725e9.11.1796750868281;
        Tue, 08 Dec 2026 09:27:48 -0800 (PST)
Received: from [192.168.0.108] (246.red-81-44-219.dynamicip.rima-tde.net. [81.44.219.246])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm95875e9.1.2026.12.08.09.27.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 09:27:47 -0800 (PST)
Message-ID: <84bf38b6-023d-4a62-851f-542691cb1eef@gmail.com>
Date: Tue, 8 Dec 2026 09:27:46 -0800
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
Subject: Re: [PATCH v2 0/5] platform/x86/amd/hsmp: Unify per-socket sysfs
 metrics
To: Erwan Velu <e.velu@criteo.com>, Erwan Velu <erwanaliasr1@gmail.com>,
 Naveen Krishna Chatradhi <naveenkrishna.chatradhi@amd.com>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Hans de Goede <hansg@kernel.org>
Cc: Carlos Bilbao <carlos.bilbao@kernel.org>,
 Muralidhara M K <muralidhara.mk@amd.com>, Suma Hegde <suma.hegde@amd.com>,
 Muthusamy Ramalingam <muthusamy.ramalingam@amd.com>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261116155147.769630-1-erwanaliasr1@gmail.com>
 <3aee09df-b8e3-4c67-9095-1153219d306b@criteo.com>
Content-Language: en-US
From: Carlos Bilbao <carlos.bilbao.osdev@gmail.com>
In-Reply-To: <3aee09df-b8e3-4c67-9095-1153219d306b@criteo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hey Erwan,

On 12/8/26 07:44, Erwan Velu wrote:

> On 11/16/26 16:51, Erwan Velu wrote:
>> From: Erwan Velu <e.velu@criteo.com>
>>
>> The goal of this series is to ease server monitoring, by exposing the
>> HSMP metrics the same way whatever the driver, in a format that is
>> straightforward to integrate in metrics exporters.
>>
>> The per-socket HSMP telemetry attributes (c0_residency_input,
>> ddr_max_bw, pwr_current_active_freq_limit, ...) are only implemented by
>> the ACPI driver, although they are plain HSMP messages the platform
>> driver can send as well. Systems probed by the platform driver therefore
>> only get metrics_bin.
>>
>> Their location also depends on the driver: AMDI0097:0X with the ACPI
>> driver, amd_hsmp/socketN with the platform one. "modprobe amd_hsmp"
>> picks the right driver, but userspace cannot know in advance which tree
>> it has to read.
>>
>> This series moves the attributes to common code and adds an amd_hsmp
>> class with one socketN device per socket, registered by both drivers.
>> /sys/class/amd_hsmp/socketN/ is then the same path whichever driver
>> probed. The existing ACPI and platform sysfs paths keep working.
>>
>> Patch 1 is a pure code move. Patch 2 adds the class and wires it in the
>> ACPI driver, patch 3 does the same for the platform driver. Patch 4
>> exposes the pwr_current_active_freq_limit_source bitmask as a single
>> hexadecimal value, whose interpretation can be centralized in the
>> monitoring stack (e.g. Grafana value mappings). Patch 5 documents
>> /sys/class/amd_hsmp in Documentation/ABI/testing.
>>
>> This v2 reworks patches 2 and 3 following Carlos' review of v1, and is
>> meant as a basis for discussion: I would rather know early whether this
>> is heading in the right direction, in particular for the class approach
>> and the AMDI0097:0X ABI question raised in the v1 thread, before
>> polishing it further.
>>
>> Changes in v2:
>> - Replace the separate /sys/devices/amd_hsmp tree, its root device and
>>    its hand-rolled refcount by an amd_hsmp class, as suggested by 
>> Carlos.
>>    The kref.h remark from Ilpo no longer applies, as there is no shared
>>    object to refcount anymore.
>> - Platform driver: the socket devices replace the bare socketN
>>    attribute groups. As class devices land in an amd_hsmp glue directory
>>    below their parent, a socketN symlink keeps the existing
>>    /sys/devices/platform/amd_hsmp/socketN/metrics_bin path working.
>> - New patch 5: Documentation/ABI/testing/sysfs-class-amd_hsmp.
>>    Its content depends on the AMDI0097:0X ABI discussion with Carlos in
>>    the v1 thread, and can be dropped or reworked accordingly.
>> - Collected Acked-by from Carlos on patches 1 and 4.
>> - Rebased on v7.4-rc3.
>>
>> Tested on a Zen4 (Family 19h, HSMP protocol 5) server with the platform
>> driver, and on a dual socket Zen5 (Family 1Ah) server with the ACPI
>> driver: attributes read through /sys/class/amd_hsmp, legacy paths
>> still working, and 20 unload/reload cycles of the driver while reading
>> the attributes in a loop.
>>
>> v1: 
>> https://lore.kernel.org/platform-driver-x86/20261007125908.321186-1-erwanaliasr1@gmail.com/
>>
>> Erwan Velu (5):
>>    platform/x86/amd/hsmp: Move per-socket sysfs attributes to common 
>> code
>>    platform/x86/amd/hsmp: Add amd_hsmp class with per-socket devices
>>    platform/x86/amd/hsmp: Expose socket attributes from the platform
>>      driver
>>    platform/x86/amd/hsmp: Add pwr_current_active_freq_limit_source_raw
>>    Documentation/ABI: Add sysfs-class-amd_hsmp
>>
>>   .../ABI/testing/sysfs-class-amd_hsmp          | 120 +++++
>>   Documentation/arch/x86/amd_hsmp.rst           |  24 +-
>>   MAINTAINERS                                   |   1 +
>>   drivers/platform/x86/amd/hsmp/Makefile        |   2 +-
>>   drivers/platform/x86/amd/hsmp/acpi.c          | 345 +-------------
>>   drivers/platform/x86/amd/hsmp/hsmp.c          |  19 +
>>   drivers/platform/x86/amd/hsmp/hsmp.h          |   8 +
>>   drivers/platform/x86/amd/hsmp/plat.c          | 155 +++----
>>   drivers/platform/x86/amd/hsmp/sysfs.c         | 435 ++++++++++++++++++
>>   9 files changed, 681 insertions(+), 428 deletions(-)
>>   create mode 100644 Documentation/ABI/testing/sysfs-class-amd_hsmp
>>   create mode 100644 drivers/platform/x86/amd/hsmp/sysfs.c
>>
> Hi there,
>
> Sorry to ping again, any feedback on this v2 ?


Yes, I should have feedback in the next couple weeks. Kernel review can be
slow, you don't need to ping every other week.

Thanks!
Carlos


>
> Erwan,
