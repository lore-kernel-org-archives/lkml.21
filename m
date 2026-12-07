Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681594;
	b=r6PqGE6XbNXGjrtg1sF0Jw0dcZlMU/EaBejT/pbPzYa+EkXZC5MdVhRcQFB+3N+KBajp
	 lRXVFqwvePtQOEyqHSvb8Zv0ElqoW6S9KxZu1yPOdtT9iSTJq9a5zgITLNfs8yCcLySKg
	 f1wNrGnkQ+o0DtD7nyrniUuZ60GtK+th67ga3x7aCRWWznU8ycg+9032vS6g6mZAHEk7u
	 GaWPlPQsaisMrpeF6Llo7ZNns1XzOg3xsB3rX+kwfob6NZUUE6Ee4RjC7SIMDsW7WA90w
	 A5gRHXZOC222+jRGqVmeE+dWfEEp/SuSSSFPEfy7xbF9gK0T+1axobhQVajk4kMe5ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=7O10CRhWtOhHxZS0/RhyOawXoDvxTGbrY0jfNSakU/U=;
	b=NnIUTuK1lP75wzkJQAezFkpXyPBX777r4U7P66EYyuKli0J+UbLk+DFH/Zxv17ggFl+E
	 Sad1NGK/qrAeFl5nEEKBH9BhNSqB1teQ4cr4N1+r9ietV6n2hdL7EksgsBw5ReIK4HVuU
	 hSgw6yc1MCnZa2j4BzXDP1NcdNIX6E7EUBlayFTpzIQVERg+FHer3UP5NmkuZSr39V6yE
	 3xTgb4jrZJbabsTu2KsHs0G2Ov1EfuPG+FIj92VPDaB1bdTV4KpxNQdvudEuPkZ0buu9I
	 KYrT4Yc2sOc73aIUMtIOmVTtHpcrFAa63a/n8D1R3N6sMGqYhv7tHhdsVmVPR832qMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Sd8czA/C";
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D07606A334
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14D07606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sd8czA/C
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso141834a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681593; x=1797286393; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7O10CRhWtOhHxZS0/RhyOawXoDvxTGbrY0jfNSakU/U=;
        b=Sd8czA/CQmglFuLaSIM/YpfmStMh5YGp65YibHqIR1iNRHuppDdVRpy+laE9y/WS/V
         JKljLFSbG+CUhRmjiacBIlk6nMqKTKl4DVlTIHzef9iRWYk1hK52PGBnONnGvadJO6oG
         +2pczg2VNRDefz3wTwdSQv2cm+cskPCleKLD9eBmrhgFp+qAjN6S+6gFumMHFOL7Unb+
         55VRgx9uS/YlJbaV+lOgmHxLd++opBjXedwkUeiyRku9gmt9n0OA7/7EVFxZkRCE0GOQ
         xUOaHYGjWygxGRenuI3iBejMF3ZVfEFzMGYo1i60F7FDPBXDnYgoa5kDegRcsLkuNrF3
         Pgfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681593; x=1797286393;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7O10CRhWtOhHxZS0/RhyOawXoDvxTGbrY0jfNSakU/U=;
        b=myQoFADZ2UU3X4UZrzBiAxU6/ORTjmTB2EW/t+QYrB8nzq+Hb7Z9Qgf9WfTXflb6MY
         lusY7POiKCyaJdFxzaGrlE85cQYMlKKDsgUv2LNOHPQHv9Fqx9ma0LWSSiDQblejUaoK
         9eLELx3AnGdXSLnus1yQkl/OkooFaMQDgydmft8EsybqGz4q+DsUuntNhTQ6NRMyHqoh
         9Qk63WsvNdFzAS3w1BMksGl2ROt+y9Eyb2ZGfjHMq1LVwIk4F4OJYTV8YRNc8XKg8kp6
         DAusm4RK0tzvSRP3kdMmLaPpoTxcF05rZNPSgNHQYTQ/l0IvmX+BaiOuHthG/dI9Zuvn
         qk1g==
X-Forwarded-Encrypted: i=1; AL+hErEcmeutvVEU9Ry4D8deYiJjmWWQsT7VFmQbJPtepv3esWeeRcnKWEYVbUDO4vOHtkwm0YwUnPmjQBy5oec=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQdcyF5iBavlNXwj2n7Whn0dH6iNMHO5XZFfO23FEdhYfMw81B
	2tqoJ1WmvI+3HG+u3prGwiApa52909U7gl3NcWBovpvRzY/k/Lrvc6jQD9g8gll07sZ8d3ke+pA
	GW8NVFw==
X-Received: from pjbqe16.prod.google.com ([2002:a17:90b:4f90:b0:3b4:3183:3616])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3c86:b0:3b3:fc1f:a5c4
 with SMTP id 98e67ed59e1d1-3b5e06924d6mr10230884a91.20.1796681593332; Mon, 07
 Dec 2026 14:13:13 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:09 -0800
In-Reply-To: <20261123153238.1036972-1-smish149@asu.edu>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261123153238.1036972-1-smish149@asu.edu>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668107999.57624.13231543640297473648.b4-ty@b4>
Subject: Re: [PATCH 0/2] KVM: Fix lost dirty ring entries when a vCPU is preempted
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Siddharth Mishra <smish149@asu.edu>
Cc: Shuah Khan <shuah@kernel.org>, Peter Xu <peterx@redhat.com>, 
	James Houghton <jthoughton@google.com>, David Woodhouse <dwmw2@infradead.org>, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Mon, 23 Nov 2026 08:32:36 -0700, Siddharth Mishra wrote:
> A push to a vCPU's dirty ring can be interrupted by another push to the
> same ring when the vCPU task is preempted, which leaves one entry
> unwritten and makes userspace stop harvesting the ring.  Patch 1 fixes
> kvm_dirty_ring_push(), patch 2 adds a regression test.
> 
> Found while fuzzing. An AI tool helped with the analysis and the patches.
> 
> [...]

Applied the fix to kvm-x86 generic.  I don't have bandwidth to review the
selftest right now, and it's non-trivial (I'm not entirely sure I even want
to carry it long term).

Thanks!

[1/2] KVM: Disable preemption while pushing to the dirty ring
      https://github.com/kvm-x86/linux/commit/8edb2a45c382

--
https://github.com/kvm-x86/linux/tree/next
