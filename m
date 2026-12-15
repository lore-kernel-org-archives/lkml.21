Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370334;
	b=yhZEy7k9Vaxqlb94FUldMCJE8nwIKjERihba5iRcQkZYHnay9VVcOiMpB9oXf8+sNUaT
	 832gVi4jKf8iUZeyZpAFYh9RbWG6lJYE7ROXcZwo+DmkdTHv5qixHbL0g7Ijs3IE0mf4+
	 Uz39yM/+9yzqlmTboFS4a8PW/R8j/ucxRd+++IGCx0wCoIFThcQtR36SoCQclEIBVxiKI
	 fYmcF71JYlW4KLRhf8DepCT0tYfiHdk197LDw9kqj6BllhigeDErGOzaNZmW1R4t5vXE6
	 kNHpAkBgKVhkeEfQrA3HVfbEf4K5MSR0LPMQ9wQYTmrglwWTPMEym6/8XbIHKytHNKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370334;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=BsKGid+dYybKkuMxoT+h+jwWTrDhvySmRGJFnnUVK70=;
	b=qicnxhfgz0RFRI5IOE5zNu2BjPGVK7qjxXANB2tUBp30HyCmHrU2NyBKNQ71pPIMOChB
	 KT1uQ7/ecpG9E9z5qBiBKigo9GB30nA7MhY2PT19XzUFc/Z41PcMhNDcVMFwPlYypWxKv
	 waFvCIIEz+AIui7EFrpM78kw6Z+XObX1wUNEKVF4CLrfC3C/Z827yMEqj7TvuCd/oVOZY
	 cmQQyUFc51W/7yrfNlnDVHZc63H+2FaIpIbdJi4hhYZBhW86G5k3HcpgidLy4llPBRw9U
	 ESfTuJ5J8mXI4L8U9nF6PV/UoC0g7r00Kpxjio2ut1WpGJvIgb1o59TPyAHU0dSdaIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=drKtmZU4;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1663B606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1663B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=drKtmZU4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=BsKG
	id+dYybKkuMxoT+h+jwWTrDhvySmRGJFnnUVK70=; b=drKtmZU4vSVOx9qvX0tr
	oU1WJXI1juiRM2TQ7rWQW2Tt7LENJ/r34cC5GN4F8ZBvEu3l/Omkiq67O9MOWO67
	9sY2aXKij7ODZ9sQCs9BIxcpypSRJ30at9/Eo5YbuY/7KcDcu3VKcboTfkex8M7F
	5E9Q/If80+LeCtH6mp4OlFg70TiK6VdUE1QqVbkEM8L9low5Wtdq25jcUTXTotn1
	GTMi7IpgN+0DTaGasvvAikUr7GJC2bKWC0onAlFp38atVs6R/xNgVHN7cHvFHPWc
	gx5t3ofK2ACtrxQroj60kXfFHwF3vE8univYqwk36qhQ13K9CPkG26DiO2b2KEDN
	OQ==
Received: (qmail 778130 invoked from network); 15 Dec 2026 22:32:10 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 15 Dec 2026 22:32:10 +0100
X-UD-Smtp-Session: l3s3148p1@gIwM5LJiPLQujnuH
Date: Tue, 15 Dec 2026 22:32:09 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Marcus Folkesson <marcus.folkesson@gmail.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 2/8] i2c: mux: add idle_state property to i2c_mux_core
Message-ID: <ayGx2ThOTEi75Ubq@shikoro>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-2-778a12cfe93b@gmail.com>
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
In-Reply-To: <20261015-i2c-mux-v13-2-778a12cfe93b@gmail.com>


> +#define I2C_MUX_IDLE_AS_IS      (-1)
> +#define I2C_MUX_IDLE_DISCONNECT (-2)
> +#define I2C_MUX_IDLE_UNKNOWN	(-3)

Very minor: my gut feeling tells me that I2C_MUX_IDLE_UNKNOWN should be
-1 to ease debugging. If the default value is -1 / 0xffffffff, then we
can see easier when states move away from the default value. Also, if we
add more items in the future, the default value is not somewhere in the
middle then.

