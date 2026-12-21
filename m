Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832867;
	b=rpPAoYVOdd90s4bVtEpb2yBCIUAdLHQIkdGYqpwkfYYReB+dlbEu9r4VRj9ynB/LogbB
	 pb9q7KNNYS/HYM/VRW5KFWaCz5rqUsVfp+CPSeq0+KXjXeO1+KGNPUekOfN2h7Xh2M52c
	 fFiGZrbjmw2sE9NWWsF72ziW0iyXqnCkZJUDIjgNoYC5KT7a1Ei6/nd8cO8nikhshmPir
	 HkOFIpq1+wn4CW2YZPyWMJIvwrlsNkpjc/SUSJtzX+SVatniqIv8mLqtdijNkuM77zHbK
	 UlQyFkivE6LyeoxEOgSQNrALxhvR3hOhkAQPqUml58yM+LX79ZA+wwCmsoUv9ijNMHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RHf7t4YypkWYn26GoZdr1nzdm4F+DhflozhgLnLg5xQ=;
	b=Y+LFtrq2eWu1HXPPfo4kO6MDlwH7xOd67i0Jf+EQjUPYLiee67tLqMNJ8Mkl5dw2DcOw
	 bpXNU2d0kNUfK19R2TCKMFJeIn+kbJn++i4iaAArJ7sCxF0d5ZKZoqMyaf6aYr70+yPAD
	 DL8dDpDMHH1E5i9LiAtVkr8OjyOuXP1oz5IIK0KThbk/QueXAQPAxruuUyf4eKmC754c+
	 Ee5OGEmE8lEPhlfnVCqpuOyOwqOXLroGQtzGLQciNfdWx+FutcRaR5FUm026FUdif+8dB
	 3iMxw4RuIKWvcL0pv0JpaWsDNZM9uoZo7rdc+i9xgHSFqxjrEDko/NsU/BAlgrEppPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xtb41GK+;
	arc=none smtp.remote-ip=74.125.231.130
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC52606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AC52606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xtb41GK+
Received: by mail-oo2-f2.google.com with SMTP id 006d021491bc7-721052c5f4cso556692eaf.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:01:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797832866; x=1798437666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RHf7t4YypkWYn26GoZdr1nzdm4F+DhflozhgLnLg5xQ=;
        b=Xtb41GK+NjeZyTzWDjtp97XTUmOA1jVh+6ST6LhM+Ai2kZ499nw128Zs9zjr+r1b9r
         7ECtieA6JUnMMchcIcW0egtyH4rkTl/PzHFHIWu4n3GsQUQ3Mgc9kT9b47MTZpUaCbJI
         XKp96Lk1KZixtzNuXU8a2b69bdZ3W3cINTUtfjm2sFsNcstzTCGYDFQCExaalcbWS2uD
         LnWeROxldGPsoCtLfyOClwxF1mHxbxuTvCQ+0pFLI+URlsitArGwnQdfcmSRPm1KYlcj
         /utfrxcBWJk55OpfAzWQaCObOiJDXl2PCJMyvsyJvgjp3lhzFOkLWdoKkV2RZ9t84/cO
         dpQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832866; x=1798437666;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RHf7t4YypkWYn26GoZdr1nzdm4F+DhflozhgLnLg5xQ=;
        b=sW2Wn83RgHVQA8LuIf4DfZuMgtCZURQgC2N7JtfkUn747EB9w5vS1Xm7oJC4I4KR76
         5sfo9K0tjLIapTWDDcI5fyFHELvsvhyr1G0UVtTiC3pbV142ODpQhRmOo2bYjoYmdBvG
         5ks8ND9jJCP5g73Uf0sZKxHGysWPNuAYi61kD9jRMeJ+7aBnZti3eJFHJuc0ZVCP9QMO
         ANxnkJXPlxkBroREST3KtGTa425vpmWMzwubTMCtS1b4NQG3yFR1RtC+ITQdFrp3DMVW
         ChZ/AG0n9H+GEt4rggdX/Ykk0en+a/B4yjYTqcLk4wZeGUzVDgre3CFGM6ersl6E/FGV
         lwUw==
X-Forwarded-Encrypted: i=1; AL+hErFhhWTCn1nkTbdFpptUepwjpkS0yFAol34XOOE7AS6BTBppvJ0yFxb+hlPeuo4mBKncMVc5aQhYM1azgB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOQBGo9OT7F9nlAV3mCAQh1pB09pcn/NX6x3092MXU/9aWUT/n
	KWYMknWvVG9KAYkhw3pIK8ZgG1c3sWEalYJUZ18Jxbiw5qgx3z3L2d2l+V8Bwj/Xz2RNww==
X-Gm-Gg: AZFdTZeVhVTOYh/aFR4tuHN1UAIo69UGJH8S4e/XneYmEFEY2zTi8ZQV/bG3maMF/EX
	CAw6i97uh4NpULsuNN9FpnQ6FpXgPhSOspnbXn4dwasQRkZ7mzdO2KOWa4+jbU38jCzTXtin+V4
	ebyA/Vmq43NexGZwHbZjq4gAroMcgnNyIWCfRtz1OXrHrrHhTxg2dlokQk5j0ZQK4ByvjY1OB1v
	z0tggDqcpUQ2rcVfG7Ds07U0VjWGqoBGMj+XgoGvQXcBAb/LfyPoCMxzZmJrPSjDfSm44brviiK
	lSodrgtvEJwpTFdS7nQUNRw4oPRTbYe6aF/1wmy0ZnBKY28qIB1OPw8nMw1GDSuMiE817RILJ+L
	S7JmuETob8Rf7WL0rZJzkipym94whxqzIJAkCkgoneg9f0G4tMlhhfhR6PJcIjXQyOuIA05oUPn
	q7vXIW4/UO6rke2aFVh6ADcvKr/WNHa0USxfApvCxvpMAVpcVk8T3TQ4w+3+fA0nAi19skJpXQc
	o8LgWzsrF7kN1mwiy4pSY0ckYqbpNQShsMUq92bx3j3iFEqsiRjpT8vrduqWzcIzkzDdTPmv+b1
	7tlvKc6o0KQF1smFguXhVq/DI6HwGQiFo2bSH+3eyXfBUGZBq2RCXDfpaa+2ET/O1Vvl+SJrJg/
	szSFNwDwjSyGOGZzX0pK5CyhowntHCD1cCmjM6V/Bwgl0c48Q6cn5Gzcyk7Q=
X-Received: by 2002:a05:6820:c83:b0:723:4736:abf0 with SMTP id 006d021491bc7-72edff56b70mr3822598eaf.43.1797832865986;
        Sun, 20 Dec 2026 22:01:05 -0800 (PST)
Received: from seth-starch.home.local ([199.244.54.128])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm2274692a34.24.2026.12.20.22.01.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:01:05 -0800 (PST)
From: Seth Langer <langerseth15@gmail.com>
To: saravanak@kernel.org
Cc: gregkh@linuxfoundation.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] scripts/dev-needs: document interpreter requirements
Date: Mon, 21 Dec 2026 00:00:25 -0600
Message-ID: <20261221060026.34610-2-langerseth15@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221060026.34610-1-langerseth15@gmail.com>
References: <20261221060026.34610-1-langerseth15@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Document why the script intentionally uses sh instead of bash,
despite relying on non-POSIX shell extensions. This preserves
compatibility with environments where bash may not be available.

The script was identified using shellcheck-batch(scbatch) and
ShellCheck. ChatGPT assisted with locating the previous mailing
list discussion and preparing the commit message.

Link: https://lists.openwall.net/linux-kernel/2022/11/09/1429
Signed-off-by: Seth Langer <langerseth15@gmail.com>
---
 scripts/dev-needs.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/scripts/dev-needs.sh b/scripts/dev-needs.sh
index 454cc304fb44..2707186fb4e5 100755
--- a/scripts/dev-needs.sh
+++ b/scripts/dev-needs.sh
@@ -3,6 +3,10 @@
 # Copyright (c) 2020, Google LLC. All rights reserved.
 # Author: Saravana Kannan <saravanak@google.com>
 
+# The use of sh instead of bash is intentional. This script
+# is intended for systems which may not have bash, even though
+# it isn't strictly POSIX-compliant.
+
 function help() {
 	cat << EOF
 Usage: $(basename $0) [-c|-d|-m|-f] [filter options] <list of devices>
-- 
2.56.1

