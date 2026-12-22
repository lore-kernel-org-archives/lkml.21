Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962617;
	b=2adkw6LE2myQWGk1hZ66cU3dEnRIXXPWlYyzGGRNjLQE+hgSZncXW6zLdJXSHRbTGBlf
	 8MIC2unUJRNf6Dc7yl4e8OiSeWFLBhJ4CXPlRvpogWO4GJ1lKShrE2eTUzgp+BQ1nODQb
	 ZeJkgSC5/HFy33cSwqcPdeZpd+/FhlV93428qOdFESGz0typjelgB88z8ASXlmYbs4SiL
	 hKVJyUc0FG/lbxye4aTNrFi5IYLVl/mOHfMM+33WgSApz86C/BHZnTBI1CeOEQyHm+Ks2
	 wIHOhaBljKbWvosDjvGT0TPBCB3f9AywSvZQssCUpQ2QMC2wWanQKcO+pfT/9lx8EYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IOs+fyB0LwsFvHgnbTuhVtIxDOhwKMxwmFBXH2U0Oa8=;
	b=13Qn2U65mcpH5eeqSkuf15ZggX/Rg42MEhhoAgBbS6i0TGpQ/k7KvFZVeOxmAoijdK4J
	 l1CcJ+HcbkvAqH0jDclRcegm1XwWQ1feW1vOjf3UIPDmI7Ede3vMSgEpVgnaMmB/4axLs
	 uph/LYIOa4jDuHcwZ/ziNa/gCmpFQh4RqUwatd3vgL/QPBBsMuqmTL8gZbdW9Xt4YJH+u
	 lAW36V5S8YrfKTCaYcvXFJFF9vj4Z90yQymR0lJnRQRDeZ8WdyNtePAt7m/nrGq+4zHZ6
	 llWNYc0pRqrgiIE+UgEzxeiLTp/d5Xdg9aTf+zgIZVbFzNud9WgVY55T8yYdx3CzTwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tlX2UzeF;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2588E60A2603
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2588E60A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tlX2UzeF
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso8142335e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962615; x=1798567415; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IOs+fyB0LwsFvHgnbTuhVtIxDOhwKMxwmFBXH2U0Oa8=;
        b=tlX2UzeFzvoHTVrgWPvy/dcjLAtQu3QtiQwqcVi5TA37Pab8sCX0/Df8Oh8vabFalF
         vMUfVC96ixo1NrVd38oRUhnrsfiLOETJUzIz32KgUEY0iUEAwZjLVTcqlUufgt5AqxIK
         KQ1fWywcXMo9fiEvg9nFP2ff/4WOJQmcw4fPieEYtx90w3YzJF0qGKjHGHBndO7N3zIt
         YAMXRJ73KpH67a+NqRYO0xkMjkQzFErtR1GrrGf2AEh2DHcjVybedJRfcctY3kdUwngj
         9R/gxR9dZCTKF4QNYcAbOp4UjYe1/PtKLbMbQn0zWkKQxFNnQViriJPv60sEo3a/gKWN
         qnmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962615; x=1798567415;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IOs+fyB0LwsFvHgnbTuhVtIxDOhwKMxwmFBXH2U0Oa8=;
        b=PpJ6MNkqA/RDBx+/nMlkIdx+sYBPy9j8ry7qCAlqUDaNtIgEzDezc7Q+zmH6q5u4fQ
         Yy2NiBNYZ6VdyNb+D13xLz+corHeoNactOOM95wPfkMwPQJONcBUvfGr4vqkbOJ/OosD
         KwnNT4KxyO1sTintLNqKCFX14Zym59LDNNuJBFKKkeRxWsdP4jJ4U8AF5RsSTeHrYXes
         kpoH1/p7DxxP7qeyqKJELE5i0T1GqyMJVvq1Yusg3CDUkN9wGPynMOnGExxvh9biiXdr
         D3tw1Vp2RyhyAEoe3AsBlPXPR0Q+BKBp70WZrrhITFj/iOUzAZRW6tIN9CLof7qsRKQc
         cUng==
X-Forwarded-Encrypted: i=1; AL+hErEPWGP3cKsoDd6kr8PPJQIw18bZaAsy4Hl823n4xC9RvxaD1GiAqiibY5/m6peDMvRP1e27MBqd40qNcls=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCtgaljcFTGYlHoWo8gbN0xJgGWGQDM3PtyAuzarH20RJCKonI
	RGLUDY3AxJ0WZne19GmOveQRM2mxquEvaFh53dkTi1fAGDbiSNF5KmNj
X-Gm-Gg: AZFdTZfUqkfmnD/8klPAs6c0e4rpgUyqPpaPv83itInrKmaJeTfG57SexFdAM0TO1Wy
	X5OykbsXOuGsuSeGv4kWlH0ob0HiruV4rmYMRjS6jKHKVZNLo0yA8gnh/VaabQm+vP4FSDXmYsa
	TCvc2oiE77yIpg+l1O6qRr7kVdoNpJFi4lLJjOEbWc405JZWFL0a5YEEFaiapugymtG2gEJ5CcP
	BotUBlFWV1hx8TER4o5Kak09vD3vkGAVQfpsvFFEhPNygsq4kRn2h0yU1xrq0FS9HR5CY7G3Awt
	7vM6yJyrWKr76mTrSkBfaX/cqS8jG8enUSNpxwHNktHkhLdrru5PpVkchfs+Gb6+t0F/tAejA6F
	2/2oRY+p/1gCBVR14ixzH6N3M3qsv29eR4DRlAFw1XXgmdu+9RJm3ekM8hH+R2qA6t/Fh+ri5ic
	RU/4arGCh5bAxqXPDUEoDyDIcbSI9rZPJCfK26d0JZsb9Ic/kGe+7aSbqoWwj+nYmaW+aQuSRxD
	eXrT2LdRPUJomLifbMOyF+bgX+4zvIyipq207t53+3lFNkJRsOhs5XXrGsdsREBSIt6G+UyQr9E
	/C7DSkPTB658FeZFqXT/PfjdWqya/KzIVaz8KbJqK0dP81HG2l2q2KL2rTGTYF1Reo2WD9S7sdQ
	=
X-Received: by 2002:a05:600d:2:b0:4bd:cbbf:ef26 with SMTP id 5b1f17b1804b1-4bdcf8b1e9emr40660275e9.25.1797962615470;
        Tue, 22 Dec 2026 10:03:35 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm21656941f8f.19.2026.12.22.10.03.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:03:35 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Tue, 22 Dec 2026 19:03:12 +0100
Subject: [PATCH v4 7/7] selftests/landlock: Do not inherit audit socket
 across execve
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-selftests-refactor-v4-7-b1eced66ad41@gmail.com>
References: <20261222-selftests-refactor-v4-0-b1eced66ad41@gmail.com>
In-Reply-To: <20261222-selftests-refactor-v4-0-b1eced66ad41@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>, Christian Brauner <brauner@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

Pass SOCK_CLOEXEC to socket() so that audit sockets don't leak across
execve.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/audit.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/audit.h b/tools/testing/selftests/landlock/audit.h
index d23bb2ad3a30..8dc21bca8eea 100644
--- a/tools/testing/selftests/landlock/audit.h
+++ b/tools/testing/selftests/landlock/audit.h
@@ -441,7 +441,7 @@ static int audit_init(void)
 {
 	int fd, err;
 
-	fd = socket(PF_NETLINK, SOCK_RAW, NETLINK_AUDIT);
+	fd = socket(PF_NETLINK, SOCK_RAW | SOCK_CLOEXEC, NETLINK_AUDIT);
 	if (fd < 0)
 		return -errno;
 

-- 
2.56.1

