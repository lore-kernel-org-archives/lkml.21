Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.79
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387146;
	b=k6qpXhnfZJQVUWT29sNCdKn4AuKAGIUnps9gN2I3U0pQEtsLFpEvhTtVJ0ZcS8P0asuP
	 EQG2v8d2UxdsqPpLOZVbnU9PUKZEZ4nMxEP61BeieTZR8eLao7+faKG4OR4Ajn0n6+abT
	 DCT/Vhb37rHqDv91tDGMaZc4xVnZK5GbIf93miy78abDzv22xvriKCgLNuCNgVazx14sl
	 6/CPWuUTjPGogpnrln/NCV5a7r+9R0PNwDyIs/x3N0qoa1XTlOnobhGscBGyg05Bb8LEt
	 QjhgAsQDWT01ABCD/gLsqjiT1N9fv0yQ+wyELu2ormt79HjwXSTqNwct1YAAYzgZOWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387146;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j+uG4ZZOD+zTqzaEK2+J6nNoERNe3b1fwGC5b2H8ggk=;
	b=f7C3CWERcWdCrUQXoME7/xP6xY0kzlpdhyjww7fvFrqxVPEEcya0uh+y9eyVTJBudsFf
	 nAFdDoJL2Vtq5ugKNwzdUSQTDAK7DB3GtinkfrAG3UvNagT7Mc+zLnzVsEG50Yx4ProMS
	 ZetOrV3Z3J8kcBGv5smEN59NPnP+TM/b0Ai7qVf7uRTNPif0js49lF8LC8NjhbnGh4xKs
	 0ZKUE4gUKCoTkw/WHckzLCy1kY4Db1kNSMCfdUUBqk+QImRntceLH6RGngeLQVLwdyjS+
	 6uCpcoe2eorPS8GiwLsChRDGgcpgYV8YgxjWV+94pb6lJ0l1Br0GQYnNNZ8VTNscORA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=y2nLpqnZ;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=W1L6jqnc;
	arc=none smtp.remote-ip=125.209.209.79
Received: from cvsmtppost106.wmail.worksmobile.com (cvsmtppost106.wmail.worksmobile.com [125.209.209.79])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0C4606A32D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B0C4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=y2nLpqnZ;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=W1L6jqnc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797387138;
	bh=7u/+L4sZD2PH73oDy630S3Zg3r4xB1WOThfCHdLr6HY=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=y2nLpqnZSnq3xWNoZdRcHM+GOQ0yGsZS1qaDHmsG62xDpE+VSkCC9Gr3iHaeXzsob
	 Ygc2wXg5/KcFmjm0Q9GtsIi+/GmX+JyIv7f24hyLIhcMizmrlIZFAsthFhQK13KWR5
	 W5A/YyADug4f3i6Zd8K3j9TrlJHtwVxooifMtersjdDalAw2c+7ImYNnYG36GjFj0j
	 W7fUCIIrO9uV9pWpeIApRnFoPvV/6XHtnk5dLfq/r4zYR/6/P0jEEQpiEjZsMjR2Ku
	 y4DgyPLUfokOEHJhpqzi04gBuZPCc/i8ECYDQiLdCTg3QdZ3h1D1o0f9HIprXXp00L
	 HRt/FkJyXj3UA==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost106.wmail.worksmobile.com with ESMTP id RAt8vlcWT3GCtO5mB0g5wA
  for <linux-kernel@vger.kernel.org>;
  Wed, 16 Dec 2026 02:12:18 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797387138; bh=7u/+L4sZD2PH73oDy630S3Zg3r4xB1WOThfCHdLr6HY=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=W1L6jqncubx1dK1QPUOvf7RSlvY51LF/HvYMmK5c/0P25VlgzOgGxhVf0VsAi1FJ3
	 TNUMj7/yU/o6Q8n5lYwoskgYR9ThYrOAHM5JMSzGsnlQwnOo2yTZsC5FoQLBb6scqq
	 m6jczphOloihmvGlHKNjHhdlzfUz3cKvo/CgWi5BiqK8sYlKsGRcL2/46QfQUnG75h
	 ijn1HjnCCE/oW/AjD+egH0BUAgPBp6EbfwErpM3r/etDYP0xmpEQ1K1zsAEVbPu7hM
	 Hizok2UIMZkMGDTyjbP/9DFwI3x9822T5ikxN/Z2H8GMczsD8Y/YaBVZbmm5yc3yRF
	 0jIKMAbHYxTbQ==
X-Session-ID: 2kjpxMSbRRyTwS7RLv2K+g
X-Works-Send-Opt: wXYXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAiYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: gdb9KqblFqJZ+HmXKqbd+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id 2kjpxMSbRRyTwS7RLv2K+g
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Wed, 16 Dec 2026 02:12:17 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Jan Kara <jack@suse.cz>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] udf: fix extent insertion error handling
Date: Wed, 16 Dec 2026 11:12:15 +0900
Message-ID: <179738695259.345079.1648717225738042228@skku.edu>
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

Make extent insertion reserve its slot before it changes the existing
extent list, then release a block allocated by inode_getblk() when the
extent update fails without changing the list.

Changes in v3:
- Reorder the series: freeing the new block is only safe once a failed
  insertion leaves the extent list untouched.
- 1/2: Remember the last extent while walking to the end of the list. The
  walk can end by following a pointer to an empty indirect block, which
  truncation leaves behind, and v2 then linked that block to itself and
  dropped the last extent (Sashiko).
- 1/2: Cast etype to u32 before shifting it into the extent length
  (Sashiko).
- 2/2: Free the block only if udf_update_extents() failed before changing
  the extent list. After a partial update the block may already be
  recorded, and udf_write_failed() would then free it a second time
  (Sashiko).

Changes in v2:
- Split the inode_getblk() error handling into a separate patch.
- Free a newly allocated block on every extent update error.
- Reserve space by appending the last extent, then walk from the insertion
  point and shift each extent once.

Based on linux-fs for_next (abbda5f6ed81). Tested with the original
ENOSPC case, which no longer warns in udf_truncate_extents() and leaves
the block free, with an insertion in front of an empty indirect block and
with a second insertion failing after the new block was recorded. Random
sparse writes and truncates read back correctly after a remount, and
mkudffs and other sample UDF images still mount, read and write.

v2: https://lore.kernel.org/all/179667007695.285824.9843629107973857081@skku.edu/
Review of v2: https://lore.kernel.org/all/5qpwcbdblcdjnjqwc3cjgsdns4t6j6jhliq6mttf3pjq2rvktz@nvebjod2ebcd/
Sashiko review of v2: https://sashiko.dev/#/patchset/179667007695.285824.9843629107973857081@skku.edu
v1: https://lore.kernel.org/all/179614474316.1073625.8098996749392452258@skku.edu/
Review of v1: https://lore.kernel.org/all/jki3ff3wuffczgpu4tk5pj6pebcjlhjx6sihmbb222zkf7k7jq@ody5rjswjkj5/

This issue was found by an LLM-guided test generator used in our research prototype.

Kyuwon Cho (2):
  udf: reserve an extent slot before insertion
  udf: free allocated block on extent update failure

 fs/udf/inode.c | 67 ++++++++++++++++++++++++++++++++++++++++----------
 1 file changed, 54 insertions(+), 13 deletions(-)


base-commit: abbda5f6ed818452dbee0b069474816ec8b90581
-- 
2.43.0

