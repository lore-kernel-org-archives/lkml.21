Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287490;
	b=eFt4bbzXfbcZ8xyfZCS7+XjclB00s+azQ/SQMv+66L+/02KlV4hrgP2qYWjpSjuhJV+R
	 MZexSNl4cqm4RfIfydpFe23t3oL4Ktq/h9APiCjfXPNOJBnU/5P6aD50rTd0nzssvy2Pd
	 mwjDC5f7kaqCZB/jPC79b0Lg0Ydt01GJp/M6XKMulSl9m8mh9o5Fv9feO4nJQKeZ8BrNF
	 7NhCJbTAmkqqZWcoPAfpsYFqQ4KkO45XO1J4Cy+iU3c1AhUvJA6pBvWnD+GZMW7ptdhIk
	 PrKxPAXTV7o1ylRNNc9qwfmU+WT97FxUeeNM/7s9NzDiUo0p9LvlEzTJhjKYGWBFpzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tVxIHMAv2e8NTiHGmWjMKpPXbO/3/c/H8LoVbNVKlys=;
	b=mgfAkopvqhimu+MHlBVAGhcfzuRIiN5LmTYaOfHXsvC8M5bseqO0ChCTIi/SkX2pnNCf
	 qOMQelvUebQ8bkMiUe9EUmlRr+qd1+y1YL8SyRA2cZ6/o47IpcMw62nSLfkM0YXRk7eYV
	 hUrnPAUSLt+MMQX96v8wZTJ0OCLN9BHLooIeUVDyiGWLTwKz/sr8dfpBKDup4RGTE5JNn
	 3YnoEp/wqRnwWY+AK/6OGsbKyNG1AyGH8nE/PW9lWc3XTLyE8EfBWOy4v4tZWRuTOxyMd
	 X/NdXvWvWvqz/Zu58c1IfrpzgwaJOf/LzJCQY1ghI0YwyZTfIfI79HmvVc1BNoCJyDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=BNAwONqH;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70DC5606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70DC5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=BNAwONqH
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c4d581da0aaso1896934866b.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796287489; x=1796892289; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tVxIHMAv2e8NTiHGmWjMKpPXbO/3/c/H8LoVbNVKlys=;
        b=BNAwONqHPUPsVK5D5amJ2Mjov6BI7tzHXiXJnpPMVQllom5zj0zo8iFQegh30ZPnkc
         n18QWxdt0OKLl+rZwX2V1v49KHdYxca5tDd8OkHW0SrAW+Y4GnS867hif6aKU2zi187d
         I3zxRt7baz0p+z1/YBuCO3MzL8Ko6l6wETLbhLpFGGG/ki8ldMfyW3xJk3oxr+mA+2UQ
         +apLSfZGUzToGG5rXitWeVLl0/F+AKnSukwUC+p2ivI1ddiEpwdfE1cGEE1T4h83BO+X
         ovKbKiue/8y0Q+OWU0svihwS9WPecThPIGxSqignrQ2IfKhfctdFzqj38o2QAOqvfxFq
         seaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287489; x=1796892289;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tVxIHMAv2e8NTiHGmWjMKpPXbO/3/c/H8LoVbNVKlys=;
        b=0Svrdbn5fLosrALpTbaLYBocvlPDmCg0b8Yx9dndNGYKADcPGo6MxI5IWQ7WMp0ACz
         HhiEvZJ8Gpve85ZsZ5SmIj2dcqtNOayf4on3MpQMFX/q++d04LPdR5M+IQgzEQVQl5hd
         xZVwxW4m6Ddg+yrtxq9k2cNx78Z66IMrxK1jb4W2pIGdKThL6oBT4/gKdpawrUYmwsPc
         O1k3ry3tkAgPDnbMxVdSLDzNLIyOGSEE/nmRXheZJx/n+fYRmoUxd3bvX8ZULy6RBzt9
         JT3zeY62HkGAJn05Kgy4uMRJAXawI3RZQRsyIjvr4rRyIfP+fqhv54xo5/aL5eB/Cmxs
         AJIA==
X-Forwarded-Encrypted: i=1; AL+hErF1PosEeNgVy+oFb2Zv5EAlsM5zzbqbq/WcqQc1zkCbmnjosLHzJKrF7pHW0B43T5OHJ7l2ejvC+61at3s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xCRP+ph7gDCWXW+ZgJaQldyd4jeYQoZZSSRfEeQtAkgbb1qJf
	PJ3CtJzO057fYWPUFRFw1NTJpER16f5rOZ272x4TNwdMegyRFPQIzYI8teVzKbrYczU=
X-Gm-Gg: AZFdTZcJsSPP6MMufl1Ht0Pj6O/hPXoBid5BoYzao2OcMJ2ELu1lDerRKLzEHZXcPyM
	g7t//ydPOS+Kj0Crrn0iim93dD0T7TVYWCp5YZ/12lNA/wJvWd0Sua5/QFYFVJg4auNFDERZy9y
	hrlsRDTfGRIWm3n/O1cGkPqQR4QrnG0e5JHmjEzkyAmwu2/9gsM74hL2UGpryxE5+V5NQZMLCsz
	sjMhA7KVplsiDCtk6R3oUx83KkZ/kkhAtiG/bXAxyg98oDt2yjR2mSlSvqt13CPN1X3GdAJqmXr
	kBGKpEVmWig4DvbFON87/lIyj+oY+ffoEuJfAXJVPkZv9MLxEuts1lSivovQHFcxNZEmtUA8oxF
	tP8bygfBrK5MjZW7PQCXQiD2SVkYYteTLhO6pMwDYaL+isb7sLLVO29SGYJKeFGQBVJ3O8eL2Qi
	ly+koEDH/X/WOjzqyZJAh9YMMQSXfq3wXxfgMqFL39uIFSbKKepriy7Tg2tCyI7Mirx1gLQoxV4
	jQLcWt3+zKYDOxD01Z1aJ4no4lswvB8lb2Q0U+6aJccU7jqwblJpZqlAUevKw/Z5ynEpUE4wUHw
	THqHLZ/ZIhUWSq4dAilL1QvO7ml6hhs2PsF+6yqZsC3sXfRzVNmUDFANUJ5tp0gRziinpymC
X-Received: by 2002:a17:906:b296:b0:c40:4965:72c3 with SMTP id a640c23a62f3a-c513aac36eemr2449948466b.19.1796287488838;
        Thu, 03 Dec 2026 00:44:48 -0800 (PST)
Received: from ?IPV6:2a02:3035:e88:1d3d:72eb:de3d:b962:a322? ([2a02:3035:e88:1d3d:72eb:de3d:b962:a322])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5251482fddsm5478366b.3.2026.12.03.00.44.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 00:44:48 -0800 (PST)
Message-ID: <73cba3ca-f937-4588-9a00-28d178b4f76f@suse.com>
Date: Thu, 3 Dec 2026 09:44:44 +0100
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
Subject: Re: [PATCH] usb: cdc-wdm: fix double submission of URB
To: Timo Joannin <timo.joannin@gmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>, =?UTF-8?Q?Bj=C3=B8rn_Mork?=
 <bjorn@mork.no>, Greg Suarez <gpsuarez2512@gmail.com>,
 Gui-Dong Han <hanguidong02@gmail.com>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 syzbot+eb8f169da355a394fe04@syzkaller.appspotmail.com
References: <20261202210431.242596-1-timo.joannin@gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261202210431.242596-1-timo.joannin@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 02.12.26 22:04, Timo Joannin wrote:
> Syzbot found a bug where "URB submitted while active".
> This is because service_outstanding_interrupt() doesn't check whether
> WDM_RESPONDING is already set and allows it to resubmit an already
> active URB triggering the warning.

Hi,

thank you for looking into this.

> @@ -491,6 +490,10 @@ static int service_outstanding_interrupt(struct wdm_device *desc)
>   {
>   	int rv = 0;
>   
> +	/* don't submit or consume interrupt if URB already active */
> +	if (test_bit(WDM_RESPONDING, &desc->flags))
> +		goto out;

Are you sure we can divorce testing and setting the bit?
It seems to me that this leaves the race open the open way
round.

	Regards
			Oliver

