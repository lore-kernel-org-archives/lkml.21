Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548549;
	b=xh0TIxD6ohycYF1B7rKRVB8JS8s5yw2N5RtanK4kCsaqwtmofeHD+xT3SGWZfsM5zfjk
	 5zQlvS0E38a/2bCmz/FIFWAN3HO/Edc87E8x7rdmzX17rXwZEsDEiOKSAnEsZkEEQdR0b
	 tX10RLKJKRAxxc/5hOD3NRZbbrwIO6T45Axq+uFLRkW/uOnn7Gb4KWr2gAi6+zYSLLiSO
	 6E42V5RCol40/hz4kRrpvlLynrNMVkgqak6wzmKjDI22kNIOGTYtHAvPjRsuIutk7NZ/v
	 F5In2lHJozWKyq/MxDDx6p4ttFi+6nU/DGBq4zuBt8eTiDPw67IaL5/XQyFDaKEawbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=w4hprvHmk8X3pUYcdJqOd+SWMI9Z1bFBfA8S5UHnIO4=;
	b=DHL1jQ3xGdgDcb8Dh5kFIBR9xCDWSBCUQAfZsrZmPYK4bLtl6LQPBSFeqR4nzx6Hkv7J
	 /HilQzMqA49hxR7NeFt7ybtnBGEgr5Q9ATxakh6edpH4bvwqZHUnqgftx/W9zUNncJB+V
	 8J9nVtxIoHyaa6RiUSBbhm0qb0rheYtIR5Cvpvlz9/mlj32ehWaEAkdr9Qa4r8VPvpvsF
	 q1oMDjyvoS26wP2hGuvvaZhOB4UgAmzPbt+s7uYbCbpN0TtanCA/nCcoaSL+ThAiW1oM1
	 cu+BlNFlRGNpkhFJvZyi67ZGww85tPsVZGyVZHpYimqRjR9wp064wdnmXfRpVo8K1tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b7Q50UJ0;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB5B606A685
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AB5B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b7Q50UJ0
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce19537cccdso664557a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:02:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548549; x=1798153349; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w4hprvHmk8X3pUYcdJqOd+SWMI9Z1bFBfA8S5UHnIO4=;
        b=b7Q50UJ0zijkQZN5PuagRFVEyRF1vSY5RleM7nuas02aRmAYu5ByPSdbZaQaj2y2nr
         ihEdb1XuPMb+47kfFxKsUw9i74E53suaXTujUoyTrbSF5Ra2sNFH6LvanKezCWN2Tg36
         4XJoHBzoVs2MZIlCfEbKyC+9PAVlJh4BN9d+3oeNZHQlhXQE2wQjBsIRippXJFdPyO3H
         tU7hcZOBu3J0/ZthFr1fxNum2imvAxGymG0q5IXJRGr+x/snkYWrexKdQc0irXuvWTYd
         FcyhRgoCVXmriGUcRQcVZR18Q0kGNGf+hNBIaLIrHUE6EDwWHC0OusML3b5aclTiCddz
         gOog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548549; x=1798153349;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w4hprvHmk8X3pUYcdJqOd+SWMI9Z1bFBfA8S5UHnIO4=;
        b=fplD0Dx+rltrSyF4qTyzfadkbZ5BZ2qhp3W6h/SzJktDa9wPnmBTvW/UDH0IobJ6kG
         LJigEnFElklgNhI45V6+BNusJrujxng3sd8CvIQt0FmLNpsDczGG0rD/6Qm5p+oVdK8a
         H/ImH4DZuOS2QagK0BwJi5dDG+8bU6A7k8+YHH21hcJc7Ibhb9hbzlpsAUOtpNlFhCOF
         5ySxL4y87wqZ5EaTlPDFC0DWe0jHztppJI9Jp49h9jByVF38X2XdF4ZCkgyWdX72pJbD
         yiaIV7/k+bW2V6q64OgH7SBjW0cL0wdtbznUz43OTUHHddi7wYTMR3viqzs6X8HQNRPc
         zWdQ==
X-Forwarded-Encrypted: i=1; AL+hErEV08P6YKoctxRhhmTcGU1OPshz8FzrFI0r3YLvggpSeW3h3V3+XuMuJNtP9fZ9yMWPZrI23Z3k0N8Q25I=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1pDntw63p/iISwANGd1YJ+/9wibhqOHBGtLKYvXcdfPBHoyNL
	2ggRXLry5nRH/3CSb52EYeYFdiKlmIxlcFFDlaxr7dnvTqPaI0zL0L84tMxd8vlDozEkKXRyRdt
	OrADO1cdW4ovswpa/Wkgp14sKZw==
X-Received: from pguy7.prod.google.com ([2002:a65:6c07:0:b0:ce1:7176:7623])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:c91a:b0:3e0:d038:eb22 with SMTP id adf61e73a8af0-429e8e922f8mr3521829637.17.1797548548570;
 Thu, 17 Dec 2026 15:02:28 -0800 (PST)
Date: Thu, 17 Dec 2026 23:02:12 +0000
In-Reply-To: <20261217230214.3170732-1-dylanbhatch@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217230214.3170732-1-dylanbhatch@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217230214.3170732-5-dylanbhatch@google.com>
Subject: [PATCH v2 4/6] klp-build: Guard empty file lists in refresh_patch()
From: Dylan Hatch <dylanbhatch@google.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>
Cc: live-patching@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Rong Xu <xur@google.com>, 
	Wilson Felipe Pereira <wfelipe@google.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Dylan Hatch <dylanbhatch@google.com>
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
2.98.0.rc1.299.g237ac43ce3-goog

