Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965533;
	b=nTvpBQE0UukjlikLE450fOszPFfNW9NOqa0I2V+HyTs0xBCVYaRTl+6NTxOZ7WaKyzwV
	 T2WMBKJ4D6sZ8eJd0YBtw1/CxYBfhhioyXHFIR6pdU0FyUbwBwQugd+joIeKe6KLamP2K
	 mp3zOK/BVr0f19cMvyZ13JnObyqUC9ehF27VAopScIkn/ttxI1s9W+3iZefD0d0HJMubx
	 tlRi5vHl/O+o/NqKUX9nW4QJnfdNBxjp1m2OCbRwC07ZEqqHcEPLZAOI+a8Wo21jf4QLt
	 hLIc1FiXYKGYG1zQZEHbJItv6js9AvlMo1XpsPfsVsOJDrESPPaCjWYI7OUREvxOiqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=fbuUTaBy7DQ3QCl2TqdcSI0y4uEpGEd3IAhCZd+HWGA=;
	b=0iFu0GMbWD7aNPryWSOO4iqu4mpN8iTE8+szlq797dIQouKM+g11nE3+MutoaVZ/o5ES
	 APFzUfuccBKhS9ysqguKUvS2XM64d36I/k2fSJ8arVBQlwMQbcLHN6NzHB/Ufi8nvoWiN
	 fEH+wH1pRLoYfH5F9dvvjJ8A9/alo5cko5ozvn6DgNW2FDpROcMOBXm8bkCC363YXdqRR
	 WI2pC67ZBjNXCaK2/FiqouOd9XcCwr/biZV/gfLL/T29+ka+0qZiWrA2VImVlNBd43PUs
	 0V1VkEVcVrO6X9GRDeKcIkFXaND/lSTqHMhet6hDFm93hFWLqcZLD050HNZLLnZOGlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPwCeCbN;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D55606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1D55606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPwCeCbN
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-57cc80785e0so295458b6e.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797965532; x=1798570332; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fbuUTaBy7DQ3QCl2TqdcSI0y4uEpGEd3IAhCZd+HWGA=;
        b=VPwCeCbNyqrDXLipAnrK4lbd/87KQyHvnIOWRpkM8/Ki5xiWVbXvVtC3PeWdImHCBt
         wfAnMlgejox7Q3H0ze2jN/Z+INu1eSRbXo8aeXzzz3CO35XgAMwqqy3gzeK042V/vGKL
         XPzliUu65dYOCpzqUtuSrluqYxLHNQRSAIhid0Cc/dqZw3m0eqZVfqs6zYPOwLnzjYGN
         cEgIOdsWeNUjkpRWSoeiWC2Py1TpTdiajVn0M2tUljSmLnhKUWPiC/X7vuVpU8L/DQ+R
         E3Edemm0iZDHQwKwjyvm8vc3PVa9w9HsfUEFy/dwCuxjREV31AoyaBNdXn1AYQu1guv7
         lulg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965532; x=1798570332;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fbuUTaBy7DQ3QCl2TqdcSI0y4uEpGEd3IAhCZd+HWGA=;
        b=L0Yror4Zap3/3zTBGiLZHI6TI51bOi0kQPhWd9gPn4hXv08YKlpZ9FYEsg33kbhSiy
         VXw9K8c00NTDOmIlsTcWGecMP0jzjKmL/IhbIk4oMLgnz5E84kP8re/9FiMKe6SbfHg4
         z+5NBraa/ThvGe1dN44PL3nqN4kIfbGTpD/I0PJvZJsYPo0XXEsnIoh2sCDvN1b0fyHq
         5297G62gbPSx182zIggf/JyFcCd0nmfmjU+2M1ReInZ/TGSgUnJVY7nSPgZIY5TDUNeh
         mpU+5oA7LdW2YbYwwMwXFc2sq2Zt+wrzdjrQkV8OROQQxZnHSHG44HyswNGaCfkvH5BJ
         VP9Q==
X-Forwarded-Encrypted: i=1; AL+hErGNzAKvhwchBChz9et6lxHocEsMHoZugAnB4Eb8pivIqCcCslSG8QEkC29PDTk960B65NYuNsOHkoMTIKc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGny8P9KvdQZYl4AM6i1TEEoJx7mYKtal6lWK63yLuPRH3cY1Dp
	lltVMJv3zsVZ6EomltJP1vkflDJpfEt6g7r1UoQZzbudnX2pOe2g8BGg
X-Gm-Gg: AZFdTZcXHgn6BjFSp08vWM5WGMTYePPMu13Dyf+hzHF+ERkMME1iKCY41N6ZibJGcyD
	lkZW9uBeWEQDGHEL0G+vJvNHr6koO0xFO+tSRpwjcsjSayLtmaJOx39mpMjN5mdLNuRO1dM+0ts
	kPysF++6dOi+v0wu3QVoGo3PkwYoZcrFwtdx1P859GSf8mhnVvU/fJvSKvvWpRmJ0YuXPYhrsDp
	QcUy8NDaGMoMwzELqYjzCUMNC/vSKABGtqCihtWh9VzTtRK0aRisxvjSHNjFsedz0AthcJrZHsV
	pZ4UfHO6FejGmzKbsXyfkyUprT8Yj+QPB8wCOk3G7oXKON7/M3T4m3545KTHcDOYVmEhj59MvS+
	qwfmSm1w50Kz3LrM2w/BO6k1cBKi0Y+PG8eX8YyOry6FpHF1fLJEUaXl/JGvx0JbBEzIMR3IeVV
	b1FcHr+Q81/lblS5QsXRNBUB33OrF6k1RcwsLrUYbLO3wiNh5NjYoRPxSHXdKF8AybO6YKt55RA
	ci8p6kk0XuYCWM02QGiDc6UoPkahGhkWQveBnPeSLVxG24iBono0pSn6shMk0XpL32x8z1maVvt
	DO3zwIoKRWQvhlH7CuwiGPtoKCgsoHzG8GQlGOoVcQFRuFTrIPn7E2do+zXsysp3qugbnOM/hcd
	A1rqUhC0aQiF13jQL6/4GFvDxDsPo9TVP6ng45Bo+aijRX/4EFNnnKwcSCIMuKv6h
X-Received: by 2002:a05:6808:1a0a:b0:4d5:295c:a82f with SMTP id 5614622812f47-589a3976294mr2883471b6e.60.1797965531801;
        Tue, 22 Dec 2026 10:52:11 -0800 (PST)
Received: from [127.0.1.1] ([199.244.54.128])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669e8674sm7433658b6e.13.2026.12.22.10.52.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:52:10 -0800 (PST)
From: Seth Langer <langerseth15@gmail.com>
Date: Tue, 22 Dec 2026 12:51:59 -0600
Subject: [PATCH] kbuild: add usage message to as-version.sh
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-as_version-sh-usage-instruction-v1-1-891df97cb242@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNQQqDMBBFryKzbiCOotirlFLSZKrjIi0ziRTEu
 zexy/d5vL+DkjApXJsdhDZWfscC7aUBv7g4k+FQGNDi0CKicfrYSKpmdDFZXVWiJsk+1dF3XR8
 oDKO1E5TKR+jF3/Phdv+z5udKPtUsHMcPH2W1KoMAAAA=
X-Change-ID: 20261222-as_version-sh-usage-instruction-c334ded67009
To: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Seth Langer <langerseth15@gmail.com>
X-Mailer: b4 0.15.2

When manually invoking as-version.sh while investigating
assembler detection, developers may not know which
arguments the script expects.

Print a usage message when no arguments are supplied,
without changing normal Kbuild invocations.

Signed-off-by: Seth Langer <langerseth15@gmail.com>
---
 scripts/as-version.sh | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/scripts/as-version.sh b/scripts/as-version.sh
index af717476152d..d3deb901ab64 100755
--- a/scripts/as-version.sh
+++ b/scripts/as-version.sh
@@ -8,6 +8,12 @@
 
 set -e
 
+# Runs if no arguments are given.
+if [ "$#" -eq 0 ]; then
+	echo "Usage: $0 <compiler> [flags...]" >&2
+	exit 1
+fi
+
 # Convert the version string x.y.z to a canonical 5 or 6-digit form.
 get_canonical_version()
 {

---
base-commit: 72b3a0e6557f818be7b3c23b27c6e65cb9b501c4
change-id: 20261222-as_version-sh-usage-instruction-c334ded67009

Best regards,
--  
Seth Langer <langerseth15@gmail.com>

