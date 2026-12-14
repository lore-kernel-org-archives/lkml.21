Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797225807;
	b=lKoc63JbQKDTQFFAEwbFLEX7HmQL6U+DakxyPAcdSO4KLTnJqDRNsqfUcp6uYiHpXg35
	 AFEtUIXGHexM9a85d0XaZsaljFBzSfRkh6SCpU246YgBtKy03x0e6Gomntb1jkqGMtsS/
	 Fh8EnxiL35hvr9KQ8Z4SgaOhzPDGKBipwTAHTg0NbhPexKzhqaZ0kDZMbS3Xer+x/DoLt
	 RSamaj7+7rAfvAouQHZU5me5mNL9Rl/MiME9kF6zM2lKYltTbRfBMC5rhLz1KS9wPF/F+
	 hdqts1VtyselYPTFqXi2lq9Y4UI6O43+bQfWS6CnmVyAFqGrf+J/+9w3q4Tul2VyuWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kbMlNoN7wf9uCjfqBIwqdpmLd/WQ3GCuYnKk+H/sgEc=;
	b=5mvlL5PfhEvsyoOZzxSnXHhocD7JkjxQAeoo9kDdHhlUxxm7xRnf0tdWDIBw5kUnF9Xi
	 mCEBEeFQDIhzV0tTt4NzTwSOU5Urn+yFJl66f+RYxMhcUzwPuuHhUKg1pSXsCtbKvZD7E
	 rn231eTCNHi5QzLiU9m68DzSontn8cQgeY+EUjlCr+7L23TVwyEiRVlyOXV16raK7JbFS
	 tYvbfKMYO5FLtr7ZC6YUGL2fru+xDaLvsLQHxaRyi1onuPb4GOsaLDO09SALPbEjuKJO5
	 +DsYLntpidU7pEDUUG6BekFdPqCNNNk1FF/geYgG36HYFGnzDI1RbAiBC4fy8rT99bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=J99VTVi1;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E33606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E33606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=J99VTVi1
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso1894487a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:23:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797225805; x=1797830605; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kbMlNoN7wf9uCjfqBIwqdpmLd/WQ3GCuYnKk+H/sgEc=;
        b=J99VTVi13dgJ4Qpz7Q0WNLfoyXEpNSViyar4by5Moz7f4CtyFTDwMUnapj1NduFcI7
         bss+TlbuJSeQp1rgOObTkrwz7TnJunH39vS0v3CJYAn1uHn9FBw4l/4+GbBZ5DsHnqVI
         jNeqtv3srdGtgq/ngjUFDKLB9BVag1+lGEGHC+iLC8jJ6hhoyMSe3yD2Gxcl9i21f9m3
         O8MuHEhDB6coOGuIfAVsAppHraf6RNA2sBEYD7BQO3XznrRhvpr6tvsDjTNuT+Ik5IDq
         M71ElNZa3IhRPcvom4zmCkJ8O9s2T6jTfB/6FLVSwA3GUMBwkvLgTn7PPr8FcGXmfgl9
         8Abw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797225805; x=1797830605;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kbMlNoN7wf9uCjfqBIwqdpmLd/WQ3GCuYnKk+H/sgEc=;
        b=iws1ubNTTDsIPzfeZRQA4JuoAYFC1ZelW7S+XKu/8hF8++iaSY7xYmd2NX/PcVadKZ
         G/PdRdxbJvBBUyUantZd1BP7y4cOIAGLj8sIOe4yBhSDDIBFXfb1Dpn/C+o14QOBnByd
         2zz2lgz5hD19PNo1bVEVxUR0dOeNEbO1hef5qwRTQaj1RluK7bWWP/Iwv59CUkXu0EqM
         DvyV585Uc8XBelEw/DIo9zvdh181vJ870JzBKqYre10yi/Ii/AmM7OnyKZZNpomGGj4/
         9Yn5jZk3AlRxUZindsxNDKjnQU1myOu3bMcPHu84jsiuVtk06IFR5HCr0r4j+Y9YNaAZ
         A1SQ==
X-Forwarded-Encrypted: i=1; AL+hErHEk29gB5jrWBrdVKRuvKYZjbn7sTw7i5SO+g4A5jaNlG5KZdv6vx6gRmpFOr333IQcTDhOcmVEGmTqmQ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtPmDtmC5nvpjabZVkkJu9Dcl9bl0AJoFuzBARVfiXG2YlofNc
	dAy7siV0hya2qawXnXe6ACO4ga/RsWYdQ9dQINJLbRAX5V05L+tyoeADxGeQHucrp12muff9Hd6
	NjuRRk0w=
X-Gm-Gg: AZFdTZeHNt9jMVt/eECMwmoQFKmTN0vAjY1Rtncb4HZWbYaczrzYY029quZmx6W9Cs4
	tx3vyhYyqFCKS1kNu3U3YKuaghlQ1ElD+kRm4eW/W2bBsvLB0YrGM8Etoei4TH0YohdPsNDmx1u
	Y8a5gjYhyTCdeBLvPC/RINoFRFNK9OXG8yaiuCL8yHr9mzWUfHMQQYIof9aJT+8fda5rZ+XZSSt
	Z2r7fQ9XaXZetgaqq2OpYI7EIC2mLe2uRIJb+bXtDuxLA1QNXi7IFL0NHdcghgRQ7hbMPBZJaWe
	itg0C4o8/sA178F0Vy1RftUt1sei0/X8J+m/iYKK7PnBIypm1iM3znXxC7mbqI6FqBGe/tB1UuR
	Dh4QC5OQsV0aRrl6prM6gWBg4gohTMYSJavGKOzh+rPR0OWaibnn6mINqAWBZg3qGisoV/PJQ1O
	nVsrcKtAh5Pnp0Z+Vmh8MU7lSy0LJUfCtYUA4bNNGuD3SI9dMut3UaGQfwlPyJzjRyazPALB/vX
	ABdY8Ifc9d7mB/4itBvtMNfhCzxGvNER4vY8sG+CLrEG1PmhbeDnSYgooIIFnpFwO8ebRBRBReV
	vNg064QnOIAbBr8qww+tIV1E7BwBpA==
X-Received: by 2002:a17:90b:1cc7:b0:3b8:b73b:732e with SMTP id 98e67ed59e1d1-3b8ea0260a9mr4513753a91.51.1797225805198;
        Sun, 13 Dec 2026 21:23:25 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf508c5dsm15033803a91.15.2026.12.13.21.23.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:23:24 -0800 (PST)
Date: Mon, 14 Dec 2026 10:53:21 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Yuho Choi <oss.patchbox@gmail.com>
Cc: "Enrico Weigelt, metux IT consult" <info@metux.net>,
	Viresh Kumar <vireshk@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org,
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] gpio: virtio: use the virtqueue passed to the event
 callback
Message-ID: <ax99SVob0x2cpCBE@vireshk-B250M-D3H>
References: <20261213063656.1523948-2-oss.patchbox@gmail.com>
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
In-Reply-To: <20261213063656.1523948-2-oss.patchbox@gmail.com>

On 13-12-26, 06:36, Yuho Choi wrote:
> virtio_gpio_event_vq() takes the virtqueue from vgpio->event_vq, which
> virtio_gpio_alloc_vqs() sets only after virtio_find_vqs() returns, while
> vdev->priv is already set.  A device that sends a used notification that
> early (the spec forbids it before DRIVER_OK) makes the callback pass NULL
> to virtqueue_get_buf() and crash the guest.
> 
> Use the virtqueue the callback is given, as virtio_gpio_request_vq() does.
> 
> Fixes: eff5cdd745a6 ("gpio: virtio: Add IRQ support")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
