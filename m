Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825986;
	b=PWLl5WXA41TaBqsqKalw9KV0CXzm6avVeYGdB02hgbThJ5fLtBZTwX8Yjv1o9wZmqms6
	 BLwvzqctFFLUtYNH5DRt0bmYfXMRWtcSi5fpUx2/r7xlLBO1JHMnEwyDwawDqOTF67CXO
	 HaOQVj8XQpEXe8610YitRaw7T56nXhVrvUj4wUweQ3grt6MKr3Ux2trmwL/ig8pbEXp/5
	 FnX/QtjaUsiKsDE1PCitR7YFGTmhw9/i2Vh+vcwUvLKXKvOx39f5EDPwJwJyBRHAML2DR
	 Mbp2YnHussfSCkyCZurohII1RPEtYJPP56p94iOiVqyUP//Xotdg+x2SWDkD22W02Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rGvQdOOIzhybA+y5B4Q5/bvPPojV8Mfnrh/Y40E16/c=;
	b=2i7JDHDi0vyd8l3AfT1+9YKE9WW95ITGb1cz8QmpOI9PJcDiK8ATz5h/r0URcsNDt/yQ
	 gETQcWFOrWV8yuY4kXbUmTxDhwfOWhjLywTHqJFg64Wtcu6cP2+F7fXAL0bZtIgssusFX
	 KvLdtghOsv6rjkhkoAML2OvlhaXHooNthr1cfWdaI9jB854UJbEHjQXD9FgNPBjRu9beg
	 MxBu2CjpnXB/lzLGIHqHXxPi1qFHSqVsX5go9AYiilNBxdLo4X8Bmq+4km2aW8UPvtE8V
	 FM33XaYr2C9cTnk9cF0OMpHvxHB3Adtt0PV+Blx7kewXyIiN54XEinKnRpZDWsDAjpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TJgtO/Dj";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9535A606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9535A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJgtO/Dj
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4b467581b98so5821015e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796825985; x=1797430785; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rGvQdOOIzhybA+y5B4Q5/bvPPojV8Mfnrh/Y40E16/c=;
        b=TJgtO/DjNAdU42LSXBX+Q6HMefU6S3lMyHKpAT+6+5bFEV/gtAkQkTk1OeFV5SO7Td
         DkbNxJfZQNWwgFjqNHdprlj76oLIEQKUpIy6fmyk5IdzmsrTIU1YNqwWlYtc2TXymP0L
         AkMLX7qiAIXmtWQBqyH10uPObI0E1HW2mzP8u0EkE7sApx/DebPn2cimPSCTP3CxKJKw
         rUogUDlnN3GLX+6MF4TMwfnZ2VZLRg8YloxOgdr68bowB4kQRwyL/TsHZzk2SqFQ2TIK
         kuOKMcYmiEO8KMjEdOAn0vG2xu1RQNMUgmS7VRFt5QFlMkn2ydlFH2Sp6KhGTuyLhmOU
         7q2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825985; x=1797430785;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rGvQdOOIzhybA+y5B4Q5/bvPPojV8Mfnrh/Y40E16/c=;
        b=SbfWbJBy+Q945rVfZKFoTpVuv1+bSXmYI/1bRYaO5WNJ7nhSP9rIqnrSaZu3qeoiwF
         J3HSlyWUDNsqfHzArEEALA+TqCPmaDBZf1Kfgi8V+l35L9bpp8pREr4kJdVCF+yi+2Bc
         kNaOWKl7ye30pg0AjQO2nE2g4Oqwnh2pDPXe26blLYACDQeIaDoiYw2HfFmqXbWFMuLd
         eTmctapLaer5OEKu15Gd5QBx4tcJ45Fd9Q2+R26cDxrbv8G72n78tMRZdk5BvWnAicG5
         fp25k6dDp7jYPxr2tvrZBovVInYfYCF5SKNrUtMbmP/78dEHuBCeE0aEpwiC4G+A04BI
         Yfng==
X-Forwarded-Encrypted: i=1; AL+hErF8H3GQwPw59WBV1mLBTbGtOAtnKoD+wC+wnImqN9iCyDO3qJGmV+treTqWroWRbGjnOFABHVvxQJS2PDc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wAJ1yvO5KC+nSCfYn3tjYyFf7EVWpIUszWz6TjXVkfGfbYpLY
	vUmrci2FKWYQLY6Rho2Q83DPzgZVOpyDDnVtos6AKe5rGxcTDlaj93TrbIgAHzVSbcvleQ==
X-Gm-Gg: AZFdTZdehmfiBsJ0uEI0D2gent3j040E/zCYZ2eVXdjETqdRErEbCQZB+odLB2DJoUz
	bq4eOpMBpl1jhbSBgF/xAb2Rj79Qd2Wincsh1z0vqaFfixbvKMJQewZAQ7BIiQZNmzZubsMhi/I
	i6Conxr/rHZ17WF2JPe9xloB+KVnpIr6gokXarWohxUkG2xG+S2ES7zjkO6lqFnGPFpNUbEwj9h
	dkpGdDGPrdlfoBlhu7mk1kLQhrbG95+aofxkPL/y2lui/eoogQHrp9PfoVTXkVY5qbBQenSyQFX
	BKd36jlD7gcxro53ph6VEs4wjFAzxl+vQtqqjzIDhc30eBUaiyWOX4fhBym1kkGPf4E2tUChNXa
	Z1gTraVvcDWjBMtcf+BB4xfwDlMmbTbEFYrHNDo6NkqCachuQ1c0yBvoSeqMBeqnP0i1UaKv5Dr
	sfAproL1WDsfrssU+ElwJTlDLjxTrrTN0HmGOpPzQIQoavZFWHRNnDQ7uYbRPGAOT9/taQpuVvW
	ovJ05unx5mvmJBZYb3O7pdDUKrVLa+kUdSn4f0Nv7JO4gfLYJy8SPL+FA8oPWMfVS5zq7dUXD/p
	uKf3mpLFwCtDHRsnTlXAmJjqVM6hGASF3hHj
X-Received: by 2002:a05:600c:4747:b0:4bb:6d61:af7c with SMTP id 5b1f17b1804b1-4bc0ed3e106mr63890095e9.35.1796825984751;
        Wed, 09 Dec 2026 06:19:44 -0800 (PST)
Received: from [10.185.59.198] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d10704sm37833945e9.15.2026.12.09.06.19.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:19:44 -0800 (PST)
Message-ID: <a79a3c54-8a35-422e-82f2-38d41267927e@gmail.com>
Date: Wed, 9 Dec 2026 15:19:36 +0100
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
Subject: Re: [PATCH v2] drm/vkms: widen the packed pixel offset to size_t
To: Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, =?UTF-8?Q?Ma=C3=ADra_Canal?=
 <mairacanal@riseup.net>, =?UTF-8?B?Sm9zw6kgRXhww7NzaXRv?=
 <jose.exposito89@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261207084914.8120-1-oaroraetimis@gmail.com>
 <20261207090522.12675-1-oaroraetimis@gmail.com>
 <bbb4ca0b-76a0-4cd4-b154-816699ea4738@bootlin.com>
Content-Language: en-US
From: Oarora Etimis <oaroraetimis@gmail.com>
In-Reply-To: <bbb4ca0b-76a0-4cd4-b154-816699ea4738@bootlin.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Louis,

> What kind of screen are you trying to emulate? That is a 32k*16k buffer
> using argb8888 :)
> 
Hehe, nothing that big 🙂 32kx16k is exactly where int runs out (one
more row and it goes negative), and vkms stops at 8192x8192 anyway.

It's just type alignment: drm-core keeps pitch and offset as unsigned
int byte counts, and int is narrower than that -- so size_t.

No giant screen, promise :)
May
