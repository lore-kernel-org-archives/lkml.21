Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250513;
	b=VfkOPNKPDid7F6LUMfnLAmCxJ8BZzlyRwCTrm+itHmiRMJmhRy7tHHKtB0pnPjRqhw7G
	 442mkGlzZ/MFdghWfmY4eIkeawv6gaasX0HdXjgyps2djVhnu0YMUHqCYOiNsqTPF7oqu
	 mtdDecvvs0vNyttMABi8cR5qLSk9DlpXJ6SG8EHkUl1XLiPqnGbhiKkaSBodq1zR6QkTz
	 zsZ316MVm7OmoQpjcCk7JXCqgQv+iY9NIDdGCSDdB1rjaxsy2EAQLs1cqt576vxhc37eY
	 SPr0/E+uAXquP8BRryMJ+NS5dS68K6Y4lKz+uki9k7Wnj670xQQ8h3UPswpMuosGJXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250513;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=ne6hdWN/TpcC9lw1GpXiuJ10NHnjXrR1KrgoKOHAq3A=;
	b=IH2OGyH7KTlzGgKgsLHu5d7t+5vLqNEK+q5fL6wTG1EZngNqbq5YqdUfxIw5NMlrgxwU
	 t1/l0nGSOMGU+FFyKKCTYYxHx8EU5WIYgvSC1aueFZE0FqVw3piOj6juwtig8IQ1kJ6OH
	 vYtPijO5x+FJrmHgwCDp/PbvDYKKosCF3rDPZ46gUvte5U/s931NWtz8SMbvfr6yZpxi+
	 T/zjFBcSSuVdQH8nOSzjoVtfAmO4BzbK8h35WC+57yluq1Ks9ftzgVwmtlmvPPti5NvSJ
	 LSEhy7Uze0VqXnBv4YvjbUx22qFGOSk4JdKs0MqxuzA6/LD2n6GmllQLydgdCLxjcIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvApoaF3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 871B6606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvApoaF3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 457431F01565;
	Mon, 14 Dec 2026 12:15:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797250513;
	bh=ne6hdWN/TpcC9lw1GpXiuJ10NHnjXrR1KrgoKOHAq3A=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=TvApoaF38n58ZY5rQtMhi3Sxhg1Bx04L3wYGRpDKMot1NDHJFVXulbk4NMkxX5pL8
	 7xKpBA+y27x63HNRMkLt92IyK9cS3XGQF8KY89MSqrOuDM1KDXhAG8BgNAtR79MWdU
	 y8B2LzoCPGyAj5Lh3yMvi/KSspty+r1c7z7w6oRppqS4/d1Rf/rDmBWHX0NXV7TXeg
	 UF4B4+DJyJaDjPZxaGRJgMDSgq5ERLyEv6mhcnzHG7JdGer+DKAaJ+88aXCcP8NxCZ
	 s4p7lYaRvBw2VM3blkV1BDJkD+jE+GtW0gvqWUwQpR0SZucM1GKBMltMq+/GS7u48X
	 yaT1h43LdHKvg==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 7B4DA198003A;
	Mon, 14 Dec 2026 07:15:09 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 14 Dec 2026 07:15:09 -0500
X-ME-Sender: <xms:yt0fa3N_IYhTrKP8LJruNj9EhFvgSB8TcAGrMGUrTG2I65o4iNJXwg>
    <xme:yt0fa8xpVyJAQKY83J-LWEsVTyLzsCBcoU3Hv4DfK_oe2gyWHly977nXq1mW7K9Yw
    5FhP7nk4XWqw81hctyCD8gyQOEYvlRVcDUj_j-GumYfs9Tzln3spmdn>
X-ME-Proxy-Cause: dmFkZTGAipk/qQ7VxfdJuP2vckKcVetqbq5J0ukG3uDS1CniwsJGG+TOlQqLopFpzPIdXk
    NAaMrJb8KCSZxSyJ4iseUPd25aXz0unXSWOkuPOYbUsxrR6lcvvZ1O2JmD6w+VEZj7H1Zw
    /rSmCBvseAF/tel6c72ZgkOHEPIYKlLUo7uPlD6Hd1/jv7GWGwbTTTr160LKpyLgvdruhg
    vPM1XNbFoZu5pLBtrMR546SH8/1sn5dgoNTG187SYDGJ2iRB5+MRcOCnMB9cMELP8ad2XO
    YAalfuoKrmtaJRu+oOBXN8EnLsHo+j8iQhXuiwRb+edKdZV4gYGNwylMABlf4XFhc5GoTE
    rk0G4IX/f+6JalKf8MXmomO6CFA7imSHZ2mOY/Anai097JUy5HHFAR+1s45L5ybPyH2swT
    QDULadjzGepRp4rPECFPR4eUMRKZ5duz2CD83sD6GB92lG/mav6hwyuh8/uI/7jfdYPp+C
    T0suGOLph2tp4MBwRcBQypdA6BhiNjoXn2QqZOccEwAB8aup0HVLevCA+jledB0fFSCU8W
    y/6x6iM7E5Uxr6JfgLukmUeLNXKjlo9L17D1GA+e6y1EJ72MAseWwbod7+wB117U8Mf/Nf
    btwX4jDVyaxYeUYvjdzdd5q8vzGhTmzSXj0NzplNsTPjpHzW3aRHWmZJONaQ
X-ME-Proxy: <xmx:zd0fa92ClX1Bw2wGAkqgNkBU3tMP9dJ-4_RrJ8ny4g4o5Z0Qg-ox1g>
    <xmx:zd0fa8D87RnDRZWKsOoTZnZFehoGOpuOY2zpDc7xTe_mBYzpm7vB7A>
    <xmx:zd0fa1EnD3IzQxrmQzfXauD-IJRjdukJntsDKvNEQIBneXbN3Ovw9g>
    <xmx:zd0faxThVb_RhJCU0DOO9iZwfaRtHLd-Au8CtB9NnG55kpNKiK8iBw>
    <xmx:zd0fa8MfKChtel-G41tFmhIEJDX7y_0pfFWIw9HX-lHcrJlpF0N6XG_->
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 22B61F80096; Mon, 14 Dec 2026 07:15:06 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 13:14:45 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Josh Poimboeuf" <jpoimboe@kernel.org>, x86@kernel.org,
 "Jason A . Donenfeld" <Jason@zx2c4.com>, "Eric Biggers" <ebiggers@kernel.org>
Cc: linux-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 "Peter Zijlstra" <peterz@infradead.org>,
 "Joe Lawrence" <joe.lawrence@redhat.com>, "Song Liu" <song@kernel.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>,
 linux-arm-kernel@lists.infradead.org, "Mark Rutland" <mark.rutland@arm.com>,
 "Nathan Chancellor" <nathan@kernel.org>, "Nicolas Schier" <nsc@kernel.org>,
 "Herbert Xu" <herbert@gondor.apana.org.au>,
 "Miroslav Benes" <mbenes@suse.cz>, "Petr Mladek" <pmladek@suse.com>
Message-Id: <5e4da3da-62f8-40db-9995-a54c28217795@app.fastmail.com>
In-Reply-To: 
 <3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org>
Subject: Re: [PATCH v5 09/22] crypto: arm64: Move data to .rodata
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

(cc the other libcrypto co-maintainers)

Full thread for this patch starts at
3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org

On Mon, 14 Dec 2026, at 08:28, Josh Poimboeuf wrote:
> Data embedded in .text pollutes i-cache and confuses objtool and other
> tools that try to disassemble it.  Move it to .rodata.
>

I agree with the patch in principle but this justification is bogus.

The data object in question is 64-byte aligned, so it never shares an
I-cache line with actual code.

As Peter also noted, the ELF psABI for AArch64 defines mapping symbols
that mark code and data regions in executable sections. Teaching
objtool to parse those seems like a more future proof approach here,
rather than tweaking the code to placate the tool (which is something
we should really stop doing imho).

However, I do agree that explicitly putting data in a code section
like this driver does is something that should be avoided, for the
mere reason that it does not *need* to be there (and who knows
which instructions those SHA constants disassemble to).

As Will points out, touching the perlasm we incorporate from
OpenSSL/Cryptogams is best avoided in general, but there is prior
art for tweaks such as this one, so I don't think that is a
showstopper here.

Given that this code is incorporated into the same module that
carries the generic fallback (since the SHA-2 instructions are
optional in the architecture), we might just as well replace
those references with sha256_K[]/sha512_K[] (assuming Eric is on
board with that) and move the #ifndef __KERNEL__ to the module's
own tables are omitted from the build.



