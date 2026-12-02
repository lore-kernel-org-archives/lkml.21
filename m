Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198634;
	b=lB70xiGPZLq3XdJ3HV+vGUVos3Y7ibJLCumBqgOPkTPuuCctLnLkt+z+Z9NBmkYnX2h6
	 u2Ri4KCHpaMcplRQokS3bY8fMtEW53gJL3CI8n/8NZzIRbwuscFAoIo8ZRG15HyY6tiry
	 48jyOsl3TBa37fHOe27lJNhhGcZ57G/I6jif1/ErepjBGf4pDof4a3m1AapoMf5vMs+no
	 r/MW10Oivelwm7wsIHjUj/v34ubW7rZSeNmM3VfO3BozNqSsSmTWXQ6LnRQCRRsOkC12w
	 /1h40QqKRLKAHUdSFXuyVZXjZj/wjYyGCRUDeFKJZRBYbu632uQYV/w055uo53ou3NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qM1xvpm8F2WOJKCw6G+OUkQSfkMRNMI/KwettYfa9yU=;
	b=bkt0eL9yxZX7J/AFakfhQNP7iOP1c6XARwx3pD2lZNeUWeQxQhUt5BTdjRASOkhdLkKm
	 JEUqapsnzicgiUmZiGW1W1wm0R6c6y7f4mVrpnhUp5ykSU18kCRaWNEvK2jma0AVWNsei
	 IMSFHkmvhj4euF2GSrfJV+gxCaXFQjbu3ofSdamNvi+/iTvxPAgiYTCgCv3t/KFbFwD+l
	 xIhLLUbZ9oLoJxN+rnpaTN8504viL7OSN1lfQnabwisbOcP/jmIBL7gQl3vysSHfxuFKY
	 +VXEqnDLfxyrnRgjp7oTZH47YPj/q/7TtU8nslBWkrqLptsZ6xGJ9a/8lQSxhvSNd0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=openvpn.net;
	spf=pass smtp.mailfrom=openvpn.com;
	dkim=pass header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=gXSqzNko;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3894606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3894606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=openvpn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=openvpn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=gXSqzNko
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a42b34e930so11251403f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:03:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openvpn.net; s=google; t=1796198631; x=1796803431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qM1xvpm8F2WOJKCw6G+OUkQSfkMRNMI/KwettYfa9yU=;
        b=gXSqzNkoOzSsx44l0ybz7i6p6EjBCMppf16XlRPBNdgTBG+CjRZlCl4Lb7Ovagc1rE
         OPGMn6ZCgyqWijlCo/XIJrpcONZ8gh9nLG7Uts2GzAggB/vBxyOX0t6ttSvUtAGolfuH
         j2J4q7SXWd8fvD/sCAt5QDm6iM8Yz8ECD5jmpJCluo5BEiJ6hU6VcKHZ9DrXgTq7c45j
         TuKDP0fF9KYfria4SdGUWfrvF9yjEiZEkck9nbHrfKdM5934DgFKkxSN7oxcrsd7fU7F
         UkVFudMcbBgnC9DQN0Z4+0p/eH14t2jwAbfbwgMv1KqPjkiNxGDbBvKmJmoCbk2QOekY
         uSzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198631; x=1796803431;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qM1xvpm8F2WOJKCw6G+OUkQSfkMRNMI/KwettYfa9yU=;
        b=R0E2zsFPEvxbJHDQGxgOwnq80paqQggOxw1ntR0MCaY11crPLlfkB9iMM/sCh/sw0x
         Qmt8+sygRTYxhkaktKRmFRP5gYtblBPKHe+KC+PAUy/fqTNf3nFpWXHIFeUwsWzJYk6v
         ic2Pt1YeL4n7tNWC85s/I4OZOWS6UtT/Ovx5+fqWnIyP3Tpg+O7wR8/jNItARMmkH/G0
         NTMa9SHNijLogm0mSuW4LC/2PRHc44QNN2NUsX4BsU6DvcoixvkpE7q29CLDAbClHk2D
         /xOhVlvvkd3GNyB2g5U18epqS3w9nkFHLgVO1tAn4uGNwlujhvR8dZXWsNeiymBbr5xD
         IzUA==
X-Forwarded-Encrypted: i=1; AL+hErER4NygX/YlQhKcxiRG/EW/p/05z9V7FkVQFp6cdbzWltQw46EIK9cerUfhejJ4q88PWy+K+kPjkiwK8sY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bwPy8zWf7gm1ElJhN1PR1kfnTDWnYZN8G4jSZEYG4IYQ/DsJP
	Ip8S+05Kd1mu1LYAIqzwgWarrb8AS4KWQb2j7sV8M7ZdOTx6CoHCXoJKskNTl6xTT7hZPKfUZW5
	pk1ghzhawM1l+eALRtgaY3YimqfPRn3zT7QJ7TRZ4ENpWnVZF4kVv3Biwd3Q=
X-Gm-Gg: AZFdTZfz0VYCB72cvuPI7fn9dqNhl6ZF/ILw4nvQw1z3p1EkWwpcLflR/9M+Jdh6Jaf
	Z222bMNklzgrxjM3MMp0aKky4Y7H1axjgOTBt7sziySbgURxhZ7+ndios+zCXQOz2PGxRkHg+HV
	xifHEaBM4KyRQWmfZu+w39LIpU63ud+PpBGgxhoGl8IkswxgJ9CJRFDMnZ/ZJ2L37ULDCFgJUzE
	GQGeTLImPQw/G4K7QOzkv7bzLCWY+PIVOaa0nn2JfOb05Xo7TCnNA9ASVRxzayIOAkGrq4yRrMb
	Yx3aAzYSTe8kXX0H8LDtrWBb/zoE1+eCx9UnxbAagIIirZcE7WsaKpkQgRl5DufW7akZA+QQ3kJ
	lYpz+kuBRFuoK8/MGPCBjSzW0uIgBGE07TlUWmf8jAlZY8upfUwLFzHb5GP+LWTu5pKfUrIpHSq
	gLQVMhoUfkmsIDGQUay1M5j60lR6zvGwX8Thub+liEC0txqFU/eMdrBOLvx/S4QdyntvmuQvkmT
	wf9DbE1EIecgCJYAYUJKrhxbO4A2HgzeuHXdEzlBja86AQ7dSve+oLvXQRvNeRo80ltOlLsQwXG
	2vcIOhHxMf+59mCzI+Lr8UUhB90Gq5cI9/Q/lwzqVG0P1uJCiZQsONqA9qoMn2W/8w==
X-Received: by 2002:a05:6000:4812:b0:4a9:1b17:4f34 with SMTP id ffacd0b85a97d-4abb57f7036mr70527791f8f.50.1796198631170;
        Wed, 02 Dec 2026 00:03:51 -0800 (PST)
Received: from ?IPV6:2001:67c:2fbc:1:eeba:c8ad:75a9:e27d? ([2001:67c:2fbc:1:eeba:c8ad:75a9:e27d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989e3sm77651598f8f.52.2026.12.02.00.03.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:03:50 -0800 (PST)
Message-ID: <17dd8504-fd81-4d8e-bfd8-bdee7039c0b6@openvpn.net>
Date: Wed, 2 Dec 2026 09:03:49 +0100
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
Subject: Re: [PATCH net] ovpn: fix use-after-free in ovpn_peer_release()
To: "Bin Luo (University of Electronic Science and Technology of China)"
 <luob87709@gmail.com>, ralf@mandelbit.com, sd@queasysnail.net
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261202073822.702-1-luob87709@gmail.com>
Content-Language: en-US
From: Antonio Quartulli <antonio@openvpn.net>
Autocrypt: addr=antonio@openvpn.net; keydata=
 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
 ifS0+hzvnPVD9wXa9kdjO+0H
Organization: OpenVPN Inc.
In-Reply-To: <20261202073822.702-1-luob87709@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Bin,

On 02/12/2026 08:38, Bin Luo (University of Electronic Science and 
Technology of China) wrote:
> Fixes: 80747caef33d ("ovpn: introduce the ovpn_peer object")
> Signed-off-by: Bin Luo (University of Electronic Science and Technology of China) <luob87709@gmail.com>

Thanks a lot for your contribution!
However, we already have the following in our queue fixing exactly the 
same issue (+ some extra comment):

https://patchwork.openvpn.net/project/ovpn/patch/79158eb33d6442ca84b03593596407cee8aaec0c.1795703343.git.ralf@mandelbit.com/

Regards,



-- 
Antonio Quartulli
OpenVPN Inc.

