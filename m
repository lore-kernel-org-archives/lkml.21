Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405155;
	b=NVLgWnTy2UGJvtIPuJLLJu1LBsXuTg1CS6VEQJab9iccBCWsqYyRNlCRjec5hhR8mVvi
	 AuPU8lnpxlYcLUijklv3eC29I2yZPznM3KAjefWLy9oO+FrAJ7uLFkd5GsrHY5m9XuwoC
	 Pc4Svea2wTqfE9c346YpLUxTeGOAQpZMc79Gto+v6bgjVMGuyxIRA3Bo7OXbLryHkmJZ5
	 QkwUQGyWc07JtwM+1/+W1rNe/WyPT6zKxs2mZ52Co4nSks8B5N+82J4Y4Xpn3WCmAPeML
	 KCmmiOOg6cn7osBH6qYS1z/dSTB6XOW0JGZN9gOCiaM2Z0vnmrFP9TZ5HsoNZE/VzoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MudRE7yHdJ2yFH92m++YwQi08IXvgWG2s4hEEqHxaHU=;
	b=fyBZ2t6vxEtRO8EmKa3k4y+wT8K+Gy5b4dVizFGpb4fEXEjpr+6M4YCoHHotfP+n7K6l
	 XqVgQYfkQg1pyCRAiN52C7Df0hsHTph8SiBKA/CEF4ymlTgxQiwypsa6Uv0MrgIjPmYUU
	 jLhYuiZI6GgXYMBXn5kzDhOxY5zUPmx+6wxUd2egFac4+LG/aRv2HIQsySRwX0q2nxr5r
	 57oX6mP5H2AROU+M44PEfn/wJ4exn0J9Mh5zMprc3NPK9NntJTDtnmLJ/Pjot5A8Xkuxy
	 2lZZqtWto6Pk/JR46AC2fEXreQQyfbhR0PWmN1EOtFzsTuGoZzsrGwVDUGjFQROGkyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=djLrigoS;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 207D9606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 20:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 207D9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=djLrigoS
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efce28383aso2910792f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798405153; x=1799009953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MudRE7yHdJ2yFH92m++YwQi08IXvgWG2s4hEEqHxaHU=;
        b=djLrigoSwDxwYdsRTgv8zh8edSal6nRJTjs/uH5QmnxyNKxgCNlSG5egCYJt7mY6eg
         H0N2/AnxrH+71ljA3TG/+M7rcdmjWp3LV/XrfmPLRnPdLv5YP+qc6Qsfgfn2FmuIw7H3
         t2ovmBHf3FCF4AxX6xKKaexfFZv1F8w2cdSgLdO+HbjhwD7QVMNYKVbjJy85j8XnSSkR
         GTwidQAwrkf4C/8uYVpoxUnfLH9t61oyAwTBl1clfKFiygr3a7S9JhOO3Tzpnpv/Zp6q
         eQegU7ldsTNbkNB6ayAWwts/N+juUJmhf7rNDrx/txQlFLOpPIytro2Ro00wVv8Zx0jl
         EE2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798405153; x=1799009953;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MudRE7yHdJ2yFH92m++YwQi08IXvgWG2s4hEEqHxaHU=;
        b=VHhAte+hn2xrl+2uw2GTt7oG3e7lP1KrL0bXLxiPyzOwcbNPZCEz+xF6cAnZGmRi6W
         vM/sfoecfH9cYSkix7qVP3Aq8AKEGvXomMxYlInFo4QBLAWfWvxwkQqbfR/ypMM1C2H1
         1w8/6vMOgw1B6PCloUm0qm46ebIbI312+zU3ba3qI9HrVBU01L7jBNcsBG6/YZf+/cT7
         W39W+EwBblwMiuU/GHg8HRpjkk5xwBub5B5Mx8uDGb/38wYtFxZFpOJjEM6gmGzGI3Le
         TiFxcADHHIOQenmXwGAO0fkGlRfq+n+CUQzIwYqZIZULK2E6RiPjDorzcoLnlSQy1pt9
         HYHg==
X-Forwarded-Encrypted: i=1; AL+hErEP15/xn+m4RW8B6+AWK/N0lnLPYpm1fMPlqExOeMityyaI/h+R//e0MRqEkBANEO9WPk62DT0UeDgMPgc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwEIcSbziqPgmdIJT5GKxxgKVFySZfs1cKdqMjz/ahUcpEhEEO
	nqRfN7QlKrL2RlooEpcKV6Cufe89IeKHWOSiDHZyZtUqw6awfZIpYMkI
X-Gm-Gg: AZFdTZccHvCdA3qfuq+o1g/sFTHOyRWvHbCIQ8fZpl7QDw9fCl3ESkdFjhpqJ44LJM5
	DJbgGS4o2cBQZOKntzUCz89GmLtoeTbDDgWlZF/e1KgN4j0Ndht+FwMX6y3gN9kOfmGbgmZkX4T
	JQACvzua0Bco66ucjXN+ogkls20mckAb/O6v3u5oRBBax7eVV/lO6OR7KDHX0pMZ0rbRMdooLFm
	xnUNrVibJpmHi5+pl3XB631wWukNPAmgS/pTnzicYnwTt0pIYu77Nnj6BVuYjQHkuLGkakD4aSj
	FW7lENNaTCgH6pjJtTut4sPbhDol2f39dBr232Apydq1L/BWPepbXDEUr8WKeA/ZauW8qdp+ftY
	9I0xL+Iw5pJpVKqy0ckKSXe2aIzi/QioTLW+oB8hnslSo9Z27p58OBuErmC1YrIShkRSSLFw+pf
	H3qdZCAe2ee/fPetmC8nhTfapI5jBbI1Ks/UaENuctOqXM6hOPm1UqDZPhWX3MV6EC+Kh544Pim
	AvOe1MPJnX7585CfpU1svILPLNrDrJrJ8F0NAmq2HheURFmVVOAcq/syYmWl7xvbsYH9dmEv4nf
	zCsxQyEnHecx3kx4LKJg/FnTBTxVBKw1YYRXvwmGqQ4amKzy8urOCFE0WZHT0CoewuoxyMwRaMM
	Fc5EZwA==
X-Received: by 2002:a05:6000:26cd:b0:4f1:4e8c:495b with SMTP id ffacd0b85a97d-4f14e8c4b20mr16772563f8f.14.1798405153232;
        Sun, 27 Dec 2026 12:59:13 -0800 (PST)
Received: from ?IPV6:2606:4700:110:818f:16d5:f46f:e7b5:5e2a? ([2a09:bac5:58b5:2682::3d6:69])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm51857584f8f.21.2026.12.27.12.59.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 12:59:13 -0800 (PST)
Message-ID: <5756ea09-3924-4473-b662-aae745e13aa9@gmail.com>
Date: Sun, 27 Dec 2026 23:59:06 +0300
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
Subject: Re: [PATCH] platform/x86: asus-nb-wmi: Ignore spurious 0xe5 events on
 GU605MY
To: Denis Benato <denis.benato@linux.dev>,
 Evgeny Volferts <eugene.wolferz@gmail.com>,
 Corentin Chary <corentin.chary@gmail.com>, "Luke D . Jones" <luke@ljones.dev>
Cc: Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261015163029.107250-1-eugene.wolferz@gmail.com>
 <d27c2b12-8968-4eec-b925-d5345ba1821e@linux.dev>
Content-Language: en-US
From: Bartu Alev <bartualev@gmail.com>
In-Reply-To: <d27c2b12-8968-4eec-b925-d5345ba1821e@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 10/20/26 1:12 AM, Denis Benato wrote:
> 
> Hi Evgeny,
> 
> Thank you for your work!
> 
> I am thinking that a quirk with e5 in the name is a bit overly specific...
> 
> That code has never been handled and is just the EC repeating some settings.
> 
> I am thinking that perhaps the best thing to do is just create a case 0xE5 that
> simply does the ignore with no quirks check and a nice comment outlining
> why it is done.
> 
> I don't see asus repurposing that for something else honestly so it should
> be future-proof enough and will potentially avoid this to other models as
> well.
> 
> On the other end it would be cool to know what that really is telling us...

Hi Denis, Ilpo, Evgeny, and Seyed,

0xE5 is the Battery Health Charging notification trigger. It is backed
by DSTS(0x00120057) (ASUS_WMI_DEVID_RSOC).

Two conditions trigger 0xE5 on FA507NV:

  1. Long-term AC / 100% charge reminder:
     After long periods on AC, the EC repeats 0xE5 every ~10 EC ticks.
     It stops when AC is unplugged or 0x00120057 is read/written.
     Linux never reads 0x00120057 after boot, so the loop continues.

  2. One-time 24h full-charge expiry:
     A single 0xE5 fires when 24h full charge ends and the limit
     returns.

When 0xE5 arrives, DSTS(0x00120057) reports these bits:

  Status bits (live on 0xE5):
    - Bit 9  (0x00000200): Long-term 100% AC reminder active.
      If the limit is 100 (and >= 30 days since setup), Windows
      shows a full-charge warning prompt.
    - Bit 11 (0x00000800): 24h DeferredLimit active.
      On 1 -> 0 while the limit is not 100, Windows syncs the limit
      and shows a "one-time full charge finished" prompt.
    - Bit 13 (0x00002000): Smart Charging prompt flag (models where the
      top byte of DSTS(0x00120057) is > 4; inactive on FA507NV).

  Capability / state bits (boot DSTS(0x00120057)):
    - Bit 16 (0x00010000): Battery Health Charging supported
    - Bit 19 (0x00080000): Long-term full-charge prompt supported
    - Bit 20 (0x00100000): Forced 80% prompt/timer supported
    - Bit 23 (0x00800000): 24h DeferredLimit supported (started via
                           DEVS(0x00120057, 0x80), or 0x180 with Smart
                           Charging active)
    - Bit 24 (0x01000000): Newer DeferredLimit version flag
    - Bit 25 (0x02000000): Current charge limit readable in bits [7:0]
                           (60..100)
    - Top byte > 4:        Smart Charging supported

On FA507NV, DSTS(0x00120057) returns 0x00890200 when bit 9 is active
(bits 23 | 19 | 16 | 9). Bit 25 is 0, so [7:0] is unused here.
Reading DSTS(0x00120057) clears bit 9 without changing the limit.
DEVS(0x00120057, 100) also clears it on Windows.

I came across these findings while trying to figure out the charge
limit; I hope they help clear some things up.

Best regards,
Bartu Alev

> 
> If you don't come up with an answer I would defer to Ilpo whether preferring
> reducing quirks or keeping the symmetry within that key_filter function.
> 
> I am fine either way.
> 
> Best regards,
> Denis Benato
