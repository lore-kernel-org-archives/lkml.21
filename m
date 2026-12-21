Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797840663;
	b=yKp5JpWPv55ieBB7VScsGHd4D0P9JoKecv6Uv9z2dxL/De6GV9dsw13PjMopYL6+pM5E
	 GBXjCPi2v1ly2WKuJO/yFOvfCElrY6jS6z6LgE8H/YWmdjaBZ4ydd/qVgPHvc4BAdrGBs
	 dHZuzt2la/qZ1FDYuPO7lsxNvaBjHztIYdvojxR+PCZFk5EDRB6MuInILG1sF6u1/TDlU
	 jf8qWXXQ9OsoO/ARY1ACv5I2uXgu+XTnxpABgEPHi4xSMXbo8dkC/RyRda8jgpJEIBA46
	 PVu3P0qGLANdFiQOrY2kD0LHYD0NyqoWNjUuSwWJ6CDcX7/7sAhQQ3/oIKglrNId73Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840663;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NQ3ayL0mRVDi1AtXlym5x1CtN7e6rMG6IqDmSdWHJn4=;
	b=NaoA5P9tlP5Xv0qontt/PzxUG4w/Q9y8/3ZQkwY+x99YOzejAwjUwdqn8RsD6tKynBQY
	 ap3OXADwgkP+gw+Cq/dRYe6zSZUPxTFxcn66u+2qEoV8ZtfbCY4lTR3P+GArb3Z5PWzS8
	 Y3azdsxAfJm5aJCfc2ANKsyRO7BlZfu+btCIqsHPM9VgBXsY5EczEOwdl3qmPCjqq7JQM
	 4h9je0VLhzQ2CtDkcn+XsFkeILa5H+OQN1Am+Z4fL2dzi+5J4j806Pane72TzTpMTIdhJ
	 ypVY6CmqqFxXoT93Bn3e3uEHMTQ0+oSWOHp98sCLV60xbbgdkpnq6OMYPe7nTQGeJFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9ge4Cs8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF62606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9ge4Cs8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797840662;
	b=vIz8s9WFM3N1XoDz/anThMU9YM/lAcQIG9Clym9KnqqXTq/GnZZYFSektqq75qgqUrxo
	 dMXO/wt6jeBi4l7/fatAtYF3Rfz6/gO//d14g/d4Bg01ux6Xzqze/5xUDVVUZrLED8Dbd
	 RDN6rmPcEoWlEEgozrhaF+/bqP1/WsUdjCPTFs9bJ3aqYlFMPOJyFc+XDSVsq3QCVs1cp
	 HOK0kHa0jRmuZKn0xokL7JejVu59WM/zbyhOZ8asuXSQyu8KzP97pEf8Ung5khi+QkUFp
	 ZOjaa2unWaPaUD+9kqfmKZNEJOTwI0ZiG/15pKSJIyEUk8yv/gcItAx0by1+IS8YOVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797840662;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NQ3ayL0mRVDi1AtXlym5x1CtN7e6rMG6IqDmSdWHJn4=;
	b=YESEaGt5imXp0PNpbiC+hxK09nt7yBDv58gvmApCtnlOz+zBm4WV3XCJTW6NMEFlCtF+
	 uIG9lAd6CumqOpR3iX2Pi2XSET+kZoHIfOoYmzj2GHX7Wtm6wJxWIEmAlLKoOtWcNreQC
	 fjePC1BYVw1E1/xfIWnEAmfxIi3LHY1Mg1cma8DHYk2NwzPvqOYOwMBaarnCh1slMw2y8
	 hCPbVkJTOolNQluLaaDFS0ZtOszmgyPet1OlDI5ajxCGGBmhIBwqtWkNdox42qYKv3Lz9
	 cEbHhzpij+P3HUMs8hwIz676iL38aC8lqMQG6xX3OtfB+cmHHrxHsKi185sGbtBdf7w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 180941F000DB;
	Mon, 21 Dec 2026 08:11:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840662;
	bh=NQ3ayL0mRVDi1AtXlym5x1CtN7e6rMG6IqDmSdWHJn4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=D9ge4Cs86Qk1Cs8XJM1IjYnkvAejnTjTxJ0I22xHl+WIO1WZ+gmSqFfXcJQ42opR1
	 m+GZNjl0aCXYUlSqMMayrce5uS+gskzMiMKQgOZkl3fDbFnsxb6E7VYXTvjVwaAJNm
	 kh9ujmzk2GPcmVuJBhqBJb93x+1uuwIX7UfIksXhY/ScRgbf61f5t7W5fyc9nUA/Us
	 ZJ6YiIbo8329MX7d83owtLzwNWgIjMdGfDoAzK1wwWhBOo826I1ZiUl6DYA1WxDFED
	 5TSknl/njyjRe/yQ1nGrXFRVoy1bL4x+IFaFxmn8eLQoHY8T2EBCcO+OyIG8ChPIVV
	 tWhBa+O7s/L5w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A2A1256061;
	Mon, 21 Dec 2026 08:11:01 +0000 (UTC)
From: Rahul Kumar Rai via B4 Relay <devnull+learn.rahul.rai.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 13:41:00 +0530
Subject: [PATCH] drm/xe/guc: Return G2H credits when the CT is stopped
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
Message-Id: <20261221-xe-g2h-credits-v1-1-4d9055d852f3@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AQAxA0atI15qMSiRcRSyYFrVApohE3N1g+
 Rb/X2ASVAyq5IIgh5ouc0SWJuDHdh4ElaOBHBUZkcNTcKARfRDWzdDn7Ni1XJZUQIzWIL2e37B
 uftveTeK39wL3/QALeALucgAAAA==
X-Change-ID: 20261220-xe-g2h-credits-c3d0d0ad9926
To: intel-xe@lists.freedesktop.org
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Michal Wajdeczko <michal.wajdeczko@intel.com>, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797840660; l=3542;
 i=learn.rahul.rai@gmail.com; s=20260822; h=from:subject:message-id;
 bh=3Ty0Do/6lWQQwbp7hxcQLUhyZdyelRf/+YjgXlevn2Y=;
 b=+NUI/lK4zPvPetNohKsagSrz4PF/mOkquODo9yLVKiLXuDjCzu/iaZA6o5QsIfAYGjx6dm2hB
 KVVpbRPwr66C3drFw6ehMhqJcDlIyC+tNvbCT7f7uejeemd71OC2ac+
X-Developer-Key: i=learn.rahul.rai@gmail.com; a=ed25519;
 pk=FKMDyIZj21KmruJbeSaCjxqun1AusvFUl0dM21tRMF4=
X-Endpoint-Received: by B4 Relay for learn.rahul.rai@gmail.com/20260822
 with auth_id=970
X-Original-From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
Reply-To: learn.rahul.rai@gmail.com
Content-Transfer-Encoding: 7bit

From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>

guc_ct_change_state() zeroes ct->g2h_outstanding when the CT is stopped,
but leaves ct->ctbs.g2h.info.space reduced by the credits that were
reserved for those G2H. Once nothing is outstanding, nothing will ever
give those credits back.

Until commit 16b6dd1a906f ("drm/xe/vf: Start CTs before resfix VF post
migration recovery") a stopped CT was only started again through
xe_guc_ct_enable(), whose guc_ct_ctb_g2h_init() re-initialised the
credits. That change added xe_guc_ct_restart(), which VF post-migration
recovery uses to start the CT again without touching the CTB state, so
the lost credits are now carried over. The H2Gs whose G2H was pending
are reverted and replayed by the submission code, and reserve their
credits a second time.

Every recovery with G2H in flight therefore lowers the G2H credits for
good, by GUC_CTB_HXG_MSG_MAX_LEN for each blocking send that was waiting
and by the G2H length for each fast send. Once the credits drop to the
size of a blocking send, the CT can no longer send one while nothing is
outstanding: guc_ct_send_wait_for_retry() does not sleep in that state,
because the wait for !ct->g2h_outstanding returns at once and no G2H is
there to free credits, so guc_ct_send_locked() retries forever while
holding ct->lock. The G2H worker and a GT reset then block on the same
lock.

Return all G2H credits at the point where g2h_outstanding is cleared.
Both locks are held there, and g2h_read() and __guc_ct_send_locked()
check ct->state under them, so no credit can be reserved or released
while the CT is stopped. The values are the ones guc_ct_ctb_g2h_init()
sets, and the ones xe_guc_ct_runtime_suspend() asserts.

The problem was found by reading the code and confirmed with a TLA+
model of the G2H credit accounting across stop and restart, checked
with the TLC model checker: without the change a blocking send can stop
making progress after two recoveries, and with it credit conservation
and progress hold. The issue has not been reproduced on hardware. The
change was built with W=1 and DRM_XE_DEBUG=y on x86_64 and passes
checkpatch.pl --strict. It has not been run.

The issue was found, and the model, this change and this message were
drafted, with the help of an AI coding assistant (Claude Code,
Anthropic), from a request to find a logic bug in the GuC CT code.

Fixes: 16b6dd1a906f ("drm/xe/vf: Start CTs before resfix VF post migration recovery")
Signed-off-by: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
---
 drivers/gpu/drm/xe/xe_guc_ct.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_guc_ct.c b/drivers/gpu/drm/xe/xe_guc_ct.c
index 121955ac4abf..aa3600d1c6c5 100644
--- a/drivers/gpu/drm/xe/xe_guc_ct.c
+++ b/drivers/gpu/drm/xe/xe_guc_ct.c
@@ -641,6 +641,14 @@ static void guc_ct_change_state(struct xe_guc_ct *ct,
 		xe_pm_runtime_put(ct_to_xe(ct));
 	ct->g2h_outstanding = 0;
 
+	/*
+	 * No G2H is expected any more, so no G2H credit is reserved either.
+	 * xe_guc_ct_restart() keeps the CTB state, so return the credits here
+	 * or those reserved for the dropped G2H are lost for good.
+	 */
+	ct->ctbs.g2h.info.space = CIRC_SPACE(0, 0, CTB_G2H_BUFFER_DWORDS) -
+				  G2H_ROOM_BUFFER_DWORDS;
+
 	/*
 	 * WRITE_ONCE pairs with READ_ONCEs in xe_guc_ct_initialized and
 	 * xe_guc_ct_enabled.

---
base-commit: 7a89d49b66e199a4d7dce01f020c37ec93647c09
change-id: 20261220-xe-g2h-credits-c3d0d0ad9926

Best regards,
--  
Rahul Kumar Rai <learn.rahul.rai@gmail.com>


