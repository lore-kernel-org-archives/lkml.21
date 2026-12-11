Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032165;
	b=ozmFUsTP1RdrtlHds7tVM3fOQoZW1TqxKLKaznzBt5QA5UWsunv6VRRwiqCFWBIn+JWc
	 3gYGjDsZEw7DWzltMQFf+hCmxw8hQRd/wKyBOVJE4br1PUoHleV93AHM3ZikXSHql6ZIU
	 TM2sOhgfb2OKo7My1utzS+NMt8EQR4veGWFW67OTg/wT4wAYI4BBgxT3CW0jigqbb9g83
	 YkkJjYp8Zen2Lhvk/jXRYOIQvUjNQUNZRAv41uVT/639664oU5xhMvQ3aJI810j0aMd8m
	 Vxddu9ZChIwN3kQ9Tqy7gIItg8H6sWoVB22cbFI/nOnQeV5SWt//W80Y11QVXF4wz5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032165;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=epSK1wKbe5+l7wb+rJMVzpwZX1hizbSgrEzM2Gqaj70=;
	b=n2BkW8JUHRDW6FLceHslt9VxhIxwMi1FeM6Fz8MHIq+nHSsK4BVtil5UiariDOWrYA+z
	 6pY4eI6EphmjuPM4MwltisZXODIqjBDXs7JTIomjlLfImGArX+s5q81iSwDp9HQiFUK3R
	 S2qQAJ0ACM9npnMI/WrETQXnGzpG90cERolJ52xJXuJMHgkBptCIeBXzDB2JGNMVEOhWT
	 M0rVtgGtlcqHKzFqAyoze4ktagNRxnN+ozjVdGw4NtiPrpP/oxaS7D+6OicqoiiqoWlly
	 MuL3X4u6jE7UC845C+deq/5VrAjZPwm/LZde45o5lCZRdukjPI81FniMLqCIRki6lxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=S94RwVkg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBEFE606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 23:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=S94RwVkg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 402291F01562;
	Fri, 11 Dec 2026 23:36:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797032165;
	bh=epSK1wKbe5+l7wb+rJMVzpwZX1hizbSgrEzM2Gqaj70=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=S94RwVkgU7YsZyzllNUjDRHN8ib7veJ+Pa/WRDski4Bk7YmydBJYEunxM41Jx8Vxf
	 jgdMtU0aMXI1hmFqU9W3en0SRJTNSGPKLvkZQawFzxGNEwOkjCHJjPajJdEji+HfPp
	 Hl5/OxnwRgQxb8dgFaqshuxF85MKK8yUSuE9oiZE=
Date: Fri, 11 Dec 2026 15:36:04 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Felix Huang <akafelixab@gmail.com>
Cc: linux-kernel@vger.kernel.org, stefani@seibold.net
Subject: Re: [PATCH 2/2] kfifo: add tests for kfifo_avail and full-FIFO
 behavior
Message-Id: <20261211153604.60ddd8766b4a5d58c18d61cb@linux-foundation.org>
In-Reply-To: <CAHqDnwsp+CnmW+YWq5cbcsa-Qy5t0jGF_Gpipdf_NG+qgtSY3Q@mail.gmail.com>
References: <20261201-kfifo-kunit-tests-v1-0-8d2a4ff45ad4@gmail.com>
	<20261201-kfifo-kunit-tests-v1-2-8d2a4ff45ad4@gmail.com>
	<CAHqDnwsp+CnmW+YWq5cbcsa-Qy5t0jGF_Gpipdf_NG+qgtSY3Q@mail.gmail.com>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 7 Dec 2026 01:43:53 -0500 Felix Huang <akafelixab@gmail.com> wrote:

> Hi Stefani and Andrew,
> 
> Cc'ing you for review of patch 2/2, which adds KUnit coverage for
> kfifo_avail() and the behavior of a full FIFO.
> 
> The series also cleans up the existing kfifo KUnit tests in patch 1/2.
> The cover letter and both patches are available here:
> 
> https://lore.kernel.org/all/20261201-kfifo-kunit-tests-v1-0-8d2a4ff45ad4@gmail.com/
> 
> Could you please take a look when you have a chance?

Thanks.  It's late in -rc so I'm only looking at fixes now (trying
anyway).  So I'll stash this for consideration after rc1.

Sashiko had a minor suggestion:

https://sashiko.dev/#/patchset/20261201-kfifo-kunit-tests-v1-0-8d2a4ff45ad4@gmail.com

Please take a look and feel free to send a v2 sometime over the next
2-3 weeks.

