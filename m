Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515336;
	b=t6qFhJTaG4LvsVde+FsyoSoHeAnpPUw8AQvo1jWOT6Bw36ipHR4uL7M97czPJnv4p3NH
	 B78F1K/1WhSrdxD0v4HjI9ybb8zqbWkTJZuYQU7Rqsz8rVBlxBnqdZgnErY+aAwVSAS4n
	 ZIkqmPM6JnZTqbrzTPClS7jfpGYno1J9otfB/4497OCoNzA2aUd4N8mlIRbXZ2Matmo3e
	 2Zyx0YqHwQkDxsyyXaTpCNugYEroKwMP+gpdcjaDV2s8nv0YBnQtn9GeakyBC2JEZ6EUr
	 nb5Wm8RsKRQsNLeyA4XWuy+pMh7tRkiJkrTmdDFd7hlsV0BsdLkAtQ88Fps2or3SyTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515336;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=OfRDRmVKOUkELL2QVPB0o0rm2TlEGMWYl2Rt0JHRVXM=;
	b=TztOf96/42smKpfVyANaj1j4K2Uizb20C6MxujqqpMeQndW8NrUqsZTob4VwJJY6gt9j
	 yqsVwp7TgfqZev4iNqSWl1amlZODOKupOa8az5EwqoubqFHV93EqUWAjGzTjIrBuvze6T
	 Ehp/gZ3NBR+iElvyq9gZ/OKdxk1U3P67AUcUglm5IVD82D3Wta4oYE+EpOp31Eo45MWIv
	 hSfF14SmIP5PRLzHvnMRb/P40ICtsF71gRhzvBbNXA27IEidP6oCGe/k4AhnbB+b1r+OF
	 wVxYFaYy7G75bkX49c1WfpK/fJnGQeKjAu4PE33PSGEFluUYHRlAAvDOFOqqz1/vsrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XyuWP4oS;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25490606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:48:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25490606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XyuWP4oS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797515335;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OfRDRmVKOUkELL2QVPB0o0rm2TlEGMWYl2Rt0JHRVXM=;
	b=XyuWP4oSCm8+HPp9A9Ay/1WCWhRqPymPcHE2UBlDp6v26yFBWSeJmKla0WafT0X8PvBfy5
	iM7HDcx4cDjSOkVzIAF+obUlfvu1obqNFlLNFpvZFFgpgwm+w4Vl2Io1pRq9RwbHme1l2q
	zQ5ZsyopUcMTHEz1iwV8NmA+DSqK5LE=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-653-wbS3ao5YMseqIz1R6-i0lQ-1; Thu,
 17 Dec 2026 13:48:49 +0000
X-MC-Unique: wbS3ao5YMseqIz1R6-i0lQ-1
X-Mimecast-MFC-AGG-ID: wbS3ao5YMseqIz1R6-i0lQ_1797515327
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 974D4180047B;
	Thu, 17 Dec 2026 13:48:47 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 236CF1800BFE;
	Thu, 17 Dec 2026 13:48:44 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: David Sauerwein <dssauerw@amazon.de>
Cc: Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Woodhouse <dwmw@amazon.co.uk>,
	nh-open-source@amazon.com,
	Darshit Shah <darnshah@amazon.de>,
	Mina Petrovic <petmin@amazon.de>
Subject: Re: [RFC PATCH] KVM: Let userspace lock down KVM_ENABLE_CAP
Date: Thu, 17 Dec 2026 14:48:43 +0100
Message-ID: <20261217134843.129053-1-pbonzini@redhat.com>
In-Reply-To: <20261217132631.62269-1-dssauerw@amazon.de>
References: <20261217132631.62269-1-dssauerw@amazon.de>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On Thu, 17 Dec 2026 13:26:31 +0000, David Sauerwein wrote:
> Once a VM is set up and running, typically only a few KVM capabilities
> need to be toggled on and off. A VMM that sandboxes itself would like to
> refuse the rest from that point on, so that a VMM compromised later
> cannot grant itself capabilities the VM was never configured with.
>
> A seccomp filter cannot express this. KVM_ENABLE_CAP is one ioctl number
> for every capability, and which capability is being enabled sits in
> struct kvm_enable_cap behind the ioctl's pointer argument, where a
> filter cannot reach. Denying the ioctl outright would also deny the
> capabilities a VMM legitimately toggles while the VM runs, such as
> KVM_CAP_MANUAL_DIRTY_LOG_PROTECT2.

What is the usecase for toggling it?  That said, if there's one
I would make it an in-kernel, unmodifiable list of capabilities,
triggered by KVM_CAP_LOCK_ENABLE_CAP itself (and of course including
KVM_CAP_LOCK_ENABLE_CAP itself).

Paolo

> KVM_CAP_LOCK_ENABLE_CAP only locks down KVM_ENABLE_CAP. Capabilities
> enabled beforehand stay enabled. Behaviour is unchanged for a VM that
> never installs an allowlist.
>
> The allowlist bitmap is KVM_ENABLE_CAP_ALLOWLIST_BITS (512) wide. That
> also caps the KVM_CAP_* numbers it can express; the highest capability
> today is 253.

