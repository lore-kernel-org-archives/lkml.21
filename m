Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488778;
	b=NmxSOjXeaMlQAjeNaLqRuEw7SpeTKZtTSfdpqbqoVt/uHbv5VwdNYspuxhVddru0ss6i
	 PjUU35OwmaMmQePC1ZPzvMlQzEWT/yiFHvZsBRkXfASDqH1Idu6NLpxjWApWzPs61gdfv
	 xx/kPUPF3F2T4PjBDMmVsHAv+T2fb00wGXSNRH1qXAoK2KiM8dS1LlgKttFYBPfmTgZfo
	 sqZjcLpwrV97mppd55J6tndXXyicUat4tFd/HbGrHPmm641cVb4pjNvulWvpBN6cvS3YR
	 dg7okC1HIZJ7fYpABrG1XZQ4Fr8vK20kR0HgRt6P9fPinuv1e0ZQiEVyMChcsqWHJRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PS3j7Co6nfQmGAwscNSf+pieTsmpKrpPEQ9a/6VPzYU=;
	b=ukL7F/T0VHlxT6qWYqS5KAdjR+aqLizM9RZuHZpVHX27Zj4LuSWCCTvNZuYJNfkSkAug
	 RpPHxJJacdN8ck4e9PVG4DR2oGx285I0X+hbvuvczCqwkAEsXsMA2YXehEVF62sYDt6l+
	 cRsAF/17J2nNUuyON/c+UIC8CwrYv19sQKRnFRuBbbJNbWxH8OIZy6rggGHDFpWZFJQ7O
	 xYBz7MBGL7f+tM7jZ48SriwM8RzfNjYxFK3hSWzb2ZoQ9em2SddCiEqau4piwbXO2u75U
	 ASoWgnSnKqRCRc+87xE36qqKcuXbU6Nj0lWvhTKIZSP7k3s8bo+S7mOlPkU5JW1ZZIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PeMPIaXV;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A690606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A690606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PeMPIaXV
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b959916493so46177a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797488777; x=1798093577; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PS3j7Co6nfQmGAwscNSf+pieTsmpKrpPEQ9a/6VPzYU=;
        b=PeMPIaXVmmeIshxq7CR8MHyjPS3/G+r0HOn81kKvxNPXrXWZZrTDiTEaKsnuKeQhgs
         EVFu0xW8Vc18IzEo9eiFzofk5s2hTHyzy7UM6Ib7NePxfdvHHbeqpEJo2DNnhw3jWafi
         nrlIKXmrN4tGBsPZK/ttla+nJnBBWKLmIoCeZjfsSkvdy5hAuA4aNfV5By9EztuxP+jc
         vgRi2vYFpvYRuHtj2C1TmznvMOaVoc7SJ1WGfreYw8A9D4I4nRpyDVrt79T9gJzn3Z/+
         55xPi1eiw/SFIFmiDCU941953TOwjT8vRn5dI70LxCi5hJcOs+28KVuVu3um9+kUwvJQ
         g/8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488777; x=1798093577;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PS3j7Co6nfQmGAwscNSf+pieTsmpKrpPEQ9a/6VPzYU=;
        b=JJv8/wZBdgGB3BIWXpYGhukjwItbLfyeVjvfXJ6ZZ32eTm39Kk0rxrXx/IfGsJ579d
         7SR6yP6DLonHlpwUAUQAmPNSS9SH7Vj9IG0b4Qbe6r1EgyGSu46A/9whJ8Jumod1s64H
         O1uBozIt7UsenQf2DV9dymHYaAxyHhMALPnWxON8In2DHkj0VYc7h6LQvMoFQ96AnO2o
         BcAuFdEiK2tAKegMWMdvgRKIA9DzE/dcuf0bb9q73vAG+0LjgXd8qMcHILbS1HQcQgoD
         m1u+MdB/NXDqVF7ivUBJ4cx+utAUSUMjlsfhNlm6eXSkhiT7MnB2w1NcDfYorqBOpRh4
         c5ng==
X-Forwarded-Encrypted: i=1; AL+hErFvlyV8/NIYC0x2y1iVfqIF0GIn1H4/1kdS3QhrL6zW/1+El1e1VYIFObV+YI+fOcxVxrA73Crs1XXZAKk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5O7Z26s/TS2MMQur7mkuAbZncC9jVXxUZ2waP//5hbZ7s/XMs
	l17p3aZuwBT011wSCj53okF+1MCjVTX2UnrGI58IZ1YYXmwdwcc61ASWD/oXr08AuErGTA==
X-Gm-Gg: AZFdTZcCJnyFJmYPW3nrx6+3dc/hchOENe8lnVJYJlrB0LeafNdHy3QYjP3EXYaU7QE
	+HyAZZqOCsjsUN1z21vxaTAMM/PuMS8Y3sVkDydMqMy0dzXtZYAv+YZud37I0A7XTzR3MzQ048w
	pwB9aSq3YvjTyVOS1tnT7FYS2FCYxX6SkH/yCEpczanSSwSv1HPsVjW0uU9z7WpAvXLVDEJwlAF
	+zSqqujFhzjziCnpXdXew2rLCACZ5AL8d0uJOpoQKE0Bj74+kWYz7D7boCJP7XLIe695lJNa/q9
	cmrbNC5ymmUdYyjxXza7xoaNu/x4lQcJDhwB3CXOuOhZz6qlzI/2L1qjhQhVqpwmXvBsbt6d6mx
	3mI8Y8fra/DHAFEBcG4Fhu0eu/y8oUhX5Mcz27BPXEuLIFG6RpM9t/q6P2sZzghK8vhslAV4Fj3
	b6fkeKChneuTWQWMkn260c93ahOlA7pr1LFzpUr9TNSQZm3khdckpowgzqVdtxG4kW+t9RhOzbR
	mV+53V8+TbRgLO5lRXQra+t+EhqdHLUKAs3AaPneAbK0+5k+Ezv0vgzH/Om0Hk5+rNhQeGbbFEY
	kLx5aZrqAjWut9Auh/JBnmW3BpyEsrH1XEbSA5J2V0wUJZc6qW4Cog==
X-Received: by 2002:a17:90b:1642:b0:3b5:dd3e:8fc8 with SMTP id 98e67ed59e1d1-3b96f197969mr1096148a91.0.1797488777174;
        Wed, 16 Dec 2026 22:26:17 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b07:b1e0::a60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94580ca11sm5400686a91.0.2026.12.16.22.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:26:16 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: devnull+armandas.kvietkus.proton.me@kernel.org
Cc: armandas.kvietkus@proton.me,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dmitry.torokhov@gmail.com,
	griffin.kroah@fairphone.com,
	krzk+dt@kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	robh@kernel.org,
	u.kleine-koenig@baylibre.com,
	Jianfeng Liu <liujianfeng1994@gmail.com>
Subject: Re: [PATCH v3 2/2] Input: aw8697 - Add Awinic AW8697 haptics driver
Date: Thu, 17 Dec 2026 14:26:02 +0800
Message-ID: <20261217062602.138576-1-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261013-mainlining-v3-2-fca981f62b57@proton.me>
References: <20261013-mainlining-v3-2-fca981f62b57@proton.me>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Armandas,

On Tue, 13 Oct 2026 16:42:46 +0200, Armandas wrote:
>Add a driver for the Awinic AW8697 LRA haptic driver IC. It supports
>FF_RUMBLE and calibrates the LRA resonance at probe.
>
>Based on the aw86927 driver.
>
>Tested on a Xiaomi POCO F3.
>
>Signed-off-by: Armandas Kvietkus <armandas.kvietkus@proton.me>

Thank you for this driver. I have tested on my OnePlus 8T and it just
works!

Tested-by: Jianfeng Liu <liujianfeng1994@gmail.com>

Best regards,
Jianfeng
