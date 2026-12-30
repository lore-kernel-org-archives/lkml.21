Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666027;
	b=EtlXnqYFbCqmNcKLnUeZOrt3z4F4+JOpqn4Bp9AiLAoFiZV7uAB8XFCTzT6Urxoy2I8u
	 XCfII/Oe5NeM5DOTp2AqXOGgsZv853Gm5XViqZ2rbyAwV9/QhBKTwlx9vkPkXsczLy+EW
	 ZBCjoSvEgiSYKdxuEuKW5DEJQti2NP2GoLNcPfNJHW/3vealivk8gVwc68df06MSF5Pps
	 wdPRCxqJUPZIz5JFYQSXBYLz+haC7DnaltorMFGsYPmkC79FRMyRTFq/FCed3m3EsXZn0
	 88q79kjkDN5CjjXCtQXFSSTR6EkjZ7bz6TRPAXf5KK7SA9edav98oK4NO+gUnUD/Dgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666027;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=kqrof8LAeTiqe5bTxH9msqgSpURIoposdRwCsZU0Y0E=;
	b=CidVTGgVVPxFGofN+zuyNTQZ6tOwlKTP+gK19r2DlSDaBW4QmHFSwxaXc6/hfHNdbzaA
	 fgX/IwD3Q5+tLiylnBULyDQ/gnydo6OyP08Z46xcUqCyshijrdPfx+Lh7fr2rQovlvRLx
	 xXdT8wALFIdPX4dvelsHY3+N1Xx8MiQmTB3Lof0hPlhj2TbHd1F2u2zZ+uOWY40WF34ZJ
	 pGuZHOgcrWHcOV3W+5HZt3tSH6TbT2W8d8Mjf3u23LWaQpPSlaP5HxLD17Gd3msBygDiu
	 OApfFMgVuARRF52oKO1EYf2yCyhpvxCIuk+8UIbamfzHp8uLGqRUYXhvasbc5pY7DQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDNP4Grn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C1060A2623
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDNP4Grn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BE751F000DB;
	Wed, 30 Dec 2026 21:27:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798666026;
	bh=kqrof8LAeTiqe5bTxH9msqgSpURIoposdRwCsZU0Y0E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PDNP4GrnJrw43CAr4hB85630UDfX6kCT8Fbg/VfaGH8rxYg9jngaPMoDjyO4jHJtR
	 WHnOVDNd1O4TgXOdGKkYoGIZcFxxG91n5E7DDiDFpmcdYXYRsHlfo+sYbWCkfWMWM1
	 YCQxkaC02bac6uC79xm08wJ3g0jC/QRO9w4vBm1HFUm3eJa450/vMWPcRZLXnse6hl
	 iEauUhlvaFRBpXZ9xAYLue/OiZg74mlzt+mu4/S2CtnVkgsgVKRCjehfYLyCY35TqB
	 d8KWBvFgtmr7VJN98KYtIr2Yb9xETGQhOUOBwORgN29IcoVEMtC4LEuMNOfCxkWl9r
	 Goz8iaTloYpmA==
From: "Rob Herring (Arm)" <robh@kernel.org>
Date: Wed, 30 Dec 2026 15:26:23 -0600
Subject: [PATCH v6 12/20] accel: ethosu: Restrict dynamic IFM2 weights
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
Message-Id: <20261230-ethosu-fixes-v6-12-3251e7b58fc2@kernel.org>
References: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
In-Reply-To: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

The validator bounds dynamic IFM2 weights as a 1x1 weight matrix, but
did not enforce the corresponding kernel shape. A larger crafted kernel
could make the NPU access beyond the validated IFM2 feature map.

Reject dynamic-weight convolutions whose kernel is not 1x1.

Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
---
v5:
 - No changes.

v2:
 - new patch
---
 drivers/accel/ethosu/ethosu_gem.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/accel/ethosu/ethosu_gem.c b/drivers/accel/ethosu/ethosu_gem.c
index 307b6e0d264f..c32468b1760a 100644
--- a/drivers/accel/ethosu/ethosu_gem.c
+++ b/drivers/accel/ethosu/ethosu_gem.c
@@ -612,6 +612,9 @@ static int calc_sizes(struct drm_device *ddev,
 		    !cmd_state_reg_is_set(st, NPU_SET_IFM_PAD_RIGHT) ||
 		    !cmd_state_reg_is_set(st, NPU_SET_IFM_PAD_BOTTOM))
 			return -EINVAL;
+		/* Dynamic IFM2 weights are only supported for 1x1 convolutions. */
+		if (ifm2 && (st->ifm.width || st->ifm.height[2]))
+			return -EINVAL;
 		u32 stride_y = ((st->ifm.stride_kernel >> 8) & 0x2) +
 			((st->ifm.stride_kernel >> 1) & 0x1) + 1;
 		u32 stride_x = ((st->ifm.stride_kernel >> 5) & 0x2) +

-- 
2.53.0

