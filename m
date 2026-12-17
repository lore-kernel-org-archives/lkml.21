Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504634;
	b=FgYQ8ahkhR1nhQB86TuwbZ1D8d1XgUBZfAboPpdXuWp/nxcQKJUiCHnUINX52b7i+wNU
	 Tr7yXFV6BZX3KU7q6YcsnjqQsmHR2bJjutYb9guMIskyLZftJakIvXQmN2DwbOozwg9Qu
	 V/0R9xXOLA51MMZe9buXM4qZFP/ROet4jM/gDVtDKqlfyhZDbExuEzGg34geEDrKR0LSd
	 4Mgig8HbNKUy+iA3muWxF+jPm3e/txCfLM52KSaLVE4FQs2l7rvr8SQFGXkWVveGGZDW2
	 gfGvVdoMROPSxXX8tYko0U7Yr4YxcTh0wX90R9NzmoC+6GA6wMY5TyvPF6WlygSAXOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504634;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mTXvrVSp6MgWv4+XUIcX+LowxkIumxrH6ttkRYdrpIo=;
	b=yxyMZpHYSd+fNwjqEz5NpiUmu2LqMzYZG9/Xvcck55jMPFpW9PImKCvlotr/zq1oNYHu
	 VmVAo7mpbliAJttN9zdrWi3S/c727P/xvWNAY2vX1ynCCLCQD/jZJ462s/P54U6sDrJkS
	 G00H1f/mwn86AzD8at9ANcbZLj+OgrrTW/oHndAT0CxRnM1fEvVGQVGJ3sNsqUZFctXRT
	 tlMZwCqDgVGZHwPynOIuyDwJ72V4NkUQDCnMFy0fCrWRjF2hbxA2Oc6epsKS8E6Iya3Jw
	 SF66uzRWmc8XrhBULqIvmIyq2Fu6zjqpSZz3tYX17GZc62yWtdz6g5Ue0NnJ1Mtc5Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eI3S88v2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C11C606A331
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eI3S88v2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 515DD1F01565;
	Thu, 17 Dec 2026 10:50:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797504634;
	bh=mTXvrVSp6MgWv4+XUIcX+LowxkIumxrH6ttkRYdrpIo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eI3S88v2YZ5tolpFQdW3VOeyDCn3kfpmMAJCMcoyxBv0YcJAh7L4PaWj3yaXcZ2RT
	 BvF6hbr/zIGnb95SQxkYMNw+CDmOc8vzDHiKUojpzNRLaU8TXKhwwTsoLaKENxEOXH
	 8OSm1bclEG9zdIfvgzXQj9WLw+LIQHMNFDtwNhIWEtpOdFLP2+/NeNEagIjr5KnZPl
	 v92GKfE2kfIOI6AOEYDdKOffN+prXExeutkGz+DwXg2lpnAghg4iaL7ySRSWQMtSYX
	 j3oEnwnm1x9REBJilNPu513A9ZEiFedKbK2V/1KsZvRW4SacF5WcNjAXoAkJGaB7m/
	 ddWtSzLTKqc7A==
Date: Thu, 17 Dec 2026 10:50:29 +0000
From: Lee Jones <lee@kernel.org>
To: a0282524688@gmail.com
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH v11 00/13] mfd: nct6694: Refactor transport layer and add
 HIF (eSPI) support
Message-ID: <20261217105029.GT87716@kernel.org>
References: <20261210091813.2572606-1-a0282524688@gmail.com>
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
In-Reply-To: <20261210091813.2572606-1-a0282524688@gmail.com>

On Thu, 10 Dec 2026, a0282524688@gmail.com wrote:

> From: Ming Yu <a0282524688@gmail.com>
> 
> The Nuvoton NCT6694 is a peripheral expander that provides GPIO, I2C,
> CAN-FD, Watchdog, HWMON, PWM, and RTC sub-devices. Currently, the
> driver only supports USB as the host transport interface.

Please at least respond to all of the Sashiko review comments.

-- 
Lee Jones
