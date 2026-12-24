Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155632;
	b=TiAZGmL+oQx9kxaK1/yHWFu6+8EIdP3jIBmGL9iQII21KMN9t75LGI78GLipGWYkr5fA
	 FXag0QF6Kwmc4a3p9948/m0jwSYLLngFJakSTff9qTjiw5jczlS9YjAjKWBcsbwz20DTQ
	 KmzyyD1JCofO5OZdgdr7GLPwfwgWfVwm+CvgV59XEwqzePi1QltYlDdBOyLcT40jTFNTH
	 hN6acvWfJRPrC6Rr+If7i2DgnU6xkvxWr3+8l4q+G0w6omhGuLEUUlr3wgWAMTeQAGSnS
	 62UiTM8h7BrQ6gu3ekiaLJLkzIgZdxJphVCyvUuVTYsvu9LCnljYC4rb6igvugUgLow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fKEkbyGRCch+84ubp/G5ZXaAL+/FashvBPTLRIwYnvo=;
	b=guGeEBCCS//DMVMGOPzv94vNlXQiqOuJB0it1pPaOurd6jDsNJXWb2DJtC2oNuiDPaJw
	 hbbpAkPj8otKhPuKggJgy92sYGCckgLzngd2fJYYMiFMsyK9qLm2l4OxfpnVaWQ1JU2GW
	 1vk1whg98L8DofpfWLNNfQ3pd+ZhxHQ3bcaQCsekKQvzu0qQ+Q9VxaJQUKcINIomQ2ypn
	 p5Na0qeb1d/Ap/Mvh7DrKyKpEaF5WpgHbrImW7/ZuVODi8FE0x5/cDFNlIL4keGClofjW
	 qzGxNPW8U5NpNsvnvQvNMWAE0SXW90ZatgGTwM2zQg8ZpO2RD8nuHcFclQ37MCmwq1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hgm6Z5mI;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BAEB606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BAEB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hgm6Z5mI
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5602618c178so30911011cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798155631; x=1798760431; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fKEkbyGRCch+84ubp/G5ZXaAL+/FashvBPTLRIwYnvo=;
        b=Hgm6Z5mIvhf5YrHrWy0LrS2yeNGB9DydFDK+jUJ7YYE4UtBkJ1HlzjyyhfxMRlS5Sm
         H+uDreJlb5Jo3r2swXsL8/lcNF8inOG5KZ4cf0Nw+UKmw42QfQhsf6R+/DXdrhgWq7W6
         StIMMR5bV2y3GzDCz3XqPhsl+vSSzxpp93vLB1EW9CwxZiWt4t4bDCInZ4iTWodUuZcL
         VHW0XoNo9jKtHNBl4QvMUwTsXUEKkEtW5IDmvnDkNS/35KZFf67GR3f57FXRQAE8ZlHZ
         mitz+w+jXvb9fUTiTTXxaGq8MDZst/lLw6MXjVfOoHaZMsRY7SBDWP9gZJO2ZzmeJIRw
         pugQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798155631; x=1798760431;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fKEkbyGRCch+84ubp/G5ZXaAL+/FashvBPTLRIwYnvo=;
        b=DHjZzNi1Vs1HTBiw0qAt7Xwm2akJDW2/HCwhecwwrqf7dc6Xr09LNG913gz2MJG29q
         aUPfWx6RkLWXfukHRHcwe7dhq2oqaskwV0Gk4OkCqVu2Pe6d7+qg91+qwjiCjUSpnLDb
         gd+QF1zRVWE7YsgniFoz/f+ex5USbSmiPiASZmCybZqqEJWmMswsp2sv1n7i7K+6Zmcs
         dPaUTvF5eplmKZTnVk8hH6j4WVVsQQ/YWdFbseVCdsn0ucIrWfPiteVZ48nPA7afrkJi
         oZVEbB4I/Hzpq8C5DITwWzU9sL6fN7TrWpwEwuqgXw0c92Whw6ZlbeJecRUkdxUiAvgs
         c8Gg==
X-Forwarded-Encrypted: i=1; AL+hErGBlQ58rbKvxeAqqFiav16tHcinMBBfYMO0kW1KBd9O45XP06yXvsAojiWqJ1VSgW53XNZCmoOFSiiTX74=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHrWNEY6IVToKsrXOCfErU6F3iyH3omwHt6itLhwxJgFaRXxPA
	Pe3MeOZCjvCMwVhSjKRkU3flZhGAdAWU9Be+L8qvE12HTsJN6TQYXJdj
X-Gm-Gg: AZFdTZcR9NDD/AwMf8EfSulVJuKzH0tCBbF44cmh0zfNYUDO3gUvuELe8Pb3/h87JWX
	NeLhqYeJKZOEDfI80a4g47K5Yj5q17vMYfnWbS6wfVY9cCki8L8dvTRi1Jh37muCM+TNZ1TUoiB
	oWZoMS21I7vsyS78B+8Ppq0jZfRDjlcTaTl+LHTiyZpXWZZe03PWBw09zkfl/f63sWyLgSyRGz5
	irzCNeKhaSIQdV31/Txdb7fu95d86dqzqgI42ZTMQYVLCDOewvGMEsDgwzqgIYFyI1SSQb4h+oW
	I1osnoiY8MOJUAiURvFugx+8/bmwYu9oo7dr6eE4HfZq8DVzRkZ71OedccU3YXKe9J3SEP89tXz
	vF8ZMy7uWfVuOadQfbQF37Vl4Tia/0otZjtV4rKsh+47i0e2gyYup1M4nVFPWZQGYk32cwyhlN6
	fR090rM/TTHRb7Hpl5DpyU9/aDQf88Hc0g/k9l/9ExQGnA5BE4DrIRvREQnJHIs3TED+vRB4sM2
	8wChwB9qzCJ/l8mbbbElL7rpYS7dW0nURgg9+ZkhZFuXve6rog+InQPdxhKFJ+HOTI/PpdlbHwM
	NEGVMrrRPtpAu34KXcoD8Q3xX9ndh+O8GiRScjKNPzIBxlifpspvdU+7TmPlQwW/l/sYAw2O46e
	QlnY=
X-Received: by 2002:a05:622a:8d0e:b0:560:70f5:c458 with SMTP id d75a77b69052e-5608f544875mr141663231cf.73.1798155631333;
        Thu, 24 Dec 2026 15:40:31 -0800 (PST)
Received: from localhost ([72.53.202.194])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a42bb6csm151184141cf.0.2026.12.24.15.40.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:40:30 -0800 (PST)
Date: Thu, 24 Dec 2026 18:43:04 -0500
From: Felix Huang <akafelixab@gmail.com>
To: Abd-Alrhman Masalkhi <abd.masalkhi@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org, kernel test robot <lkp@intel.com>
Subject: Re: [PATCH] nvmem: m24lr: fix big-endian register value reading
Message-ID: <ay2s-sV3gmlusqsx@fe-arch-pc.localdomain>
References: <20261224-m24lr-endian-fix-v1-1-2451ddd31dd9@gmail.com>
 <m2mrpuxsnr.fsf@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <m2mrpuxsnr.fsf@gmail.com>

On Thu, Dec 24, 2026 at 10:42:00PM +0100, Abd-Alrhman Masalkhi wrote:

> I think it would be simpler to remove the switch and use
> le64_to_cpu(input) for all the sizes. And regarding size validation,
> please check reg_size before calling m24lr_read(). It must be a power
> of 2 and not greater than 8.

Sounds good, I'll update this in v2.

Thanks,
Felix
