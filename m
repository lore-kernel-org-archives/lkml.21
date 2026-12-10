Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872686;
	b=wOuAC2TewTgvnc+JQnMvRgoNLvS4ListufdkHKZMj4qmnf4edu6FibfUCrDcFLQKDkOE
	 TgpHDso55iZqKx2gObt12s1naob+oVdvgFr5hYYeA/L3niaJgESEH+n59ffEWi/u3e4jG
	 +ZkEGtNGb/fwDYcl0SSgQurquq52Ni0nCqCRXeNqqebUU4YIg+Bxg0QIhh7IqWjQ1RHuo
	 WNzAl2bPSL5aWzc9XfRLH/5D8D7cSRinluaBdQW9AOm0dDepIZEmP+0zOpNNDWXfwcXBo
	 5I4hL5/9pK6+mOPbgnulnFu1VwdLbqtE+uJq/XsIdfSx72QyuyRSVMBxgo0oCZc2NGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=D7e6Z0NZPrWOsY5j3ahoNwYZuU8BKxJTeo2D+aWwHd8=;
	b=aVnbceWv+5maTyDQHn9UBol72a64foHUBdWu8Ri4BXsIxLdbuf2kFKOippQjrEsut8Mw
	 wwkNneq7om9XmOFRybeYF3lA6fzygwiiD2+Tyw2rOFUC34grLoHKL+rVSQ8tk8Nd6jcHF
	 DxHVWKw+lhUshBPnHKwxA3hY70PVUJ9WABvIH9VXi3bLY0WUai5/9Q70sl46r6WUveMvR
	 tAp+gm5IlF6rQ7Lqg5KLyTRS/GxANceneb3Khk8io0+SInbKaeu0Pj4n4bOdFl0jEvZJf
	 ZPR2iHHjRjun783qCzbmevc3SQVT+G6bLiQa3bWIiwb8D56Rzupx5OSmRvEQifSYzeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JEO2JoGU;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F35E2606A33B
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F35E2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JEO2JoGU
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cc73895c7d5so262877a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:18:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796872685; x=1797477485; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D7e6Z0NZPrWOsY5j3ahoNwYZuU8BKxJTeo2D+aWwHd8=;
        b=JEO2JoGU7TbfDHkE63QAf86Dt/OKHsO4z+/JG1L3gmJiLDZ8BRMWtR/NZ3ujlhu9mQ
         gPSLqBLtAX55SVDYOnw2vbhAvZ5ewie4/n+Mq1RANillI/wsHqUQsYiuEHYzheX5JEWZ
         HKlWklIWVCZELU1pK+4wbfl75mXOq9lkTl8dV5WoIfo6KHlUQ7X+BgHOmtXkuKjrTl7i
         ZmNbR3YZ9gK9UGCnejSWWJk1RYUJLOFI6FAZCUvYfD2ZI9IXRRwNz2dXehMoZUeZIBHL
         pmjdmpS7zgO0QWRG2tOELy8atrg7KFCJ++0tP2I5HHet13OSpMNHKm/qqQWD8/2tk6Vi
         0myA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872685; x=1797477485;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D7e6Z0NZPrWOsY5j3ahoNwYZuU8BKxJTeo2D+aWwHd8=;
        b=fZl3w7ZaxRznqqTLK5aW2yBAEapP5B0I0I1zrxyixsPAxFvJIBABx2rcx2XW2VkjYK
         KbKZdMcyiBsZJDe4X2yDMLRcdX5EOg23qiczHqmKG1U69D8voG3ipOwZ11UVj9gqilPV
         9cWvnuQH+lKpI5I6gnutIYDGixCvXPWdWLPClov4pSd2aEzMPsecKNTH0Fs9WujonYpX
         LnlTxHEA5c/kcIuSm9+jN8BxBmQuH0hBWL31Sdj8m3A9HKkZ++aTybpJI6r/ntfNlfXN
         T4njjvjxxFZVrik6HW3oWZJHTqdNePe7Te+iPymkrj+0wPovuyfGBUhmab6YNsIeBLVw
         39DQ==
X-Forwarded-Encrypted: i=1; AL+hErHqwM/ahXcMnlIjcnfYs93PPlpSjUXt/Ql0naVH5ebMpTBzZScFZkIAPmBOkfCA3HolAEg3bAsH7sokuws=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJfM2JJuLnl3CIy3Pxi2/RwgKZlkoklcMn5aN+e1UfT4zwjf2v
	13AjVQEKl8sJwvQmIGR7piPReiXsWOj0WKb8oIpxS7Wi66rw+pI4m5kAL4a3S6t/D2kflJ60npt
	Z4Ser+3NklyzIOmIfmxkqy2yEdg==
X-Received: from pjhu34.prod.google.com ([2002:a17:90a:51a5:b0:3b3:ecb7:e53b])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4acc:b0:3b4:1877:8d31 with SMTP id 98e67ed59e1d1-3b86f4f95dfmr5341782a91.55.1796872685131;
 Wed, 09 Dec 2026 19:18:05 -0800 (PST)
Date: Thu, 10 Dec 2026 03:17:55 +0000
In-Reply-To: <20261210031759.1376541-1-dylanbhatch@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210031759.1376541-1-dylanbhatch@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210031759.1376541-4-dylanbhatch@google.com>
Subject: [PATCH 3/7] klp-build: Guard empty file lists in refresh_patch()
From: Dylan Hatch <dylanbhatch@google.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>
Cc: xur@google.com, live-patching@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Dylan Hatch <dylanbhatch@google.com>
Content-Type: text/plain; charset="UTF-8"

In refresh_patch(), a patch that only adds new file(s) produces an empty
input_files array (and one that only removes file(s) produces an empty
output_files array).  Piping an empty array to "xargs cp --parents ..."
invokes cp with no source operand and aborts klp-build.

Guard both copy commands on non-empty array length and pass filenames via
NUL-delimited xargs -0 -r.

Fixes: 757bd10ff0f0 ("livepatch/klp-build: support patches that add/remove files")
Signed-off-by: Dylan Hatch <dylanbhatch@google.com>
---
 scripts/livepatch/klp-build | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/scripts/livepatch/klp-build b/scripts/livepatch/klp-build
index 1fd405d43ef43..7f0c7f2b7a7c9 100755
--- a/scripts/livepatch/klp-build
+++ b/scripts/livepatch/klp-build
@@ -496,11 +496,15 @@ refresh_patch() {
 	get_patch_output_files "$patch" | mapfile -t output_files
 
 	# Copy orig source files to 'a'
-	echo "${input_files[@]}" | xargs cp --parents --target-directory="$tmpdir/a"
+	if (( ${#input_files[@]} > 0 )); then
+		printf '%s\0' "${input_files[@]}" | xargs -0 -r cp --parents --target-directory="$tmpdir/a"
+	fi
 
 	# Copy patched source files to 'b'
 	apply_patch "$patch" "--silent"
-	echo "${output_files[@]}" | xargs cp --parents --target-directory="$tmpdir/b"
+	if (( ${#output_files[@]} > 0 )); then
+		printf '%s\0' "${output_files[@]}" | xargs -0 -r cp --parents --target-directory="$tmpdir/b"
+	fi
 	revert_patch "$patch"
 
 	# Diff 'a' and 'b' to make a clean patch
-- 
2.56.1.987.g2ec0ab4260-goog

