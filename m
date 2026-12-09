Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831310;
	b=mXuweS2niEYu85CyKmLiScPzhcH31pR7SJZcJlQPSic8f4W76KPgCOiwN1XH8+lQTTeO
	 nW4fs9De1GFRgfPtNSMX15bAugRbebGQcR25O2Sp4B4Fo7QzC9y1MVsRgnxZCdltg0+VY
	 qaiMLOLzPtweNg00UCQKarNbxqzJt4yF5rx+fuedRgZwOyId2Fj8yvapDlTy4L6ycwapq
	 w6wKwbYxzD0aX1MS9vIt9pdzYDPPa79w63N8Dt/dBlv490nnWcrEoZBPL51PKbYDqvTdK
	 z0YHK3ITzW0ynTY00tv6F/LAOyEBnGWO2qfTCQ3n9f5ArY9L2n2kWED7xNemVbuRg9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831310;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=YqdLJPwb5DD2QZtfWPZi9MrX98aTOOwbkRBPZkjSx/U=;
	b=LJZMKlde8nGGGvK3mw4zZchH31rd5+XLzOEo7Qnf42YS22oC21n4vbye4j70nirsqMZz
	 iANfSBfwyky4v5aCHirc6HK4M9qvj1iaVLmC6ZfDI1oT4V0wwVDdHkqsX03kplwWxn14p
	 D4alrFJMEzdDDc74a79CT4AzCSwNVewi+pHM5UHoQokt0nw8mSB8xi3OEpKAVH+uDWAqv
	 Il6Q0xQcyQOwcMzBTaKjOAPwoMcBMSgAo/foIeEjR8yem6Eiw7kCLRnAVuaftRoDBs9kf
	 Fh+TBSyc49KnsoN8doNiMr600mj/GmzDLaMeS1lPenPu9WJaYhUNs8Ik2fgHBzG+KyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G06oVhkn;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FU7liZlb;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4F3606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD4F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G06oVhkn;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FU7liZlb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796831308;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YqdLJPwb5DD2QZtfWPZi9MrX98aTOOwbkRBPZkjSx/U=;
	b=G06oVhkn+QW94zCxKjvTLVud8cobFMmYNmTGjpSGTziSVfqeIlDT3nkXnst5+e+BIIaimp
	VklTKJ3w1DIVVxrA4Og9dL8KWxpqR2AkpJQQh3DfLGBDplqHTdgfESSA9hsWJoCbPmeoCi
	UmsEUN1XHs4vHfmS+oGFGWtZJ8woIp0=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-567-alfJtxZ8MFq78QtCsH-KJA-1; Wed, 9 Dec 2026 15:48:27 +0000
X-MC-Unique: alfJtxZ8MFq78QtCsH-KJA-1
X-Mimecast-MFC-AGG-ID: alfJtxZ8MFq78QtCsH-KJA_1796831306
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4d16be33341so834465f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:48:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796831306; x=1797436106; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YqdLJPwb5DD2QZtfWPZi9MrX98aTOOwbkRBPZkjSx/U=;
        b=FU7liZlbqwFCGaseDHcUwAK9WbZmSK7CL6EUTNVaf+1voJKT/IEagQStU830ouUNLD
         g1BoYX0/wQN8UQqg2xeZSdK7KhScidX5E6dNIfcIAcTQLuJkxF7rJqbeBc5oKj/P/V4U
         v1W1W5iR2+lyyqwqsmih72IC9A71FRknEwOO8wAbQLBBXTa9XQKdJ7p8TNSMthtCFPAY
         02RsTbRERwC4KsepaWnVSuIbY6e7tH5us3+U3/yxWeRkU2rg88IiZlNCtUSkeIT4DQux
         sTy3yeXeyv4TjAZZMjAOJTjwNPmjpuLYuuxnaN0ZJDydSuH9XltnSdKNU6CjRO/Y9e1P
         xiFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831306; x=1797436106;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YqdLJPwb5DD2QZtfWPZi9MrX98aTOOwbkRBPZkjSx/U=;
        b=bj1k9yE7b6bjay6+d9V34ib/QI3xzfFdBKYttPjWve4ZnQgnOaOvXbeqOO3BcVcr5m
         N4VU9kDs+VIpFfIQoJ+wzGoWDhNxinvnMePQBYi5a2FrWkVQ5oLDbKoOuXnImOMfCSy0
         CVdOxEmY0iqsWNA25GB1zguoB0woiT+FLgN2XKeKt8NuXCJd5cDveqDxGmV5oZxwJ4xU
         e2apayl2bLURnvT/2aD6aZFsKi5GeboJViTum+ExTtvHm9mx2Y0UHawhM2VwGTKLPF58
         72Cfrcko90j6AsWCNEQSVRPYNQebdvYkcNV1f4uK1gEBGEW6lvvy9i3Y+8p9jA9xiGA3
         hDIQ==
X-Forwarded-Encrypted: i=1; AL+hErH+HqoL8xc/08ayUo3aRrwnXo89fSFnhQ0NF51eTl0RA8hxMuj9yJt0H7DoxdpdOlBa0ViST4lH/yOV3tE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPbH2A8dHA2UxEm3rcyoV5ii10YflVieZ9PYV41+hcG9npZPkk
	5CNW0ec8kB+QofdriW5bJF/BgmWvejSisNLLhvIL8H7KJoRG6Gx7RxP1ixzhaQNU0e0GsnvIADR
	QtGc2rAdL0y3x0AVHulsootCg68LfdslEmjhCwCE+6U0QoK4oRw0y/Cin30iSJFNXpcW/xthto/
	npqesRDBiI8ybXQSQ4wh9exBMeyWmBaOfqpauNdqt5oRO6T7IvXg==
X-Gm-Gg: AZFdTZff8yB3EhgnFmH81Eg7A5mnJxvyfnBB884ONAYxw4N/lkVAb7ScAVxXJzl4aDZ
	RXOLpeGg8aGwmjYZI1lqEYkOIsxPsHdBkSScQC1WBZbIGpjsIq1LEAMqq6ulPYB739yHWxhg+fU
	eqI8C6mqsh07BVG4rz3LGMD3WBTCX/x3fBdamaWj9w+VgpuJeEMbgH3atqlTqvG5NznC68SH7n+
	0LpMZWMD34JYfc8MUknPRCEgdbtyPGa0mKEtonvlIu0BTgjEnTE87tUKmwUZJsX++kdUYGfF72R
	0/zYBaW/AtTBxtMNkWi6n1myxTFv6FAOn92AHZxIdoLZ/CLwNdkXRsW7vhSr0YlM8H15SGNma/3
	rsOnrbWIHNapaK9OwhQo0Cfxg0QLmRfFhHwYo+0h8FaMu3HvPxQFBuSJH1K5S9LleHvNkiRwljj
	++7Ccp50Z8tT47NmE=
X-Received: by 2002:a05:6000:2309:b0:48d:f99d:a0d2 with SMTP id ffacd0b85a97d-4e047ef890amr5700342f8f.15.1796831305802;
        Wed, 09 Dec 2026 07:48:25 -0800 (PST)
X-Received: by 2002:a05:6000:2309:b0:48d:f99d:a0d2 with SMTP id ffacd0b85a97d-4e047ef890amr5700290f8f.15.1796831305295;
        Wed, 09 Dec 2026 07:48:25 -0800 (PST)
Received: from vkuznets-thinkpadx1carbongen12.rmtcz.csb (g3.ign.cz. [91.219.240.17])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006a91sm6607386f8f.35.2026.12.09.07.48.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:48:24 -0800 (PST)
From: Vitaly Kuznetsov <vkuznets@redhat.com>
To: Yuhan Ren <kh05ifr4nd98@gmail.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave
 Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Sean Christopherson <seanjc@google.com>, x86@kernel.org,
 kvm@vger.kernel.org, linux-coco@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] x86/kvmclock: Leak pages on set_memory_decrypted()
 failure
In-Reply-To: <20261209143028.98307-1-Kh05ifr4nD98@gmail.com>
References: <20261208162436.76514-1-kh05ifr4nd98@gmail.com>
 <kup8q1y1wqu.fsf@vkuznets-thinkpadx1carbongen12.rmtcz.csb>
 <20261209143028.98307-1-Kh05ifr4nD98@gmail.com>
Date: Wed, 09 Dec 2026 16:48:23 +0100
Message-ID: <kup5wx21mm0.fsf@vkuznets-thinkpadx1carbongen12.rmtcz.csb>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Yuhan Ren <kh05ifr4nd98@gmail.com> writes:

> From: Yuhan Ren <kh05ifr4nd98@gmail.com>
>
> On Wed, Dec 09, 2026 at 01:09:29PM +0100, Vitaly Kuznetsov wrote:
>> Another idea here is to do the same thing alloc_dma_pages() does: try
>> encrypting pages back and then only leak them if encryption
>> fails. (Maybe we can have an API which does this combo?)
>
> Thanks for the review. I did confirm this live on v7.4-rc6 in a TDX 1.5
> guest (possible_cpus=65, failing the kvmclock MapGPA with EINVAL):
> unpatched hands the still-shared page back to buddy where SLAB picks it
> up, and the patch keeps it out of circulation.
>
> I tried the alloc_dma_pages() retry-encrypt idea on the same TDX boot
> too -- set_memory_encrypted() does flip the PTE back, though tdx.c's
> nr_shared ends up off by one (32767 vs 32768 shared PTEs) because
> tdx_enc_status_change_finish() skips the add on decrypt failure but
> still subtracts on re-encrypt. 

This makes me wonder if the failure path in alloc_dma_pages() was
actually tested on TDX.

> A shared helper would want that sorted
> out first, so keeping the one-shot __init kvmclock path as a plain leak
> seems cleaner, at least for now.

Sure, I don't see why we shouldn't commit this right now and think about
a common way to handle decryption errors later.

-- 
Vitaly
