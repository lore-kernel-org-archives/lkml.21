Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267959;
	b=U3YV0Qk+2xZ49QboX1NZbR13yLqTJrLuF2BV3OdaptmgmJ9FU5FspsdubQgeKsciagOt
	 LZAZsnH2W5RAACkUHw8j9AUyvy37XFv75Xd1ltT0YKP4JPx+gpsNEzf2Ku+p2yw9xO+zl
	 rQSBcz/OVbBan0+M5TNzHsnbD+Q6rt758kp04MXV+YOfDWYK2jsW+JzEUmadoFINyH4Cf
	 52BEgPPMuzuhwsqDOtXCSc/6f1lGymQxSYrG16CesC3ObcdO6tdv1DSCyHc2UYyxuIjzM
	 NmBNyWWKvJAjHBQwsAbds35Wdl71T4Tu46FUw438l9Kk8GYZx8KD5sJZTD1o98LW+KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=L8qpVQ47IGAF9TZ6ydchwCVyS0QDcVNodQ/iXQvrlVA=;
	b=dd0ba39w0rzrv4wH8GoaSmvDRqOTATKI6A/jVwMNTQz//CPdnyGH9AqtwDFWQx5eNM1P
	 nlpjLSAeiFJsPrJQnL2xiQNXLq0REotGjWd126ybnOmh7WnvYsxuMWbMeRTDquKb1UKSm
	 mKBf1y+kEzFqli5H8VRtov9bjkpOPByr77TqQZZIFbzbEiAz/viqSUgap8SJ9TwQyxQ8C
	 J77rI3fhQBQIhERg8F8mPsumY3X3mAvNbNbmyGiCjOTQgO9PLsgVZ4EyVsbGTVgHQUSMk
	 MSy7z3Icmc7B7sgfDw3tdFshdCtXG4bWN8iDmOB9Te5vLIq/f3Xx5raUcmXy7G8+N1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z9kZl4z7;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A74606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66A74606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z9kZl4z7
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4e2fcc300so35717817b3.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:05:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267958; x=1797872758; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L8qpVQ47IGAF9TZ6ydchwCVyS0QDcVNodQ/iXQvrlVA=;
        b=Z9kZl4z7uWg6BGDMfmVhdZEmWaVsrpMH07AnuLzoA6V+W7gjVZZmkImXlsQC+b6IiR
         wZyIvd2YactQcjnYKYpmrucneSsfFr0dw8RbVmp8ouSbmV7/YnWgM7bwNgZqafgzo/O8
         hEpYwGAahF5hLMcJYM5KVH+SIM4PL/mCl1lFZBD7oRqt3yJOqRE6UJuNkXhVKE3uW826
         D7KxmV1Ia4KKvoI81lcJ89VVjnm4hCCj6aEPgfg0zOoAx4XzCh7c8UZ/92Tq4PgS3m18
         0K6+MUvI4W8TBcwdj6ly728nBNFT65N5bSHfY/QEgHBmCug9O5rL9q2K9qKAK9v4bab3
         r4LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267958; x=1797872758;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L8qpVQ47IGAF9TZ6ydchwCVyS0QDcVNodQ/iXQvrlVA=;
        b=BuUaomDrGlBV4G+hhwfvpWINOWzuhFvu8/L/CDtFkY31+TPXJ7vMZUlbQklmtp60Zw
         ho13QuBgF3nwkYD1i2yaSgjIkmTQ7kQCCME/gPvlJ3OMBu+Zz+FH9APLteK+u9Oh6nu0
         XOuKYMh+LTMsn9/LK+6FDA61jDZdfdLxLPfT14wsdfXdoRF8BiOvUl5zURMV3aYqG6rL
         X4oNsumJQ5/4YNZVha2YLdzjOM9Q1psDepPTqv8B+c3rFyKQgA0/c3z0Z2IPm4FPMBD1
         iI4cusAsITcwgLE2XXAJNzVwdDrXogiyy94WtLHtD0RrF5zSDtjlps2YEjccR3szBdHV
         POzQ==
X-Forwarded-Encrypted: i=1; AL+hErHVqgLOJZi5wTqb/NQTpJKdn3RmZcYNN0FRe+afKOtjF6UwoJ8QeRCpKMdrXrzHng2/7rbySpFcLdJw0so=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYHYKYo68LmWMKHaTYoNYo2uLdbEbIucSfG86t0aHMuimnEVR/
	DHyc7RNCVCfRFKsnCYKaYexgQYhYRZT8viKeG6SeueyKCnZPegZjpu57
X-Gm-Gg: AZFdTZdknaQG+rV7X0fPS4j/BKhEdqoIhH7wLzJg3S+th41ShVCPL8J5/qKWhpu++4M
	O7yDxO0Irhgae6C2MLFbKXtphUI5HY0nemx6VuBfOxB0wEbx4sIUNzFiZCf2xOGG01TfOInrgTN
	vlHR6CXVga+wihTWvvmQfskXYbdm3FN5Rp7YQV9GPgCh31KXnkpMHwf0lkbSVFpaiWvXNleAoNR
	Dp4tQwdvXXuUY7GTmB1Vd+eF5LWx77KVXbX5dkXcztcSLdi3+MdKGh9NLuWWnX1h9m8mzBIMeVl
	+nKACfr501tBcmah0V1axBvftC0DPZkpODFxBYSSxG+D2r7Mnlo3e9xU11BdGFptJj1QZ/RYYA4
	Wu1DYj2mHNo7P4xLWEcqcyVQpfnJHpt4k8VtD/QFRNMc4uF1fjsVAXQqDtEQllMdzPUtTlaO5j3
	3DMB4W5+D6rZ/nhLIjAJixomzzHH6myqQ1xw1jX9tepXCGvaGVzEymtQnPBDbLJfEpvKST5BceV
	5xqi88kj+4sHBtDXSNiPRR1HK3K0eF5TdXBZUf/+aTV3+WEHRdP7OwWmJ3EZIW8/eoVeKLMWJth
	EwyEkPR6qb8P5tbjbRqmfz/FLcBHEHnRRvIziO9NiLPl4cQzIvlKiduRQmh3Q6l8UfPtYVIkhM4
	G91SLN/lzy2+9cz5qCK9f0jvIqCRjReWtM0TcZC4uyA==
X-Received: by 2002:a05:690c:348a:b0:8b1:86ae:9006 with SMTP id 00721157ae682-8b777669c60mr26089697b3.89.1797267958220;
        Mon, 14 Dec 2026 09:05:58 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b84112dsm27659887b3.30.2026.12.14.09.05.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:05:56 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 12:05:47 -0500
Subject: [PATCH v4 3/3] drm/amdgpu: don't unmap legacy queues through MES
 during reset
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-amdgpu-devcoredump-fixes-v4-3-e9f6e2f55a06@gmail.com>
References: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3455; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=pfZRfAettA33ONv5ZeuyVZh+7FvBegFRYpbd88Psdss=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVFF+6hHUInlI8WSyYuejWhzbrAhUxpcyNwt7OVwQ7e
 b8mC57q+MjCIMbFMFNMkSVuvSLLrLYdS31OS/+CmcPKBDJEWqSBAQhYGPhyE/NKjXSM9Ey1DfUM
 gQwdo3iInB6DRmZxcWlqkW5aQZFDXn5JYklmfl6xXn5Bal5BeoFeWmZaSUZGflFxKtAIvbzUElN
 XRzcjQwMTS0cLMycLR1MTZ2cnQyc3R0dnVycjS3MTA2dLRxNXS3MGLk4BmGvWdzMyrFaN9pqUfj
 9i3f4przdtePeOOblOMeyH/eQDntoe3urMBowMC2cfMiqX2JtzibnF3Z+tY6VekUvvBvUzq+ZMc
 /rxYlsMNwA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Commit f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue") added a
MES branch to amdgpu_gfx_disable_kcq() and amdgpu_gfx_disable_kgq()
that unmaps the legacy queues through MES and returns before the KIQ
path, bypassing its check that skips the unmap after a job hang. That
check later became amdgpu_in_reset(), in commit 7b1ebbe856fc
("drm/amdgpu: Avoid kcq disable during reset") for
amdgpu_gfx_disable_kcq() and in commit 11815bb0e309 ("drm/amdgpu:
partially revert "reduce reset time"") for amdgpu_gfx_disable_kgq(),
since the reset tears down and rebuilds the queues anyway. The MES
branch never got a check at all.

When MES is hung, each of those unmap requests waits out the MES
submission timeout of about 2.1 seconds before failing, and the
failure is ignored, so recovery stalls for that long per queue for
nothing.

Skip the MES unmap during reset as well, matching the KIQ path.

With amdgpu_user_queue=2, gfx_v11_0_cp_resume() maps a gfx ring for a
moment to set up the clear state, then unmaps it again so that its HQD
is free for user queues. That runs after a reset too, when MES is back
up, and has to happen then as well, so do it through MES directly, which
gfx11 always uses.

Fixes: f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue")
Suggested-by: Jatin Kataria <jkataria@netflix.com>
Acked-by: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c | 8 ++++++++
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c  | 8 +++++++-
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index c5a2dcff5058..0e9456b57577 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
@@ -586,6 +586,10 @@ int amdgpu_gfx_disable_kcq(struct amdgpu_device *adev, int xcc_id)
 	int j;
 
 	if (adev->enable_mes) {
+		/* As below for KIQ: the reset tears down and rebuilds the queues. */
+		if (amdgpu_in_reset(adev))
+			return 0;
+
 		for (i = 0; i < adev->gfx.num_compute_rings; i++) {
 			j = i + xcc_id * adev->gfx.num_compute_rings;
 			amdgpu_mes_unmap_legacy_queue(adev,
@@ -636,6 +640,10 @@ int amdgpu_gfx_disable_kgq(struct amdgpu_device *adev, int xcc_id)
 	int j;
 
 	if (adev->enable_mes) {
+		/* As below for KIQ: the reset tears down and rebuilds the queues. */
+		if (amdgpu_in_reset(adev))
+			return 0;
+
 		if (amdgpu_gfx_is_master_xcc(adev, xcc_id)) {
 			for (i = 0; i < adev->gfx.num_gfx_rings; i++) {
 				j = i + xcc_id * adev->gfx.num_gfx_rings;
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index 570f0f3a2ea5..b2b291bab14b 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -4661,7 +4661,13 @@ static int gfx_v11_0_cp_resume(struct amdgpu_device *adev)
 			if (r)
 				return r;
 		}
-		amdgpu_gfx_disable_kgq(adev, 0);
+		/*
+		 * amdgpu_gfx_disable_kgq() skips the MES unmap during a reset,
+		 * but this also runs after the reset, when MES is back up, and
+		 * the HQD belongs to the user queues.
+		 */
+		amdgpu_mes_unmap_legacy_queue(adev, &adev->gfx.gfx_ring[0],
+					      PREEMPT_QUEUES, 0, 0, 0);
 	} else {
 		for (i = 0; i < adev->gfx.num_gfx_rings; i++) {
 			ring = &adev->gfx.gfx_ring[i];

-- 
2.56.1

