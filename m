Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666039;
	b=GnanGLjwCQnJGoygNiFMAr6+pR3didEKsRM/PQulG6v35RnY5fQhSYPoDz61oMLXcWoE
	 vC2ZvtyWM1lP/2UtkK/PcwUlu5S5foZEqeV7eJQR5RuoBjWogeZmlsREwvrqa3VPBVCa0
	 WRdpALpgpAOw22b1wSL44SiiWSb5dM1xZC4wgQe3x5TI8is+OL8IgZSuEzhFpqsuDwgNn
	 rxFWPh5LQtwbl9/3AFd0/Y1iL1+KgPq2q2Eq41UKVKoQSRFr5fE1loLat93XL8d5w1jyx
	 hY98vJoN2UPLEWj+24s+d6GRwlJn5H/iP2ydzHj/NxHW83lVXmz9nDJCDl4nyqzY9og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666039;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=8qvHyddqO/YoQxfdL9bwLVhLKxK7LFdvyZosT+77f1E=;
	b=cl6rZ5zzmYfvofc0VmEi5jQVHQEQWoUDV+FJoNZ4iUZkQ6btOkHDT7BXm2FTnf35Gq2e
	 ozgAHibmlPIbnRklVaHJ5awwe/NWJJ3d4+H+aBBmmgyHOEG150izN3CqVP4BGaoglU6sH
	 uBGpS+dP0rcDkNvFofmHXJ/4LhyhqilaHqPomM9PdMzeTruS0FSkyZDxGrBdAUjubwTlc
	 3BouVrFWWyi0C8dFv4+qPsD4SnYULL9xx9Q9donJQlPPsJgwU9Rdiq2h3VBx1m2TBrtSe
	 geiADktNOaU2KgHk+3eXQkvGOOfZQQ6Aa6Bv1FVTafjaV3MaODMG26TFb4Jf3RIuuXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSX1LtZJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD2A9606A6BF
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSX1LtZJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA2981F000DA;
	Wed, 30 Dec 2026 21:27:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798666039;
	bh=8qvHyddqO/YoQxfdL9bwLVhLKxK7LFdvyZosT+77f1E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=aSX1LtZJKzCRRQVXYZfQaXJTNoTh6m41zhj6D9mNtih7KL1STfo2fVX74dvWV4Ps9
	 oRbr2R4rZV+YpeQ6Hkz8aHdi5KQtYXRKrC/haamNRDNs1euR9qn3+cRSlxvIU7y/4M
	 Xq2vcjqjILEhODdwIr1QYy/Kf9wvCzse9N6lz9ic7tWJgyamajQ/ARnn9s0wsOPO9G
	 w+00wmHJfAEvKl/AyWijfaJOAcYIFEKynj2leSiAAV95FOVrSnHbKDLJ/sUpn0S4PT
	 rk49Ki9gTsT3xCLbPdPfs3JGqrmLPLbYgLCl3nSAY7lDm/lwPVw0xC3QJt+FSKpGHj
	 UK059iMHMjw2g==
From: "Rob Herring (Arm)" <robh@kernel.org>
Date: Wed, 30 Dec 2026 15:26:30 -0600
Subject: [PATCH v6 19/20] accel: ethosu: Reject IFM broadcast on U65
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
Message-Id: <20261230-ethosu-fixes-v6-19-3251e7b58fc2@kernel.org>
References: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
In-Reply-To: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

IFM broadcasting is only supported by U85. Recording IFM_BROADCAST on
U65 lets a command stream reduce the dimensions used for IFM bounds
validation, or skip IFM validation entirely with scalar broadcasting.
The hardware does not implement that broadcast configuration.

Reject NPU_SET_IFM_BROADCAST on U65 rather than using an unsupported
register command to determine the memory accessed by an operation.

Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
Closes: https://sashiko.dev/#/bug/linux-c74c700c-c823-4b8d-8c90-14842935cdf0
Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
---
v5:
 - New patch.
---
 drivers/accel/ethosu/ethosu_gem.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/accel/ethosu/ethosu_gem.c b/drivers/accel/ethosu/ethosu_gem.c
index a09480214b7b..955299d27270 100644
--- a/drivers/accel/ethosu/ethosu_gem.c
+++ b/drivers/accel/ethosu/ethosu_gem.c
@@ -1266,6 +1266,8 @@ static int ethosu_gem_cmdstream_copy_and_validate(struct drm_device *ddev,
 			st.ifm_upscale = param;
 			break;
 		case NPU_SET_IFM_BROADCAST:
+			if (ethosu_is_u65(edev))
+				return -EINVAL;
 			st.ifm.broadcast = param;
 			break;
 		case NPU_SET_IFM_REGION:

-- 
2.53.0

