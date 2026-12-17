Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504682;
	b=IlfgnKM5FU2eEwbSQIZ6wpNytTFJxYBYOO59olS+t++zMpx1mOY4IvJ3DyIdrzgqgFkX
	 GPDpfhnq9fRAxXCLRD2ATjSEBKyD+vNmv0SUmxJce9maf7RgJ1G2n2RULcsbzHhNbq6tI
	 xQ/qLXz1JCNFcK3OBmf87vWv2XRR0L26NYOS9LSBkcOF5KHCKK+OKbKZsAnvKE0/4I9VA
	 9/+hETuz2ymB/2X/0bYz1leVDVZ9wQYg1wkdPt2c8VjH8wEr7PcBHzS4fARCb0oKXZZSX
	 rb8vws7Z23f7tSrLvzoLWEXOJSYiCRB6arZzZBKNaMYIzSZMX1kqXUBmAyfMDpmdcXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504682;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nlncsGNW16vltsIXyvepOOJR5rpfqG4pNPkKKa3n4O0=;
	b=C9KoD15tAXNvRggNr+oilpMQsAtsGC4cHjjhu40bDxhkoD8MFZYllQYaGohtSakgzewS
	 JCI/X6z0hU7v0a8wHx0oD72a8B7kwHRh5x3usNUDwduZSe0NTtBwkSIsj4D3QTihAhd+d
	 hupU7ZzRkpItEniLjMgSZORonwhwXRQQiKngTXthhwDeTNA/GaB73m2QNqmJos8GmuiZL
	 Lm9rq19xXX6FIq3Jc9oATjwS7ZOxPW9zbfwP3XTrKLuPFwRxXbe4OVVmERBBv+DGViK/L
	 Qvz0uQPIXUGZZOBbIcasxOnOOiZTkx5aACvEZ7n+ja69Xrj/ywSFo+OLz1aUBla+qjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJn+y0sb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3761A606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJn+y0sb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25F571F01565;
	Thu, 17 Dec 2026 10:51:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797504681;
	bh=nlncsGNW16vltsIXyvepOOJR5rpfqG4pNPkKKa3n4O0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GJn+y0sbsgtCHmDXzKP6NjaDVSbbdP122ykp1duX8+aSrG2pCW8YDHNBv7QS1GZQ3
	 eKUEiRuGDZxppkinFPbi+fR2bsHhZopuYFoLPlBasdVuxnw9JM/i76iClD1R76WQGJ
	 S1/jRm0uwudrHF7fGfe/3gWra23voew1vKsCNrguV/aZAuP7Fiz1nXZOYhVVdlg/qq
	 5BX5VZqO+Jy3c6Yh2qgIT98hDyQE0cBk80Js+KLT1VRqjK/GcBzGmtuVvFgKZsQ8YX
	 XoyglxLuP/+YJjaZ6LAC9YV1TyXmD86HJX/Apq0Db60ALvZHdHNqrTLDMuKTy2Z/5D
	 vrpz7lnYHjhdw==
Date: Thu, 17 Dec 2026 10:51:18 +0000
From: Lee Jones <lee@kernel.org>
To: a0282524688@gmail.com
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH v11 00/13] mfd: nct6694: Refactor transport layer and add
 HIF (eSPI) support
Message-ID: <20261217105118.GU87716@kernel.org>
References: <20261210091813.2572606-1-a0282524688@gmail.com>
 <20261217105029.GT87716@kernel.org>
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
In-Reply-To: <20261217105029.GT87716@kernel.org>

On Thu, 17 Dec 2026, Lee Jones wrote:

> On Thu, 10 Dec 2026, a0282524688@gmail.com wrote:
> 
> > From: Ming Yu <a0282524688@gmail.com>
> > 
> > The Nuvoton NCT6694 is a peripheral expander that provides GPIO, I2C,
> > CAN-FD, Watchdog, HWMON, PWM, and RTC sub-devices. Currently, the
> > driver only supports USB as the host transport interface.
> 
> Please at least respond to all of the Sashiko review comments.

Also you missed the MFD mailing list.

Please make sure you Cc it on the next version.

-- 
Lee Jones
