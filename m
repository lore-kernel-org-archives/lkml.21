Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203639;
	b=hufl02Vsw0Zpg4FQPXdsZVZujNU9XeFxtEJQQHZoVr5sWH9axs7DomP02nqhQ54FrEwB
	 I32rBjBqlcAf+syW3fnuAofEcIXlAqc+6JTbJzqI+2mfcDgyOyvNhwOWOnxeN3R5QGpAH
	 zIbELozqtZXwbi9rru3+WADI1sEvId3vDPdJyM1oRqsc54AQmgapITPNJy3aL9rx8RYQY
	 d8ApMU0hFqdO7i6ZMlY2hj8EhOm5LUYkQp1wJB0jS6EJAKTE6FaTl5xu+Ok4Z0vvdWP0k
	 AR/Aigj7qObRHEMiZt8679XWTAWFXAByGNhbeAEjlRcJuiHYTEyOz0VYrFWhFeCht0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203639;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xjfzN67tQ67gsc/gLNmVqM4nB5K8Z8mxHFjJ+4wiOfM=;
	b=0PuMrPOg+PUMiKA30OcF5Cgx3VnU/+g69woJS6yQUjN7ygqxhAPIy6k3buyer5JpEvWB
	 SzprN3S1n1yq71XU721zxCZqOwLZJH8gVTwT9RDqu5J2NEFRltyIgHEE5pjdSvdXslQBr
	 KS4yNNzrH8rcITrkQvKPxhS/ZaYAMYzCQ0QTz+S/u4wOK8vQcobfnsB60yoF5kz1al8Da
	 8SUV4FOrryQV93udeueFtlrKPE/DdE4WK7Cyn37QKi7Pb5WqZo+N4VdwvKESKaRWwV9xB
	 wsfJuvQ1Irl9xjOabWMZZdQf+y1Tm/WqhZNzTcRZ283xGdBjDcpETME6JJfs3XZbd7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZMgSRA4n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F120A606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZMgSRA4n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BAB81F00893;
	Wed,  2 Dec 2026 09:27:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796203638;
	bh=xjfzN67tQ67gsc/gLNmVqM4nB5K8Z8mxHFjJ+4wiOfM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZMgSRA4nDng6Mme4LOAXV0xU//01nXm+8hRjyLhVAaG8O+EYerlv88TbUkMEebPIk
	 tnad87JtjI/6YSHoxZDcWla2E/rxiAN4blN65/4ArNGULgNmCataLih8kn02Odtzl9
	 g16OLL7b9kUc0b+JyoWNo/jUMjgRj9UPtcfM6zkI=
Date: Wed, 2 Dec 2026 10:27:15 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: srini@kernel.org
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/5] misc: fastrpc: patches for v7.5
Message-ID: <2026120246-jolt-immobile-4203@gregkh>
References: <20261201232603.537558-1-srini@kernel.org>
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
In-Reply-To: <20261201232603.537558-1-srini@kernel.org>

On Tue, Dec 01, 2026 at 11:25:58PM +0000, srini@kernel.org wrote:
> From: Srinivas Kandagatla <srini@kernel.org>
> 
> Hi Greg,
> 
> Here are few fastrpc patches for v7.5, Could you please queue these for v7.5.
> The branch is based on char-misc-linus as these patches build on top of the
> fastrpc fixes series already queued there.

7.5 patches should go on top of char-misc-next, and so these do not
apply right now :(

Should I wait for the fixes to be merged first?

thanks,

greg k-h
