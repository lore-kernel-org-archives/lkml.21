Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797741680;
	b=4zGgXjnbQc1fjjE3rccXwXiI8etLOSQyoRf2KTOY5CEVl0rIgt7oiE4rlLUYL7PViaHc
	 pmPZyk4EJ5sG9XIGJzxjkgrEjzT+fiFrWz4QPmQ/hofyk7i5v82UuYsjhYzo7jn+Fjx6I
	 x2kMcHARltV4ekheyY29KHs35pEV6O3hX9a1KYYdLG7w+eweCjqaA2V/cbT2GsStCCv43
	 l6Iu9YUclxJk1IRF6HFWm3OziAaUYka34cCMCjYXe5v/pdchXyIxEAryZybOoKvtGjqAP
	 tmI7qRPQyp6/BG3Jq7KaEYAx5GqT+HGZVu7bdqMBWuZJGrfH1wYrKBvXIq1O9VvSsfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797741680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=nS9EsSEk4UAcyapOSEVAmb2BgqOZlkX+Ivxfty+RF1U=;
	b=j49mao4VXL1pZPlSwcWkdi6DFoV6P75a3aER/9kYaqxLuu0StgRmuz3aLJOTCCeKf3gA
	 /wziXeHYxY4gim3CKzHjbMyqUaeDN3ajnRXZHRjM9J/Z0cC+kAJBFLh2CUbfTYmxJi3Pd
	 cmGIGs1OlU5Ka4nrXXrAyVRvXgFK+Tr13n1HdrUmemunpFik0SaxzL9FKK1M8ywN4XtpE
	 8/qOngqDl8gE5dC/OCuyGCWqILRpr9PHIJAwA+eJebUmWzZc/nQU//Y9PJNwJUEEjqrDr
	 +X6WjUuj0SvaG/ThaThfq/AfA0MMnfP0sfKzFJUXzgjodpKdPj9x7bxPk8DJxjL+VFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xGb8Dngq;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C3C606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7C3C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xGb8Dngq
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a3c08d6928so4999995c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797741679; x=1798346479; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nS9EsSEk4UAcyapOSEVAmb2BgqOZlkX+Ivxfty+RF1U=;
        b=xGb8DngqWMps2PbI1YXN33rv8zJ8A4773Q1ct4DU8CdQcW1tebNu2+hiNebwzH5MV2
         1doBok7RHwDlT9IDPaY860Z6mHd8UIM2QI3Q4O01AHVENr+XJV/zRoInvg0BtvCAlPxP
         ZoH32doSQGUjCYalL5e+KgUp9e2Vp3xROmQzMZjY7OyQrCuzmqKWIKg+BMxxVE7FoEh1
         xa2Ztuw5fr5eYPtouptARFkJW4NBoEVOzoA4T5KKgDL0dpERQd+ptZ7pK0MdNx6zcK8n
         Rut/XGAxkzNenWFHI/aVHKQ1qfwPhnApbHhQ9kYILNBh1KQ1rLJbPOsSKRFejhXxLdOg
         HDuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797741679; x=1798346479;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nS9EsSEk4UAcyapOSEVAmb2BgqOZlkX+Ivxfty+RF1U=;
        b=IJy/WM2cU/JV7Jr5hdQNvueHYhANhQEbbv+RVygb+Vf3Ej9D1/RWtBknVF4grTOHRC
         3gnhJ2+lcnIrGjJPvi05bUVwJvv7tUIb0BN8hSk8en8XqPIHUlTMHqVMIhfeveKvuVYR
         4Zsakon+yPGi+Lo4cMtx7rrbR8EQqH88N4xBnIudn0ivFLeo2Ji07E53XqEAlRBeuXTZ
         QRS+HqU17YboBP9cppHJ6Bo/KZSuTrNNSWsuy3hQyYgm4rpbbtUIIZOQ5hj+Zka858CV
         u89odhWB3u6ZLoR7TObtXzLt4lLKI24D3fdb+0YgzS/cEGSUzmaKkTDvCLB4hx6IY/QZ
         AfaQ==
X-Forwarded-Encrypted: i=1; AL+hErFPPV/A+29NmYUhICcyDb/PrlN7x3V6HMzqtipU3Ntx781itIwNAoVDbUyoLRIhxj0A0YcblVb5YLwTadA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqxQ+z2FSvChte+s8UUOcNIipuFmqU2mNV4JKTThwNb8CQWc/i
	K4CtzRIeX8Mk65LXnsqgA57XboGVz3GHpWoInU0UNKIicweAiNozVamR
X-Gm-Gg: AZFdTZf/nydOpu8ZVWkZpwtS1qqItTzypP20S8knHg48uHv5MVwm86SIa4D/tcvnlss
	83iozkAp5ZAk2w3eM7Iw6WPHBlpgpo5hO92ImEzl2rZtOAKGsqkcLEVwhE6t7gM35uMpUgJwJdm
	121alv7OcdjBK4oKSccp1+4DCHsEolLsQrnsz7FoUnrbQ6cutz/fQHrDbC9AtA0+axk8a2rVygn
	sV/ztk57SZYkjJlAAiN4vpgD+NPe47T1LhIxN06MQtlc6nuPH0Vbl6V9TNN7xdMy7FSBF2kj0Ga
	jvpvPTK+donsktl5X0417fXf4Zr88Rucs/2jQCGxSXbblPM1fWSrBREPLWt8m8P1R+5qfju1Ifi
	GYaedK7FW2jb9NG3d1x4QZSjdsHWxZDhIu5P3wHYumMHfDev35nViR6gOaBvJTB7lFb78Q2v0gR
	QFzFXGdOdJnl7iqNs0pDlvnYZzIM95Yaic1l6sPm74WoI0WPrA+Hk99bn0y1aRJrjTgv6CHNsSb
	y4f5v287TXJNAdQDin8jGBpYRj6WgHZ/0Hh4nxJac5U2UvrDsKH2b6uJtNml6HHjmubAW23nY7q
	1O2NCBFQW405gKfqbAZ8EmT8oJ4aA0e2GoQxrkOrvVxjfRSu30mGdfOXHKWSmzxkZnmyT3FeOvs
	KawrZ3ZRivj8q6vdJFpCllgfB0B6AS/bPdKcdbKw=
X-Received: by 2002:a05:7023:c9c7:10b0:1be:3e02:fe94 with SMTP id a92af1059eb24-1c1512497b1mr3336067c88.29.1797741678683;
        Sat, 19 Dec 2026 20:41:18 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:6d70:29a5:31e2:f246])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm12694674c88.10.2026.12.19.20.41.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 20:41:18 -0800 (PST)
Date: Sat, 19 Dec 2026 20:41:15 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: jiangtianyou189@gmail.com
Cc: stephan@gerhold.net, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, linux-kernel@vger.kernel.org, linux-input@vger.kernel.org, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 2/2] Input: tm2-touchkey - add support for
 cypress,zeroflte-touchkey
Message-ID: <aydcTASrDyNKrKms@google.com>
References: <20261218-input-tm2-touchkey-zeroflte-v2-0-3fd597b5c092@gmail.com>
 <20261218-input-tm2-touchkey-zeroflte-v2-2-3fd597b5c092@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-input-tm2-touchkey-zeroflte-v2-2-3fd597b5c092@gmail.com>

Hi Jiang,

On Fri, Dec 18, 2026 at 03:48:33PM +0000, Jiang Tianyou via B4 Relay wrote:
> From: Jiang Tianyou <jiangtianyou189@gmail.com>
> 
> Samsung Galaxy S6 (zeroflte) boards use a Cypress capacitive touchkey
> controller that shares the same I2C keycode register (0x03), regulator
> power-up sequencing, and keycode mapping as the TM2 touchkey controller,
> but encodes events in register 0x03 as a two-bit status field per key:
> 
>   0b00 - no event
>   0b01 - key pressed
>   0b10 - key released
> 
> It also does not implement the TM2 I2C LED control protocol.
> 
> Extend struct touchkey_variant with bitmask_events and no_led flags,
> track per-key pressed state (releasing any held keys on suspend), and

Doesn't input core already do that?

Thanks.

-- 
Dmitry
