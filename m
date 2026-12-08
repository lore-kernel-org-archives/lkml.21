Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728131;
	b=tgxBGegVOOQZ9YGsQ4KNN9KFIEd7adrwI5/kzVW/4rVgCw1DdR287n8jCDuuxJyNsgEE
	 UavglGgMWGYutsitCevlbUNdgM0rwaEofGN/WLX4U/I4aY48uohM76cPoh49ovWpP1Opy
	 YMXq+/9tM4yCLmGyba4DUplUPf2hGNyq/g1FvCemgDsdOQtT43C5KqP+5rkmkJiANPpOl
	 0DI6eZmBLWlJP9kseo5FCDjlqDP8/Ll4UxcTQhl4huf92aHu3c2Mc0XUiGZ9scOsmqpDt
	 ziLIgGWtXQuJoHAGjVROXwgZhFd8waHUnPzMN9A1ZSR5a1c8XALV/q72NspX90H7lZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LNBSgjopg5HhcV/S68nvwa5IkP32blGJsp4zAn7S9jI=;
	b=LFGbiNFX4Ik+CBYe/lPU/QKoA7akAFxeHpf1CG48LhlbcBXdfyy3vwTZ9tUp3aCPtAbt
	 MzdT9py2OeU7R53DFpv3AFTdajfjlISj3w4cZu/NMvzbThzn4m0lrNBLYTJwsCmq38SQm
	 6+MOX4WEK5q0S1cHWMX9MPRpmNBrotfs7gYIfH4K5mQQk5z1S//gZuXibIul4Q+5M1V1g
	 FtPdOmhwl7lViIvYwQnLk/qZU/5QtGO0mjHOqvgaVV80KTk4b9JvhipCtysRw05Q93uj6
	 7JkhWALOpNyPRaNNigx2CpFPbeeefwExPa4POHZ7EB+BXFZ1iePGZp2g1UUSLMiq9Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=EFiMJ2TB;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D002606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D002606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=EFiMJ2TB
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a358881793so2566893f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796728129; x=1797332929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LNBSgjopg5HhcV/S68nvwa5IkP32blGJsp4zAn7S9jI=;
        b=EFiMJ2TBo+I6M9Rla6oAcfMKpKNywYgMjojo/R+pkekLyI9gOTC3tuyOynFUVGOxrM
         J5TDofzjiiO6OvZ4nEjgS956+ysK83wU+JLd8gKEPfDAeBJegtxiTpdiMS88QJhzwMwK
         ACV4wtQLvBFtqTvzYNaA9fBzvfQIoWtKuvSuDhurV9iLB3ow3zsfYHldCJE0jtAGg1Vw
         wjmYFzCCv50NtKskZvYB8BjV31qgVwh7gA4lH5jJW57pEUFprWgJVrxBzausE5IJyl9w
         J8QwMiIMj2zZK7e3jmOeOiaaPHKrCpeFlnX8uL2/j42f4wRK8F7bNZ2KsWLIgIcMcLiU
         wfDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728129; x=1797332929;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LNBSgjopg5HhcV/S68nvwa5IkP32blGJsp4zAn7S9jI=;
        b=GJNZpPnKyfoEyeGEcL2nEPNfmyGsmpBHIu3h7XauNVIuKRQ927Ru875BpjQpegHHlV
         4tb4pcppJoSGQwtm1PQo1flEtHvnrBnD2JEIkaYSrpEG0yWTDfOam1XWEe133kSiM63x
         1EUNeSv+RzZpsmqifRwoUVqIafRXi9BX5pN6Pg1pkL1WMvasOWVsyzYDIzjbmHofKqMd
         DzJP/8edZukCZi0DE7fgslamG0S6+6wFqykXDDL0rufW5vXFwYH5y63+Q5IRpzm9NLmG
         6v0IZuikFg5XGG8W30G4gBNgrSru/xUcuNwMtFW8weuUU+3OAOkSKe3R2Nv3AoxuyLwB
         5EsQ==
X-Forwarded-Encrypted: i=1; AL+hErHv4GCoQnjoR3RVERupAJcxo2Gek3u5+vDlGvHi0MOD8Yuwxhmkgi5QwREoXNz10XL5ijpE3he0oMTMIYA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCH0vnzNmGyv0tQN3OwSgx5MEstq43kDorHv06wj3dC3kVESku
	b/5OaOl9NX83XLP6u87+6I9x8SdHEeZF4fgLJEZRufRAJgOzWBSd8vXzEOpyijtQsdQ=
X-Gm-Gg: AZFdTZd4cIrAZKAIasqh0FVbbHbUB+irU72XilsI4Hs3CFZTQXtUZeFz0ycZtc6105s
	yDUWtdDYBJQ9ZyAj2IPtVAL9KsxxhJqKN+P8Ramg5DEK96Y5B5nepH0kHui82dQf8trrC2Gn3hV
	9BHDQgie3478HVE8MeslzWJUBABI8pncoBMgxoN+JbVga5DLQr+2pvd6dX7VREEEgcxIbudCmfp
	iWvbqsXqagN/GvntIj0JLWqGm9y+jwLT6qlHFM6eUX/cgqyQP8ELg6cQarIl/omJW7NxYA2EKmA
	pNvKZ+P8784TzxySly04dauhKa4aVlDxopfzhpjAiAZ24jVv6SK49v9iOelPHvscvfxzj1cmEMS
	K9DvOjCzxTI6bcebjr0F7AhUcvqyLzSmgQpjTBitXpYwbgyLOUdDQN2HuXnJ+V+XNhy+4hi7m3k
	UbZb6vJQN1tarmj+E1twMk0hWQupZHNdN7E00v8OGwb8a4kbRBc6OYk0/R5j/hoDYqp21rbEw60
	rs7nVXV7fB9vgx22tPBwwdZqf23DJhMSmTRNrz/MCwyq/iCB6oJfEIgzGqOVwdGON9AQl9/IGiJ
	E3UC5j+GlJh7fudp/7sb8hyjbCQ+HfR4VMfwVGWj5vutdjyvosXVuh0v3ayVmdsbnbpaaDn3cMk
	TlGdkZNR7jnZ3oA==
X-Received: by 2002:a05:6000:2487:b0:49d:7e8c:e89c with SMTP id ffacd0b85a97d-4d1ebca0904mr26711524f8f.42.1796728129260;
        Tue, 08 Dec 2026 03:08:49 -0800 (PST)
Received: from ?IPV6:2001:a61:137e:e901:6a99:fef6:17d:44ba? ([2001:a61:137e:e901:6a99:fef6:17d:44ba])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm31581332f8f.51.2026.12.08.03.08.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 03:08:49 -0800 (PST)
Message-ID: <b732ea2b-bcb8-4c69-b325-1474a1cc745a@suse.com>
Date: Tue, 8 Dec 2026 12:08:48 +0100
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
Subject: Re: [PATCH 2/2] USB: serial: ch341: use more read urbs
To: Mateusz Sikora <ms1qaz@gmail.com>, Oliver Neukum <oneukum@suse.com>
Cc: sashiko-reviews@lists.linux.dev, linux-usb@vger.kernel.org,
 Johan Hovold <johan@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org
References: <20261206001844.14858-1-ms1qaz@gmail.com>
 <20261206001844.14858-3-ms1qaz@gmail.com> <sashiko-outbox-252017@kernel.org>
 <CAJVRaEWCRE61RkOX+7=7xh4mycf3Ai+g07LBeLHCuvqUMyvyow@mail.gmail.com>
 <e6c831b7-f297-4548-bdec-8771a97d173f@suse.com>
 <CAJVRaEXnCNJB5ngR-bPP1bSAOHWKQ=ca-waCTWjU0c46EUjyzg@mail.gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <CAJVRaEXnCNJB5ngR-bPP1bSAOHWKQ=ca-waCTWjU0c46EUjyzg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 08.12.26 11:27, Mateusz Sikora wrote:

> Both would do the three passes. usb_kill_urbs() unblocks the urbs at
> the end, while usb_poison_urbs() leaves them blocked until
> usb_unpoison_urb(), as usb_poison_urb() does. v3 would add them in a
> first patch and use them in usb-serial on close, suspend and
> disconnect. Would you like cdc-acm converted in the same series, or as
> a follow-up?
Thank you,

please do the full conversion of both drivers at once. It will show the benefit
of centralization in the logs.

	Regards
		Oliver

