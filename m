Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518492;
	b=b4H0/noLmeeMSUppbcfeKINRLiZLcc8LUxygb0u3JryeGiXjkclAo7kQB9A74970BvVV
	 s+z7ymg6NgIKdeuTyocq89QRibHgLV0LbwWGhQU01fZufD/Doci21RO/yU1kihg0crFnO
	 5r6SYNjrBY8ptdN09qOxmqQRq4fwsF/Y1MKGaoTvCqjlfqXoy1qIFaowlSTqj+PryPUyM
	 ATaGU8A0I219stMmhCJQWPP64qeJoGo5ITpyzyrTMyIpTRaJ3vrafWkc3qAbe1toMvsGJ
	 mhutq/aFzACCYKKDCDZdHoo0bZjHWV36v32cdi8UmWxGEhN18Q5lkT3dHD162FKo0RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=s5YTMqsAUZPPr74dHgeO8llhV3jah5CTWV+yywyVlyM=;
	b=uHQgsMFJZd9qBmqsEEKyPSgr2nH11Dbnf92w35HR2pM9MzGj0jHPnyo6vWxUnopuzJMy
	 +Kv++rdCmpGopre9VjjWNlmqGeeaNne+1cscjkiLnBAIQYyxiyKEmI/wA1TJgLdIvi4J5
	 rX03X6mHabKt4ycsGFtkxI3JzpVi+UbMk/i9hWyW8ti1VSS4dxdHxijn22Vp55vMsRAf1
	 xwbFywa3iS4MuVEj4dTqUbAHr7MKTl4YN+1VBHNgLTBC8ir4b5qrIxt284Gp0Qu8GmvZO
	 bO4HfX5i/mgQdkhts4PWcxUfPRyDct0K1ZP7DS/Ql4i2kS/rgNNRlQ7dPv+m8FTfSkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fsqmKnmk;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB34606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AB34606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fsqmKnmk
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc2ab0e6f9so378505e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797518491; x=1798123291; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s5YTMqsAUZPPr74dHgeO8llhV3jah5CTWV+yywyVlyM=;
        b=fsqmKnmkG5rZKaJo+gV+lk8ipAeYKj/V7fTorq6ZDq1y9SyqaUnDR6AbuiZeuiXn9m
         gtnv4O+Ltcwjrf+RNrBnFh+rAlulyF+E6m+owETalp+WlwSnpV/A8EqmDlZ7iZhS3SoB
         XOo57z+W0dPYtCFoG5//QoO3m6KkYC8/T0/xk1QfT9WE3FToa+EvbNi3iPuXillnrj2S
         u3MlRmXgRd21mXRXJZ+LUrN8cTbij9+c6EcF1Q9DoceJu5MoEla+nGmsWfb1Wc0bul8O
         ZF3e8gd7vhY98scJAita+ehqfTpKMl0trFlJX2DK9e1l9pfoDFEEfOuEM2B+GQtaubxG
         l0iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518491; x=1798123291;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s5YTMqsAUZPPr74dHgeO8llhV3jah5CTWV+yywyVlyM=;
        b=aLEyPFQI8XPwGssdOxwFvp/4kJOAqfS/UMGgrLhLwOxWUvQhxpVlP1aupT3sgaqm9m
         GjaFXiLPdYGxSyLeGng9K24c8Tf8t65NURtkbgiVq0jAgPeMXXrZXF5XkIkvmJcDbVYK
         Wd6CJtqE7xytPlVUW78kWvgzSnEVSDFHV6IEP6OzYJfjGS3lox1fpPx/dfUt1keKS7V9
         3q2kHN2kIX74JgjMRBAfMvncG+F59LFEeeW/RaZxsSEfi17EUwJxuYA0Zs5N3WcFi84z
         5umO5lMiCP5Q3umluUy132ZP3RwazDMF7RKmPMus2hAHstYf3DwErPoIL9pMpbgO68g0
         /+JA==
X-Forwarded-Encrypted: i=1; AL+hErHzVuSw7z+h0b0WZmcYuboH3NGVzppfRC3QTyXtSzrA8AKUKRUST/Rvi0IBQhNn4cyMRE57yCZk7sNcnac=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEfkwc5kHEJrNZMAV1np4FCVQEi0xdD/iVPOxRDbAdzvj32ijJ
	gt73FXwDj7XbG0DhuypZSjcnMHZAx/5VmM8gQIdY5/cx+OnL4anLL68K
X-Gm-Gg: AZFdTZehiYZhF8z5VoKfiCDmdn3vGmat1Y7LbnBtwUgP9XVCIL7S3IHwbw0xcUyzd76
	HrNK3y/SrsJSjwJIWDTa76zEbGlAXndOeaQ+YtKBh19ebeTzxJF+lmlcqq1yAQzQ28lkRCQ6bTB
	2C14cDqJApRa3O86k9FL0UAna5tW6T/50UmKhtJIanFpYjc8s7Y6QBmOgkuurXX4e/GIC0LKXtE
	GLAYN0Gz8ggbQQDxrqbnB+O12Z/Ctg2vNBC4F2lgEx2jUZjuxfQ2d/x65RgtH14v3kakk8VwuuE
	zEXh2ySmhefhwHPMdMySkMYRKnTaTaQ+jLgI83O066TxNS//vK+/L9OPTCvR/Zq1AeKupfwUe6f
	E0q/TsoCBiWczp3JrYZACEZRDZT3EO8tJnO7ECg5eO239aVkPquo19OkoNTzWw7PhxFyTAVg8tU
	ydzzKpXu+BRrVmXwrSjXpKHkymmP68HOxTPpmyMAVAQcFYE63qqdgYTdBWkIldXKomi8RVM4piE
	/nNkyPGYP09zIGEYoDiDD1nsnv1YRk05SPJKwVshqkpXTkz8B956EJKybP9+L09zyUp+inuhG/n
	994dy2vbQYZWNIcKse8GKgGhH6UutwWqjuy2upCGXpQ=
X-Received: by 2002:a05:600d:c:b0:4bd:857f:c20e with SMTP id 5b1f17b1804b1-4bd9e0bb301mr28238015e9.2.1797518490695;
        Thu, 17 Dec 2026 06:41:30 -0800 (PST)
Received: from skbuf ([2a02:2f04:d204:2901:cab3:127d:5571:8ee0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm312256865e9.15.2026.12.17.06.41.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:41:29 -0800 (PST)
Date: Thu, 17 Dec 2026 16:41:25 +0200
From: Vladimir Oltean <olteanv@gmail.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: theo.lebrun@bootlin.com, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Conor Dooley <conor.dooley@microchip.com>, davem@davemloft.net, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Madalin Bucur <madalin.bucur@nxp.com>, Marcin Wojtas <marcin.s.wojtas@gmail.com>, 
	Alexander Duyck <alexanderduyck@fb.com>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, Russell King <linux@armlinux.org.uk>, kernel-team@meta.com, 
	Stanislav Fomichev <sdf.kernel@gmail.com>, Bobby Eshleman <bobbyeshleman@meta.com>, bjorn@kernel.org, 
	Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>, Daniel Zahka <daniel.zahka@gmail.com>, 
	thomas.petazzoni@bootlin.com, alexis.lothore@bootlin.com, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 4/5] net: dsa: Let phylink manage the carrier
 state for user ports
Message-ID: <ayP0fS6uSRqrd9cO@skbuf>
References: <20261216105015.599270-1-maxime.chevallier@bootlin.com>
 <20261216105015.599270-5-maxime.chevallier@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216105015.599270-5-maxime.chevallier@bootlin.com>

On Wed, Dec 16, 2026 at 11:50:13AM +0100, Maxime Chevallier wrote:
> The carrier state is set to off on user ports, right before setting
> phylink up for the port in question. phylink_create() will set the
> carrier off too, so let it do so.
> 
> This should have no visible effect.
> 
> Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> ---

Reviewed-by: Vladimir Oltean <olteanv@gmail.com>
Tested-by: Vladimir Oltean <olteanv@gmail.com>
