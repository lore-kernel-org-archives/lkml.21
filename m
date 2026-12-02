Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204465;
	b=ZYaEI/wox4dZYKpOlRftkVPiYdAQjarrpvR5o6CAlPA6iNMRa7W1e/tqrqIW8coCDb8V
	 P7sL42TAUAUaXQeY3sbdsVPDMGqqFy+FoPKvdssBlAzSagaQNdS19+NOIAqbbAPdMD5Hj
	 Py+2tYNNUfRVWe62Z3JmBKKGvYjSA40Ipu6t5tYcNYqJVXpgJUMxZlJfdHvsOy4H1B/hR
	 FVpeHZRPzZBdkiMyy7G5nneRQN64aVD3ut/nwCndT2a6jUCtAOJUHlYgP0D6Yif5tjUuT
	 1pbxqdE5khwuXgcg8316/U3ov11E8pSvIe4481/flH0vVRcPsnA7Ur7zqWDdNDuve1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204465;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=I8XIJ+doyyu7rO7Ru//AWkaP2SqnTptjFsTzekByT+A=;
	b=zLqa69mqDbgK3KIesJ/3Ht0BnncOAalHojqVMV9XU6EQvQelXj1fQy1N4dm9ploBJlKK
	 gVx66L98jVnBSH2xt9hmyCX8AtqCSYPJBVXdERZH4bvlyCVAJIC2ewT271lihuJqVgxv2
	 VfloH8by7Q0N0OLi/pr7mohunwWWg4g5ba7wwAy1o8xDsBaAQTc8WZuq1vGOJCpPc/pFh
	 X09+aGo+swR9M7m8AUmb78fJoVDWdn3BQPFxWG0elwSQ2tDO/L1xmgwpAWkcqR4kL5V/L
	 +mtlYDa0LPZFmfKdvzu1LYyrAwuJ/OsEnJT2gkab7Oi9pApVxxvOKloBSaT8RK4Bkig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FMJg4eKx;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9CD606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D9CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FMJg4eKx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796204463;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=I8XIJ+doyyu7rO7Ru//AWkaP2SqnTptjFsTzekByT+A=;
	b=FMJg4eKxrBq4rXyxDJa6/NPerARWCJLLTtfwxyqFHp10WJ6io+YE3ulEcK5743CPrTFnl0
	sVF3Bjg5+tnN3uX6PxQNuU9KCiWWARB0kbw6hYBOvWMXz7O2WxepEJ6x5PKPW5N/vVEA25
	ZSbQ7khOypSKv+a4BhOqFq5NTvnPobw=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-389-aGS_5zEXO8OLAIN4Pp2ECA-1; Wed,
 2 Dec 2026 09:40:59 +0000
X-MC-Unique: aGS_5zEXO8OLAIN4Pp2ECA-1
X-Mimecast-MFC-AGG-ID: aGS_5zEXO8OLAIN4Pp2ECA_1796204458
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A63A5192524D;
	Wed,  2 Dec 2026 09:40:57 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id C1E411801422;
	Wed,  2 Dec 2026 09:40:55 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Wed,  2 Dec 2026 10:40:57 +0100 (CET)
Date: Wed, 2 Dec 2026 10:40:54 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Christian Brauner <brauner@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Andrea Calabrese <andrea.calabrese@amarulasolutions.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] signal: simplify next_signal()
Message-ID: <aw_npjc1o6_J7-Kd@redhat.com>
References: <20261201203145.299191-1-bradley.morgan@linux.dev>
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
In-Reply-To: <20261201203145.299191-1-bradley.morgan@linux.dev>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

On 12/01, Bradley Morgan wrote:
>
> _NSIG_WORDS is a compile time constant, so the compiler unrolls the
> loop anyway and the switch is just duplicate code. Same thing commit
> b7a8d7589a632 ("kernel: refactor: shorten has_pending_signals")
> removed.

Looks correct at first glance, I'll recheck...

But let me ask... Since you simplify this function anyway, perhaps
__ffs(x) make more sense than ffz(~x) ?

Oleg.

