Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423691;
	b=44N8uC6iaOzCZLs2elanWn40jbjlooW6gjLyoBhwvohQR9gSwbDF+aU1k3Lp5zLtosNt
	 ikFJHOtuqcdk4ROQ4pVsAhSMKPJjsdC0ZceAfUfuB/CdfXiyI1amrcFSndPWsnXscafDq
	 KyhvSbn9gwYe/z9R+HSY3phG28mANgTIqvLD5pAl5u7TITXfEHFnujWpypoR17LIV2XnV
	 T5fuwsBmisKoNbPi8vnPqrD74bmi+OgD45SMkDgaaBa1uVbwzc7ciIi3hI6gYY0UwbqJU
	 CqA1r2Ia7wkAAdAoUnXrPvblEtlD4ZfCdMVPDpViNa2WK07tQ5Wf66ear8dcau7BTfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vSnsfZWJZ8E3mWq2p52rSAy+Xy9AvDMAbNHeJ/4kmdc=;
	b=LcrKyEVeS9bp73GN/zONG4J4ngdaOeAtpsW/6rH2+aRxyEnPq5XaVMCPbj9epMcx0otz
	 W8qJeFlutEzcS++USQd7saF1GEDs2akk1zCTEXbk5lew/Cad/lE5zWfuWCxlzE6Ox0krI
	 gnOs1bpIrIgOGcOMdmp0YDrfZOPLOQDCTY9Qf8hFH5l5XIDsXas5u9wDs1cwEyRqd5scd
	 5GvYPXcVOBhbkNMxK93GFQgxDlA39hH7NImKtoR3deVZ0okUYq2ap0pmbloTElEMmkI60
	 Li5iQhEr/9tWM4neWWQjbqwQhQrKjtk1dJJX3cFQXplmfIc8koDxr55nmlF9gz//dyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RMUBZ6u3;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93431606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93431606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RMUBZ6u3
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so15901675e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797423689; x=1798028489; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vSnsfZWJZ8E3mWq2p52rSAy+Xy9AvDMAbNHeJ/4kmdc=;
        b=RMUBZ6u3S+DBgtU4a2S9UzfOfKirWLrOd6qf9AXdQtU/d8ey2ynO0//Xp/TVkbNDWV
         gsTwsNc0EbrQPgzq2gSrXEpRpVhZbP+SByd5lMNIc8FpOv6GFOao5owh6bGD/zlB6f20
         fJdL0W0WSzv45hDMV4gwV//e/Lokf4PhEpFPOnP6EJP+0ZqVCX+v4BJDfGDLHRNhpeqk
         7F+/l0uwHyXeh/ytARg8NrwG5kM3G5D9iJe2GHwKEnZ6AHWR98F6hd5WFeBQJ6xszYfj
         acoQJgkTS4t+AjIPHZqm6H/vsn/sEEmvNXDSfmBos4hzkxFGjahgxEhItfj6HWxlXjMD
         ZWvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423689; x=1798028489;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vSnsfZWJZ8E3mWq2p52rSAy+Xy9AvDMAbNHeJ/4kmdc=;
        b=if/wMu48i1oBEOY+oQHujxxMupecuc5TkyKOdR1zhgIKo5JJSo0ZF1WJShCY9qtEqS
         6Z07D1rYbClNwJCofZQ6uoNDFo91lCAmRFwqYx11XqtmdJ++7t8HYXsR1q8Zptt1IBdG
         QpW3sJ2EMNcMWivxFlRP3Rk3UIXqRKdAQdnTSqKnj0DWmU1RvSi35l9VeyUPXIdhiwBY
         zMlY7hp2aiO4f+8NUWRTYLKEgTASNxoRRoO8HTqa1LfZf9EgHdt5j9TgT37UvzLuvx4A
         OFwcCcOX+gT05SgQDyEP1hreusPL6wJ+IguzGL0ZOzitk2at9OZsY9CnFtKu//y//94z
         JHEw==
X-Forwarded-Encrypted: i=1; AL+hErHpjjiIEd/TpftE3IkXLVMex3O4nPBnAVTna3ztK6rEQQmrD6EHLiZXEEoXZxNv0PZU0dfJNUdYYZ5N1YE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDfuWdbOaq8Ovtr5MT3QRmw0v4sW43aNcb03ntcQJj4d4Ty0ox
	Kj6QPXMUte+AyYGfGwZR3PU4QmBKoHxeetDQZYIuxSIzKRbwdTDYfTpE6RljJTniYt4=
X-Gm-Gg: AZFdTZcy4AvfZPh+JJUHK3yUYnLFV8DY9WAtGqiZX7X0Cl94RGjyCdpPycbJ0+vnDl7
	9b0iaoDvwMHVYpYoBrsBvwaX6diMrP0gqEHQi4h5q93BAFCN1AphUFaKNtZVpmSaVtBhw4skIkn
	kFKsGrulB72pCInjSNmjSr0pdrztcPakZta8zrKrIgHqpAcFizA6qP+Tlf3UMRTIELEXWK8/qkh
	NOU2j4L52ewuGuol+WdGz5AWyMqJfvCHWQa7FTm7pHGkMdzHXQzqxT+3CgIckWG/RJuBdW3io9u
	WjSmfXfuM+e7/QF4La/EYQsF36lFmFhb2ldFLfBkjiaWOnLYi73pw7oACI1mFSyNXc7oaU6SGJt
	uPDpHe403LNSdqMe3qx7qV946jzz67qo1ZefdVBv9ibBNArK/c6PEsU5JbNWW64YLXR4FzMHonU
	YT8bQkc9MsWKlum6zmo/J55VKDiMxWVLzsnFSYPZ8AjaSzYRHEavkqaJpll8yaBrAd+2vzgdLVd
	JbACGy2wBOmUrptu1AbrgOXQtlTmD/CshOVU+E83zWo4W5YjA3qFhLIWRTY3FBvJHjT2a+wEHxQ
	Vn8hqd0ZNOW9WV/C0CY8gw06m2YiZZBx8pam1p2sNQLBOcGh09RozbrOgSr5ZIasdIa5l4WrMTV
	9qBXk7/R236YwhBA=
X-Received: by 2002:a05:600c:470d:b0:4bc:1aec:987e with SMTP id 5b1f17b1804b1-4bd936bde9bmr39179825e9.20.1797423689050;
        Wed, 16 Dec 2026 04:21:29 -0800 (PST)
Received: from ?IPV6:2001:a61:13ef:1201:eee5:bb2c:efb1:eb8? ([2001:a61:13ef:1201:eee5:bb2c:efb1:eb8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm5573893f8f.10.2026.12.16.04.21.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:21:27 -0800 (PST)
Message-ID: <b9d4aaf4-571d-4344-ba9d-b6fc327eaf72@suse.com>
Date: Wed, 16 Dec 2026 13:21:26 +0100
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
Subject: Re: [PATCH v2 2/7] USB: serial: mxuport: initialize modem status on
 open
To: Crescent Hsieh <crescentcy.hsieh@moxa.com>,
 Johan Hovold <johan@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Fangping Cheng <FangpingFP.Cheng@moxa.com>,
 Epson Chiang <Epson.Chiang@moxa.com>, Eddie Lin <EddieSY.Lin@moxa.com>,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216170013.11132-1-crescentcy.hsieh@moxa.com>
 <20261216170013.11132-3-crescentcy.hsieh@moxa.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261216170013.11132-3-crescentcy.hsieh@moxa.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 16.12.26 18:00, Crescent Hsieh wrote:

> +	err = mxuport_recv_ctrl(serial, RQ_VENDOR_GET_MSR, 0,
> +				port->port_number, &msr_state,
> +				sizeof(msr_state));
> +	if (err)
> +		msr_state = 0;
> +	else
> +		msr_state &= ~UART_MSR_ANY_DELTA;
>   
> -	return err;
> +	spin_lock_irqsave(&mxport->spinlock, flags);
> +	mxport->msr_state = msr_state;

Do you really want to overwrite an old state with the reaction
to an IO error?

	Regards
		Oliver

