Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624952;
	b=t36ILt3O/fl8TsOoeEvXMmLibHV9gplcFc2Btq/2hkZWbo7iDttPjtj63abQHUbrVZLQ
	 HgiuD+5Js5Uzsf8IM54t+4/m4GOsABOaEyHSGzZdEVkXzFITwuMKFfIXBgOkVI4viA02R
	 Z0DJGzIweu+DZmZ9hRA2pufcFUNfg+c7I+9jpNZ3ye5EPYHdlk9mXk72Qhb6M9MyOBc7+
	 CQMK+Au9d9z+U7eHfOXkPBN5WV89qlvCsTKlZj5HeanmHc4u2heU3aw4B1+rKuzO5YugB
	 bitUTfZOdkQLZJhjBymclDPtvrboQ5+XuG+4pYJTCI84CavsDOSMQ1MH0BQEQGhTsbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YiwY39cXkQ8TCxy2UO+LN3GIml4UVqX8JZlBeYNKUcI=;
	b=G3DhvcuBSWt6yXFixuPsAzLWPsTo+MmsMZ4FJdzMOI+LgXUGzI479jPSMd6ft7HZpeb9
	 Q3GniiFI9ZTIhNPblNruTUOJmvJglhuTJbki7SRG0ucZ2pkTIo7WLQ3POZCDFb69S25PD
	 HWRLd8EJHKUCLS1eDuDYZUUOLzGd7VaLMmjt66mFkPduc3F/1inIlpkJ3xUMmAVECbyAA
	 iWGBkhgNh6/L1OnELx7tjk87mMAsjuGmBkXKevmktIQW97DB+gUfm135VvmkbjLnzJe3Y
	 RJMOCnxOiCDSOfR6GBw5QovOZydPGIrdHPC6Qxz6NGfMFaHWOQbxPR3psz1zRKyLjrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CIkEFIea;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D87C606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D87C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CIkEFIea
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so63760905e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:02:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798624950; x=1799229750; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YiwY39cXkQ8TCxy2UO+LN3GIml4UVqX8JZlBeYNKUcI=;
        b=CIkEFIean6JGXs7TzzGgt9/2fFi+B4smCTtR130lHYGnzP0wBOG+lIuNxr5h3DPuDg
         qtOxajtJcOdTKJHYGsW7o0xDF5PYvx76XYsVQUNuktykq66RAj2198lkPM5jXDpo0Avd
         NJzLJOeoJFAmmuQVt/h4Rj9IwfK0p3XX+uC8dNycKMnkYWA7mVWDt+ct+c350IlP81nj
         8BE0gUkKP5N8YLf+LWmiJjHGOgV6Q3K6NcXRGsA//75j0t8l6qLUiiEiLC4f88RmPrz5
         6dSuDVDb3h0wz6TSVRgV6q+05bzwAAv+mlDA8paLtey/ckGgqB5lCqm4zQ6gz5Soh0R4
         aB2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624950; x=1799229750;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YiwY39cXkQ8TCxy2UO+LN3GIml4UVqX8JZlBeYNKUcI=;
        b=mKHRh3G6qsSiYHUlxgXSLM8LJSBdzZD2cuuohRD6I4UYlbZ9GEYVb7Frxzmv2PsBS2
         GXauPGnsgS/beqgyYq34NMDOAUtKEPr12hk2sIK6V34xmhXTffmS0cuf4HyoXoPVyHit
         pd5QyY+karrgurzRXuj8IeNRP6lrxQr8juGSI1rFjhxYdMi/hXkQA3czkrcEpWVph4d4
         2R5ycpO3q+yISVMMNuV7y9bDVqoZKzcLAx5azw7VG0dkuNszt3qVmvt+6EcoWyMTdDC/
         viwG1LB2oFCO0ZIY3TMIByOe6bpN3uZnxwpHGYTExg+tIRlmOzXcQeXj0vxLxC7tetG/
         OFpw==
X-Forwarded-Encrypted: i=1; AL+hErGqVLXpnYU+I8AeBSH8a+pQEPTdpzurqY/7Kwu1BY2rzNxiN+EcTXeKsRTP+co/mEqBr5BVqAhjI94IqrU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWe/Hle+xklHP2qHCj1oJtDqArRUZRe0ff9TObd27qe7IDLGVl
	3hLQe0tDB35MaY0KK7OX7SE4SwqIv8TxI7XTJUQYJABHAtbTGwecHB525lHPsY4jPB8=
X-Gm-Gg: AZFdTZfxidm1fMcwDjH76wPKpie6mjwH+1gFAwUIxgtPAq1IHOd/qWublfPny444TJd
	VEnDlHkg90a4J1y7+pbYYlzo6GfeUP0pKHPvKNJ/V+XViMb7hVNakvcWAJIimNlZ7+hPKKnYPqf
	bCxZMLPZLdiQkEy863FKEch5LinM24ROSgL9cDooKiBD0COe0X2aMNrT45QwyUeVpKn9i8xWnH6
	1+5n8DKUNWF1fGjjj3UjWdsI6Gd+NF2FkO4Yv9lapEEfdWh0cigfQyKYNzGouusWSsNf90YoU7V
	iyjoOcpB2FQpxr7Nbrw8Ba+AQm2Dh/AaElwjyBTHjoZusRY20DEhxIxLV69De5AMruW9ViDKB+f
	/nRqgKB+Z81vkXV5dirIaJySlvEpn9JgkdxMKLxb+QvT+gFNjXHUBSXDMMcRysLoYJb2njbo7FS
	1HBC/DTN78U9tc3Bz1PpTER+v9P45pjieKQDuM97kfzqgRZxXHj/w5dODCVc3w0O0CAD+EqBxjp
	7BZFko7r5+aJcKtVJkGGd58kwfNSGQtgbbUwGEMb4Wan2HUgLfYMI3Xe9mgRU2I1R+g9o8D8mSL
	aX5jE+yunlDFOpJIJwMrzIlgReak/cfZP3x1+2PFcQI5l72STmBStAY2yi/gjcEgoMxYG0w/F6B
	EOALo+ynlAmVQ2BI=
X-Received: by 2002:a05:600c:4688:b0:4bd:b775:74f7 with SMTP id 5b1f17b1804b1-4bdcf8b94ecmr420373635e9.5.1798624950412;
        Wed, 30 Dec 2026 02:02:30 -0800 (PST)
Received: from ?IPV6:2001:a61:13d0:5801:c7a:d8f8:a0f5:f179? ([2001:a61:13d0:5801:c7a:d8f8:a0f5:f179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm534857915e9.10.2026.12.30.02.02.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 02:02:30 -0800 (PST)
Message-ID: <97d0ffe6-a9b1-4e1d-9428-2ab5d4aebc4c@suse.com>
Date: Wed, 30 Dec 2026 11:02:27 +0100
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
Subject: Re: [PATCH net v3 2/3] net: usb: usbnet: preserve EVENT_UNPLUG across
 usbnet_stop()
To: Yaohan Li <shunsheng1218@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Simon Schippers <simon.schippers@tu-dortmund.de>, netdev@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222084816.1993819-1-shunsheng1218@gmail.com>
 <20261222084816.1993819-3-shunsheng1218@gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261222084816.1993819-3-shunsheng1218@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 22.12.26 09:48, Yaohan Li wrote:

> In addition, usbnet_open() does not reject opens once EVENT_UNPLUG is set,
> usbnet_start_xmit() does not check usbnet_going_away() under dev->txq.lock
> before submitting or anchoring a TX URB, intr_complete() does not check
> usbnet_going_away() before invoking ->status() or resubmitting
> dev->interrupt, and error-throttling in rx_complete()/tx_complete() (as
> well as the rx_submit() error-retry branch) can arm dev->delay or queue
> bh_work while the interface is closing or unplugging.
Hi,

thank you for checking this.
usbnet is written under the assumption that unregister_netdev()
would make further calls to open() impossible.

I am sorry, but is this assumption wrong, or are we talking
only about drivers like acq111?
I am afraid that is a basic distinction we have to be clear
about and also mention in the commit log.

	Regards
		Oliver

