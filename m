Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796931937;
	b=l0qxA5f/YA4RX4B0ho/e+gX497yvEXHco0sARdyLZbpjktC0mq7ykq2LBQjhilu6+EX+
	 HeMaqS8rrcjQSoUxidHiSCf4VtgsGukXIrA/SstdmP+mZfkCHIyirjG04CSRCBi/Lju/X
	 xFdjIx3RFiTy1qYfG2e0hEkfUyvTXN4UHdqKvafiPJyD9Spd+0/Pk0FroHaxZr44+2lZj
	 fgqEWK+0fYmUroBWy3mArnRUn1kGDXdI9sGVzm3QGKy5Q6muXEjNUw+wTVfh9K992H1kN
	 JCJXBzrBx73V2p5vk1UpPluCq81BYZWnnq8oTVxolvzrEZubJMDnscXdkr+w7VwMPNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CwqChqGmX6sQ2neILRWqN3Ppf9jeZEg45glfZqZ0GJs=;
	b=UDhafZnXmRYT8L7kDCLaWqjvPvzrvuqS3eYFocv/zVLx4aR77biOvFpB+f1IQWkWdZAe
	 lJVMjgp561rtlDJLiqRdEoRLx9mM5DcCNrjl+GDzgnYJdMcnxPv7k/D0E8lRPaodQstLe
	 4NjYxTXXbqTHaARcJ3AQjRchz2TJvTFg3+G4duajVrc5EoBMZuX8+5+YIZltgCDMLrl9Y
	 ZM8RG8IX5OgfoDPmSZFLuFVvTdFNM8WigfnnAWbPyMNQqPl2g8SSN4/+xlho4OsZSmQfa
	 w4mfRs37IEgHq5LhS4ggNiR/68Ciq78KkicX/7ZeKDS0Fa8L1Xk+F2IXrLsLm7SYnNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PrGscAo8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C669606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C669606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PrGscAo8
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387486ad5abso210831eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:45:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796931937; cv=none;
        d=google.com; s=arc-20260327;
        b=qNDaNUCRk/I2QEXtecCkfW0VlgOKmLna9XnBuIM11sM7IQ78m5De6i5IJ74SqM1i63
         g9eK/0wlDLXMcuKiz/kw/9EfacFUAbVMRZ5ZJaCPyqE7hjBuWgbhZ9BsYfqIhd891Cfe
         xMYMmCa1oaOoYDiScFCJ/ul2pRPGoBBU9cHQAR8NIz6RuvuxOzi+YMYBbdLxja1sPj0T
         z+/bmpeXXc6IqQFMujcJrkajwjR/D2qb1hvTvzVYBdxqbNqg2Oj9Iqi1zVUXEP8s0drn
         nZOFuGBl7F7JCsaEIQyLBpqdJ8s5PPNvDDF15L3TzzKl1WN4vkQahifZW75FVpnvi+va
         RHKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CwqChqGmX6sQ2neILRWqN3Ppf9jeZEg45glfZqZ0GJs=;
        fh=mjw9hqL0V5y7irWLNuaAzCvUFNFXf2i0idzdCcSvsK8=;
        b=IWEkZU/LVRbaVoHQHziuC+klRXdLLXvU5oMG1c/rGvt4uEQZD9rulJ/iqElWNTZxZH
         0TcHzJYjQwcj35mLSdMWUuoh8tunnYhoEdPWgFZ5a1UK40lLvJ2w+22THFCKy4TBNQ8w
         ULiHopibqb+cG7EXVqIOfq+eB3ijeNUobMMxPY7B12eUAUkN6NHG9rxDQYXD54IBboiP
         fuVG7gnL+2dwBfOFoWSiHKsmOXCSRS6Ji3lP9hFHayDGX5amgq1qdaaixjH54wc1w7x3
         jV6zoLTWse5y1pxzL0Pke85cA0rdgXN7HR0Q7HWuyFWPGy0/ECm68rm0AauvebOFs/kB
         tduA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931937; x=1797536737; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CwqChqGmX6sQ2neILRWqN3Ppf9jeZEg45glfZqZ0GJs=;
        b=PrGscAo8V7n130PSejJMp/pNNCLvWitN1mFhDW4IHc2Otnyvjgl/lMN7QWM8Gt5fQZ
         6n/5jWNvw3BzkwF4im8pVyljjNJQQevsGK4R+YARFg+y1RaxtuF1eQtssLRLaZ3eRAn5
         MsjFIC39PgAiBsP8SOqPV9we4soWfNHnRc4E0fkI0d+Vteu1MZU58G4VoU/FIX/BSNt/
         ACkokYEVKBP+Ge+L3mDb1MSYpUz6V9mLbUP0n8L++77VYpUFYiO88Y+8PdQ6TYh1EFev
         /D9CPwOUtHTQABvN7rTZ+OlVfOPZRt10qia8YiXL7/BBSERgdXFaCG7tYdtkIbPqKIvD
         ZKfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931937; x=1797536737;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CwqChqGmX6sQ2neILRWqN3Ppf9jeZEg45glfZqZ0GJs=;
        b=XYp3P4CnaU2ld94XrztpEsDfpaK98sD7795iNlZQBYWeR/2cybMDRL1ULZ0+ariokh
         SEQkd9zRccRuL1WicHhOGaI7K1oMjBTeKTQKMjDWC9WnKqUEIwMg9sUYeiSqV89xDuHZ
         lfo5/Cyf1KsS5KHJx/dQ75fGHPIeIINKuHGYaL/nRbgzLau+eibEKc0iO4u+b/jsY9Tg
         UiS8Y2yAG+vRBhenmWheWo4g5kYQYb/XmGLFTSZTbWpZn2xQ908iAKWIqqb+vO0RvJKJ
         4YWm0/JGY5FR4QgLMvSXK7YjI+6iPP750xtY0FU0a8EcNiw9YcEo796uvEe1ERcE3zQs
         NhMg==
X-Forwarded-Encrypted: i=1; AL+hErHyZvMC+/X+PBLK6Lxxt14trymEwSQD6SEKX5gqSBbptTnUpc2BbdfE7y2MrnCHGy4XoUZO5sx/3A8JOAI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF190Wx92HbCD+rWDf6PrsXAJ6MZhAlk15/BwRvQdXwSG+dUjGh
	ykwxwc94NoIqq/VrCNNZ8S8BiwJXn3xJc+2RGKes6nHxqZWsrxDMv/keF9sHW8bO4axpryKN1tr
	5Lmcke/EC2q0L3iffLSZg/lDc8Ewb7W4=
X-Gm-Gg: AZFdTZfTVv+A0RxcQq9MON4kU+ppnN3sqzjQq3GzdOJIwjMa7rGBhCa1hNBsdAq+aOH
	S1KftLDpxQFtHisss6DEyRWmy7CXD2N/j/gvOk6XTL7BYtbLv0Ohz6RODsU6bhckoOTkLQXYoZT
	VnV17crUDCOHVFA2MLfC4A9+WEys298LaP0mMrQFqr5JuH+8n23U8Ht6VV6TSkSQ/JoV1PUVbsO
	aCumGuichmwdl63mcnHHwp4hd9CxBJOxWbUIXvVRZY3j8n2uX2rOVwWqWnkV53eeczczE7GaXDv
	0C5une7GfQiFqiUN3c31zgt0gmIUGcHmYhiiaWiZqUqV2fJwkuGvMfMSLwhY8cR7tlgq8TFHspD
	RE0shDdqLYjgPTa8RPLGJ7KOPxc79FHatCbtDKVP5rAGf3fUWimdRPf8xPhaUvTUhAevNwg==
X-Received: by 2002:a05:7300:30cb:b0:376:b957:bfb with SMTP id
 5a478bee46e88-389e3652c26mr160165eec.17.1796931936334; Thu, 10 Dec 2026
 11:45:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-etnaviv-rpm-reset-v2-1-fb986c0c611a@baylibre.com>
In-Reply-To: <20261208-etnaviv-rpm-reset-v2-1-fb986c0c611a@baylibre.com>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Thu, 10 Dec 2026 20:45:24 +0100
X-Gm-Features: Aa3M54pmlEzY9Ozy2XJ1DcfTd5k0au-QpyWDYbu-eU8HJs9burkz7ok9ZLJNAnk
Message-ID: <CAH9NwWcdq0=ra=D13Y9Br4nKSYMi4EENqy5w=LcUVYXkCp5kQw@mail.gmail.com>
Subject: Re: [PATCH v2] drm/etnaviv: hold the core in reset while runtime suspended
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Lucas Stach <l.stach@pengutronix.de>, Russell King <linux+etnaviv@armlinux.org.uk>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Simon Lenain <simon.lenain@thalesgroup.com>, 
	LECOINTRE Philippe <philippe.lecointre@thalesgroup.com>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
	etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, Kevin Hilman <khilman@baylibre.com>
Content-Type: text/plain; charset="UTF-8"

Hi


>
> The reset is asserted at probe and released once, in etnaviv_gpu_init(),
> and is never asserted again. Runtime suspend only stops the clocks, and the
> power domain may then cut power to the core. On the next runtime resume,
> the domain powers the core up again while the reset is still deasserted.
>
> On the Amlogic A311D NPU, the power domain lifts isolation on a core that
> is out of reset, which locks up the SoC on the first runtime resume after
> a runtime suspend. Toggling the reset again solves the problem.
>
> From an existing comment in the driver, the reset must be deasserted with
> the clock running, so handle it together with the clocks. This way the
> reset is properly handled whether or not CONFIG_PM is enabled.
>
> Fixes: 6bde14ba5f7e ("drm/etnaviv: add optional reset support")
> Tested-by: Kevin Hilman <khilman@baylibre.com>
> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>

Reviewed-by: Christian Gmeiner <cgmeiner@igalia.com>

-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
