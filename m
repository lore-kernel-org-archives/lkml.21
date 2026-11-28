Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795904953;
	b=zYzga4QBEylWj0dtD5MdDV5rjCRkzx0ZqQB5yh0Jzkh+BKgof6qPf87280Iu15JhhFZB
	 S86aAR3gr007MGG4HfM8KBzlL8PlciWwfMnPHsbVdQApeeBAD3m27kB3W7+n9/0SZH9bi
	 wXOjwBqvvT41dunsJ+PDAduopYhUOOodJ/gHOJ6/T6/eEjNcRhacjB2SXfceMaIB8Mvea
	 ikQMNd3H6vgjzSgmKpjkMuRcV3CDj6Ix6x3FWn3O3CTl19W/6ZjPFioQHJbtKRhMqI1J7
	 KlOR7fq6EB++12QZ7+c1unuPNA6lLJVXm9OMo6c8i1+evtF5kuV2mzUCdmvIODHnYIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795904953;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gwexMKh0JyjGn/ON30c2hpY+ix/x6UXxWBrf0FaG5M4=;
	b=y4c6zcdHczuxaGL/NvgUg78KddBkuAdjvcozmR0ibX5bONB2/y5snTPmHW77dsvSCSvW
	 +aTMU5uTz5dkugjCcecQnraAejsIpBkxrsUVHI20N7FDowub2zXqC9LKEsWp1wZc3VWWp
	 cFPX08F26P/QOff8n+glQTSXaY9VVLZYUQcOAIBbwQ2ZQTskvt14R1wBka8q+33gwYfcg
	 vuzhjpezTwXuINb6OniW4pD+HEjsQh9CommIx5RG/i+0ZKye7ofHYZEI2j4O6TLLmACjy
	 /AkNgWyPxfgKq8mCnAxxUgRcwN7dNmIM0NU5NdfW+fp06WnJ5kA4VMEMxrvyA4lpvSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3qCF5VS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9336606A31C
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 22:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3qCF5VS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795904953;
	b=XYQ1ej023eIR6r0NRI1khvCALCtVBBOX08noBmxfm+q8bYwcfTieYpQl36VBMfAZ4wMw
	 5MqhecG1bzP33fst0ysjOXTzyYA8TB80QTExu7TYY0QijanyOvCXjBDU69eUWB7VHReDk
	 X49bMC66zwLV8skPXSOkEDSHodkKuQdn7DvY1+3wwby/e64EMDMupeFh/h0gGz570bDAc
	 EY97Ko70llmKbohcZ6BrWMVPzDoq9zzyj8tZ33IbKTat7IAFOsMJfoWE0mnxixBu3jqAM
	 eqWUsXEQX/WDPROHUA3vS/oKvLiN7k6fCu/IOdXnLlkglR1pchO73Vui+tUXCepZSDw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795904953;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gwexMKh0JyjGn/ON30c2hpY+ix/x6UXxWBrf0FaG5M4=;
	b=Tq+QY5yWwtIVWtzzZO4whfJduw678UMZ3zFfhPAnIidnE3fm7aJBnQbiRuOy1kVu0WmL
	 XgU9xuiLf7AX62dB1MDIVgI4dKEhVN1EnqpGouyvP+5Ob7Ff39zhOds8yyNax0PxE4B5/
	 D1t3x9lO/KV7bYP/qtul3BbRnVAxAKbxenFwb5SXbau8QenaAD5vb7iY/BoXVNxEkQcE9
	 rq0QIZenBPCrr0ZXuF0Ao0URDE3i0h/iWa+qDtXESa4GJZDfIN0kaxEDrn9cx30aaOCrL
	 dpG0rDp3GLZQg4AsCQtE8OyAl1F+4Qej/nJrCg4KkLFHTFid5QjVekY6VEknXE+OXAQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2AA041F00893;
	Sat, 28 Nov 2026 22:29:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795904953;
	bh=gwexMKh0JyjGn/ON30c2hpY+ix/x6UXxWBrf0FaG5M4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=n3qCF5VSKG7NXs2SGBK+lM1bnU6rNsPbpWqGzBurX1PuMtHiPS2rVReo5qB5ia/aQ
	 dvu7JcoEzQUrQlg4voCsUvqrjSQpvF7h8K9KtisAoMJWKXJkAfjWO2NtN7adVnuSVm
	 2p3fmeU4vP9XklNNhILuj7WMHWzKXojypAMah8+1micvhSyJzxfifx6SZtNPcN5VTu
	 wMt5/m1GvqJJ97c7AUKc4OnCueBhw1zhpc7+xO3cXEiOeT4bunc21flXKli4g6fB01
	 yhZr5ukztVH646k4zvFNf0l5t6KGK8cPtHtYQXfrH2Ukuwf+AA+Cfdsa//S9M+Im27
	 hTTCOreJzOR5A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7EFF14E283;
	Sat, 28 Nov 2026 22:29:12 +0000 (UTC)
From: TAKANO Mitsuhiro via B4 Relay <devnull+takano32.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 22:29:12 +0000
Subject: [PATCH] drm/scdc-helper: check state for NULL before taking
 state->scdc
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
Message-Id: <20261128-b4-drm-scdc-null-check-v1-1-a8324021331f@gmail.com>
X-B4-Tracking: v=1; b=H4sIALdVC2sC/yXMQQ6CMBBA0auQWTtJW4kgVzEu7HSUQaikI4SEc
 HeKLt/i/xWUk7BCU6yQeBaVT8ywpwKofcQXo4RscMZdrHU1+hJDGlApEMap75FapjfWxlauNHz
 21wA5HhM/ZfmNb/e/dfId0/e4wbbtyq9UTHoAAAA=
X-Change-ID: 20261128-b4-drm-scdc-null-check-8017240e3b9d
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 TAKANO Mitsuhiro <takano32@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795904951; l=1856;
 i=takano32@gmail.com; s=20261128; h=from:subject:message-id;
 bh=B2toHO+7E2r9oyKS683hWw/fzbWZpfaCl85oBsQIU5U=;
 b=TfcwBXCkZakhpL6RsHoYNPbszJk9lT6+sRVZ4b27M3d8wRXOdhqzwpkbHRLU5aqdQTvJg8y5/
 65zSzBtLYnVDopwKKeqlLuQYt6pHcUIHAneDK3Tyg4pUJVYxdBE2pH0
X-Developer-Key: i=takano32@gmail.com; a=ed25519;
 pk=TRagOzwhUH617+mf3t6zOBDec87yxkHafrF76srBcI8=
X-Endpoint-Received: by B4 Relay for takano32@gmail.com/20261128 with
 auth_id=1682
X-Original-From: TAKANO Mitsuhiro <takano32@gmail.com>
Reply-To: takano32@gmail.com
Content-Transfer-Encoding: 7bit

From: TAKANO Mitsuhiro <takano32@gmail.com>

In drm_scdc_read_state(), buf is initialized to state->scdc before state
is checked for NULL. Evaluating state->scdc when state is NULL is
undefined behavior and allows the compiler to assume state is non-NULL.

Assign buf after verifying that state and connector are non-NULL.

Fixes: 6c5121962ec0 ("drm/scdc-helper: Add scdc_status debugfs entry")
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
Verification: compile-tested on x86_64 with CONFIG_DRM_DISPLAY_HELPER=m
and CONFIG_DRM_DISPLAY_HDMI_HELPER=y (make W=1
drivers/gpu/drm/display/drm_scdc_helper.o; 0 warnings) and checked with
scripts/checkpatch.pl --strict. Checked against linux-next (next-20261127)
and lore.kernel.org for duplicates. Not runtime-tested on HDMI hardware.

The change and the changelog text were produced with an AI coding
assistant (Gemini) working from the tree; I reviewed the diff and the
reasoning, and I am responsible for the submission.
---
 drivers/gpu/drm/display/drm_scdc_helper.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/display/drm_scdc_helper.c b/drivers/gpu/drm/display/drm_scdc_helper.c
index 74388481f..9a0300092 100644
--- a/drivers/gpu/drm/display/drm_scdc_helper.c
+++ b/drivers/gpu/drm/display/drm_scdc_helper.c
@@ -428,13 +428,14 @@ int drm_scdc_read_state(struct drm_connector *connector, struct drm_scdc_state *
 {
 	struct i2c_adapter *ddc;
 	struct drm_scdc *scdc;
-	u8 *buf = state->scdc;
+	u8 *buf;
 	int num_lanes;
 	int ret;
 
 	if (!state || !connector)
 		return -ENODEV;
 
+	buf = state->scdc;
 	scdc = &connector->display_info.hdmi.scdc;
 	ddc = connector->ddc;
 

---
base-commit: f93eb7cfc4bfa5d46340f360873726e3e77f2365
change-id: 20261128-b4-drm-scdc-null-check-8017240e3b9d

Best regards,
--  
TAKANO Mitsuhiro <takano32@gmail.com>


