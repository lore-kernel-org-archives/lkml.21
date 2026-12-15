Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360965;
	b=qqrRHKY2daiRYlMK6QhJM8NH/6JyF+yLAUF5XkMvNvP0rPTeco5/GtumcUBZ+J/yg2Hn
	 P0cbtx6E0k6OJ6RFuClaViJV3EEdN4K+dq0NHzTXJ9VvPZz9HkIqMXxfbWne35qOWMPzC
	 raunlNW+4Qt4f+tklTB+W61M90dGXow0qUXKCNCkPCpJWmzFNIgyIGElvxHeS9GFlo+fW
	 VhoTJf5nPVc49S11FMQV5SKOj7y+DjzR9CjJUTx/adMB2jsBkteubr/b0lYo1maUQVZLn
	 dfOJf795YUvTqsN3eyH8s9qflCEuchgnFG9VQsnQlT1iDr6PWKzpbbA014AFlzvfMvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360965;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=WgVJE7DcAVFsQwD/Ghg0LSArPF5ceEXAoaTGWscup/k=;
	b=bOf5pX0s8Q+aWz27TaO+by4xsX8XOOLbzOUFO45ze6klT457QuQKjjgKyUws8gM+s/El
	 /avD5cMTDQ7MK9hdg/1e1/644uWVjWuwcJdqiToHUeU6PBOlIE5N067pFHFGkSx5yn4mx
	 7F2QoBxyl2PSSXTRBjQXcGO+ZQRAkdm1Y3dD1VfQSgFA1GcniOxA8bJyfSLf0DtZYDyj4
	 fV9TfJaKQNLICwO0i045luhq6S9XMEH1Ur7PGSpvY4SmtK8ywk27M/+brq9kGwYtf3cGq
	 doq3onTGRSavrawh0LjG/O7CW+dpyepZW0HQmaVWlEqzA/u509o71nSkoEvH50JYIFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WoTLzWVB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D615606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WoTLzWVB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 161F81F01566;
	Tue, 15 Dec 2026 18:56:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360965;
	bh=WgVJE7DcAVFsQwD/Ghg0LSArPF5ceEXAoaTGWscup/k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WoTLzWVBdOTuE7d3pfs1myrhbID23gF4TU6MbaJb016HReQlBlpGordhx38HCtIvj
	 v4ZRRYZLhHTqOOCc4Na1YvumxDLbxdobG5tXt4ZHiDAKiYtFM8AQnywMj30cPrqtm7
	 BZNePPiLp0ZwltJnJFb8ItBa6aXJ+2Na79EqP3IX6MUqzptSy6kgV/hz/cNZymTCaz
	 5Ppx8/OWWOGHG22+JHI4y//piWpRVRo+0A5A/aITS0yiciVB7a+Tz7eOih5TFichVf
	 sopMFf1pzQ2KbR4jy7f8AfyGmrNbVCAmqKNZcp2254VJ86ng7jxs52A0c/wpQ++qWo
	 B+wXhRV9qFrwQ==
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfauth.ams.internal (Postfix) with ESMTP id F2FAF198004A;
	Tue, 15 Dec 2026 13:55:59 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Tue, 15 Dec 2026 13:56:02 -0500
X-ME-Sender: <xms:P40ha8oaVSYQXS1Dgn-cAbrKWu7FKCn0gthAb_96nNbmUPPCo5uxzw>
    <xme:P40haz03qePRKinhvjk0rHdIRK1AtQyPwQNLjrH0VOwcZ4xdb6fV-7dvTXyg-_ijQ
    AV0kXPCjygJsuIKMZ9cR16ZPvCjpXUrD8xufgIpv56SySrioiPRjkPJ>
X-ME-Received: <xmr:P40haxo9pK3dIDYhXU0D7bEuOKJ8UtcdLiRsaJijXYBiZYgPi3hCBNMYgw>
X-ME-Proxy-Cause: dmFkZTEp6/U3V+uIDg/7GFrDtwFo3OI1QSshaTF5aP0sg2HA+5W7FX7Fug0j7cByAnDRoh
    YyBISBbvuOH0rYqPU+iWEdsu5eBb6X9EzBIlhRxosUtDKta4Q1BoIvRZLR2Tmt+Le/J9i8
    5ej5qwI93q5rJM15/JRRVtJ1stxXxZj1RKpT46jAH8dA3x3R5Tkqe2Ry6mU2jj5pexU3c6
    8x6np4y7ii3RdVZXs66EuxKCjv1k1qAAeO4sOPtMSCRLIbc98CUaGJugxBCpmvHqL1R1FK
    LEciKJ0HKbBUIdAWIfnslLlHEF9aD1RqHggFsQvX2/c8bjmlwGyGMMzfO41iXKhaCDPfFY
    26LF6FUx5RU97Pbv/Vr4s5xK5bqQuRmAU1lk1b7hFa2M1eaV0wPw51oCUY0O3TrOiJWMyS
    qbjWspnPCcxG2C5gs+kfJAZ+SVXR4okhUUM27H62BPMqAbBcLvuDyccXB2tIZs7sijydPR
    YY/zr6mFTJavvJbbYv85KeE6ar6riU/bCwP3hR0cDCzd8XLYztWRbmJkMSCOf5cSvjR+su
    PqJ6umgNnRXdP50NOjkyvTFB+pvKMqjQgmZxBVuILNKDhxQjNH9NnMiZm9VwtXxBYj7m04
    c3rybnQtc03TP2TOd/9VcKFgjkyi8zIBndF9bjhKr/9R67AlAzuOZyGeBagw
X-ME-Proxy: <xmx:P40ha9TjFtqJrUgzAb8GINmTddHtL5svbztxCFKTa6TOFiyMqPIj1w>
    <xmx:P40haxrhRHi6G9KhVlr2n3v0BPI6-JSAgUWLtFbp3vXzjskFs6cikg>
    <xmx:P40hazwUkZXNXE16IPDlkj3Gu5JVUSpNcV0OvOjXa42vOGu3mUtWSA>
    <xmx:P40ha8DjGbFu8xgvUXYZJ7v2XaWodqLJ7et3zDZzdS49uU6fA0GmZg>
    <xmx:P40haxK4mbPrzsSpuEJYiHYuR1iU2h3y4zU6ArLKyQ4oRAPx1TzPWWpW>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 13:55:58 -0500 (EST)
Date: Tue, 15 Dec 2026 10:55:58 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Nick Desaulniers <ndesaulniers@google.com>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, Song Liu <song@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Joe Lawrence <joe.lawrence@redhat.com>, 
	Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, live-patching@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com, Yabin Cui <yabinc@google.com>, 
	Rong Xu <xur@google.com>
Subject: Re: [PATCH 1/2] objtool/klp: Demangle Clang .cold subfunction names
Message-ID: <ayGNGosxpsqG6Qck@shutemov.name>
References: <20261214193703.143922-1-kas@kernel.org>
 <20261214193703.143922-2-kas@kernel.org>
 <CAKwvOdnjOJwdMn1x392u_-k+khRumQP4k9r-TUzOTqpBbkFFxA@mail.gmail.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAKwvOdnjOJwdMn1x392u_-k+khRumQP4k9r-TUzOTqpBbkFFxA@mail.gmail.com>

On Mon, Dec 14, 2026 at 11:56:37AM -0800, Nick Desaulniers wrote:
> On Mon, Dec 14, 2026 at 11:37 AM Kiryl Shutsemau (Meta) <kas@kernel.org> wrote:
> >
> > Clang does not mark cold subfunctions STT_FUNC.  elf_add_symbol() marks
> 
> Oh, hey, we have a patch out for fixing that.
> https://github.com/llvm/llvm-project/pull/237893
> Please help review that; then we update this patch to have a version
> check for fixed versions of clang and link to that PR from a git
> trailer.

The version is in .comment, but there is nothing to gate on it.  objtool
has to fake the type for every clang without your fix, and on one with
it the fake-up does nothing.

Your fix does not make the objtool change unnecessary either.  With the
cold part typed STT_FUNC, current objtool demangles foo.llvm.<hash>.cold
to foo, its parent's name.  A changed function that loses its cold part
in the patched build then finds no twin, is reported as new and does not
get patched.  I checked this by retyping the symbols in a test object.

v2 keeps the .cold, so the demangled name is foo.cold whichever type the
symbol has.

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
