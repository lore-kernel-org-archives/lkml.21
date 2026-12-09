Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799301;
	b=rDqVIbuqUm2mkjUskDmtCagtJ5DAPFUqOON8KdY3E4/k80JRSFGvOeD5+Pv94D624ZGl
	 lKaZ8y9Z3Ww+c0Xij9WYXbePSh/LYX1bFqwsQ9x7XcablKcoFCq5FhGB6PETWYiT1LMkA
	 ZHVAXFaZ7Ux1FtowARkYvRedsxqIf4BgS8O4UHw5bAcr86Md0P8It86FdOVKyAFIticSD
	 LA10F4H5n3EVTUppVQR4feU0CsVqnbqQpC+T+64KjYAZjENPNXjUSgvr3GDd9e32IelKu
	 gatAk9HZ8d0+dUwmXRSrCH2faDnLvxCmbaT3EP3XsY9kBUCwE/02919L7mMG7c22TiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Z6DmzZD7VJrSmfKm5dNi5/gwPGMhYfYTeBsOfho2394=;
	b=AhgsJ4Fpz2uqelvelqaR+Y65HLgY0YiNAszvJcaQlkkzkxvTRg1ik5piI6JIGCdoZ9OF
	 WacZX4ALBUtisZNsVQAKk6INLUFrQYTP7nm8eTbcybtaq/1aUOvmH4jFsHLbhN/iJ2M7i
	 nDrmNORVea2/UHCRP2Bp+xttOVduF1gDqpvZMgWJiucYGLnJRuN/CqEnku8+EMMFIipSW
	 g+6o7r+i+4BncmC1O5B6H/XsFFqwHwZZeMVbasHf9+GRfgSrSzlaLQj2i33S11pV227/f
	 evdEJvMuer+5ggE0gjhZhvKSgW0/ad/XZURRLokZZlMwtorL2+eBlEC83ua2HkmlciQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NvAeNxEl;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B7C606A685
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:55:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B7C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NvAeNxEl
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso388073a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 22:55:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796799301; x=1797404101; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z6DmzZD7VJrSmfKm5dNi5/gwPGMhYfYTeBsOfho2394=;
        b=NvAeNxElqV8z7+WkHfpGxvcC4QVSlFORtTS9ls6gL0HDBl0JmQDnq6A+EB9LT6WJ2x
         OJ/4R61XXpJ9ChwnP17pwu6BxksJG+MPnuDYTuK45VBafbXarSYp8VSaMRrpGc+siyvE
         hTgp+Hi83CRbetAnWCZm3jiE0xQSAhL7ECkf5lEC+WtAi8atSGolR5bZoUiZkK12kt6P
         u0k1z9XXjKeu0U/oo4iooD1qkVeJk7rUq0KfRDoa1EGmD75aLZz+9KnCqdQVd69hj9sk
         hefQkspB717yye0Frx4s6ob5R0/rO6rPc1NoZiccQ/i25a6kYXWsLCnlQ45qvRMMnjr/
         fQvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799301; x=1797404101;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z6DmzZD7VJrSmfKm5dNi5/gwPGMhYfYTeBsOfho2394=;
        b=jaxyS9FF5ea31TN3Z0jeyG1LI4gBwR9QbaSes0578Yc7TQqJW150sVdvfMnnS4TRzK
         GDH4k7wkxazBRWvluEgN+mVdtuil92X0Qr1JiL47lALYSwUje4A6Ny7gEeXyU0e5AYl2
         lsxocBWuoJpkQ9vH+ZLFso/qf3wcdoc9WTEbCIy7dd8mbZ48AtwYYkqfgj0NN5w8fI3y
         iS4ZJ7pVFZ0pl3NW5zkpjV4nZVCQjriZA/Zyce9X2DOyk8AwmiewaotFJVQom2kdDDzL
         KWKB+3K8RGzWchVJbgsfGDrlLbP1aIos8dpwL15cHpHooAupidSHuEQXdGhLAl4bxFhc
         JA0g==
X-Forwarded-Encrypted: i=1; AL+hErH1jrhIzkGF8RKaTm5QSZy4wquVrR5GXkQjlSgn5YkVqq96SKkt81Ce5Gg+lLQhLxIOUPSE98+HaM+Qe6c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqyIagKdiA6imQwIILwDcDlW01KlD3vsdb6zRK/CfgLciRT9oA
	CpD3Ei8Bw+76lURTIFatZIP3O1WrDjlpifdHQJ9JilNd8u2ZDpg6K+Yn
X-Gm-Gg: AZFdTZdswk1zzRGyawLXBxyfvD+A3Yyd6HtPULxT4nd5ID/GteL4TnoarRMI259G6Ur
	yj/QRCeGxLVJvKu4drZ5c18f+SZX/tuxfYjY2cJBXQjjB5bXvRXdAIhmfeIxwn6PsyZRtEiHdLu
	Bu6FybbxfhVaOr0aERYIY1j2OuBwk7F/UwJ30cwvtB1eVJzlCc1cO1XqwHTo4qd5sCzYuy0GXw4
	F8BjOKvaXmbfG1IM8zVq4894aVoUooyjH6NHtd9IFtYNPHrYDWYgPHGdm2mQv7ivCNdSQLj0dzH
	4HvtJC0y9BpDtmGKICaPdmCYATQ1pWbYWgO0Xf8rLK2KK3fJZTo1sezw9Pb+KMC5LEdDCFcyIyY
	6sApB7G3QtNacixw5Ytxh3SMtstsL38MHkQhFEUwxyvLaqBUCHr4p7x7H/JzvV4cttZCSh4WlJ5
	7ikVsRlk8aK+1ibMLc6QmisBfxsKful0pocTrJUZ1GUuu2VtOzlNsRQQBKDQrPxLDwdnheXPyVm
	zUdxIM4fPyORsdz3xjfhrAy9CjcNcjMfn17F1GpEfI4T3EAv+PR+p6rrLF7+LeafYdTcd+eNPkR
	ty6m1AAk6+fNUUG10cA8RjtKBcovqg+L8QgKD4v/XA==
X-Received: by 2002:a17:90a:c2c8:b0:3b4:d22:8600 with SMTP id 98e67ed59e1d1-3b86f3613f5mr2269784a91.18.1796799300855;
        Tue, 08 Dec 2026 22:55:00 -0800 (PST)
Received: from rigel ([202.142.44.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b873219314sm816726a91.4.2026.12.08.22.54.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:55:00 -0800 (PST)
Date: Wed, 9 Dec 2026 14:54:53 +0800
From: Kent Gibson <warthog618@gmail.com>
To: l1za0.sec@gmail.com
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] gpio: cdev: fix memory leak in lineinfo_changed_notify
Message-ID: <20261209065453.GA62898@rigel>
References: <20260922-gpio-cdev-stack-leak-fixes-v3-1-7a0c7a4299d5@oss.qualcomm.com>
 <20261126124751.3184158-1-l1za0.sec@gmail.com>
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
In-Reply-To: <20261126124751.3184158-1-l1za0.sec@gmail.com>

On Thu, Nov 26, 2026 at 08:47:51PM +0800, l1za0.sec@gmail.com wrote:
> From: Haocheng Yu <l1za0.sec@gmail.com>
> 
> Commit 1feb5d39b05a ("gpio: cdev: fix kernel stack leak to
> user-space in error path") made gpio_desc_to_lineinfo() return an error
> when the GPIO chip guard cannot be acquired, introducing a new error
> path in lineinfo_changed_notify().
> 

Resend this patch as its own thread, rather than in-reply-to the patch
you are fixing.

Cheers,
Kent.
