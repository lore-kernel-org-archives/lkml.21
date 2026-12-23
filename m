Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021841;
	b=0jlIp3AtguCUqb+QZw61OMyPSB8aEHd+uUrE2RBMk+1DPcartC7hVNkT11Do8wInSN/K
	 Ye+qkjrh+Di1bhyMLK/T/BfWKd24FVrOgWjWfRWBQh6G2en0coxI88WMKo9pgYuWG7yyB
	 Z+CME+2F6p0edrdZW5Yj17xbrs5GRmHufg8ZOy2QwmS/ug6Kun8pmgUE+Xa/e8pbY3A4B
	 HUU25T7k3cmAnEMZtyk0fL5FrucolspaJFvh+ogl2hUzY8OWTiUDMU/Sso/sWStVdsaaU
	 Ibx1fVZ/uwY/Z+OT6a3DLKd0VuR4mfZnKbuUkRLXwp9dApdubEC8pzgrpv3MG7MesAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=HBgf+e3jsjcGcYDOAAWfw9kYNZosopc2ClVMbGNxe2Y=;
	b=Ot7dVnaFTyHLS7/6Eyar88Lu4/iqWkJMp9lFaYolWsi9poOCz9X2wfUzbxFBgQyNiQYu
	 kJ3aoS+wODqWNmnlvbbgUs+SsWSgvRU9tu2mWp/pNM1p+etUOuJFqvlfecsCoXhyJM3BE
	 s7Io9n4hd+sYf9+PDSqpmik3whaycvq6dCTkw3vKb8ZNNZh6HvVavjnuP8NjLGJV/mjjK
	 gBrKcrVbWdeX3jafsR+Jke5JSIi1a8/9mKoP5oESd4L0vkLS9QdbtSmqAeTzhvhLjTFm3
	 xkVtaAETitjLkq+7hv0EXQNkBnV8dOWPtqNBgKguznWq9/lDieXvBNs30AAYh+pkDTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HXRp9q30;
	arc=none smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E91606A687
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37E91606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HXRp9q30
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-9a36a4e133eso725686241.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:30:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798021840; x=1798626640; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HBgf+e3jsjcGcYDOAAWfw9kYNZosopc2ClVMbGNxe2Y=;
        b=HXRp9q30VlILLaroibcNBMbvkLz5H8cDwhVN9wET4ZWGKojRegNdHQXbyahK9zl1dL
         RcecxFpVbwM2zAS7uUnyACliLkVPXCqRZA0mW+Jx/BMxwP+II5lmOTD6M7aWuFiSx++r
         CPYooLrUMadMKC2rNY/OGy0kmfeW+D++2/OIOv8JACp8P8VDM55tSoL27YKRhPZNKONs
         VfrLWA4kJy69xNtLQqaOibdoMoswaZasP5oQyaPWMNClzdVLGq00Z2QDxEJvkbS4UCPn
         wVj+ZvVjWO1oLtxHJeF80MgVLkFoVgT9qUgECSyn2kNC9V8BjwSnq40vPGMW519M14w8
         8oJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021840; x=1798626640;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HBgf+e3jsjcGcYDOAAWfw9kYNZosopc2ClVMbGNxe2Y=;
        b=lsBYhGzk9huaGSOgUWnOYC7mHAVSa301noqB7ATGCFXq3Y75IeEDgXwBOPoE64cEFj
         RFNX03xrI7kIYtIPqWdFT4RiNAykQoxCBOBffyNvb8hs3jYvtUS4pjxHnKr0bY+oNjP7
         7hCtqS6nZGj9ISZ60qNtMraMiOCx7OtIy0cMNAlJFBRK61EEVDTixZvVmUrC65g4cmdm
         NNzRn/UkROQ7+vGlRdcaPHF/+NpfTIXzihc9PUYh5nSB34IOAFoPLro6OT3Nvc7O57bO
         CyR+XKsypXCWasePlHO28fyXFgObXeu9OpRQzvWZss+Eg7A1Wow44uGDveHhx0LhtHa6
         8x0A==
X-Forwarded-Encrypted: i=1; AL+hErG9gi9IRza72owmjRnsPYHS0FrWP0YNH6q56ABHwK+ERtDbHmt+5qHUmSbjkCkQDA7bYbAFd79kDKdSD+Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYWUvo/G/KnCbZeNTi4TxZgq26ABLc1BJx8vWJrENvDsOczHZX
	HrqjQlRrmEs7oW0E8qELAXWcE/7AiG0DoLiaq8IvWRh+jCjro/yTRdP/
X-Gm-Gg: AZFdTZfTB9fiRBrZ1y2O8Be4TN0wXZkqGcqlndEp9LgKlrpiTdjZ1Xu02Pp4+jmE7nE
	iegJHwmJAGSOBLi2gGghdxRKolDAkVb0/gj0lssLaJJaysXg58PKcRpQ9JuQzu5USFHtX+LyVgj
	TflAGtWvPR1lWx+UhQi0klzBMBNbTOQpgcuaTKkKZyTcuhAQ6i83630TcEPNat3Cw/+lil5iqhZ
	Imq1EnN1JLOx09I9HYm4ONpmta3dbRUoSDdhkNx4Z0Sh+cJ/1pv9tooC7poE+Op5Wz7/OQLx0Tz
	Gugrl3cO6ZKsj15k/Fo9RS9wc/XvJwNU+fPmRJ/buiTaZ6MpV1CHU0s1bJ/Gu9AzwyYcdP5hiE3
	c+r6a+tiTMJAVTXuMpSCgfvlV/U7A6/ws2ZNIsSpdocCbbXDd+1e0jqRl21NFZEdmAITXyXzr0b
	X9lkFHiMES+N8E50oB8OGcq1eO0hqxrScfeK+WeXTnCoFR3bdz5AygcJ9FPZtUmfz9u+hKxvVPC
	16KblZQ92Oe1MhXYvj6EGAcVRtdjYWRxLOMjOgf+ipICodwU7JorIzHqTlLxaaPgVHmbNWDIEB7
	7sMqfsRmFJqq41NPxVjq4ffbHpPeNGNjP2DPjhgwOA9xGaJ5CXBIwhHaFyAtOkohsIHW78+T0TG
	WdZ+qw9gI6Rjm64mDF6mkhjmKQlTiqwZm3IGe9qBefMaWj4D0KfDakFVpWGZs9lUdw5kVbGZZxh
	SIpd6fNdW/iFWt4IMT0Eqn
X-Received: by 2002:a05:6102:1614:b0:7db:341e:8da0 with SMTP id ada2fe7eead31-7ddc0039ee5mr1944866137.22.1798021840152;
        Wed, 23 Dec 2026 02:30:40 -0800 (PST)
Received: from localhost (2a01cb20411d710084ab391666d2f693.ipv6.abo.wanadoo.fr. [2a01:cb20:411d:7100:84ab:3916:66d2:f693])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908c9b56sm4089143137.8.2026.12.23.02.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:30:39 -0800 (PST)
From: Jerome Tollet <jerome.tollet@gmail.com>
To: Vegard Hagen <veghag@gmail.com>
Cc: linux@roeck-us.net, jdelvare@suse.com, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org, yahoo@perenite.com, Brian Mak <brian@bmak.me>,
 vegard@stonegarden.dev, stable@vger.kernel.org
Subject: Re: [PATCH] hwmon: (it87) Select register bank 0 on IT8613E
Date: Wed, 23 Dec 2026 06:30:18 -0400
Message-ID: <179802181896.70096.2257902671314865134.it87@gmail.com>
In-Reply-To: <20261222190603.2223-1-veghag@gmail.com>
References: <20261222190603.2223-1-veghag@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 22, 2026, Vegard Hagen wrote:
> The driver only uses registers in bank 0, but never selects it.

For comparison, I checked an IT8613E on an Intel N100 system running
Linux 7.4 with the in-tree `it87` driver. The chip probes successfully.
Repeated concurrent reads of `fan2_input` and all three `temp*_type`
attributes succeeded, and the reported sensor types stayed consistent.
I can repeat the same check with v2 once it's posted.

Thanks,
Jerome
