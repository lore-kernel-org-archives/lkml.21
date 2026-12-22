Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971178;
	b=R9eE1wD3YHIG26dLn5yv4lVeJIBmnToXwwp1KNTkTiosbGYDAszRyEmdaOgG6G20oNmk
	 GLgLf+LO1JW4rchmNDlhkTmTJVm98BhdFsoSD7YAtTjUD5NT7UMdfmUI6I9A7UAYn7n1C
	 MAa4vnVx76fSeOA3DZuiM9KYPMKK7lb1OrGY/Vz059fVTnH78KP+BflytbVMgqCbQXFep
	 gg+fDlMksAHTBtIXA/i6TFaifzSkcZhpoaYyteFK2PYlIql1ORmiHd4BdqbfxTJmDtq/H
	 d8VnXfpkRg0I/Cm/pOXQxGnaSpDZ4Iy0CxEwhO76Vfk7LFdSdx3jd9sRkZMDbWMJ9mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Jh9V10KFbRSZHLVNP+w2eg7M3n2/F69D2D1bcot+62M=;
	b=P6ojbixF0YZWoaL1bZ57hHNUGHfgGy1glKGzIKuyNkr9wuPiPlSQ5TggBlXJ+VQJQBlv
	 OuPmIRYqmew9hIN7Hcso5eRi5y3ndXP33xrpfgTxiqQyiOInmxoMqTDut4Q8/qYBr0EZ0
	 ewEnAIvU+RApkkCBEST63ujBqDxoYKUpNXJNn6VqnYNoqaO5Tdjmi5ipVTeos1/sn6g9o
	 dvBKDQBf984dNOiqznGyKST+ga2I6DiP9SN6eSco4HuEeWUoTfpL5EHr1yKvJyCQ8gpj4
	 EvQHDsFMkWSr0BfftSHZO5+DLTe9i8oO9XSTizituM+pkoIdplNVBr/3mojuC4LLHWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AwleeQPt;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8376C606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8376C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AwleeQPt
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b94b4d05a7so828212a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797971178; x=1798575978; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jh9V10KFbRSZHLVNP+w2eg7M3n2/F69D2D1bcot+62M=;
        b=AwleeQPtnE6+BJ6nrWfXiJLNndekw5K9XYBR0g/GyJHZ+ZJA8//fR1sDKFBF2ZhkG0
         Ux/dZXIvkPZzBqNHO+/mNIA3x4IYHOogO35nuW7f1dPmv7fA1sdDB2BeUBi+bLITa2FC
         maBPT/nFkvxp8ovpx9lCv6bnOluOfh/zUAln7TkkyTyVZJqgEewEMexNuceJFk92gdNe
         5p5RMRrLFbyxOBkXZhwY93yGjPPJKtfKtY9n3CURrESvNb9M7XU91ye4HufZ17WBxEve
         6gRRBYMjRWgvb/YoXmTid/fMGy8iNF5o/8aH5uNxPueBauXDd7koULNEP1VaCthEf1Sr
         5PbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971178; x=1798575978;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jh9V10KFbRSZHLVNP+w2eg7M3n2/F69D2D1bcot+62M=;
        b=SbC/BzDgl03WVNvLb6oRzg5eZSloM2AXiJQG/Sc6RkYxhWKR/b+nuEoJlUW6cY4H5j
         aac/8ZNNVZVgjFWFJig0Z6TYqCw8ky2MqBq8LyMq4+Wcjyvf2aPvKwgMO0qjUkGr1Adp
         0TdY55hxOkpXrdXiH7tCQDQt9HuH8iA/pv7nXhZMdb/d9Buey+P5sUrhnCNZnFmFjQlQ
         yCRdw6MzgYIC/q7txqgNf44Jwv9HnY6Z8zwDcCEarAUMJD3I+RD+ftsGSv7usa6rX7BP
         zysDfhooZhJQDWFatzxq8IGRwJPRtbS2qgPn3JTz5oyrb9UFxuaJEYkHD53yJaU9I6fh
         mZ9A==
X-Forwarded-Encrypted: i=1; AL+hErG68PfhXVC7RLcW0tKvgph/XsY2SBsYOFMjExqnEH4+n0x0wDjicyuKh8g5ZyncbF1HwEtAg2qkabtLOK8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEb1DomiR7J6XcpQBD7Ga6iMhBolSuh11P2OZdc3bFwhzQaD/s5
	D9L5aK6jQJXQ8+pUVVJmulDxjCKiIJJD+rGPzYCacc0Si5H8NaRiz/IizPsvUJbuSGckOMOPLpG
	9qSCVQORTiSecIW5duz46bLPfLqqhR6cYqA==
X-Received: from pjzg8.prod.google.com ([2002:a17:90a:e588:b0:3b4:2475:1d41])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4b8b:b0:3b3:a1fc:136e with SMTP id 98e67ed59e1d1-3bbbb6bcf86mr2825237a91.58.1797971177645;
 Tue, 22 Dec 2026 12:26:17 -0800 (PST)
Date: Tue, 22 Dec 2026 20:26:17 +0000
In-Reply-To: <20261221221534.54405-1-evanfengff@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221221534.54405-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222202617.474383-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI: Keep the size found in a bridge memory window as
 optional size
From: Priyank Rathod <rathodpriyank@google.com>
To: Yifan Feng <evanfengff@gmail.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Yifan,

+1 to Ilpo and Sashiko here.

When size0 == 0 and add_size fails to fit in the parent,
__assign_resources_sorted() also treats b_res in local_fail_head as a
required failure (!pci_resource_is_optional()), releasing assigned
sibling resources and wiping b_res->flags via reset_resource(). Also,
adjust_bridge_window() drops res from add_list when any available > 0
space is assigned, and checking b_res->start skips valid windows
starting at 0.

Thanks,
Priyank
