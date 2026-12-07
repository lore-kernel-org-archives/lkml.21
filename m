Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681719;
	b=pAAu8KDCMmIlcAujsrURAsLiAeWSzrqHDtbfO6J7qCVbTU20duumjWI251KqPZa4s0lW
	 /+Vtqiezx8J32AdyC24bq2sKjD92rLdSCgXNJjgVBeNfbAwqH4IsIosmxYsNEdA3fITOt
	 uI2vgfOQRYs4Hv/lDIbItr7xOBxftjpdDGC2X4r0Oyir+j/xLXnZbDmiYruhQmbbRqhvy
	 g3DazOtn0nUs6+oKSahuZ5ec4GInZlnWAALy9ySLrtp9jCs4XY3AiQdy7TLcKRKUVvHyS
	 fYrK95HPCNncFwdSzlbRSG+OqEj6CAx74p//UwHVzXDrjeo9jWpHz5YBUkSvsAfICDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=G/Bc9xMfduhcCPDH6MfUAjsRND0dTcSmMnUT42Ie1sg=;
	b=K1Xwo0x90vDBtbQFJVwv5BVu+12ny8TPK3IX/JmTFH0XQ5LrXhPhmbTC/y2/ehKQ8/da
	 D79U0dQ1vrkd6r2kWpc5OGJ2eePHHeYW+S3Aa9YIBQtJKZUHCBj3Adkw1pP2znCWD4Que
	 gUgVc7rSTnwxLil3aiAiS7QalFG1kpqI+W0sIosAo5FHTc+OkvSZLeN71mf562gRrrl+B
	 62Ko9YRanQi4UyupQ397qlpoKCMnj3sGiZPzqwArXIU84oMHlAjpNkElh3qPYbWy66orS
	 n/gOpv1+J1B9M0Ik6SgkkovYVJhAPSQ/nD5innfPAsnv3BTz1GfpmJ5mVcltHvjhDAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nq0lEsjt;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F56606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0F56606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nq0lEsjt
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so3203931a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681718; x=1797286518; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G/Bc9xMfduhcCPDH6MfUAjsRND0dTcSmMnUT42Ie1sg=;
        b=nq0lEsjt+j4ADyejKZ0aJ30Kjuo9bPgVErC0QssWGIdxUz0vR7o+c3ZWSIdUEBdprI
         MOiWqYshPSMxw4IR01eLTeM2Nfwr2YGmP/wZxQBRsX7jRfKUx6eZi5PtHg1G7NPqeXDt
         O6oHXTRd4yis3hLbixB39h8dtNA+JIkaU/vvYrzQoQim2nocxz+oFbKvTVsF3ifljp9W
         03/qR9QneTjJrJvFBV5BrRzIIHvb5tjy7prO3cMQxgyr5rcLnwL/zfB0mJmIIe59JK8Y
         YQZ0WYgRf7+kpvRK2SzvGX5dInixsCzFO08wviOmWyegDz9HOctNG4vDodZYMb32Rtq5
         vFFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681718; x=1797286518;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G/Bc9xMfduhcCPDH6MfUAjsRND0dTcSmMnUT42Ie1sg=;
        b=G8O1sWIqYgF3xQHEzB82JYiUHMPo2gxr8fmXmyDpVWNDhTaYMW9bp2jUnYqlHQNHOo
         e68oMwZ8yfwupmcy55ncp90dGPt76r+YbivOrLasXLA4x50YQOm68gggrceXj9YS6MB0
         8bM8H81glpEmVr8dS6h6po7ZRMKj1+qT1jlX3riEDaVsnxsFtGK2J1TmfHFP4lTgMkxy
         +xZZ8B2yfB/fKZ6AACTldM95F97Umqc36FMVvBlaFuvdLLlu2ZxwkNGL+/YVe4Na6G/b
         K31B3Tm7j1+TABUHYmy+tp7/L3Vep1yLQXY2NhNcZ4eoVoIJX/HR/FTwx+H9G5Ca/dng
         3xFA==
X-Forwarded-Encrypted: i=1; AL+hErHKbTuP1d9cuZhmb+No4buCW638evOoWDox003gsfzQQypJNh5UlSavAt3aYZneY5k3cxuRDUbFlfXAaq0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+TZt+75mqT88bO5ESIEakNIfSex2yivM/5AEgDY2koSF9sMse
	ZATR3L8boORj509vot36jXOHF050kwHR68/2VNHwUh9jcliiB/JW5bE3xLGl1C0xMLRA5M72xgx
	owENQYA==
X-Received: from pjbbw10.prod.google.com ([2002:a17:90a:f60a:b0:3b0:f7d8:3b91])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4c4d:b0:3a8:59d3:5317
 with SMTP id 98e67ed59e1d1-3b5e067af58mr11326648a91.32.1796681717824; Mon, 07
 Dec 2026 14:15:17 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:13 -0800
In-Reply-To: <1796204126.6B0FE65E.001.4jfXg23kdKz5Z5R@fangwg01>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <1796204126.6B0FE65E.001.4jfXg23kdKz5Z5R@fangwg01>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668113403.57845.1237955781255223702.b4-ty@b4>
Subject: Re: [PATCH] KVM: x86: Validate all KVM_SET_VCPU_EVENTS inputs before
 mutating state
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Daolong Zhang <dlzhangak@isoftstone.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Chenyi Qiang <chenyi.qiang@intel.com>
Content-Type: text/plain; charset="utf-8"

On Wed, 02 Dec 2026 17:35:26 +0800, Daolong Zhang wrote:
> In kvm_vcpu_ioctl_x86_set_vcpu_events(), the validation checks for
> KVM_VCPUEVENT_VALID_SMM (when !CONFIG_KVM_SMM) and
> KVM_VCPUEVENT_VALID_TRIPLE_FAULT (when KVM_CAP_X86_TRIPLE_FAULT_EVENT is
> not enabled) are performed after mutating vCPU state.
> 
> As a result, when KVM_SET_VCPU_EVENTS (or KVM_RUN with
> KVM_SYNC_X86_EVENTS) fails with -EINVAL on either check, KVM has already
> executed process_nmi(), overwritten exception/interrupt/NMI/SIPI state,
> and, in the triple fault case, even left nested virtualization and
> toggled SMM via kvm_smm_changed(), while returning early without queuing
> KVM_REQ_EVENT.
> 
> [...]

Applied to kvm-x86 misc, thanks!

[1/1] KVM: x86: Validate all KVM_SET_VCPU_EVENTS inputs before mutating state
      https://github.com/kvm-x86/linux/commit/6aadc7e0642e

--
https://github.com/kvm-x86/linux/tree/next
