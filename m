Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317721;
	b=1spJk4G7QhIRBh23itFrchWtHUlYj8crc69bsbLZ0SsC+wZoHhj0wcqJfJIKEC0fqp61
	 tJDOS29tbWnso0Glaiu7z+hAj2oBoqRefIUVmC7KqEKZRve9G6vhGqd+F0pWzKtEk70oC
	 tEEaRvA3Z6zMJcitd54VgeK8Fioh2MwpQzv8XnDajQr0iVXfIa/lJtKCiW37R6TYVKlcE
	 +jlyYvj+QVye+4hEyMqQTXC3mWyACrmzhLq4KzCxcbnWg2wDl3zhU03W+TrbNkYf4TshG
	 K7s2gZHqImqNSxyQxkxU7iljBVN29f3usMyb3ZikE9fdcV3hBW5LiZGz1uyum49fcQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=op3gyXcoxXdRmYUqNz7Y94Q1W+xgqF5zzW5A1nqih/A=;
	b=xX7NKtBWRx6bBZ9WRC0MoBr8NfFWZ5++PZMSq3/NwLQjccmJ/ukl4PNpiUQTtWZmSMAr
	 cLY5IBl80aMveDY8zLP8cQFrbobimwq8O7Z98iqt56rnI1vYlK85J6+yEkZWIcEQPPef9
	 XGHYFLGLmYR1gGzpupM5KzjJAJ1y7A18NIQFeBk8hX2ZlwMq66tx9/jIPioxxxVry9DUd
	 QxyUUNGPkHdZx8mnt9cCZG3sboVgl5pvsDu7VbeA8wM5Ng8rdzxZ35AfHLRXChqx3CiQ1
	 58MaaNFqWKAszoBcAi75BJfTJFIOd910GS3ctcvUqY7C9D5T5LnLQR8jpIAI7AjirwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lEQtNmNy;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D2A1606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D2A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lEQtNmNy
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c56ac34384bso631418766b.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:42:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798317719; x=1798922519; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=op3gyXcoxXdRmYUqNz7Y94Q1W+xgqF5zzW5A1nqih/A=;
        b=lEQtNmNyZaGDRIw1ZN+4l6Qykbx75duWy/rMPTCY1cZmy0FWBpd8j5kusCAuTA3PBj
         lY/GQsAAzlMD7bBTonO4wU8EIMDneyQhzACq88fvjxYjXiFmjXFrkmjhqvo7S84+Wqnh
         ZidQArzN+0/VlVnLoGzykG48LQbDFTQDlLFZfNOOYvqWfnkhtuAST1gWcFnKiovtWQkS
         qzik4liTQ9sPVrmpGP3eMOMccj7WKodWobghTzUFPSh7zllW9Woza98J9phoXjhe5HHP
         hoZRH8/KDWhfap+eLDPHhwlfrYkPWNO+Jj8/svDnHQnTc7kwgsLagKbJorgG/R4YX+f/
         71hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798317719; x=1798922519;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=op3gyXcoxXdRmYUqNz7Y94Q1W+xgqF5zzW5A1nqih/A=;
        b=nmRp6b+M/yliBZVKYIczfI49zpKNkUC2qjk3Y+FFnHbFdSDv6am5x97IvUtJPJ0K+i
         Sdfl4n2kTVWTN6d7GRS3ZJnx2OIzQIXtiCxd+r4fbkXGXLOXSJc1em0sPsaw0jdfyCaz
         26kzfDBIV6K+LOvN+0CCD/UkUERit9gsfIcF29+lLHoOLQM3Ucx5TwpZ+YGu7copQsjt
         K7Lo2Tsdh+/Z6Vu57jRD3mvOm1DyzP1sTUae8Gn1h+So4Bm600rEbi56xfXOBlH5IVr2
         BYhQInXzKzg3yTkclBN7s5/N3o/maOM8XZ5DxnY0LBAzQoR0yxLfvd1Tc5JQAanepbrV
         aCKQ==
X-Forwarded-Encrypted: i=1; AL+hErFBRfRfuAs57duKezkgaXsDd3ZyvQLeFic1muZKwjvwfsBGm6k0cXTESIos/bcn5WEXBqNj+N6qvumrDoU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7Sy1nSIUrbGlFtUDx+7jihvDg4ELYoT/WlFhkOOvhVJbO0+nA
	1jKykwUcF+wy4WEjrN2r/6vOUFjwQtvjFUf44eAEmeZK6Vzfc55AO/+onAMogQ7fvQ==
X-Gm-Gg: AZFdTZcTcgOCEeR2CguqIVvOSWYfzzWm0SBz7iIOI27Nfr85FK+uBl6C7LfY4pIfTuY
	rcCCYMdNfnGV3MVKMux2Ey1/XGXzlXmu/oVbzvay2R78KLmxSeCgaujcwdtIiLiB+/gVsVngUXp
	w/tjMjeFN+InKCLA4yso+SG60ZTDVmiKEjk06Ckt8dkFtp92Sk8UjPNHOv5m26GV+WKK1oAVcmS
	/vbQtAXePzcH8VHAUNOSixtg91kCfNHmA5Yh6L26USG5ZmY9FJR2mPxU+DnU7Hy5O0a1B+RyxXs
	OCWd/nvoVxyfFF6UL0RoONVVBAQ41fnMMsV3OecRz+tgCgEXA0DPiWYkMMK06qDLYH+ZbXQiyRR
	ghMbKTOHgayDVsydj/BS5KG9x8QsUD8crzrowN0e3ag4LMXZmiwWkDrUI/Fkhm6g8KSmadd46f/
	gfO6pFAl+FKnQlJao1TNjC6ZrQ+0LBnJ1c8XRPlj/5Per0bZg1EEmwTsg+q/+qAnUdoxkWsReYS
	v6p+POXU4/NSjf+UhJYjAQXGwMf7Oc+rldtfFUjpQJJpo2oPOrpYbqiIe1BsIDu7hgtpaFFt0vG
	OKcJam+WZqc88oVlsjZ/sGKxStqZeQYliUEKRsHvZrAF5RJnF1EcTRng9rs2vDgELGsLENhI+jz
	/RRE5dtyZO7pcpPzxHjMZQtkzGSlQQBk8X/Mll9tqqR7v6Y4D7ikKhj81icZIb8WRk0ejhYmBDq
	t60KC0nR29DkfkIxtU+O6jXSJuLq8wCjyP0QDbx5Jqj8h/j3/W2Y2BNOzNUqAw/r46bC8osM1Nl
	9Fgg8fX2XhdadAp5+WC81TUaC1eWmwyJF4RUq/WQktKxAz0RL1hzS0Ceo0byHfF0Ks7jngsAdEy
	MifLsfPoTNB8Zex/s7vpBvugFy7ZD4J8TRZAhrmEd4/2KqdphZcp0+1FKurB+neC48dRdyg3tak
	=
X-Received: by 2002:a17:907:1991:b0:c56:7a27:5989 with SMTP id a640c23a62f3a-c59ea80cd6cmr922467066b.18.1798317719458;
        Sat, 26 Dec 2026 12:41:59 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632746sm620386466b.49.2026.12.26.12.41.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:41:58 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next v2 0/3] wifi: ath11k: select the hardware mode
In-Reply-To: <20261222203328.2715260-1-julius@bairaktaris.de>
References: <20261222203328.2715260-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:41:57 +0100
Message-ID: <20261224-09-1251609-julius@bairaktaris.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

On Tue, 22 Dec 2026 21:33:24 +0100, Julius Bairaktaris wrote:
> ath11k always takes the highest priority hardware mode the firmware [...]

I withdraw this series. Too many of my patches are pending, and this one
can wait.

Julius
