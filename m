Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397755;
	b=jSJFQzqpMZp3anBUCzhSUotBwJmunKtpWGqHO4ueMPCvpeyOuedZH9IHzp7uFMRHYajw
	 dAnTQgtvq3+3C4EMljBOaMj2Gt/t7QRNFXrAZvhwFASiK/oDUSt9tMduFrRhCmcoB+f9v
	 8ptwhQ4xpOx6dpsIvUKsipKH4eT2CigkgZjgzIfFur2HJS7OsruSHDNCC3+s6puNikpxb
	 iv8BQBhBJKPKcTjLrrjj+6R+34CUrvvRH6H/WtsC79aNYkz2j+cyad8gpF8n4g3ZnOw0D
	 xOuDQ30A2LpPzA3z9MkWbt+ZfQZsWGIiSniFzHQjZ8KzOsUNUDsia5gCzu2ScasKf/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eZN1XQ3/kynG8uTrqSrZYi7L4afGiBrgqLRuwzkIfD8=;
	b=k0Blz7qRlQ170BxilzVNPTzcbdb54S1wE9B7mKC7AxCpT1/PgouIIaVSafO4VX8Wa/gB
	 41r5w75b7UjE/MJmy+qWdtp1p2MqJPVCiFmE6A85yR6uTGk2q9UwbkVk6Wj0EFI5MAmas
	 V5nATv8u3uR9oYJ3zaAVm5zsZNPPOI+olvCDL+Cyee5Zp2ECTJIUz1Ow0zTJZvJMm6pJI
	 bEgf3+yHBBZR502O19DHxl+Z+Dz/6C3ilT2UCjfdK2L8KJj9A4JEUHt81CKtsaxzRV4H9
	 7AZWs4YWtpXmzWbs3EiwDXMHLQOPSCJfhzCVk/idUEDisKOycSj7iDZyia8UYukbQbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XnbBSbvC;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8892C606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8892C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XnbBSbvC
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387609bc451so1795268eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:09:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797397755; x=1798002555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eZN1XQ3/kynG8uTrqSrZYi7L4afGiBrgqLRuwzkIfD8=;
        b=XnbBSbvC4SUweGxxZBdQaphnDMbjwzUJfk215YMQBClvc4PXFiGynVDcSlbNfnt4si
         PUKGrXWdrjtKRlpr7dKN5Px1JSNhaJclR9FwaDPZiyaQMYTNNp2dgSHOSdgsQc6RXgNs
         izav2BHR2nli20fpjtlveHGpkGqWvYp4awKcnVJMXspHAN7dncJc4KCX76hsk6CJ1usE
         ByRskgW9cN8eW9/HUD0FiEG5+buC5tMYdojGiWQgIvUZLQWENwRjjgYLjQH5Aq0WqIsk
         o1Wl7eo61IJlu76GhOLFKml+OVRMhZBY+BrdcXCsMQp+txwY2nq1Nth8tXO8G2iykRsC
         VorA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397755; x=1798002555;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eZN1XQ3/kynG8uTrqSrZYi7L4afGiBrgqLRuwzkIfD8=;
        b=S9LaY9/3QXtShCS+enhL0EwsCjZBtLDEdEMJMMkdZYTFvotcDWMEwJsBdU0ynBVyzg
         EwXILozCMHlxwGoipNNbNi74JelduOEgvPP8bJGMMrf+YqlYokdzDc4IAPBx05rY1Ygj
         naYuKCenlEbuVncBlpsTNJFww7JdnnfA7tumi1TDsSeXD8ClNP75411bOg8nLc4PrVUN
         bDPQD1VE4xRnfm8aBbAdbwsD96kvr5bTJX0pCHHRJ2lypTv/EeGX3vo5YMrqOYY9zk2M
         XjHqIZde66eumR1/pNNz2Cdq2u+yWcMG8ReEpNiRNfHS3nfv7evWxuHQvBw4HNkeGec/
         rYbw==
X-Forwarded-Encrypted: i=1; AL+hErE/6E8FcLl3r4CtsvCpXz8pcMAXWmmTvGYX7uFQ585lhJ30qnLX7tJw7MLMhLQfAXmsgHZnATJemfZmg6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGMtoblc7bHuoDFApmYD4sSNEqN9Rium8CeMIup+lq/3rolIG9
	4K5yEpxT28QXe8B2ZRYafvIw48aPf0E/YXUKukjKhQR+OsCCkl+sHFlz
X-Gm-Gg: AZFdTZdE5xIyl8RBZ+V0LyhuVwAgwQ9IlVrS5/ZEIXqYnaxrjNaAkZvavJ+/W9tY0af
	bUes2nS79gG+BrzsLHF0n6cooqVK2XcflueqUZbvkpm6z/1XrFe/cpG/frhIpDwUES8ZZkgREoB
	k++/YnLarCpSIIC7sbfyRb4aSoP3CHj1oKfpajXfdXXxQjx5fHF94cImGn3WYZ1W27BkktsGjND
	5gBYXx4grk3XOJo2UnpEJ1VCOoSo3jXND7QMBQ0wWNhRT1utB/AmeOnAKjhBbLksxWNrIXyE4tz
	N6359XNYcmZQiOApNxdSsY6F1M1SB8t7lsMkOgYpGTPRWNhRRTG2seftro+kNoHuel8ovIqmeSC
	ujRfjP8yL5Ab7ZCrwS/wna+cvREVLo9gjh/89C3w1chW8T7jrJPrrQwfzPRdFqzb/IqEYbtAQlR
	XUgHxaO9E7Y9p+eJiQxL8Hvt6gFJwSy0vyIYK61oSxihLf+h87C08X8GoOtqheZ3ocTTEXfa1nP
	t/MO6OpsXnZZE214BGch6FPxwg78NPqsfeM2N9qKzCmgiwm8mVUK6uDhOaukCnqWo4QtE77Mf/x
	FRz9+8zJVWhNbmX7gZx5ETH82nWyJz8iYmaK+/rBzqRzU2YAw+7s4Qhdquu2DTNyuEVSythZPSg
	zUY+E2X2h+MpwqyjJkL9MQd57/6kAToRPTyi+MPbC+uLPE77H8w==
X-Received: by 2002:a05:7300:220f:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-38a57a837b4mr1326516eec.4.1797397754516;
        Tue, 15 Dec 2026 21:09:14 -0800 (PST)
Received: from ?IPV6:2600:8800:1aa1:b100:a19b:d23a:f2a5:b5ee? ([2600:8800:1aa1:b100:a19b:d23a:f2a5:b5ee])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9ee9sm9297213eec.7.2026.12.15.21.09.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 21:09:13 -0800 (PST)
Message-ID: <6c340ea9-e105-43e3-b38f-b4dc71f1fe87@gmail.com>
Date: Tue, 15 Dec 2026 22:09:12 -0700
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
Subject: Re: [PATCH v2] drm/vkms: stop the composer before the vblank state is
 released
To: Oarora Etimis <oaroraetimis@gmail.com>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261209161551.560226-1-oaroraetimis@gmail.com>
 <51ca0c6e-a060-4073-ae65-df49ef58b3a7@gmail.com> <ayHAwJlPR6_obiKC@Oarora>
Content-Language: en-US
From: Sidharth Saha <ssaha2000@gmail.com>
In-Reply-To: <ayHAwJlPR6_obiKC@Oarora>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Thanks for the quick reply! Could you point me to the series you mean?

On 12/15/2026 3:45 PM, Oarora Etimis wrote:
> We already have a similar series in the review queue --thank for your contribution!

