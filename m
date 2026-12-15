Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358960;
	b=qR6AET9XbmGXBmUnltv1847z1+qOYBgafxVfMMEVOEyrjrwVnroS7i4Vqhl/FdLhtlal
	 4e8iEyz6EM6CMYFb7Ln/7YayweD4daxkn7kwv1HRd22D/FUO7y8A+tmzlR7otWEhSEeFC
	 AyHdlfTjA9ZCmJ7nC2BT0CFTdFzJ1gSEQvrc1WUwirYm9b1FDIqSLFSOn7OZOAGbAqkcc
	 ymf++o4MUV9OroNSfn3noB5KVJ25zj8xyQX5krhZgr2az8qV6VKozdao2VUw4TW25hbua
	 HxuMw5b0oVxj+mUxDzdlM5Xy7+xh6R4e5fw0Fy3Q/iAUVrF+LR6befqDI+E62mL6JIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=++pOdyNK6o6PkUXlKvUY+VLhTE+ReDdcyeHR5b213WM=;
	b=ryAEdPab7CqaOAGVF+XB718Vx8T/3ETO/jHvMCuMWmOHq7sOz9H1tQaiwvdnTtRneire
	 05C/yIvfYh/8VDCYL23ThTzJBfng9bDIwVY2D2htu2GU/0uMb12PIrsg0MMtWtIYIDfCV
	 uG0m8p4C5FS3X+GdvBYiBFmohTSSCK8FtwshK4ZsNVxhuaVb7/OuvVkrQoTrZCMizWj3R
	 +N1ICc3EY9sPg3ni0XUyPy08D0s9dKoeVlAQ3OW2+1pxx/Qz2fOo6xMVrFZbcR+E7/TVQ
	 LB/iQe03AbHnQnvOsrV+U2hXfiNDEzz6Ou20btUlP75KkFlXmfmqirfUEfHe6VGgltQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YmBZQ7xk;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A566D606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A566D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YmBZQ7xk
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71b45386310so734017eaf.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:22:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797358958; x=1797963758; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=++pOdyNK6o6PkUXlKvUY+VLhTE+ReDdcyeHR5b213WM=;
        b=YmBZQ7xkPCSh6lxelWloQ1iwUGz+CVMrdNZ8XuZ7DYyfIabHU+s5YRNEjJoLvY+Qcp
         jt/AAu1cvibODg6KRALX/DUFqt7HEqJEmueV2/xCnoHo9vxE0mbfNoZwObNhnkTgjIX0
         ENxRQ8AruwogdozEmY/7WvaPGL1Xwdr42oXXpeCspfkSQ+fDlruAeJl2rgjzgB9GXkW6
         PB0k9B8yXQhyOA5oBHFfKLdKHfjTjVW3D9+nGBBNoWyaIAmtsU9wwC527x/g54NHUpDo
         NN0yNH9E49xLl2Zjd8ngTLmlruMpFLQJKUlV8i6G10nDamND61cCDIWI9+GsJLiGDNRV
         UAYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358958; x=1797963758;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=++pOdyNK6o6PkUXlKvUY+VLhTE+ReDdcyeHR5b213WM=;
        b=Sna8aPeZ0cEqaeCZRCHfZX/2C68iZH1fkg7vwooX/r5GuzlkYr9v45GxEl4Qruncd3
         nmOO4JpS7cNlbw12YoESDR/W8/Kbi7j2s4Itc29CJr4P3WDK91PNM+1Aw1fPicatpn3X
         lO7eHFOMPAPqRPGOpFqR++Jh3moSP6XUwnrrU3JIwwM5MrWvPmDeEec6Ww9wiQ+zG73k
         D83QLwZQBpjlIPF9IptAEQGx+IdtxBOgOcXT/X4g6UsRRDFmLAVPiakEYtkpkFXOpja4
         Y3c+DoCO0xiy8sHE/sPhNe2uov0isnqwzilNLM4K0dgDcXavzbjrrOE0ex52LOxmPjSq
         9jKw==
X-Forwarded-Encrypted: i=1; AL+hErF4ZoWbH2OiirAMCr4+DaueOewUdyLDn7bNIa8FwlX2GCqGYzfrNkm9Fjj9RCsB7GJ6/+REWlAPzCVEwnI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPgoc3ASs8ejGk67iiyXbqmSBTUdTyaup7BexEs8K6wg4jyXnL
	Uc4Gq+E+Zy72haDykm6RkDHQYPV0hZ4YJd/syfXxceAvqLpSbR6DNCTvMZ6xOqR40FU=
X-Gm-Gg: AZFdTZd0duohiU4ldVuMwCIUJoX2x2NQf/sWnoElL2nkTZQjxCBKWnltkCZq5t+2fTT
	G6+0GjTwxY4mbQF0EQlnW/dg6RQj6mFMdlDLmHh3zCnnSlfte9TA2baKHs3pvuTDrmcWs5tJNh+
	wbl91N3zVze3+FXjp58fu8JMimZNJeALcmLAd9A3vQtQtbkrdurPbJUsCDsbrMDNEvwhuE8Pesq
	703kwk9HcnpzI+/2Qk8Mv3Q6vB9AeWdSdEwkX5MRyqCn4mmM40BtaMmT3JyY+YHsH+ebFNtxaPY
	vJnhGSvXhyLpYI8LVT2gxTtb4hCVWoLUh+QPog5F9vrepmClUiWlYifDR9ZKtE0Dj3RS50RJlRb
	INu1wiR9tqXIkziWoaV+VFRGVK4FNPNWyfIxBySsK/aMoWW8HFWdyYsd7M/8iZz54UrDaAf8Fdd
	RpBoDhJvl5oHRQhLsx2CoHY0k4bItbW0cRiXhurHsmeb5fgfXIUHigEydJD6RY/KbRjbldBKXh4
	FnyeVgamRULAb/ZXHG/nJOyCj0nNSUeXcharJiolD3WsFQP8qVf7zGkjeuRARQvP0ro3VyfbAwH
	GYxECvcJkgTnnpYLW5iALdiHRWU59lL7CB70Ri2NKZ/P0mS+Osg0/kYaBOmNcfCELwpaSb82bGq
	yX9SCy0qp5OCd50VtBkKPeyfeRBeOonVrDW9j9H8ZTjw4dZ4=
X-Received: by 2002:a05:6820:994:b0:71b:d03a:10c5 with SMTP id 006d021491bc7-71c623f5850mr10537289eaf.56.1797358958510;
        Tue, 15 Dec 2026 10:22:38 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596200ed8sm2694094a34.24.2026.12.15.10.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:22:37 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261207063659.2460527-1-hang.zhengyang1010@gmail.com>
References: <20261207063659.2460527-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH] io_uring/net: cap a non-bundle multishot recv per
 invocation
Message-Id: <179735895736.100950.10263337455274209007.b4-ty@b4>
Date: Tue, 15 Dec 2026 11:22:37 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Mon, 07 Dec 2026 06:36:59 +0000, Hang Zhengyang wrote:
> A non-zero sqe->len caps how much a multishot IORING_OP_RECV receives
> per invocation, but only the bundle path sets IORING_RECV_MSHOT_CAP to
> requeue the request once the cap is reached. Without bundles, the
> request keeps retrying while the socket has data, up to
> MULTISHOT_MAX_RETRY times. With sqe->len 1024, 4096-byte buffers and
> four TCP sockets with data queued, each socket gets 33792 bytes in a
> row before the next one gets any.
> 
> [...]

Applied, thanks!

[1/1] io_uring/net: cap a non-bundle multishot recv per invocation
      commit: 0e4a3a67f86447fe52836c36ed3f5917f81a1780

Best regards,
-- 
Jens Axboe



