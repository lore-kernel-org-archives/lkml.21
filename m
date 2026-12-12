Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080422;
	b=MshDTAAjHpYObBgngPiT1YxTBuTG7dRDE8o38vg96n6c8C0o1lGtpV807QcW7TF4BJI2
	 5wKecRYS2lvzt6uCdo2GPviauIRUXb+Fk/ZI6zOV6lullV/ZRGmD33Jpb6aHOXU+t4oUd
	 O8OcZXBakt5lLbEegn2coD2/NSkZKtIMDC3++PyOUoqLm4IuH5m7FSyqNUa5X15hKj/52
	 HDM2Bug9CKV0RHhIXbQVbarVnVXPSUz+jGv+oxcSXXSnc5315PK9hEcBWQJHBWPfb2Ffw
	 IxO0F5mGNbLYMo+c+q7NJUWuaNzwHVZZTwrmqCXU6d5KX061mbe6G1i1nZUclWN2Ffg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080422;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=J0UhcE6kpFwwn/ThoRXNTlvIq2OaEuaWba4d3vd6P1M=;
	b=FbIyFO7TPMx9Ekj1PSDkv/vW2RB4RypdA4WrC059Eb3vhRorUr9Bj/J3W9FIp/Z6vU4W
	 IMnIIQVEuHtpYyG32z7eoCtHFlu6YgoEKXf2QotSSX8y0m+p8pBfmQIghiiRGcei7hhNH
	 Csa4BoT0+EmmKbwI7yrW7Nx/SYglZLwvNlscNSIcZX0EuHFu0ZCz2VgT4I3EGwdZanP4y
	 y3QnpCxr3+tFUILj3rpxeD3o9CP/qXqZf3Pakj/RsDBnBVJ4+d9qlLHRMA+JHGUK5FjdC
	 qxzw9gewE2jToIABaXlxpf1QkUEZXWlJlP1r80BTT9NOoVbuW9VOHtVZRYBAYfyS6ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHrTNxSO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B45606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 13:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHrTNxSO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB8321F00936;
	Sat, 12 Dec 2026 13:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797080422;
	bh=J0UhcE6kpFwwn/ThoRXNTlvIq2OaEuaWba4d3vd6P1M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZHrTNxSO35nOff+vVoVDGsYRY067SFEmXhu0LmSNmqz+YR6ESQ3BKtiFm78LVPmqP
	 EFOfA5PHOiaf5SsSKnfPQAJJ/PhHXXDCK1kdNVuTFNjdxDuzoY/O96iWMcJRoi59Sz
	 1WCconMq2Scdl1JMvWet88n4KQzujJOJtQrhDWzSykz8QuW5RQ8YNcJMkXWvMgqMn5
	 QxPImh/AMxZioaOHBFgfcqarUEi1SUcrpcMQgOt+ioWOfc141yp+vUgtowosm/o07J
	 LM86VWX7uGp8SPSai5LDPd3ZLMAjA3ma1Da2dF9N9AgqHQSCfMmjv5eeg1eVhGGIpI
	 gmh4LdD80kIFA==
Date: Sat, 12 Dec 2026 14:00:15 +0100
From: Thorsten Blum <blum@kernel.org>
To: Tarun Sahu <tarunsahu@google.com>
Cc: Russell King <linux@armlinux.org.uk>,
	Geoff Levand <geoff@infradead.org>,
	Masakazu Mokuno <mokuno@sm.sony.co.jp>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Paul Mackerras <paulus@ozlabs.org>, helgaas@kernel.org,
	Nicholas Piggin <npiggin@gmail.com>, sourabhjain@linux.ibm.com,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v4 3/3] powerpc/ps3: use put_device() on
 device_register() failure in ps3_system_bus_device_register
Message-ID: <ax1FXzrm09qRBKzU@kernel.org>
References: <20260904171610.3342398-1-tarunsahu@google.com>
 <20260904171610.3342398-4-tarunsahu@google.com>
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
In-Reply-To: <20260904171610.3342398-4-tarunsahu@google.com>

On Fri, Sep 04, 2026 at 05:16:09PM +0000, Tarun Sahu wrote:
> As per the kernel documentation of device_register() function, it is
> important to call put_device even if device_register returns an error.
> 
> To follow this guidelines and properly release the resources after
> device_register() failure, call put_device() instead of kfree()
> 
> Also there are in-function-defined struct layout which make struct device
> (core) to be child of layout-child's member (layout.dev.core). Also
> definition of struct layout is not unique across functions in the driver.
> To be able to free struct layout's dynamic allocation via put_device we
> need to make sure that the core's release function must call the free
> on parent of core and the parent must be at the location 0 of the struct
> layout which will inherently free struct layout. This is to not
> complicate the code and keep it as it currently implemented. To check
> the location of parent at 0 of struct layout, I have added BUILD_BUG_ON.
> 
> Fixes: d4ad304841a9 ("powerpc/ps3: Fix memory leak in device init")
> Reviewed-by: Sourabh Jain <sourabhjain@linux.ibm.com>
> Signed-off-by: Tarun Sahu <tarunsahu@google.com>
> ---
>  arch/powerpc/platforms/ps3/device-init.c | 83 ++++++++++++++----------
>  arch/powerpc/platforms/ps3/system-bus.c  |  2 +
>  2 files changed, 52 insertions(+), 33 deletions(-)

LGTM

Reviewed-by: Thorsten Blum <blum@kernel.org>

Thanks,
Thorsten
