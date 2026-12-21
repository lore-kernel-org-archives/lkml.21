Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797860252;
	b=x0Sclc0eZAdPf3xljJsK1YLA66XSp4FxWRHHGyRZ4+tj4YnHKx560e0SZ2doQWPMlKOC
	 6AIZ6kEy7Mpnhhz8P5fqkoMFwH2RxBFh9a7KNiLL6p1d+7qcee7lz+5yIsPsWLW5vcZ1s
	 K5KL+IB1smhuGOrCaQ0gN0Krddj+8GrFCKd08YiLvc06IksqKVRs7HF0csCyAfainu+cC
	 wB0VyMxpkAbUdKHVy+MDg0AWTTo4XTIzdfDGxQCVxm1aX40uRQGJxigf8Cnd0x0+4YWOG
	 wPd3p7yObOCSlQL0uGSbeGheASKJoNqUx/0c8ujOXjCmCRj+Ylvi3DtYFJfOpXXxNbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860252;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lhYZ1DR/Pac2JyZX3hVxLahnJJ7Rvx6my2pvPTJjGbw=;
	b=y8MseybMwkolYKtwG3L3vavvXutV+ELQI7y7c3geNupwwLXYPIXVTKDy31TQ3ez3uUzM
	 x3kz9LaxQEmJp9yPY+GJWl9CvetcyMI5Ytb4GlHU5Qnr2IfuBtVcgYW/mMtSrnB1vQQ8N
	 f0PKiLTw6ZAkfLsc4Cao5Teo90FFiCtd4i/+LJ9XiKi9FN6agJdGMbB6prx01MNxqZASg
	 LoHb7P1W/mmWdsLJphizEd72ynF9bFm71cSIifRB8eW4x2v1Rl/s9si+1N8GYkKftKqax
	 uGIt8D8B8QFI8Lg4qiRjOvI44q+yos2zNT89vBdHMoS+qO9KLEsZJfqKT4mYuHysjOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lCJhGBXJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C14C2606A6A5
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lCJhGBXJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797860252;
	b=qWmgYi65o+GKZfZ7YIaElRYHnJCWOWk5NLnZDq5COi5dQ/QVXjKfSxM+Pu+fq7p2PA5Z
	 pdsbfRU2j1HaBePwDxgS5Ckwe20CuOvbqIslMBe06hD2nk2PYlDqF/4AdzYunFkv3G0vI
	 SoCjkN1EvyQTZfhupoF7ad8ZO7ux9R+1BEzRpSA9pLt2aQiW6kRkhTjhExaLz6Y9cheZx
	 A9g5w8hTgN0vgLiZqTisDGTvopLkz6+Tdm5TCw+4HlyLSIf0bdKe2tbGvSAVCDwzzTy84
	 HrU5LBsA08UfdBd6/Ch36F5VxZRRJaT4p07L+dcMoPwmT4ALzwKcYUIRUfgB7ZC7CQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797860252;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lhYZ1DR/Pac2JyZX3hVxLahnJJ7Rvx6my2pvPTJjGbw=;
	b=HyENuluh6oWoSw8lAjjYFSazVQZB/yy9A6XkouYAhUfUoGZ5yN1POEMRo7pN4ILWmDP9
	 9Vz219GFzgWwtjmQzoTqa7tbYOQtFI57uxxFIaMNLUk3CECRG8XKX6WxJU8bHRfddDej+
	 2ok6thzU9FZENjTs1k/3Oxz+HEuCyK6gxWo19AE4HNzkUDXMEhDwGXBA0MBwn0Q8tihNI
	 P8TsWWUknXjKXYR9BnFdlrKpD3agQX7Cs1gCAb0MMVy6TtJEv2Mi6CRAHRzOjvIYPSek+
	 BAcy7HKQDCeV1yzV3bBoHDh+OMfXscQFj+UsmsmWBkdLIoFulS8EH2ad42z6zK7kyVg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E551F1F000DA;
	Mon, 21 Dec 2026 13:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860252;
	bh=lhYZ1DR/Pac2JyZX3hVxLahnJJ7Rvx6my2pvPTJjGbw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lCJhGBXJLAauRLvzGxkr/suwXb6v41XIBSl/xACILNIA8GroToD09iF2845ObOj1H
	 ixJi2g9J0dg4SNPUwW3qnX25muxorBkrJb3s9t6vHFE2SLAJrxAAf3zlC4fZMLkoqz
	 2rG34JT/P5sdNJZAXFVuvETv57XWkg7mFB//fJHKlTBZ5V9zNow/+ORZXZoXbc9gQ6
	 Gtq6VtyzMKgQSUogA30/eLEoeOi2ov0/kbPHhLmX6f0BunaEvAYSomj/r4iR+orFuv
	 X0aExM8L0o1J6S3iXx56vP3RErvyBH9l70ySBrbQuzZhsGo3SUoMDQXb8Mpv3Y6S0V
	 FunhcTOlMQYEg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 75CDC562C3;
	Mon, 21 Dec 2026 13:37:31 +0000 (UTC)
From: Rahul Kumar Rai via B4 Relay <devnull+learn.rahul.rai.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 19:07:30 +0530
Subject: [PATCH 1/2] drm/xe: Re-arm TLB invalidation timeout on timeout_wq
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
Message-Id: <20261221-fix-tlb-inval-reset-order-v1-1-345ba3e9df51@gmail.com>
References: <20261221-fix-tlb-inval-reset-order-v1-0-345ba3e9df51@gmail.com>
In-Reply-To: <20261221-fix-tlb-inval-reset-order-v1-0-345ba3e9df51@gmail.com>
To: intel-xe@lists.freedesktop.org
Cc: Brian Nguyen <brian3.nguyen@intel.com>, linux-kernel@vger.kernel.org, 
 David Airlie <airlied@gmail.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Matthew Brost <matthew.brost@intel.com>, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797860249; l=2035;
 i=learn.rahul.rai@gmail.com; s=20260822; h=from:subject:message-id;
 bh=jP+GDRKAEvKdI8MkmAi23A82ZorVfCxxKQkez+v9bBI=;
 b=M7rlymmDHddOJGtmK1MuQr2vHSQSc2+TrfB/bBhhWZYxtqaRgNsjzHD+IGQq0gYrbfRGTse4V
 LafvbIG5u52BABlcV6tybGzaPm/prEY2a4wEIP3mCbaNku20kchyxo2
X-Developer-Key: i=learn.rahul.rai@gmail.com; a=ed25519;
 pk=FKMDyIZj21KmruJbeSaCjxqun1AusvFUl0dM21tRMF4=
X-Endpoint-Received: by B4 Relay for learn.rahul.rai@gmail.com/20260822
 with auth_id=970
X-Original-From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
Reply-To: learn.rahul.rai@gmail.com
Content-Transfer-Encoding: 7bit

From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>

xe_gt_tlb_inval_init_early() sets tlb_inval->timeout_wq to gt->ordered_wq
so that fence_tdr is serialized with gt_reset_worker() and
gt_wedge_worker(), and every other caller in xe_tlb_inval.c queues or
modifies fence_tdr on timeout_wq. xe_tlb_inval_reset_timeout(), called
when a G2H ack arrives with TLB_INVALIDATION_SEQNO_INVALID, passes
system_wq instead.

After such an ack, fence_tdr runs on system_wq and can overlap
gt_reset_worker(). That lets fence_tdr signal -ETIME fences before
do_gt_reset() completes and capture a devcoredump mid-reset, violating
the serialized gt_reset expectation documented on __xe_devcoredump().
Re-arm on tlb_inval->timeout_wq to match xe_tlb_inval_done_handler() and
keep fence_tdr serialized with GT resets.

Note that xe_tlb_inval_reset() still uses cancel_delayed_work() rather
than cancel_delayed_work_sync(); teardown draining in tlb_inval_fini()
is left unchanged here.

This bug was found by reading the code and has not been reproduced on
hardware. xe_tlb_inval.o was built with W=1, CONFIG_DRM_XE=m, and
CONFIG_DRM_XE_DEBUG=y on x86_64 with no warnings, and the change has not
been run. This patch and message were drafted with help from an AI
coding assistant.

Fixes: 44ece2251859 ("drm/xe: Do not forward invalid TLB invalidation seqnos to upper layers")
Signed-off-by: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
---
 drivers/gpu/drm/xe/xe_tlb_inval.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.c b/drivers/gpu/drm/xe/xe_tlb_inval.c
index 1fd39434dc0e..72fc6b4dc92f 100644
--- a/drivers/gpu/drm/xe/xe_tlb_inval.c
+++ b/drivers/gpu/drm/xe/xe_tlb_inval.c
@@ -267,7 +267,7 @@ static void xe_tlb_inval_reset_timeout(struct xe_tlb_inval *tlb_inval)
 {
 	lockdep_assert_held(&tlb_inval->pending_lock);
 
-	mod_delayed_work(system_wq, &tlb_inval->fence_tdr,
+	mod_delayed_work(tlb_inval->timeout_wq, &tlb_inval->fence_tdr,
 			 tlb_inval->ops->timeout_delay(tlb_inval));
 }
 

-- 
2.53.0


