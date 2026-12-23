Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013790;
	b=WqSFzanNc/kk1ZJEZgbZiPs8aOM6vEPg0dkrqJg+TI6bfIbGhnq8xGaErClFk/2tM4h+
	 xSRuH7s8jT3VWL8cZ4hEIXIF8jne2ei9rZttMjNR1OCljjHAonlSO+0V4dI1PmnLU2UII
	 gXuCf4PiRnzETa3fpB6SNRfEXmWGC9xWg9HMFVGBPhPNLje2dTsJf7BL4sS3Xqbe71Eug
	 l6tN+e2plXkm7SUeydJZSJ/TJ7cndZrrxRh68jP6XceF14DmLhjSxIMJXomT1qRw7Jme0
	 zFU9jmGHFDHP3LL11oaQw6rFwt+wHtb61iws+wV7cNVQu9ydA73E1MUtMHQUXv/K4Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013790;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=J9frp31y9tMyNW9UrRB94h96vcjS4hTiu2yZbsB1BXs=;
	b=KrnCBpubKuZaMbMJitlvf6/w2LBltLUrR4N1c4ju+3xQKhlTtm2bE5KXkPxiSGYGaug6
	 apu9NGDA8SKn+bnUrJD3AKcju0ITID5GCBz1cZHWFAWm/lISESLVf5ESygFc350P/eJ/N
	 T6UKfof6eWkWntk0eZlrZ/BzSyKrDIB5RFwjKBguL+7GyCDrk++wToGGQwSsdD3nZm0uF
	 lmRkC8e0ydhdHWWaTTYa+7ZokTW1CffHmEJcuHU/mkAo+8inAHIadI4w8TVpe2J53Wgj2
	 MkTX2DGYmTSSBdbpummL0aFJWZWzBfgboHHdgVShr2RadohTcrAWyBj4Ksb3ZIbX7xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cwooper.dev;
	spf=pass smtp.mailfrom=cwooper.dev;
	dkim=pass header.d=cwooper.dev header.i=@cwooper.dev header.a=rsa-sha256 header.s=key1 header.b=sY8xuyVs;
	arc=none smtp.remote-ip=95.215.58.187
Received: from mta1.migadu.com (out-187.mta1.migadu.com [95.215.58.187])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD18E606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD18E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cwooper.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cwooper.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cwooper.dev header.i=@cwooper.dev header.a=rsa-sha256 header.s=key1 header.b=sY8xuyVs
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vxPTyW9rmZ/c6RjE7HBAtDKq0o9/3r/GDng6mIKZ6SQ=;
 c=simple/simple; d=cwooper.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798013787; v=1; x=1798618587;
 b=sY8xuyVsa//B7pnSbkr7KADtQoxgquK39ixp6vVnPzAbGrlJYl5pvqVnc387l5cHWRIoXLs9
 Kmj20ceacuDgYQRUbk9QzeUjlXmRQz1D08fOOcyIhUjBFr8UjvjwALGKJUQ1UgbktRBiTY2/ZK0
 qE+O3LD/FgfK0/s8864xFfk3NowLCiMZYtuZxMPQdALJKnh6H5zFsn0neE5JfDOzWiJaWY+NVJU
 P9OR+31x4c/b7oBzw28hKXyiwi0Xa4d7VLdAW0Rc/RSmDfbCXg66EJH+Q2FleuxYr033GmRA376
 5HOuB6hGaTvEUppdQ0hmLEXkeB1NiI3DXU5sCdf1hhuLQ==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e10d9fc6f9064b7b;
	Wed, 23 Dec 2026 08:16:24 +0000
X-Mizu-Trace-ID: e10d9fc6f9064b7b
X-Migadu-Flow: FLOW_OUT
From: Cooper Morgan <ext-github@cwooper.dev>
To: amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>,
	Leo Li <sunpeng.li@amd.com>,
	Rodrigo Siqueira <siqueira@igalia.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Wayne Lin <wayne.lin@amd.com>,
	Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>,
	Jun Lei <jun.lei@amd.com>,
	Dillon Varone <dillon.varone@amd.com>,
	Nicolas da Luz Duque <nicolas@daluzduque.be>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/amd/display: Remove phantom streams that have no plane
Date: Wed, 23 Dec 2026 00:16:12 -0800
Message-ID: <20261223081613.3010603-1-ext-github@cwooper.dev>
X-Mailer: git-send-email 2.56.1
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

When the phantom plane allocation fails in
dml21_handle_phantom_streams_planes(), the phantom stream has already
been added to the state and stays there without a plane.
dc_state_remove_phantom_streams_and_planes() skips pipes that have no
plane, so it never removes that stream. The next validation maps it as an
ordinary stream, and dml21_program_dc_pipe() then copies from its phantom
pipe_regs, which are NULL:

  amdgpu 0000:03:00.0: [drm] *ERROR* Failed to allocate phantom plane.
  BUG: kernel NULL pointer dereference, address: 0000000000000000
  RIP: 0010:memcpy+0xc/0x30
  Call Trace:
   dml21_program_dc_pipe+0x1e6/0x300 [amdgpu]
   dml21_calculate_rq_and_dlg_params.isra.0+0x1f2/0x8e0 [amdgpu]
   dml21_mode_check_and_programming+0x206/0x270 [amdgpu]
   dcn401_validate_bandwidth+0xca/0x230 [amdgpu]

This became common in 7.3.9, where commit 693c2e04e3f1 ("mm: kvmalloc:
Bail if called with soft or hard IRQs disabled") stops the 336 KiB
allocation from falling back to vmalloc inside DC_FP_START().

Drop the plane check, so that phantom streams are removed whether or not
they have a plane.

Tested on an RX 9070 XT by splitting every free order-7 block so that the
allocation fails, then switching the refresh rate. 7.3.9 panics on the
first switch. With this change it kept running through 24 failed
allocations in a minute.

Fixes: 012a04b1d6af ("drm/amd/display: Refactor phantom resource allocation")
Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6307
Suggested-by: Nicolas da Luz Duque <nicolas@daluzduque.be>
Cc: stable@vger.kernel.org
Signed-off-by: Cooper Morgan <ext-github@cwooper.dev>
---

Notes:
    I used Claude to help track this down, and to write the patch and the
    module that forces the failure. I ran all the tests on my own RX 9070 XT.
    The module is attached to the issue above if you want to reproduce it.

 drivers/gpu/drm/amd/display/dc/core/dc_state.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_state.c b/drivers/gpu/drm/amd/display/dc/core/dc_state.c
index 7eadf802c3e9..f045667aa7de 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_state.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_state.c
@@ -1002,7 +1002,7 @@ bool dc_state_remove_phantom_streams_and_planes(
 	for (i = 0; i < dc->res_pool->pipe_count; i++) {
 		struct pipe_ctx *pipe = &state->res_ctx.pipe_ctx[i];
 
-		if (pipe->plane_state && pipe->stream && dc_state_get_pipe_subvp_type(state, pipe) == SUBVP_PHANTOM) {
+		if (pipe->stream && dc_state_get_pipe_subvp_type(state, pipe) == SUBVP_PHANTOM) {
 			phantom_stream = pipe->stream;
 
 			dc_state_rem_all_phantom_planes_for_stream(dc, phantom_stream, state, false);
-- 
2.56.1

