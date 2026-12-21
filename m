Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882742;
	b=Wk7EQsd2983c6CDUOI6C01bxAMsEfRkPlC10VIIN7KuVxxPeOTCtqFFPKFZvSWL4dm1t
	 8tiQPghQnmu4QFq3lUUVxgSg8m02EAlt7ykTktv7via/ZBnaY0nPt1fdr+Ov77Jq+NrPv
	 rFTLKDJGu66rZUTmifksVQQQFc2JJC9NvjU7kRRmKtw7JZ0xuciH3C406xnvjTFhLMd9W
	 CUmdmBHVwFv8vtqIfrw9uRFJTFbcU1LZ7piLaNbMwp9GlFAp7d6R28x2/rECF5TIv+JWV
	 mlcxs8CeOc1uALztb+hTZJBtqYOfJnGpBYwpVD/BTaH25VTFugcGvzfLhLHFY/WkZ+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=km92p2jIvt2rSoGMWPTc6ZVqbhjXwWPRoyqbLzml/KQ=;
	b=EOcCpianPE+r7RA7/4bFTfydJwpZ+3ZevPkXqAFCkyIvZGQ5A+cd9S/Gn+niNvTZVgZp
	 X0cYUDL51raLjKsUwzYb1vqfH0ZyfSlKMY4BBGk6T1qjc7s0dS4iO7jG5NTNVlxg/St4s
	 DjGWcDCjoEk2lo9KmgSjVTQd5xKTBcErHX5K7UAXWX9Va/4xGVjdu/BJNxYP1hBPRRONt
	 3ANbiUiDERnBOf3SJdQYUzNOp9DMeDoBPuNyP2jzixiC8PfD0wNpETziFVi39IDNteCc+
	 vrC/AttghQChlJfaOepJH9/cyxHsW0P8aTX/bR+Kt8x/5CKW+SR6RHIRFj1ZpyXJ4zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cB2zK8Ee;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C0B606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C0B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cB2zK8Ee
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b9619b0d0bso8455a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:52:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797882741; x=1798487541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=km92p2jIvt2rSoGMWPTc6ZVqbhjXwWPRoyqbLzml/KQ=;
        b=cB2zK8Ee1yA4r+rdXqZmB5zinOG6sVmvnl8JmLeW9Nz0YROnBSPLyzYKTFFBB+c7Xf
         skNre3qxTnXRD50EpsLMcouVXVscvxjyBHjDK+G4hXzA9YTZj1vQv05uyt60nH+dzYiF
         mEZUsq+8DaTCtXcyLvqC8MAyXWhhYtBB7d6f/MMo2adysRzD8whT3/q5jXd9fdhXx4rp
         3Ppbj1Vv5sDForar5QZNnQK6G24V9/DnoMtfsK7QaYKVSteYJ+WcxKunxHSPhEtGrlaO
         2dV6wiDgF5JJYheRGqdembXBcSXGPYHCCpaNLrfrWvDO0tmm39dQhs2ap6sOfIqFR7kh
         +cSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882741; x=1798487541;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=km92p2jIvt2rSoGMWPTc6ZVqbhjXwWPRoyqbLzml/KQ=;
        b=PCJVnU8us4N4LyhaAu4y0n0ExCm6cW/xcij7hdSRSCi1vOWM8udpLTO6Tf5I4BBsu2
         +/sA4F1Cypb+3xEUcgZvnnRwaEH17j5zhq3dDAf8bI51u/WoPNpegNib9mK2SYXEFt8+
         9fy4GRb3PMlSlaR/LsH51G6Fzx8x954iR339QgqUO+4BNJR2Jl2TgGGtfLTQYOMxl+QC
         Uidb8B7N5e5qnU5gxTEFGDFrU9HvBQpQSFb1IlSnQyj1+JQPUTVsExJigs4q5QTrP1Un
         I+Y+9OlOaMAh/KpvhxhuB8PV4HGpGlgusqOD26yYoMPI/2R5currMiwxMEdgoki8uVkm
         I+EQ==
X-Forwarded-Encrypted: i=1; AL+hErGvrveHNSiE2GbUl/epEu5EoiZGlE1yzsgTCmHHiYEd4z1Ul8Xd/QJnRrd47aEqlQjZtEWYAjchwrSYdjk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjYJC6KdmrkxnB2eN1g1makLHdky0L9ofhfZHWRor40T8XYUWY
	Si8F+f5YVh+X8JJAHDkHmoeVWph8lOQMA/SE4usSYfhLG9Sm1/muzgWg
X-Gm-Gg: AZFdTZd8eaurZIG87n7LYSlGlwXbipm+OHPX4FFh0m2BbO//2l+spi+5XiB4b0+NgGF
	Xq1xIIdcnQ2nPvr+c/gQ1CuE4LMMOK8vZjMKhTwTki/O2szJD3XvxbGZhZnjjKtl6MNqAJoX20U
	g0/GVDQ+ptzt4YYsFAWlXGU5mHjPOJNWKH6nX5+Uy+zbXWIcKYDSVUhuxfzqIGYunQKRgZAJtuo
	Cn8fhGRweF5ixLKjCGRRHajbBm2aCNTVezsHlFe2HUtuQlyXEkOYjxy/R/tdHqplIyVB/AY7KdD
	4JmyXEOC3IF7PwVoPDC1mziunsulth7JnQi7DAHQKClJK9QF1kogaujBSoEFs+9AOdy3OlflNsC
	Q4hXKkcIz3LiS4xXY0leZndJ7e/mQ5TsFg4NkYMsDRSQJgUeloyR92zngvk+o5rkBkdvfWumUVs
	sTAz1h0EAQIaulj8JVQ5uKQQizMWggysGxeJUo7nuA3R3ag8nycFA4GfOAZdlmxk+Qlt/e/3z1+
	EonA7PyWRw1nuYcYsNYuJV6BSBX/+wlQPn/nfJqnuGwo4NhrbxEvh5ko1Pv5zXZpjJ4aTfiFOq9
	r6q0xAOZD5a6WPGkoaLsVnSxkXkbq5wgcsuyVb+HhRLmBTy4sgF7LNn+rdaa1D02E+8KBcbqHup
	u9A==
X-Received: by 2002:a17:90a:e7cd:b0:3bb:af05:8b5a with SMTP id 98e67ed59e1d1-3bbaf058cb9mr704083a91.37.1797882740803;
        Mon, 21 Dec 2026 11:52:20 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm5318741a91.4.2026.12.21.11.52.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:52:20 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Marco Elver <elver@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Christophe Leroy <chleroy@kernel.org>,
	Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [RFC 00/10] powernv/memtrace, pseries/hvpipe: Annotate locks for Clang context analysis
Date: Tue, 22 Dec 2026 01:21:10 +0530
Message-Id: <cover.1797881986.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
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

In part-1 [1], we enabled Clang context analysis at directory level for
arch/powerpc/{mm|pseries|powernv}. That work enabled the checking at the
function level for these subsystems and had discovered few real unlocking
bugs.

This series continues that work at a per-lock basis. This series starts
with memtrace and hvpipe drivers and enable Clang context analysis for
the locks it uses, by annotating those locks and the data they protect.

This work has also uncovered few other bugs in both drivers.
Posting it for early review. Meanwhile, I will test it on real PowerPC
hardware as well.

Note: This series is based on powerpc's tree master branch.

[1] https://lore.kernel.org/all/cover.1795147055.git.ritesh.list@gmail.com/


Ritesh Harjani (IBM) (10):
  powernv/memtrace: Fix error handling in memtrace_enable_set()
  powernv/memtrace: Fix cleanup order in memtrace_free_regions()
  powernv/memtrace: Don't free the trace memory while it is in use
  powernv/memtrace: Annotate memtrace_mutex for Clang context analysis
  pseries/papr-hvpipe: Check for NULL return from get_pseries_errorlog()
  pseries/papr-hvpipe: Fix hvpipe_status race between read() and IRQ handler
  pseries/papr-hvpipe: Return -EFAULT from write() on a bad user buffer
  pseries/papr-hvpipe: Hold the RTAS lock for ibm,receive-hvpipe-msg
  pseries/papr-hvpipe: Remove dead code and a few misc cleanups
  pseries/papr-hvpipe: Annotate locks for Clang context analysis

 Documentation/ABI/testing/ppc-memtrace       |  10 ++
 arch/powerpc/include/asm/rtas.h              |   1 +
 arch/powerpc/platforms/powernv/memtrace.c    |  81 ++++++---
 arch/powerpc/platforms/pseries/papr-hvpipe.c | 180 +++++++++++--------
 arch/powerpc/platforms/pseries/papr-hvpipe.h |  21 ---
 5 files changed, 176 insertions(+), 117 deletions(-)

--
2.39.5

