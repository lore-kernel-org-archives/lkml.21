Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682605;
	b=WUkz/4dNX8HE8WR8OrvdXmfOaSILNiSSV2K64pGxOePeAfHZkzLmTA7pXORbqT05zOQn
	 3xrNisVgBSu2lSClndTIDxAlz4cjGwUEmnSe681lSxfUUa564tR5xWI4s7RjYakPq/JEs
	 34HIcjUqUvACO5ePe/JckGaxkNXoHLkL9Q06Vd3d5MBdPtZCtI1gY+ow3GfwBWRoLMuqR
	 kCrlPkGYzLrEtcZc/icNwVoExOU/3C11MIp2lyWMUjsuMrUnT0ooU/vinRrFUZsAQvsge
	 Bd41b1B5VSN8pGA7Zy51Ls40kwfoVDgBOWZ2u0g+fO0/LtL89JB6oej0b8ppJk2GchQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=feZSEEyIiEX96oNHharKBJtNQtwQKNCyHkzOQugaZUY=;
	b=w0LbmA7AEH1FWRW9BFTecqwE77mnh71lZ7BAQhp39qbwSpHc5fb9IOUl/1cJLdjzYpIu
	 fozX1aGscKXT2WQ3C5gE5MEoxanyX77zTJsr23qp0gVZWaYqi93wn0Puw4wJzltkIWEXt
	 TPFP+woW/2WU+PxJbhlsrhB7zO8fHR+BlDQNAVU1azZfr7g3Px2lmaVV4ilurJTNj3kj3
	 53mdFjcwv4+dJcx38l4hB/gyuCrToZpfSpiaPjXzLRlezDZbQYu5egJjdwf1VDESQRl7t
	 FmSexwe708ErvwxwZwDbPxNxAUwXyMmfuUGDY/ZSOW1uE2X3xnhA6sMW9sGjxls4Slg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LFkOQQPu;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91240606A330
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91240606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LFkOQQPu
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f17b9759d2so50749855ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:30:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796682605; x=1797287405; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=feZSEEyIiEX96oNHharKBJtNQtwQKNCyHkzOQugaZUY=;
        b=LFkOQQPuyYY0B7cWZMS88BcEOn5/07DMqfn+3ylK4hpagg5AkkKw4W1DzOD/cSQItC
         DZQxpnhAL/1Jr2f9R8ilQc882phVF1Pfj3Jk1cJWHWyAybG3h7unnodQvKTAo5oAmZGF
         xNf8XQT8DNyLMMwCkrosPKm7q0bp3Jj/8rTkSsfKn4Cs55HYOjEEH3lQZTAbdjlwQXRO
         hJvv9fksSVJ0PLAH9HWovIGl/V1PndPnfUdLM038TLrlqFfo0MAPB+ZRn1/nIUmSmWfG
         3Uq6xShfBNBzcmWvhHDoLalIX5uVGW40Yes+R+vqvSGCZE+JkBGaOHskJneenJhkbz/a
         J6kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682605; x=1797287405;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=feZSEEyIiEX96oNHharKBJtNQtwQKNCyHkzOQugaZUY=;
        b=p/WZbet5MiT3kMbCY45+ezorfEKka5RGnlTOxiFNpWYiLP5PXVdoX/GraKjmiho9Y/
         sG4db5ysvbJH30k1MlV0cD/e8SL/iDU5j+zzB7XkfabU4hsYnYcIMPPq323+ygkyMahQ
         1II0DEyF4nxDUWbYPQ/ziq4j6J3+yZ6ZD/PEz565dY8txcf9v/zxeT2eJqOsUbsfy3bo
         1Iu1QZs6TSVql+IV0nL13SEGvJOb0kJU2vrjgLCjmzq6LvI79yDmAZkrJUcmiD/IC2oF
         gMiRH3T64YGadF/4D/eOnkjDYf/M1KIdddqDsPZDG/1wpWYm/yl6BJsfnWRPZ6szp3hG
         t5uQ==
X-Forwarded-Encrypted: i=1; AL+hErH1f9sKqv+Tteq2Uw2iyoprJkSzcVxcA3/xsR8G/0LJXoH91nDIYxeVPy+4ddiUnYRAvkfL6LHgbEIF8cw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHi5wsNsITsJ64wZNGhfShxTHolGlbwkjwcCZEmeosm/cE5rjQ6
	DSg+BVX5RafDL4INIWJWxUxpyXFUs55rls7HzcU9DUJJ927nkpztZBbrLrcDijG9ZkurElbTDOr
	9sftJHA==
X-Received: from plbmg6.prod.google.com ([2002:a17:903:3486:b0:2ef:b30a:ec66])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:cec3:b0:2f0:4f8d:376d
 with SMTP id d9443c01a7336-2f1ba1a1a05mr125437165ad.37.1796682604894; Mon, 07
 Dec 2026 14:30:04 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:51 -0800
In-Reply-To: <75b8ccd5e278ce8f13bedeceb196f5b4ee9c5256.1794545500.git.priyankamani2100@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <75b8ccd5e278ce8f13bedeceb196f5b4ee9c5256.1794545500.git.priyankamani2100@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668147807.61209.5344294551037428460.b4-ty@b4>
Subject: Re: [PATCH v2] KVM: nSVM: Check full nested state size before writing
 to user buffer
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Priyanka Mani <priyankamani2100@gmail.com>
Cc: Dan Carpenter <dan@pereq.eu>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H . Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="utf-8"

On Fri, 13 Nov 2026 05:01:14 +0000, Priyanka Mani wrote:
> svm_get_nested_state() compares the userspace-provided buffer size against
> kvm_state.size before adding KVM_STATE_NESTED_SVM_VMCB_SIZE for a vCPU that
> is in guest mode.  When L2 is active and userspace passes a size that is
> large enough for the header but too small for the vmcb12 payload, KVM thus
> skips the early exit, copies out the header, clears and fills the full 4KiB
> vmcb12 area past the end of the buffer described by userspace, and only
> then does the caller notice that the returned size is larger than the
> provided one and fail with -E2BIG.
> 
> [...]

Applied to kvm-x86 svm, thanks!

[1/1] KVM: nSVM: Check full nested state size before writing to user buffer
      https://github.com/kvm-x86/linux/commit/fa8e374b8ee5

--
https://github.com/kvm-x86/linux/tree/next
