Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798857207;
	b=V3Tqx4qRaMsWF8UB7Wyv/PExqGfR/Mas7dhl8LNTlmMjjqmQWnBfBfPMMRSnm9ptdABt
	 5Ls3s8NOa4iTBAEDPt7hA6f2g/Ug3EWHRALJ/6RgsIxImtnqemkhuEZ2YwAqKOjy0WF65
	 5ZU8hDZ2uflBxAc0JTfNBfaZ3y0VBf0CCZgIbqFoneHrgt3JGSlkrsMNrvmQclKaKq1pA
	 Yld/dcmG+ejSiExKwVJE52kwR7TMp9K+zp7EdHsYKcMeQU2U6cNospe5RwrsG33+oT3/n
	 2LlJorQOEFtPM6Owie64jmekaKo6JDbVjoS4d82Xw2jO2rsd/zi9e2Mi4QZQKt0VS0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798857207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xteHV58rUx2p8dSiLn3NDQVYDPRCGD9ep0jO7KNlvw8=;
	b=2RYUye+uXi0uv7ZvSsj2268b43PO3s5EGKAaTJp2cx237Gn4HhvHP/TntemobZywd4k4
	 jITC1o8aHWnPd0j/2pK30EV0eUrDVSvHSF2ZFaDAmKjcIgFx8VldLpbwcAHIdjhdthPit
	 trG7rP1+aAx9wXIkcP5HA+h5g4ISXqeflCrafGQ+DjrQiwPNISVnWDR3+RK2PRCOKlh5C
	 BCiSz3EC+xWrJEBiFmUOHTz/gxXuO8DJap9LOEkPcewpx/Y3PJl3XX6misCte3P1nt3kX
	 +M3TAFv0t06tPBheYAQmJOM3wleSLunDcTE14XIzuoVe1WZnF4djqdJyn1kpZRuGGvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6Hr1tzp;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2302606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 02:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2302606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6Hr1tzp
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f13c94e364so4065827f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 18:33:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798857205; x=1799462005; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xteHV58rUx2p8dSiLn3NDQVYDPRCGD9ep0jO7KNlvw8=;
        b=h6Hr1tzpVXrTuN9YAWv7YsSc38bY+ZZMZ7mpNa+jwjO3QRkTMC32CYOvXszMqG+rX2
         L7tkN0iSE0vhbJtsZyd5Ir34s4SXJjHE+z3+dAURvGw8p5EZtqq2fc54XQPx0UuoO1VO
         yGLq7SQ1dmBfzbEDIXgfTTclIRyA0lcAUVLaQBRL06+6Y1ChA9oZTIO2T7sqW6yYfFkR
         dcwr9TSRk7DImu0ACbFdCsqjqHoP22w2x56N7wpwa72QlooOFMk8R1hmT/+bum+7/Hwe
         RAvIC5Mjg/TM49+LlcgjAHt2i69MYqhOGisjliAUV6hV3Sg6ZKZuAU4H1SzUdmdKXr9i
         RGKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798857205; x=1799462005;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xteHV58rUx2p8dSiLn3NDQVYDPRCGD9ep0jO7KNlvw8=;
        b=PQIGsJ3FtzWNV6TQDh38NTYPOd0MG/jATZjjYncDSQJHWMEOzLsBl931ejv8Zi28Ze
         NKJHPlxmNEpJG4PDJ6/gZaM2jgGKPn1zFbV7hVkK6PpycWX/fRTMCDMC5r9ayTj7Tnfq
         CbcEr9AGaN+DmZQz/7z6FM91U7k5XVYmqPPcxbMcdq7ct2MbWbyF07NyI+VK0+BIviyh
         Mp4gDZY4MjMQFHre2hHDLoVZHlGr8E3jOt7t/y+fxiE02XJwqspb72/TYhsHSl5e5S9f
         rYSoC6QVZCeMlj03FFnhaFNaAqbltWRqa0/M6JmnyYpdNCmGKd/fBdP5z26nMDrL2heI
         ErsQ==
X-Forwarded-Encrypted: i=1; AL+hErH0HczK0uymtLHaWD4j36n1KO2YX5ds1dy8BiBAus3HNuRq1cWpzSSgMPyzN7ZYNfVbWuAVbiIYNRiV6Yg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAEfMcQ/lH2PQwjh0F9/MmhUHHVYToepqUmAef1P9T8YnUglRv
	Xukwvi9HS8ii0+w3MVsldMFftNIOGSOGOocGAfnIdtPJ+eTEkHtpV9X4
X-Gm-Gg: AZFdTZcLW20+zxeKe/IMjWOkRRgZXam0E6Xrj6xesNVE1aiDdMHqc8uHUX4VmAxBMkV
	JfsFH7QqeN1bUxF3uDGjSA8oKP+UOJB0nQMteFEgjnRL4fWGVKxgrDwId19beYo9wB74xXAX4in
	2ijgJ31OlZB4pZ5YT4Zg2jYYeqGDxYyhexqq4kNvCFt38itVepy+KqkdN1x0X7LBf+VY2vZ+ANn
	SZ8yOZfw9PbjETnvpehShotDaVKLMEg/1yJ2uH7DFmYoLojpzDKbeXtg0YFuVp2W2LvA4+5wCmF
	c18Gyu2ViurNmai+YfHT4F2uyQEPCO33XfLSzLMib7ueCnFAzZadqnJfunmHgCsPyhZID8E03Dg
	HUoVA1Hk4N83hoC440RHUSbepHc4XQfYOA/vvF+4L84hpFP4kjeMY1jvv/ukZVr9tHLh8Y+7xFA
	xJZrIFQ9e87/xqTf8zkszJ1Lh0eiZBuFAKRT3BJx2WrtTrb4V7nJyJ+39fQoLHRKPHGptyH6hWf
	m/DNIKn+iHymRc/6yOy6mfB4EMogDxD1nL0kIKehskpLWrP1J7r+hIDMUKJ8W9VByZoB/ObshHv
	lzjakjQbc+wcyKMwxk9+6hTTp41zu1mLGS+0/OMg9UGeFTYfBnE310IS
X-Received: by 2002:a5d:6f0b:0:b0:4f1:580e:44d7 with SMTP id ffacd0b85a97d-4f1580e4668mr34933478f8f.50.1798857204861;
        Fri, 01 Jan 2027 18:33:24 -0800 (PST)
Received: from [10.80.0.99] ([151.49.194.117])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm32779016f8f.22.2027.01.01.18.33.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 18:33:24 -0800 (PST)
Message-ID: <61399ca2-2fbe-4d0c-bd8f-9464d124898a@gmail.com>
Date: Sat, 2 Jan 2027 03:33:23 +0100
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
Subject: Re: [PATCH] PCI: pciehp: Don't add devices while the port is being
 suspended
To: Hugo Sales <hugo@hsal.es>, Lukas Wunner <lukas@wunner.de>
Cc: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Mika Westerberg <westeri@kernel.org>,
 Mario Limonciello <superm1@kernel.org>, Marco Sousa <marcomsousa@gmail.com>,
 linux-pci@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261231-pciehp-no-hotadd-in-suspend-v1-1-f177211a5855@hsal.es>
 <azfaOuiCn2VdvDaE@wunner.de> <656014100.226998.1798851319580@app.mailbox.org>
Content-Language: en-US
From: Denis Benato <benato.denis96@gmail.com>
In-Reply-To: <656014100.226998.1798851319580@app.mailbox.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 1/2/27 01:55, Hugo Sales wrote:
> On Fri, Jan 01, 2027 at 05:54:18PM +0100, Lukas Wunner wrote:
>> Does pme_is_native() return false on your system?  Why?
> It returns true, since _OSC grants PME and hotplug. pciehp adds the card
> before pciehp_suspend() disables the interrupt
>
>> pciehp_suspend() does not wait for a concurrently running pciehp_isr()
>> and pciehp_ist() to finish, so I guess that could cause de-enumeration
>> and re-enumeration.  If that is happening on your system, a call to
>> synchronize_irq() after disabling interrupt generation should resolve
>> the issue.
> I think that's too late. The PM core only suspends devices registered
> before dpm_prepare() finished. In the two kinds of logs of the failure 
> I have, pciehp had added the GPU before pci_pm_suspend() returned 
> for the port
>
> In the first one, the port was runtime suspended with an empty slot.
> pci_pm_suspend() resumed it, and the presence check in
> pciehp_runtime_resume() found the GPU:
>
>   240.882549 pcieport 0000:00:01.1: PM: calling pci_pm_suspend
>   240.883899 pcieport 0000:00:01.1: pciehp: Slot(0): Card present
>   241.013394 pci 0000:01:00.0: PM: parent 0000:00:01.1 should not be sleeping
>   241.014185 pcieport 0000:00:01.1: PM: pci_pm_suspend returned 0 after 131610 usecs
>
> In the second one, pciehp started adding the GPU while user space was
> being frozen, and registered it after the port was prepared:
>
>   1096.991849 pcieport 0000:00:01.1: pciehp: Slot(0): Card present
>   1096.996585 Freezing user space processes completed
>   1097.227826 pci 0000:01:00.0: PM: parent 0000:00:01.1 should not be sleeping
>   1097.789644 pcieport 0000:00:01.1: PM: calling pci_pm_suspend
>
> In both cases the GPU got no suspend callbacks, so nothing saved its
> config space
>
> You mentioned an AMD erratum to Marco. My laptop is also AMD, but the
> port isn't Thunderbolt, it's a PCIe slot shared by the internal NVIDIA
> GPU and an external one (ASUS XG Mobile). I get the same race in QEMU
> with an emulated root port and e1000e, so I don't think it's specific 
> to AMD. To hit it reliably in the VM, I added a test module that wakes
> the port and then delays suspend by 600 ms

Hi all,

I stumbled on this while I was looking for something else.


Maintainer of pd/x86 asus-related drivers here and I want to say
that the xg mobile does have ACPI support for hotplug, but for
some reason it's not hotplugged in linux (I suspect because
some ACPI signal is lacking some handling but I'm not sure)
so I hacked the pci rescan into asus-armoury.

Ideally that would not be necessary, but so far it is.

Maybe the fact that it was pci-scanned-added is useful for this issue. 

If there is someone who can try to understand what's going on
with that it would be great!

I haven't noticed these "should not be sleeping" on my ROG ally
with xg mobile, do you need me to check?



> You also mentioned using direct complete, but portdrv sets
> DPM_FLAG_NO_DIRECT_COMPLETE, so that it can restore the port's 
> hotplug settings on resume
>
>> The approach in your patch with multiple flags looks too complicated
>> to me.  If you have the need to change behavior based on whether the
>> system is suspending, the global pm_suspend_target_state variable
>> already tells you that.  No need for a new flag.
> Agreed, it could be simpler. pm_suspend_target_state has the problem
> Marco described on resume, and it isn't set for hibernation. I'm still
> finishing a v2 I'll send tomorrow, which is simpler
>
> I think the late reset is intentional. bd8c9ba3b1e2 ("PM / suspend:
> Export pm_suspend_target_state") exports it for drivers that need a
> different suspend/resume path depending on the state, and the regulator
> core reads it on resume
>
> I tried both suggestions in QEMU. With synchronize_irq() the card was
> still added during suspend, and with the pm_suspend_target_state check it
> was missing after resume
>
> is_prepared would fix the first log but not the second, where pciehp
> checks it before the port is prepared. That needs ->prepare() to wait for
> the card. The PM core only sets is_prepared after ->prepare() returns, so
> a card could still get in between the two
>
> For v2 I'm keeping a single flag. ->prepare() sets it and waits for 
> a card that is already being added, and ->complete() clears it and
> calls pciehp_check_presence(). That removes missed_hotadd,
> prepare_tries and the changes to the resume path. Drivers don't probe
> before dpm_complete() anyway, so adding the card in ->complete()
> shouldn't delay much. Does that sound OK to you?
>
> Marco, thanks for testing!
>
> Hugo
