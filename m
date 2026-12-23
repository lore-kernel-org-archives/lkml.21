Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985968;
	b=fbKhazKIp2R8LNKPRaV+s5dFt8G3e1/9rm3becHRxJt1bHm2ThKzW9XCG0cHxIy5dVmP
	 YyYXG4/gUoSmdVI9gKS2okuX/0R/V6JKnl+qbX8xOJTvIFAjuKLf76WfiCzk8EOXhzYHO
	 BmP8PATTRTaTajfyMhu4J4xIJSwR5u0NXiTSBs8YZR3uiISIhAuIZEr29lCapTjVS8UTq
	 b4pg52bDX2shd1QVH4zPwMb/jS7w0xHpYDDH7FUzAxlRSpyTaXvrS7hZC20kByiR7GrTF
	 eYYVPFNb+13rEDMu/kuhESkPUJVF3qciP7n6gIN04z3W6vjZblwVRlRIyT1b1UNBh7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NVzsKPgrYTpAyWPubqJhtJdqI5PrvZA/mUdkRofjXEI=;
	b=gAnpkJf0fTWE8Ik7S1PBGJQukTalFhOU8TAsqPWwrjb0FOk8/tfnuJ2ApmxUMtZ2izYx
	 ykSZEAY4UwRr5z6OV25LKz7IwEcLbcHq36CNG+tpyKMDtsL+IudSj5sSqqzxcUNDW6FtE
	 5Wl1A2OSBzW49C7P3O0bwpbmMgd03aSJQu6J9loIbAoEb/lShZc8Va5zxuSPvz/omhdcW
	 aSv91KAzg8G2/L++m7J9iAljStKazjfOZA//jemgc/lmbG4cleX8p+lmel6Dzau1Nj4zr
	 /dvId4L8YNO85M8IjPAcoRo3GYz1c3d3WLCZ5QPtvethcfNEYNJNQ794JL7Grz++SJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLmJQRyz;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CED606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0CED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLmJQRyz
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38af265f23cso2462610eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797985967; x=1798590767; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NVzsKPgrYTpAyWPubqJhtJdqI5PrvZA/mUdkRofjXEI=;
        b=xLmJQRyzQhmpml+xEdKHgK/vZQceXrNJcHpcePx3fUDJ2OHPE5otNlZCnbnNQZCYsx
         pUSAmrOynT2RGAYrdYwL0QkpnXMvH3G8X3tdeJ8zW+sGDD5QzVPNNt6rtN3Q2DpJCYWk
         kxQkU6ceWqIE9o9C59EIl8/ng69qWrdNs1wSfkFhEFCUdHHYb4pT8kYZ5IPRsM1nscK1
         S6MyU+KR3NaS3piB4DqU5mB/xHwu9dbXJWjEC3EuFYsZUb+RtmqkcuPyNbVcIA9x1oQm
         jWb80FiTKCZyhMXVPBNJ+Nwf+2yRZjdTDcDnzyn9diSoc9Y/k0Fi02+SQtQyJwi2aO2o
         AZog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985967; x=1798590767;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NVzsKPgrYTpAyWPubqJhtJdqI5PrvZA/mUdkRofjXEI=;
        b=rj7VGK/a0Vgr5rWuiymTrV8VEpECsxgI9+jPqbgkQz5bTB8WiqdIahTkE096oIOlQA
         lID8uBA6PUEpT2Osh8Ys+o45kK4/uYmJ6u0sJLC/8fXeWF1YGx6yMkfle3IJ9VZbE48q
         hr6M4HsK7D35fynsez3QsKGpwSMcAunhXuAdsARorICH5KUPlHuPJFLFv3OkbiXuxq59
         2PEo+j2TFAcc/hJ/oVWRoC0wnyiuSXJg5B08FRlGWkroA+fkQnBekaa23jiAiWcUrBWR
         vEJBk6oJmR1g2xM9MylP/ozc5ASUfmGq1xKWOLER7YYs/dtZqjGkt8CZoIsQY+SVJyo3
         4Hmw==
X-Forwarded-Encrypted: i=1; AL+hErH8lS7yVYT7r1evFkVhLF9UVOYjv0UrUPrDiCntk+8GnqeUoEhD2M1cAHY9C6Vf3koQAdui1ZYVI41KG5A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzb5DZLJ20tsUNbL2YTCDWTMr4fxijuvTbatirSQ3157Ty6gU4
	3aTwhan6R7UtGcmEiZb2QUPaLnWlq0wQsI1PSqS8wDRK5aaP0txRyJCb
X-Gm-Gg: AZFdTZd1cTpe4UP2NpWMx4jMBTKruJo0O8nOd9GYYOnKBX1D09ylCNC834UDPAjKt2J
	QUBHQ+kwXhh5kMcTsMhO3qKNJqfvkCHS+Oxk+Qfb1sBiJnF90ysFnCR/SN5+I+TgZyGdiJ4rf0C
	yB+3N/arS0/VqgiqC5+Lq9xqqSbvv+webyWOr0hu3SsComFG7ekaulEECLEYT17vTeCqzEJ+Xum
	8WfyGyY7IJuWCZrrg5GWh9HdHwJjb8cvUq+L48at0ZUhHpvNPnF+SrV1X8q1/1zdzCVcW0xD+fK
	LG+IFh1ygUSMsJFKy2xBAeA9D00dRfu6clBKTuyltP/9sF7KOAXF2Na/vK+goHywtx7pYOYBTl5
	YJC5XXfi1quTzkMmgPe7uSAH69JcuDmWTu6nZEFyfa+UVwh0DzV6r9DCvdGUYTEFhrII7dBUmXy
	82spv486lV+/ObWnye/9+41c73fl7oj0HPrGMHBYF75W87CjoVfGP9Q4SOsc4mDMXrYAok5K/Wa
	5PBUolxZN3TLGMcWo2E86HM9BABDIv0LWEilthZ7w6woX1ZBxVVZ8B4V2rrXFiBIY2fvi0vkX7R
	gqzPtyQ5AJJCLJ3BCwCF9goA4yvFhG40auTwme82a7RMu3tufAyVBpm3yBaRQIAxBNAk+oGkD9V
	J+bQwhQ/BGg8qO5B1rJUC56qNc9ZF
X-Received: by 2002:a05:701b:2084:20b0:1b6:2b65:a576 with SMTP id a92af1059eb24-1c9b8091ee8mr4138474c88.17.1797985966632;
        Tue, 22 Dec 2026 16:32:46 -0800 (PST)
Received: from ?IPV6:2600:8800:1aa1:b100:5c70:4857:2193:507e? ([2600:8800:1aa1:b100:5c70:4857:2193:507e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm35594707c88.15.2026.12.22.16.32.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 16:32:46 -0800 (PST)
Message-ID: <4c5f0766-7f50-49de-842c-26280031fd71@gmail.com>
Date: Tue, 22 Dec 2026 17:32:44 -0700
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
Subject: Re: [PATCH v2 0/5] drm/vkms: Add KUnit tests for packed RGB format
 conversions
To: Oarora Etimis <oaroraetimis@gmail.com>,
 Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261221-rgb565-test-v2-0-f6826e52c6f8@gmail.com>
 <e8293b2e-f0c1-4f6e-8784-c2d7140e5609@gmail.com>
Content-Language: en-US
From: Sidharth Saha <ssaha2000@gmail.com>
In-Reply-To: <e8293b2e-f0c1-4f6e-8784-c2d7140e5609@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/22/2026 12:54 AM, Oarora Etimis wrote: 
> Put the converter pointer in the parameter row and the format name in
> the case description (like "RGB565/red-only"), and one test function per
> signature covers the whole family: u8 read, __le16 read, and write
> (expected bytes and width in the row). A new format then costs one table
> row instead of another function — that's the reusable shape worth keeping.

Thanks for the review, that makes sense. I'll restructure the tests
that way in v3: one test function per signature, with the converter
in each row.

Thanks,
Sidharth

