Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797235445;
	b=IQtHrKpJVkcUfBOxuiBGllmSnNqfjQLLjxAG+jW7uMIIDbHJol+VtosoGXf8uzCvifjq
	 F3V80Fn2gXlZCMz+zE+IU6AR8vnA6kfzrCZnCA14awzPjvDi6/NaXeCEvu4lUhbFWBN8r
	 QsX8jqucenU94lvvDQkIIJWyhS3u2PLjPzTDcH6OhT/QDkhrJQXgvhLjGv8/y3KuCl10k
	 KIFFK1lUNxPMCMLJ+NF/gI4Kk2b185b/H8r0hdnLMZN+bYyJVBB+DpeGDcKxPZKzK9auS
	 C5uTdhjyFyDG/8pcNlDmwAgDRI08nQsXTntedcZSrhgU4Kfd9URKNgyiZlIU5Ks5KoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235445;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=33ewsrm43KC1xlN+UNT05npyNtodciGV2DEE241Q/MM=;
	b=WCqE//QRKXcJUcjl2LQDVKzi7yvP1v2kqBF/Zzuwiye1iC9mj6/BziLaetSGwaFCUPiM
	 Nf7v4nCr3ALjKGjMlp+p66/UCzFEQwINe3cSdlB40kSd2hRncTRxtesCVLnASqGiZwlFY
	 JeVLUrRZEUbJmyZLN0C33XR5+OEvaJyn5V6LUjjLsIBWtMEe3UISuhtlfcIHAc1UuyxIk
	 r5lf13SWabXWmqA+73KUklvWOcnGXUZh//hl82ivwWukzJwyw/jAuutIfmh/cFIR/+ksR
	 fpfmcgHFpZ4b0K3m4+JTyQyEpj76RD0F0JNjpkrudmm1/wGs/qg91tCGpPpaOKBf8GA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZKsBWVo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1987606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZKsBWVo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797235445;
	b=1pCZKawXdG1Mb5Q7SxaEZWJREcky5ULp7VqAnIkrjoc4gF2ofeBsxv5ST1IDBkw7A2CD
	 MgG5npSUWS15V7WEXKBogzLCK7RKBV8VvS4kWx5bXZS5uYY/7F7P1kz7KmLYjLxTYMpYn
	 +4W6k0CzoyaZeg2Y3LL6izAnFEQ0VeT8gty5oYVsDWfcIyMnnaoIr2y8//lUqENxGrOM6
	 05M/bRgMYiJrOt6qPd5ZEwfYQtVHkcrUwg/A2EISgX12tqAeGX2IY/akNL8r78N5fhYdO
	 hmdpwGs64u5Mh8jIb99ee3zHFM7jKI37OgHfN/NiqmlCUodCKg6ZdVtSYhOexJ7429A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797235445;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=33ewsrm43KC1xlN+UNT05npyNtodciGV2DEE241Q/MM=;
	b=sjq3+qZEB5UG/2SnzeSJrqKIAhFZilBR3WXbXb08epk394i1MVovE7uVph949rS1GvG4
	 AlIkXtc6TSj3QC+u/OtJQ+fvhH0268oAHCANiwOTAI6gLNy+kmNZ/sTuzJ+6RLqk8mY4u
	 f0JBjqb8WQ3JoGexG3QEbOLaW65fEXQ/tQ6PginxLluvjlMx49IxnUWGjQUx3Sw8Yw2/g
	 mC3R+bC2h0IIDZNYES2enkIh1Qw2CzAgOWYWcXWTdSd/sqqXhLnMLyEs2g3XXKVZqxUtW
	 DVrCo/WpIETUENz/lXUDnZ3Znna4KZ89AG9Pt/wSDO1xnb/yzQ7ATbTQJnDRl+s80aA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 774A81F01563;
	Mon, 14 Dec 2026 08:04:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235445;
	bh=33ewsrm43KC1xlN+UNT05npyNtodciGV2DEE241Q/MM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=CZKsBWVoCIROwj9/wye7fPKNvso7NNxofCWCGQrBZWgVepQe17ing2W45l/4SZud+
	 zQM26eGwe+RAnGJw9TZyNUJu3zZxZjB3/BVYY7auHO53m2gd6sXTm7SdSgUJp/rBP5
	 PUhtsoborMIDuLbbl6iQMEW3jCKrdi0LCYGEZlTt2+y0feXxIh6gJKd2tRV8u0/+3Z
	 spyM8R68IVjkD3+WzuEKxqo5OeUveIZY1aRF6t0lt3jR+DcbOevUBQ58V8e/Nyy+Fd
	 44FIcXI5eQ6rNTpiMvsyuoUOMwxYM51VALHS9/Oe88LRApQD4hBpdgsl29wIuH6DZd
	 HKngix/d04oRA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0A84353A4F;
	Mon, 14 Dec 2026 08:04:04 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 16:04:01 +0800
Subject: [PATCH v11] ASoC: qcom: q6apm: keep the SPF readiness wait but do
 not log it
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
Message-Id: <20261214-q6apm-silent-v11-1-b6c35643a3e1@163.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33QTWrDMBCG4asIrT1FI2kky6veo3Shn3EjaOzUD
 qYl+O4lWdWBajvwvB/MTa68VF7lIG5y4a2udZ7kIBA7IfMpTh8MtchBSK20Q40Wvly8nGGtnzx
 dIRabiCgaIpSdkJeFx/r96L29d0Ke6nqdl59HfjP36z+hzQBC4r5Qjikl17+iMy95Pst7ZrMta
 gEhk3VRm6CUDUdKLUqAoHMsSblCnM2R+hb1gECKS8ievQ9Pq32L9oBQRi69d8aztUcaWjQAAiL
 GUFyOIz1RVC2LChDY90FrX3zCPz/e9/0XnS1/+gsCAAA=
X-Change-ID: 20261214-q6apm-silent-ad4b555a3551
To: andersson@kernel.org, srini@kernel.org, broonie@kernel.org
Cc: linux-kernel@vger.kernel.org, Yong Zhang <zy349931@163.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797235442; l=9389;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=4PQFWmomFVF+rAPl2ilqYaPwvA2iZPTzldBtb6FIcjk=;
 b=zTPHRYg4dN4dp2HstjLtLfxe+Rf3dABxgCoBIjL30o6YFer6GbS3Uz4a2jlhSSdwO+d4LYM6A
 ZYWgnBbdav6CIzQ24pZr244PbPzoMlQBUa7wW/RP37qmHfTbf7OEjTP
X-Developer-Key: i=zy349931@163.com; a=ed25519;
 pk=hK76ZUNMQCDoS1asHLzFDYD4z4nK3TOXKcb30dSPTVI=
X-Endpoint-Received: by B4 Relay for zy349931@163.com/20261214 with
 auth_id=1867
X-Original-From: Yong Zhang <zy349931@163.com>
Reply-To: zy349931@163.com
Content-Transfer-Encoding: 7bit

From: Yong Zhang <zy349931@163.com>

apm_probe() sends APM_CMD_GET_SPF_STATE and ignores the result.  That
query is not dead code: it waits for the DSP's SPF service before the
component and its DAIs are registered.  Boards that do not use q6prm,
such as lemans-evk and monaco-evk, have no other readiness gate, and
registering the DAIs early makes q6apm_dai_memory_map() fail with
-ETIMEDOUT or -EINVAL, which snd_soc_bind_card() does not retry.

While the DSP is still booting, the wait can time out, and the timeout is
logged as an error on every such boot.  Keep the wait, but log the
timeout of this boot-time query at debug level.  q6apm_is_adsp_ready()
is also a boot-time deferral in its only in-tree caller, so its query is
quiet as well; the helper now returns the command status, and
q6apm_is_adsp_ready() returns false on a failed query instead of
coercing an error or a stale state.

The reply to the probe-time query used to be dropped because the APR bus
installed the service callback only after the probe returned.  That is
fixed by "soc: qcom: apr: let drivers install their callback when
ready"; with it, the query returns as soon as SPF answers and only the
slow-boot case remains.

Fixes: 5477518b8a0e ("ASoC: qdsp6: audioreach: add q6apm support")
Signed-off-by: Yong Zhang <zy349931@163.com>
---
The probe-time query is not dead code: boards that do not use q6prm
rely on it as the SPF readiness wait before the DAIs are registered.  Its
reply is delivered once the APR bus installs the service callback during
probe, which is the companion change "soc: qcom: apr: let drivers install
their callback when ready".  Without that change the query times out, so
the timeout of this boot-time query is logged at debug level, and
q6apm_is_adsp_ready() (also a boot-time deferral) is quiet as well.

The earlier polling variant was dropped: it stalls the boot when the
callback is not installed and can exit before SPF is ready.

This is the final revision unless a new code-level issue is found.
---
Changes in v11:
- EDITME: describe what is new in this series revision.
- EDITME: use bulletpoints and terse descriptions.
- Link to v10: https://lore.kernel.org/r/20261214-q6apm-silent-v10-1-e789227d7b18@163.com

Changes in v10:
- EDITME: describe what is new in this series revision.
- EDITME: use bulletpoints and terse descriptions.
- Link to v9: https://lore.kernel.org/r/20261214-q6apm-silent-v9-1-111a9d6caf54@163.com

Changes in v9:
- EDITME: describe what is new in this series revision.
- EDITME: use bulletpoints and terse descriptions.
- Link to v8: https://lore.kernel.org/r/20261214-q6apm-silent-v8-1-dfed87637e44@163.com

Changes in v8:
- EDITME: describe what is new in this series revision.
- EDITME: use bulletpoints and terse descriptions.
- Link to v7: https://lore.kernel.org/r/20261214-q6apm-silent-v7-1-50ed9c7e7799@163.com

Changes in v6:
- EDITME: describe what is new in this series revision.
- EDITME: use bulletpoints and terse descriptions.
- Link to v5: https://lore.kernel.org/r/20261214-q6apm-silent-v5-1-2cadb06d5ec3@163.com

Changes in v5:
- EDITME: describe what is new in this series revision.
- EDITME: use bulletpoints and terse descriptions.
- Link to v4: https://lore.kernel.org/r/20261214-q6apm-silent-v4-1-c546a2390049@163.com

Changes in v4:
- EDITME: describe what is new in this series revision.
- EDITME: use bulletpoints and terse descriptions.
- Link to v3: https://lore.kernel.org/r/20261214-q6apm-silent-v3-1-be8d5cabbb68@163.com
---
 sound/soc/qcom/qdsp6/audioreach.c | 23 ++++++++++++++++++-----
 sound/soc/qcom/qdsp6/audioreach.h |  6 ++++++
 sound/soc/qcom/qdsp6/q6apm.c      | 39 +++++++++++++++++++++++++++------------
 3 files changed, 51 insertions(+), 17 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index b682a6a7e..078adef7f 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -590,10 +590,12 @@ void *audioreach_alloc_graph_pkt(struct q6apm *apm,
 }
 EXPORT_SYMBOL_GPL(audioreach_alloc_graph_pkt);
 
-int audioreach_send_cmd_sync(struct device *dev, gpr_device_t *gdev,
-			     struct gpr_ibasic_rsp_result_t *result, struct mutex *cmd_lock,
-			     gpr_port_t *port, wait_queue_head_t *cmd_wait,
-			     struct gpr_pkt *pkt, uint32_t rsp_opcode)
+int audioreach_send_cmd_sync_common(struct device *dev, gpr_device_t *gdev,
+					   struct gpr_ibasic_rsp_result_t *result,
+					   struct mutex *cmd_lock, gpr_port_t *port,
+					   wait_queue_head_t *cmd_wait,
+					   struct gpr_pkt *pkt, uint32_t rsp_opcode,
+					   bool silent_timeout)
 {
 
 	struct gpr_hdr *hdr = &pkt->hdr;
@@ -620,7 +622,10 @@ int audioreach_send_cmd_sync(struct device *dev, gpr_device_t *gdev,
 		rc = wait_event_timeout(*cmd_wait, (result->opcode == hdr->opcode), 5 * HZ);
 
 	if (!rc) {
-		dev_err(dev, "CMD timeout for [%x] opcode\n", hdr->opcode);
+		if (silent_timeout)
+			dev_dbg(dev, "CMD timeout for [%x] opcode\n", hdr->opcode);
+		else
+			dev_err(dev, "CMD timeout for [%x] opcode\n", hdr->opcode);
 		rc = -ETIMEDOUT;
 	} else if (result->status > 0) {
 		dev_err(dev, "DSP returned error[%x] %x\n", hdr->opcode, result->status);
@@ -634,6 +639,14 @@ int audioreach_send_cmd_sync(struct device *dev, gpr_device_t *gdev,
 	mutex_unlock(cmd_lock);
 	return rc;
 }
+int audioreach_send_cmd_sync(struct device *dev, gpr_device_t *gdev,
+			     struct gpr_ibasic_rsp_result_t *result, struct mutex *cmd_lock,
+			     gpr_port_t *port, wait_queue_head_t *cmd_wait,
+			     struct gpr_pkt *pkt, uint32_t rsp_opcode)
+{
+	return audioreach_send_cmd_sync_common(dev, gdev, result, cmd_lock, port,
+					       cmd_wait, pkt, rsp_opcode, false);
+}
 EXPORT_SYMBOL_GPL(audioreach_send_cmd_sync);
 
 int audioreach_graph_send_cmd_sync(struct q6apm_graph *graph, struct gpr_pkt *pkt,
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 587f14ce7..fac562f43 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -1030,6 +1030,12 @@ int audioreach_send_cmd_sync(struct device *dev, gpr_device_t *gdev,
 			     struct mutex *cmd_lock, gpr_port_t *port,
 			     wait_queue_head_t *cmd_wait,
 			     struct gpr_pkt *pkt, uint32_t rsp_opcode);
+int audioreach_send_cmd_sync_common(struct device *dev, gpr_device_t *gdev,
+				    struct gpr_ibasic_rsp_result_t *result,
+				    struct mutex *cmd_lock, gpr_port_t *port,
+				    wait_queue_head_t *cmd_wait,
+				    struct gpr_pkt *pkt, uint32_t rsp_opcode,
+				    bool silent_timeout);
 int audioreach_graph_send_cmd_sync(struct q6apm_graph *graph,
 				   struct gpr_pkt *pkt,
 				   uint32_t rsp_opcode);
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index 4cb597d73..9f812ee1a 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -29,15 +29,22 @@ struct apm_graph_mgmt_cmd {
 
 static struct q6apm *g_apm;
 
-int q6apm_send_cmd_sync(struct q6apm *apm, struct gpr_pkt *pkt,
-			uint32_t rsp_opcode)
+static int q6apm_send_cmd_sync_common(struct q6apm *apm, struct gpr_pkt *pkt,
+				      uint32_t rsp_opcode, bool may_timeout)
 {
 	gpr_device_t *gdev = apm->gdev;
 
 	pkt->hdr.dest_domain = audioreach_gpr_dest_domain(gdev);
 
-	return audioreach_send_cmd_sync(&gdev->dev, gdev, &apm->result, &apm->lock,
-					NULL, &apm->wait, pkt, rsp_opcode);
+	return audioreach_send_cmd_sync_common(&gdev->dev, gdev, &apm->result,
+					      &apm->lock, NULL, &apm->wait, pkt,
+					      rsp_opcode, may_timeout);
+}
+
+int q6apm_send_cmd_sync(struct q6apm *apm, struct gpr_pkt *pkt,
+			uint32_t rsp_opcode)
+{
+	return q6apm_send_cmd_sync_common(apm, pkt, rsp_opcode, false);
 }
 
 static struct audioreach_graph *q6apm_get_audioreach_graph(struct q6apm *apm, uint32_t graph_id)
@@ -142,24 +149,32 @@ static void q6apm_put_audioreach_graph(struct kref *ref)
 }
 
 
-static int q6apm_get_apm_state(struct q6apm *apm)
+static int q6apm_get_apm_state(struct q6apm *apm, bool quiet)
 {
 	struct gpr_pkt *pkt __free(kfree) = audioreach_alloc_apm_cmd_pkt(0,
 								APM_CMD_GET_SPF_STATE, 0);
 	if (IS_ERR(pkt))
 		return PTR_ERR(pkt);
 
-	q6apm_send_cmd_sync(apm, pkt, APM_CMD_RSP_GET_SPF_STATE);
-
-	return apm->state;
+	/*
+	 * This query also serves as a DSP readiness check, and the DSP may
+	 * still be booting when it is sent; a timeout here is expected.
+	 */
+	return q6apm_send_cmd_sync_common(apm, pkt, APM_CMD_RSP_GET_SPF_STATE,
+					  quiet);
 }
 
 bool q6apm_is_adsp_ready(void)
 {
-	if (g_apm)
-		return q6apm_get_apm_state(g_apm);
+	struct q6apm *apm = g_apm;
+
+	if (!apm)
+		return false;
+
+	if (q6apm_get_apm_state(apm, true))
+		return false;
 
-	return false;
+	return apm->state > 0;
 }
 EXPORT_SYMBOL_GPL(q6apm_is_adsp_ready);
 
@@ -906,7 +921,7 @@ static int apm_probe(gpr_device_t *gdev)
 	dev_set_drvdata(dev, apm);
 	g_apm = apm;
 
-	q6apm_get_apm_state(apm);
+	q6apm_get_apm_state(apm, true);
 
 	ret = snd_soc_register_component(dev, &q6apm_audio_component, NULL, 0);
 	if (ret < 0) {

---
base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
change-id: 20261214-q6apm-silent-ad4b555a3551

Best regards,
-- 
Yong Zhang <zy349931@163.com>


