Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.48.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447314;
	b=iRLW1SFfqQy99r6P6KAnmXQqrikL7X6a3EmjLnzNMcGCcGX9cMwJ15KJQHw2YM2LwKrH
	 ZFm6VmQHGt6VKHINMli0O3h4oyl1RV33oIMBQWU1ORJADo9/f4cCWole6x7ZQquRZDEk/
	 UcRETfJcJejgSQD9ppZxck05a2YbLVw+B+MXDgjcqjDw5dScbhou1hOZ2dCsLZ4JXZMRQ
	 cQUhGNvKG651D2T0R9rgMXPiIOB8gNrVXV6keJIhWH8qG6Z2tvfKeiFTeTxaGCqeMdcUR
	 Sm1/Q9KULlnZygUEidqjFHD0LhE31eQ/lBtdXSnyZXRRbLzb1z3dE+MB/BkfB6QRNzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447314;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=KWh1FWPmBxE1Pfi05APqNoZs4Gb/Itx6VdQ/ro9Y6+U=;
	b=ewyOmIENNKWykjMops6YPhR5rpJOtltMuF87YOwqwvfUsz4OdOaauxMkZ7K3G8h6Wzir
	 +10GBvuLnt8286dI3V/Mald22Stxji0xFkvqATJDozxaeATZdEyoCLKbbnMJqFhzxC5ha
	 8F0lyhB4c5eIfbjgzM9cb73MrAMBBrUjghhJhXFqT11O3Lm2upEBWzzAqGK3yOyDV8kQD
	 bJtorPm6zfIszr6NYhehmtYOBB0S69lJf5dFhx/syPb2xjGwrcsSjMdUnBuOExslYEG+t
	 b7IzGi7v0phh+KohlaO/4bQUaN0ui14KltdW/SQcA5NrQ38QMLdHyP/4BgW+wkjs2zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ahmedabdelfattah.dev;
	spf=pass smtp.mailfrom=send.ahmedabdelfattah.dev;
	dkim=pass header.d=ahmedabdelfattah.dev header.i=@ahmedabdelfattah.dev header.a=rsa-sha256 header.s=resend header.b=gvpDAUcx;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=ta+T3wmM;
	arc=none smtp.remote-ip=54.240.48.51
Received: from a48-51.smtp-out.amazonses.com (a48-51.smtp-out.amazonses.com [54.240.48.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3147606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3147606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ahmedabdelfattah.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.ahmedabdelfattah.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ahmedabdelfattah.dev header.i=@ahmedabdelfattah.dev header.a=rsa-sha256 header.s=resend header.b=gvpDAUcx;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=ta+T3wmM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=ahmedabdelfattah.dev; t=1797447312;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=KWh1FWPmBxE1Pfi05APqNoZs4Gb/Itx6VdQ/ro9Y6+U=;
	b=gvpDAUcxMmVSqpmOUx1sYnipjvJ28ALO3AzFVC8kGLMDkrOBRiy2ZdH1EacjPwV7
	JF55eLrWjieNoeCqsrss4Jo8uHjLyu3Vwa0QyZOgHv3LwOhOEvkzzexL57pAIhopSXr
	aGdDzd8tLEUehNLVTPsfzwdGmpMxnJt3OaKPDdco=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797447312;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=KWh1FWPmBxE1Pfi05APqNoZs4Gb/Itx6VdQ/ro9Y6+U=;
	b=ta+T3wmMuNKdjpAss1YJkWQXe+jflz0N95mAIYBZr/Axfpe9frFb9nAO9I38gSKR
	rF59jE4BdbYNiwECUutHpIiqnzNaURVgK/edgkbnyBEXMHRM9iJwiQSegJIZRDBGI6y
	WK/aT5FgP/shIfBpqe5xL4QqmlHWfmElNymqYPUw=
In-Reply-To:
 <20261123-x86-apic-lapic-resource-v2-1-4474a572aaaf@ahmedabdelfattah.dev>
References:
 <20261123-x86-apic-lapic-resource-v2-1-4474a572aaaf@ahmedabdelfattah.dev>
From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, 
	"Peter Zijlstra (Intel)" <peterz@infradead.org>
Cc: Chao Gao <chao.gao@intel.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] x86/apic: Use the physical address for the local
 APIC resource
Message-ID: <010001a2803563e9-450de864-f1b8-423e-b79b-05d8e6210139-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Wed, 16 Dec 2026 18:55:12 +0000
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
Feedback-ID: :1.us-east-1.uCKvsN4fow5iTxhgdfCiLkD52dLS8e5zeZeNIHIyObThYgWj6io55JEpA9Lr59BibvMHOQwybONW0pi/CZ0koY1A1i17AG2yWEV8SeTaUDUkRN5zlcaoQEhviEafOoOqtPZhQs319GE3nsx7+JZeBdmAUyq6td6+kg0Qy2oXHvo=:1.us-east-1.pAEstvQcjyhQNKGKcgSlzI7SVR8ZSG5wSmKwiz/A8Dg=:AmazonSES
X-SES-Outgoing: 2026.12.16-54.240.48.51

On Mon, Nov 23, 2026 at 01:03:46PM +0200, Ahmed Abdelfattah wrote:
> Since v6.6 the "Local APIC" entry is missing from /proc/iomem whenever
> the kernel maps the xAPIC itself.

Gentle ping. lapic_insert_resource() still uses apic_mmio_base in
v7.4-rc7 and in tip/master, and the patch applies to both as is.

v2 takes Chao's comments on v1 into account: the changelog now says
what the missing resource means for users, and the Fixes tag names
the commit that made apic_phys a virtual address.

Is there anything you would like me to change?

Thanks,
Ahmed
