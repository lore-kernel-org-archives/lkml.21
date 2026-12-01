Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120526;
	b=2V0ba3KcfT+zz7oZnF+wtHDUPgLJ4StoBrptfdrrxeOdk3B1A6DzScTxBDKe1bruKeqt
	 x4F4HrGBmdJsSQLptdjnbpPnqtsuvDEddfRtwAxtG02+eoDMMaZQrpRcxc9Hp7Zc4OFb8
	 Uj7sV0XdlhKuvoMoszuIOUTjYv3qgRBYjtRJaJWzgRH45SqPtFti0AcIJwCHuZrIRFLb3
	 OGcrEiS31ct13byJQfsjS6IQHCoGgLE9GRVwDua4jnWK4+Fb5Eauir6TUg/6posDophib
	 zR76PRLM5gipuu+xuV1JardwGpqRitszVcfCR+8nqm1Dg29pXN6xd+1vxomZI5boqgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LMQfDYnG1VddrcDyTtEXiKqqjPB6Vd2RXjG3wRciCiU=;
	b=Opl12jijxR+wrJ09F0bvi3Rm/BsOI2InV8eCNLVNiUvbziGcJEscqXkaKaS53B6Yo9e9
	 Mh7ZvNx2NC9OVi3OEVMqCQwwQLw18h4G6pjeL5oBoASoThKxLoaImDOt6lR8mIdRgOdBG
	 DpyO1TD9SKe2BdMiQze+C/FIzgSNIIVr4WLXaNwiqMmrsc3wlCugImHo5nDWvNofmr1NJ
	 R4rOuzGHWCD+qEVL+NSwsXypbKSDQesiTHkIiInVRbpNgcGZusrRQeCNwWYW7zPIoql0v
	 3QD4BjzBa18N8VcsAKKbZO7ZoWJs4Osywuper65VrPiJuIPPZLKEeVq8sTy/MgAO1eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bwNyPgHG;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CEC606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0CEC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bwNyPgHG
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so85547965e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796120524; x=1796725324; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LMQfDYnG1VddrcDyTtEXiKqqjPB6Vd2RXjG3wRciCiU=;
        b=bwNyPgHGJRFh3Feerxny9GaJjSfPCh7wBZZuE4uq5AX1rI1RG6sk36yOQ3JmpQOgl1
         N5o2cH+CYIes3PXzRezouIXMa6L5f5DSECp3/XdvUaE28bHjvtsTlQOJo933BBQlxor1
         2BLCvJSGMOZh+pdwsgIRUzadzgZAyo53tV6lfexOstILSwl1k+AfWnoF+7WYlbQahhMe
         1bAakA/HTg9wXQLZK2+EklQpUAfo5omFMaCrF8jOp9yrYHWWEiycLEnbo2f4Jgso1nSY
         U7Ykoz7wUbB9fcIxWeSeM1H7vs8ahpJcjoNhtvCtJknhNcYq6vQC0IF4J1qWnjQXyizt
         scew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796120524; x=1796725324;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LMQfDYnG1VddrcDyTtEXiKqqjPB6Vd2RXjG3wRciCiU=;
        b=N2ElubYkMRFne57jEkB3wQ8V3TLk2+CaeGwgZ5iZjTi/tKyLo8YdQYOv4hxn4kHWh7
         DYA2Jlp5HAvJXIr+vwLG1QwVLoH4rYlPPPnHUXcZ7qCyEV0bfrGVvwFDjjQ1/vDSw04z
         ogELoXjhaeZ1xAoKzRLYtDmUganHypzapK6xXUnOVAUmQHuxUQIpIZEP9JrfGeevVzme
         0hoJgOWri7m4Tue7WhNUQ2QuKVgfWEIgpJUPhGkGWgkRUScvyRklf368gFE09ZWhyuuK
         Vlhruwj7uGWPSbhUXXBYRmpr3j7/0mCGwucPVuq++umI+jFHwMRV+Q0McxKKV9CZ5V+E
         2MxA==
X-Forwarded-Encrypted: i=1; AL+hErHey6PG1ZFeNl3mzjZWwyYgQ8yHN5vGEdNBvigID6W7xvKr6rRyMzAilNouWPQxveWD02e28cX5j2uW1jk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BSDGBtNiFQHoZnHHTyAot3dlecfFAycZIgj4KoyKcwrmhT9EJ
	kzmcRqgFFC6eJhn8KaPuzjwXAcax0vzIyqd83W6E9PXkuT9Kxkdo+Cnh4dt1wo5SDh4=
X-Gm-Gg: AZFdTZcfB9RoTIGocE3qhBxuKGvZlco/y3EIzSv0zN4wv+VLldd5nP9wwRz2okqQb9A
	CFeu6Dh3x+m1+I5kKblGf73Kw2nPHqcIWS//y+4xug/M9M+WLmju8EI2XIeMZdl6hX1uotBa2dz
	Bq4H36fCQLoGJjCljzake2Abl5iJxxDvM9hsbILJ7MR0hUM5cWbfu0CvmUBvN/iILLEjq4u+lWh
	nyYU7tQZuL+AiEgk8UWU3IKK7a7P9OuqYL2DrXc6xlo0opAzPWOddhM87I5qAh29+gZOnlJMqPE
	vkxrKH9T2wvkPYIR6hPncBHX+6sKDNgIhzIk64O2gb10Tg9DTW7PfYYsK3NN56uDFj1eB4kuRSD
	EJO395/T+UfKwoDRFwPcn4dnhnqwMkSNGoQA2bEGVwerdALAxo2ENSCOD063Q9NjK7slryyyd0K
	TyKlwadqQMwiTn9719yMIxOLj0GoRRdbqRlYrIogaHjyRZ9f+ngnB11jEoNWq+7aWFBpyNNWfB/
	8yOnJ/M94xcvKEg8evWo3EvBgRrPo5MCc+qi06v2GdgbiV44ALeNr7rnUyhOTB/grLbyN+xNW/O
	gcdKXmE9ygcUOQHVyM96q3S5hxsa3J0Mvd4DWhEyR59bwjH1n7dEEuID6oEG/CO/HOCvOsI=
X-Received: by 2002:a05:600c:a4b:b0:4a1:dade:f049 with SMTP id 5b1f17b1804b1-4bb88806292mr756804635e9.15.1796120524200;
        Tue, 01 Dec 2026 02:22:04 -0800 (PST)
Received: from ?IPV6:2a02:3033:283:5140:36b9:1786:9f13:ae3c? ([2a02:3033:283:5140:36b9:1786:9f13:ae3c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb97e5356sm342149335e9.4.2026.12.01.02.22.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:22:03 -0800 (PST)
Message-ID: <167bad89-c402-488b-af2d-24799cab1c2f@suse.com>
Date: Tue, 1 Dec 2026 11:22:02 +0100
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
Subject: Re: [PATCH v2] USB: cdc-acm: restore the line coding after a
 reset-resume
To: Piotr Kubik <piotr@kubik.pl>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 Francesco Lavra <francescolavra@interfree.it>, stable@vger.kernel.org
References: <20261120171809.1494779-1-piotr@kubik.pl>
 <51674f53-673c-4115-af66-c0fae252fcd3@suse.com>
 <76f74f5f-11c5-4a25-839e-f3c5f0273c68@kubik.pl>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <76f74f5f-11c5-4a25-839e-f3c5f0273c68@kubik.pl>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 30.11.26 20:34, Piotr Kubik wrote:

> To keep the driver consistent, I can add a macro next to
> acm_set_line(), something like:
> 
> #define __acm_set_line(acm, line) \
>      __acm_ctrl_msg(acm, USB_CDC_REQ_SET_LINE_CODING, 0, line, sizeof *(line))
> 
> and use it in acm_reset_resume(). Is that fine with you?
Hi,

that is an excellent suggestion. Thank you for keeping the driver
consistent. Could you send a patch?

	Regards
		Oliver

