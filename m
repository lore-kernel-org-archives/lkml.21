Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073390;
	b=HRgDVyBHWlQl2MIe8t1E3CG2DrbY4/EmzttJz2m/Wn7EmKTmNzGEtxXhTmmuewCJc6hh
	 s6fOvxWwpBL5U6iw+Ts8UC2y/YWQACzuQdGT299LPRFjJVfrBUQ4px0J+JPoJgqIdVhD6
	 w+ByKWfipwgq+QEJzlageS4Iajxig3I1KZMmReWchNvqT1tV9AgyPtv5rOW0Cz3e0FENw
	 N6kJjauPrz8ZW1qNMTnrYpmHbHev+ZYjNtqjU3DLmMb4rRHqwcipx9wUzjjgxbnTPHoj+
	 P8NKNm5YBqfePd7EVov2jCQgGdAqLqaPEbU0gA4esKixi0zI/GUfX+ZOqhFYrSA4EFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KGrMNci/0JyjqJX+EDmADwQ2kHvjMXbK8VVZwcIFTsA=;
	b=i58TMTuRewsG5pTQjn4wv3eybOj+kI8oXaLs2Yu0aiykDPc6bxPM+mPvHWY4k9t6xhaP
	 qqJm5yy80ol/kujywIfaUJPIIxZJJMxc5Yomrxct/m16VXT1SytoJueZSTU/p81D2FkQV
	 LR1FL85wCMqsJ4G/+haPtWYqRGqCFUz+8RPaUGZVz2W3YLI7DiNYGn2RHpid6+fT7+YI0
	 26LqgmRJTRvaYh0aVEjbk7XZjBR+JV16YitAkNNBUuGXshl712u0EBFFf1mZMWP47ZmYQ
	 raQPMYSGTgoHyQObLjvFrqQsrFDTE1/TdCF8xYm2Nk3Hd4NcA0xl1Nle5/y0OplrZ/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=cogentembedded.com;
	spf=pass smtp.mailfrom=cogentembedded.com;
	dkim=pass header.d=cogentembedded-com.20260707.gappssmtp.com header.i=@cogentembedded-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="naDwc/BY";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA596606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA596606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cogentembedded.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cogentembedded.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cogentembedded-com.20260707.gappssmtp.com header.i=@cogentembedded-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=naDwc/BY
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc2ca6bc6eso8829485e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cogentembedded-com.20260707.gappssmtp.com; s=20260707; t=1797073388; x=1797678188; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KGrMNci/0JyjqJX+EDmADwQ2kHvjMXbK8VVZwcIFTsA=;
        b=naDwc/BYbriDCiiy57P0aTHaUAxZ1j+LH9kqN+lkSYzzTjB5TC/fEiB7l1GP/Njz0M
         U/FTfZ/kV8VQCerueGq9Tbh7wGCoTfh8hOD5qj9hWI/caWNK2w7mD9gFkgKIFXj46U0I
         0Xh/h8kEhuOn7Hwywn/qec8UzWUikWBfIY70BO4sGUhW6O+kyaNq/z4Ty1whVLYveoW7
         vVqtoWV2LOJ3MOFoKrl/r3KEZ/6v5cgNgcoIJ5Z1aRDyB2+LaX/emU34zhryIX8DUMfO
         oqVo7+ljQ//OcBMKVxSFzbSBCiv24smXn8Olm1tEUNZr61p5qoVn/vvVFOfNR6cTXYLO
         A1gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073388; x=1797678188;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KGrMNci/0JyjqJX+EDmADwQ2kHvjMXbK8VVZwcIFTsA=;
        b=JRuehDdjoeBfGxSrG2bS2IVWWpBCjVTZDiaaw5A6To+1fjZRiPB/QiRRhgYxD1WjtI
         OloseSNCpG1fQOp3Y9sayta6Vmp6/ExlOU8E4cNfhIy89dNGHg2MaWSu86o+BMY8eeoP
         lquq8/lVlWl7tTP2SAtT/f/aJDmCvKf3j7YU5mvFevsak9KGntEUZeT+7s+LQUsqoP9m
         dZX6KNUi+jNisNNTtfPMDNF80euVojxYTAuZp3xSdRr3fV3SHbl+Tsil8qeLLK0sTC+S
         0RgbsijHUBmk2xyGvRKFsn2Vcf3/ffsQ2DzDwK6d1ZgOoPq8yGpxSCe2/uNFEAaLz9ov
         1uBg==
X-Forwarded-Encrypted: i=1; AL+hErEbzrXekQx+Y1rNB8accaxZPH5PhvBxJjjna9fW7nMS2UibkZ68LAD3d8opcMhW0p3M0QwaywNkjmgEDVs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZGe5s3NjyA18kbCVCSpYPsXRGM8rsHuWQaZkVSnxu/nkywS9q
	UBYKomkjUKNAtC7mE3OxjQ/8V65VcQwkjMzKwITz27eguht7MelZ/7rN2HE+mTySbtI=
X-Gm-Gg: AZFdTZfLyr4hudmYmN+5i+6GRNIedr5uLLywOYEkXOTs6TE6ofaHbi+3qf53ibLqcv9
	SkUrjgtwRv7dQWyA8n4lHaLDaqAFl9iTP8ZPdd7Z2nndmtX0Ixzllq/xtYDbdel46viaT0w8A7Y
	D5d6ZtatfPBDLhEPFXQyJSug73ZcO3uLN9L5RF1igBPzUdZqpcoblh0ZpQaWR0A7+iUM8wzY0Dt
	tbR27FpH5Zysnf8jfEbIvdyW/mNO1SavMG/QXibfpfHiB4gcw56Y2wQzG+nreNE4E089KMyj/Y4
	UfSzPIfHNCTis5dlGl87UlvMV3m8VHlHKxeLhzhgEPy8TbLgnHfG7Wa58jERq93NoNAL7jA+Nta
	KICA2MhIDAyzrH8qv2ygolEwWSg4l2Jv2MnbHe8XbDPnXeDLTV++oWt7s1N+EflMAPekAQivD6k
	5RDECeMy5EzHdxaX4WQQ/DthPe3cNS5CDsF9H25J7aqfCjwJMf8l0mAjUkqqGAymGMZ0uoAzrW/
	KyvI7Vz83c9c07GBGcA6I6fv3i8ZVHGC9m2jz3LTAXQWafqb2m8BJi0Sa8exQkFaMe7diCjy3wg
	M5kog2cjBUBFtJIFchmCgaHt/pki7WKEFRp5GAglSLeTMbhFvWYbKTze
X-Received: by 2002:a05:600c:474e:b0:4a0:20b4:ba93 with SMTP id 5b1f17b1804b1-4bc31c39734mr47101805e9.16.1797073388287;
        Sat, 12 Dec 2026 03:03:08 -0800 (PST)
Received: from ?IPV6:2a02:810a:130c:3600::608c? ([2a02:810a:130c:3600::608c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a47e991sm86564695e9.6.2026.12.12.03.03.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 03:03:08 -0800 (PST)
Message-ID: <6053db6e-bd79-440e-a963-cb8d7df57047@cogentembedded.com>
Date: Sat, 12 Dec 2026 12:03:06 +0100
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
Subject: Re: [PATCH] media: rcar-jpu: free the IRQ before releasing m2m_dev
To: Hao Jiang <haojiang@stu.pku.edu.cn>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-media@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211135143.2257865-1-haojiang@stu.pku.edu.cn>
Content-Language: en-US, ru-RU
From: Nikita Yushchenko <nikita.yoush@cogentembedded.com>
In-Reply-To: <20261211135143.2257865-1-haojiang@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
> (07aa4b02beee), with CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y and
> CONFIG_PROVE_LOCKING=y, using a stub platform device that supplies MMIO,
> IRQ and clock resources; only the test environment was modified and the
> rcar_jpu module under test was unmodified.  In the test environment only,
> the remove() window was widened with a kretprobe.  Without the patch the
> report reproduces in 3/3 runs on 7.4-rc6 and in 1/1 run on mainline; with
> the patch applied it does not appear in 2/2 runs, although the fake
> interrupt is still delivered inside the same removal window in every run.

The pattern of not explicitly unregistering interrupt handler looks to be massive over the drivers in 
the kernel. Indeed, interrupt handler registered via devm framework typically remains registered when 
device is being unregistered, resulting into windows with interrupt handler registered for devices no 
longer valid.

However, a properly written driver must ensure that the device being unregistered is no longer running.
And, for a device that is no longer running, interrupt handler can't be called. The call you are 
observing happened due to your test environment is creating a scenario that is not possible in practice.

Due to that, I won't ack your patch. I think it just pollutes the code for no valid reason.
Devm framework was once introduced to avoid exactly this sort of pollution.

If we indeed want to avoid interrupt handlers to remain registered over device unregister even in case 
when a real interrupt can't happen, then I believe we shall address this at core level and not at driver 
level.

Nikita
