Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096737;
	b=zeDvGwHtZm02/RYhjMj5x4w9fIskEQymXsJzvtWJ2yajCwyhIBwJMIqPMgWbVtKsB9Xy
	 TuANZwoWUjBeK6CUofX+tfbOhwhD6HvXA5HTLqeus88UeYop8W8fe49d45Wd2ThfKJmDL
	 tQyXfDnOMfBKJtUC/3M/JOTqYMdwARnEdh9CK07cAPi93sGXZcOrYrjsThgORk3o3ILJA
	 TWIIenAn0g3e+HjoZILOY/9UR/avtbOnFyENR+4ZhZ4K7OtB8RqPv9facvFydSAMOIqog
	 kxXqwLsk5I5ivF6/7bJJVESyVe/4eFVFSCmUlXLFJwy8xy/7lqXPyrIhyNawFe8OIiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=izUVxKBufqZMdtNg6XMleDzFBiK8k5T2suwhAy8x3AM=;
	b=OpccAOm5NeFUHWDxxewQeBeq/VfnjBjNeJzRKs6FahIUiFO/G9OeSRr66Risxd14R0mY
	 SjDH975UowriWImuUtfi5/+GnY2B4wwOY+/ha4NAKUAvqjfDWrGN6360zMWtgG6Nqn85Q
	 lNiXj2roFpr6HpBzjVV3zZ98/ukiLlKz3/lFCgrUNs/TvIIsdBAR5RDs4q0ttu2LSbTRw
	 oCMgO0RbKEriYsnWpr2d5DWyBrnnq6uDcq0J/lAsCgg36050uT/+h+QItZ0n0L3SNanPL
	 bP7IXIobNl4XkxGxjTZeC+qv8LW/TOq4rvdbBLd+X0Fflf/BYBpA3bT7H2iGTiH+1JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CFNOaoll;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E60B606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E60B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CFNOaoll
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1256272f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797096736; x=1797701536; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=izUVxKBufqZMdtNg6XMleDzFBiK8k5T2suwhAy8x3AM=;
        b=CFNOaoll9krdfiQTHxGHl7+S/OFzRn64vLBeSYXLZjsZTrf4t0BvEwMxzTf1X48IeI
         WkISioMp/Lks0lF3TaruZmCC7oIYTZ2JFJ3VsZIMh4tpp3EVLVv8z1NhL6YR26vJjgpA
         YHv5+zoJWXS3Xnp+2rYYehTpBpi0dl09BSyTrWlVwnPo4WkQocObtKcy5Z30C/4QwEWM
         lv4n+WSCv5z9jmI7W9VU/7uJR47+925B+j6jQV1s7ARyf1Dpynuqv7wmRMhvhvtfOisn
         HPeMJUswtrhIw2gD5xX5ZAsfXYbwCDhLGTFSWxOK+CB4RBjVVxxlt0OEwucp/0y+ajRe
         82Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797096736; x=1797701536;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=izUVxKBufqZMdtNg6XMleDzFBiK8k5T2suwhAy8x3AM=;
        b=XEXcsyptifrdjlOq1wKyzE/hF6P++LxLiWrp8RTj1sccqXrYQjmU8utjMiF4KLn6iD
         /1T1Hb70aalB73BeRE0SnPAcfoKoqNbq+qgDRu04uxifI4lRWySP/Z9wPzxWKscoZS66
         SEkbBvWhpt0Ys6z6GdMWE1Qu1O3b2F7iQxMD1umyvnoigM7LKNkm92g5CuOCAQJ+nSyw
         HAMCM+/A/UMMkw3BEVpBA61e3hS3KZr24zO0cOcz2/The/beiWR6FOEziFkIbYMyx5PT
         uwR6FjavCeSON9ZvEYNCFCj2LkvcJI1lzYp2A6+B2KpiqJCipdoJ91EzxazEQlJ+vBHY
         pKxw==
X-Forwarded-Encrypted: i=1; AL+hErFIcRG3W+gMm4kdRBQDMhslBeaFMgphEfOOmUue52zOVkvZJUP+ECeK1Fn/iNaiY3AMHH4KSYfbMylzQp8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6RY/sJv+bKUT6sMFnguH7GCGiRWrWUIn7/svO2r1N9u4O1i8k
	LDFLrmX/NhLDVNBoaUSuA678XuNAQH4Km1/4LBwHfTwaOfpt93KCsc+S
X-Gm-Gg: AZFdTZcQRnSLiD2mZ7Pqg8aaHGtMOa5ovWrz6uFudXDZ/uGruqUewz9G9DtG5tQMM1n
	d9D+9iF5SNQ4l98Ng312bdLbcw4Qc+Xan9fInFZeX+f86WyvS+pPQMkqpWKAXxog3qZ56LQdXfD
	JvkVYzCuhdUHknslaBF5humDb2FG3qYkgQW6f9Fhr2utNoPyEONUJ5EUO3UbRmDzuRrvYWW0j3J
	15TuGa2FfCxUK0161+rukam0V5Qnr8uwSEEJ/r0w89WbvtwvoE84K3T4aoyhPBch8hxGpLPXAYg
	+YazJqrqSLlpnSHfbFxA0U5lJT3OvvZHAIf9FHFwsAXVEZ4q2rYjrL+8rbF3u+diNmY//bDswlH
	MiSHB6I7dTHUP9dvFGHU2R3reVEgjGUkV9DMfrstAJjyiRvhDAcYrgUQwVojxIuF72JqKG4Yd0U
	fZU9ClJzJsrXgVijBns4lcgzs/tQRiG3RT/Inx1xJctN2tPudPJX4ISFwZ3HMnU8E5SxIEN/zh4
	ZfcYpqKquSccQe3og+CQhZgk+VMuWlMXwIycwJzSfkXgLxnfqrpOk/OAhkRmt/m/YvMgcOilwZy
	YECBY8MLw9g0xlaw8mwslTUydpNvUfnkzoA=
X-Received: by 2002:a05:6000:4b04:b0:4ab:97ca:c110 with SMTP id ffacd0b85a97d-4e4e5b4776amr3724796f8f.27.1797096735644;
        Sat, 12 Dec 2026 09:32:15 -0800 (PST)
Received: from [192.168.1.8] ([93.65.246.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f8b85sm13831219f8f.2.2026.12.12.09.32.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 09:32:15 -0800 (PST)
Message-ID: <0db9201f-7244-400d-b48c-47b7d4db6afb@gmail.com>
Date: Sat, 12 Dec 2026 18:32:11 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH v3] ACPI: power: Serialize power resource _ON and _OFF
 methods
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>,
 Ayush Singh <ayush@beagleboard.org>
Cc: Len Brown <lenb@kernel.org>, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261210-ssd-fix-v3-1-3cf8d2ec9ff8@beagleboard.org>
 <CAJZ5v0gTXqaXkeB45zsjVpsFobf5+ue9Lnp=5c=x-RP-MeGh+Q@mail.gmail.com>
Content-Language: en-US
From: Andrea Farrelli <farrelliandrea@gmail.com>
In-Reply-To: <CAJZ5v0gTXqaXkeB45zsjVpsFobf5+ue9Lnp=5c=x-RP-MeGh+Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/11/26 20:18, Rafael J. Wysocki (Intel) wrote:
> I guess we'll just need to do a quirk as you originally proposed because
> those serializing locks cannot be used in all cases.
> 
> I'll look for your original patch.

Hello Rafael and Ayush,

I am reproducing the same dual-M.2 s2idle resume failure on a Lenovo
Legion 5 15AGP11. If you return to a DMI quirk list, please consider
including this model as well.

System details:
   sys_vendor:      LENOVO
   product_name:    83Q6
   product_version: Legion 5 15AGP11
   board_name:      LNVNB161216
   bios_version:    T3CN41WW (10/20/2026; also reproduced on T3CN37WW)
   CPU:             AMD Ryzen AI 7 450
   Kernel:          Fedora 45 (7.3.8-300.fc45.x86_64)
   Root ports:      0000:00:02.1 (GPP3), 0000:00:02.2 (GPP4) [1022:1126]
   Slot 1 (bf:00.0): WD_BLACK SN770 1TB [15b7:5017], FW 731150WD (root)
   Slot 2 (c0:00.0): SKHynix_HFS512GEM4X182N [1c5c:1f69], FW 61000A31

With a single SSD installed, s2idle works reliably. With both drives
installed on the stock 7.3.8 kernel, resume fails on 0000:00:02.1 (link
retraining failure / NVMe reset failure -19), even after updating to
BIOS T3CN41WW and testing standard NVMe/PCIe power-management boot
parameters.

Decompiling the T3CN41WW ACPI tables confirms identical NotSerialized
PWEN methods in ssdt27.dsl (\_SB.PCI0.GPP3) and ssdt26.dsl
(\_SB.PCI0.GPP4), called from PONV._ON. Both perform an unlocked read-
modify-write on CLKR at 0xFED80E00 with Sleep (0x50) in between.

I tested a local patch functionally equivalent to v3 (wrapping the _ON
and _OFF acpi_evaluate_object() calls in drivers/acpi/power.c with a
dedicated mutex) on Fedora's 7.3.8 kernel, and it resolved the issue
completely (5/5 clean dual-SSD suspend/resume cycles so far).

Please let me know if you would like the ssdt26/ssdt27 disassembly or if
I can help test an updated quirk patch.

Best regards,
Andrea Farrelli
