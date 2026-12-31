Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798734233;
	b=XZKYUCrnawFj1KKr3QZ8i82fdWr8c7MO+/SEwsh0Lym6GgpGAlmVZZw4QrAtVfa0jL84
	 4p2HM7JYgPDZRDH8JrlKh+6YMkvhbMm7hEQY7AVUmwc+rb4om8EiabiFwj1YmBmlISWdG
	 g1/6ZkP8D6RvFR2Ev3kX1GeLwX1oM5uoZe+xhdFcnerrM+HIH+txlolt988nXjMkpeZAY
	 GvyIOLg3guWWXftx1bSx4fMkwPeRe5DWfe7pDEf4WmI5z7/aPXj0OvyYZpp7rDcOXpDd9
	 nqQv3N11Pc31YAuabq9zROsuYf3fVMWHMO4wYXBlpOoICeKR3tTOc+icozNKvXbZt3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798734233;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Scanned-By;
	bh=mTA4iQSVyRD1RcjiaswxbvGD4Y9Ot8XdOBhlgcBYEAU=;
	b=KWdhC5T0i+Xo15bmPK9h9CUXsZ9x8a/7zEI1yX2HBtNPG7wEs1RpR4qwDHOQh6hnTJiB
	 k5+jAYGJ5zYtWfJoewMheslD0KEsMPGcGvCujb3jKEeE0LjGhRjek69L1stgaRLHfJGHF
	 2dZ0W2HuXsNZQbdszFrnouDN7REf7LM2ZdqCkKKNJ/YC9ukHMNFeeGqIW74y6UQxJ3i1x
	 Gv7UbU3bMcgK0EC3hCBdgsFUjLgeGPry95niKzq5qmCtNjCJ5QbgkaJAQlrKEgSmh7Yu8
	 reO9hH5VxgQp7fuk8V/+QCThjfrfaYzJ18k91QswfPfMXcWx/lmmaXDReSkUncvYuOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AYHa2s41;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF95606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DF95606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AYHa2s41
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798734231;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mTA4iQSVyRD1RcjiaswxbvGD4Y9Ot8XdOBhlgcBYEAU=;
	b=AYHa2s41ijp3/4eXktlkQgfOc7aycH8Fv8EP1YEf749OYuV0r2EfpLthIEa2ewvCVMiU6B
	huPnihc8UO3sQh7sMBnvayq5EsIFtM7flZkLhncK+heYwaJQKrbdRcGwad9XMge7mDF0jZ
	GRrFZmNvnyjpeFlSwiSAMNjvhEPUdrI=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-365-dv_o99HVNr6DV5R6nEBCig-1; Thu,
 31 Dec 2026 16:23:45 +0000
X-MC-Unique: dv_o99HVNr6DV5R6nEBCig-1
X-Mimecast-MFC-AGG-ID: dv_o99HVNr6DV5R6nEBCig_1798734224
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DC1FD180044F;
	Thu, 31 Dec 2026 16:23:43 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id A3BF2180055B;
	Thu, 31 Dec 2026 16:23:41 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Thu, 31 Dec 2026 17:23:43 +0100 (CET)
Date: Thu, 31 Dec 2026 17:23:40 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: =?iso-8859-1?Q?Ey=FCp?= Can Akman <eyupcanakman@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	"Eric W . Biederman" <ebiederm@xmission.com>,
	Raphael Bauer <raphael.bauer@atsec.com>,
	Alejandro Colomar <alx+linux-man@kernel.org>,
	linux-kernel@vger.kernel.org, linux-man@vger.kernel.org
Subject: Re: [PATCH v3] signal: don't wake another thread for a signal
 sigtimedwait() takes
Message-ID: <azaBjAr4bARBiFa5@redhat.com>
References: <20261231152316.83997-1-eyupcanakman@gmail.com>
 <BFC0DAC9-6A25-4930-A611-9A92B8895C03@linux.dev>
 <36E92AEC-45A8-46E2-92FD-73A6B615AE13@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <36E92AEC-45A8-46E2-92FD-73A6B615AE13@linux.dev>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On 12/31, Bradley Morgan wrote:
>
> On 31 December 2026 15:39:13 GMT, Bradley Morgan <bradley.morgan@linux.dev>
> wrote:
> >On 31 December 2026 15:23:16 GMT, "Eyüp Can Akman"
> ><eyupcanakman@gmail.com>
> >wrote:
> >
> >>Fixes: b182801ab35f ("signal: do_sigtimedwait() needs
> >retarget_shared_pending()")
>
> Why is this fixes tag needed? Fixes: is for when you **FIX** something
> that is broken or buggy, not for a improvement.

Well, probably it is not needed, and I'd certainly prefer to not see this tag ;)
because it reminds that I am stupid, I didn't realize that my commit b182801ab35f
wasn't "optimal".

Yet I think it makes sense, it can help to understand the history of this logic.
But I am fine either way.

Oleg.

