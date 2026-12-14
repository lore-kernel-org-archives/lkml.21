Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797286061;
	b=UYdTGi4qjt04BJiINX1SPErTs0cGBZw5mr8ZzGSDM1v/hQvrzM58Rqf8YBx2BxGnHf1R
	 dGCf9DIzQsW3hiPQhoH9ynNvbYEv9INWSTX7tkJGDHKI4VF+AAlnCCSgYSFj8CPFCAP9t
	 x30VIKzZGGYYmUP9DT2RgU35POfO19mEmqzv91sIRlBG6N48iPzTmTUBwMuCM5QYB7SGj
	 WVNasXRzsrWbNK2ZLkFKcq6Yvrxa193HjMtMNCkbx2t4iJ4DmhdeLnmw8+JifmGWGhCe7
	 KSS1mvgv9xcd+8f9X0DVoDHdmEEYvajP0y8vfFPgecagM7/EqZUx7+Go36ye7uRSSCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286061;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6D2OMlDZnqWvXCfNu8fMgQlU7N9n11gxSfQG3PHiwQI=;
	b=kD5XoDjdPWwSY0s6zcEoaX8nwYOAuIft+Cz9q9qHq2+yLPzx9qDrm4j26mkgS9Bw6yck
	 6Ss1Obb48LxRGkT4xmK3NmQUJzBPDCSXQU4opXnYJ68KQ3jul/wsMSLfAtK7A1SCCZwpn
	 M1sACSLQQzHQC4uiVdvEzlG6RoCIG/v9oZ5dwdhaFWQncn7ZzrMH6TQCxuRDN5RNyTY3h
	 B+hilBHmlZhndqnLC3LfA8HzQbP5YRc2iXb1VXhJQFxvpGKieQUWGUusco/3HVFT8D/Bs
	 +dzeQdO6DZ5+P8H66HRm2uB1ZGVbPbCp1RnoSE77906TIqZGwWs6M72CWsnFdHP8wPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAGo2KPh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FAB0606A32C;
	Mon, 14 Dec 2026 22:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAGo2KPh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797286061;
	b=Z6GrA/2nkbyFCrJgHvb2vm6Chrope69/9u5hi0c9F1JHtz+1FkQt8m4CC5kBm4nUE1DO
	 D85mbiV0QmRx/GzrG2AJVe5uVOLimTR56BXyKBuzoTa7pRGjns44ZbiMl1aUC2Oxv8Rzl
	 +xSxprvSS6Ev+yDp9P1tVlgkMjCwxlolCXlVd9lIlvv0T8LSRgoeOo1RW4d5HtpdSsFh0
	 +XuOYVcmM6ufuCzytX4sFzUPdE+NeS4wNfpdCV/gT2H4C7+cy4+8cYL/HKC33427Vv4xd
	 6mShtdiXwVK6PWTu5PRjLtqye4tjdpaxcBJhBfSNSp+Pi50oayOUM9jjDvzSQu6fB1A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797286061;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6D2OMlDZnqWvXCfNu8fMgQlU7N9n11gxSfQG3PHiwQI=;
	b=GZqR5+znBUWoeHsEN77DwW7OMiLj7XoAYgf0UJpn/mgTUH8apuq+IW2l8Gx6JMZ6OpUA
	 Mj768YNzT2q/Tdvt5gvnDkQIA/mXxrD5KnWTLlqrhdeEHWyWoULtSRGg+56t2qdZWawDh
	 ugjg6NucTIeiteXNcmOmmCqHoQjis7DNLIRV4fKWXFQeuJMPN241WRq9hf3lj2qMBkfg5
	 kshuS4tYgO2wNiQiplAaGI4lsUxT903CR4iY0o+DL72beCdlz7w86iqIN1KDC8uU2cD0U
	 tiyTRJe5Nqh2h+pvcBhiQcSorC0UNibQL9fRH7ZtAX4ZaMotdz+BJMrwyCdqlKLNOsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 79D771F01565;
	Mon, 14 Dec 2026 22:07:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797286061;
	bh=6D2OMlDZnqWvXCfNu8fMgQlU7N9n11gxSfQG3PHiwQI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QAGo2KPhIzabEIU1eDNZ9+0LUpcPuuF5vloijdSRqHRPuUMtesa4l1UJaYf0LiDHj
	 8SOGC68xTi8J112TDhKtharbGKIfNarUPodIm+bTeTdmofC63FoxBYDjShn6OExKRr
	 fJYmOeGCLCuYY2O8v2F6K5mpTWofVoM1ROC1hxAacBGxhRspr/hU8yJruICCG4jC97
	 pHxonf+3BgR0R5TIgbuOj0Zv8eqP+OFU2XCGLIq6Nnfdmls8li7cvDCreWZ4VAJ+Vn
	 pPMLqX9R1XRvnf8eaFSMpe7St+uspdBGNqhoRRtDQ2Vei9Jke7gkfh5qIE34kSBl8p
	 ttJD1NqHd+Y8Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 016BA53D79;
	Mon, 14 Dec 2026 22:07:40 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 23:05:19 +0100
Subject: [PATCH v5 1/4] drm/msm/dp: clear REG_DP_AUX_TRANS_CTRL in
 msm_dp_aux_reset()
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
Message-Id: <20261214-drm-msm-dp-aux-resume-v5-1-335e447a02e4@gmail.com>
References: <20261214-drm-msm-dp-aux-resume-v5-0-335e447a02e4@gmail.com>
In-Reply-To: <20261214-drm-msm-dp-aux-resume-v5-0-335e447a02e4@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797286058; l=952;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=fJaehFNouKqkkXvtu/zXv5onlS81+Lrgyrgf3MBigHQ=;
 b=p9mEnizEAg6KmISLDTPJEBRd/Z7KT32m604ZhCMGTGA0NssxdejcRvL3mc5Zh3IYAbOzTTrgH
 /dJOn/gU4eeD9FXcJcmvxTJ8TRMF7VgyV7J+LPUmS7kYkYuhUURRAlv
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

msm_dp_aux_reset() pulses DP_AUX_CTRL_RESET without clearing
REG_DP_AUX_TRANS_CTRL first, which can leave stale transaction control bits
latched across an AUX controller reset after a failed or aborted transfer.

Clear REG_DP_AUX_TRANS_CTRL before asserting DP_AUX_CTRL_RESET.

Fixes: c943b4948b58 ("drm/msm/dp: add displayPort driver support")
Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_aux.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_aux.c b/drivers/gpu/drm/msm/dp/dp_aux.c
index b52393dcc067..c48e19f0b632 100644
--- a/drivers/gpu/drm/msm/dp/dp_aux.c
+++ b/drivers/gpu/drm/msm/dp/dp_aux.c
@@ -76,6 +76,8 @@ static void msm_dp_aux_reset(struct msm_dp_aux_private *aux)
 {
 	u32 aux_ctrl;
 
+	msm_dp_write_aux(aux, REG_DP_AUX_TRANS_CTRL, 0);
+
 	aux_ctrl = msm_dp_read_aux(aux, REG_DP_AUX_CTRL);
 
 	aux_ctrl |= DP_AUX_CTRL_RESET;

-- 
2.56.1


