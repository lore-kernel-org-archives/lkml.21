Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974823;
	b=1xBF2kISZJ8qUDD/GeKWh2DgwZBXs4hXMZ0/1BZACVLThYa54my/dZAP/Uk7piICZKef
	 f72uLCgL0/nTL69PsvH1bWd0fz70C3jwrrwV6EA027ysbZx+o+/S61tCReyUvNvF2859J
	 0Vogbse6BmDAPg5paEPgEVJZRqV/qUGon8NOev707n14a5vdbVXWGHFZYsX+wUPeP/lpL
	 zaByzCL0o/suPfzjdwfiuXLqN7RucnRujq4tRb3rZ0PIHF0YgJIp/XQYve2Ds95uheZNv
	 oLbAsXARS24wDkwNKMi2NpR64dMzRLtOC6JcxN3oWe5xhWHYLvF++3FrgGnX1xANfIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974823;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject;
	bh=sbeEF5Z2WERZrvfsFLmFf1WQUFsRBQN+W+eB4eGg7Ns=;
	b=LmS6oa2aIKk1lCvMciV7F4ijtJJ/eACDZuPq5Wh2Bzt+h4iX9N6LZfShk+FujRKdSDNC
	 NjW/AKcbk0xjR5/1afqqIc97vvcG8RwerYTNX6mHdkM50pt7GTvglMj8xsQHjwY2amrkc
	 voV4Y1wQbsC31Svvbhl600oGPRExAqW60qpbaNkrpPs/xiRnMB0PPSaaL/DPH3ygF4w5j
	 Ec8WDOKg59QTmA58c3KfVvwTKFcsQppc4Ll8Xj7qimdqs5khhIPeR06fH+EP+c+xg320b
	 uhW59ReG2x64JO/4sOOEaEGZN7pNVadyCeyTi/lzR0lJt5VCAGkPjLOP9TCHm3JbjOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FVOHpSjY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F859606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FVOHpSjY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9764F1F000DA;
	Tue, 22 Dec 2026 21:27:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797974822;
	bh=sbeEF5Z2WERZrvfsFLmFf1WQUFsRBQN+W+eB4eGg7Ns=;
	h=Date:From:To:Cc:Subject;
	b=FVOHpSjYcwYtYQEmktwlpKNCssKXIJRafA18R26PdELbKbDFgqaGzjwR31YeovX/H
	 85tbfGSbjCycMsBoxzDgrnHUEZDDqA7g0LZ0VS2YqU+PE5Kcsqlzs3hOgX25VE60BD
	 1Vab8BhYFtrnIvvXA22wFPvDfUdmTXFUVpitVUl3cfv8OcJL++pocdVjDajtpSVeP3
	 3OJ6IL5CfDnWzH52jIBpp6sPktMlEGZsPlgQ4DZlm96A0NisAHI+ixwT1z5w2JxFti
	 /ZiGMAFtnZMxCzCMNDLf+xB3eq4M4tBTwdYP3Owy/bUV84pwKP6A6/jghx0xWEayp6
	 WfCes8YyIt1PA==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xg7Nt-00000008DFj-3QMW;
	Tue, 22 Dec 2026 16:27:01 -0500
Message-ID: <20261222212037.838167876@kernel.org>
User-Agent: quilt/0.69
Date: Tue, 22 Dec 2026 16:20:37 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: "John Warthog9 Hawley" <warthog9@kernel.org>
Subject: [PATCH 0/5] ktest: Fix spins and leaks with closed stdin, patchcheck, reboot and get_version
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

Below is the cover letter that Skippy wrote. Skippy did all the work here
and I'm just the meat proxy.

Five bugs found while driving ktest from a script, with QEMU guests as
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

Each was reproduced with v7.4's ktest.pl and checked fixed.

Steven Rostedt [BOT] (5):
  ktest: Stop spinning when stdin reaches EOF
  ktest: Do not prompt forever for a missing option when stdin is closed
  ktest: Stop patchcheck when PATCHCHECK_START is not found
  ktest: Close the console when reboot() is given a time of zero
  ktest: Do not replace the .config of an unconfigured build directory

 tools/testing/ktest/ktest.pl | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

-- 
2.56.0
