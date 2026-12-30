Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620126;
	b=yIe8X6ZTawXyKTcHMB018y1lp7Ov6zn1swk0KMCo1VgoYCft1af/W2eLtEtQRHyc/jvs
	 ua3dJHqFhwRo5odL1O4IBDByYUi3wSoELu1szoxeu2+X0ZEAeTTreT4ZTItyVUxGRGXVr
	 x6jVPItCnzF/NTJ8/yKjmrXI6926S5xWmuVxxplDOXvSkiX8bG7Le+9B7vQZjptaedMw3
	 E1BwuOPXBp9cCXHaaKyuptCh0wuJXLFtDaJUzkPc+1ZsPEY8Uy3WGabPjfwPvcFAevwXv
	 /8y9kyPd+wWnX9i6K1YOxgU/QZ+fjBMrGXcW2q8al6HGTmPWS4pz+TM/GP2OSmBPejA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620126;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PlD2h1f8nO0ySwSnd6p/+VXojyvverpM47DMli3yjno=;
	b=RUWItwAkUE2+JG45sdIAP/Fe3KOBZiNv4/aM8RYyEe5MsOKWvzls80M3SWUk3NYNH4oF
	 T2AOf6P2QxhtCd/l31PcFpFT0Bcvd7vKgljhstbY8acWvZsg9t3sY4O2VEYAdQSCaibYL
	 dvI0wPHv+xkhZq+/l9tbJXvuYJnye943q7LPjFypyX47uNzLek58ckYNfviAHTGJ+bVAv
	 XTJWb3PAYJUi+Cvg/0dn0+8qlZjFxIq5thPBStD0LXl7UESjhMb/+3oV5DeXCrVP8dXEa
	 5o9wVTq6rDBID2NZQojusXhzv/5OxKl5SRa99lxp17JbQyCl1Mafmu4rT8XMoZtySkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=reB79YlS;
	arc=none smtp.remote-ip=95.215.58.147
Received: from out-147.mta1.migadu.com (out-147.mta1.migadu.com [95.215.58.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A546606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A546606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=reB79YlS
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PlD2h1f8nO0ySwSnd6p/+VXojyvverpM47DMli3yjno=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798620123; v=1; x=1799224923;
 b=reB79YlSt6rGai1gQCCsQiB5NbgONPaOwGbsmNYdpdZHIUXhjW4HQ+wUE0uUiiEjaLF473Q1
 imn20cVLlj182TC4bLZZ/LrVXQpI2Fp9IfsBDb4P76/LoMWjDOCATYniniawnuSoSBwkAynLGFc
 n9pzS6GPbIzKaxMbKl1uDAQ0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 04c1e87c48f1e9ec;
	Wed, 30 Dec 2026 08:42:02 +0000
X-Mizu-Trace-ID: 04c1e87c48f1e9ec
X-Migadu-Flow: FLOW_OUT
Message-ID: <243ac7aa-997a-4384-9146-edc37acb8aaa@linux.dev>
Date: Wed, 30 Dec 2026 16:41:56 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: cui.tao@linux.dev, WANG Xuerui <kernel@xen0n.name>, kvm@vger.kernel.org,
 loongarch@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 5/5] LoongArch: KVM: Free page table immediately in
 kvm_arch_flush_shadow_all()
To: Bibo Mao <maobibo@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>
References: <20261229081811.3406003-1-maobibo@loongson.cn>
 <20261229081811.3406003-6-maobibo@loongson.cn>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <20261229081811.3406003-6-maobibo@loongson.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Bibo,

Thanks for picking up the suggestion.

在 2026/12/29 16:18, Bibo Mao 写道:
> When kvm_arch_flush_shadow_all() is called, and the secondary MMU
> page tables are no longer in use. Since the secondary MMU page table
> walker is lockless, the page directory tables can be freed immediately
> instead of being added to a list and freed later.

I noticed Sashiko's comment about the additional smp_wmb().
Since the barrier is only issued once per page table page
being freed, I don't see this as a blocker.

Reviewed-by: Tao Cui <cuitao@kylinos.cn>

Thanks,
Tao
