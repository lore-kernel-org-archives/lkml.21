Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326015;
	b=LS26C4jbNBLVnwyF9jA/SFMGJAGXz3s6OVXYaz4pKvWDVJE+VhYxA+LcZKaUlPWgBrs3
	 8VBasuSVUuYzOipCpS2B6vmkUt7mIalfUFpdsIXNPk2Z9EgdigJ4yfqwe2FoAr24INPzr
	 bJ26LD1hNqXhCvir6/MFkzgzTP4qBKUdfNHuo1kuIGY/4Ba5hr6huLxPkeu/3l9KgbHEd
	 POKzoYiD1cszw3ayVnMPRjAeLOuLz4Zp5ucps6z3Kgu4UF5JhgVyb/0LtTG0BxjbYo8Bx
	 m28JsONI0jkrLUk0mvTCTGQyp7q+6nGC0sbq4C2IfKlok9bAqervyPadG4wHoAlduQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326015;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=0m62Cz7mOtG3g969yrV59pfE8zG2a8ramytkaO5Kr/o=;
	b=PHrFguN0GufPMgW5LGSu6WVp3b9eplpWiiowZh4xJtoHi+lm4xn6jVNE2aS8HTttAioq
	 rArPuX629rwjMbpKFmm40CJS22Fio5RCvKjKk/NuLkwlo4UNnS5hdrOP+cPIBZgM9KrJU
	 qedC6hy+inyQhBGtY26GqqFf5ftZEymuK8VDEqPfUHRik32hST6DYTq9azETt8xzucaQf
	 VpLkFQYjmI+h1WSxBDdG2yAjcIBV72sqFNmF6zZbPhRWMqbm6bwy6GUQ0c2YJtjR/DOp1
	 iAmrxxBXhk1CeP6x8/RkvWIXmHkWp1rPdjs6sYDfTrpiD0TDdtUFDlyRe+Xcuevw1/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=nSNFEGEX;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=rY8bryPQ;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C57F0606A32F;
	Tue, 15 Dec 2026 09:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C57F0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=nSNFEGEX;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=rY8bryPQ
Date: Tue, 15 Dec 2026 09:13:28 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797326008;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0m62Cz7mOtG3g969yrV59pfE8zG2a8ramytkaO5Kr/o=;
	b=nSNFEGEXJZEDcA6bSgm4++XWnklDmjZJOP4fVhnLIAfCb6bqxQT4slqOQZ5RChrBZqj8xb
	iFMlJ+20mqADQK3lOzQVzltDUqiEe8gWQ7ZQ6rlc+fgJHr9xLowqjd8R0DZS3ek221U/Wx
	kmWrUcvNzz/1jUxKYQjBqxbENklKhI2US4z6gXf0WeKeZruWjhwegtQc/HtNdW3wrAuylI
	r2LZB7n6FlQKRvyunQbYPGem308FaMrdLo4HVMkD62b+v9202p0UqCSV4z70Gz3TZca2Cl
	aVlWTArXDGAlptkPUS/MV/pFLdDwkplSAMBien/VDRXzMBfqpWFJbxgObnM6jg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797326008;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0m62Cz7mOtG3g969yrV59pfE8zG2a8ramytkaO5Kr/o=;
	b=rY8bryPQpsReqd4aejGEx40126+jsgVp7DE76eXet1GXFDARMwKUVJrHyPFW27HlGfsGu1
	Y+A9JkC2wYFpcfCQ==
From: "tip-bot2 for Thaumy Cheng" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/urgent] perf/core: Preserve the hardware index field for
 missing branch stacks
Cc: Thaumy Cheng <thaumy.love@gmail.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261214030749.1724864-1-thaumy.love@gmail.com>
References: <20261214030749.1724864-1-thaumy.love@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179732600838.3375513.4978701582161414453.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/urgent branch of tip:

Commit-ID:     1220be88f8ec5a78ecc7367bbee4be82b76fa066
Gitweb:        https://git.kernel.org/tip/1220be88f8ec5a78ecc7367bbee4be82b76=
fa066
Author:        Thaumy Cheng <thaumy.love@gmail.com>
AuthorDate:    Mon, 14 Dec 2026 11:07:49 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Tue, 15 Dec 2026 09:09:02 +01:00

perf/core: Preserve the hardware index field for missing branch stacks

PERF_SAMPLE_BRANCH_HW_INDEX selects a branch-stack layout containing a
hardware index after nr, including when nr is zero. The generic fallback
for a missing branch stack currently emits only nr, unlike the non-NULL
stack path and the layout expected by perf's sample parser.

Emit an unknown hardware index (-1ULL) when the field is requested and
account for it when preparing the sample. Events without HW_INDEX and
samples with a supplied branch stack retain their existing layout.

This makes the fallback consistent with the ABI; no reproducer for reaching
this fallback with HW_INDEX enabled is claimed here.

Fixes: bbfd5e4fab63 ("perf/core: Add new branch sample type for HW index of r=
aw branch records")
Signed-off-by: Thaumy Cheng <thaumy.love@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261214030749.1724864-1-thaumy.love@gmail.com
---
 kernel/events/core.c |  9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 0b015a8..14ac87e 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -8546,11 +8546,16 @@ void perf_output_sample(struct perf_output_handle *ha=
ndle,
 				perf_output_copy(handle, data->br_stack_cntr, size);
 			}
 		} else {
+			u64 nr =3D 0;
+			u64 hw_idx =3D -1ULL;
+
 			/*
 			 * we always store at least the value of nr
 			 */
-			u64 nr =3D 0;
 			perf_output_put(handle, nr);
+
+			if (branch_sample_hw_index(event))
+				perf_output_put(handle, hw_idx);
 		}
 	}
=20
@@ -8884,6 +8889,8 @@ void perf_prepare_sample(struct perf_sample_data *data,
 	if (filtered_sample_type & PERF_SAMPLE_BRANCH_STACK) {
 		data->br_stack =3D NULL;
 		data->dyn_size +=3D sizeof(u64);
+		if (branch_sample_hw_index(event))
+			data->dyn_size +=3D sizeof(u64);
 		data->sample_flags |=3D PERF_SAMPLE_BRANCH_STACK;
 	}
=20
