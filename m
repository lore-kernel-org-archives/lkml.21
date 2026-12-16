Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384481;
	b=rYoDxIaCty/K25i456cWdgjLShfdjuueMDqFZhV7yJH9VKXsRF9zc4galcuy00eG6Yq3
	 4uKMXGwSPNlhXV7GD+hBRmZOg3o7gVG3rk1sg6CqFDpanldSme0t9HASd6ZB/EYbZalrG
	 rYYyP71s8RG60jrwnD/Xofy0h72eGyihyrW93MaForKXQLS3K87Lnadst4E0d9OOGFMgD
	 7MtjI1Ua/ktimpc/26LCR58mwwdNSiFjd95e/Zx6LWZJD2li1JLAQ/3A9Ih/4dhEeH8kb
	 0NfeVXuqKM8OBjxUceQm0CLSTzeKTPCvYlVagkkO3HU05Qxkj1RATJSUh0ZG+kpDRQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iRZRbwwfVIUClyE2XcoSBpfEmW6VF6Y4CG6wpYIuysw=;
	b=jcI7X1Hhsmc9V1TP0aY1oVc3eMOaSOmnfDmb6FsNGQHgCwpSYky8gWvDjZdThk1a6lwH
	 FX7NcoKBPzE982YboLH/zLjMc4lcbZXeZPeaHgQB0FAm60QC+DX59ZWpEReezLK5xpzfs
	 cwSEm7TIpxApa+iDa7Q+J92ihufFpUbFONsBtXi3JYycYNk6ejPnK7Ksv1NUXT8I7hbep
	 a6KTtKhfZRhhvJvhOUIoTIw/b2ZZSKdRwoQZib4pYpfJbrWujIUKMET/zbyn46D2b1xra
	 eGW2+wcBnLpyf3ta+uvMGk5mukjsOIhTF+fEE1JZ5oKTMfDSsCacWtTYs7KhpA3XoLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LaSRg4qC;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2826606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2826606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LaSRg4qC
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-170135e43c7so1970958c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797384480; x=1797989280; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iRZRbwwfVIUClyE2XcoSBpfEmW6VF6Y4CG6wpYIuysw=;
        b=LaSRg4qCTPeRCI3I5y+AlV3vOhKAi8EdLGlPHBMXwWiyhHBJgCDu+zLx59r06dz3cg
         sqyETQjr3NovexEV1rIvGdH7yw1V0uR3/3zplFO/RdAz9vUdhMFwq4BINQ8qO5SacZEL
         MFm4aqqn7UHSMA0sBA8VEGy/tM1PrwHHRFBQWIr9qImNc7BL37EGMh7yvEwImzW7hwg+
         8l0iy/wcoj21hupq3IbtuJyVyuSmaNeyCSJOLNbqGJD7uKds8mN2G9xIunJNvVE5P1Zq
         gstQwv2I6at5XMMz30PTFrEQuKzxwFoEqChos4958ba0qb03uknmbvq2HM7tpc6JfC82
         /mXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797384480; x=1797989280;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iRZRbwwfVIUClyE2XcoSBpfEmW6VF6Y4CG6wpYIuysw=;
        b=qVKP2exAivZsEdEMOCoIrXNeuusw0KxoYNfVE17CSvS7fH8fLdYcxRwAtup4ZMqz+1
         Zju1zQ13bzpPyLXe+DJfYi58n0AO3e+aUzWi2VyD2G5exgE8508ZgDPujKLerx7X6KqX
         bHO/TRh0QCzMCINWKMF6YbVx48h+2ts6Tq+olXZ+PMmAS3T+M800++QSWlN1lQ9TfU/J
         +Mwo9gJFPmVttBJQUxOM9vBbXYQI9iU0uBcYfFOTgYXRUaRFhKzxgmlTNuFeOet8f6bh
         0Q20lpssgjPWflguiZ9q0f27VumkwA98Lw8ygnE5RxoTyJqdv97egJ41zEjYVrFkzMKx
         iqFg==
X-Forwarded-Encrypted: i=1; AL+hErHlNIsu4HgSjUDWYqECkxG4BaGhi1a1W45CzlKEjME6vQRxemAN253SZdaaHuVxPoFqiAwXL82VLdKzlWc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4HXx99xYMQi7nPLvXU9anDrrH7fC0XfdP/TSg+UsA5GMFQglW
	9s33J1PukADM8z1pevBLafRFnk4x/Jw42THGvSKojHmWq54ldXfPcPfN
X-Gm-Gg: AZFdTZejpBIcqh7C9L2I/tI8t0ABPUuLFfABqrXwMabqPnNJmIOmlzlPyMajpk+UJ8N
	rzFy5WG8nr+CGl2gHf6uCGHrYbrVGS92k8FNmtEfYRlT0UX0stMdCjO0vwMYQikeSBWxgbg3IPB
	/rVnYaN9aXkH13GOHlH1HVd30KLomPFYulgth9PRr3MYpNFJOIfRG5xXmqHHsdKI/KyNekExm5i
	7bcnHGlDyTHCcTFVrfuaclL8GGKCC/QDhAGrlXOXIGlPy0YepR5ggo/WXx3vZ70Jk3h+HYpNLR3
	kv6jFuITYmrDaRuKALvKq5G/5NzElEBv5eaZ5ih1ZbGmg23p8oOwyqfsv4B+mNgCMek5aTd/rOB
	YWe6kL+wMNUtphJB3DClYZLYobUucFB6gcC/fPAhHsrErjcVby8VkqjDS3wFnKJlhMj3h++Nj6H
	xeSV+sZW7ywUktB04hmVHgO8P4ni4jLhzC1ufkNreNnKJH1z+r7iOoSdV/hqDbpyg+P1ta0blPl
	q83hmIMA5fi4nRQ2ijv7F8iRaCD0cKWNiiNY5Z6YJhmbm94BWOzcKJ4XhBI6MHc+gk2e2FRk8B+
	EKtd5JgIw/HKrharcMQ0QGYqBXN8iLI62F4KFEwfgUpj6wv6+YzKdTDuqof43JZOHwuwwk6J2zA
	oUKgFPIumEg8IS0K+
X-Received: by 2002:a05:701a:cc8c:20b0:1b3:a8a3:c6de with SMTP id a92af1059eb24-1b8ebdf260emr638396c88.5.1797384479843;
        Tue, 15 Dec 2026 17:27:59 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:4190:c5e8:3057:f27a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b783dc76c5sm7240326c88.0.2026.12.15.17.27.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:27:59 -0800 (PST)
Date: Tue, 15 Dec 2026 17:27:56 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: weidongw@illinois.edu
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: spaceball - zero the driver state on allocation
Message-ID: <ayHpFS8-bTO5Gj0D@google.com>
References: <20261214-kbug-l2855-v1-1-4c683af63ae7@illinois.edu>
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
In-Reply-To: <20261214-kbug-l2855-v1-1-4c683af63ae7@illinois.edu>

On Mon, Dec 14, 2026 at 09:29:13PM -0600, Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> spaceball_connect() allocates struct spaceball with kmalloc_obj() and
> never sets idx or escape before serio_open() enables the receive
> handler. The first bytes received are then stored at data[idx++] with
> an uninitialized signed idx, which can write before the buffer.
> 
> Allocate the structure with kzalloc_obj() so both fields start at zero.
> 
> Found by a static analysis tool.
> 
> Fixes: 17dd3f0f7aa7 ("[PATCH] drivers/input/joystick: convert to dynamic input_dev allocation")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>

Applied, thank you.

-- 
Dmitry
