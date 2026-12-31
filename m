Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.237
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720929;
	b=M/WKofoWxKxVPDOpRN0cNJNffH4NEdY+EqzJMKptYXxAe/pLdD0/yiCRzn/Vdfu3oCXZ
	 w+newqIvs1ZQXyQDv5vx70JOsx8nqD6njTsAF4OLD9sQpI26KJ/ScwuP5ooSOsFq2eADs
	 ROS0EG0Fax/UXI2nfV7/GWOHw0C/Y/1gbW8hMSecCHCALrm5mfnyXIKwbH3xswkEQ8kIs
	 JCkFqZJ5IcNePdzJlY8FSxwtnmF2ZK4Mkb08qIlKqd7qr1gkeqUoyeMHFGSTJHLGHr97v
	 4cjf7BWE3/KV0nt8okWwE2LynIWBYSrzJ2fyG5u6BoeHqciC8Ai111zyZBobI3Z55Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720929;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Message-Id:References:In-Reply-To:Subject:Cc:To:From:
	 Date;
	bh=Vgt+s9YySMKTMhH9BlC1XRqznAY3yT2TN/7AxucTXxE=;
	b=WcFB5DxvoSqZagDVK4uh5OjtcHz1pUDKWdz+pA0bDaSUh5b9tppjHdLsWPHoYfFDcvDq
	 fjECcLRh7yR+drS6waytHb9ai9bkgF2QTR2pwJM+NqOkjBFNL/lUyrVBR/N8bzKfcGR6t
	 VDIFQPco7v+j0ucrf5lpaLXPspoCWmDOhtJ96vCdC+d6JYi4+Y56PfhCRnNMZF7ITQ/nm
	 Gy+7otn5Rbh1xfCWymCbCp7d0QC0c43yOXIQF+7pReYwr2IVWT707Uxvx7upIhnPro+lK
	 hg+B906nzeT9uLrpM2E6bbOxTIKRaU4vafcdfEXsvv6zBn/+rpbe0HheWbxiO6akTiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	arc=none smtp.remote-ip=95.215.58.237
Received: from out-237.mta1.migadu.com (out-237.mta1.migadu.com [95.215.58.237])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DFEA606A68E
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DFEA606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Vgt+s9YySMKTMhH9BlC1XRqznAY3yT2TN/7AxucTXxE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798720916; v=1; x=1799325716;
 b=s2WD7q3wSb674a2/BZB7GAi5SE4M6XnyvrfLcpJnvyi2GMbpw7+nwFh/0QkJnq3clgGA2MC9
 53elfx0Cr1d6qu+hoCkIzSVU03QkbpiUARH6iQXQEEgX0UJ1RKSbnV3o28k1mowKZNIwU6PpKiN
 P6oFqzq6UZJzyp/bnu6OW3xI=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8a2613e8fbb03caf;
	Thu, 31 Dec 2026 12:41:56 +0000
X-Mizu-Trace-ID: 8a2613e8fbb03caf
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=utf-8
Message-Id: <DNYXCLFVFOVK.2KFC5WYTV6FPS@alps1.migadu.com>
References: <sashiko-outbox-293918@kernel.org>
In-Reply-To: <sashiko-outbox-293918@kernel.org>
Subject: Re: [PATCH v2 3/4] spmi: Add a GPIO bus controller
Cc: <linux-arm-msm@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <robh@kernel.org>, <conor+dt@kernel.org>, "Stephen Boyd"
 <sboyd@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "David Collins"
 <david.collins@oss.qualcomm.com>, <linux-kernel@vger.kernel.org>,
 <trijalsaha2012@gmail.com>
To: <sashiko-reviews@lists.linux.dev>
From: "Luka Gejak" <luka.gejak@linux.dev>
Date: Thu, 31 Dec 2026 12:41:56 +0000

On 12/31/2026 01:21 PM, sashiko-bot@kernel.org wrote:
> Does spmi_gpio_bus_park() release SDATA too early?

Google's SPMI driver [1] also releases SDATA just before pulling SCLK
low. I couldn't verify whether the specification requires SDATA to
remain driven low through the falling edge, so I'd prefer to leave
that as is unless there is a reason to change it.

[ ... ]

> Is the 16-bit address byte order reversed here for extended long commands=
?

I think the address order is correct. Google's driver sends the upper
byte first for both reads and writes. For example, the S5910 driver [2]
reads register 0x020e to check the low power mode. Swapping the bytes
would give 0x0e02, outside the range the driver allows.

[1] https://android.googlesource.com/kernel/google-modules/soc/gs/+/refs/ta=
gs/android-16.0.0_r0.3/drivers/spmi/spmi_bit_bang.c
[2] https://android.googlesource.com/kernel/google-modules/soc/gs/+/refs/ta=
gs/android-16.0.0_r0.3/drivers/misc/s5910/s5910.c

Best regards,
Luka Gejak
