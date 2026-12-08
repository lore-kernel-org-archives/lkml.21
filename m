Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796746191;
	b=v/N9cMp/VdYuT42SZ40yeoebBcYgBrOQe00wlph3CbT5v5MW9ILGqjX58rFq5Sdssmro
	 vvHUHlHsZDw0ljiH9O28al/UJVB/xNMv2YCgdYb/9bReITu2u4v9fFnaTbKFlluOozbI/
	 gPkHyNRwqhS8H7CX056meHzZhFaYKJAeV4lhJMf8D0H4SAp6tqbW/wZ2oXjI0M4PTN6hg
	 9L62RQ5xtbjH+NwuY3tDi0UIk6/5PrCtn+rv8ZVmln9E8TQAeP5ywtTsVSmbZx7XjgfIO
	 rGNFTHgB0p34C81mCHEYI6qVO+SAYubCcEvKq28y4SqTy/GwjjsNfMJ826px30T7S+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Xj/Exhv6wktTIANjynKtcydx1yX4Z6YZAYIb+J0oYu8=;
	b=o4OCPxmr0rUF+woUsyvFQvdmxUX6VSbUso8kviAg4SerAf1yCAC7dESvIL7lfz+YREhc
	 9wKxApeTKBfDsXz6gp6Qyij2KzIwYD/CodNP3H1YP8B92sVUjYNn6r6f0rpED2bIxTU3w
	 FwJm3gJkv03Sqdvtczt/+nc/m/FUYjAbmSB2GqyZ8cPfZt66bmt3JEYirIvD5WpsDy1j7
	 nD4T9pXA2LYxTzui+shfUq8YEVFg0wExnwP5iOM9ESNCXePqF2Nvhzc1yldJpzHpV48V9
	 G9t4X4qKdX4NT9nBx3JBS6Rdx3qf7PoVcFq7DXeC/kLI2XWSzcO3G2qnTFFcJvKEXDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XEy5LpbP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A14B606A338
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A14B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XEy5LpbP
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-9495c633eb5so1120685a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:09:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796746190; cv=none;
        d=google.com; s=arc-20260327;
        b=EN7qWwtK3qBYCcZS6Tr7VcIyVIlN2sK3Xtk6SsNle8IDNaP06OOsD07tMrJ7fZLoqX
         NPZuysVEpzT8eiFxlgs6TBTWZoKo0IKKo4oj94rKTwm5i+9h26cx/aGtx0hVqXCfukBG
         vAxsAEoNzExKEwNyjZm7ea595w1PERra19eB6TqGmjirBvuet/vAcRcAYV44sn8HXDNd
         xZGhMpeyGX2x5vHe9x4jgLHa6RPEiHXSlFys6qbkC+kDFZWwv87KOc+s1yBLSTxB02Mh
         kMACALbI+hbSpCFzlJAQW0+Vbfkh18Wq9//Jf+Wh3H6oyfuUHYGnm+sJlOFmXfowfSe/
         LM0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Xj/Exhv6wktTIANjynKtcydx1yX4Z6YZAYIb+J0oYu8=;
        fh=nCJe2twviUabLjiR3qqJ/ol25HiLid+UFJCwFRlkxIw=;
        b=WzcodMD++L7FK1MFPjo5Yl7q/qW0PUydchOI3MJTilv8WX3Tgc4Kn0vt2dOZnVF+rD
         JA8ROCRPKD0/el6eVHw0Svo9KUORx+ZJynERKVGMaxsqjA+UXFahgw3r2ar4cz4aeJoK
         0+hujed8XewkbdIb5ujW9LOg1/0gb8UO3PZxp9pm+m+RvbCcla2rmNv15V5yeM+iZcKS
         OSPQ2KxAr8dFYfWf8y7dJE2FfKcjZKfeWINe7+JupVtWY46iY+RsFgEpaS0lW2kMhQge
         zgWTrNyjXU47FetbIYVSXCQREEoDKDJ9H87O5o4YqAZSe113Ztgq4nkzKH4Ua4tTAmYz
         Xf9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746190; x=1797350990; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xj/Exhv6wktTIANjynKtcydx1yX4Z6YZAYIb+J0oYu8=;
        b=XEy5LpbPRJ1vPWL/iw/N4UQZwL+e4X2fn1DtWsJWhEcpCaWw2oVCf93RowwlYmEjpT
         8q+BaPCn44Pg1L/mrNXugbNEhSLLBZdA8H2l6BCtbFsswsjSndCh8XmwVrmDmwfAy2Tv
         IABCJUy0ceEltNs0+nVHmlLoUYq7uHDTWHTNx/Xa2ZlBSBzh2SYKoklzuGWBwhPYqZax
         RIlVo+zNvwyiGaiAqluMO/wH/VimI7Odi+/g8vwsdJm4QmpEdHnSG/vY9xhDkGkfk5k4
         akqs7kTkxqe2DxcvDvNhNrmvISa45H6UWQLSbma6kwCFcTgrzBOmOVogcu2eTmg3kMUA
         FgsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746190; x=1797350990;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Xj/Exhv6wktTIANjynKtcydx1yX4Z6YZAYIb+J0oYu8=;
        b=MpfrulHYG8WaBjfUWEgdc4SxRPOJ9uRHmV/9QqzBiciFI9xigyPpLdtGI+EUhGPtbz
         EeS2o6rpkQhOM/3XS69ewTI9NolwK6wyBj6llk993TeHXfGdmu3FyaZB5/H0K9CDa+5k
         QLBa9r2pNzU04mHvorpzl1fUkTffTFpc2MWObcKZiEcxHhtfdiQYcSj5jhXxKtA9q3OO
         dqsdgwVlgYwIEDo3BejzHl/hHp8C1fGKqYVFlewhCMTfIzy9djN2tEsN979hDtGRg2t6
         OBcXXel0QtLJh3hRNCeLRumU8InpsPWCXY2P2TPTyGNPLebXq93R4+imtK6SshWB8btN
         d/uA==
X-Forwarded-Encrypted: i=1; AL+hErHDcl5YfKH4192JncNI1b//HlTEp8fP3RGo/u1P60TvfwwLdx9cgrFph7hcJ1EMHPnNXsiWuV+oT2LycDQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Gsy6okUw34zfrwe6tJ+rowdXjmC6Irx9cNKaWQx1n4T4D+0zy
	rY8R1cREK1XKtpaSt5TMITzE6cu9ItFOuvpdGr3Zny3I2UQrHocYwWWaDecZLbl18dB5Qlw3zy7
	JqOQDM2rsRn+HayFcOhKYA06Fj5VNc3R4a4jiI2cuRQ==
X-Gm-Gg: AZFdTZcrE2kRaT0OEKslGhlU3qMw/XJUF95wLKNIIi4oBI31NA/AMs0cRbjjn308qpp
	AixGa+JfBc9ucdXUUo+jqqeH2rBq44X/6g5NQonv7tl1fT95RdJZKcAgbfMVrYLoI5KIIG9BZRl
	m91QJfpl8T0jTgu5BFqlPSXcQpqsL+vf6oAAtRFqUPhCAJ0m5T/3nilajhxkCqhMZj0EUP8/snu
	OcMp0JkLdTwtJuYa6W0itXYNAmnKDjdrEz3TlaXP/BXkG5W0F74QsZlR2KqEmyYHGPy7HIvO98U
	qxzYexXEMi3OO9jhn4JK3Li9j9g/+swsgRa28dGn0wr6Y9x0wDxV/pC1SMuSqdkEtMpPcH1IPQR
	qobbLoN9oio0Q7D3VzCHCF7IUTYMTUTM2aFBdWLOWwG3KGIX1asBA6+Oj3ytDWh97APM5AV2g6Z
	Y+RoqwCL7vTue2fChr37fA2dUIPEIaFFx6zrbfExSG4HGiSZwmXgp/B5VQ089Z0g990DC/kq3YQ
	jpJYw+5Ajj2F3iVFvpsqPrimSEEjlTD494UJw==
X-Received: by 2002:a05:620a:2952:b0:93f:102:566 with SMTP id
 af79cd13be357-94a82df4176mr2169048885a.67.1796746190468; Tue, 08 Dec 2026
 08:09:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206001844.14858-1-ms1qaz@gmail.com> <20261206001844.14858-3-ms1qaz@gmail.com>
 <sashiko-outbox-252017@kernel.org> <CAJVRaEWCRE61RkOX+7=7xh4mycf3Ai+g07LBeLHCuvqUMyvyow@mail.gmail.com>
 <e6c831b7-f297-4548-bdec-8771a97d173f@suse.com> <CAJVRaEXnCNJB5ngR-bPP1bSAOHWKQ=ca-waCTWjU0c46EUjyzg@mail.gmail.com>
 <b732ea2b-bcb8-4c69-b325-1474a1cc745a@suse.com>
In-Reply-To: <b732ea2b-bcb8-4c69-b325-1474a1cc745a@suse.com>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Tue, 8 Dec 2026 17:09:39 +0100
X-Gm-Features: Aa3M54rYhWYrsUKpVY6zi-BkOt9a0aeUz4kitySF99Wwm27V7r5FnaAC6foLB9k
Message-ID: <CAJVRaEW_JUwc3zWtLVaQURfkeagy0h3J0+0byUuGR21QrFaLvQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] USB: serial: ch341: use more read urbs
To: Oliver Neukum <oneukum@suse.com>
Cc: sashiko-reviews@lists.linux.dev, linux-usb@vger.kernel.org, 
	Johan Hovold <johan@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 08.12.26 12:08, Oliver Neukum wrote:
> please do the full conversion of both drivers at once. It will show the benefit
> of centralization in the logs.

Done in v3. Patch 2 converts cdc-acm, which spends 2.0 ms instead of
17.0 ms stopping its urbs when an ESP32-C3's port is closed on OHCI:
https://lore.kernel.org/all/20261208160626.17200-1-ms1qaz@gmail.com/

Mateusz
