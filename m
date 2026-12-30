Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622880;
	b=1/QA29vhA8P0WYqd5gIBou0NkOJ88K1J42Ndogozoh2gAWPqplxgQW9f+cXMBtuiu5CC
	 7F3eyB5rphE2DrOOGLQIO2JzPm9JEReAQL4ihX692ovPgvsshVj2/SN8vdyPwQvWRIcuD
	 o6/jDHQC7vKE8Xzrqc/ScW+cmcNQ8m6xxFj12LMfd8vstgRsKeCcpTHBcULr1FZ5WBE8E
	 RlYW3ntmWmP8U1xZXKW5Nle9q5Xv8oO1mFO6tTYzv2Drq/A1s6V9S3Tf95iBf+PcAsK1B
	 og17umugmH0tLXEqgRWSWXIoJA5st0cTK8IRh1RUyp2jNdzSj8HCyDeZ4JLxKyWDcTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MQ28xKiSYRF+qt8V+aBhNld0GZIhR3FJUWjxJ5XeOyg=;
	b=x53zIEL62tBXTK6zpzXVmnwlg88FO+tmmS1lBaBGLuGj69jEoR6UNo0qtTxW1ogfkeoA
	 QApgaWD2k2PicGeVhhmqPM1n2zRwxntJlCeYJOqG/nX9doxt9h9FRBo3XmjQ2ULIzguff
	 1Fw5BfW2O6dfMLqSchQ0wZYHgkglCEIx2IB1gVO1OS9iCLVtfi+rjp5Yr9MpYIHS94YHm
	 NiecQKdteGD4L6FEzYCDOaFS2PgD1BT+AXbWIg6wLXcFvWGKyoGq9RPxJ9dzr4/Kubpi4
	 3R2/heiiGT6/idC5f+w3ikXnxrRUvCycVYEEyDekjQHfUHu9qyJXeAp2hj4JDhDajOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bPDqhJHd;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71F2606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D71F2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bPDqhJHd
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so62700635e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798622878; x=1799227678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MQ28xKiSYRF+qt8V+aBhNld0GZIhR3FJUWjxJ5XeOyg=;
        b=bPDqhJHdkob7HRFGHf7akEzLAcCan+f9FCobAacfGmNKbLB27MWd3fhFDLSsoCNJEi
         UH2liFwwZ8HrEelSPwMfDFvcl/jfjgOCCC5TNg6a9DiS0+ZnF5k4g+1UAX5lfFEOwf7j
         x9h3Hv5ndTtpuZtf0AG3OxinyyQ4b1iU9KnqcHZox7mAteWb6AMuAb8q2mrJbT3I74qV
         7XHKlVrCAj0o+/cwXHZKIJT/8l90JO8UbYg/mrFROLckxO1db/wSwtVokt59ykLrwQV2
         RrkLexTaUMR6gHGGMuYeyaonhIGQjRUilcq4mcwoYItJbfSpmoVZ+D0kLyGu7HbX/9jm
         WAaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622878; x=1799227678;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MQ28xKiSYRF+qt8V+aBhNld0GZIhR3FJUWjxJ5XeOyg=;
        b=cVf+PZjpd7q3b6iIJ42LYw2dOZqHy6+AIZxngp4zVTE7JAPQKFs8n4TsPYvFZ/3XIu
         kbpHm65Jj23RFCcPOLdtW5AuZ2ZjQ5iifzEhrjiB+oAr5ChqTnkVj6r6xh+EXvjkqFcz
         8gTTzXQ6D2Y8P4MRpWJyC1iBmIilDfip63kA78ouXWfOrSkjgQolC1Bs14cifXAn8u16
         cYqSOVOGEEid3fdopROJSdEjgTP9OHer5gvTLxAH8SGR5U2dwX7jSRX2hStyGg4iHGJz
         o17xnLLTlEbFiCjjkWqh6esAk/PXoeOcYSSRhQLXyh39c/7Xn17Ow20qGGKH0VpUpWtr
         OY+g==
X-Forwarded-Encrypted: i=1; AL+hErEm089ptyufL4Pckd6ymSQEN3YKOvNLEVaoeX+aho3yVSd9rskLgpSzqeDAFC3tB+/k8wJmV0MvGi3jdRQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOdbQLQmLgLCIRF/x6AoZth45Ddt0DMOga4xVYdvRTPBvYKHAu
	rtmn0+qE2T9ADv0XhnHGqV3MDhBcWhMRghToSl+SAT5frGJv8qiQGFmz0UQI3x+gZW0=
X-Gm-Gg: AZFdTZcjzxreRxZmKgE+NnBG5W7IZOBeNtrq8kfMV77bibXsJkydnID+cXvxFPd8DdD
	2MhXJTiP345dTXB8LWa0KxQPlTEFvLIkVDbYbn5wMIPweFppxkssPLpq7pq3M1S5DgJHzQPapGq
	ic1go5e55WeOWqBqg8e5qde2/R7bijlxXEewRPoxUtpFwErydH9/xAhZ5Z43gBokgK9fTvJ+tpk
	I6J+2/m3I3R1B6Ueaqfx2edf1wnpMbQRI4VmxPDxUi3m0ztbmxlXMi5jaxp4cWlxvKmXUyTXNf7
	bRpExFQmN76lIryH3CDUpPPlbThF6WZC4f8m83wVsTHrantq5kmZD7R1YqRwWDSMZFIFUv0T/Ia
	8vcDiiJrDfXmWF9Ui9Eed4kp1SAAF89/l/ThKyCXB32Ll8cgb50O3+evi+qYuCmsCfquTeokhNq
	GSths2AWcvPpDNGCel2Dgg/CgQBgFyfmPxEE4B46+v1O3kR3LyN9s9MlvSrLOgBIPZAiOpNzAvs
	/DHY+wfSCBQFNVY/UXlm5AlgBo/JfF23bC0vN1sg5fleVoXOA5x0Zmd9/eWxPGMrJan8bD+yZa+
	YamzzzDM17luobxR+TojhHP9pS3ZleuFpgu/uNXpIkMNh1Xsz4EG2JM0Pa9mfbY5+b/t/em5swM
	6p2Pn3KOM39rQfS4=
X-Received: by 2002:a05:600c:c0c6:b0:4bd:d50c:4588 with SMTP id 5b1f17b1804b1-4bdd50c4597mr328933665e9.28.1798622878291;
        Wed, 30 Dec 2026 01:27:58 -0800 (PST)
Received: from ?IPV6:2001:a61:13d0:5801:c7a:d8f8:a0f5:f179? ([2001:a61:13d0:5801:c7a:d8f8:a0f5:f179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm705462135e9.1.2026.12.30.01.27.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:27:58 -0800 (PST)
Message-ID: <1735e5bc-3536-44f9-b894-2bb3e3cecbfb@suse.com>
Date: Wed, 30 Dec 2026 10:27:56 +0100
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
Subject: Re: [PATCH] USB: legousbtower: Fix disconnect deadlock with blocking
 reads
To: Ziyu Zhang <ziyuzhang201@gmail.com>,
 Juergen Stuber <starblue@users.sourceforge.net>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: legousb-devel@lists.sourceforge.net, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org, baijiaju1990@gmail.com
References: <20261230083558.85512-1-ziyuzhang201@gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261230083558.85512-1-ziyuzhang201@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 30.12.26 09:35, Ziyu Zhang wrote:

> @@ -461,12 +461,12 @@ static __poll_t tower_poll(struct file *file, poll_table *wait)
>   
>   	dev = file->private_data;
>   
> -	if (dev->disconnected)
> -		return EPOLLERR | EPOLLHUP;
> -
>   	poll_wait(file, &dev->read_wait, wait);
>   	poll_wait(file, &dev->write_wait, wait);
>   
> +	if (READ_ONCE(dev->disconnected))
> +		return EPOLLERR | EPOLLHUP;
> +

Hi,

thank you for the patch, but why are shifting this check?
Once a device is disconnected waiting for anything makes
no sense.
It seems to me that chacking and bailing before you do
anything else is the sensible order.

	Regards
		Oliver

