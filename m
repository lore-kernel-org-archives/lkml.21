Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423657;
	b=my+EdwR6b/oWHRLK0taDbtiocafiP03jYMjLw9975lOreoE3cEKytKWuhzvvpRDpuD1b
	 f4fRdTkoovIKxQhnA3WLkDU69AEUejFezgtVVaRqAWYKG7ztIPXJhfazHpbjcjGcxF+02
	 iw9pLZzS3EY3sy0MZE+77Llp/JMLh7ZW7rhI69hihXtldJ/f76aQ0OU7a2TxBuFwPIR08
	 TyJ932FgX1jT27fx2xmcl4NGLO6JG1eLHdmSHsEoa2BnZnFC2/gNw1KkaZsuJA3wGg138
	 R2FMniL1lWcBdEtYYAG/UCeyD6TdA3Wn9WBnWb5pp0NnEKvsPnDxgAzQ1/8c2AojMoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6fdh9tbBAaOhFnGX8t+eLYuJ61+2kg8wmscRXUGtsP8=;
	b=x9VdGPTMVL9MGMzMuLHpA6WHXMV1gPN1tc1I8Ee2yNdJgrcIYm9ekELufVx1kNSG39od
	 8yFLoUCteIm8c77MjzRi7LxnX1Rjzn8WUntNP92UiHS5hatmmyCrDYPanP/bQ+TdDsZ23
	 uf/1+9ovzyKsnZbFX3oYZY3y0DiSsR5gLa/7/sgQDch3a9vE/uCMnZhTzw/RyY86n04FB
	 fSTlNWsJ3jH7N9pRSTB5ZOilT8j5VfuoZZHa5j6fuxUqC/y4dsWZyxNMY5Gx2WV8HpKG7
	 xlLevzyTlw/8Wl8Th5QAyJnYBA2aFWddaOwbKcIOtCGQnuITaIh/xLp40IOP0qxpKDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0dOHzW1;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C16606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22C16606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0dOHzW1
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b589050416so1801961c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 14:34:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423656; x=1797028456; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6fdh9tbBAaOhFnGX8t+eLYuJ61+2kg8wmscRXUGtsP8=;
        b=z0dOHzW1O3tWTFdLTj28WYlocrZ9Nj0jMdGK9tIbcwsYoko4UlxXi5vKtYv021B+xk
         n4TLbsTcxgWO1vx1aXTGpOmn2N/rk+ZVpb4ZnZ2YPC1/jijEmwid5mGThTZSeF6d9o+e
         FO0TWb77jbJm/v4VkaB1ZYn03olErS/5CfUt7WkNlWrU2LZYQTVUP5GBPzHFKgmwiVwT
         BYTtv2cP94U0EaKRLKLvS4+ZfEGf5KKHU0u5/WfUcGSjaxktHoVrSRzu9f2RNFZd4yRK
         LWhyOunpLXqttayCvIqxhonakz6aqGKIUUjwQx4lGe5sOL3oSeEJNDiYrr16KcQbAFP5
         3q3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423656; x=1797028456;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6fdh9tbBAaOhFnGX8t+eLYuJ61+2kg8wmscRXUGtsP8=;
        b=D6HtQ7+IV11NK1Z8+QNuEq9tCFldZA3nAFsPbZlMDTUHR1yYdKA3yWDntPInLiEBXb
         EdoQUH+/I/wpb8z7yxJfYdSMxXZNrFV9Vm37QNEmrAmPUGrl6TCg6aOYiohDnmf2LqfZ
         /4nTKbr+x5rP/TqrkE9BUtzp5YP0oXDr+VbOHmJEgs3aesyDlx3ltJQE3T6xguLi5+Ey
         6OCySWxxvKHccBggisCYcGw2EyS7/7qDPUgwE9gc8ZM87melu6d77D/vnlGNM6f9OUb/
         VwEVWZp48tfUuXIZOCR9UMLYmzSOah39mMN03Fhj5Wx+6BiColwUawfSzUyCHJecQwGc
         KwWg==
X-Forwarded-Encrypted: i=1; AL+hErF2JZdW/wtPbgZsrQ28IOiBu4NZKSAcydwMyCI3riI0r+Fnnm0cmzuEypzQ6IdFBaHpW8sIV0EfibnAd10=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qv61v5wDFVTM22ceX2TncIvFeicuZEym3xpcY/3wcnV5ZnPyS
	xIhQ03VCHosEHa0IPRK/ntAPrpCo28V++WGi66hUxrid0Y9jlxHbaGZJ
X-Gm-Gg: AZFdTZdk8oa5FEHtjUxf1NMHkbu/7k3xpzwY8g9iZfHwOX1lrbzpvx206jlT/Bd+DYM
	Q9eFEkfgAhVAmaYutelxGyF+JlMXd1DB6DUXTCsm2KCSX2rlLkdmnXeY6X2WBbxxBnZgXzGSONr
	PbP5Laa8Y1CDVlqkPZ5lxt6c639Md0kis8gr06MlvOA7PyDy9vvHwvgUb9nYApPQzvG1aZuKoRD
	JI6BtY7Y+K3kdaC5CGls9ucKPjMdvFs+r6qfSaqePEkpfXT1m9zQ5XcZo1l6ohzJzJFTbIp4z78
	VyomaOd7Ess0970FHkH3ikThvE78rgh+WH4W+0/4QvXuHeEMOKb+3/pBFYkfqhQ2tZefn0TPNTg
	PHNFwzEaat2g1yMWdnAYkeHUpCH4nQe8IxUEBOXxT7soYO2K++v7h5GNvjLDIoEr820UWFvrNmK
	kBX6bV8kzE6/CsXm/boUvCHNkJXZUfyguxZYiuvG2Pf5wQMZ32wSkEFRPuc1WSiqdVO2jFikeI2
	Vw9mtfInwFicEY5ZjUyaW7euy3QoihNmtd4FPs11Mo+ItfXTzehtp7KFOvnIa1317ElNhwU1Cpk
	5ZjFKxc3IY86Mvn9OaelftfPgHmD7U/gm4j8LVtexRbIWEApOKmCClhUTE6jEtycESRd4Q==
X-Received: by 2002:a05:7023:e51:10b0:1b5:10cf:c402 with SMTP id a92af1059eb24-1b5d70cef24mr2797332c88.10.1796423656186;
        Fri, 04 Dec 2026 14:34:16 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm10154556c88.7.2026.12.04.14.34.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:34:15 -0800 (PST)
Date: Fri, 4 Dec 2026 14:34:11 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Julio Cesar Martinez Cibrian <cesarcibrian.ai@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Lee Jones <lee@kernel.org>, mfd@lists.linux.dev, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, linux-i2c@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Danilo Krummrich <dakr@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Johan Hovold <johan@kernel.org>
Subject: Re: [PATCH] mfd: core: Remove software node after unregistering
 platform device
Message-ID: <axM_hLzQYrKp9OtS@google.com>
References: <20261204181605.22364-1-cesarcibrian.ai@gmail.com>
 <axMYwoqm-MtmhL6_@ashevche-desk.local>
 <8d70cb6010e7451c7ddbbfc448abd424@gmail.com>
 <axMgrE_z6sGNbMg2@ashevche-desk.local>
 <axMh5IiENa75aWem@google.com>
 <CABvj1E2Qu-LY+kFKtDa1+fE04xgQn1cPJqNpyiAeNPN5P6GQgw@mail.gmail.com>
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
In-Reply-To: <CABvj1E2Qu-LY+kFKtDa1+fE04xgQn1cPJqNpyiAeNPN5P6GQgw@mail.gmail.com>

Hi Cesar,

On Fri, Dec 04, 2026 at 02:29:14PM -0800, Julio Cesar Martinez Cibrian wrote:
> Hi Andy, Dmitry,
> 
> Thanks for the guidance. I applied Dmitry's series and tested the
> plain removal reorder in mfd_remove_devices_fn() (without the v1
> shared_fwnode workaround) on top of it on my Intel LPSS /
> i2c-designware system: 10 intel-lpss + 3 i2c_designware unbind/bind
> cycles, plus the platform-device-swnode, property-entry and
> software-node-links KUnit tests. Everything passes cleanly, with no
> sysfs duplicate-filename warnings and no -EBUSY on rebind.
> 
> Dmitry, feel free to add to your series:
> 
> Tested-by: Cesar Cibrian <cesarcibrian.ai@gmail.com>
> 
> Moving device_remove_software_node() after platform_device_unregister()
> strictly depends on Dmitry's patch 1/3: without it, a shared ACPI
> primary node is left with a dangling fn->secondary, leading to a
> use-after-free on rebind. So the two must not be applied out of order.
> 
> How would you prefer to handle it? Dmitry, would you like to carry it
> as 4/4 in your v2? Otherwise I can send it separately with the hard
> dependency stated in the commit message. Lee, do you have a preference
> from the MFD side?

I think it really depends if driver core folks are OK with the series
and how Lee wants to handle this as it would become a cross-subsystem
series then.

Thanks.

-- 
Dmitry
