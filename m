Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807006;
	b=PUNBxQC51cszLAo7FrA9a5NhKVZ+CcZWlP/bvVvyT47BGHI+w5k2aHHg4sSBlLvC7CHY
	 Zkwob25+7Qmz8t2m920j6jE0e/eMKxZQPe+mIqbY5cFF+hLIpQ0ArMdDHaIWBeR+/8zJE
	 yNopg0buh0wGqezHWnNgwj3nROujIQhVIzIZJN+/Bs4yb3nGOEUxPkw85mqtlscu7M7om
	 uCC6jdaWwRT8cXy88SUWBgOqb/jGd0wkYp2HgK8TaLjmMxkBImrfTt0cJLP7pMk753B1P
	 Tn08WjfstIjMl4FbFk+si8/1/VnpH8Uhku194MMeiWs7odlf/04YPlH8UUankkkiaaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807006;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=DCBKGbbsItHRAcASS7d6ubZ3rxJ/KqqIOIs1BXo/8vg=;
	b=G5mSUFqfjSfGdnABbSUSds8eWId/kCRKrbhZ7TKN2BtceCcBAFxk+UECD/jq8mc5CFN3
	 9NnE0fY8dnoOUlC339wKJEcuKlSelXMguL4MtMOTW3jLEWXc8vEmC8lC5wGtrEI8Mmxwr
	 PAfVTugIcoIUrHGLtPya5uP9t2fA8exz+bQ23LHSZG6mlAZZJsfvcmwzM+7xm42H2yXre
	 XX+LDcIgyINCTbsXLVwDCC4f0jcqkQEFzs2hrexdO3fH6pJxPriVkra/VvJ+h7HXyDBtM
	 /VybJnfZMPfNRl5APknj43G8ZztvgRCdHnSqQbB6YeUSKSgMug0MW9xyVgxvMUK61Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="CjqJ4sj/";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD4D606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AD4D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CjqJ4sj/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796807004;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=DCBKGbbsItHRAcASS7d6ubZ3rxJ/KqqIOIs1BXo/8vg=;
	b=CjqJ4sj/rx92VZSIqpdh/8mB45enDol2TbMI5eJKAKn7iINesEhH/SJyTx2qhdNfHnmilV
	V8hsD0uu0Kcx9XkpTmw06rpHxmW1ipa7wzFKVltCoxw/HVyKDfcW6oXfBtn+6JxK39+IrD
	PeYcOX7uSfQfG8og2ZCYTwGUMvbOJIY=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-82-9HN4BQRHOxid9Ii3BOpDvg-1; Wed,
 9 Dec 2026 09:03:20 +0000
X-MC-Unique: 9HN4BQRHOxid9Ii3BOpDvg-1
X-Mimecast-MFC-AGG-ID: 9HN4BQRHOxid9Ii3BOpDvg_1796806998
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 9BBB51936144;
	Wed,  9 Dec 2026 09:03:17 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 1D2FB3000B56;
	Wed,  9 Dec 2026 09:03:13 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Wed,  9 Dec 2026 10:03:17 +0100 (CET)
Date: Wed, 9 Dec 2026 10:03:13 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	Lukas Zobernig <lukas.zobernig@gmail.com>,
	"H . Peter Anvin" <hpa@zytor.com>, linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Pablo Fraile Alonso <pablo@pablofraile.net>,
	Edgecombe Rick P <rick.p.edgecombe@intel.com>
Subject: Re: [RESEND PATCH 0/5] x86/insn, uprobes: Fix opcode map handling
 for multi-byte, REX2, and VEX/EVEX/XOP instructions
Message-ID: <axkZUbBT1xGyD262@redhat.com>
References: <179547260053.326766.11540305553612301074.stgit@devnote2>
 <undine-1796781669385439731-deb129c27ef4e2f2@undined.local>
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
In-Reply-To: <undine-1796781669385439731-deb129c27ef4e2f2@undined.local>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

Hi Masami,

On 12/09, Masami Hiramatsu (Google) wrote:
>
> Hi Peter, Oleg,
>
> Can you review this series? I think this should go via tip tree.

Sorry, I can't review. I know absolutely nothing about insn decoding,
it's all just black magic to me.

Oleg.

