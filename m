Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441910;
	b=BOM3C9IfxIrrcQDC5LK+WwY8SS5xn79HiOtalpj3dCQpuHBTgZweXcFYFLSjAtTdwa2Q
	 aKYwRfxII9IwDAcinDyjRLsKazTBy7IgwhyXoPJXECF1IfHncnB5FISjZr9fsNYlPOKBI
	 lqOZsKuzjKMlYkWA34OKcu8VAhr04NuyQ+WtpyakUicv2nbNt8z0au4rdWZsWuF/7AeCw
	 lWVvMXLDLWUUkxfzYnD69QVfx6p8iU1R+YZGewrVUunZnneRTYLqSkAP7eJTh176SEhEI
	 Tx92B6xc1ipq9r9bXT11WLm0ksM+hogOFS5pR8KWv8bdbxL/Z0wGFzmmrOu02ZdbmxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=d0ifnlqcojvLEDWa5qMDZshvSaM2Rrz4fmPWnaA7LRQ=;
	b=0CWR+fhBcOVzJn4AxOKMo9G52GEgSp8dkEIbe902/AuLRciQVt5apukdqhNaxgIG4c9y
	 tqAzhy3CwZ99NZbIb+vJfk6OSMdOtwOnFFW3tTsbasqGdFe4WWavykPjM2G8i1A7MFTo7
	 TLcOGvF1BJN+IC4ML2EzW9Uqe4lbTGm53Quq1Xq/PRd2iq2qLgYfZVLpGhCArzpnc7KLl
	 eH6Xd7vvilFg7JeUKXWF6m33w1y1E5/RP24rhraB0s7D73vuKR6e1HLttjQvw/HtOfawb
	 5K1nRgtnBYRjH0dg+KUqEbnEZfeQ1Ae50ilG8rSc+Z3692HFpO08o4HceKu7qEvoGuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eGko4grJ;
	arc=none smtp.remote-ip=74.125.230.135
Received: from mail-qv2-f7.google.com (mail-qv2-f7.google.com [74.125.230.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB0F606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DB0F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eGko4grJ
Received: by mail-qv2-f7.google.com with SMTP id 6a1803df08f44-9243f3868b0so2442956d6.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:25:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797441909; x=1798046709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d0ifnlqcojvLEDWa5qMDZshvSaM2Rrz4fmPWnaA7LRQ=;
        b=eGko4grJCfSxiOMkoFSNDH13lcuA57ETuO47lZTaTxKNVeyjzLjCOL0myqkdhckQXU
         8tD+SWDB6YdMQqMCXQc6wzQACnSjCnOX6vv2qRP/8imbJoA2pnRPpYhFkYoQLXvfppMQ
         DV670PtCwM2IoQ3bag9OI5w30SCkYjUaQZR2oy/6bwwgGasoTzMZiwNkzLzOAAW0Zm9z
         ZpfsYa2U3zPK1lwrJyuldH10zZbZTQejEPOOxptP49pvP+rK3lNNOqNalqogPHoqtkhu
         7ZuUD327yWoNv+sCHm9C6vr0qAfAnOogGEgJYwPQx1+osS9xpOJQwdmr+Q+nh5Eaxgco
         zz6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441909; x=1798046709;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d0ifnlqcojvLEDWa5qMDZshvSaM2Rrz4fmPWnaA7LRQ=;
        b=g/oSv7wCuJw5S8D2KjyoFpaGGm+VifucI/ZyGRLgk804k9rWBkW0OKZhmj8dRrrFpV
         GEnPx++oMNUN7oOmDvo7I3nbhWI1uIbpItQ5shcMD5z0BXDDkT+iphXNgxh/tNTksnfG
         aeyWrUtdero3EKRuaDb+57+nYFwzISiVc1O4L1SR5VwsQyWvmNO4pNkfWA8vFJNUJmgP
         12L3iAZbusQg/Kr5+VV4goGFo14tjqHzVLVlU/QT/qEgAunWDPY7DWCx/h6kSVR2TcHI
         nn8wT34SgYRijonTm+20Vlf7/teRnpul0ryVh+i6n39yXOmrLLWf/ApF/T1WVsrh2GeH
         s1kw==
X-Forwarded-Encrypted: i=1; AL+hErH/bpOHRsf3ocx8YP36EpR7gNOycxUAbifq3IvoK559ZiQba4YGP7D/2y86ZSNGaXjZ98kksLRNabXrXnE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHND0OtZw0upUX6fj8m5moZMd4LzpdbBl6hkRSOKf3+O8lr426s
	2F4J735fKmM1+k3Abe7vqgXy/clyOcnHVwPp38kt9OtTDEI34OqSb9nZX+LOZodnoxU=
X-Gm-Gg: AZFdTZdyezsdYf4R+i3NKEeiYcfN8ckvxb5fLOJ9/EC2dkEwamt3mmR1t/nyzjsovCj
	UNvpdLH3TzZ49Z+0lg8fSboVpNlvmo5dVA+W+fLcJ37FkezAbUhBbA9jqiNA+im7df2hwgg+9zr
	cCUMkj8AK84K42xVAisGVAtYhtmULZKqc0DQo0CiyyF91pHfyLGwWnN7+2qxv14j4EwO0dajSOF
	T4hUlky+02fS9oFl6RGDdlZGF5IlSriaS1BVJgaEQ9FItZwj6SNPnd6Rh3+nythSSY49aixRHPa
	4JW2fI5ujmFhAjj6TPZzxoCGrLszGaZi66AaP7/wsXEqOuyp3xHYrd7kT1aFPmmBHeDsOFcSOzr
	E+oyiphFKZpmJxwBefpW5/dcVJAYOTevIusFA9pdpiIqpuSB/bIMTVWZUpXqv5YFM40eEx4TqN9
	clv1e1MS2F6rXMXo7wzPyvtxkBKiBJZDmb3t6i0rovVPJJ0jCx03BIn6up0fZuNrwf8wM1eQqby
	U9gROYbeuxRvwMu45dyVwiFL/OwoG7cSJrkkO2kbkiwMBxwsF2KJEornGTTTO6a668wNQwnMGKI
	ua18hORcDzMKuDQnrXitPuZYtREZjiFoGO9kZ0M6gICwKzArrZlWwECvA3BKAjolOWcmnfUMPNq
	gfw==
X-Received: by 2002:a05:6214:3f92:b0:921:d4bc:944b with SMTP id 6a1803df08f44-924358f2fe1mr54683256d6.43.1797441908784;
        Wed, 16 Dec 2026 09:25:08 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d3959sm23232496d6.10.2026.12.16.09.25.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 09:25:08 -0800 (PST)
Message-ID: <fa5decd2-ee3b-4591-abdb-036fb13cb077@gmail.com>
Date: Wed, 16 Dec 2026 12:25:06 -0500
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
Subject: Re: [PATCH v9 00/11] nvme-auth: switch to use the kernel keyring
To: Hannes Reinecke <hare@suse.de>, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <68e91edf-4b52-43f0-830f-75f6fc30785b@gmail.com>
 <1709ad56-de03-4e2a-be4f-71a0891fc9f5@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <1709ad56-de03-4e2a-be4f-71a0891fc9f5@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 12:13, Hannes Reinecke wrote:
> We need to fixup nvme-cli, though, as I've now added the 'kxchap_X'
> sysfs attributes, and dropped the possibility to write a key description
> into any of the attributes.

I can do the nvme-cli part, unless you already have plans for it.
libnvme already links .nvme to the session keyring and finds the key by
its name. It only needs to pass the serial in kxchap_host_key and
kxchap_ctrl_key.

I will skip v10 and test v11 when available.

Thanks,
Martin
