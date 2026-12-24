Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798090898;
	b=q+QZGVDcsZzhPb/K5t+6pnykr63j6TiIS+3pazDTt9+AFO+6ayvmLQKsmVKuAH6W5wFu
	 9ldJBHGV6diygAaNrhWLtbdGHgrZjEmcB4VS2V1eBZ9kp9vMQYOeWXXAtRVrhw6SnLnEN
	 125n3HpY0Gy0SmtDzmsD0AQ/Uk3CW3ziSq1/T4EEbDYW8kI0Mk7DxsHhHdEg/TaBtEgOo
	 daesXSxuX9X7L0/i/sdoytmJHj+wftJGrsVkazTuSngvUPiLfWe9IblSy7j3gASMSXzdb
	 EkG+Z0/ogGZ45lDEr5rO6g/1pEfrIqO8AOUmvBo6FwCgceSKzwmtmVncf5ehO2IB4NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798090898;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jVaR2S+/KqtYUkdcxzk1MxDx+yjEUErKYwEOjJzsGXU=;
	b=LgMFDXz2GR8Mg5rtAWphFNUZbx2OsRYJRMHq3Qsw21wDE3uPZYkznstYRy9/S/dUGZ5o
	 Gv6MRIKQPcuXuH6by/3mZpDFE8qUeY4IahKzUX5jExnKZ+KkC+fWDdAKqHNt1SbzJbu2R
	 HuIbGBdgyHutzjAwIpxqvEcpkp4xtx2AKF9ASrbNPj7H71wcNXY5rdXrLemcYls4NxBEb
	 rUItFrzQsjR776P7w7Ow+yHBtZ2x+YTjBZ/ttKSwdAWFMGSB5ppSpaodN3Ma12XhoY74J
	 J16/qR8zKQtpM9NH3tLHlPSr5twc15nkOPjnEybrmpPdFMqMWvTxMcl3AQsT3uzySGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Tu+z9GtK;
	arc=none smtp.remote-ip=91.218.175.78
Received: from out-78.mta0.migadu.com (out-78.mta0.migadu.com [91.218.175.78])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86343606A333
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86343606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Tu+z9GtK
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=tVimdz7R4kKhQJOoh12JxIftUYQYCEzQuhu+0gU0Mss=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798090895; v=1; x=1798695695;
 b=Tu+z9GtKj+r0NzFDR0En1D4GwBJCKTizHrsGaoytu70JtZMQ0Zk7x32m7lYYY7vaU4N8P2XW
 p2A1oy/IvpeqWU+7CuG2uwVhHRYDsAehvDuLjMzPbQHXXOV1SmmBpXcVypWOg5XCCQ+eYtPvOzv
 80kyv3Ze4ptFywTOgv973hoA=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e5314f288b906d1d;
	Thu, 24 Dec 2026 05:41:35 +0000
X-Mizu-Trace-ID: e5314f288b906d1d
X-Migadu-Flow: FLOW_OUT
Message-ID: <7353817e-5ef9-4c87-9ba0-ca8914793321@linux.dev>
Date: Thu, 24 Dec 2026 13:41:27 +0800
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
 loongarch@lists.linux.dev, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v2 1/4] LoongArch: KVM: Add lock protection with
 kvm_arch_flush_shadow_all()
To: Bibo Mao <maobibo@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>
References: <20261224011801.2691478-1-maobibo@loongson.cn>
 <20261224011801.2691478-2-maobibo@loongson.cn>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <20261224011801.2691478-2-maobibo@loongson.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


在 2026/12/24 09:17, Bibo Mao 写道:
> There is a race condition between mmu_notifier_unregister() and
> __mmu_notifier_release(). Assume two tasks, task A calling
> mmu_notifier_unregister() as a result of a filp_close() ->flush() callout,
> and the other task B calling mmu_notifier_release() from an mmput().
> 
> Here add lock protection with function kvm_arch_flush_shadow_all().

Reviewed-by: Tao Cui <cuitao@kylinos.cn>
