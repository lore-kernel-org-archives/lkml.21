Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921565;
	b=JrDFPUXvX2uWB+sNAQzAfjghJkzz00TGj3mC+oomncieXGGWSAGnlPyJgwgn0CRo947j
	 3ZO71vgapMT/1RTE4FuZ0iMi7vE78a5ds6Eug2umUCiXQIKri/rl8C8c+AOmca3+SP0q/
	 XUfEBRvRU+RMTqEjnqtz8wfit5AhTQMndT1Qtt8ngXRwBWL6bcsgnAOUIw1pCXG0xCjF2
	 MAaIptxCp87ddb3qICgqTbcRtx5TKI3Ep1BSt8lYjaP962o4zOfsU9tf6gDL/RR5xkigx
	 xjZuceg/zlanwMnHsmjUsX4KW3HynKRAojQ0gInBMkq4xruTtJBRAwu76s3sEfyEy6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c2yfz1/pasB3TahsoY8+TOqfUft7RrUQXuoNY/kJiSM=;
	b=yWeXL0PHGJkwURjL9lqG+/j1qSKaoievfrsVCUBHJU8f50kKGHxP8ROkPfjpltjDDFbV
	 BlKU5pxJpbd2wIQRtQTF6jt6xJ//JNbHuVCcKrIzqth2z0RJ1tKCDFczE1jhbFYjABhA0
	 uSaNjt5Zz9rbEdJkyvXXzjSBpWMlF6rX4/1s/BfkLjzlLw61dyjGK91xZFWHb8lOBdmpH
	 BgQskHTAK9a8ValxyrGdx7rssFUuROawBKV9m7QlH2bT1T/MCpzagnVNk5+qO10NOO934
	 QSoCIbhhZuODJjk7tB+YBnEoCv3/fbxKp9NJHJ5az8e5zGg6ifrgp90g+uqeBRtopdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=d0AvgXUp;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49297606A680
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49297606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=d0AvgXUp
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ffcf1681so91060c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:52:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796921564; x=1797526364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c2yfz1/pasB3TahsoY8+TOqfUft7RrUQXuoNY/kJiSM=;
        b=d0AvgXUphrVjeemkCgjOSOWfmdJATFrB4DQwqRBJzODOBovovGQoKH8rExdn8Y8ZQc
         JvE9hUMBiP04eXPvRB8lc5YdKBA1fDXcHvsRPcr4H6KxrnRRzGIUODxHPxnDvgl9gcYh
         tnl6L9CyEaO+aTuKbs30g8Rc8DV3pd/E6ci1U3VHt7zXNiW6oO9zpz+DcZ9O/tCgWifH
         cmH5f7LGXJWD7Nvk4OAL37A0oPA5Hci7/GqK4tlP8WmOD/1bFjRz9wLtO3mRDmhqe+R8
         Vle4RqA8c8JQUTN/lHOl/VLO1I2qMor0t5dpYmZInm9s7j01JV7my89n35wzfu5D566K
         P1fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921564; x=1797526364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c2yfz1/pasB3TahsoY8+TOqfUft7RrUQXuoNY/kJiSM=;
        b=cB4zYF48p35koY47Mt40sn7rewXkL4QSHdvQVBSzv9z9dLxCG3e6yc96et9uEsz1yz
         3NLiR95gm3GjhMYT8azs/6C9IcBDNN/VQ6EZtA00PxePwBSgD7c81s/c8DeAZRwDCLnO
         G9uKVGEUYMsTuG75aSBQE69NoAVAkTqS/pyQ2deXpYFvd1xZIdt6tdxmPY5U/GwLdDcT
         Z4ouZGYSIy3qPvL3o20rR8JUFb1Hncx5Ua+MnPgcI9mGT9rKcpwSss7yDm1otyElHq5E
         Y65OriQo6jhlfeUs+sf3AyF/tvwG02tpKx6otfa9X57IZHIUehQar0d6pBPiwWaDUOZL
         GHDQ==
X-Forwarded-Encrypted: i=1; AL+hErGfu2b8KURo/EmyBMeWZdS1Aee4diOPrQYK+2n/5wmPBme5COnQDV47/9nBIqCWxvL5Y7odm6A5n2IUqPw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CUFB9+H54jxIqgsTnFQwM1QnCm4Xp71k7RvKaclIBe7sgjGMC
	QSuUpNeyMGCe3hzH/UWa5xx3jDTxd+PUn9eSQSidyC/TfA6sxzvx+U9kCBONyK/TDhE=
X-Gm-Gg: AZFdTZcnghrDbXOThBkTObZAyXxTuBPy/saRRPI6AsDqRH0dHH9RAV7cRzVQVr+kb38
	9s0GFAw/K4pFuEJoPanhuVQbLDQL5X1rAYZhyLdXx5oAWyiS6lflrRbkHK+Vk4rvTZQ8CyT7Ugy
	R4qtLdyENlHyzqevI3jf1dxI1TR1TCQFz+vFTQhOXJtmEITsN6FDrWyVUR0zFx0rN/KzOJHOd9z
	Hf/gGuLTO9Zle6zY6DIFJWqSDyCUeIR2vsQr2AT9nvO2v7LRyuRDZ9CvbRFrwgiTEUPAeDI4DsA
	1m/si79ClrifYTMOvRSAiSCIVqISa7RiMtXZlsurwkrCVybi/jDt9uOItkqP7aCIzjBAmqXXwTu
	Z/WR80tji35H2fj4Vxig0JDj1nHWl55lWjTdADTEH4gRwI7E18p/SNXND03cQVkA4kqJoXldLCW
	b/hZ2XN/HSowep2EZzTZWlmm9rXobGHjDoVGftfpidGljvh1iq5atfvG/Ce21mKEiWKBl4mXEoP
	vIEB+JyAUgyR+G9ZLIg16IY/As1gJFS0lD/7iVjPm7Scgzvp5mAq2esuckMdwckCA+D3QnHn/+c
	+H6kKCy8O82vpQpgeoMGCdcBeYnz9vxwgMkYCD6DbMnqFuNKNlVO
X-Received: by 2002:a05:7022:29c:20b0:184:992:c9ec with SMTP id a92af1059eb24-1b614dfad84mr139032c88.38.1796921564083;
        Thu, 10 Dec 2026 08:52:44 -0800 (PST)
Received: from nagraj.tail8a2ac.ts.net ([2401:4900:894c:e10f:3b44:3f7a:4fad:eddf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b614b11af1sm627888c88.1.2026.12.10.08.52.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:52:43 -0800 (PST)
From: Sumit Semwal <sumit.semwal@linaro.org>
To: christian.koenig@amd.com
Cc: phasta@kernel.org,
	akpm@linux-foundation.org,
	kuba@kernel.org,
	sumits@kernel.org,
	linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Sumit Semwal <sumit.semwal@linaro.org>
Subject: [PATCH 1/2] mailmap: Update Sumit Semwal's email address
Date: Thu, 10 Dec 2026 22:22:26 +0530
Message-ID: <20261210165228.111290-2-sumit.semwal@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210165228.111290-1-sumit.semwal@linaro.org>
References: <20261210165228.111290-1-sumit.semwal@linaro.org>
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

Updated to point to sumits@kernel.org ID instead

Signed-off-by: Sumit Semwal <sumit.semwal@linaro.org>
---
 .mailmap | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/.mailmap b/.mailmap
index eea09e36f852..e4250c2fae9b 100644
--- a/.mailmap
+++ b/.mailmap
@@ -945,7 +945,8 @@ Sudarshan Rajagopalan <quic_sudaraja@quicinc.com> <sudaraja@codeaurora.org>
 Sudeep Holla <sudeep.holla@kernel.org> Sudeep KarkadaNagesha <sudeep.karkadanagesha@arm.com>
 Sudeep Holla <sudeep.holla@kernel.org> <sudeep.holla@arm.com>
 Sumit Garg <sumit.garg@kernel.org> <sumit.garg@linaro.org>
-Sumit Semwal <sumit.semwal@ti.com>
+Sumit Semwal <sumits@kernel.org> <sumit.semwal@linaro.org>
+Sumit Semwal <sumits@kernel.org> <sumit.semwal@ti.com>
 Surabhi Vishnoi <quic_svishnoi@quicinc.com> <svishnoi@codeaurora.org>
 Sven Eckelmann <sven@narfation.org> <seckelmann@datto.com>
 Sven Eckelmann <sven@narfation.org> <sven.eckelmann@gmx.de>
-- 
2.53.0

