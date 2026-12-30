Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798614077;
	b=pt+Z9LUh4AinpBPdSdmeT8jFNqIpfWjZlpjKg0qGax7LaeWziXc4xGOjkxUkDBKawU5N
	 AZ4ziIZqgVqchIxTuPlyVbNsht/ppEdwTae26Hhmvv9FK/tOc6LxR16dluYE5+Scqe65h
	 i3wkEjF2JCnKUwOGC7mwzN9CAgpD79h/hmUYNxr1AEwqE59BzE7D96qtHBHIR44o5Lu/h
	 Z2ks20p2rc2CEli7wvBBmo2F62AnD0XHqZSesTGF08agnCASR8q3QKPJJBzVF17avk9KN
	 UyN4Ge/m1PAI2BH5zWAOiNg19yvl2Q+shDm3FnLN4VfDng9jPh1JUcLoVPrfHvSBmMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zPPSq6TztMTzmxCxn4eKTxy9Xs4t7QfMtbTWWTMOG5Y=;
	b=J9KMiLN9icFO5cyIrAWHRKKHm6c9BwQFeHDaAPnIX3CEOwVUjOsmz7JgS8C2zuPEPb+D
	 cDi1+U3zyAsg9vBfrADcaqW/n7WT2EIdv6y9uvQLkP5n7UnVjvuZ+shtDFR8BvtbFLhQj
	 e6ZfF7tPWuZsa3uwGkCNiJiQKc76LBmsgd+nKJpPXVqYe57bljQdGQruvwwVyEmSQaLmB
	 SaY0/eF1J6r5SFxKMOB38IhjAhf3VYZv0wvqYTVuJrdBFlG7OCuU3CiJ7e/BxKICBHrFG
	 e0TT8Ct/Y2YD1OsS8Yd38+O42txUSTj8ZnxUBUw/W47yikT5pKGyTNsnrlsPB/RD5eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=N509XDbG;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E412606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E412606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=N509XDbG
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so2974910a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 23:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798614076; x=1799218876; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zPPSq6TztMTzmxCxn4eKTxy9Xs4t7QfMtbTWWTMOG5Y=;
        b=N509XDbGPlBR7cZ1nM8o9eSfsuW9ylkJXO68Z1FO+jQFExJqIojs6vpXyNZMTo7y32
         J8Ja5p6umm54lQWWScMFfXjlTVZYxOtSc5kbRhrKjB6ncta8ycNnygzz7nUm7Ia1LZ7A
         aM4uS/0PHwfHRjGc84se2idrsT6Z0yWHo3xyG1xSzEb2Wl1FUZr8J3y8Lk5lNHdt/X30
         FiP+31SVNbu0NPE5JW+8JhoMJUNBz4sOoasKczOvgigYbY2965ADtLI8xjZIrJQIOJ9G
         14o1j5x2f1IwSaHT4dKfAq/zc4hgYO0UPsHqpy/XQQBf6srZl753/a4c8D6NElUnmJEv
         nlHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798614076; x=1799218876;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zPPSq6TztMTzmxCxn4eKTxy9Xs4t7QfMtbTWWTMOG5Y=;
        b=bpOlu02REDOwS8bV8eUfVtcDW2lIB53ALzqUeUJ1VERxTmvNdP+Ax6G62Mpa9qeexc
         A53ADHmLIaOOpBA26U70Gr+E06aRllPE6yxu1GFKyt2hDx4rhYXT7vuaOyrgl93dyEV2
         KGPhxXjUsUlZcy1FoCeCyyCneSbaJxspGNLNAt6i26TWwuoo0r8Ia+GyginaXcUjFOx5
         W66YFtz2MR4v/NAo5lc51AJmblOJNHX20GubnWd32MOVGkesuD7Wt8q7WFzztdBGDmQm
         r6J5xyK5ohGhqNajF4wSYuRJbZiFYpTFnk0tmRDD/Jpsgq9s9UZNlE8DeouTI1GO/pkl
         s2QA==
X-Forwarded-Encrypted: i=1; AL+hErHk+FRW0wCfN3pwlCTgtKotk59jlEi5mPdcoqr2m9Mg3I8E/JjdJvHlv4JoOUBw4sc3G42KHdumK+30wTA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+Q2iyW93NknVm5QpBfX9qkt+SbY/E70XFOGfie4un4RqKdMnL
	KCwNTEe8Xb6wecaxgk6bRijdF+k1+P8pE1g/VgiTWlfBg5jGUuc0+uMwpypUvmn5uYc=
X-Gm-Gg: AZFdTZe9ObQTPvdH8r/brJFTinZwCd6i5ymW0r3MAQH91eMaBBbQNGQ+1oa2PUMhK48
	4y2uwrHq4pTi+59aPLqswnW1w1MmlSQztkp/C8uYqunrOSF8QARYB+mfQF1hJkDoQtlJ9EFHgQV
	EsU/t+oMQ1+bKuJ5xc3Uadx8CgT9JBM279+Tqca5ZYbIdk69WfwSx9AlcpfrIttRnieJ0Hnjal5
	JvpztDhFVfnN6tChNy4EIa9K66BNdmds2fTAnjeBIv4kUT0hDu8EldxqKYnEtHd4oNciMGWqaCx
	GAvii3y8HwyQcrUOcyEUZD3oE15J6r/Z0tgYatJZXDBWw16uRRr91r6UsPm4AK5Cgy14QoZFxrf
	i/9DyNetzX4mrAtfBrT/+7rNmYOU0k2ecL3mHV3c1sO3OK+lUcksmucuLnAcw7q4zQwb5QTm3b/
	CCx9aB/4mOj5bE90LjxD8uIjay990zU4CXGf0+wV571uC7MpPxF/11UsbpfMo5qdfvJnoYKlCxq
	oD2iVJK7xNjm+jg56RU02fPtT2sBewzJh+QtRb155Utl4RDv9BwSiNLhInVyFb438ol127MLjQ1
	OatsDq1jK45yr7ymV8PKjozKf9pUNHjmzUdXNovGIV5W0+84hjO/Vyo23D3ZBxjm5qr0EQ==
X-Received: by 2002:a17:90b:1b02:b0:3ac:a521:95e with SMTP id 98e67ed59e1d1-3bbbb7c3b32mr20871525a91.47.1798614076327;
        Tue, 29 Dec 2026 23:01:16 -0800 (PST)
Received: from plin-1878 ([136.226.240.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm25843384a91.7.2026.12.29.23.01.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:01:15 -0800 (PST)
Date: Wed, 30 Dec 2026 15:01:09 +0800
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: Conor Dooley <conor@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	pjw@kernel.org, samuel.holland@sifive.com, palmer@dabbelt.com,
	aou@eecs.berkeley.edu, alex@ghiti.fr, jim.shu@sifive.com,
	zong.li@sifive.com, greentime.hu@sifive.com,
	robin.randhawa@sifive.com, raymond.mao@riscstar.com,
	anup@brainfault.org
Subject: Re: [PATCH] dt-bindings: access-controllers: Add SiFive WorldGuard
 Checker
Message-ID: <azSsNbJNmT/1pWiF@plin-1878>
References: <20261209104031.190581-1-peter.lin@sifive.com>
 <20261221-inescapable-bipedal-boar-af7c92@quoll>
 <20261221-surreal-rewash-154b2d5272ba@spud>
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
In-Reply-To: <20261221-surreal-rewash-154b2d5272ba@spud>

Hi Conor,

On Mon, Dec 21, 2026 at 07:12:43PM +0000, Conor Dooley wrote:
> On Mon, Dec 21, 2026 at 11:37:23AM +0100, Krzysztof Kozlowski wrote:
> > On Wed, Dec 09, 2026 at 06:40:31PM +0800, Yu-Chien Peter Lin wrote:
> > > Add binding for the SiFive wgChecker, a programmable access controller
> > > integrated in the interconnect fabric of RISC-V Worlds-capable SoCs.
> > > 
> > > At this initial stage, the binding is designed for M-mode firmware
> > > to configure wgChecker partitions during platform initialization.
> > > Linux typically runs as an untrusted World and does not require a
> > > wgChecker driver; instead, it operates within the constraints enforced
> > > by firmware-configured partitions.
> > > 
> > > wgChecker acts as an access-controllers provider, with consumers
> > > (protected devices) referencing it via the standard access-controllers
> > > phandle to declare their access requirements.
> > > 
> > > Link: https://github.com/riscvarchive/security/blob/main/papers/worldguard%20proposal.pdf
> > > Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
> > > ---
> > > Note: This patch is split from the RISC-V Worlds and SiFive WorldGuard DT
> > > bindings series v3 [1]. It is submitted separately so that the pending
> > > RV-Worlds ISA DT bindings do not block the review and integration of this
> > > SiFive wgChecker binding.
> > 
> > Also, you did not respond to existing feedback, so anyway dropping from
> > DT patchwork.
> 
> Some of my feedback from the original iteration about duplication of the
> reg property has not been implemented. Dunno if that's specifically what
> you're talking about, but figured it was worth calling out.

Thanks for calling that out. To your earlier feedback [1]:

1. sifive,wg-region is not a 1:1 copy of a consumer's reg. It covers
   sub-ranges (e.g., DRAM splits for static TEEs or APLIC root/child
   domains) as well as multiple adjacent MMIO peripherals. Following [1],
   it stays in 4-cell sifive,wg-region instead of partition reg.

2. Updating my earlier reply to [1]: wgChecker is meant to be programmed
   once at boot-time and locked until reset, so runtime reconfiguration
   via S-mode ecalls is not a goal. In v2, #access-controller-cells
   becomes 0 (consumers just reference <&wgc>), and #address-cells,
   #size-cells, and partition reg are replaced with named child nodes
   (^partition-[a-z0-9-]+$).

[1] https://lore.kernel.org/all/20260728-sash-reenter-a46eb414288d@spud/

Regards,
Peter Lin

> 
> Cheers,
> COnor.


