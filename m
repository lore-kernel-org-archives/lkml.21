Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282369;
	b=qh2Xu6+kePUcuMTetwut+z+zUYzrmL0XNxVMWn/LdJZClcnivkKAioyYAavyxY/S0GvX
	 DaF3baXmvTW2GD0FDi6izac1eWqu5DliU4+Dvce0IFr5cmqscJLqx7W0dymJFL8NKZ4mk
	 uAoeprMvjpdzGzZgjN+FmodKYBjfiMl01SkLnSNRy6MH84MWHXrEcJyZzCT7239DBiV8g
	 i61E0RQWzURhR1Z6a0vngTwTz5fEOgcxiRafN87ZjBg8DDckaoEm7l3Gi+EtJ48G75+5I
	 xRitZDbQ+i509nAVWg1svS30srXL6V3e5RTJz4ctBBFpL9keVl25ZaoMmXv4GCssBAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282369;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=3lp/k8lYkZ2tvhBuPc324D6OSnBYilf1cVopyNqOpvY=;
	b=mLDAZco5l//2PyKcf+j8obg2ED/dXu98NsmnBEQEkq8JdRQFNLyw9lZbGMoKGCCl0IqD
	 zKOzPHZafkkD9yyWfJhVniz5ssbMQ+KU0rtRRewsc2FAgy2WwpB3PalKEcGGJcnUa38fp
	 wga7wvjtB76locbEEpHVkT/1Jp4CmoqLOOJvwewKtp6LgB/3g8GOqo1R53waS7mjBd3X3
	 ZgXtgv9FuTggiphlVO77RlXuBe655CNEh9YQIhVFR3eRvSdZFRHs9Tpb+llr2F12Ib+fx
	 Yw/GGsn/oxwh2GvUPAOyEW/mjPw1o0a4dqBK7Z4he3NForWeEjwWUVDIPbCllbQVkXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f/nZ2ecZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC858606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f/nZ2ecZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B73181F01564;
	Mon, 14 Dec 2026 21:06:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797282369;
	bh=3lp/k8lYkZ2tvhBuPc324D6OSnBYilf1cVopyNqOpvY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=f/nZ2ecZACcowJmQbkOBTfJ/LucCnMibyvAexPCucsskrssB1ZGMfau07exZH9vGN
	 60bCktGxzbj+QeGZn5SYtb8BCHfSf2A8HiZ/5UUow1rM0nSwP3G5aBVDMvwaLJLe0c
	 GZMcoUCpT6DSxmi0DYHRx3zbtG8wy8xeD9rCzDFUCjzwSwirmlpdOBlpg614+7a6Ie
	 N8nggKwhlJEXlgI1OfB/uSLs80Vmrj4ICJ8xZqfMK6QMEGNhDlYYEx/lbHN/mV2dY2
	 gcpeeQK+ErQN8v2apSq+E2L4OqlnRPTmX3+hYAdM7GkjOLviR5ZR62rLGPVrTBToTb
	 O9Ppy8918GeAw==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 191A7198003A;
	Mon, 14 Dec 2026 16:06:07 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 14 Dec 2026 16:06:07 -0500
X-ME-Sender: <xms:O1oga690qquE4AidHVYP4lI7LOy7zzr7Seeh30S4YKlh132GM4QCdQ>
    <xme:O1oga1i8S2v06K_7oln5YUx8Hqx-pvOPSNhxkejXrUkWsQjxb14RS-BvJrJcQJJMg
    6GJQS5qXqTdA24haHrwNOJ9eLXJvHsNneHTOmrUJjLMLe8rBpzCtkrS>
X-ME-Proxy-Cause: dmFkZTEmjNR7TrVRmt4jaJtEgxofu1bsn3XAKV5w7oy8Of+eAHu5mWNVt8M0nNWhA72gh3
    1vgath4cfbkSrHXZU8OYGaXI9/QJa3zxMXRqXUKEzNd/jj6d8Pp5wRVV/k5P8gKAAQJWYr
    XaOsoIlLB8Ke7+6OO9YBe0E5ez7k5iGBRX0t5D1ThiRqWkKRzB6CxpXX7rntmENIISlnsa
    cGD606MxzbqC/MgZukmc2YT0PwuylpcHAeb1CZN4g8RcEsjn8pPeks1ONsd+3IcFflyb2s
    S8bPUMUsImdfoswfIIMVAi4/lMt4UqzCV20jAvmS/vAYhQIwdbrvug+2Bpl/exu2bKetZr
    4huMx86VAutqgWVOYQyLXoIVxjkogutvu3WkBsn/ppqr89ao8qeEPx2qEfh4B9EugYRxqx
    q9XNzo5XZ/pazvXQN/vP+PipzJjiIwSLTFLWnfv6c3OhObkvF3/EIa97c7ym9dxdnHoAtK
    kbEaXxCbBR3U3Im2K1vxdcA2FLAuKjCYVWUm+4jMyDuJ6bbRN8hO/foRi7sde2znK2iLjd
    H+R/Fa8MRrnoNkIdbKI9qAz2CTaLhY+uMZkdyTmubLPTqP22sgMQVmhiMI8gmvooZlS8xX
    Tilg3mq1oin4J8UBAA+tWi6YEsXUobhwW6iuwnzbUq7rRDGKPh6WOdIWUwFA
X-ME-Proxy: <xmx:P1oga5m0_7fLlklwMkMHiHe7irGaHjDdXc29YptO8hW4YnCnNNMxGg>
    <xmx:P1oga8wRJEPljs2WPWcfzN1pKWSAmmueiLcgw-grvNCYgdvkhaKlTg>
    <xmx:P1oga23lDmT2fxw-kIdMFc93QUsjychWJyn3iC7ftuCWpmVzp4M3-g>
    <xmx:P1ogawD71hd_Wq5cuC3pNWuu3ncbUIrmFcCtnU9ggr8O6Za-KnhFVw>
    <xmx:P1ogaz8x-mFAgTyz0WQbD7djbisy3MbjbU3j3yc9hDKubzy7RekSqKHw>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id BB209F80093; Mon, 14 Dec 2026 16:06:03 -0500 (EST)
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
X-ThreadId: AiPFGCIMIPrJ
Date: Mon, 14 Dec 2026 22:05:43 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Josh Poimboeuf" <jpoimboe@kernel.org>
Cc: x86@kernel.org, "Jason A . Donenfeld" <Jason@zx2c4.com>,
 "Eric Biggers" <ebiggers@kernel.org>, linux-kernel@vger.kernel.org,
 live-patching@vger.kernel.org, "Peter Zijlstra" <peterz@infradead.org>,
 "Joe Lawrence" <joe.lawrence@redhat.com>, "Song Liu" <song@kernel.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>,
 linux-arm-kernel@lists.infradead.org, "Mark Rutland" <mark.rutland@arm.com>,
 "Nathan Chancellor" <nathan@kernel.org>, "Nicolas Schier" <nsc@kernel.org>,
 "Herbert Xu" <herbert@gondor.apana.org.au>,
 "Miroslav Benes" <mbenes@suse.cz>, "Petr Mladek" <pmladek@suse.com>
Message-Id: <d2b3a383-4a9e-4258-be9a-19e8fb3443f4@app.fastmail.com>
In-Reply-To: <ayBGqsQXvSn9X1B_@jpoimboe>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org>
 <5e4da3da-62f8-40db-9995-a54c28217795@app.fastmail.com>
 <ayBGqsQXvSn9X1B_@jpoimboe>
Subject: Re: [PATCH v5 09/22] crypto: arm64: Move data to .rodata
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Mon, 14 Dec 2026, at 21:50, Josh Poimboeuf wrote:
> On Mon, Dec 14, 2026 at 01:14:45PM +0100, Ard Biesheuvel wrote:
>> (cc the other libcrypto co-maintainers)
>> 
>> Full thread for this patch starts at
>> 3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org
>> 
>> On Mon, 14 Dec 2026, at 08:28, Josh Poimboeuf wrote:
>> > Data embedded in .text pollutes i-cache and confuses objtool and other
>> > tools that try to disassemble it.  Move it to .rodata.
>> >
>> 
>> I agree with the patch in principle but this justification is bogus.
>> 
>> The data object in question is 64-byte aligned, so it never shares an
>> I-cache line with actual code.
>> 
>> As Peter also noted, the ELF psABI for AArch64 defines mapping symbols
>> that mark code and data regions in executable sections. Teaching
>> objtool to parse those seems like a more future proof approach here,
>
> In fact, patch 15 already does that (so technically this one isn't
> needed I believe)
>

We'd still need to update this code to actually emit the mapping
symbols, no?

>> rather than tweaking the code to placate the tool (which is something
>> we should really stop doing imho).
>
> This was not "placating the tool", this was intended to improve the code
> (bogus as the justification may have been).
>

Fair enough.

>> However, I do agree that explicitly putting data in a code section
>> like this driver does is something that should be avoided, for the
>> mere reason that it does not *need* to be there (and who knows
>> which instructions those SHA constants disassemble to).
>> 
>> As Will points out, touching the perlasm we incorporate from
>> OpenSSL/Cryptogams is best avoided in general, but there is prior
>> art for tweaks such as this one, so I don't think that is a
>> showstopper here.
>> 
>> Given that this code is incorporated into the same module that
>> carries the generic fallback (since the SHA-2 instructions are
>> optional in the architecture), we might just as well replace
>> those references with sha256_K[]/sha512_K[] (assuming Eric is on
>> board with that) and move the #ifndef __KERNEL__ to the module's
>> own tables are omitted from the build.
>
> This code expects the data to be NULL-terminated, so unless we tweak the
> perlasm algorithms, we'd need to change sha256_K[] and sha512_K[] to be
> NULL-terminated (which should be fine AFAICT).
>

I'd completely missed that, tbh.
