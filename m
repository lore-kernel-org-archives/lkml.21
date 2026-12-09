Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796845205;
	b=CF9Nu0QVDp5Dy4le3dofDO4iInhdcdyIWX1nIFi4tR3gXowQHasiTihwosoZkava1WVh
	 IKniu/Rbb3ILI00aOBljH32212Yw4NgDTJhDeOUp3pduFsbE8uzSrtTYBem9KwssVrBTy
	 xzf/rvG6J8DhO3533V8oX/mfi838GLuJj7mV1aLxwISnkrJoBsAlGSjIX6FrdIzhXNOZz
	 hVeBL+KJLtG7DyAjKfIFDQqcD6S11kUVD4ToSj/tDebBnG4ChlIpXCDHJ9iCq6soHyBvh
	 O/YcbLUCNxrfUf5C7UHF9huZ6op53vEa+NMLQr5X2PeVs9F5tuYVZiQ91pMF1Vxa4DA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845205;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=0j0JR82TSV/Pgl0DSBvIt4y+m/5HZhdmVhO6pxkbg3A=;
	b=2Q6OEGecLu6IkVi+D6SugNlp5esVpxDXHFuCFQ39ygZwtCzb/Rv6dBSHrUFGvDZpEt2T
	 yn1dm9HkhvR9ypQHkLw3gbj+z9B8zDblCCwfBsMu8mcirx8FZNv3ZvdpDXdCaYnjDddnD
	 QTkI4Rnd0oiTgS1dFun5q2ZJO/0mhOQYSVLXtyEoAFXizSqEmEu41QAumlOkKMRJbtBOZ
	 95ANP9KnbsuOXY56KjWX7r7Uz3N7bOR5PqYIRqw9e3fGzX1ZVjIKiT8t/Lq89AuNTUOmB
	 AqhSZMj7pS8qQ+OS9K1dJLAB9UVQYSr62Rh6uNVCvAUYors3cmdxnzSUiP3qh+ykB8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/1NKHGp";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B07606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/1NKHGp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796845205;
	b=N9GEE3fyXDBUPYaydPAXrdDq/V/tUwaP3ynUpt5d8zA/Hf2NQ9WjZXsyHILWNdKjKSgw
	 bHeZR66VQSdi5DFCJsgsBTwnpRHUfHcgWbDTnwZyUWe7HubcBch0BID5jK8ZfTKWHtEmz
	 MnTyRSL5m9lQG5Tbqv/HRb4sghQ9UgTViIb24T984lpeAO9uEtbh4uRcCrPhJzf/m2djR
	 YGjRVqw0x+QXLmC0a/tu4pSeir5M9L8G8BpDi9nK82WWbT0oM+8AoQPpikbGrQFzbrrKi
	 g73wWOuD+7rPDJRWVjEke98ctWVsZsqfC45qz+rZPauyWNxyYuB9WuxSU0IQylUO0RA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796845205;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0j0JR82TSV/Pgl0DSBvIt4y+m/5HZhdmVhO6pxkbg3A=;
	b=J+V7wreXFx+7MMjbZGeZYDY5cov7HopOuT02wheuRGHchmIRourJn02nWS5V+9Q14x/8
	 0frrGRvFZRHwSv3kBpbpG9jDEFrqp/HVLZS4fpelql9FCtnhBX1R570EB76C1DnIYqdBu
	 DQp7yPQAcmgbvc6OGIpzh2O/hAWbqQ+whyxphayRRtqxCW++A+RxwZkFCItY0A0qOHa02
	 /5RFWC4cnHTlRei27nxGopnQr/+t1qbdHuZCxYUsLsEPTdEIVMGviio3E0Eh956YcKXLm
	 esODPhzgtORdK/ULPIQSjbkuzBkSGB9lkrAbtW2oLjxp6b+FJ6ynMzd6E/6a6uv/8/w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DF4DA1F00936;
	Wed,  9 Dec 2026 19:40:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845205;
	bh=0j0JR82TSV/Pgl0DSBvIt4y+m/5HZhdmVhO6pxkbg3A=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=F/1NKHGp967nht+M6UmHxeySztQOsJfHtbgiiiB1S3Wu0JGeisgaQzbPNoMrfXB5t
	 U/ypt1Kx5g9MoxBolpN1JRpaD9WfnmJVv5F3oVRVyAIz+/DA9hd4eJkP6khHsZojww
	 Dwb7lnCdlemHlthNfdFDwOk2mnO0wdP6zD9g5E/8Ne8bC0emd9mz4xHbvlyjxJVwei
	 YEs7sYlrzAAUiq9fDy4oxmIoLaZya6n+kONGNN7JW60kGdVZzHqOgyY6nIiYmnu4LF
	 oVwcz/BbZZW3NuZV7VF8DdhwzFteoIxoS1Cg7W/MnVDlfMLKt48ZE/8UYLq0nTawIo
	 nyyAf5igRQ0NA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 61EB151B47;
	Wed,  9 Dec 2026 19:40:04 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 19:40:03 +0000
Subject: [PATCH RFC] accel/amdxdna: Require CAP_SYS_NICE for real-time
 hardware contexts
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
Message-Id: <20261209-amdxdna-rt-prio-v1-1-0771c08130a3@gmail.com>
X-B4-Tracking: v=1; b=H4sIAJKuGWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNL3cTclIqUvETdohLdgqLMfF0D4yQDg2TLxEQTk2QloK6CotS0zAq
 widFKQW7OSrEQweLSpKzU5BKQWUq1tQCxH2vkeAAAAA==
X-Change-ID: 20261209-amdxdna-rt-prio-03b00c9aa44c
To: lizhi.hou@amd.com, mamin506@gmail.com, ogabbay@kernel.org
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 superm1@kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796845203; l=3192;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=grxoAgnxfy0mvl0jj4O9l7mQiKvuIekIrHJQgfRZYNs=;
 b=jZUK0sHpH2lD4YDCUaj+PkAYl7ZOFgmIPuJjVq/TDjg9hog2Og1KGvo/p773tpTNr8ujuZ40B
 sSzTaqabRX0Bj4x33oyyBtsqjkUM22iCipZVZfjxSsni5HPQB1mSSFr
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

amdxdna_drm_create_hwctx_ioctl() copies the QoS settings, including the
priority, from the caller and uses them as they are:

	if (copy_from_user(&hwctx->qos, u64_to_user_ptr(args->qos_p),
			   sizeof(hwctx->qos))) {

On AIE2 firmware with the AIE2_PREEMPT feature, the priority mapping
introduced by commit 332070795bd9 ("accel/amdxdna: Enable hardware
context priority") translates AMDXDNA_QOS_REALTIME_PRIORITY to
PRIORITY_REALTIME. AIE4 maps the same request to
AIE4_CONTEXT_PRIORITY_BAND_REAL_TIME.

Neither path requires an additional privilege check, so an
unprivileged caller with access to the accel node can request the
firmware's real-time scheduling class.

GPU drivers keep elevated scheduling priorities for privileged users,
for example commit 5f7762042f8a ("drm/panthor: Restrict high
priorities on group_create") requires CAP_SYS_NICE or DRM master. An
accel node has no DRM master, so require CAP_SYS_NICE for real-time
contexts and return -EPERM otherwise. AMDXDNA_QOS_HIGH_PRIORITY is
what AIE2 uses when no priority is given, so it is left alone.

Found with a static analysis tool and checked by hand.

Fixes: 332070795bd9 ("accel/amdxdna: Enable hardware context priority")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
This is an RFC because I can't tell from the driver how the firmware
schedules real-time contexts against the others, and because it is a
policy choice:

- The check applies to the requested priority on all devices. It also
  rejects explicit REALTIME requests on AIE2 firmware without
  AIE2_PREEMPT, where those requests used to fall back to HIGH.
- I only restricted REALTIME. On AIE4, HIGH maps to the focus band,
  which is above the default NORMAL; if that should need CAP_SYS_NICE
  too, I can add it.

The missing privilege check for AIE4 REALTIME contexts was also raised
during review of the firmware 6.0 support patch:
https://lore.kernel.org/all/sashiko-outbox-166174@kernel.org/

Found by code inspection; compile tested only (W=1, sparse), not tested
on hardware.
---
 drivers/accel/amdxdna/amdxdna_ctx.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/accel/amdxdna/amdxdna_ctx.c b/drivers/accel/amdxdna/amdxdna_ctx.c
index 341392139bab..97ef6f2a4f32 100644
--- a/drivers/accel/amdxdna/amdxdna_ctx.c
+++ b/drivers/accel/amdxdna/amdxdna_ctx.c
@@ -11,6 +11,7 @@
 #include <drm/drm_gem_shmem_helper.h>
 #include <drm/drm_print.h>
 #include <drm/gpu_scheduler.h>
+#include <linux/capability.h>
 #include <linux/xarray.h>
 #include <trace/events/amdxdna.h>
 
@@ -246,6 +247,14 @@ int amdxdna_drm_create_hwctx_ioctl(struct drm_device *dev, void *data, struct dr
 		return -EFAULT;
 	}
 
+	/* Reserve real-time priority for privileged callers */
+	if (hwctx->qos.priority == AMDXDNA_QOS_REALTIME_PRIORITY &&
+	    !capable(CAP_SYS_NICE)) {
+		XDNA_DBG(xdna, "Real-time priority needs CAP_SYS_NICE");
+		kfree(hwctx);
+		return -EPERM;
+	}
+
 	hwctx->client = client;
 	hwctx->fw_ctx_id = -1;
 	hwctx->num_tiles = args->num_tiles;




