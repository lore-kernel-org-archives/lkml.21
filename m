Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433089;
	b=0hehtBu43UGkr60VkD2QXxIocoxOn6qeDxyRG1oYo3XntmNj0uUYCO0+chR7w0CJQguH
	 9HIjDw4xINbbg0Y0Qq2VUZ62OMwv0cqKBRNrLqiHpdRwrZHK5zwwrITdHro86gFDWdV+r
	 XsrhqGwmWX21AOnAPdiJAZ1d/dlnePQ7dshktUMacGkNdbAaLHVfPpawAvxJmZfSxdlfC
	 lymBkVeRDydD2PTD0yphlZrkd1Jciv2XeJTEMjhEa5n6QQpPZHtO2wbkfMJvToxqLRbVt
	 e+y+NrQxxSXRlh/nrw0svlRUzshdIFpXZ10IB5T+u0qeBAp4b+lej3ZYNhe6Zib1NhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433089;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=kk9BeNlxCyezs00AGl2GxTeLJN1EMarsKWJaxYTCJGc=;
	b=ZnNFg45RYdoUt8Kyf453UV1Bgk3uqi3ZS6YcKLCcdozhaYV+tNN+IF8V4RMT3n8kUJYD
	 hm0GW5+Tlus+u7lN5FrIHwlbgaoX7+1IHt9vbQlroP0LMJe6nXG9BGLFCd/6k85+2tm1n
	 7cUOXJim+wJfeQC4Fj+nkRZn2sqjZkVBAc4JfvyGqb6d+djeFxciJPLlSVvlmYXh3wzwt
	 h/AOOI/cOmjtHo/fwSG0rs9YdUEGqFQokFv7i+15pBGWoKBePFL6HyYWAN77fdoVGZ2WT
	 uzM5OrjqckKz4X0WAlOB4OnrnrfF0bIl08QY1UbIN8y3PLnWLDCdRaHMgP9oP+4wIHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=innora.ai;
	spf=pass smtp.mailfrom=innora.ai;
	dkim=pass header.d=innora.ai header.i=@innora.ai header.a=rsa-sha256 header.s=protonmail3 header.b=ZJ2EJqdA;
	arc=none smtp.remote-ip=109.224.244.20
Received: from mail-24420.protonmail.ch (mail-24420.protonmail.ch [109.224.244.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 929CB606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:58:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 929CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=innora.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=innora.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=innora.ai header.i=@innora.ai header.a=rsa-sha256 header.s=protonmail3 header.b=ZJ2EJqdA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=innora.ai;
	s=protonmail3; t=1797433086; x=1797692286;
	bh=kk9BeNlxCyezs00AGl2GxTeLJN1EMarsKWJaxYTCJGc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ZJ2EJqdAYvaEjV1Jk4mmpH7JnzYqbKklOesnXqJGvPfoGKZvWrnG4Yg6weHz91Mnm
	 T/1sDFGaXTaDFYLtiqUE0ffq1gcjqu2cnkVgCIhu9pVhCxqlF5IIqdok2DABV47WQi
	 JvQRnVhK5NNRNcDC9YplUwW0yqKetwL7lQbkzO/e8lu/xakMjejhZeS3ybhnPiOGQl
	 NQYpN3ywFrkWc+w+pE/90/b7/0v127wUDcKvdb014Ts/yOgLR8cD3PDd3tTcKeJ91p
	 LRRffhr1gFuDEFlUjhoTZ5kDBbidZc66ORe0GO2lSJ4zh6Gxva0nXgKnb52oCf8ixp
	 O9OSKiklEAdqQ==
Date: Wed, 16 Dec 2026 14:58:02 +0000
To: Rodrigo Gobbi <rodrigo.gobbi.7@gmail.com>, andy@kernel.org, hansg@kernel.org, mchehab@kernel.org, sakari.ailus@linux.intel.com, gregkh@linuxfoundation.org
From: Feng Ning <feng@innora.ai>
Cc: ~lkcamp/patches@lists.sr.ht, linux-kernel-mentees@lists.linux.dev, linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH v4 0/3] staging: media: atomisp: use kvmalloc_objs() and drop redundant OOM messages
Message-ID: <hJsjct8uKjt_k5D8QCtv-ehNFlwZBuNa6jN2XRATHaddC-8jg0knSrcF834j0vhtOAmqOhYkEADxbl8knwuk_I1bZOUcc3nR-oTLIr5L388=@innora.ai>
In-Reply-To: <aa66ac2a-e51a-45eb-92a7-ec914eccb0c3@gmail.com>
References: <20260714225235.47134-1-rodrigo.gobbi.7@gmail.com> <a848c700-f1b4-4975-8c80-27b8c81160ec@gmail.com> <fFOS6YphXT9R2XDv53HTfEYV5vtnDpJcxclUqfj6zTAiE3lzliiJwFvLcdzqa8Fa0hkkyo_lQPZ3Rig_d1bBLIaIXoDYI5glhBs15cjjZ_E=@innora.ai> <aa66ac2a-e51a-45eb-92a7-ec914eccb0c3@gmail.com>
Feedback-ID: 140578448:user:proton
X-Pm-Message-ID: f5725888f7fc5d01c45469735f110651fd57e043
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 12/7/26 20:48, Rodrigo Gobbi wrote:
> Please go ahead with the rebase onto the current media tree and the
> v5, if one is needed. I'm fine with you taking the series from here,
> as I'm short on time at the moment.

Thanks, Rodrigo. I'll take it from here. I'll check the series against
the current media tree and either resend it or send a v5 if it needs a
rebase, keeping the existing authorship and tags.

Best regards,
Feng Ning

