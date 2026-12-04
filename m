Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796357320;
	b=XQiyWnz1LeEENLGVvUBAdmB0lp2Lj6hreRl6uIUTcrEAJJ+GiVFJuXQRtjDOLQDFtFn9
	 GOZHk+6rIPhSAdWvuy0AOzFq/icwFRu7K037Kwx92Ik37/aOvYGNWYcBfDUCBGjf05CB3
	 F4MgQYmRMP65Z8o9kfOXQyGwxrL4w7bDRhC2WH47+w/t9SqARVYcK88mg4cpVNMEK7tQt
	 ewjQedyeR+Yng2o+8KpQuzXVLxqGPsISE/gdvC3dikcmc5I4lBBRzXHp9FxqSduIVfjht
	 WQ1+tQAkQEhYH1U9x8cz+0h7GBjoAX1vrc0iiH81P1r0oYhpG01QMk/nvRi6DWV5PNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357320;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0JFnRwmlJdUK9sGu7YmnsEtzjik/IN8PB76nIp7zrMY=;
	b=tNur2A+SSSO3RsLWX6pNkUQLd5o9P22GbcpzdjMbbYEuMieEulibE/2JvZ7E2R6lyFsS
	 P0agMyiaqFttHLWbYuodRa2jI221Irg/Yu1j0ulWIkxx5mh4vNj66PEd1EAhCjdctETEZ
	 LNilcIezLxhSOuSHce7EpsXzsWn2fjD1eieHcYn05H4ERvoD4LZcm4MS/VAnJDOdBiSWP
	 X4Zo6FU3meZI2uuF1lN8QyfJMWImRBssOveDInJDXGPJphdSJZONhvhJRXTpGtAZT7iNH
	 m3hgADa/W0+pY6LuFYgEFkMVozsL/KP1YKZYu4wS+sM4oNcv7X77kJBVVl9X2Hx3Mbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iAIxomvK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB3B7606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 04:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iAIxomvK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD9751F000CE;
	Fri,  4 Dec 2026 04:08:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796357320;
	bh=0JFnRwmlJdUK9sGu7YmnsEtzjik/IN8PB76nIp7zrMY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iAIxomvKjn7oJa5yjQFo9DNPcp27btLl2JMq3EyHsUcD44+JjXGm4WnLN46Ktr4KG
	 48zQQ6QfHV0fj1NbqjnEigLNi6wkdAmSap7cPrtnwITtDIoGjz99BwNEZDOAzhzalI
	 5nyiSzdpg820PS8PfCbMnH8ZRLRWYK+atxJDWMG0=
Date: Fri, 4 Dec 2026 05:02:55 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>, arnd@arndb.de,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] virt: vbox: Do not report user namespace root as root to
 the host
Message-ID: <2026120451-dismiss-crisping-5a6d@gregkh>
References: <20261113090758.87172-1-dennylin0707@gmail.com>
 <aa4fecc0-60f3-4888-8a78-64e3efb7e096@kernel.org>
 <CAGEkeHeh8sQ6FzgEtDoNeqVtEqadDZJSzVOmOCLTJZYkm9eK-g@mail.gmail.com>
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
In-Reply-To: <CAGEkeHeh8sQ6FzgEtDoNeqVtEqadDZJSzVOmOCLTJZYkm9eK-g@mail.gmail.com>

On Thu, Dec 03, 2026 at 05:03:32PM -0800, Hungyu Lin wrote:
> Hi Greg,
> 
> Gentle ping. This has a Reviewed-by from Hans. Could it be picked up?

I see no context here, sorry.  Remember, some of us get 1000+ emails a
day.

Anyway, I'm digging through my queue now, already processed 3000+ usb
patches, will get to these in the next day or so "hopefully"...

To make things go faster, always help out by reviewing other people's
patches.  That way yours go up the queue.

thanks,

greg k-h
