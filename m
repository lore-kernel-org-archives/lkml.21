Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636751;
	b=EifPaf/1iAMrbMviruSoL5iwvHihr7VgzJsF4LXS8f5j3l7ORXpLG3OtfIKFGZqwNNnt
	 P0g9+YZZLnIBh1ux93eOcEroK/otFg23jOq8nNRlm9H9phUkt3vdIMzG4jNekHgm5kMHw
	 YBllEhWF8YyckcelPb8c6gha/K9ED9EGawwXyrfUX7jGHztS5VB+Tq/LdLXkCHAu88acZ
	 3hZtXdjs4TvTMIInv7XjwhVgGbtLWlaf1Wp6dazX9ADAWMv0vytf7Kub6+3I89QvnAab7
	 gFFF5g3JyvoHNbOqLQyDhkWCJ90DJFTe2oON4rHFo9Rx/VPFwKbvylCeUm7z/cZF9qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XqKzwAWTphmOiA+6xx0IR2qfHsMf1vzOPb/orGVhc1s=;
	b=Cl+pBJct/b0BkCHmOn5DQd5mRQ3RMtLeEtqMoGVe7SSj6p4ExKKgj2Z62MhhbxtnnNQI
	 S5fzim3credOfdJ2UcJoEMf9A3XdWcgIa+mHtzD61L60g2rbH7sHLK6Ijxm9KFyMqlCvT
	 VPd+YEDMBP5JYNaVk4F2GPCUqMJJ1mzhy/3IS34DdQOOul4a7FawN2J8/RPZ44ELMv31b
	 i+Aloc1tga8eng0dq/PPtrT+//toARFf9TOzmwi0edR1k/k84EVuJiYkyIlumHTHHr1hL
	 dHSykuMJUtnIvz/JT7p9zvRTB5f4xgC8YDeZVOfgZlSnrGoig+q/ytmEFCBWmBNPP8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDOg+LBx;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12DD606A688
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F12DD606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDOg+LBx
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f7726a6457so33845165ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636750; x=1799241550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XqKzwAWTphmOiA+6xx0IR2qfHsMf1vzOPb/orGVhc1s=;
        b=qDOg+LBxL6y7jQ/9gyYvrcfFtNtagymit6LZYKu1Dd4lsjz8xSXolLxajGGUp/nE6q
         uLm+GtdeHkJVWqHpSuUp/Qj0VrepUL2m9279Db+JVw2CtRTCSsx2vJ5xsLFMdOOhGUfU
         X2GdzUDU8cY3S1T/VrimTGprBccZUHgKNDYjUz9DuiMl5IoMM/+ptzUnyhqqisHCuf6k
         /pS7xFyHDZn1VGm0RV7PwP/SkyctBZjfnUiLS3llxKAQtjSUeSkO5g9o2fUsFL1BTLBI
         DrR4g6ww1iSnR9fuQHoG7utmXdQ4lNKCEBXHppiAR+GbNkqC7R/H2Q8oSu4N3eFIKD8m
         0Z8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636750; x=1799241550;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XqKzwAWTphmOiA+6xx0IR2qfHsMf1vzOPb/orGVhc1s=;
        b=d4I1JSX4k7JIco4n0SSv7aNEWaFfBrREFWsHL1ojbYFFC3IZJRIVFzKV1OFowRHyrh
         Grg7QK5S9xjLjSm93VKTvBFcdpgLJ1EouUT1eKiApTc99z38+if1Tw6OHQdplI9fxHVz
         sr5QmoXZ0JItEy+pK5ZErZzG+7FN+ACrumHTEKbdPGUv0fgUs/fekHgITHNVsXoiJ5IS
         HE7RM2+OfkPD4/FZ+09gGfAgmkVk53/VW98Ok+k6i+tD5vivtkfe0G97fawLYTtcKqr2
         2joOqDvSEiaWhG4ngVPAnSXU4v5T5IObgWIFaJl+AkzMb6JRF9Q5wgqfjZCHLth+a8J1
         4lwA==
X-Forwarded-Encrypted: i=1; AL+hErFzSJYIO5EDai30wLbXqXWpsfgDidiOpmqpF5jptxcVMbRiYnoi+WNB4aWfgim53Uu8/EcB6typIZuq68c=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2x/GMVuYueNoCDXUuF+SyQNDj8yYREigpCvQH4KxxYLPMw/FH
	0jLQrfnki5iokJ9T2Y0mzTjhg0NjXHTk9WpTVUM80irZtAIph37vbR2i
X-Gm-Gg: AZFdTZemfaGFxaFhDGAgCVzpkfmotdyUSSoOPc2bjl7QbQnAYE0X5hSGDKmiYA8vuCH
	cvxfIsvq9F5Uf5kkXHkNH7pPli9IkU0pZdvJJ2lABp9KmDuXLO8vzQdsIMR6RdqGlTinH1Y7oC9
	d5FPZLtFfLwn4tM4RsEHE7EdOpEXzTVrRfV7OaYE+0NSATkOrYnmAl6MEVNlxTLiagra9krO6N2
	FnotQo9DBhqZAYvTnMazLp0QTqIV7lB6BkOmX+G51Eg18paCXhQmU8qGfM+ETX5LSX2EU3RTxhS
	qo5fyxvs3yrhejIQoHbOctD1ndeGNq3vIKkpXnXRmrF7pZSQvP14HwFn92SCWUPM5pN3wrZJT6N
	ucwXnsIMTZkJZJ7Oc0HzfoMz5NimLmT2nzpE+jcOYi9lrjdhrAWJeIvccjZTz2EkrGhLJfRGaMV
	TsJ9+je3HKgD25vTZATa0OTyO1DLmL5okL8hnrYF/LqjwNoSOvZeffiUSrW9nxZgl/xfzj6so/b
	SgUeKLDMUGBMrDuXVSjm/ey3IgpHdQz7drKbPr88bQczB+dQZ2pofqDPZ1Y2zm4aJnDl8tuhe7c
	l1r4hig0oCQuDmE7YSqui/HdOq3L2bkwIHR64a4LDvasB5qqjJFBZCv3ZUvXe/HxkqrgAXSvSgV
	DFwjnrW9HKRhce6rAU3IrsSCHtmbt0kt1TX4u2ICo4bkj7ZoMQ88EWDSw9kMbwGyFj9TJT25pxr
	T7PisrcxYYSx6GCfB5aHupeL6M
X-Received: by 2002:a17:902:fc85:b0:2f7:62fa:c4ac with SMTP id d9443c01a7336-2f7722eb4ddmr247131585ad.41.1798636750022;
        Wed, 30 Dec 2026 05:19:10 -0800 (PST)
Received: from localhost.itotolink.net ([42.117.110.163])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm221730825ad.72.2026.12.30.05.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:19:09 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: dhowells@redhat.com,
	jarkko@kernel.org
Cc: paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/2] KEYS: limit the work done by nested keyring searches
Date: Wed, 30 Dec 2026 20:17:41 +0700
Message-ID: <20261230131743.1916-1-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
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

A search through nested keyrings has no limit on the total work, so an
unprivileged user can keep a CPU busy in the kernel for tens of seconds
with a single system call. Patch 1 adds a limit to the search. Patch 2
applies it to /proc/keys, which searches once per key with
key_serial_lock held.

Tested in a VM on top of ec4bfec84a86, also with PROVE_LOCKING and
PROVE_RCU. Finding a key six keyrings deep and in the last of 150 sibling
keyrings, searching for a missing key, refusing a cycle and listing nested
keys in /proc/keys work as before.

An AI assistant was used to find the problem and to write the patches, the
descriptions and the tests. A reproducer is available to the maintainers
on request.

v1 -> v2:
 - Rewrote the commit message.
 - Also count revoked keyrings, keyrings without search permission and
   the keys checked by an iterative search.
 - Share the limit between all keyrings searched by one call.
 - Do not hide -ELOOP behind -EAGAIN from another keyring.
 - New patch 2 for /proc/keys.

v1: https://lore.kernel.org/20261229164916.46379-1-ihopenre@gmail.com

Lee Seong Hyeon (2):
  KEYS: limit the number of links a nested keyring search looks at
  KEYS: limit the total search work while listing /proc/keys

 security/keys/internal.h     |  2 ++
 security/keys/keyring.c      | 15 +++++++++++++++
 security/keys/proc.c         |  9 ++++++++-
 security/keys/process_keys.c |  6 ++++++
 4 files changed, 31 insertions(+), 1 deletion(-)


base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

