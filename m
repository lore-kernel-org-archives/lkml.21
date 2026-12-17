Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506466;
	b=BjhviSMpN8JPhqYCutxOkEVOQanR4ognSDh5V29k+Fz56rBMPtNmzfcMllBlCp6fO0Y/
	 RReBlFVITcV79U9zd2ommYwaDCBdikX6GBz3yt5EjOApWny6Lddq4KWYZl3qS++kibEkq
	 Iyof9ucTahEMJwElo5jpZK7UmDb/jYlFJMLEityE1ET/LuZOaqNolQ/C2SE+A4RpeD9S2
	 OX2q/Rry+n8vIcxS8dX2/5hzS4ZwFApcsnzK6KxIPn4n1fa8b64bUkVaTOqfoBlZwXAP/
	 ZfAt534M2eGXxWqVgM0deGiX0dM527cyfft9K+HIH2kN4sj03cvLLrRw3bKvUx8uLxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506466;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0DM9OXWob6uaytSnxzUEBTUXEzNme9MawyXShprYr0M=;
	b=nzgFQ9an7Ia2duXdvJNQIdJbG5Dd1w8Q3CW32wU1S0tFlGno0z+aVKjIB9HF2VxU2tEI
	 rgrJwdFSpXq0M6nulbT9JlKBX7A4Ucui4LwpiDBepkDQdeDj7fAKxq/JryPQlh+uRm4aj
	 YpvyAjofgUvHuiB2hj01AUPg2rBnN+4fvkpIawt+xPmUQ2SBfcEYXbw9j1i4zVRbPyuxD
	 7kzjUenEmR4S2qqfBFBBUx+zR5cLlwbFo67tzbyyOMXSzxNsXFRyadpoXWoAcgZGuBs/N
	 ORN3uIWn51ZxlwWBll4wI9tZOxGAS102HwFFN/yv6AH3KVC2SuKwUHXcdQgOgiHgyTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3LjfmNk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F14606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:21:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3LjfmNk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D2601F01564;
	Thu, 17 Dec 2026 11:21:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506466;
	bh=0DM9OXWob6uaytSnxzUEBTUXEzNme9MawyXShprYr0M=;
	h=From:To:Cc:Subject:Date;
	b=b3LjfmNkGDxHDspQeZnS/294yzXhWino5rwoKV5piLVjrgW0b3GJkLivQR6p/cheY
	 sgXnr1TEsMLZsNiyGtWRtKpm8LJHKdJl/8VBN6nE2Km2i4iPqZlPdhLpZ77lyBhn80
	 wgfiEf3igUEOz17hFTpGzz1LLtukg2Z0n/wg0idvid1XB1ytcuRRmlnHemC1jU9pWA
	 UNZW6nAU49wS6irJebCJclarD1taKVOnBaB29zfbLSKkeCaEoOpKKfKZv5ZSwfGqSX
	 WRIPD7uR1YtrAGjGHjZcorYCaEfaBOPGBh7W4kbl6Kc8FAE40M5s4rog6Oacy6wHG6
	 HdPjBrtCj62kA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: mahuixin <enjoyyourlife615@gmail.com>, Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-kernel@vger.kernel.org
Subject: [GIT PULL] bootconfig: Fixes for v7.4-rc8
Date: Thu, 17 Dec 2026 20:21:03 +0900
Message-ID: <undine-1797506463512134185-605cc44062c3866c@undined.local>
X-Mailer: UndineD 0.1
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
Content-Transfer-Encoding: 8bit

Hi Linus,

Bootconfig fixes for v7.4-rc8:

- tools/bootconfig: Return parse errors for standalone configs
  Return the negative error from init_xbc_with_error() in show_xbc()
  instead of leaving the positive file size in ret, so invalid standalone
  configs of a size divisible by 256 no longer exit zero (while keeping
  empty files returning zero).

Please pull the latest bootconfig-fixes-v7.4-rc8 tree, which can be found at:

  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
bootconfig-fixes-v7.4-rc8

Tag SHA1: b37873b1c891a6f41c652889bf6c70e438f2ed4b
Head SHA1: 002a3dcb5ed496158fe372343b094db1418c6619


mahuixin (1):
      tools/bootconfig: Return parse errors for standalone configs

----
 tools/bootconfig/main.c             | 5 ++++-
 tools/bootconfig/test-bootconfig.sh | 7 +++++++
 2 files changed, 11 insertions(+), 1 deletion(-)
---------------------------
commit 002a3dcb5ed496158fe372343b094db1418c6619
Author: mahuixin <enjoyyourlife615@gmail.com>
Date:   Tue Dec 15 01:31:05 2026 +0800

    tools/bootconfig: Return parse errors for standalone configs
    
    When a standalone bootconfig file fails to parse, show_xbc() reports the
    error but returns the file size. If the size is a multiple of 256, the
    shell sees a zero exit status. In particular, Kbuild can accept the empty
    output from bootconfig -C as the generated embedded kernel command line.
    
    Return the parser's error instead of the file size. Keep returning
    success for an empty file, which can also be an initrd with no bootconfig.
    
    Add coverage for all three display modes with a 256-byte config missing
    a closing brace. The new cases fail before the change and all 115 checks
    pass afterwards on arm64 Linux. Also exercised Kbuild's
    lib/embedded_cmdline.bin target. With the same invalid config, make now
    fails and removes the output file. A valid config produces the expected
    command line.
    
    AI assistance: OpenAI Codex identified the error path, prepared the
    change and changelog, and wrote and ran the regression tests.
    
    Link: https://lore.kernel.org/all/20261214173105.84738-1-enjoyyourlife615@gmail.com/
    
    Fixes: d052e1c6909f ("tools/bootconfig: Show bootconfig compact tree from bootconfig file")
    Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
    Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
index 62d245c5c6f1..5d173f577909 100644
--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -372,7 +372,10 @@ static int show_xbc(const char *path, bool list, bool render_cmdline)
 			pr_err("Failed to load a boot config: %d\n", ret);
 			goto out;
 		}
-		if (init_xbc_with_error(buf, ret) < 0)
+		if (!ret)
+			goto out;
+		ret = init_xbc_with_error(buf, ret);
+		if (ret < 0)
 			goto out;
 	}
 	if (render_cmdline)
diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/test-bootconfig.sh
index 7e131b567998..0411ba40bda1 100755
--- a/tools/bootconfig/test-bootconfig.sh
+++ b/tools/bootconfig/test-bootconfig.sh
@@ -279,6 +279,13 @@ xpass grep -q "Brace.is.not.closed.at.4:1" $OUTFILE
 $BOOTCONF -a samples/bad-tree.bconf $INITRD > $OUTFILE 2>&1
 xpass grep -q "Brace.is.not.closed.at.2:1" $OUTFILE
 
+echo "Display commands must fail on invalid bootconfig files"
+# A 256-byte file size would be truncated to a zero exit status.
+printf '%-256s' 'kernel { loglevel = 4;' > "$TEMPCONF"
+xfail "$BOOTCONF" "$TEMPCONF"
+xfail "$BOOTCONF" -l "$TEMPCONF"
+xfail "$BOOTCONF" -C "$TEMPCONF"
+
 echo "Mixed value and subkey depth/length limits"
 cat > $TEMPCONF << EOF
 k1 = v1

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

