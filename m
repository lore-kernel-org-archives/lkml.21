Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797102257;
	b=QnoOfPlpxea8YKvhVh8Ff9LMwp4aI8wp8pLFhcboN8zliEWGmwpRZM+OYlYVWaBVzJEo
	 Po7pmOs5kYKSN3v7nb9utUo5m4Zmei7er0xCdxvSunZNZJ4Hum2i63NqS9ZMXVsVYM19F
	 KM17TzIwodJv4xs/d9jbf4heRYXXkeAHeufKBp9ZVbyh6SyWetR67dG/B5GExWaSQ+vcE
	 Ghi+YiEIshv4we+xzLi4xos+GGX0OZOeiyT7csV0pWSSNIbvXc3goO4qIM5aJPtjzfbJs
	 ayVp6R3WIIy2IUSNoKhDT2MHLJL0z0zNuY7DeB7gPQ7FbM/cLMBd1sCtffMl5SoAyDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KhKwVQag/gnWdZ2m4MngxkehGXHBizA1hzya6Xsnzwo=;
	b=Lcy4VhcBqry41rbbbagdAeKAI+wfDCi9e5/PWNErfRjzUPCmOLBVsaFzUpinwbg65CeU
	 OiMClNqcw+PoZQ5F2nyxvRlnvioihE22Hnodm37piccAWqTA+FCWJz+ed8i/yvC2e4Jer
	 MxoXA3lfqK7qwMsbvq+RZ8fO6nv/Mw2YFgBRQL45Ko3wZ42wxADokqMvollZSNvBBCIMM
	 Y9U9PLkK8OHehPevfiZN5/xeAp6wNKhWBINB9n6Q1qyXl7VEGTHez/0IQcS82bHyZTzca
	 UWw8zKEoE8vJMScy4f1w3rNslTHbGsYS7QrNawQmAWMUsSE6Q5aOQ5ckI2+B3qoOuJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVCLf90z;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB00606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 19:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FB00606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVCLf90z
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1363384f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:04:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797102255; x=1797707055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KhKwVQag/gnWdZ2m4MngxkehGXHBizA1hzya6Xsnzwo=;
        b=wVCLf90zZYXrgjv3dcHHUkvVGS0KhyhHZwUWXypHmte9K3QoG+HOpv//Woa1XZ68B7
         Oq0XCY8snD9IkJ9BCpV8cO41Pe0DhgtgPfv90nYWgR5WFSZc+LttHZ6MDyOQ47cPuhC9
         80fvpw4kHay7w4FfqFjY0f4lI/5zViluzRIRK/mNcOKLICik+zO2xQ+ztoCvqMl2gsb/
         7sOnP2W7q/VygVSBgRONu9Nom2J6tVcSbf6O+eOyyxDCUG7UbjpBt2j6WLvBnNzljdlk
         QnaAqhhrpeF15r+1qx19LtddMYsDpiREhIU0CTWqrygmdUlgV9/pM2bBIZYotDLVfDBO
         FCzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797102255; x=1797707055;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KhKwVQag/gnWdZ2m4MngxkehGXHBizA1hzya6Xsnzwo=;
        b=qcec9FleENvGpB75z87UJZ3gV4DCC5KsCa1+k4HAoOd4JlFkWx3QQZbkAe9MI1MgQk
         J9E+Jba1x+AG3gAfmh0KmevblVUvEsYCUTK+RU1vjaK3Z612A5L2gCBJsm0/rmiLJME1
         QVP9Nf4lmngLg1AQ+pRgVYQvXmuy5M4Q4iQEIlYxAnrrrpU39aVGMsOowrpvgI/DVlGC
         Z4Tw4+LzmlPw5ueWhQ3aGEo8fHTDIUEBTQ2+/APztwx6QiWHTN1gA3PQPGA2TU6WKeUf
         nR3fTq5C4qv36ExwNfSUMtD+7JoFGyhrMvKtwRP3d/jfUFwT1BLeNg/TwKmwpYfU+jbj
         o7Sw==
X-Forwarded-Encrypted: i=1; AL+hErEpPoqx88nQwfzfpzNVUKlWjbjnudsM63kgdS8WMQtsWzlI/FK6ID3QVzaBd0nw+313RPCy4pbCV2vuusM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGy6t/hO72R1VfGLz79zX850mbV0et20pnvt3zgRVwlwHHHetWw
	o3k3jMqm0GOsMjBlSlxHfFZgt1xCoOKr5jyW03jW4poG0FkP6r+dNHnK
X-Gm-Gg: AZFdTZch7zq3IS7bQcBs6mLK+oiECqnawnET21RgxZkVllZHDfEdSJsFcD8Jc8K+/Ye
	z5VMZ98OkMSUiQ6ben91rPWHFF9W0rbyIO6/aePMgmLJAOUX1CAWi+Ktj01LiYQH41K/GklRMDj
	lvkAKVUOBL/mZYNtEtdkgAYnpJmNG/zLWc34UnjIGlegxiJ2kPflpfh+TZ3POAShzKlBGvIYQGf
	eB6vyVpYwMLEnNmf9HJIOfEzYgD5zdadCIo+JdZze3F/TpEm2MZMor9uVpeCVtX2HlyXRAsVy4K
	qaXRPOD1qu98lpg0Fzb9ADJ1dE687erIbRW5epEr84mF44bAakAFoIcSKBhO6574Rj8dMB/taza
	qC8uY4MpDxMPpkMz4NUFJCxZUWSRf26gcu7IRcoR5ecm6m58caBXtsvoDbBOxDx7lHoAknzEMkF
	L4wk4oxKWXUgUisScMsdXe0SJugszmQrf35J0XBaqTYrKkumfmD2hVE2VU+Bb03svlIm2hQ6uCx
	2z16xGyUNkZ9QCHIU6w9lfKig4MFa9rHQg/rkxjtKnQ1IpXV9h1zFXMAhS3SkbBmpL+kaXZLjQ2
	xRvU8gHMv2QGj5JZBahiMAMfDughNQmmsl43BMRAHv7f23yubkmaR5FYLhNId5q1Grif3WNFx0V
	6EDwN
X-Received: by 2002:a05:6000:491d:b0:4a7:e4c7:2795 with SMTP id ffacd0b85a97d-4e559d47495mr3065598f8f.36.1797102254687;
        Sat, 12 Dec 2026 11:04:14 -0800 (PST)
Received: from [172.20.10.2] ([212.163.32.123])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e61c92c5easm83789f8f.57.2026.12.12.11.04.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 11:04:13 -0800 (PST)
Message-ID: <a1d7513c-9a96-40b6-8441-9c535f0d3a8f@gmail.com>
Date: Sat, 12 Dec 2026 11:04:10 -0800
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
To: Erwan Velu <erwanaliasr1@gmail.com>,
 Naveen Krishna Chatradhi <naveenkrishna.chatradhi@amd.com>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Hans de Goede <hansg@kernel.org>
Cc: Carlos Bilbao <carlos.bilbao@kernel.org>,
 Muralidhara M K <muralidhara.mk@amd.com>, Suma Hegde <suma.hegde@amd.com>,
 Muthusamy Ramalingam <muthusamy.ramalingam@amd.com>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
 Erwan Velu <e.velu@criteo.com>
References: <20261116155147.769630-1-erwanaliasr1@gmail.com>
Content-Language: en-US
From: Carlos Bilbao <carlos.bilbao.osdev@gmail.com>
In-Reply-To: <20261116155147.769630-1-erwanaliasr1@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hey Erwan,

On 11/16/26 07:51, Erwan Velu wrote:
> From: Erwan Velu <e.velu@criteo.com>
>
> The goal of this series is to ease server monitoring, by exposing the
> HSMP metrics the same way whatever the driver, in a format that is
> straightforward to integrate in metrics exporters.
>
> The per-socket HSMP telemetry attributes (c0_residency_input,
> ddr_max_bw, pwr_current_active_freq_limit, ...) are only implemented by
> the ACPI driver, although they are plain HSMP messages the platform
> driver can send as well. Systems probed by the platform driver therefore
> only get metrics_bin.
>
> Their location also depends on the driver: AMDI0097:0X with the ACPI
> driver, amd_hsmp/socketN with the platform one. "modprobe amd_hsmp"
> picks the right driver, but userspace cannot know in advance which tree
> it has to read.
>
> This series moves the attributes to common code and adds an amd_hsmp
> class with one socketN device per socket, registered by both drivers.
> /sys/class/amd_hsmp/socketN/ is then the same path whichever driver
> probed. The existing ACPI and platform sysfs paths keep working.
>
> Patch 1 is a pure code move. Patch 2 adds the class and wires it in the
> ACPI driver, patch 3 does the same for the platform driver. Patch 4
> exposes the pwr_current_active_freq_limit_source bitmask as a single
> hexadecimal value, whose interpretation can be centralized in the
> monitoring stack (e.g. Grafana value mappings). Patch 5 documents
> /sys/class/amd_hsmp in Documentation/ABI/testing.
>
> This v2 reworks patches 2 and 3 following Carlos' review of v1, and is
> meant as a basis for discussion: I would rather know early whether this
> is heading in the right direction, in particular for the class approach
> and the AMDI0097:0X ABI question raised in the v1 thread, before
> polishing it further.



Thanks for the v2, Erwan. The move to a class-based approach addresses my
main concern from v1.


>
> Changes in v2:
> - Replace the separate /sys/devices/amd_hsmp tree, its root device and
>    its hand-rolled refcount by an amd_hsmp class, as suggested by Carlos.
>    The kref.h remark from Ilpo no longer applies, as there is no shared
>    object to refcount anymore.
> - Platform driver: the socket devices replace the bare socketN
>    attribute groups. As class devices land in an amd_hsmp glue directory
>    below their parent, a socketN symlink keeps the existing
>    /sys/devices/platform/amd_hsmp/socketN/metrics_bin path working.
> - New patch 5: Documentation/ABI/testing/sysfs-class-amd_hsmp.
>    Its content depends on the AMDI0097:0X ABI discussion with Carlos in
>    the v1 thread, and can be dropped or reworked accordingly.
> - Collected Acked-by from Carlos on patches 1 and 4.
> - Rebased on v7.4-rc3.
>
> Tested on a Zen4 (Family 19h, HSMP protocol 5) server with the platform
> driver, and on a dual socket Zen5 (Family 1Ah) server with the ACPI
> driver: attributes read through /sys/class/amd_hsmp, legacy paths
> still working, and 20 unload/reload cycles of the driver while reading
> the attributes in a loop.
>
> v1: https://lore.kernel.org/platform-driver-x86/20261007125908.321186-1-erwanaliasr1@gmail.com/
>
> Erwan Velu (5):
>    platform/x86/amd/hsmp: Move per-socket sysfs attributes to common code
>    platform/x86/amd/hsmp: Add amd_hsmp class with per-socket devices
>    platform/x86/amd/hsmp: Expose socket attributes from the platform
>      driver
>    platform/x86/amd/hsmp: Add pwr_current_active_freq_limit_source_raw
>    Documentation/ABI: Add sysfs-class-amd_hsmp
>
>   .../ABI/testing/sysfs-class-amd_hsmp          | 120 +++++
>   Documentation/arch/x86/amd_hsmp.rst           |  24 +-
>   MAINTAINERS                                   |   1 +
>   drivers/platform/x86/amd/hsmp/Makefile        |   2 +-
>   drivers/platform/x86/amd/hsmp/acpi.c          | 345 +-------------
>   drivers/platform/x86/amd/hsmp/hsmp.c          |  19 +
>   drivers/platform/x86/amd/hsmp/hsmp.h          |   8 +
>   drivers/platform/x86/amd/hsmp/plat.c          | 155 +++----
>   drivers/platform/x86/amd/hsmp/sysfs.c         | 435 ++++++++++++++++++
>   9 files changed, 681 insertions(+), 428 deletions(-)
>   create mode 100644 Documentation/ABI/testing/sysfs-class-amd_hsmp
>   create mode 100644 drivers/platform/x86/amd/hsmp/sysfs.c
>
>
> base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
