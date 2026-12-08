Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721606;
	b=p+7PLUpV/NV8SCzeIJsmo/MiC6hZHxnS17T7cQPHGxzDizaLL55tKq2BftyTHP/5Mfq4
	 K+ainWOlrXiHJaCoNQcUi0HWElZC4KSrgcmgbor/w14Bynod8oAGfrkjmbVhiXDSQj7E6
	 Rm+PPsnSgcLdwIvgoMUjKOSSSCc7QsAGs/DiGhA0njK8dRTj2fKSWhChTHs6tzDU0i28w
	 XA7paLg90FkLMixPa0KToQUEhTypR7I8X+p1yX7aElJ7CHLuYzokvetQmeM/pG3tATFoH
	 wLrcWo5dLjtg+dDFdw6eQvl0s0b7PWjfnyxa1Pk2VLOsnYTQO/aA84XMdLWkgwq115g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zgO4JRghqliRBNmemTzL7kbeKsBQRYEfi0Ht+5I9Jgo=;
	b=hlM4iQVYLziLjXfDvafxbE2c5cdje1ukdSgLhJZj/+al5dMx6LPUG0qZs9gfiWpPEZo1
	 E9DEV52lkeJr7G5YmRruJLNfpiUyppl0pNNBC8mJPEWcyHO0kKDB5MWWAg9/w16t4E6UW
	 A9sl97lGgaP3VR0+gP/1hStxIJDTytA1tlZ8wS4c8sgj029igk0kuFMgpcpRTrSUKg3C5
	 TNoFUMdz9s0K5WBHkDA1tvWOmZyRsPVvA4hdi/qlKnrFEj3BqltQHB+nEsLPgQ68hAMdl
	 Y//5zNFGxU0cjmlmfRtmbOrP2NVAjPNymIkY4vVCmo7Aqx3Hc0Dp+WbBnHgZ/u4NmCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Sa/XGUPS";
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B72C7606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B72C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sa/XGUPS
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f03eeda984so24754185ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721605; x=1797326405; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zgO4JRghqliRBNmemTzL7kbeKsBQRYEfi0Ht+5I9Jgo=;
        b=Sa/XGUPSwkb/rtRfibxF+nKNP2GM69aqRVKgytqKNxlniA2VU1moIuCzOcMkL2QJ/B
         hHOjzmQUIgxzzGR3RK/+bGslcYL1avEK+53H2V+VY9Ye3Ma8CcrHS91JSe6Egumhp0o8
         KApGh7EpiFwazJvZpsKNmUhPDd0jQgCAXUo/O8rwBZtGo9EZOnvk7RErqjLtKssX4XlV
         z16IF+JwBI2Unze8iDEE77hUxXNAZ1kTdmo/Saxcei2082CE3NDfn0S+X+zWRT58DKGx
         LsNLlegGJAYx+tiCOeNE3P7KYb/tGosAv68WN4cqAeUR63bIG0HZI25FZLVdFbMuYLA+
         UtHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721605; x=1797326405;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zgO4JRghqliRBNmemTzL7kbeKsBQRYEfi0Ht+5I9Jgo=;
        b=pjgIbJNqRdQYdsyd2fOqvZ8kGZgSRSQw5p5htyUCgBF+Q2HbOs8O51P1fqvw/mtmk3
         FmHvpL4+U6CnYCdj7iU4PEiuDeSX0vq1fIShaq3rGZTD4wXE6gDFjNcvFdGyj8qkeAj3
         1fZ8vCejvh61F2zLOwFwDiNlIceDcvY6J0bjLjc1NPRmzePWNqOZUjNtEomAXid1yjVm
         chVUjsvkqTSkBTd4hr/pojDItsD10rxHCf3gGQRxtVoFp1AONriUUn44vqLggouunxkp
         9pQLJqhgzG432CL9b/t6xE0FMWGYtlifcJHlYyExxxz3C4AlDIEd4YK94ngOgyt/6u+F
         BhGg==
X-Forwarded-Encrypted: i=1; AL+hErEbmZxjgo7IFnKlGg9R3UBuQg5d20PX9QcxBymfMeNjmjfvlisHI4iWrVbjyTle1o1bHlN+aDRcMrCADhQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAu7oTynV4K2clSqG6k/A3MH/4zNWCRjSBc/kRpvYziHzjcc5O
	9hQa7BJzo9BK5aJgi8szFSiPeOUcsEK3Xb5dFacRAD+9K8J1/ercQjQu
X-Gm-Gg: AZFdTZc5oclZBfoWCwgzkDsoE1nPSd9kQinpVIO/2a4ulqtQ7Kq4qEbAdlDT2rSs/PU
	IfztFq3mSsYucgNdCCvgstf4L8aURH9anbj7dQRe/m+330Z7DTwll9saKphDdmP2D4LIbmThIPN
	jeZ5wOBQgpE6LH/sYXYVXhsuCmWOspdDDW7eg8bKI4k5Jv9gwnLh5Qs+CUzFVljvZNMhIcsIufO
	x0gR7/2Abw83Eh42ua0+1VBMPgYEAzAZRABbkdzG1MAxevDrCeCQqSvxAGFiyK1vhxlG5FAwRTK
	Qoljp06Sc4pAUZerDGmR5hwYwjCuygdHORswLmygIs4bX9cwH756TlL7crrVpNM5q8Yi2VeEMV1
	5/2u+xn3r7E11CiNZ5qv/ssXjWahTH+bG7j9JK53tSpW7ZuCpl6X5LyRbelmq/1ojhN+AX4e5hS
	2IumpkwdgM7lr958JoXxizPDEbja+2ZIkXIkK1F8dRAocuH9zH8pmScMP6ytqOkHLFCG0DuC7h7
	QFd4rOYeICwPokTvHydc3coSHp6hjI2uW24Nw7N297M0eZkq0ytfPoq7EqFo+xJplKkx5lagWdV
	xqF1+VnhYiN974UHy7LLki7yIx2Ug22xVlYO
X-Received: by 2002:a17:902:e54b:b0:2f0:4168:fb35 with SMTP id d9443c01a7336-2f1ba1457bfmr139204345ad.11.1796721604951;
        Tue, 08 Dec 2026 01:20:04 -0800 (PST)
Received: from [58.206.202.11] ([104.28.215.69])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3b362d622sm30943015ad.17.2026.12.08.01.20.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:20:04 -0800 (PST)
From: Wang Haoran <haoranwangsec@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>, dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4] dmaengine: reject zero-length scatterlists in prep_slave_sg()
Date: Tue, 08 Dec 2026 17:20:03 +0800
Message-ID: <179672160323.22232.1845051240010677820@whr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

dmaengine_prep_slave_sg() forwards an sg_len of 0 to the driver's
device_prep_slave_sg() callback unmodified. Drivers that build their
descriptors in a for_each_sg() loop without checking sg_len then create
a descriptor with an empty transfer list, which is queued as if it were
a valid transfer.

A zero-length scatterlist is meaningless, so reject it centrally in
dmaengine_prep_config_sg(), the common funnel for
dmaengine_prep_slave_sg() and dmaengine_prep_config_sg_safe(). This
avoids having to add the same check to each driver individually.

This issue was found by static analysis.

Fixes: 16052827d98f ("dmaengine/dma_slave: introduce inline wrappers")
Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
---
v1: https://lore.kernel.org/r/20261026115113.3359939-1-lixicaicai@gmail.com

Changes in v2:
- Split the two independent fixes into separate patches, as Frank Li
  requested. No code change.

Changes in v3:
- Drop patch 2/2, the issue_pending() guard. Sashiko's review noted that
  rejecting zero-length requests here already makes the empty lli_list
  unreachable, and that the guard's early return would wedge the channel
  by skipping ls1x_dma_start() without completing the descriptor.

Changes in v4:
- Move the zero-length check from the driver to the core
  dmaengine_prep_config_sg(), as Frank Li requested, instead of adding
  the same check to each driver. Drop Frank's Reviewed-by since the
  approach changed.

 include/linux/dmaengine.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/linux/dmaengine.h b/include/linux/dmaengine.h
index 805668fbe437..b29b86124924 100644
--- a/include/linux/dmaengine.h
+++ b/include/linux/dmaengine.h
@@ -1075,6 +1075,9 @@ dmaengine_prep_config_sg(struct dma_chan *chan, struct scatterlist *sgl,
 	if (!chan || !chan->device)
 		return NULL;

+	if (!sg_len)
+		return NULL;
+
 	if (chan->device->device_prep_config_sg)
 		return chan->device->device_prep_config_sg(chan, sgl, sg_len,
 				dir, flags, config);
--
2.53.0
