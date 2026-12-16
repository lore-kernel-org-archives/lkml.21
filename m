Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440381;
	b=TVHeS9WNU9zVI+2v7hN0DnVa9VD+q5MnZtXUVM6eZPSZx1DhbJ8HFTqci1yi06g9r2mT
	 53OYxZFJcr7CIW+SB8puxmNh/ASEXDcPjqW9VOlxxC4J1t77mc5U6zUSVDW7sjZOiPkLT
	 M69gi0N0ySN0TNEyXj7LxY4uqIDh62WDg6ZUJa3KjUijVcfuBlm/c2uoRN+Wh58qzFMcE
	 P4yObzGvXL2ru9YNsmbckz5j+fVHIjHAig+bxiK/1eUZ+BDQBUT60rCX4okZDer+1jd8l
	 xgrP0Yl+nrt6XdS2iJXMmREq4FdoeFd+CKv0VHoE6i+mg6ROV2zibgGcYbqHm11LT1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=QeTk+zAVG9gJ/bXXnFlVbKNwipknNLy3jtswmlBDZuk=;
	b=wazh4l/AUT/4PDyqSbiUB4MA51UY3bzvmUA5ZzO1zKN7MsiStU9bDMc7/25q9qp1qEpQ
	 qtVrUcNkFtNHyYe4EwQmID19DA2y4gwsmVvFW4cAFUapPzYQumH7hgOvb4Z+Q7sJMCtM8
	 tXfSR5SwZ/GDyxGnQ63tuPUoaQOfaFgI+pkttE5lB31u4T20KkQwMwcvq4siiRUvuUb9x
	 1mkuHh/gyqNR2QNukhHh5e0PgC837tx7FT3SvhRnfEtb6lca+bn2ua0EaH+AZsIBdBHNK
	 oHwboOn6yB/YsZxIOIZrRkUP4ljB/5JC1bWQCnH7er9BRDj3f1UPBZ4ft6W3T66fXUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISrBu9CN;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E14606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7E14606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISrBu9CN
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1125494b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:59:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440380; x=1798045180; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QeTk+zAVG9gJ/bXXnFlVbKNwipknNLy3jtswmlBDZuk=;
        b=ISrBu9CNfO4veK20gFGCSzJxFN2dDkrZ0nz/helaZkefIi0ULK65jvLlN4S+sDXJAy
         QlqB/I7XHQ9ZGDWgRoPbATd/YPaUiqXNa9u6y3QlZkhTCU3ipwyirwGr0egI+Ee032A4
         0X7GegqC8IzP/w3S29Tj9ZT9JDsm3YwAhGMY2NpkgJpXBNAVfwKWRDBeQT21tOI3iwTS
         IlCVu9ApqT6dh+RJydWXP+fMbXc5DEjA1gTdUoVz8GIgB4HxqEqBpO7GR9t18fcgGtAs
         HW37dZrcaM2pBZGKm5TqTwYlhJJQD0K/DCjxKpUJH9s32K89tnEe2is1n6LWwHCag54b
         T/NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440380; x=1798045180;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QeTk+zAVG9gJ/bXXnFlVbKNwipknNLy3jtswmlBDZuk=;
        b=J8IOvTMmvUFJivwlIIGPNk8cTn2G72uWCUiybfyJbeO0gD/QArMBQ77gA2T+fQ6j2k
         8PMsptyeHd+Isv6Ry4GYfsAT3kOar/D/lNT4NxcViJYYri/poKiAS4qGFyb6tD32gw73
         qyTxjN/7cBECSuxCounHdrDieK3G3erQBo30NwIqG0FwJXnaCR6lrAmlPfpgInnyRqj4
         v1uVSPdczMJoycoixerY+YkHTvNBNDapwJgv/G7X/Lb6oYvaeylg5VJucLzhu4hASxgT
         jbK4lhz8e8AKAgqC1vmFfinpw1MRNXdqRwQhDgRaj2OUcs3Jv3R6r8nEGYy6HZY8d4MN
         /t3w==
X-Forwarded-Encrypted: i=1; AL+hErG/dQWRtDMV24bcBIAKlX5P9Sh7JP6Y1vROZdkK65LoPrlJpTzcgokdj1iqfF2RkoJIFZX7E75pkcGpT30=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzfvL99d4pMqDn1L3UI1qaqCbWYjj9fdSDCvFmviaEqWWG59KB
	/70/WZcCrxdS+02bmZzq5qos4CAyfB2EGj40IJ8jZK/GioLEL/afABpB
X-Gm-Gg: AZFdTZfQhpEUnqc9NCx9bNZQEoc8K7Ouao135APGfSGR2laJuC7zNnaYwWVBcjGLY+i
	MK5KvQ6IOsCHDY7fBARE/8PrRJ3sEdT2DYXevAD0klRB4ZIPK6Z7KzzMv2nrBrnCQzMy+qJTCq/
	qm2czZ7W6cHflwqZEqVyXs7QimZrXRATO42tqjv6KtRPJDrNqk7DbQPj9QrA7Zc65ky86TJTDIF
	vyISCJrVRGjkhOSlg8NtHBgSljj3N7I9IHvJtgifi2yzbcNQJ+n+F9Y3+OAN1+xRNp7UOVVWaQe
	itc3d9TowBh95JESs9HAuId5pC8n9lYs4gGWUYn/V9yWVl+Zoc2g+TIHD/H6IWQ/Zl/Boz1CFiK
	YRcW0ixOqAeqMlvrQNIHEko6qj2kWNiBZ1EGT5LFhpqcpYx5xA8fGlguyzuHp0zRtCBSAmEO9dI
	rj55LvwsMy9+QNNNIm15PuBmhk1GaFrK3YRVRxE9GlvA5Z3ZKlIqsgYAX/LQJ+ZZBvBw80YErMh
	qL/9bL++uUMTUM43b4v4t4emJ1dSGR7fY3a3ULzFF5SS8BVUvS6BuJHvgw3WI4Q6KVZ+kd/f6DI
	6IMCVHy2jcEkH3uOuj/863uy2ht2ZlB1Tyqtt3YdCtilmc8=
X-Received: by 2002:a05:6a00:408f:b0:8e2:a5ee:b3bc with SMTP id d2e1a72fcca58-8f08c547ba1mr2780461b3a.19.1797440380039;
        Wed, 16 Dec 2026 08:59:40 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703654sm5984035b3a.19.2026.12.16.08.59.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:59:39 -0800 (PST)
Date: Thu, 17 Dec 2026 00:59:27 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com, 
	lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	dlan@kernel.org, troy.mitchell@linux.spacemit.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, 
	me@ziyao.cc, linux.amoon@gmail.com, shuwei.wu@mailbox.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, aurelien@aurel32.net, 
	srini@kernel.org
Subject: Re: [RFC PATCH 0/3] Add polling temperature monitoring for SpacemiT
 K3
Message-ID: <bsbtm5afdsu7wkt2dfdqk5fzpftxb5e4wqiuy5q7k734vxrp24@dyqjwlpwjur3>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <b34e7630-412b-4242-8f85-ca32b3074157@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <b34e7630-412b-4242-8f85-ca32b3074157@redhat.com>

Hi Iker,

On Sun, Dec 13, 2026 at 06:44:38PM +0100, Iker Pedrosa wrote:
> 
> Hi Jiayu,
> 
> I have tested this series on a SpacemiT K3 Pico-ITX board with the eFuse
> v4 series applied and can share the following observations:
> 
> - Both drivers probe cleanly. The eFuse banks holding the trim cells
> read back all-zero on this unit (which I have confirmed to be unfused),
> so the driver takes the default-calibration path and logs "Using default
> temperature calibration" as expected.
> - All seven zones appear through both the thermal and hwmon interfaces.
> - Idle temperatures sit at 34–38 °C across the seven channels. Under an
> 8-CPU stress load, all zones climb to 41–48 °C and decay back to
> baseline once the load stops. Repeated reads show no drift between channels.
> - Regarding the initialisation sequence: with CFG bits 25/26 left at
> their reset defaults, the sensors sample and track load properly on this
> board. That is one data point suggesting the downstream sequence is not
> strictly required for basic polling, though it says nothing about sensor
> accuracy on fused production units. I am also curious to hear what
> SpacemiT say about those bits, as understanding their purpose would help
> settle whether the sequence is needed.

Thanks for testing both series on the Pico-ITX! It's good to see all
seven channels track the load with the default calibration.

SpacemiT confirmed that setting CFG bit 25 enables auto-zero
calibration. With bit 26 clear, TSEN reports temperature. Setting
bit 26 selects an internal voltage for debugging.

On my COM260, bit 25 was already set and bit 26 was clear at probe.
For v1, I've set bit 25 and cleared bit 26 explicitly before enabling
TSEN. There's no need to toggle them afterwards.

Would you mind repeating the load test when I post v1?

Best regards,
Jiayu Du

> 
> Tested-by: Iker Pedrosa <ipedrosa@redhat.com>
> 
> -- 
> Best regards,
> Iker Pedrosa
