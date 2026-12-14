Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797233407;
	b=f/jViVQ8tYvo8gpjsXpi2Czurv5jofeyudojsC0pTlSvvLUTPFSwfgkwKz/Jo4o4Hgty
	 5ubn5AVhRroUyAb8JY64lw2gOT96BdfSKjc9JktIWG2wIZFLG9aBg3LyAYmcJkm1cryNH
	 5mw44roduNGzGAR57enQuVVG9FzrUwpKoKLztGv1LeMcS4KYyLRJ3s8Dz4ijYySpWgvu4
	 ZV1CgD1ewc2btJ7nbdUfIoHuKJ+yzyqBJ4hJYmHO6kzi1jhCLKJ6gwJRwMLkLfPFpXNjS
	 1efRijfTJBHNjMAVIHPnVJ7TLK8/YCfU8c4MdxUWuuGrzqHUyYmIA0mV9GBrgjLBkww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233407;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Rslj3SOQyVjZscXZJZ2jTl7nJOfJjTk4XB0XtlWA/U8=;
	b=SKU3d9e65HUzRkacaJkQaF+YSpyZu1cgVN8L5Vah7aWchNbtcp3+cTGgP0ybMaBbxCY9
	 /0zyWoKX+bGghlrJg2wpobdcvj1wVbngKFPNwMXdsCC2kM34lvUTYJqrWnK0uKUG8co0L
	 nTn5NfRRUus0nBPcx1VmwXPF4eyREAxezGfUdyNVN4t3UNNJz9jgfLgvVUtqmn5VvsHUv
	 iV5PBN978v4vcKlhP6T8kovW4qUCce5xXh26UFVpNvrfe77R/2S8EAIY+USXqomnC9VoQ
	 w9PK74LsJiLcC2XHdLay1hfErdD/2YtCW6u5QrPz2/mbW9WrT73Sa/KxMR1eBNjsbOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYhoheIc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B952606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYhoheIc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797233406;
	b=c/3z33wnlDFA2qfklQQAY9BHa2z+4wCyrQglEihTWT4I65Z1WAxnAoiXskL19yF6iOR8
	 xsFdDFL1QjL1G1gWKiZjMviyHvPuTrOg8DMfkuLaPYkzXOMecIv249fKhBNbCuGH0FM9g
	 /vfaFASqNovzd88Q0wWB+So1VHtN8ktOyAM6Q78bW0yfgVGPDerfpWtTOwiDQ4kml/+nu
	 NUnT/BPvEhk0Oa3GQjLcPyAhulJziUlkhg0GiDXgTZ+JaVkfPXHh3rf9rdb5rnEorfqZP
	 9uZtX+MRtb9/QSFZwzdLdmldyz3SimckcsfTa0DTw547Yj09s50oKUqvn2B17eNohlg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797233406;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Rslj3SOQyVjZscXZJZ2jTl7nJOfJjTk4XB0XtlWA/U8=;
	b=qrsXmetzURJsDYV7QSaSB05tMegOuBQFsl4BLY9kNKW9aDCapkDk9pNW+G9F4k1Z8huQ
	 qomWphNa85bwETjoVQoZ2Vnc138rQaQx9EHOWSvAHDt7b+fvj8T/Qup9V5anVHKp3Xiem
	 mbZwvdsIp3xlQBaeqeIyXWyeLyZM6PwUkehsUNgfczU3Ow0lIks2edlMIVuRJNUdwb3nQ
	 fxGVFBRLOLl/yTjwc8XqX9OehaGcVEOA908QSVyaQZOJELQEBb3kchnN1+wt0Th1miEmt
	 u73K+VOkevvEwRlzREm8Zel0ZfoU62addxCQZOoAupKoCSiY00CSid1rHW8vQ1tjolQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3AFBB1F01565;
	Mon, 14 Dec 2026 07:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233406;
	bh=Rslj3SOQyVjZscXZJZ2jTl7nJOfJjTk4XB0XtlWA/U8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=HYhoheIcDx2C3ur0zQ34RD3Vnc6AnE4UiquLeerWCZGI3zcsymltjZqiSDwbCEHNJ
	 G+f4mx1KA60ZNpHzrgokT1VYczMFuknKLs8+TGfHJAbXTU5n2mJ9eSbKn6bIu4WaEi
	 XKEKeIX2KYCNcRW8V9FmGHTCmSmmE9E5ad+WWjL7urgJfxC4TlW5qg/6a0k4VeySF8
	 XgdV89K0mGoldkYjpaGZDvXmEIYdptDv6Pp0n8gO4l+r2obQ8OrtiUv3Lkj1/jIBfU
	 1bVPq4tHjq9ZamW/MNO2ZLCPEihSibGEdcm5V4sixcKhoSbKOqt9RwQ/ZV+YPNmCRI
	 tqvZKThZfBJXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C4C3353A32;
	Mon, 14 Dec 2026 07:30:05 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 15:30:04 +0800
Subject: [PATCH v10] ASoC: qcom: q6apm: keep the SPF readiness wait but do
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
Message-Id: <20261214-q6apm-silent-v10-1-e789227d7b18@163.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33Ny2rDMBCF4VcRs/YUjaWRLK/6HqULXcaNoLETO
 5iW4Hcvyaou1NsD33/usMhcZYFe3WGWtS51GqFXpBsF+RTHD8FaoFfQ6tZRSxavLl7OuNRPGW8
 Yi03MHA0zQaPgMstQv569t/dGwakut2n+fuZX81j/Ca0GCZN0hXNMKbnulZx5ydMZHpnVHlGLh
 Jmti60JWtuwp3xEGQnbHEvSrrBks6f+iHokZC0lZC/ehz+v3RHtkLAMUjrvjBdr9zQc0YCERBR
 DcTkO/Itu2/YDNodQos4BAAA=
X-Change-ID: 20261214-q6apm-silent-ad4b555a3551
To: srini@kernel.org, broonie@kernel.org, andersson@kernel.org
Cc: linux-kernel@vger.kernel.org, Yong Zhang <zy349931@163.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797233404; l=9047;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=Zb/jVbEa1B9l6oBRYAxy8GiLP8+w+L0RHdEfYIYSAGE=;
 b=r1M2BVyUSwjapDwA9kbJXeAjHFTdFNn7o+A97k8+bFeUDKeb9HzrygRmF0cRyzJI9qmPW/2qk
 Wr1tdUeqJ00Cv7TahC29xwe3+3fB08uIwKQtigm2FHxGaHg336A7X0t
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
timeout of this one boot-time query at debug level.  The query from
q6apm_is_adsp_ready() still logs timeouts as errors, so a DSP that stops
responding after boot is still reported.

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
the timeout of this one boot-time query is logged at debug level; the
query from q6apm_is_adsp_ready() still reports timeouts as errors.

The earlier polling variant was dropped: it stalls the boot when the
callback is not installed and can exit before SPF is ready.

This is the final revision unless a new code-level issue is found.
---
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
index 4cb597d73..b726af1b8 100644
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
+	if (q6apm_get_apm_state(apm, false))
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


