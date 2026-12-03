Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342004;
	b=dLDZLdBrMQ5dAhNaLvtShGNsD3CrNrJPgCUJbD7Htgx6K/69+durxR8egcd7tUfSA3ch
	 xxwFFalYFbQXfLcOCu9qXgbgnq+lSCspTEfYHVeqskwquuY8Ifp2sOSj4ajhDrhu3XgY+
	 fj0ZS/6hJniCsQAUxz+uhEyrMXUFyk/5qaa04/x2i2kUunU+k4tNmjJSKREspiYvDiLSb
	 om3poK1nDnc/nDrYNNNWcpZdvrx3uEgVYWDL2Z1Cv24bs3HfHp0ievR7VoKhia4uJhtXA
	 Ajptc//3w32JvL1MtnBimjwcoqvTwK4QuUkMwZXgLJXBCgoBwU2V1VmNQ5SLQDR1vfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342004;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tJ17k3sz44qYZ5ETwKqrrCSQbZJhsYzLt46nV6S9LYU=;
	b=V9OaiD5wbHadGw+LHuoZQM9gIKcMyy6s8WPlGU1YdlBzWXWDQRVwOwJVWyQ99bsCMxqq
	 kkw8Jp9ukIEk18ZDXrjpyBhXRM+ghVHNTUiTDVO8LZ5DNkmGZQYjTYANEa2JwSzT8j+0p
	 sHI8HYOkAZKmXOzP5pDSfw17EztDU4VRT8WLnSZtcgjf6XOtAN4ET0vE16cr6RMlr5gor
	 h2G7iAvc3M+PkDo9RfHpgXhIfA4FJUjZWy/SQcM2dgAa9a1HhBKOznHLuwdvNtKZ1gNMP
	 PMdnDFfG9LCtMF5nu2H1vFGHyf2G1vxKgaIX2XNhGLyBW1PLoumgOUoS0T6Y7JgBbzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=bBNFT8Zt;
	arc=none smtp.remote-ip=115.124.28.123
Received: from out28-123.mail.aliyun.com (out28-123.mail.aliyun.com [115.124.28.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A51B9606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 23:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A51B9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=bBNFT8Zt
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796341994; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=tJ17k3sz44qYZ5ETwKqrrCSQbZJhsYzLt46nV6S9LYU=;
	b=bBNFT8ZtQvfEp219NiBT8Xk1J/C1V3QWZMqGJ4qV71aZVQSl2ZgCPwIcSxJsCPYjpJEPfKENu0j2+7BNLVNa4DugqnG0Suy0Gmcv33wscuQIVW4Jv2/VwVUPz/PgtERzrRGOUiBWYWg6icfhIYAglWop3pCzM4LqL9Aksy/4UCw=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.04837364|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.10295-0.000322978-0.896727;FP=4603833818117047014|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032106048;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kGCcgf5_1796341992;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kGCcgf5_1796341992 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 04 Dec 2026 07:53:13 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mtd: mtdpart: fix overflow check for partition offset and size
Date: Fri,  4 Dec 2026 07:53:09 +0800
Message-ID: <20261203235309.56663-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <87se0ek7jo.fsf@bootlin.com>
References: <87se0ek7jo.fsf@bootlin.com>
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

Hi Miquel,

Thanks for the review.

The more convincing problem in this check is functional and
independent of the overflow, so I should have led with it.

Commit 9e3307a16953 ("mtd: Add support for emulated SLC mode on MLC
NANDs") converted the offset check, the MTDPART_SIZ_FULL case, the
MTDPART_OFS_RETAIN case and the truncation itself to parent_size, but
left this condition comparing against parent->size.  For a parent with
MTD_SLC_ON_MLC_EMULATION set, add_mtd_device() scales parent->size
down while parent->part.size keeps the unscaled size (the distinction
is documented in struct mtd_part).  The check then compares the
child's unscaled size against the parent's scaled size, so it can
fire for a sub-partition that fits; and since the truncation assigns
parent_size - offset, a size smaller than the remaining space is
increased to it.

I reproduced this on v7.4-rc5 with a debug-only harness: a fake MLC
master with a 256 KiB eraseblock and two pairing groups.  All sizes
below are eraseblock-aligned.

  parent: part.size = 0x100000, scaled mtd->size = 0x80000
  child:  offset = 0, size = 0xc0000 (fits the unscaled extent; after
          scaling it is also within the parent's visible size)

  baseline:  mtd: partition "emu-child" extends beyond the end of
             device "emu-parent" -- size truncated to 0x100000
             (part.size 0xc0000 -> 0x100000, increased, not truncated)
  patched:   no truncation, 0xc0000 kept

So the miscomparison is a consequence of mixing the scaled and
unscaled size domains, reachable with ordinary slc-mode partition
tables, not with extreme values.

The original overflow case is reproducible too, admittedly from a
corrupted description rather than a typical one: on a 12 MiB parent,
a child at offset 0x100 with size 0xffffffffffffff80 wraps the sum
to 0x80, bypasses the clamp, and is registered with that size
(/proc/mtd shows ffffffffffffff80); the patched check truncates it to
the remaining 0xbfff00.

Comparing against parent_size - offset keeps the check in the domain
the rest of allocate_partition() adopted in 9e3307a16953, and bounds
the overflow on top.  If you agree the SLC case is worth fixing, I
can respin with the commit message focused on it and the Fixes tag
pointing at 9e3307a16953.

Thanks,
