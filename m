Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067961;
	b=4dUw8MDW2Lc4IroMGtFN73pM8CLoGTNta46gjpZgI6aRWgLekMNbAJtWwuz1Z8dLAFZU
	 l/qkg/pXG//hozO3alBKgXp5UWBWL3d98XBEu1I+ZvuO62rVL3OWzc99ZxCKbNI0t03DO
	 l1Np7O942eBDvzm3uuly60vfU/2AXLINKGvy9Ql9ti2ntEoFxGEp+rioOm3pHYmq4wUnn
	 wgAN1ijagpnkGm5CbjRXAip1IfLMegvQZYDMlMqiIhO5y145zIalxv2qhPrVjdihNlxLS
	 RzkOFywHMM3HBmvqneWSdig4w86AgUtghGu4j/OdR716bJjyyBbOB+HtOTReO7TIkwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=JqWXwhtBelbPz7PgkDjX7zfP6zXKFxRdrSwhtwQX67o=;
	b=1Q6GIP52YLshYsSRUDDU8eIYXl/IfVYZtqKgY+4scZVBBF0oSrHGPSqkEXDshI1Pyvwy
	 QmfxZO10E1aAuAEEsZCo747IhC3j9Dp7GAut28UuGfEjlkqRWz2Jzo8sLXmgv9j2Lgdla
	 KO8NNEG5L04wuSUyJBn8TNMw3bN4NNKnr6JJsJyP52R7x1INxnFA/VIcCSRSpUxd37eO/
	 D1fz0b10TpzJNVFkrYcZjtsZaIGyYMQHrhqeQOSE8posIkWMQZmcuoXg8q+4eazlv1lf0
	 8zZGQpyuXnV/I7Is6rpG3itXAzi8ft0YwDo0AvVB/qXINoUyMy4Ma18vWVYIt62+LwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lJRZiZI3;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199CD606A6B6
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 199CD606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lJRZiZI3
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-923e570583cso13057376d6.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:32:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797067960; x=1797672760; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JqWXwhtBelbPz7PgkDjX7zfP6zXKFxRdrSwhtwQX67o=;
        b=lJRZiZI3+kU+j4JkqYKhWUr+AHn6r1xXBr8C74enlfUjJL2rTAQ0ID4AwryElNLUTy
         FjUy5nqYjfswDxJzMb1MFH5IGPJbAmVFJlO/qbhTXwJZ3INjh41O6hlHFLvnSKjWnED2
         bEoEMmffFfLtfTe7DagcAtIa4l0aOG/MJyzJs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797067960; x=1797672760;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JqWXwhtBelbPz7PgkDjX7zfP6zXKFxRdrSwhtwQX67o=;
        b=bgkqUMae6D06mYy7oDAZrusCr7Woj8RNvVNrrw+693AXSVar5/nr5ZWkRzsIBBM7Wl
         GNEFtmR9Dlrc6VIt3usBdo+wp8Hlr9glDSosh3KLHkEjw3HjDJ2+p6/CSbpQUu1JLW7s
         OBwbj3N7ksrZNxDiWnq2pJbpWvfvPFFStoiBQzmVKtK4GPcwl0Z7DSU1C2EYec67ESXd
         Q05NYxwkNODqdosEGmoXr/TmAphKKQvbVhVV7QNBHGANUlS0XLCBXQVipnR/6lXP9T6L
         UJWGO2SUSps8N7YZDGWU7+TfI92y2LEMJjljGbN8GsoT7WHUjix2NmufaFlwP1CIzy4o
         zDwQ==
X-Forwarded-Encrypted: i=1; AL+hErEYhyAbGBewCyhjbdQN0N9SvWi1tDIuZuF0Y2P3kCaSIjQU/CgxmLl0qwXwezA+6e82hNV4SRbNaVQYvGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvhEe/XmBh6Akjgf/i012jIxR3TdOpZcQk9GzRL2gHrEyPbRnY
	+vaW7rRk1RtTPTP+wYMoDzTt5OyZUC4mMEGoKgMX8Ub//GnGEkcH81AEP+kZHna2G3E=
X-Gm-Gg: AZFdTZckK+pRRJIR5u1Gqjg4dFH4VwPeAb0+zxIilR3xikBm+iqUCkUfLLMq03AW9fm
	Rmcxc19FAygj7PUa0L6kqTtSo1ITFv/G06Uf8zT/byLXBumWc6dQurZp8Qa5Ws0mSs62mCpqUrF
	0hbziDqH1FposKdN4ZvVGHXWw90l1o+EkGszEghARfO5LZfHgYjCpS7aLIInUACI2/flrQBs+vI
	XxMwnMSkUxbuCfyrla/zDZOjvcJT8Al+VwOZVSFE5VhBhy0a8M/U42SqMnpLnjt8iSpKfp6m/iP
	OldfVCkFeFeMqL5zYGP0iH9HZhn+duBAJWhprVBO7bd2UaoMELbx+4kOXx5D70bZmJZh2+hne7Y
	g8wh+V/aufZOBX7mryByv56RoL5eQs93Xl/v0qT1TYnSIEmax6bU7g40+lVpqGd6d/tX316cjXP
	LtQZW3Bmcn8+4u1QDEDSQky8jnsPUIgwmxxmdRYgWhFLBnlX1bFjd7Bun/UW4gdHeML1WXyeC5J
	ED4z0+AIyqlAIcx3IKsNwNFB3Vzs+OaISyP+6LF7f12i/PGw/89sLrnLxUhqKddoQzK9Ksifjua
	9AIR5G9UZ4mfFWDPCi0b3ZIyoUBpWleD/jf8/85UDIlMwTweLtKg+fFWuyIQtZR2VQcz4WEk744
	xbDl2FlHKecjopi8NbyraNceWqIrkcRR8SLggrr442alBio1ZhrhvY8aITHPOGg3/M+siNXiN0c
	gW5V5ISwE2ws91apDO7ioVHD91
X-Received: by 2002:a05:6214:5705:b0:921:7e67:bab8 with SMTP id 6a1803df08f44-923f5e1c3e2mr21533086d6.37.1797067959960;
        Sat, 12 Dec 2026 01:32:39 -0800 (PST)
Received: from localhost ([99.196.129.226])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3efcd95sm40907296d6.36.2026.12.12.01.32.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:32:39 -0800 (PST)
Date: Sat, 12 Dec 2026 10:32:21 +0100
From: Chris Down <chris@chrisdown.name>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 x86@kernel.org, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, linux-sgx@vger.kernel.org,
 linux-kernel@vger.kernel.org, "David Hildenbrand (Arm)" <david@kernel.org>,
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, linux-mm@kvack.org,
 kernel-team@meta.com
Subject: Re: [PATCH] x86/sgx: use the page walk API in
 sgx_encl_test_and_clear_young()
In-Reply-To: <d9244129-e92f-4d91-b73d-5a9f38663e5f@intel.com>
References: <d4e9284c8f2d445090054650cd1639ccf144c2f2.1796971445.git.chris@chrisdown.name>
 <d9244129-e92f-4d91-b73d-5a9f38663e5f@intel.com>
Message-ID: <ax0Upbthl81dNB-J@chrisdown.name>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Dave,

Dave Hansen writes:
>No thanks. 2 lines of code saved for a completely untested patch.

So, I went over this a little bit in the changelog, but to be more explicit
the point here doesn't really have anything to do with saving lines.

On the mm side we have for a long time been working towards getting rid of
apply_to_page_range(). I have just put up a patch [0] to stop it from
getting more users in the meantime which is now in mm/core.

Outside of Xen and i915, SGX is the only caller left which uses it on
process page tables and the page walk API already does this just fine (and
more efficiently, too).

On testing, I actually did do some testing as I noted below the line, but I
take the point that you care about real SGX.

To that effect I have now rented a bare metal machine with a Xeon E-2356G
and 378 MiB of EPC, and ran the full SGX selftests on v7.3-rc1 with and
without this patch, and both passed 16/16.

To check in more detail I also put kprobes on
sgx_encl_test_and_clear_young() and its PTE callback during
unclobbered_vdso_oversubscribed on the patched kernel, and both fired
reliably from ksgxd and from test_sgx itself, so the reclaimer's ageing is
clearly being exercised and working well on real hardware.

Happy to give more context or details, just let me know.

Thanks,

Chris

[0]: https://lore.kernel.org/r/c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name
