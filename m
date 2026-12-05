Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467741;
	b=sBwoWHt55GuHB6YQFLaQlh8GtKwCpty54sJA7cMs0fu09W59C0Kbe6UCR/lrcUeIizXx
	 eahzhPJPyWJmPBvvGGW0yw/jbTWcnbdsp3mgoLAiFto4/4M/cHmPGv5wyiphqnGZ1FHEM
	 +Ubt3wTdfdJL1ocSXlRw8OpNSgxsNfeKbCu71kJOw6zAwnpVhqTK8Axg1xXHqLVwQ7KC5
	 KBhlTby/iSA2vLfaSEI1U0TmjSkC8M5eSQLnkLSDg12tvvCwNEOLzYiPH9NuKwlI8DbG7
	 XnpdC8Fu/gB3zG7VE3VyVVWbOAUMd9B+8/WEpjVAkAJ9URQ+BZpjENdDHgaCGsANE7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lAlZlG9Oq0sYG2QkPd/NWFRPMunTnLDEMITuFY2Xmvs=;
	b=T6dr5ckgkCbru+RJd4Z/i0sRIbSCPbozHndqfv7KiLPK9YgzyxyNUKBpbRa9DRVIg421
	 6g0VTNpEkEg3hWnSgHAeH7mbdt63FZMkCxkom5vP0MFpkLU0Dv8G/M+uu0LTIquws3Umz
	 BJAReTbpxTPCr/glAB2aIzqujGFd0LReapyv71vKcgdFI8Wc6f9BxDpiKwWQhnhTkAiis
	 QmLAvPUjMvJdxXMEsxsExCczLGo1ibG3XQlxCqmmSBWzt6TMS+OgzjyqZzi7DmE6LJrNo
	 aGmzvQ7FEDkZfvfXHFPu2zNoqcm7wCa8lXmVSs65rQ4zEnwloyc5kWSQ2aXkSeC0bBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JxoF6vjI;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2DE606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 10:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F2DE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JxoF6vjI
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386c71feeeaso2277379eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 02:49:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796467740; x=1797072540; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lAlZlG9Oq0sYG2QkPd/NWFRPMunTnLDEMITuFY2Xmvs=;
        b=JxoF6vjIIhCQ6dBv1jtgjdBGp/V7fQHQEcnbaDnWvYkSu3ino3eHJRhcQwM7W7skiy
         gWfN9k0AsJYblX4ReDnYSidr6RxwwYLTtVsVfeB7K8va/a06FgcQ1A2qDn3dkIppjoRe
         6cpYmSAUrW0xEyuQ2d4SUflCTxXNh5sgJhvPSqmx4P7SP9fNMCUK2sv4y/TMqn2dj91X
         XmYFJKQVyWx5WZIMmbTh0wys8TcDBWwHkixXJryuOV6cG0pd8u2qKEiSKgt27HHNHady
         +xHyMPIwUyOVzxw20rmRRhK9C/SFFOJETiM4mmlwvhVXlm7j7IfqKas6+5TQx8nbC/z4
         MX+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796467740; x=1797072540;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lAlZlG9Oq0sYG2QkPd/NWFRPMunTnLDEMITuFY2Xmvs=;
        b=pr9Wyt0OlnSm4Unu8FZflEDyHnMenknLbECeVWmmmmV5gpEAAwq8M8eJKjZMQIt7e6
         47rJZ6CPh23Fd1ZsLHNKFw0iHHnhAk3ZA3lJc3uOYY3Dqh2GhwXvwpqTybItv8ECsPIF
         xN//THYBiTmSC6DKdEkTOt0hyXmfqRoRJaYsmAT2bXkedKaNSGPiUOHnPyLeU+DJxa7N
         kRtFepKofS+e8Jwxb1JtjvqyTuHmnYQY3U7hhUDSWfyz2pDEDnrXqb/8u9o7U30HQg94
         fxuQYGKPXpuXGalzKyXpSw0fSuitQeV3/TngyT9mvsvrBj1yc/KXTdm1apVLB02sLlne
         yzXA==
X-Forwarded-Encrypted: i=1; AL+hErGOKP0PWIKveo3N3RfxHR+Szt0hQJYib9QQCP3jseESGzGaw0v2ZkICeolLmWBYLxr1nbYuZbiH41u7f1M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaprOQIB+8yIgsMXJ7PBuIKbyDBL64iv5i3PvO+HMFAcOR/C9M
	pFNU0u0vVOF88Px6qZJkN1ppePKwqaFeJCbGyqgGGHFrwX+abdXv/Z9V
X-Gm-Gg: AZFdTZfo8SBeCdRpPy+R9KJZ1gDm7kQUz7cufTkyX2fcOjemaG3lmffEssfZHky3PCs
	BTHlSqa4SKo7z20vLCQ+ZZweh5PbkGaywfRLwUYBSTx4MEOqncnL8Ak284u4fxUBGoJHWi3P6/x
	ezc67qz0Tp0p+g1yTHoGZN0PI8uBGPZA23/6xPctkOgOhnyTem4P8irXK22aKB9ZBaQ4+segtOA
	wyt845VRaOQkJxQZZPqX0DA93/39IuHHWj0fd0P8lky+9aFZHJNeSHzs6xd3IvZNrZFTfrCt4Vy
	ys62fU/kYYSHJQwgvrAnQALhLbkbCuBob6bbMdQvpgJklQWEO0HamKgVT/ULUjXMSf6bCjxWF2o
	OCL/CTleWzIu31JmpW1smBy6G1gruh6gauk1O8w6CIKOR3dOdu+m5n2Y8sOGip6SE3sy/3VB9S7
	0yuKRt5wSQfKc8BJLTCO26XgiQl6soR49eognPCm5/CU90OVDsycvjlnptrYwObjIxilDJnvhs0
	Nq7gzYlDqPgNrxQJjQk39l8V5PJi+H0UQD2BR6sEMLgrJmYxmJGEixi06Gx/L8Bf+h8NVDD/Rzr
	FlhUIHjysnju6JYAHbmR00JtLasSJ+P29/b1bUiCXmkPvGNxPGg5+q03GWOnDXATlQ==
X-Received: by 2002:a05:693c:880a:b0:385:5b47:8aad with SMTP id 5a478bee46e88-3875219f3f9mr4416839eec.19.1796467740345;
        Sat, 05 Dec 2026 02:49:00 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm16908941eec.9.2026.12.05.02.48.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:48:59 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Pavel Begunkov <asml.silence@gmail.com>,
	Keith Busch <kbusch@kernel.org>,
	Nicholas Carlini <nicholas@carlini.com>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] io_uring: fix compat sendmsg retry and SQE_MIXED fdinfo
Date: Sat,  5 Dec 2026 10:48:52 +0000
Message-ID: <20261205104854.1207958-1-hang.zhengyang1010@gmail.com>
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

Two unrelated fixes. Patch 1 makes a retried SENDMSG or SENDMSG_ZC with
a control message work on a compat ring. Patch 2 makes the fdinfo SQ
dump of an SQE_MIXED ring list every SQE and nothing past the tail.

Tested in an x86_64 KVM guest on io_uring-7.4: the 32-bit sendmsg tests
and the fdinfo tests fail without the series and pass with it, and the
liburing tests show no new failures. The patch 1 test also fails on
6.12.120 and 6.6.163.

I used Claude Code to find the issues, write the patches and run the
tests. I reviewed the patches.

Hang Zhengyang (2):
  io_uring/net: restore msg_controllen on compat sendmsg retry
  io_uring/fdinfo: don't skip the SQE after a 128-byte one

 io_uring/fdinfo.c | 1 -
 io_uring/net.c    | 8 ++++++++
 2 files changed, 8 insertions(+), 1 deletion(-)


base-commit: 7e3dc305a86e40ce1f9cd926ecd06d339468f5cb
-- 
2.53.0

