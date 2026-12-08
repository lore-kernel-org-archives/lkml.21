Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.85.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717405;
	b=0hOBHXfpyWC6I44v3QphPn08cc2aTOgF5P2wQiuw6lW1OdQY3hPhvNVoJkNlZb0PetBl
	 EwYUbd8xzzV/e4w/NK6/GrbcdVFn/+LOPTVW5aPvLvd1156IuWY+/+pjWWcZOWL92x4mu
	 J4SnGa5yTR/4sEkqXU3NVet2xMautQAgGb2+jrbrmIYIz4qNLY4EESuj4FRlx4kJ7ptOk
	 vD6RvhxfQWdnEcO9EM5Rvbbqg6T2EqmujOXDTJ7V8T9xSRM3AFOVHwE+uDnlNvHdA0GKy
	 WhvcaGgJa4IHtZcDO4sS+RNR/qcCJW0FusDlSH1h1NZhIx9m2bEWp5/I0a7ExYvOtgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717405;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=q+6xTFQENw/x5S3VAW7I7WE6hS7iErsSYC7CfQQ3jWE=;
	b=mwha49M7/bDKiMn2wu4wdb35IjlJoh7H77u5KYVHtqvTm/z3NXT/5CsduBq56xxSM+vI
	 2YpKTHsFFXGjzbKGuxSqq3KRuQDarvWS1W1TuI8w0psfn4aTLGpdDJi4I+MPbDyvvUJZc
	 DXmyLGxDvGAAkfjuehFLZzGipd1TZONVk0q5jCYZo6Efz/p59F5K1CEHlAYIKKpfKJVyj
	 3DZYLGXgwrh6sGEglVPkmQVPLMeMxZz6teFErxHeYmHCzpfwx1Cv197hYkkO+PMR6RwdI
	 QuUL0Otvw7Y7eCqRHIIrdGtHFfavmKiZo1kKZf/fngHK8HonhkmuugmY4a9pU/kEmrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=danielvonmitschke.com;
	spf=pass smtp.mailfrom=em901383.danielvonmitschke.com;
	dkim=pass header.d=danielvonmitschke.com header.i=@danielvonmitschke.com header.a=rsa-sha256 header.s=s901383 header.b=iDP1QxM3;
	arc=none smtp.remote-ip=158.120.85.99
Received: from e3i355.smtp2go.com (e3i355.smtp2go.com [158.120.85.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9957606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:10:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9957606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=danielvonmitschke.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em901383.danielvonmitschke.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=danielvonmitschke.com header.i=@danielvonmitschke.com header.a=rsa-sha256 header.s=s901383 header.b=iDP1QxM3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=danielvonmitschke.com; i=@danielvonmitschke.com; q=dns/txt;
 s=s901383; t=1796717403; h=from : subject : to : message-id : date :
 list-unsubscribe : list-unsubscribe-post;
 bh=q+6xTFQENw/x5S3VAW7I7WE6hS7iErsSYC7CfQQ3jWE=;
 b=iDP1QxM32DvGiqwzKzLXx0lWuynlOZ6IMkqa2tnvXovIvtHkqkXPXdXoioO03/AJg0bcr
 QTufTmJ8RYEcxBqeo7vz9EieI6IvL6PVvIY6aXSzwMpa/PLbPcnzA8ED6rViIUyMl7J1Q97
 GB0C6NL4ua7VRDyyOlvoT7HMvso9Ycfqotq1+cCK0Mn6NtFHeEEfAH0/cjvBPNLxkhnb4ao
 Ud5wWcx1X33BWgIl05sqgCa8Fy1jgk3tX1Tw20pIiEwOI37bsLT66Q4gm89TyifFkvhyoXJ
 qsYnOnjDWrlWBgYgDV8BYl4tvSXqeZ/POO8GqUSJw1CXNa2nVHyIsuNcGALw==
Received: from [10.27.245.57] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA512__CHACHA20_POLY1305:256:X25519)
	(Exim 4.100.3)
	(envelope-from <hello@danielvonmitschke.com>)
	id 1xaqGr-FnQW0hPoXuz-OACU;
	Tue, 08 Dec 2026 08:09:58 +0000
From: Daniel von Mitschke <hello@danielvonmitschke.com>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Takashi Sakamoto <takaswie@kernel.org>
Cc: linux1394-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] firewire: sbp2: use coherent DMA for the management ORB login response
Date: Tue,  8 Dec 2026 09:09:49 +0100
Message-ID: <20261208080949.10515-1-hello@danielvonmitschke.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <aad455ac-69aa-4077-a9cf-fc069cb73f71@app.fastmail.com>
References: <aad455ac-69aa-4077-a9cf-fc069cb73f71@app.fastmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 901383m:901383afVN8WO:901383scFVjQu1ou
X-smtpcorp-track: Q8wau74pFtOp.L_6YvrXIMnAt.G244XQbtqv7

On Tue, Dec 8, 2026, at 13:56, Takashi Sakamoto wrote:
> The GFP_NOIO flag is not strictly required in this function, since the
> call is made from kernel threads without holding any spinlock.
>
> sbp2_send_management_orb()
> <-sbp2_login()
>   <-workqueue
> <-sbp2_reconnect()
>   <-workqueue
> <-sbp2_remove()
>   = fw_driver.remove()
>
> Could I ask you to investigate and test whether the flag is appropriate
> here?

Thanks for the review.

I kept GFP_NOIO to match the existing kzalloc() of the ORB in the same
function. It was introduced by commit c13ccfcf66b2 ("firewire: sbp2:
replace a GFP_ATOMIC allocation"), whose message says:

  Login and remove could allocate with GFP_KERNEL but reconnect needs
  GFP_NOIO to ensure progress in low memory situations.

As I understand it, the concern is not atomic context but reclaim
recursion: during reconnect after a bus reset, I/O to the SBP-2 device
is stalled, so an allocation that enters reclaim and issues writeback
to that same device could deadlock. fw_workqueue is WQ_MEM_RECLAIM for
the same reason.

One caveat I found while checking: on arm64 with non-coherent DMA,
dma_alloc_coherent() remaps the buffer through vmap(), and
get_vm_area_caller() allocates with GFP_KERNEL internally, so GFP_NOIO
is not fully honoured on that path. If you prefer, v2 could wrap the
allocation in memalloc_noio_save()/memalloc_noio_restore() instead,
which covers the nested allocation as well. Alternatively the response
buffer could be allocated once per logical unit at probe time, which
removes the allocation from the reconnect path entirely.

I tested this on a Raspberry Pi 5 with an Imacon Flextight X1 (SBP-2
scanner), once with GFP_NOIO and once with GFP_KERNEL: three bus resets
(short/long/short) to exercise sbp2_reconnect(), then module unload and
reload to exercise logout (sbp2_remove) and login. Both variants behave
identically, and INQUIRY works after every step. The low-memory case
itself is not something I can realistically reproduce.

(Side note: this device never answers the reconnect ORB, with or without
the patch; the driver then falls back to a fresh login, which works.)

No rush, safe travels.

Daniel
