Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338931;
	b=J79+GVM3bx3yVdFAbRU7mHLoaAJbefeNLM+FvdaJTMjWAvFmVBjDGSv07ZEQvP2lqn86
	 bCzhkWg1/ACZTOTWS28HmD36b7JuaJ7l5xkX/vEG1GOV6qbKh0ksG2dc3xbqp/3x8yQVZ
	 0Ad50topV1dyuuWojKc6NHdt5VO7fhhsKZp5jUyFVOSaEeW9zqzsPgUfS7Lr8CiX/uGIv
	 pQBHsBNX4QZoH9owOsyWFHQKAnmvcchZbWN2usu09gx5pKoncyRBTio8UPt2JVMluSLFh
	 niMGUXVZOLaZxqrv/43SQ5w/K/Nvg3LSszeuDXxDzQ5SgTNHJUXDOuLAUboDC40Ndgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KNOm/qR86K/FA+ipy6HnaDJdJgtDS4qx6AD3f6d9byE=;
	b=l5Hims4UsBuHj31LxSUSOhWYzpeBlyIxkQD8f8YvWSxUbPDBC/xoV8YkgCygRH0ADmuA
	 xefes+cqH3tU9ZQO0LMnVQhqeAHsJktgeCIfasybujgCgNflp1lyVky2O0E9WgAnNPD/v
	 48OUMNiDoATH1pdR8a1jvq/nQHn4Oqo6c6+yaa97tRPpS5ITil7aTrj7gVN/b9oGZDqwT
	 c5aIHdHN79UuCPNz5TrU24wcyoh/3NJsOZLjfv+hlFCavYFZIyMDNd904cL/3XD44VQaT
	 Omxp64ne/jmfo4S1l4KJd76Ua85LFQjGrJiPJp3RPLHm/BAQ1yeD5tPgn595ewpIh7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHnqh1Xq;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DCA9606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DCA9606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHnqh1Xq
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so508860a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797338930; x=1797943730; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KNOm/qR86K/FA+ipy6HnaDJdJgtDS4qx6AD3f6d9byE=;
        b=iHnqh1Xq7fues8v4UWkmOyJYsAWUbNzc8kF0cTkT7TjE0Nl9cYy8E00bZZSoI8JLGm
         tlgwJI7INoITr6cqYO5a153eIckI08cfCk5qsSUW+AEjTgl7IVlqUbc+KIsbVaONneIq
         UKxGjSIVfqyXtWSv344bmp07aVHyVEVWUFc0e5wPgJHfMnHeuhP86e7gh6FTa9VuGrG+
         wL2VKKrQefzz0QT61GoV2Kz8+KveL5SSrOQWbpnFozNNDKX78AE5joeIzEr0C8fjFAZG
         +fIlWIjct6faXt6TyaXfTi7tIkoeizI81ICbaY01rvQYeBmsqnGUVOK7lABmueqmXshZ
         IRFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338930; x=1797943730;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KNOm/qR86K/FA+ipy6HnaDJdJgtDS4qx6AD3f6d9byE=;
        b=gAezVAFBw3rYnJXXJ3tO0wpShWx3AYXB07Smvcc3e9RIydZzhUNPPDsDsJJivw8hav
         DCeleIqN//vxjSoTmcAhePH5rbf8SrvazqIV+CBmhqrx1+VD/RRlzdofraQIR0pRs7bz
         lL/fGCV8+VOwwYuol7jPC8VD65XqSYAENMjPuBSGX5nfa7++nUg84FpWJSSz1iThe50g
         KRdh4rAJPHL14mHrrsinUN7qgpqdXy8TUoKuF9qzRLK/3JbJMDclUskcRb/XLBylykC0
         PyPqT+rJfIVUKgAU+1FrRMlrld6OKXB69OLlAPsGCOzcMBGtwmu2oWbUZs282gHGIF4I
         3etQ==
X-Gm-Message-State: AB4q+uFSNv6C73qsSEUVzVC74ijxlEpPBNyVdb3gI83Vq9N08N35CHLX
	r5yUIXGEBemIy4aGHyGBky7c6in/Q3+xD+6/jZksmIcvknqq5GY1wtO2
X-Gm-Gg: AZFdTZfDLpBoszXcnkQpBlxWjjqHwCmivkaxk7cHYhN+dSMCuApF8TbCnmf0WYO3Deg
	U4XBR/DpCpPp9ih63WAd3E+VG3/2yIHdQ38fSD03x9u6+xjFZncTN3Oav5TBXNmZBB441AXGwdw
	/RtfKb5eU1GvZMeBPPlZ/IjbsK48zi8uUWY+rEFE8woQ7rZ2tiGAPFNeRpkZriJ5i05cko5UaY7
	QoEsV40X6yftebUpLMri+K2xBbmW53ykpbjEDCzO4aecNIjVy2QNxJy7hpbWUrDJsUGDrIx+TJD
	EJcEo6pEalJG1uUdWT/2KGI2FxhzESdbCpYnOz5pGhM7IJbo+rHsOyXFwnk6My2uXLL1M7wcrBW
	ooS6txiO1H4bCDk3rPA2ySBPy3Ko20NSZkpG9r8LIxb6BBeoDK+takJ83BMcvjzO7Ab6folyFQm
	vPRguraQlxe2kjfJdcFfcEc+UH2n5kGlHFBYrJ1PZxpI0ziE9sTRB+nw3aYl4rxtCc3YMWDhEX3
	aeSq80Wdtod6/skKno4mT3t0dc8+McI4ZsvVoiUz9neS42Cn5N5KSmrMqIwYqAiSs4heBDnNnF0
	1n48r9LFZ6+kqwXMmgjONECxbpAlOkU=
X-Received: by 2002:a17:90b:5583:b0:3ac:6fcf:91d2 with SMTP id 98e67ed59e1d1-3b8e9fdd183mr7665746a91.19.1797338930359;
        Tue, 15 Dec 2026 04:48:50 -0800 (PST)
Received: from operator.. ([59.152.121.5])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90e89a9sm13917395a91.0.2026.12.15.04.48.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:48:49 -0800 (PST)
From: Ashutosh Yadav <yadavxashutosh@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Matt Wardle <matt@mattwardle.net>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH] staging: media: atomisp: put trailing statements on next line
Date: Tue, 15 Dec 2026 18:16:37 +0530
Message-ID: <20261215124644.41395-1-yadavxashutosh@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Move trailing return statements after if conditions onto their own
indented lines to comply with kernel coding style.

Signed-off-by: Ashutosh Yadav <yadavxashutosh@gmail.com>
---
 .../media/atomisp/pci/hive_isp_css_common/host/input_system.c  | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/staging/media/atomisp/pci/hive_isp_css_common/host/input_system.c b/drivers/staging/media/atomisp/pci/hive_isp_css_common/host/input_system.c
index 68b0ad27615d..a9b493fb8ced 100644
--- a/drivers/staging/media/atomisp/pci/hive_isp_css_common/host/input_system.c
+++ b/drivers/staging/media/atomisp/pci/hive_isp_css_common/host/input_system.c
@@ -421,7 +421,8 @@ static input_system_err_t input_system_configure_channel(
 			return INPUT_SYSTEM_ERR_PARAMETER_NOT_SUPPORTED;
 		}
 
-		if (error != INPUT_SYSTEM_ERR_NO_ERROR) return error;
+		if (error != INPUT_SYSTEM_ERR_NO_ERROR)
+			return error;
 		// Input switch channel configurations must be combined in united config.
 		config.input_switch_cfg.hsync_data_reg[channel.source_cfg.csi_cfg.csi_port * 2]
 		    =
-- 
2.43.0

