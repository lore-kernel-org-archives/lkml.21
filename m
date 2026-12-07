Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681577;
	b=h7b5BpmdK6YLSSRbS4jpChnuBxSvHJSrq7IDKPfmn7hm8J2oNerBHbT9qkHjJvqdkXu5
	 jLLgiaNjsm+yfuULPQI+v7X3l+tTrp77vg7cow7aSTTOLX/Pm1v0W9VPELjfB2WIcI+u2
	 QrM/Fukwn9B1eglez3IiSzERYq/5Ws5gRws0g8zICi3gfQnTnB7IU0wp30OK7anYzlA14
	 NlFaJ6dgus2vrhTgSa5yAHtNGhxQheD23ONjecogYpQ/DSA5ol85byLWKqf74hxIuMqE3
	 XhDU6+uFy9uy6CV9qdrwtLHhu0LKnBqMh4+l/eyjOF4xyYGHy5ENTgnDl5XXyehvbEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=kvyie5oORApyBGaqN+9dxuM7GTU4ZnK/wFcrglEusl8=;
	b=PQQSXemuFfKdXu/qtjSiG6RWZ+RVPc08bAmt0sUJPllnY0OVsnHsv9YBCmRLL/YnmYlH
	 C7BAR3LNZ/61yno8s1VSD5JZRmPco+iIRqvKghSsr1u2Yx1NVUqdE8OGZ+6E/KfGjm9g7
	 xWBT6Eq4LhZmnhOFPwrdKvmjDGVoGml4goSSCOAYP2YfT21oXBH4uQU4sMMqK7BsszMOu
	 F3Z2v2TqYH5rlSToQ8q0NbE57I+ruz/JBl7ZW8yD8ADgwx5ibi2dM9jaJ0t6Iz2mkc2fh
	 xzZywoMQmRzMvCYL+DEjKwig4g4F4ThqsSXmKFJYtrVZJ82JU17t1MqJjydZKNiEFTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OK+ySpWE;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD45606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BD45606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OK+ySpWE
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b58410c467so4493528a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:12:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681577; x=1797286377; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kvyie5oORApyBGaqN+9dxuM7GTU4ZnK/wFcrglEusl8=;
        b=OK+ySpWEgE5S/wZ+SNYK1yj0lc6mpHTYZ6Z5+0DcAu4A03EKOjSgqmjoSVaD4pc4pH
         ypOcbhFYBK/jFcE7OwBuaw81uJiph1WFjypA97bjv9+x5RIPozTFwal0jCNh3OR9VQFv
         RzLkZ7MKrIdbBMmy/nfIPDucEU1164hC0bUru8azy2kNqTo6d3qG9HCjW3nEJYkHFNl8
         KeqUiJY9xpqONOgUkWFk2aOc7oevnvDMD7Z9ZsqYO012LeAuEmEyaD6ava7aOkiyTW9n
         5XRFUNS0WgYLZwuss81Po2NodQWtoGxfkzWawEiGW8epbuK0aRsOjH387sm7jzFYcxav
         VjmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681577; x=1797286377;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kvyie5oORApyBGaqN+9dxuM7GTU4ZnK/wFcrglEusl8=;
        b=Z7W8woWxpwRuF/Fmv1a2BLBBXYZsHWmDthF0oBR44SA8VHR0LFiOG5jIQadaSvGdBb
         4X9mHUWlo+Nv1zHqQxZzxSLBzsKtzGGaWXPr6oQW28grK6ilH2Cqm1o9/uIYJ4UeOvf/
         JaDLiK2bzlxUVPjwMVNISfH6jejC5rtwAI0KbV6HCodJGxIA/w3nBmGSrFfL53TMee6e
         iREOPg0jejsxMRM+ajiAAGZxgR9T2nrw5pjz2UGGcabHH5rV6+QEGxI4RCtLGAq3BGS0
         0JhGE046L9SDmCGrFj/4IUFWXBtYcMP0Y2+lKSfQVHCFsik/5y6ftWyvI16qeB3dakAb
         1DFg==
X-Forwarded-Encrypted: i=1; AL+hErHjsquB8oUoQYciSxIKd0SIn72XhQzyvO9QHsytWty7Nqy413nFV1Nd2YkiPs9/xkKLsK6T0NAR8ceOpnc=@vger.kernel.org
X-Gm-Message-State: AB4q+uELV5baewX65iy4+KeojBIo0ijoZjeY3xSZriN0NTwfXg8guRbA
	P+zbp21Ze30P6OtWKEPIcseHGxIKqVVUY8AX9aGHVec2DAEn5lKZV9imOB9SAW5Y564h9FZN30V
	hf3JjKQ==
X-Received: from pjbfh17.prod.google.com ([2002:a17:90b:351:b0:3b3:e9f1:8371])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4ac5:b0:3ac:4e18:2390
 with SMTP id 98e67ed59e1d1-3b5e05543cbmr11343433a91.7.1796681576445; Mon, 07
 Dec 2026 14:12:56 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:03 -0800
In-Reply-To: <20261117212913.3634487-1-jthoughton@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261117212913.3634487-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668130526.59393.141410452046689617.b4-ty@b4>
Subject: Re: [PATCH 0/4] KVM: Don't let dirty ring resets pass dirty_index
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	James Houghton <jthoughton@google.com>
Cc: Peter Xu <peterx@redhat.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzbot+55eaa971f4924b62c9a5@syzkaller.appspotmail.com
Content-Type: text/plain; charset="utf-8"

On Tue, 17 Nov 2026 21:29:09 +0000, James Houghton wrote:
> Fix a userspace-triggerable WARN in kvm_dirty_ring_push() reported by
> syzbot [1], and tidy up the memory ordering and annotations around the
> dirty ring indices while in the area.
> 
> Patch 1 is the fix. The dirty ring is mapped writable into userspace, so
> userspace can set KVM_DIRTY_GFN_F_RESET on entries that KVM never pushed.
> KVM_RESET_DIRTY_RINGS then advances reset_index past dirty_index, the u32
> math in kvm_dirty_ring_used() underflows, and the next push hits
> WARN_ON_ONCE(kvm_dirty_ring_full(ring)). Stop resetting entries once
> reset_index catches up to dirty_index, and bump dirty_index before
> publishing the DIRTY flag, so that a VMM that reaps the ring while the
> vCPU is running never has a legitimately harvested entry skipped.
> 
> [...]

Applied to kvm-x86 generic, thanks!

[1/4] KVM: Don't reset dirty ring entries that KVM hasn't pushed
      https://github.com/kvm-x86/linux/commit/2f64289f7ced
[2/4] KVM: Use smp_store_release() to mark dirty ring entries as dirtied
      https://github.com/kvm-x86/linux/commit/9ccf377f2b86
[3/4] KVM: Annotate concurrent accesses to dirty ring indices
      https://github.com/kvm-x86/linux/commit/9c4f62c70ba0
[4/4] KVM: selftests: Verify KVM doesn't reset unused dirty ring entries
      https://github.com/kvm-x86/linux/commit/323fd2d41b9e

--
https://github.com/kvm-x86/linux/tree/next
