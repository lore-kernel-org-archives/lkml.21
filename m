Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366066;
	b=LkBgXW37bK0HN57mc47EMCnrgo6Be3V5iNYJnckVwmqRrgc9CcrldU7qbp/9xypEuZgl
	 60sB0BMiHrv3NbXTxcNzQMrSKqGaDk1gnO6f8huajIzMwZreVbCSzWx01lRD1VpRRIsy3
	 0uzYOAf7DfzfQh4ZapblnLAffxeQdYEC7vIQVLYnfWhJrm8+spgYJaHXnR1JXnySJKC3H
	 vGXEYPmwK32HqUz/ZQgTBc5jiNsvRytudm7uTBvYzanmHq3NrCR4apR0z71p+/hkr97Oa
	 B6zaCxddICEv24qpiAGl8PJXObzcQkWuFeVBOHzP2xf3JrDD/rdkrfCoHURA9igJaYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366066;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RQGO0ZSNeypvh1nMYobWprLzNCzis4XUYxJk3y50/S0=;
	b=jz+VTAZwltv5wLnSWSVhAwaI+2HD/UPbORa3XeqA0YbxBsVrYULavKe1yNmQdWyFwfno
	 IsROzlQMthdNxiBpl7Z2aFKAyQ7JwfBrebkBX3cO5w2JedXqsVjzjtSu7zIuoPtm11nzy
	 5QpwYJTNvhQqzD07SIccnNsF0pBkDVvY0OetHEbseEpPTUxYFpsgXP9sErHXxuyne/0G/
	 KaLtp0sZmJceNWYs7aaWgO7lkvVCtahuY7vzF19AA/Dd9m+Eo+ZKTHeKg14Ld8G9jxkva
	 JiXXWqX9W2zrUHxfQ2BhwVY5z8ZysBlWnShHjwh1t0Jelo4CwUmTCdBJFawvbLw5Y0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IJYiMuXN;
	arc=none smtp.remote-ip=95.215.58.119
Received: from mta1.migadu.com (out-119.mta1.migadu.com [95.215.58.119])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1EF7606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1EF7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IJYiMuXN
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=t4qiYxl7uBSxs71/PccU+vQcrdW6JpdHYiLZ95ULMJo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797366063; v=1; x=1797970863;
 b=IJYiMuXNdKWLQHK9xOWqyxqAQL2bppFyrgM33ScRL5+CYQ1XLYc9PnwlRFICPWP6hwSdYsa0
 UB8n/JphBPmYKeGDzmzXEgCr/B1vOaP0QRiOg79wLKuRduYrXbCRN8lB2Oj0k5Bb62vy5Lzt+Bz
 jXL3407MVKPgDazjk0Tf6p5M=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4df47c93b372b4e5;
	Tue, 15 Dec 2026 20:21:03 +0000
X-Mizu-Trace-ID: 4df47c93b372b4e5
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Mark Brown <broonie@kernel.org>
Cc: Will Deacon <will@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Shuah Khan <shuah@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	kernel-team@android.com,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH v2 00/11] kselftest/arm64: Add coverage of interactions with KVM to fp-stress
Date: Tue, 15 Dec 2026 20:21:00 +0000
Message-ID: <20261215202100.1264462-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <6b0178c3-f455-4417-bf55-2a225c7c8788@sirena.org.uk>
References: <20261105-arm64-fp-stress-kvm-v2-0-81a5172468f0@kernel.org> <179710104258.2795047.9674963313956268958.b4-ty@kernel.org> <6b0178c3-f455-4417-bf55-2a225c7c8788@sirena.org.uk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, 14 Dec 2026 01:50:20 +0000, Mark Brown <broonie@kernel.org> wrote:
> On Sun, Dec 13, 2026 at 01:22:37PM +0000, Will Deacon wrote:
>
> > I think kvm already has selftests with a harness for running guest code,
> > so it feels like we should probably leverage that for the actual
> > fp-stress extensions. It would be good to hear from the KVM folks (esp
> > Fuad), either way.
>
> I did consider this, and did actually try that way a while back.  In
> general my experience with selftests referencing code from other
> selftest suites has been that it's a relatively frequent source of
> breakage, the typical pattern is that the tree being referenced will
> make some change and not check their dependencies (or not check them in
> all configurations) leaving things broken for a while and/or making work
> for their dependencies.  That tends to bias me towards wanting a strong
> positive motivation for linking two suites.  The selftests build system
> doesn't provide much support for this either, and KVM builds it's
> selftests in a slightly unusual way too.

I tried porting fp-stress-vmm to the KVM selftest library, with the
magic of AI, to see what it would involve. I think the library is the
better place for it, but it's not straightforward, as Mark noted. Other
suites can't build against the library, since it doesn't have an
equivalent of libcgroup.mk, so fp-stress would have to run a binary
built under kvm/.

> In this specific case the actual KVM interfacing is fairly minimal and
> is a bit disjoint from what the KVM tests are trying to accomplish.
> They want to run some guest code embedded in the test program and then
> return to the host, typically with some interaction between VMM code and
> guest.  This wants to run guest code from a separate binary that ideally
> doesn't interact with anything outside itself until the host gets bored
> and kills it.  It felt like it'd be a lot more work to bring the
> fp-stress loads into a model where they play nicely with the KVM
> selftests framework, and I think you'd still end up with something that
> looks a bit weird compared to other users of that library.  There is
> duplication but I'm not sure it's in things that are likely to change
> much, and the effort in bringing the two existing sets of code together
> just didn't seem worth it.

The port is about half the size, and it runs the guest images as they
are. I had to work around the library's constructor, which prints to
stdout and creates a VM before main() runs, but with that it passes
fp-stress on QEMU, EL2 guests included.

In this series, the duplication already isn't free. The IPA size is one
place where the two differ (see my reply to patch 8). If other suites
could build against the library, moving the VMM to it should be easy
(famous last words).

FWIW, I tested this series on QEMU (VHE, NV and pKVM hosts) and on an
Apple M4 (pKVM).

Cheers,
/fuad
