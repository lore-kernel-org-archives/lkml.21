Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675026;
	b=V+0N3gWxGiSU/4z5/olJ2N3Due0a6RLAbnvKTRD0/ljcwP6M+UJZbHEIen4XCm2wTW9T
	 7FlAGpG8+rRXmZFDwjRwjDYR0ZZQp0FlIg4eYgd7DyBwMXXA1CjLagOiNVW+a2RfZV7MT
	 NCyoeJT+O2KotR+mN/2Ei1RDwb4OAllHhnI1VgHPBvrzvT/0iHidCC/FYekDbhY20mc1L
	 Dy8BIm/wf7Azn1utiESrDAc/dGUOxL+PuGYcNxBUCDuPTwh8eszySxYDHAQ2sbrjs1QI8
	 S1gwuJBBETaNn9q4xU9lTOksW63RHiy7werB9VmVsVVIIYUoTcF7X0mRIMl/tFjDM/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675026;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/S98Iov/yRpfG9A0SwvC954FTq1YsP6vQ+CfUuu3zGg=;
	b=uuQ9ks5aLAFyYQAzyKkXkaSr0cW40dWRiI+1IW1/KctpEfnyM4jb/7Iy1tJDg0ZBmUB3
	 2rYDLgy/CWDlrGCOIj3brnysyhDXFoNsqTbZktDGQqC8+eqzKHsM64NnkaWnhpRDJK7KK
	 2KVNajEssZy4ewk+t+OfQnDKwVZCVZ3AkfhGSSMQyGsdahVIjBdq2e9Ai0eNTIbI75Mpc
	 jyEMMUYdna+XV29U619bQF75LP83lGdQhVTVgNVXJamcRHm/ZROlMfnoTy44eZtIs86k3
	 T94hgBasd+RrJzJ+VCl7e37SJYNLkoWSiE0mdhthDrKpwpNxv2k2zZ9dO1J8JheyRXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=YA68MxwJ;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FEEA606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FEEA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=YA68MxwJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797675024;
	bh=l+1LyQ07Ip4I38bzNd2K9N6VDX1iTEqEHa8GxG8y1Do=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=YA68MxwJhtl38Zqa8gzy6lr4v/idpTGZR+e1nGlRvrfrbVDCFPDYPFVCNejPFWom3
	 pHZRUNMIcJVbNkOz7EWLR7GrWrNw4M3yXzS5kvDljk1gmI/pQU4IH6x2d/AHz/KlgY
	 0xjp/UZrd0DOEvr6h/yLo9bXtkCqLT+jpaggiveA=
Date: Sat, 19 Dec 2026 11:10:23 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: Daniel Palmer <daniel@0x0f.com>
Cc: w@1wt.eu, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 2/2] selftests/nolibc: Add a basic test for fallocate()
Message-ID: <273be82e-7986-4a6c-a588-1c96ae646420@message-id.t-8ch.de>
References: <20261218131233.89595-1-daniel@0x0f.com>
 <20261218131233.89595-3-daniel@0x0f.com>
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
In-Reply-To: <20261218131233.89595-3-daniel@0x0f.com>

On 2026-12-18 22:12:33+0900, Daniel Palmer wrote:
> Since we need to take care with 64bit arguments on 32bit machines
> the first few checks are to check that the arguments are being
> passed correctly.
> 
> If those pass we can be pretty sure the arguments being passed
> to the kernel are safe and a massive file won't be created by
> an allocation.
> 
> Finally, we try a small allocation that shouldn't fail and check
> that the resulting file looks correct.
> 
> Signed-off-by: Daniel Palmer <daniel@0x0f.com>
> ---
>  tools/testing/selftests/nolibc/nolibc-test.c | 72 ++++++++++++++++++++
>  1 file changed, 72 insertions(+)

(...)

>  int test_ftruncate(void)
>  {
>  	struct stat stat_buf;
> @@ -1754,6 +1825,7 @@ int run_syscall(int min, int max)
>  		CASE_TEST(dup3_0);            tmp = dup3(0, 100, 0);  EXPECT_SYSNE(1, tmp, -1); close(tmp); break;
>  		CASE_TEST(dup3_m1);           tmp = dup3(-1, 100, 0); EXPECT_SYSER(1, tmp, -1, EBADF); if (tmp != -1) close(tmp); break;
>  		CASE_TEST(execve_root);       EXPECT_SYSER(1, execve("/", (char*[]){ [0] = (char []){"/"}, [1] = NULL }, NULL), -1, EACCES); break;
> +		CASE_TEST(fallocate);         tmp = has_working_64bit_syscall_arg ? test_fallocate() : -1; EXPECT_SYSZR(tmp != -1, tmp); break;

Not a fan of this construct. IMO we can just return OK instead of SKIP.
No need to resend, I'll think about it some more and decide when
applying the patches next cycle.

>  		CASE_TEST(fchdir_stdin);      EXPECT_SYSER(1, fchdir(STDIN_FILENO), -1, ENOTDIR); break;
>  		CASE_TEST(fchdir_badfd);      EXPECT_SYSER(1, fchdir(-1), -1, EBADF); break;
>  		CASE_TEST(fdopendir_notdir);  EXPECT_SYSER(1, (uintptr_t)fdopendir(STDIN_FILENO), (uintptr_t)NULL, ENOTDIR); break;
> -- 
> 2.55.0
> 
