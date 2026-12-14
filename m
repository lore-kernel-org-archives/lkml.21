Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266839;
	b=3bX1d1FF6B/UXVRaGzIXa+QLfjM8dhIVuI7CFnHxT8+GgPM83HVIf3ujjKX/2QbjmopY
	 f1/wmlJqAJQh0Ae2FHEhIIj/99EtdOBX/lQ2s1wiSUDEezoW59kICDAzmTk+9p2GN8xBU
	 Qx5VFaO5kfRYo0hjW0UP7Z6f+ABSbrlECq5n5wr0Ow4ia7dwGAXKTroR6szw2aJX96+Qm
	 QScnf085iL9CwJcJuirDSejVT3d8qIXs4aftvUoRTSjTU0fkUQs4QcJ3YrmfxC8IMy1sc
	 8kMJGUfPlbkWv466/9rV9cbIMaF7F5t3GqbEQIRZRcOJi9YSKzKsFENL7R5E4TZDPMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=t+JG17WqHZXCp1we0WFwJUxB6sJFyiEkvp5bWNW+kvM=;
	b=ORV7ShsNf+RjpQglX9zL0IPCq1iktrskA6Vy16oTHvkqMvhB5VonBNxvAaz2RIndgEOa
	 HytHQfwpDVOQBNKIoGvx9k8fK71KGLL7SqokRB+ZUWjDUam6sMDmRHi8NrfEGv77dXAiD
	 Zllxpjglz513cnqiJ1Z84xD5Hd2hA7vaKEOAs2cLHRXpPPUDrIKME4Bm7FsiWedjcWRJf
	 J5Y3+1NR7riz2lTigWk5khMCJzTUGWUQ0+vQAxAhntlKEExhSi2VNdKgFEAQIj4naHA5y
	 ptEEjbwXx2gSu399TjuCnojcGvMmqOxf44oZecFavwg1R4a4G9bsFkqX0VivaxemTUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szuhe9DJ;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DA4606A68B
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07DA4606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szuhe9DJ
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a2dca7d39so908485eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:47:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797266836; x=1797871636; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t+JG17WqHZXCp1we0WFwJUxB6sJFyiEkvp5bWNW+kvM=;
        b=szuhe9DJgPYdeKcGr7xxXtQVweCG9rEP9a039N1/iRXYZv6nYgd34UM+auNhHf+R+D
         jjwvo4qnpNHKxsK/5sfjeJ/JOlr23nUG/lGqKz69PPAM+rTpJfdKu2bFI6MVJUJ3nky4
         gQLgWh8ZgYFjsy98sAUgUIQ3Eaouq+QWS58tCFH4R8f/CVb5/D4M12Jdi3PQUGzCix/V
         sBg4Sj+HX0S/s+t5+/E9mV/lLY/2qikq9cKlXYR7SnXJwKlE5dFm4eIqcdrHrZEgklV4
         Tk/qc/E2I8WN+vZ7xLN6eqlPf1aE/EdeGWr4a98U14qI8WaD/uBkILp907vgl+LPemrm
         1djA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266836; x=1797871636;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t+JG17WqHZXCp1we0WFwJUxB6sJFyiEkvp5bWNW+kvM=;
        b=yokx4Qk/ql3cWufnNQnODv3s6FYxEnoVsIga/qyBCTZFx47AICwzE8BLSIXV+ioik1
         xMq3XZeZRhP8NRItzQaKWKGIG9ID8udW895yXVYoCeItD9LWTQmh8l3ihTWQZs/7ToDR
         CLAUveLeyZUR9BogcQzqJiHUMwz65PZ3vgD67MpP58kUcfcKZYeo3smzqB8QtX41pbWh
         yMSMUfcCpezl8jAKmuSYcJOYPjo8Pef1rVCvhwvZbPub0jmnf+YhR6IvLnnXcZzUWU4/
         Veu6BEse+UXwcCVtd9ozWM8s68XFgTQ0/RX9g7PtAWVU/bBU6fxrDzgrfkzXFwTSAckj
         6D0g==
X-Forwarded-Encrypted: i=1; AL+hErFlc2URYOZ/Fw+92UlzinO5of9KWn/J0vSzXXmpdIqhW66rl6beo1YOAJJfDlQ62dcdz3+aV4cxuAdsLrM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMr7bblsygHUyy57mEBQyOcu6cvYAzOGxjXLa69U+Fzu/0Ld2E
	UPm6sxXQ9ZwebgNymUNP32WcGyrltkJbC6HUbg0zPmt6hL0w//bUWtoN
X-Gm-Gg: AZFdTZcw4tZ2vbsPOJ+LGU+FUAtTMbSOMfSieYNC0Dp3COupa2pCDb5gwJ2OjJ1GOlb
	k1crXQTd5i69LiK3pBXB/zHEQ6SmhGO27zNm4uSrabsIN8LP4FT3oy650MLiCvaPdZhQn4zDrEs
	935n0T9/A7ZnlMKacEmZkend9kVxEANCRQKsgIHVhzbXRDtTCTq6WS4nH85iehdC9lEsJk66DM9
	iOrJphYz1iPSWvsc6hnLYZWXWwJoCEJWXdDyEJGcRP/HCC3PRZjK6jj0WhBhS61JFDeh5ic8R+E
	sL0uzPt2Nc/ipTIfWBHubiVhK5PDiY22UuHXqCodS8Tjpv06J54Idp3ILWKf3mYn0Slx07+4jtJ
	IaoiAi7ncRReCK3EXFqrm7AL1DuCLt4KYPbA5JVSzhkAgSvaxnCqx+TgYF+iLt3BF7r4Tim/vkP
	Oz26UNFt03nC22HvIcJXpZXcxGgyaRhK+ux/uuREaVoYVtQKTO65mNQix1VTI62ZEdH9SYxcEB6
	vkUJTPgkmES4O/SBA7SnBy3vIA2Shc2/knuIm5f+GEHr6mfUsnoOonsJOMN2UFb3ENtGIeCijZZ
	biewshRMVnw1g+CWe0rSh3s=
X-Received: by 2002:a05:7300:7f9f:b0:383:729:cabe with SMTP id 5a478bee46e88-389fc94be1emr6789479eec.19.1797266835863;
        Mon, 14 Dec 2026 08:47:15 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm32052519eec.4.2026.12.14.08.47.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:47:15 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Brown <broonie@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/1] selftests/arm64: GCS must survive io_uring SQPOLL worker exit
Date: Mon, 14 Dec 2026 13:47:10 -0300
Message-ID: <20261214164711.300805-1-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same test as v1. Include linux/stddef.h before io_uring.h.

arm64 kselftests compile with -I tools/include ahead of the installed
uapi headers. io_uring.h then includes tools/include/linux/types.h,
which does not define __DECLARE_FLEX_ARRAY. That is the build break on
arm64/for-next/selftests. This replaces e2c22fcab26a.

v1: https://lore.kernel.org/all/20261030170046.439736-1-ivanrwcm25@gmail.com/

Iván Ezequiel Rodriguez (1):
  selftests/arm64: GCS must survive io_uring SQPOLL worker exit

 tools/testing/selftests/arm64/gcs/Makefile    |   2 +-
 .../selftests/arm64/gcs/gcs-uring-worker.c    | 256 ++++++++++++++++++
 2 files changed, 257 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/arm64/gcs/gcs-uring-worker.c

-- 
2.43.0

