Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498083;
	b=1MJ1sQQdeviJm6oUAUpMexRYSckPTR67A+ZssBs/vNP7eOS+uqmur57xvD8DWtYwS3yk
	 A4/dbTR/H2PSzSxkTALHI+NgJwf2ao2QzpRvpDUIX57DXAfulFLOr+SBSHPxcNvu2qA8J
	 LNB6Dd0IY4fylHrdyGuJTdeqTBEJD6hWErWTjq5QeFQDW2U6JOxX6FFExKzSfTbcw8qf3
	 CxlVL4IwhrglKKTUJyABlHkVtDReOLay3tmhoQX17LW+S+nNeUaegAzTCaPr2wJ6o3/Q4
	 J8LwmVMviyGfU7BDwHlOntX6tO25dweeNySUBONyakNbNEQWbBmzq55Wr7MnG385u6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498083;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=gBvxTzbguebNjnC02g2/kJ0zQysXWpDFkTL1fjYuxsY=;
	b=2b0uE2g6M+/zxFGZfAj9F1FSZgfos6wD8kYnleeNeWic+LosUK7HLrc635LMyHGK7h3B
	 VkhQlBFout8uQJCA4/WOi69GamHFiEjXI/CBH/HtHwWGThisxrD4Wr9eYCqlCXaCNHDuT
	 faHgZMmevsg3oPjEIXcEBzZeGHtK7lIC+H+Du28g1m2C8DBqBtU8fys6kbLKSFoM3l7Gi
	 r3AMBFz+s0SrZ/TprQWKuqCyWsBxjSfFaNybRHCkksRDb7LZ4p8zCpnTxW4m6vKvU5fKP
	 6j/DGd/bDc2Fx0yvtyKNn/XA2JXC5dXuW8l47xtnGqOvVYnRnANWyAuZH4f9K0Lwp+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TUNCLQiy;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28442606A686
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28442606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TUNCLQiy
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8f262056765so2749454b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:48:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498082; x=1799102882;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gBvxTzbguebNjnC02g2/kJ0zQysXWpDFkTL1fjYuxsY=;
        b=AGF1OEpc0opOVzDFi/2fKBGdpU6SdUaI53VonL5c/CCBHHtNDYpn6CNj30DZjIEjLw
         Kh6N+JFVR53e31VeGlw2t+NPaPdOEWKysG3WAsjIIyAhJ1S7AphgmhbQofcqTeM240uE
         pDCdK24P4dMRt4+W8e1WTLRKRSHi2ISEd4R4dyCXbMfgzc2Eu3oT8/o9mOtlZR76YPOy
         5/Et+7veZ/qmSokDiwPFs5h5+i5fE/Tif/t9j+TqMH6Fqc3yp33hNVAcw0/Nu0nVrzkm
         htlEHUAlXwrLDCv/nqMcIzFSIbtYIa9IRuMypNV7GbtDJRRRVF/zbONP4gNclYs33kAe
         Xp3g==
X-Forwarded-Encrypted: i=1; AL+hErFw8fH+aKvzE3kR6u3sNP/BA9I6lvHWFEXVD/AYdYJs7hAO2vha/FvcayymnvkjFgMDI2fA630MCABSZJk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHoF3Ge62auGr58L2hAKheoFyERDuZ70cZkuLgZfCcUkscGiP3
	pIIhufLYw4ih+01N/JcYg3MUU/iaRC1TQSw6P+GO3CZhZ6MCHK39iabEdue4VE5KeAfW2Q1KJFY
	qq+9duHxCIHiWGmcWqUvSeDvUVNAZPCVt+Q0w+wwM0WFwoHUrdWB9Tji6FF3gdVC+SGmWygAVSi
	h67EZzhRYqMWqKxgQP071Ig+FpEBeADhp7KYY7Lp00Jli7r3hP0+UrEShCLQf7oBRsPmYTsZGTy
	snyI+MU9mR49W0l
X-Gm-Gg: AZFdTZdfHERz8TGNNuD0kgHX6pBew7eE8YOPpPlWhUZ7ugTuLro4n9EONYNw7DDgfa1
	sm+BI22XI6+Lr9HPdOuTUB+qtr9FYdVAGASYdFWi3A2Ny8ZTxKmUxypPkWOcZYhbIhuCJN8hkhq
	MTrRolOGibeJH0vTJjR5uwKDpRztu+s8ZCK5GyCayF7Wd4AL37vvZdYJjH7DaKfC8X+rOnaLC8f
	dP8evTFsheXfehL7er3wyhFrnXvwDuGGxl9goweYo8oyCUAHXuoZfIQQrhz2jB9OjhZNEIBAaWZ
	KbueCcGhYk+uyYA8nDod97zsoKKlNcRAtc1v/2hkJxG2AGnDOAP1fyVK/aJcmD8pjAfP6A6ZJ+p
	dzaah/so4AzZh5tIP2crC+pfudJ0npT/z+o8GxpwMXJJPLy1zqw/gTHhiwCzdhfdWq6+gj/HYfe
	1PQfKusyRLyg5OAbyVIfVYzLnvXdbYV91lUTB84Fk929s=
X-Received: by 2002:a17:90b:57c5:b0:3bc:4d11:5def with SMTP id 98e67ed59e1d1-3bc4d116f89mr5900048a91.40.1798498082357;
        Mon, 28 Dec 2026 14:48:02 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bc2b8f716fsm10025400a91.8.2026.12.28.14.48.01
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 14:48:02 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-560807ae4a0so70566341cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798498081; x=1799102881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gBvxTzbguebNjnC02g2/kJ0zQysXWpDFkTL1fjYuxsY=;
        b=TUNCLQiyy13NaaOCcOojsfNDuxAv5zY9fjzi/V44zFgiJsMos7QpCluEaX+IE3vlq5
         KAze0N726hBX0UcBDHc815j/v6j0M1cNHBEOVX+Bm2jv65RIKSVj/Khg8InQMv/jXFme
         TMhSuNhRre/zx+7HFoDfek7rAEQVUIF5NsQwA=
X-Forwarded-Encrypted: i=1; AL+hErGrzSyZ0NAfFOf/39tiCws84pQm9H2kQOef1WJzRO9OY3otI+WLNpBg2hpJATX5rg+gO+a/4+wauLwyshg=@vger.kernel.org
X-Received: by 2002:a05:622a:ea0d:10b0:54d:ac62:b7f5 with SMTP id d75a77b69052e-5608f42f28bmr272105821cf.3.1798498081155;
        Mon, 28 Dec 2026 14:48:01 -0800 (PST)
X-Received: by 2002:a05:622a:ea0d:10b0:54d:ac62:b7f5 with SMTP id d75a77b69052e-5608f42f28bmr272105621cf.3.1798498080770;
        Mon, 28 Dec 2026 14:48:00 -0800 (PST)
Received: from vertex.localdomain (pool-173-49-113-140.phlapa.fios.verizon.net. [173.49.113.140])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5623f78a111sm23376981cf.14.2026.12.28.14.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:47:57 -0800 (PST)
From: Zack Rusin <zack.rusin@broadcom.com>
To: dri-devel@lists.freedesktop.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	linux-kernel@vger.kernel.org,
	Martin Minkus <martin.minkus@gmail.com>,
	Zack Rusin <zack.rusin@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/3] drm/vmwgfx: Fix the FIFO space check once the FIFO has wrapped
Date: Mon, 28 Dec 2026 17:47:46 -0500
Message-ID: <20261228224747.1196706-3-zack.rusin@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228224747.1196706-1-zack.rusin@broadcom.com>
References: <20261228224747.1196706-1-zack.rusin@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Once NEXT_CMD has wrapped around and is behind STOP, the free space in
the FIFO is STOP - NEXT_CMD, but vmw_fifo_is_full() still counts
MAX - NEXT_CMD plus STOP - MIN. FIFO reservations then keep retrying
with fifo_mutex held instead of sleeping in vmw_fifo_wait(), forever if
the device stops processing commands.

Fixes: fb1d9738ca05 ("drm/vmwgfx: Add DRM driver for VMware Virtual GPU")
Cc: stable@vger.kernel.org
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_cmd.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_cmd.c b/drivers/gpu/drm/vmwgfx/vmwgfx_cmd.c
index d932e38d7942..209401678784 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_cmd.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_cmd.c
@@ -191,6 +191,10 @@ static bool vmw_fifo_is_full(struct vmw_private *dev_priv, uint32_t bytes)
 	uint32_t min = vmw_fifo_mem_read(dev_priv, SVGA_FIFO_MIN);
 	uint32_t stop = vmw_fifo_mem_read(dev_priv, SVGA_FIFO_STOP);
 
+	/* Once NEXT_CMD has wrapped, the free space ends at STOP. */
+	if (next_cmd < stop)
+		return stop - next_cmd <= bytes;
+
 	return ((max - next_cmd) + (stop - min) <= bytes);
 }
 
-- 
2.53.0

