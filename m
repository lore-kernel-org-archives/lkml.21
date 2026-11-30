Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031349;
	b=MxFaMlPMFNkL64dgjukW+EWDcgNSPlet1Hm3q4WRFPyQrsNwsRvoZy9yXsb5bMtqOhsp
	 /90/2aX//Fl1oWAzJ6gNaTgzvHclKLhTaOYwhYt0fj7skdxXnJvgSSPbFtl2QBat45ACP
	 wBQQRJNQBQDvk3OGZEaCRKQ1O5D25o0cTCkZfuZGiB8URxTBN9uDcVlF1fH/4mX6dtFq9
	 w3fvoIIyYbQbji12UixO55Sllp4ZrXaFddF+g2ko1R/1K9LAUIWni0C/njCmTOxJPN3U+
	 /z44Ezw4MpwHXQuPvpXMDqlzlljI5tWIKp9Bu3PsG2qvfOHhhiEph5OVuXN3bZwIwNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031349;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=QovPbCqEaSBW3gpqxZzZQnUGibGjHxWDnpPXOraFN0k=;
	b=vfBddWJ9td35c6r3wjiTkniBMARupuptmqFdyqUGvkjlxPD2tuTI2qg7J78WCdcWtyuS
	 j/Oep4V4CqZLXQTuP8mGP/etS8ND6huYELNZuI1CUw86aMFxgnQ9/9P+qyvJsrNoGAwuZ
	 szFh3sFaGydoFzOSQn/Keeqq1KXv6upmJbcidLYwwoeCT7zTPTieCYECQrntCMKZumaRC
	 xx2uYTxAN2Dz740jnETmoELHFQEWMm4Mx0263urRDdnURh2S9x1/Cqv0JAmqYqC5Yty1A
	 XjW010LK92/SCibI6ciz02v2HFulpYgfrjDwlBGMRSyQDCcpqnMTo6XcNwXEa9vL3rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KAKN1Vbm;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 358EC606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 358EC606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KAKN1Vbm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796031347;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=QovPbCqEaSBW3gpqxZzZQnUGibGjHxWDnpPXOraFN0k=;
	b=KAKN1Vbm/o32qn2JKG5oy7PbT0Qtq3Y0CEqajFHfyTXkt92wCaPBWji/FtaGvw1kTq2xWN
	eC9uVPggeZJRdrwHn9EcJIOAGy+gIT1nI6Oi0xEr2PF0kFmaYIO0lsseQBnLGNa2BEY6P7
	+kgqROjX4Ji/VxnEg7IsIFwYv64n5xE=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-547-OdRWKrsNPmGWhO8PRKaBqw-1; Mon,
 30 Nov 2026 09:35:43 +0000
X-MC-Unique: OdRWKrsNPmGWhO8PRKaBqw-1
X-Mimecast-MFC-AGG-ID: OdRWKrsNPmGWhO8PRKaBqw_1796031342
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A63EB180066B;
	Mon, 30 Nov 2026 09:35:41 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 2BAD43000229;
	Mon, 30 Nov 2026 09:35:38 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Mon, 30 Nov 2026 10:35:41 +0100 (CET)
Date: Mon, 30 Nov 2026 10:35:37 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: akpm@linux-foundation.org, brauner@kernel.org, ebiederm@xmission.com,
	linux-kernel@vger.kernel.org, thnkslprpt@gmail.com
Subject: Re: [PATCH 1/2] signal: fix/simplify .si_signo checks in
 dequeue_synchronous_signal()
Message-ID: <aw1Daf3IegsNvYQn@redhat.com>
References: <aww3-2LIfZqiIWMK@redhat.com>
 <1B900F51-11F7-4279-BEA1-35988038FA37@linux.dev>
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
In-Reply-To: <1B900F51-11F7-4279-BEA1-35988038FA37@linux.dev>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

On 11/29, Bradley Morgan wrote:
>
> On 29 November 2026 14:34:35 GMT, Oleg Nesterov <oleg@redhat.com> wrote:
> >
> >-	/*
> >-	 * Return the first unblocked synchronous signal in the queue.
> >-	 */
> >+	/* Return the first synchronous signal in the queue. */
>
> I may be stupid here, but why did you drop unblocked?

"unblocked" was added into this comment in V1 but Eric disliked this
https://lore.kernel.org/all/87tsmeo0cn.fsf@email.froward.int.ebiederm.org/

Avi sent V2 without "unblocked" and it was acked by Eric
https://lore.kernel.org/all/87mrs5o5kq.fsf@email.froward.int.ebiederm.org/
but V1 was already merged.

Since I agree with Eric I decided to drop unblocked.

Oleg.

