Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137394;
	b=cMdGxH8FYLY6CNswQzeVP54mz6PDfQjrG9xv2TEyApCZkncK+NLYG3mlM+eKLpdFlj6Q
	 NOjiXzjozu93/dw0md+Qpnp8ZYVkAnMkzPq2KrYKBYCA2OetzsJuB+7sOe3w9xbRRiXKG
	 vKXWD5fYPTv9TJWsxRarcTUZ1KXPirrovsHGEPly7T7UjKR3Tv9Nc0HDFt1Of+z1YT50z
	 FQ4EVjIT+Bu9gxNlo93RNLvsURJUfoX9/uUXm3CxwKAfyWkXHVIEki44VDiTjeVJ8qCza
	 PFg0p+uXQNokWzP7Y818VrRa4lKAuRo6ezWseuiSWf/9Nq78V7nVIPhd4ujefwZrodA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kReCUXe0Imny7MOttAlQ8xzUnCGy9ldymfzQU0Hoyaw=;
	b=nwItsRV5qPpv+En4oII007VXL8+UgoT6hhq5mHrdkC/0mq1mKkN5HJ6CzVs7sBNsNfsd
	 LDZ2SoRN4tVKQZhxYYiZV/0YxiEQ357dTO2dZ/zKx1flVKhzPz161JxhUGUlC3cB4WNTF
	 G7StRCPnb3HX7b+Eyf1kyM1vYEMuTf5Vh780cWUshEdHQ92P6BWLWbDD0GHKIk/3xbw72
	 jhQROLzmFVOxqZrdnEc0wNfjSRKfJRqxExOrCsBBtgGpfURJ5Y8Wt7cx0egbWFfzgI+aq
	 S/wAgAYltzSl+ekit6uhbHl+oQWVtcRZnUEOTKphLBZ5y9w9j0OYH+ikisXqZ3HOJsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5h6YKkC;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35628606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:36:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35628606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5h6YKkC
Received: by mail-oo2-f11.google.com with SMTP id 46e09a7af769-8667f7cff71so1201345a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137393; x=1798742193; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kReCUXe0Imny7MOttAlQ8xzUnCGy9ldymfzQU0Hoyaw=;
        b=V5h6YKkC+R4Sh/PHdvs1Aonm6oPkPqnlxJxJ4tNK1o4GUB2nRZxfr0FDzuTWtVepxX
         icyzBxno716vd2UU9lSBzHy8jfttKCgVOfyvTLAYesG2f70o+YizCLEBMSkXBjrCjQeM
         9YZ1gy7ADpMUykSfdOWKpt/Lw06HzTHNLOJ+GiuAbxXmm8sLwURM5rxtoxrbI6wFZSMK
         ENFAIJlurBvRoTdLp8+lxpqPJbIIj/bAC31KtkzE84ZlCJDnmVZufVD/szuVtWEnVW2X
         FHOx6zR18JwkjSL5QYlKVYlfhhE8JpZNKpKz98TJL5TwE0NDC5frIGKzmI/vBUU2GD6I
         op0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137393; x=1798742193;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kReCUXe0Imny7MOttAlQ8xzUnCGy9ldymfzQU0Hoyaw=;
        b=jahPu4TX3Ffar+XMuYEpxI0muiFqcnp1dfhBiGycvcgZYO0anZ04rEb8bFnm4ynYWx
         VEk1KynBWc4ccBaM3zXZ3FKQB4ff00jpx0HulLq2mM39mVOcWUqK2j2ESguj26h9GUMa
         ROvt0FqDw++08AXgHA2FnSxwnC43Gmwxdomfn6sGOpZHaEC0yQxDkgY+lKd5MnOnexl6
         iJhJF/lphjiBXanE32/Eq8ZaWp8q//j7916q2u0ooNRLf/4KgYq7LbqwfAtg9JJ7iVIU
         go8torYfcY9DxImItvQqtJ9/zAeTICbWBgCPNEMbX7Nu8vihHCYngAVn1xxh3qJ1hEZn
         WS4g==
X-Forwarded-Encrypted: i=1; AL+hErEg11sNBVqq+KTkt8XB2z+w/GgmAKb70NwPqFwv6PwHkcOojrOgo8Omh5hnxOq/5bz/YgUhjq5fvTfjWlE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUwZfv7hmCjnHefa3Jvt6pRiAsEMhiE2UeoyVYlpdK5yG5vuab
	5jcVdBXVxrlKO9Axa+beedPZfHFq1cgRWwToNZI8lZoFXIw7bmBJjQ8RDmxgS+oubY0/cg==
X-Gm-Gg: AZFdTZdkR0romGsJGJXepbu+5d54+A+Gf/WIIE/HzrIq/2n9KIKHl+4RWV1cbeZvZ0o
	TTo5nOX5QlqXgkagS+4RBQufGNRmXotcXMsXx/3wgoedkQtQlH8eVINAA+f9x1zEyG5keAi2IyL
	70RjbJRW45z7B0U75liyhG7beXf1xve4698CbYn6XO06eVyKyr2usDvAbvFeGlb38PX68u/HH24
	0dvebfXKz4orbP1pLxfGfhtVAFfg+xDS7Ri9667SbmLP6LsLkuSufW00jaac79MHhXtyFtOwCOV
	pAVTRECG7Yxw6FIZOq7KxmN22ke0A/9rysxxfB3BXbh/0ZWQxGUQNq2mOXsY4DA6eeHYPaYjKyy
	9RnjLc2MYOp40gieVsAdQFwEHwjb+nROqr6l35XrJx5E9Prc4+g30mht23lFO2hY1iHvmyjYKng
	1EIKYvmBf+Al0AyVII/K2gIXaBHT67pWAUD9kGPYdvslzE6EeJCCsqmF8Zvqu9tOVAP9ZdIA9MN
	WuTKMSb9LmzZCe87sxKEU8g1BykP8hJL+X4GdXF34IjC6OReaE1F13geXpYotcYzIRtsaAvnh2+
	wv0garlMyOgg6NPuoH6jUCQAK7bC7DZD58sNuzG0XDaIhdV1Chaugkar
X-Received: by 2002:a05:6820:c84:b0:72a:b3da:58f0 with SMTP id 006d021491bc7-73ac59045b2mr7350133eaf.32.1798137393074;
        Thu, 24 Dec 2026 10:36:33 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-73533a37552sm9624630eaf.0.2026.12.24.10.36.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 10:36:32 -0800 (PST)
Message-ID: <871db1ec-8e4f-4ae3-af62-8b4affdcb32b@gmail.com>
Date: Thu, 24 Dec 2026 12:36:30 -0600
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
To: lorenzo@kernel.org
Cc: angelogioacchino.delregno@collabora.com, deren.wu@mediatek.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org, linux-wireless@vger.kernel.org,
 matthias.bgg@gmail.com, nbd@nbd.name, ryanbrue.dev@gmail.com,
 ryder.lee@mediatek.com, sean.wang@mediatek.com, shayne.chen@mediatek.com,
 wang.zhao@mediatek.com
References: <ayZz9bgASf9vcxqi@lore-desk>
Subject: Re: [PATCH 3/4] wifi: mt76: mt7615: keep the rate and stats works off
 a suspended chip
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <ayZz9bgASf9vcxqi@lore-desk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Lorenzo,

> this can occur just if (!mt7615_dev_running()), right? Please add it in that
> block

Ack. Will do in v2.

> I guess it is enough to check it inside mt7615_mutex_acquire() critical section
> since MT76_STATE_SUSPEND is set holding the mutex.

For the MCU commands, yes. I believe the outer check was there because 
mt7615_mutex_acquire() also wakes the chip up if the firmware owns it, 
and that would undo the suspend. In v2 I'll drop the outer checks and 
set pm.suspended in mt7663s_suspend() instead, as mt7921s does, so that 
mt76_connac_pm_wake() leaves the chip alone.

Thanks,
Ryan Brue
