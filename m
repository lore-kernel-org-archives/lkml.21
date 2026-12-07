Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652960;
	b=oqeYMaJHoI2qtPxvwW/MfSyfOmmJBl9m7u8CUH7u4m5u/4PS1gPUZQWGQBQNefS1leKx
	 soN/Ek3iZFZT2oRUF9FcoNLS22IohVi3TX6Bfaxd17qketlWAKSM6RpMWdVV48yiaj8Dv
	 5l0o171DWNloUt+Y1mKa/NoZYwlChkKhtTRYYPUK8Xy9kVvixNhW75NUSuYvdAtfjsejN
	 7naR7Enp+SnJ+vwxl+BvkLeLQS0byRg0IR3ta9iUhGxbKOde1XT9L5WgWWyO8OsnASkd9
	 tBEYLh6BSLw1qLo2Gdg+a9RMI1UXQs6XrhBiM9AL8XX+YCGNNanarqLlQ1nVkzMBAXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=BaLk9c2L5cnupZ2nWE7muKaL/26P4y6NZGpXT9YY7+E=;
	b=n9QOjg6HP589HotrMLVP35gDGA/WL2IvMsl/FLCQ2+eQG0ixpshmqN/mZmDUSa08nWco
	 Mq/W1cq64VzcwZihBUkA65xGLWWeea1uUOj1MRGKvEVPikbt3QJNGY0mWSqHGl13z2X8j
	 znoVadh5gO+W/nZ/kCvCKOPTMNb0Sxwj7fwhPBGXDa4pTPMcVb4myCyuECQLou1RlvL5M
	 yb2Chm/lXJhkmScmLmml3KbIjUende8TB4lI/IG3KbEr7GxN36rnr1everg/7LYzHOh6H
	 Kb8A9x6gvkCPsW3Sqqjt3GZ+/45/eQhp127MFxYW7dw07mRLP/8ph+h25reQiRKnK5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jMZcJoLi;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D33F606A33B
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D33F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jMZcJoLi
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b55745994eso3823577a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796652958; x=1797257758; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BaLk9c2L5cnupZ2nWE7muKaL/26P4y6NZGpXT9YY7+E=;
        b=jMZcJoLihJqwUWNPN7bPVBUqAL1cvHjmLjDf5QUavjkidI/c2AYyEXTzYVyu0RC81S
         Qw6WK0gO02AC/QgtCYFqobHmRzV0CdC0aPsaa/crN9NBh2m9O91dmVBhnbnfykkJdyqm
         /x29QvVOS0hlVcgwf79Zkfw3x33xdy02fr3MhePuqoStHtJsAnrdZ7XfcUhCYsnHky2/
         QDPgedeoUUx3obrkk0h8H17oNJa9xyseiByu/dQnI2eaSG/kmWWGx8eIMQqiF81fwG+o
         yEe4NuruBXQpc74BlFt8TOoVdTA1r9WY2mdNjodGJjKapYdQdxJVMtEquNYBSb8K3ugB
         XwIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652958; x=1797257758;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BaLk9c2L5cnupZ2nWE7muKaL/26P4y6NZGpXT9YY7+E=;
        b=j3CqFfdjzw7laOFdXacReHZLp4hzrdtOeBLnjP21Py4Eeq2nMmiCJEu28cnmZl1HkZ
         C6P2nz88BoT225ExcdMK5bVCsysDBxsoBftx4JU2r1xzzO+lN0+S9YUe8rovb1USl5me
         +liAFcMgc//EBjFI3xBs1DRi8BFVxdthDXvoS2xfORt5vLzNjWJeu3SmCM+Y3wWgCAUU
         s8QMVdZUBM5Ea2OuLNN17Th9pl//SzBcDocmNXDWrnJ4pAiNJ/WLukiO3cqtxb3yv+l/
         t+tAEyB18qfNLcncSchqId1lnE9qSdPCfzr7aX5aBiyId/CgrXFmaaxT8Hd2UDu4gUZv
         hQDA==
X-Forwarded-Encrypted: i=1; AL+hErFuSuyUdCNc2Ain26hUjrwLjaPhBFwVSTbWuaklvEe1OpAoJjgOQOxvE5EakrziB4y1o0TFTsuU7l2K6v8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUzXojcWS3DEWjMt5KDOWDMUaxWVXkkFU5gSvJEuKFlOGwGYuu
	3r07jmQzY/zTOjORaMtBnFyXIyoeqBSWE9FJt4Ym3MYZbZfYuuFXxuQoZ30kc+ykXu+uD734EC5
	hkiwp+g==
X-Received: from pjez9.prod.google.com ([2002:a17:90a:149:b0:3b4:c0b:389d])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4d0d:b0:3a8:337d:228a
 with SMTP id 98e67ed59e1d1-3b5e05491d0mr6136748a91.6.1796652958296; Mon, 07
 Dec 2026 06:15:58 -0800 (PST)
Date: Mon, 7 Dec 2026 06:15:56 -0800
In-Reply-To: <20261207060851.53832-1-weichen.chen@linux.alibaba.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207060851.53832-1-weichen.chen@linux.alibaba.com>
Message-ID: <axa_nCiyy2RwQGs_@seanjc-mac.roam.internal>
Subject: Re: [PATCH v3 0/2] KVM: x86: Fix stalled descriptor table accesses to MMIO
From: Sean Christopherson <seanjc@google.com>
To: Weichen Chen <weichen.chen@linux.alibaba.com>
Cc: kvm@vger.kernel.org, Paolo Bonzini <pbonzini@redhat.com>, Shuah Khan <shuah@kernel.org>, 
	x86@kernel.org, linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	srutherford@google.com
Content-Type: text/plain; charset="us-ascii"

On Mon, Dec 07, 2026, Weichen Chen wrote:
> Fix stalled LGDT, LIDT, SGDT, and SIDT accesses when their explicit memory
> operand maps to MMIO without a backing memslot

Why?  What is the motiviation for touching code that is technically broken, but
is almost never used in practice and has been "fine" for years and years.
