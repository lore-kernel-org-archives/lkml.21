Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091293;
	b=ZRbkBuIJuPsLJJG/44/Kf9alx1CaKZ2IBCiQ8Tt9vHRZ3ZU/A+BkHGbEOfgfqWkHjc3+
	 Vu7NqOAclJeUm+psYnnAIGCks7z2qut3sydankgo1tWGV1S77Idy/TT40OAioBidlBYui
	 bggMY60uro7KMSMrf3N6UzECAwDJSEf7k/cUhMem5Tyl6A2DfB3b70yIAD7bAsDopUg/I
	 dtebtC4gx2OBZ6XKAluHjwGaB7LSobiRsEDSrlLuVEvlx9+Wo7MssTDglxWv+Go4XpwjJ
	 JluMpEizqKkVnx18FS9m/+l7GDxpXClwn999u5WELplAyTFlyiAO8xZAQeT33G4+NhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091293;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9NJ0JT7P2Gxfi6x/diVCBPuNV78SL1z7v7Ic7PqnLNg=;
	b=yo+iCJnSiHmZ7u9UbcTAL2znCBBZ7my5otiWEtaR2TBtnixQ6/RGjT31Qmc3txEdTp6T
	 RDImISX2y0AjHLiMM865XJjGkBch+2fhcIWizlfH0ycaMMB5RphJ2Jhc574pVscEDE6Vg
	 PiKMVSL3G3i8RIqhx+2Em+LLlqFEdgzlSKC+MXYED4GEyR63i7PcWfhiWumNs19esFkJ2
	 A+AiMPHVlMjWT/HMezwvwqfCXYpHHBMHKYEr9mg5/b/udwF+L2Lk6qDoMl9MG67d/YZtq
	 HgIU5vUT9nVm1aOClTkf04KT3en1ns7JpddSGEi6NGH59ZK/vTHrF0IN7r+N5IT3QpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VwU4Upzz;
	arc=none smtp.remote-ip=95.215.58.71
Received: from out-71.mta1.migadu.com (unknown [95.215.58.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01067606A333
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01067606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VwU4Upzz
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=92FgtD1A5MEG1xLKJOLqVUVtATZHULz6Nbvuyf+pqYk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798091291; v=1; x=1798696091;
 b=VwU4Upzz8emRO+Gqt+0nrdW82AZOngrLtPyrdOGbSUssf+dOIxTuUlf/ZIOQqOb0u1k6Q0Au
 queGzCl7zBN9JxfCRElB1P0oGn18duzwXMHxjQnjRcAr5phi7QX5O2fqdrnibmspAa2r2c4cLo1
 /J3jnlMcHquhMJxjYEQJkpGk=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0c7c54aeefada00d;
	Thu, 24 Dec 2026 05:48:11 +0000
X-Mizu-Trace-ID: 0c7c54aeefada00d
X-Migadu-Flow: FLOW_OUT
Message-ID: <dd9f1ec8-f221-4094-8852-fe1ffc15aa0c@linux.dev>
Date: Thu, 24 Dec 2026 13:48:01 +0800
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
Subject: Re: [PATCH v2 4/4] LoongArch: KVM: Move page table walker out of lock
 in kvm_arch_flush_shadow_all()
To: Bibo Mao <maobibo@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>
References: <20261224011801.2691478-1-maobibo@loongson.cn>
 <20261224011801.2691478-5-maobibo@loongson.cn>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <20261224011801.2691478-5-maobibo@loongson.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, Bibo,

在 2026/12/24 09:18, Bibo Mao 写道:
> +	if (pgd) {
> +		ctx.ops = kvm_flush_pte;
> +		ctx.flag = _KVM_FLUSH_PGTABLE;
> +		kvm_ptw_prepare(kvm, &ctx);
> +		INIT_LIST_HEAD(&ctx.list);
> +		kvm_ptw_top(pgd, 0, kvm->arch.gpa_size, &ctx);
> +
> +		free_page((unsigned long)pgd);
> +	}

Since the PGD has already been detached, could we free the page
table pages directly instead of collecting them on ctx.list?

If we handle the mapping statistics separately, perhaps we could
also skip walking the individual leaf PTEs.

For large VMs, we could also consider calling cond_resched()
periodically, as arm64 does in stage2_destroy_range().

Thanks,
Tao
