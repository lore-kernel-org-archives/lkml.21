Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796503929;
	b=vuX3yjyTqMQ+TCjzzhPguoszvDNhTxKpmUrvJW4F/YlXgDR94dtOXXU+1pp02HIR2EMr
	 eSXSxNighN7nimiyqoOQfiSCb7R5t1lTG2Zk750qFbbOCa/JOPXP7sP8P9GCA+8mUT86R
	 EMbbWjQQ+hVuUC4wcnsFOVcycJzPQ0q3KxWmG4Uddd9WJRH16X/aX70dKICkiz5+C+Pey
	 t0XCcLWIS24qSYbKfCLhQgjklwYHgHmgnEsJlZp1HHO5LTV+zEdLpbE8Uwq/ggIOq/0/k
	 6W0fC+Ye4H2MoFZI8GNQzotEYVi0Xz87QsZdY0smC0m+5JD9B2hrL07JxpHkBCzI0IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796503929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Qwlj3F5l1tBwTGBMygOZj2pCMGxPt2FD9/SUlv2PUHw=;
	b=Em8XyLhRNk+cghupbk6jdUXikAaVhkK32BzTmDldfbeZHOjIpIW33R/VceDAE7bOFxpp
	 p4JeSeLRq7tHhdJBvW08oB5JZdHohwIHfSejRCwBeSsK1Nzm7jwOq+eRBPAeRI+HzWZj5
	 2HSbSusZPFko4zQql7b9RKAjWwqB9sQ2nGkgGXXrhEqfPhU60ugWIhQNbApKmh3uUgqqF
	 p+g9Mn2uN8XllYJRA0a9Px7+mCmOHyZeL7JZQ7CNWKWxDI7V09FtMvu+aWILfTbUvQp4U
	 AiTblaBjGB9amDiIZh7Sg2WTo9jydSrI6CaGa87OGei4ViQ/leP+7AGVOafLGJIaMMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCm0wz6d;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E04606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 20:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E04606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCm0wz6d
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38692f62b22so4330295eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 12:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796503928; x=1797108728; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qwlj3F5l1tBwTGBMygOZj2pCMGxPt2FD9/SUlv2PUHw=;
        b=uCm0wz6dbjuFP+FKA2ylfpslMu+VpFp5J3/Oux2G0jwtoBlcEhYc//DqDj59Gx6qMg
         NJtlT1LejjcV/OZhV8Avn6VL0oXdyil7H8U9pij0NXhk4dmKALzj2i/TxqLoFLuM4eMs
         h6bbLknCc7E1wcGoyWSOpe0xUIWtEmWkq6i6gLLbUsz3kiwN4hjayCEAFdkCX1kSdHQy
         VhN63NC+cN9g5gVklXYHIBj7M5xYUoZjqVNo8LbmXX2g5sPpe84Lp+9Fnz/wBgjkWDYG
         M8JXiLpD9FOIy2qJ8+FMjIO8xj4wzsnBgBBeoblj0gwUtaVd4oD6/Q1HUuQ7SJRp/t8b
         Lqgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796503928; x=1797108728;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Qwlj3F5l1tBwTGBMygOZj2pCMGxPt2FD9/SUlv2PUHw=;
        b=ahe1MpoMtmVzQ30pL6wVuYRXg/97StFbQCAVq6bLOLp/SQhXImNtzU8UTbArInSl9o
         SWX0T/mlThww5MSRFdkT7xV6vgpqm0+5lGmm1MqliWJsmfDsQCcVZIPNXJ3UKObot7lf
         F5o9NNutUXgYmoa8Resv8q1g4dVQFG2GY8Zq6gdB4hGEmfDuf3wLp7737R/r8DFcWmcI
         4LQvMnY8/z8BF3TDqEqGszzBG354gzPRjBVm0DZoe/tqHpUhienMLJy9cGx6Ojlle52A
         nHWy9c5b2tSsvAJxf13Sf5WYc+Ca1XE/LusUZBJ+U4JTqmaCGWW+i8YUu4zrHkrgdCoc
         FZAQ==
X-Forwarded-Encrypted: i=1; AL+hErEje+gP+3SiRAANOhKCPQWpYNHB6kRWmCMLoxEoJ2dmXE9oOf4i2ziKa5VxVBV/CaUtiElvW1+HpppAVHY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUHXCfDhW/zvGtFr3AMUCZWDamM6s64cP6QyTlLqYLpkkNKxV6
	jcIlJwfse1zCJ4thwkpJsZChdkCaP4lKTWlGyUdaJQC8vleL5Z5Yr/G7
X-Gm-Gg: AZFdTZdJ4HHj/P1Fe57KqmB8LUhzfTI785UryQgkwPmqtfj9UaqN3nNqLPuEXtfAUmf
	15Qq4dvqgCR6BisponncAn9iiKKVI3d6oAysdZrr6PvGIzfW6FCCEyENAgeeo7fRF8jSovYjF48
	9x9JS80p2/mGVlqN91yjUuZvd0pypw3JhOJWP4RbFOXb6Ogru1WFmth+4bmA2sFjr20E4g4jHbS
	P+57MfoioY7NDJ6fmIiOi0HvLh+ozeaG4Zqrz1YBknrer8oTafAad6vkE45Pqf1P7zC17RqBhG/
	Cf6qF+i5uiLzGp6420NM6pYyKkKaWAy1mY1FglzGqS1UoU8MZ/tlTQ5BFC3fcoQxollsr/kC/HC
	BVN4O8FZEs9zazFXYEfnkfWH0cCsS/dWjUGn5fDa8rN55tNlxLQ/zwr0ekc/6tPqW0eGG+5+WzG
	x82XLz+v+8oqp1U0i3bFA1q/zpFhD3xeF1ecRNVWOxVB+HAXG028e3IW7llBnOYTVDhiYe8zJ87
	kAZYCxUOiYMbu35lPb8NwKiYBn3tYSKz3p1plkDzvPItK5h+C0Uvm3uaEQPbutg6jau77SG8RIx
	ulClmMSwbcSnebsRqd7IIpaKwI3AJ6zV7HBQNvums9UYEc9OUmojAR8XiHCdIQ7Qw/ItRYudocJ
	8ep9Sccjz0nUEuXYKgRCqjljBJWdRDPM7BbuPzkimv0gDX08=
X-Received: by 2002:a05:7301:9e48:b0:386:98bf:c6c1 with SMTP id 5a478bee46e88-387521d242dmr8955974eec.26.1796503927690;
        Sat, 05 Dec 2026 12:52:07 -0800 (PST)
Received: from carmenere ([2804:1b3:a941:fda6:4666:a58c:a46d:64ab])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm21562880eec.6.2026.12.05.12.52.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 12:52:07 -0800 (PST)
Date: Sat, 5 Dec 2026 17:52:04 -0300
From: Ellian Costa <elliancarlos@gmail.com>
To: =?utf-8?Q?Rare=C8=99-Mihai?= Vladu <vladurares@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] staging: octeon: replace printk_ratelimited() with
 net_ratelimit() helpers
Message-ID: <axR5FWdwwFdFggmi@carmenere>
References: <20261204160722.3749740-1-vladurares@gmail.com>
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
In-Reply-To: <20261204160722.3749740-1-vladurares@gmail.com>

On Fri, Dec 04, 2026 at 04:07:22PM +0000, Rareș-Mihai Vladu wrote:
> Note that net_ratelimit() uses one shared ratelimit state for
> networking, instead of a separate state for each call site.

This means RX messages could use up the limit and hide a TX error
(and vice versa). Is that intended?
