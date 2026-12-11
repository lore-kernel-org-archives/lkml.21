Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013370;
	b=5KWT5wpYsWqP7smJ7I1muZGTwhi/7vjutN63NIYSr12XFU7IPdeXcRq85jBZy25bcC+2
	 NSfjk/vgBswL7tTmQfqSRgvlsB8/tK937cKm/Xjjdyk7LdkkIUVsMLUuMx11Di3c/Ds01
	 fdS9QyvwBAsqZyoTLm1nbu4XLB5/ogbpFCXMdR6NWIr/0K2557JBsg6kxK39OjeQml88U
	 LORGl3EpMDi+vG+bYeEQ2xfzepRpgnwzM80JRrVXuoHZf4rfFw8UFf7BCevYM6LUa/8qJ
	 xmfwhPkhnPUAQ4nAzAEjWTbeWH5FfnIY0DD5TSvUStmX/JywyG7Y8bowl/ARRLwj5qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=uCdvyckXulzNaJtXwZ+OpIpwvCEsre9WBMKXx3fHfOg=;
	b=roDCRVrGRus4Nx/uxpT22I92C/5rPuKu1NaeDnrbsnTxWDyO+H7WN+6yRsao3U1Uw5mt
	 VDjZx3xVInLh3hFqWpLvIkAhWeU6Yso6I/lS/KwhoMlb770pxpnN34paivzbL0gJk7Kjg
	 tLTG4g5mQt1PbNQmGWGL7LYQ5U3a7SmWsD8a5X0afV1S24GBDojAPzCMsJ7/ElQQa1JYs
	 PBSMt/vbADn1KUlsOOG0uQ1Jr+4h7riEvfe0AlAbRtSXyYE+OQDpK5RX2k/RyYxBjyP6x
	 W+BOFClWH8Tk8vGDOSTzZC3Jfb8YdWIO/+/IfI1wLppT4l40MEYpfJRbXwEkxcm4vwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BU5KZWbs;
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8655B60A5BC5
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8655B60A5BC5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BU5KZWbs
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-45ecb9dd589so574657fac.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013368; x=1797618168; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uCdvyckXulzNaJtXwZ+OpIpwvCEsre9WBMKXx3fHfOg=;
        b=BU5KZWbs4nMY3QkIM3E6TRnSI+JTVvLEO/Fdc+2oJNGe3PfFuxSZighEtGlsvWGAIC
         9UVivN84BtxICs9tU0kVFth+slIQ77XFtkFiGQcYUFVy/Xu1K16+E/Yd48X1ft9YfqAq
         TdUqwx2mwCeP2RA1hORlB2gR5GmiZz6d+ft63ZlC5RnirY1FMx6HjlnZohutq8nJZPdC
         s5sCYOlBtQHbkJRmUGtIR8nIwDC9aNd61PsH8Ix9op5STJlIu5902BD+tTF95mOpcc3/
         sOPtXj2dZ0xXHeN8nKIYeUNpxCeH0S8wh4kCfXgoeuQAtSpkPfmoJ/3O7/7gqAcgUlQ5
         lemA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013368; x=1797618168;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uCdvyckXulzNaJtXwZ+OpIpwvCEsre9WBMKXx3fHfOg=;
        b=jMAI0kcfBuof2yBhITb+/Y2hseeDzZDJdDbqs1SiI1a4ceXCggBG5C6At35Cgz+R1X
         b+I6MHTOTVMnNapdmBwXROuieSqgdR9KVg7+LAvNh9Nz/tw2IwVyee4N1QH7r2qKRVwn
         ISl+WE/qAb7tkuFTIfK1kMZpQGvtTPyYCQSQNajs4bUFq9Cl2bfsddg8nN2t5Q1gY3Zu
         4+fNBHwr0PNbhNmlOM1xeaTXVBO7zd4b/swrAE//1JJmgrz1/w5GufUhS/RcRMau3OIX
         K+tp9v1hPAJRGgkGH1siA9FLV/k/oQyLiejS+IM4TYlMI25sWGCBokxVXcXZL4830t24
         tIQg==
X-Forwarded-Encrypted: i=1; AL+hErFYw9vAAdDm0UU8ak0I5fQg3FZ2lK/psnCzCGHPzvjFOudYZ6OWv/qJxJBu7aRgYncVxVoBFmig6Wkh95U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3288GmZJgzuSvR3UKag235W+3JgjniDmMxSWeCB13AH/zptvo
	stWouiq3E/oGF1/rFzj9DegQWojD2f3GU2m/L1Jvay6VX57SHgMTrjXa80voxk7PKHHKaCfhSl2
	00DmmItOoqYGhERts7J1IBmLydw==
X-Received: from jagi16-n2.prod.google.com ([2002:a05:6639:50:20b0:624:4bba:8ade])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:f07:b0:57f:daa:9b70 with SMTP id 5614622812f47-57fc62bc0c5mr4102304b6e.26.1797013368337;
 Fri, 11 Dec 2026 10:22:48 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:16 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-10-coltonlewis@google.com>
Subject: [PATCH v11 09/31] perf: arm_pmuv3: Allocate counter indices from high
 to low
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

MDCR_EL2.HPMN assigns low-index general-purpose counters (0..HPMN-1) to
the guest and high-index counters (HPMN..N-1) to the host. Allocate host
event counters from high index to low index to minimize collisions with
guest counter partitions and avoid rescheduling host perf events on vCPU
load when enough upper counters are free.

When allocating a 64-bit chained pair (even counter idx - 1 paired with
odd counter idx), verify that both idx and idx - 1 are present in
cpuc->cntr_mask so an odd HPMN boundary cannot allocate a guest-owned
even counter as the lower half of a host chained event.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 drivers/perf/arm_pmuv3.c | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 9ce915754b0a5..667ce27d2347c 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -957,10 +957,12 @@ static int armv8pmu_get_single_idx(struct pmu_hw_events *cpuc)
 {
 	int idx;
 
-	for_each_set_bit(idx, cpuc->cntr_mask, ARMV8_PMU_MAX_GENERAL_COUNTERS) {
-		if (!test_and_set_bit(idx, cpuc->used_mask))
+	for (idx = ARMV8_PMU_MAX_GENERAL_COUNTERS - 1; idx >= 0; idx--) {
+		if (test_bit(idx, cpuc->cntr_mask) &&
+		    !test_and_set_bit(idx, cpuc->used_mask))
 			return idx;
 	}
+
 	return -EAGAIN;
 }
 
@@ -972,17 +974,22 @@ static int armv8pmu_get_chain_idx(struct pmu_hw_events *cpuc)
 	 * Chaining requires two consecutive event counters, where
 	 * the lower idx must be even.
 	 */
-	for_each_set_bit(idx, cpuc->cntr_mask, ARMV8_PMU_MAX_GENERAL_COUNTERS) {
+	for (idx = ARMV8_PMU_MAX_GENERAL_COUNTERS - 1; idx >= 0; idx--) {
 		if (!(idx & 0x1))
 			continue;
-		if (!test_and_set_bit(idx, cpuc->used_mask)) {
-			/* Check if the preceding even counter is available */
-			if (!test_and_set_bit(idx - 1, cpuc->used_mask))
-				return idx;
-			/* Release the Odd counter */
-			clear_bit(idx, cpuc->used_mask);
+
+		if (test_bit(idx, cpuc->cntr_mask) &&
+		    test_bit(idx - 1, cpuc->cntr_mask)) {
+			if (!test_and_set_bit(idx, cpuc->used_mask)) {
+				/* Check if the preceding even counter is available */
+				if (!test_and_set_bit(idx - 1, cpuc->used_mask))
+					return idx;
+				/* Release the Odd counter */
+				clear_bit(idx, cpuc->used_mask);
+			}
 		}
 	}
+
 	return -EAGAIN;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

