Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034775;
	b=FZbA4N3P5YP9wjMU+v8M4zYKkRKcDxZfQo/PF+8RkWLsIJGvdBvtQA+Mx1NDOOTQq45k
	 F5Zike2uKeTogP8V5mZCDNz7hOw/vtW16WREjjsk3Hr0eabwwTjs5EUG6TqehlNjxOel0
	 Qhud+vb9p9+CuD5fQaj3KMvGdebhM+P5hJQzjs9Y9u0eSOfIRaPUqP0wFYyhgiiwR8fml
	 cW88A3ThftC3T3UZOJlvesh6lLPfWpq9WKIck702qWDOTXbC0PqXXcupJ49V+JPY3L2x7
	 Ci2fQjBh5OHyewxl2N7rqxNRtkrohASL2uaMfCrpAGatJv4IX1An/tlwVk5L5TS1STw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034775;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject;
	bh=lQgwz+lh47NodPskF4+j5ctZc0a5PsIvLUxPzNF+Cx0=;
	b=AwZlAVl6E0ilo+CovCUfwx4YG690DKQyqtSNq3kf6wQ5t2H0WwXbg7CBntJZxRNAC1aF
	 vR1RKSwrjh9XTKs4p0CSgcqDEls1WgzGq8fEtyjB4uXcOhg+fnCIdTIpwk2YAgMF3PDMS
	 hrNw4pglnI9ltXK29BFzJ/Gq9rwEMw8ZWcCpRdpwk00PQDq/CmhqOj7aVr6WDkZ++fVgd
	 I2sh+u3M+Gl35twJbImTNmTYm7cpCdZ/od6CGt9POse/KdKJPym0Ce7Ktpx5YvDtdlxIR
	 Jx/FEKqtqRGiydoehVbhmAiamv9hPG2dOa6cPS8iLsrKYj40OgtwX5v4Ahb8n+ZIinA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfFsY6AP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BABB6606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfFsY6AP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 966A51F000D9;
	Wed, 23 Dec 2026 14:06:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034775;
	bh=lQgwz+lh47NodPskF4+j5ctZc0a5PsIvLUxPzNF+Cx0=;
	h=Date:From:To:Cc:Subject;
	b=QfFsY6APzn0dPislT26Ex+/n9QZRIVmN6m4KSubOsf7yqmWMbWCDVo4BfwDG6fhf8
	 4muN1MJNv6KnWLkomv8FSy642vdbznUpI9rPO8A+h7eTH4Rc95rxM6hUQkzkE2XyVF
	 1BFu5QG6I3knPYvQH4C7iFyIwzhKvwGqbvpClt1EXxKRUICPM4kO+B/AqC2/HDEfqO
	 CK15Jk/2SToB+DHbFId75wKT8ppY71f8EzrJjvD3paY46euxKoRojvF8d7Z3Kgle0z
	 jetbA5K6T2WnnAibVimkLgP8BfNwP7fxG8AtRvUNegP94vZJGn4vPY1U5jrQ2273JV
	 8Kyu8FUIkME8g==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xgMys-00000008hFQ-3WaJ;
	Wed, 23 Dec 2026 09:06:14 -0500
Message-ID: <20261223140159.377654387@kernel.org>
User-Agent: quilt/0.69
Date: Wed, 23 Dec 2026 09:01:59 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: "John Warthog9 Hawley" <warthog9@kernel.org>,
 =?UTF-8?q?Ricardo=20B.=20Marli=C3=A8re=20(SUSE)?= <ricardo@marliere.net>
Subject: [PATCH v2 0/8] ktest: Fix closed-stdin spins, patchcheck, reboot, get_version and email
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

While working on my scheduler governors project, I asked Skippy (what I call
my Claude agent) to use ktest.pl instead of creating its own test matrix. I
gave it the prompt:

    Look into the tools/testing/ktest directory. ktest.pl is a perl program
    that can build, install, boot and run tests of the Linux kernel. The
    files in that directory and the examples directory that end with ".conf"
    are configuration files that ktest.pl takes as a command line argument.
    The config files tell ktest.pl what to do. The sample.conf file has
    descriptions for what each argument does. Make a test-matrix.conf file
    in the ~/git/tests/ktest directory that does everything your test matrix
    does and start using that. Ask me questions if there's something you do
    not understand.

Surprisingly, it mapped very well to what Skippy was doing for its test
infrastructure. I then told it to fix any bugs it finds in ktest.pl, and
this is the result.

I later asked it to update the ktest config file to add a MAILTO option so
that I would get an email when the tests were finished. It then found 3 more
bugs in the email code. This adds those patches on top of v1 at:

  https://lore.kernel.org/all/20261222212037.838167876@kernel.org/

Below is the cover letter that Skippy wrote. Skippy did all the work here
and I'm just the meat proxy.


Eight bugs found while driving ktest from a script, with QEMU guests as
the test machine:

 - With stdin at end of file, wait_for_input() spins a CPU for the
   length of every command and console wait.

 - With stdin at end of file, a missing mandatory option is prompted
   for forever (389 MB of prompts in 10 seconds).

 - With DIE_ON_FAILURE = 0, a PATCHCHECK_START that is not an ancestor
   of PATCHCHECK_END makes patchcheck test the whole history.

 - reboot() with a time of zero (SLEEP_TIME = 0) on the ssh path leaves
   the console running after ktest exits.

 - A ${KERNEL_VERSION} in an option makes get_version() replace a
   .config that is not configured yet with allnoconfig, so
   BUILD_TYPE = oldconfig builds the wrong kernel and passes.

 - Every email after the first in a run is sent with the first one's
   subject and body file: the "finished" email says the test started.

 - When an email with the log fails to send, the retry without it calls
   a function that does not exist: Perl dies, no email is sent, and
   POST_TEST and POST_KTEST are skipped.

 - With a MAIL_COMMAND that does not use $MAIL_PATH, ktest still dies
   at its first email if $MAILER (sendmail by default) is not
   installed.

Each was reproduced with v7.4's ktest.pl and checked fixed. Based on
the ktest-v7.5 tag (ff26c993cd07 "ktest.pl: Add total run time to email").

Steven Rostedt [BOT] (8):
  ktest: Stop spinning when stdin reaches EOF
  ktest: Do not prompt forever for a missing option when stdin is closed
  ktest: Stop patchcheck when PATCHCHECK_START is not found
  ktest: Close the console when reboot() is given a time of zero
  ktest: Do not replace the .config of an unconfigured build directory
  ktest: Do not reuse the first email's command for every email
  ktest: Fix the name of the function that resends an email without the
    log
  ktest: Do not require the mailer when MAIL_COMMAND does not use it

 tools/testing/ktest/ktest.pl | 51 +++++++++++++++++++++++++-----------
 1 file changed, 36 insertions(+), 15 deletions(-)

base-commit: ff26c993cd07a7ca9958e1dfeac4ed6584c01221
-- 
2.56.0
