Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264733;
	b=TaoeNinBef0sT/mnf4JV5kK5hPqc94Djg8LApdL6Las0biM/mlrXKVrsVtKPTpg8+Odf
	 LUWVAQPL++L38Qb0MHTVvg9OLWW6Orxbf93V4AMz5QwX/01NvMH0507ZIglYOoAouAfRG
	 8x2c5ZpZLBBMT5er9s05964BJyd3y33fj0IQi9vzTMbdtcOGSgMM/4eamZ2vnfm1TTioW
	 w+UjPARIGz/q4Xzpp67bbdVDjlf3zvpegEVUPqloCdQ2UK7jhUiixGJ5LEgo977m2dbGU
	 nhCt9JEcw8X1blAy1Tff03ouZ/xImdnxEbKFqd+tuhiU9TONquAf7mvQF/xHsFvbXPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9h10Fvy+pD6BhRb8YfVT+kH/0v7U7yf3Y0XPnE069OA=;
	b=P+jrDfhzqEsGFamyKphmmo9LfZDcxrpZXZQHse1HibXgrAUR/4/z8HZ8jati9tqW4u+m
	 wVZctQM+w6H0V/I7jyFqv0kutaezzQWmfGf/N8Pb9OQ9frHt3MFOz8e8qAVOopdHaVrtO
	 3b6zIzMpS8EWSarqF3FrkDC0bqgrP9klfQKbDvBBC1OkrqoUd9gOMW1lQ0v7rx1haQt1a
	 H1RxlIVOY9pquzdQltiaEfArlgA92Asaosox9tdijdQegYp+25P8osyeTIV68nbB7+CIW
	 5v1Rz1Rabfxs8jWjnjAciCD5TMlaEbEHF7cS03wPPO6wtftVb+fMmaZbj/40WI2bM4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3012vRa;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330D0606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:12:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 330D0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3012vRa
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3959a7dd4so2048345e87.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:12:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264731; x=1797869531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9h10Fvy+pD6BhRb8YfVT+kH/0v7U7yf3Y0XPnE069OA=;
        b=C3012vRaM+nSoBfmVSsg14qPEALfLFJB8kwOTZYgZ0d3cnNx7sSYvlqCYHbYxkzvLr
         NCHgVNK/UoQAdUYRZyHGR4nsTiHNEMYJJv7SJ4ejSB0hY/PkC6MzrvuL8t/GjoRDY9BY
         +usddDRZ9fn1I+YFj4JnTSZqqrylucL1ml5cBE86cWU1opCYLe/14bsVJ56MIC5W+BNo
         +cHq0/Kn+sMNgARaXvhbAd1pKuWCNLwRwT5T7BbwlXROk/gZMryjbGIFU+3xN1G1axJs
         dlFtTQFywPRRj+zz7UIkn7ijZ+5bea931bihsapY2s70UB1dPFZKcVmDFCiuxvRFrhK3
         887w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264731; x=1797869531;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9h10Fvy+pD6BhRb8YfVT+kH/0v7U7yf3Y0XPnE069OA=;
        b=2PEatqOtKnWmfyGAVywBZXdbJf3ZQAU1YxZsb2YS5Dk3kYgatwmRqTP7lg8GITo5Px
         BU44+ezfvVpsi94J6VbfCERxfP3ewjlbTNLb9uOXAFvJH0ZdXDRytIVbpUJL6z3TJVaY
         cyDgu+CVD5VBAFe/+JpzOQ+ufBh7uDgcAz87Tts2X3nFHCt/KwxhNNcmAId72rqTHm7T
         DkdrSeJvpmVfbvbzJr61yHERRGgAs/bUHY5gFDvSqjlc4nehA253l9DTfBDVs44nYjq0
         QbnGjqr1NasQ8ZbypuwNOZOpzLjvgMI/k8c54wpLDlQTP/To3u4iv/giHV0mRYzvvtfz
         VRmQ==
X-Forwarded-Encrypted: i=1; AL+hErFXGyIPV0j9e++I/v0gY6vyJ6Tcixhqhn8vBHKoKhsNnZhFuZo35CRMiMsHpOleD0HFT7NevMeOf1oDi7k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpgaQk5GQj680FJxFvp2VxLKSlCrkJUKh9muQAUIbFf889nhEB
	FRQClGWHFU3S3PlMxacRS5YuAPHz8e5T7bhjzTHyqVsyTtwFlptKR3nMG4EK2nfTrSk=
X-Gm-Gg: AZFdTZdS1skiJMb1giOprXC3jEEAKHoSe2RvkOzjnIwToo7AJkWzhW827Wzy5Nqho/V
	c2gHtGt8PIsS7Ik98jj63u7MIku9dXGhbYlxtguDlWiy6dgy5qoAeATMIY2e0vL/zPdhhya/THb
	bjmc/Ne+IhrMqIeGgm3frn2TAEz657c9F0Hr8zEL+n7Wh1xFBahpWxCGBUYkomjP7zDCnWMXqOE
	gcQQp1BN4PUU1yMY8R6BY97/LYMSdqV9PvsADd9gcdGVJGebUT7tPkdDxxfR24M/S4WBtYBrt+w
	buHFgCw7IxKQ0YU30iQZLFRst4rVJuY2/WR4z7ZUGf3+PwLl9mCBdbnXkWfZabCgc8A0+GJc+8+
	2EQj7cupBGa41plSRYyoRH73sS4UCD29ojN2AITLczCpt7XCBde7qegLkMwuTjmTwk72IkjzWB0
	6wOGOPRtlB+/Da7kqEHgg00KysL0gnsoMzMxiRs5KfS5OIgKxtUdDjKC/O4eDH1SbdOhMIaaOXr
	6gFjHegdxi2pIHizuADM3kH0rda2+Rem6N/kEBWrUYgQf7CauqcxPVWbS8XzvfI+zY/dhmHnRaf
	bpVa4l+mjW5v01lgJlAlKl0eyT6LvLlow5yT94cGDEPA97fF7ID2lzF940zU2axXYlrjoJsXPMa
	GSqHVAwZW
X-Received: by 2002:a05:6000:4b10:b0:4d0:ceb6:cbc1 with SMTP id ffacd0b85a97d-4e4e6c7ff66mr13189532f8f.14.1797264683006;
        Mon, 14 Dec 2026 08:11:23 -0800 (PST)
Received: from [10.25.209.85] ([128.77.115.158])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2091ecsm11293187f8f.9.2026.12.14.08.11.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:11:20 -0800 (PST)
Message-ID: <50393f8f-8eef-42b0-9765-d02caf9d0038@gmail.com>
Date: Mon, 14 Dec 2026 18:11:18 +0200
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
Subject: Re: [PATCH v2 2/2] ASoC: wm8962: add GPIO interrupt controller
 support
To: Mark Brown <broonie@kernel.org>
Cc: Charles Keepax <ckeepax@opensource.cirrus.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>,
 Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, elena.popa@nxp.com,
 cosmin.stoica@nxp.com, patches@opensource.cirrus.com,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-gpio@vger.kernel.org
References: <20261210135627.1031-1-laurentiumihalcea111@gmail.com>
 <20261210135627.1031-3-laurentiumihalcea111@gmail.com>
 <ayAB3ZP2qu7jsiwW@opensource.cirrus.com>
 <1fe88db1-d9ec-4806-91d9-ddd9ef3b5419@sirena.org.uk>
 <b0a0bb16-e6d7-4916-a958-757ca2bc7d52@gmail.com>
 <a1dc2470-bb83-4415-911c-92ce6e0ee79d@sirena.org.uk>
Content-Language: en-US
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
In-Reply-To: <a1dc2470-bb83-4415-911c-92ce6e0ee79d@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/14/2026 5:47 PM, Mark Brown wrote:
> On Mon, Dec 14, 2026 at 05:29:02PM +0200, Laurentiu Mihalcea wrote:
> 
>> I think we need the Kconfig though
> 
>> the reason why I added it was because we need to guard the GPIO IRQ code
>> for the scenario in which GPIOLIB_IRQCHIP is disabled. If we don't then the
>> driver won't compile (because struct gpio_chip doesn't define the "irq" field).
> 
>> What I've done initially was use GPIOLIB_IRQCHIP for the guard but then I realized
>> GPIOLIB_IRQCHIP is not user selectable so the WM8962 IRQ feature would never be
>> enabled unless some other driver would select GPIOLIB_IRQCHIP for us.
> 
>> Another option was to make SND_SOC_WM8962 select it and drop the guard idea but
>> since we didn't do this for the GPIO support I wasn't sure we'd want to go down
>> that road
> 
> Just select it, practically speaking nobody's going to care.  We don't
> select gpiolib since there's stubs for it.

ACK. In that case I think we'll also need to make SND_SOC_WM8962 depend on or
select GPIOLIB to satisfy GPIOLIB_IRQCHIP's dependency. Otherwise, from what
I've previously tested we'd get some Kconfig warnings during compilation:
"WARNING: unmet direct dependencies for GPIOLIB_IRQCHIP" (GPIOLIB was set to n,
GPIOLIB_IRQCHIP was selected by SND_SOC_WM8962).
