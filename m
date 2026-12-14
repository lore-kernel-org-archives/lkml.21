Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235796;
	b=Hi4Y9w5hxv2trR6HnEPOAwtq5hRecs/7zLkBU3eQBlbe0wa7Txo3GROMldquuDMGJCGC
	 yEZdlQKa7bXTog1dxgmR0rEDsZDiTxKID0yGsk6sTTxPYb9PJxJUWOPcE+SoIh5N0l/RM
	 UwVVlj12H9utkb/c5xzV8eYpdFk/ydaPaJYonFqO+oVLlka6XxxHBUcSBpiBiVLqWDnGS
	 k4s0dGsGZMV+Iwlk0Yu8gg41XDQnGRpbjFdp4dsVtQ9sZV1MBrUlAVfUU6a7mQDx2/pMT
	 3qfdIIbpIZhN7+xJsJ9T6ARPxDo1Oqxah/aJY2HtUpwuN0zUm0sQO/TRds6PXH4OQUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=VFJhdRJu/ITPVnaoU7vIYyVI9sOEbSCZwdliuBgalcw=;
	b=vNxAo5OLR4NYZwTS2C/5eKvhwq3sBKVnef2q0Ydx6kccmCeM/wkdHsRGTHvTbGSrcito
	 cg3qLhetJcDi53Rfy4yXErNSw8Eg5f64GRH7HDedjOJo9o75AOhC1Xx3vxLBkE4jQcOeo
	 qTPxIYF9QIjVv+45e49/8BvFrQHqGb/Ra+bMBFbqq9BEzOn0Oe+95KfOE3T+r8kF8n7K3
	 +43A1Bqsv+I1G1sBR/KUiAJf5HiEFkpRH3yoHrabWkgmBLK6o/d9TsFiTPctCI40DohJ3
	 fM0KfyyEDeiEvk5uGr+0Jt93lZ+DVt++rwzo5FRmBcJKmmKqtRL66eyxEsqJ/zkyBOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Lij1owtF;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF61D606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF61D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Lij1owtF
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso27163305e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:09:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797235794; x=1797840594; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VFJhdRJu/ITPVnaoU7vIYyVI9sOEbSCZwdliuBgalcw=;
        b=Lij1owtFbIOF4bK3v5Xqw/1wnIld2jTjMYvEfCR/hrLy+ZM1dtIxX8JBBvSIqiR2Fj
         y5Hq8WnVIYwVwC+FwqiXCDjOC1vckkdcvyrgwpW0EiPC0IK1AVXNjDAdEp8MggaJqrQH
         A7lvXPa9apXuUYL7fBMT2IQ96IByu0rgClKII=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797235794; x=1797840594;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VFJhdRJu/ITPVnaoU7vIYyVI9sOEbSCZwdliuBgalcw=;
        b=VobJhYtS/FnU0u282DeFM4+DW6WyS9HXm/LS7/eHRe1MVKxHfpJLhz8DnsHGs1LH78
         CMYX3X1pRt5qtzS0FDnDs89DV9UhW50BeVRR1bT07G3NuChfvhPQXtF2f2FO88ENVjXB
         fe7Ncbk48naCJPJw/4nUf4TJ4NCgv1uwJMXrmVIkRXTlUPj38it7f1wvv6pEu2gGUz53
         qyU86fE1FOw6AH6fHFOk6xDi4TpCk1G2wwNrsI0v1Ij6YLDCrJhy6Hs7pljwyxT5B6r6
         d1EYie2FWSrXfNF/YxsYNqYWJK1zfnbcz1LuLV/LB21epfEZWtivnNFKkkJKU3WFfoXq
         vTSA==
X-Forwarded-Encrypted: i=1; AL+hErGrZsdJvBDeghffbzOorpUnj2B+c/weU48bPZACBJnKuNnNf1lUD3ye1CNwD5ZjS4u1k95qgFY0lUm3HLs=@vger.kernel.org
X-Gm-Message-State: APuU4Z89a+M4wAYh6B5uR9Uzu0R1O60NTD0fbCNKCi7y/EgJwrb38BOr
	FxZiIfmZLJwiHbH46rVPL4ysu8o7prjsY0yNc+lpVGfCSbl84ejN8tq7nn80/5RjMB0=
X-Gm-Gg: AZFdTZfoRQb5tqM02ujLVfFSz32lWME2w6Rjtf/EFuNjiggH/9NEiqNoEOlSUWrkVLO
	t673VvHtZswGIIp2zOKh8r9peNznUJfG49eObK9yvjNGX4/vBm48uQ11AOrGNw/vVe+1GT41cl7
	w04pfhkXUQahDtG5R1woO7cxQat00jjd2v64s5wDdq3KVoZef1xe14w6b8pfZwyE0oA2OoqySgn
	GZlZVsR1ICd2TroeuTv6jdkzQ20bqQubJ8gUDruips/wX4Sd6HGNDUoSBEYixrJzA/ZBh7R8rCs
	Fs0KTa6kIGEpoJFiw1f8Y2eDomerD+eO+qfRYfvfrm6RSI087PFGEWEsQYhJjj85gGeJD2rCQvb
	7+t/QdFzoLiMEIQ18WTXUfqONY+IY7qxjrMQ54gaqJVuhITKRi/9ogNmDC75stgUS123nDpgUVw
	ByjsVVsoCqWi9zLfQf7AYPeoyWm1Ggn23KUbhcRBDdzxywj8ORVXUyajNwfaEYyvTrzdkQUIA9a
	1woE6guC2l09MRixrbs7zXEVhWDmeZPdzTvTLtFRAYG86BNuWxr6KSR6lJvS//WYL7cOZdiCvGK
	DFGzfarPXy2TN8wERuODcylid33FFRE4vXKJDNh1v5Mc496begPslDXYq2fbrujjedYHkNC6Au/
	UISL23mZtpWLFKVX8JuIh2t5TdEzn/ctU1T4h8MzC4R9Fgjub9IJ7U/1F4GemWkaOfQjJk6t3j+
	1sYzxbJ2aS6gvupjg3TwW/wvCkmTG/v8TlraFB0a5MajA7ISeTU/AN3u4=
X-Received: by 2002:a05:600c:8508:b0:4bd:86e1:7129 with SMTP id 5b1f17b1804b1-4bd86e174b5mr10143765e9.1.1797235793695;
        Mon, 14 Dec 2026 00:09:53 -0800 (PST)
Received: from localhost ([169.150.197.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d078040sm8231623f8f.44.2026.12.14.00.09.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:09:53 -0800 (PST)
Date: Mon, 14 Dec 2026 08:09:50 +0000
From: Chris Down <chris@chrisdown.name>
To: Baoquan He <baoquan.he@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Dave Young <ruirui.yang@linux.dev>,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, vschneid@redhat.com,
 sourabhjain@linux.ibm.com, srikar@linux.ibm.com, kernel-team@meta.com
Subject: Re: [PATCH] kexec: avoid losing kdump when panicking during a kexec
 reboot
In-Reply-To: <ax-XMbd-_PapAX4f@fedora>
References: <82aad498df79af288947b49d4f4d4a99ae1dd3a7.1796800197.git.chris@chrisdown.name>
 <axpkSs_EJASEZmI6@fedora> <axt1VfnyAg5a-4x-@chrisdown.name>
 <ax-XMbd-_PapAX4f@fedora>
Message-ID: <ax-kTmRfUKAsfytc@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Baoquan,

Baoquan He writes:
>fixing it is adding .shutdown(), but not fixing kdump. I am very conservative
>about this because I doubt how much we can really benefit from adding lock
>or whatsoever to support vmcore dumping during kexec reboot. Adding a lot of
>code and complexity to make it is not worth.

Thanks, that's fair, and I agree that adding the missing .shutdown() or
fixing a broken shutdown is the right fix for devices left in flight. The
reason I still care is that finding which driver is missing it, or is
misbehaving in it, is much easier with a vmcore than without one.

I have an alternative version that I believe is much simpler than this
one, and it doesn't add a second lock. Would you be OK with me sending it
as v2 so you can judge it on its own?

Thanks,

Chris
