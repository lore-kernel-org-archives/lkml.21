Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184230;
	b=Ty7FKJplWanDJmM4vCY6k6+xnic1g85UP8/tyj6k1Eda03jxJH9lD58qYd92Ous/mAiq
	 +qWPCg9lpLDPP9NGIM1f8QIyGgX9HlMgiabvCsszrh4dzTdO5zdNvuqzCmihps4NBh5kL
	 CW5A24BwnTWdboH7vqLekaBTE4HLtmVP6D2qEilW2899y4Me1Exxs7ZsswAnwitYpVmZg
	 cTQ1FBNMorFDR8NuKt5Ko7yOiFF8RzQBmafUoOalPN5NeXR7aFqwacg5SYVX/9xMpe5Yz
	 Sy/scCFm0+qzVOs5/kg5/BkHeKIMJfIUTaaskQHEBlqIEP43mF3zXhanL763SClA7uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kQ6I1O5Ly3DRk3/iDt7fE3fVGiNPviMD2CLL5c/SlIk=;
	b=krv9SpfHGkhNPqSmjA4tio1h/3eKJc2xZtFC/V7qhrU17Fv5C1QPoq7F8SPo9brWuDt+
	 V2KCbkNHOSZhU+EovyZveDey3fMcQ6+2FDF+mCz5j0E/B2jUV6xa6bdN5hXy6Wpy6Iu3t
	 FidIFoojSHMSqrmY2Zv1+4aOAxbyTf7soGVcRQQYtuKTRq1Y/bbA2KTZRrapguOvJLs4g
	 OUA2dcxS9hwnLDet/SoO+Pq05pwjfenfQKjZNmBTbUFyPZqD6GYIutcwEhGKY05bSUiaT
	 1IWzaVMx6CbnyeRqgPpLxgwxOV5uKWVrJdWb9/35SRhPuLr2yUPKrSce7qdCKWJ2/+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olHo57ge;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A87F8606A331
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A87F8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olHo57ge
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a3c08d6928so19375996c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:03:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184229; x=1796789029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kQ6I1O5Ly3DRk3/iDt7fE3fVGiNPviMD2CLL5c/SlIk=;
        b=olHo57gegdlyoBhnYHq8QW4R+tgb1LlUuhZYqY6LL/uPcVY5eOLiI09qfJbt7JkDtd
         iJtKOpLZuGlStsKx1hUSSJZYvZekMdPaQSwnSu3gQGKM8+TjaUV0+pA9EBLiniKoxEHi
         GahxPLkrzYPEh7kDuH8vnyfi8c4Vq4WQCVxpuKT4edCsyP/wr1vqgsE3LoKDdMHm6d8H
         74iVyOsvy6iOqa2EJKdEioX/I7DrJTntI6y55scVXa67RMOfehmWzObsLU/aJ6IrCPwV
         +S1QbcigjAeXeaE/H4ZaXnzmzNHZYyfuYF+xmrbvidJ4a+OpjUN2pXA1j3e8WYXH1uEk
         JFig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184229; x=1796789029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kQ6I1O5Ly3DRk3/iDt7fE3fVGiNPviMD2CLL5c/SlIk=;
        b=0JjWuJWSK/n3nHVo4VnIHPj5pEz5371hnsRpRA4EbqMMGyPx8b1LBw3LyzKRMwSF0Z
         fiNt+yxCEMaPkbCzpcKen2PmelrmS5q1M99ferJSZ2Eh8pLnosPgNV3rr7JaH/Sed0gs
         g1VF0ckz4AfNCMkdy7zHYV5b7uQRFQGzgJDDw7X/Fm6uCuqiZh9wWsM0CnGrN+zh3Dm5
         +AuHb415SXA9lkTXm+NIFxnut37bGePhMxY4GA7cqMTjWJckEnNEEIJ6bImsRltcQ10/
         O8FpmYbml7dJv9U2C3r4RQBZxzcYA0AGfKrnZ5s2ZGAT5HHBAk0dmf+bpMx+/WcYzHgy
         4fBA==
X-Gm-Message-State: APuU4Z9/EhUktlbUdGT0rS6etWBVJW4/Gm+gasOqBBYHGYwrGX3rDv/z
	MHXgTy5pRSBZYCFKCSKbfoxVUZ9cJXF/5OTolh0SdsTeO4bxncvNBG8xZwJvA4Bl
X-Gm-Gg: AZFdTZewThsaTbg9Ar0qwGrsAFAyudQnd2pL71jovGfeGtKaH8kZpSk44zGI8ZkHmmf
	dfxs1bpNZmiryfB8vHb3mYl8WqwM+D4wvk44WomcOOZBQc7chYBxmS9HTgMSM6ouCZ51tlajC55
	omSlmJnjJ2b1RG4f8j1/0xY06dAsG24TgJwAUmqRs9NHGIekdIM1NY21XebNVLXcOUl65WXnUAG
	H6RKwiDTQGiK6AD6El4KHkq44FvfkJ/ta6dxSs7nGxb/N6cVTFdOacApJSx2OvnTf7temEUvbDa
	/kDlm9eNvuOPY32lMM1a82euLlorPI6VzfR9Si6GtuZEHeVqeYQ/HlicPOwB4WXg4QQrQYFYxnf
	HYX9jEgtj+O1pDmCTYl/dYIZLIVsS1aqGoPXA7n0veOWpRczQB6j4T7q68o3yhFLF434D5bYqMX
	tZePYhbWsKJLCClvHFk2StDQXb3QmVG4DfRcB691qqqCSruB2fE5x5Nfg6sR0bCUZ2nmyClqMSw
	G1ufe+3Bi/jdfsx66GNwAaWh4P5uRXVXdECt5xTACkAv7RcfizJrPZAfmbMEw0jhJ3uKM2GF/Ot
	JVxKnLzCXQPy3gRIu/SxTxb2vBWtrkI04QXNSSKyC3FKokZKMyeZUiJZYGoPOL1qqpvptPK4lBN
	NdwO0lTvhA6sm
X-Received: by 2002:a05:7022:f902:10b0:1b5:c472:7e83 with SMTP id a92af1059eb24-1b5c4727eadmr1745949c88.11.1796184228554;
        Tue, 01 Dec 2026 20:03:48 -0800 (PST)
Received: from pop-os.tail4adac7.ts.net ([2601:647:4080:d44b:ad52:d54f:afd9:833a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm140420321c88.14.2026.12.01.20.03.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:03:48 -0800 (PST)
From: Cong Wang <xiyou.wangcong@gmail.com>
To: linux-kernel@vger.kernel.org,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Andy Chiu <tchiu@tenstorrent.com>,
	daichengrong <daichengrong@iscas.ac.cn>,
	Troy Mitchell <troy@kernel.org>,
	linux-riscv@lists.infradead.org,
	Cong Wang <cwang@multikernel.io>
Subject: [RFC PATCH 1/2] riscv: lib: Give the scalar memcpy() body a symbol of its own
Date: Tue,  1 Dec 2026 20:03:43 -0800
Message-ID: <20261202040344.1259264-2-xiyou.wangcong@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202040344.1259264-1-xiyou.wangcong@gmail.com>
References: <20261202040344.1259264-1-xiyou.wangcong@gmail.com>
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

From: Cong Wang <cwang@multikernel.io>

memcpy() and __memcpy() are about to become an entry point that may hand
large copies to a vector routine. Three users must keep reaching the
scalar code directly: the purgatory, which builds memcpy.S into an image
with no kernel symbols and no alternatives patching, the __pi_ aliases
used by position independent early boot code, and the fallback of the
vector routine itself.

Name the scalar body __memcpy_scalar and make the existing names aliases
of it. No functional change.

Signed-off-by: Cong Wang <cwang@multikernel.io>
Reviewed-by: Troy Mitchell <troy@kernel.org>
---
 arch/riscv/lib/memcpy.S | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/lib/memcpy.S b/arch/riscv/lib/memcpy.S
index 44e009ec5fef..6f1d3681fecf 100644
--- a/arch/riscv/lib/memcpy.S
+++ b/arch/riscv/lib/memcpy.S
@@ -7,7 +7,7 @@
 #include <asm/asm.h>
 
 /* void *memcpy(void *, const void *, size_t) */
-SYM_FUNC_START(__memcpy)
+SYM_FUNC_START(__memcpy_scalar)
 	move t6, a0  /* Preserve return value */
 
 	/* Defer to byte-oriented copy for small sizes */
@@ -104,7 +104,8 @@ SYM_FUNC_START(__memcpy)
 	bltu a1, a3, 5b
 6:
 	ret
-SYM_FUNC_END(__memcpy)
+SYM_FUNC_END(__memcpy_scalar)
+SYM_FUNC_ALIAS(__memcpy, __memcpy_scalar)
 SYM_FUNC_ALIAS_WEAK(memcpy, __memcpy)
-SYM_FUNC_ALIAS(__pi_memcpy, __memcpy)
-SYM_FUNC_ALIAS(__pi___memcpy, __memcpy)
+SYM_FUNC_ALIAS(__pi_memcpy, __memcpy_scalar)
+SYM_FUNC_ALIAS(__pi___memcpy, __memcpy_scalar)
-- 
2.43.0

