Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796475347;
	b=ukpKL87O9rySMzc0hYT7yviwYFzOAYzxTNykuhxlv4RtibX14ZcGpNZhbaTi7HqqFbQU
	 bDpajoFW0tlyU++bzqUnZcoILy4DdQkrWxpyzjDt6LzYXRGe9MlOqkBLK33Jw5WFOg2Tb
	 z9VCOxfv5lGrOvNgjTvd64cMFNCxfOL31zXJWMnYQ0+MWN8SDKgsmOK2KdPF8sr6nOWLx
	 ilkIIwz+j+zHdsMiGRs/OzZ9uO8gSo/vtD8CbH5slH/JiHn/jMFlhMIChTEmOH10pYBIO
	 FTsV3YB7EV3nvReGFgGZQr7QuG+YUpe2sADP9nKpZC3T1jW06+ZsPNbNLV1Ow312tyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796475347;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NDDY4csKPLAhxUbcTtUNW4SZFS1MmMHrWvRDsKmoX98=;
	b=yB6Xpa45D+FCfjH+NjW4x7z14NO5YQeshqbew7nFMCm4er2mKppb+nxs2VfiTC1cYfBi
	 3ql6qnXo5ce/s9znTSb8jMfR8EwmUfVBOiWZig6Y08ujPd8DI9fguu8VuqTop/2ksZnkp
	 OHSBm9vqy2kXGQSe+EYHG1hHrvNVmh2AYnD20/mnUB/yDQnlhAgffuVqdqE4La5twSsTc
	 GV+pdzkcTdSG+Ws2mJB5hfeOSRZ5sVdAzUSyjXGrSM/4X6VKxrLWh1hOcsa3kNQyQkorT
	 zzOt1UmhsNIRIhsBQumkVKBJyQITqjCydgUaJSJqvhVK1300eWFDslzLtUp9xh9hjZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BgcloYrX;
	arc=none smtp.remote-ip=91.218.175.25
Received: from mta0.migadu.com (out-25.mta0.migadu.com [91.218.175.25])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F57606A332
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 12:55:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1F57606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BgcloYrX
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4dVd9/DmcA/Gm3shtObwg1npCcuQh5E1hb2eTHUX1EY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796475344; v=1; x=1797080144;
 b=BgcloYrXWLjcOmxnhgjO9Bd7BQOrOlYa+9zIngjde0DHk8cXzzxCdBOtcGU8rHSoHh1Zc40/
 FoSov/2ZYinkKjFGPEq6gLaG5YIqsAP91VA7F0grZXF/76cBc3mpotaDAyPjL7czEKIjb2bgvO+
 5H2qeESWluoU8VIuOCoq3CKQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dc1bf09b7f797c5d;
	Sat, 05 Dec 2026 12:55:44 +0000
X-Mizu-Trace-ID: dc1bf09b7f797c5d
X-Migadu-Flow: FLOW_OUT
From: Md Haris Iqbal <haris.iqbal@linux.dev>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Christoph Hellwig <hch@lst.de>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-doc@vger.kernel.org,
	Md Haris Iqbal <haris.iqbal@linux.dev>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH for-rc 3/3] block: copy BIO_ERROR_INJECTED to the split in bio_split()
Date: Sat,  5 Dec 2026 13:55:10 +0100
Message-ID: <20261205125510.29717-6-haris.iqbal@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205125510.29717-1-haris.iqbal@linux.dev>
References: <20261205125510.29717-1-haris.iqbal@linux.dev>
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

BIO_ERROR_INJECTED keeps a bio that was delayed by an error injection
rule from being evaluated again when it is resubmitted.  bio_split()
does not copy the flag to the split.  raid10_handle_discard() resubmits
the front split of an unaligned discard to the md device, so a discard
delayed by a rule on that device has its front part evaluated, and
possibly delayed, a second time.

Copy the flag in bio_split(), as is already done for
BIO_TRACE_COMPLETION.

Fixes: 6bd856cc9996 ("block: allow error injection rules to delay bios")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20261111215838.103356-1-haris.iqbal%40linux.dev?part=2
Signed-off-by: Md Haris Iqbal <haris.iqbal@linux.dev>
---
 block/bio.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/block/bio.c b/block/bio.c
index b0fcc69de653..0bf72f7b9f4d 100644
--- a/block/bio.c
+++ b/block/bio.c
@@ -1962,6 +1962,8 @@ struct bio *bio_split(struct bio *bio, int sectors,
 
 	if (bio_flagged(bio, BIO_TRACE_COMPLETION))
 		bio_set_flag(split, BIO_TRACE_COMPLETION);
+	if (bio_flagged(bio, BIO_ERROR_INJECTED))
+		bio_set_flag(split, BIO_ERROR_INJECTED);
 
 	return split;
 }
-- 
2.53.0

