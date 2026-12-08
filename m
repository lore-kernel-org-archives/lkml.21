Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763834;
	b=x6B9XzKgN4c709MCvn4V0euzBplIsLKdKRMHYZSEqI5nSTm4eEDrzreWIWzigOqJKlMI
	 Ji/7ve7vStCKs64xnZFEwNWlbbejqvSxhPLtUlY14Pgc+1fqOhqZdYUzm/HbcGhi32weo
	 Ph2LUkN2cNk0jd1H7M2fNJbbsUDyC10WVtOGW0evCAcDHHBh8L6GPpx5qtfsEjoA8ZPa2
	 RXFtvgXWvigPtHN3/DnLrtGc94aZEGIj0bd2/pxOse0blPIrUxmajaIRzJI2vQtFyKvB1
	 IiePJ6k/XJ+htAS6Kfxn5KP52MmUvaTZowbsN6ep3UKWWUai9gUZJiL/MIl3rwijbBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CmrPZKhPA3bsXxW4/WuQH8rwTAzPRA5D9dK/K/6c7Bk=;
	b=vjmfJ9GTt9ljrfuKfd2d03J3kb9YG0CrTXjVfMecM8JkaWaQfZca7b9bIo05DNqX+ot4
	 dlVIo79Wc+Ovx1m1764lVIM8jCzA3sPiyApid91Chme84labYPrbe/rDaD7rtAQlYnoaU
	 V94jbuY349QYOwE3MlfEYnDShPJ9R//fij+NPPlWDFBwO7o+gfDdzLQqc8DJ5xAHOmci8
	 UtSbDodCO2gUq6j7GlxmYGvN+BbCaVE08gi7v5YLu69xBkzmgXDNhyaETu8SFRCbekxmi
	 QN07ajU8toropAz8FZF4ItFraS1X+5TXLlmmWSxQFFMXMzT0ovwwWCMuPXy2+GmMxMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=H7esLkkz;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D9AC606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D9AC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=H7esLkkz
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86408192288so207065a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796763832; x=1797368632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CmrPZKhPA3bsXxW4/WuQH8rwTAzPRA5D9dK/K/6c7Bk=;
        b=H7esLkkzLa+ufmF8xSUHmXd8X/+S0zvjhEbs/RsflkDFJby6PVmNy1WKEl9rAL4G8q
         BATgzGfIk/6X5Bt6zh8ItNB5CP62GWDq4b/Fw5Mfx0J2q1oEAMDFiikJ+QdpU6AKqYuj
         mWT5SANuVzIxtm5uw/fRLT4QXufXS0fMuC0jA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763832; x=1797368632;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CmrPZKhPA3bsXxW4/WuQH8rwTAzPRA5D9dK/K/6c7Bk=;
        b=tfq42AyM1cd7Mxn/teIxuTlh5nr9luhx9eIad38Zs2pOz8egtJ2Fcdr7r7A3yqEOVF
         04orZWImO8+lPma3ETh57BlVOMscb7RJ8U2pZVje7bDG2CcqIgmHtEPBpfVB27/B6+dC
         AdovxKCDDQ0hM3R9sM/n6tkL9Oe7V1iu1IBn7UPONgpQJzGactwSdEQ0/AJ7i8/a7wTq
         KU/Yy5QSIf78G0+rUn5aiA9hYfUCOsXJwew0quqiF+o1sHx0JQlsxTQLtuz7a9oVOu+U
         jdPC5NtRT6qvbb7cnbM9tCb/qboEK3WiLHPayxlBemkNp5doKYBSDAYVVSQFerabuVcU
         ZzLQ==
X-Forwarded-Encrypted: i=1; AL+hErH1WBi83cITmWZC89fc7miUXS1sH2MccdkJiQwN+Dhb1kIiCylHdnulX5E6SZBARPoy2HKO+oFkFgcx6go=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bSRQyuOQOoo65Sqx8tBiKCB13sMnfW9Dl50t9pE5dGxnfFGo7
	ARBq3UthidWn1iQqQDo4Cwze17XmzW6GUaxWlKbXiM5PkwMd9RNsdLm3uPApgdZYEDQ=
X-Gm-Gg: AZFdTZfA/8sR86Tw6zdnECs5C0zKLLVsciM36uQB2F3czs2hHYaWqvB3SxF7Y2xY6Qi
	ts7oSJ7jVfYMjPMIlPu/hJ/NUj5RtDLiVtDjAEz409zgcHHR9vNie1mfsuTNqp+ZfxwwEr20ni1
	qHEl07KsPjm6emWhK3s5QXNwkwrwtlgSQzT/BaNosmBvhVNhU+VzZge0sIKGi94kIGcUfXgPyba
	TTYKuQOR2b978OB0G9zWXjTCzUIusmQn+D02ILJYKz6R6qLioNpyzm6XnyIp9eV0GtNvpA0q8Pr
	JFm6rYuICiGdEjqkiiUfKIN3LZ0Dsv8ysXx02cfHSMUZe38tVo4+vIPkbwYS4grXq6buA0bWcq/
	WANLtCuVZDgu/izeLPCbe/GI9jqZn7E+p1966hnz9XTypOg8QW8rpcKfc4PHrmMT3hFaZoCEpT6
	bfSnjW/TPvGFu21erKQzEU0bC4dlJ+kwG30y430LYSd2sM3XU9V2UlxJ+fRBnijhmVdEf9Gx03C
	eM8UiGw4WBqIHOwWXVIQC+sKgbkF/qhWlWVkMRTj1Bn+abYNdOIaPksk0OzUPyXIsZ6zXqJTBmg
	Xd9HgA5/AQK/R+7e4rLHA2z99rbIIzW00Juabg==
X-Received: by 2002:a05:6830:71a8:b0:863:43a6:244d with SMTP id 46e09a7af769-8643c40cff0mr254737a34.5.1796763832398;
        Tue, 08 Dec 2026 13:03:52 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d951cb3sm216811a34.11.2026.12.08.13.03.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 13:03:51 -0800 (PST)
Message-ID: <f64f4417-c930-46c0-b41b-54bd41971962@linuxfoundation.org>
Date: Tue, 8 Dec 2026 14:03:50 -0700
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
Subject: Re: [PATCH] usbip: vudc: check ep0->req_queue before
 list_last_entry() in get_gadget_descs()
To: Ziheng Wei <zihengw03@163.com>,
 Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan
 <shuah@kernel.org>, Hongren Zheng <i@zenithal.me>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Shuah Khan <skhan@linuxfoundation.org>
References: <20261204031417.1758713-1-zihengw03@163.com>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261204031417.1758713-1-zihengw03@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 20:14, Ziheng Wei wrote:
> get_gadget_descs() drops udc->lock to invoke udc->driver->setup(),
> reacquires the lock, and unconditionally calls list_last_entry() on
> &ep0->req_queue. If setup() did not queue a request or the queue was
> emptied while the lock was released, list_last_entry() computes an
> invalid struct vrequest pointer from the list head, leading to memory
> corruption in list_del() and usb_gadget_giveback_request().
> 
> Check list_empty(&ep0->req_queue) after reacquiring udc->lock and return
> -EPROTO if no request is queued.
> 
> Found by LLM-assisted static analysis. Compile-tested on x86_64.

What happens without this fix? How did you reproduce this? Also
compile testing isn't testing. :(

Sorry - I won't take this patch.

thanks,
-- Shuah
