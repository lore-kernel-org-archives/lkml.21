Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822511;
	b=mzHPlpy/zB1/P6UgZGKn4qup/elRu6WhDuB/2wXWqS2wqCtSJL87GAfy59hO2PIcRekZ
	 kvW4UXrRcQhbu8bt+L+9pkKu1rdl8jwIiHfn16LPCqxtEHWFg1/I+SAC+mL+KmXSLKLUi
	 mX4fgU/6cY560ivFbSR/g2n2fKUeIpuUkPU4VrA/rjI4356aIiGulv6dS37DrAMiP2pA7
	 SJhbkGvJ0n7zFUyLV9G5QG0WWQVBi0ligWs/nJ3Bx2X4SwsTxR0ulepIPfVKCmjtlEnEC
	 FMjLbDa/6YV90m723BmWYBX9/jInkT+Ud1HRSEQZ4gGULdxWdHwTdmMSBzRMt438FXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YMBHIx43UK46w893PAzXDMMLxGuJ9Mx+RQYc0uldnq4=;
	b=3VpDyCvkqmYY9uyv2wan4GryPOrry4A/wJHFQohUn09q9AH2zeCDN5lTQqtj5bTCaJL3
	 6Ymcg/dbFrP+CyotTMOSXEQGHMi0ucfdgCqcbOEuJzzHIsVazyldHDUXhxwN05s3uN8ix
	 Rqa86i5UNXFbnWpm2f+yFbT2DLj6ASwTARyaDqT9eR6qFeRGb89RxuX6BFBQglCUgnBMP
	 HrX2Ht8Bfwpz+LEFjEPvYFbfjm+XXxwbbsNSfmVvcpY/agjSsbtHEeaO34UrlGmlIgDWj
	 SllSxnSgugtb64kPzMLWUSmazZ0dCC/qecxcF+toNCcUcXLUYlnnCJ7oDNtpXlfbkqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xy59PNEG;
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE8D606A69F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DE8D606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xy59PNEG
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-681ff2aeaeaso48635d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:08:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822510; x=1798427310; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YMBHIx43UK46w893PAzXDMMLxGuJ9Mx+RQYc0uldnq4=;
        b=Xy59PNEG9NbtTLkeXzT+gW26Jwkfo5iZ0ZHznk/aVosAUHifQBYtndtLhn/4z677ng
         hg4DBkaZmc8TT9uUsdzd5bbrZ5FKKdELSsCxgvQgMjQWXiXnCdf4FVc9v7crd19TitfS
         zOCvLY1Z0eeHLwbqNsX58Xyl+BRDLG0oerjBbJemUrpWo6PETctyCdU8raRIWm6PlrPm
         SHDoQtNMp7QP2v9g4d/b3I3bBCVaSbeyqQpdM8M/eI5lgk+ADREhZnaKVEDHduJzmac/
         qlNUtzYlJDpHeR52kFZ4aS8tHisIpptUi7yE05B6X3fAgomn27ZXv26w1qJCOdrH1QwG
         SFvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822510; x=1798427310;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YMBHIx43UK46w893PAzXDMMLxGuJ9Mx+RQYc0uldnq4=;
        b=tedpnR8UzeEkE0rZg19i0elGSpeTA+5lFmXSYsmEnUWo4T6sO0G61shGdNv34hkS6S
         QueQFn/oOWDuHumZ1KHzm3VQOk8kVsSceGF3Vvt4yaHooUVBBillbmzuX59BP1hhQ7K6
         jv7KQRhndHvGNcL4Z4VoW9/8oL4W1iDwFEAQG6Sre9v0dTRYMKRQlLXEITmhJQCgafyJ
         F34UU+wBYnJj6IpSt2Crq0Nkj5gCLNZA5OMwjyNMueECp2FN3FNleCJZAYvsoxmCrMIF
         8j1Dn7ZgV5md7vSzEMbqBXD7xfyp0w48iHHEqVmR6BLYHmgltTRLq/ByjZRuDfP44CqT
         d0KA==
X-Forwarded-Encrypted: i=1; AL+hErEIDGiTQ9pNM2+izUzclC9r/PAZuijOnAYgZCHFKd3rD7AtwM+y4+C3DyMFomQSYgMoD7ABbKblJs+PDPM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbY/8HcvGH7KZxEkMtKgr+CvIxE0/UPqiAT8fT5n++w32Gv66v
	ZK2/v5dN2csYuqmCAvVs6Ir8FJhiRU2gzynYFqtqVQTvqerWUQ3fvcVf
X-Gm-Gg: AZFdTZf6W54YXGYr3ZbyTYSUH6XZA8U6z6DsJIao9RgJ3X7AYsgWEPLF4UOnMOPTNsS
	M55ImScryKFF6U6oT3lNVpW9Sw0zPUiYLqtQolR0w2gbIN7ySEA7bN+S3ZESWehPiAW/zZrYAjP
	PLvJ28ynRzIbaUoM+LKZpcBy273ULX4l2SutqTfMMC2aKycLWo3HwCWFw80UqYvfG7n5hRKoMt+
	Cx5F+Sdl4Nn244fYvg0oz8s7PJ/VKMA4FH4jroFBVyN9JiNtZT60PJ9rOzBnWDg0lvAWTmU2mIi
	wcj3VxOCe2whnK5JM+xDZ2kgG4QQe0FsjERHm4tg9zfNWP/2TL85gtFjzncBU2rVC9wd7hXU+4G
	79OEzDXAOERUSssE5lKYPOvQo9LgKHwIdnWSs+HEbHHQXuuGDWtttvDjvUqP1O7IEx7qceRiLrd
	YiPq3xl/UyhAp2igfw7LYzeBTAu+cyZq/dGhNuSN+ZdC344rMIqv1W9LRtfeTZm+umQ7Fdsyq/7
	UM8LG9C5EJUxCTRJmC4PB/E63jWo2Ab9Fit8Mj7sWlOg6sjjT9HZuhwuKdHtk6gFQamBwAVpU9n
	TAfyHYYVe4GO5HrNT/TpTNSO6wrhwi5b9dZX+blgrYxiLXSLDLN5STyIaMGEYFiVa9GU6nGfuMk
	5HVcC1Q==
X-Received: by 2002:a05:690c:63ca:b0:8b8:f6eb:4f84 with SMTP id 00721157ae682-8b8f6eb50b3mr8515487b3.5.1797822510325;
        Sun, 20 Dec 2026 19:08:30 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e5c522sm28532297b3.14.2026.12.20.19.08.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:29 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Giovanni Cabiddu <giovanni.cabiddu@intel.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: qat-linux@intel.com,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Xin Zeng <xin.zeng@intel.com>
Subject: [PATCH 2/5] crypto: qat - reject a migration state too short for a preamble
Date: Mon, 21 Dec 2026 03:08:23 +0000
Message-ID: <20261221030826.2625330-3-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221030826.2625330-1-jameswidner2@gmail.com>
References: <20261221030826.2625330-1-jameswidner2@gmail.com>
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

adf_mstate_mgr_init_from_remote() reads the magic, version and preh_len
fields of the remote preamble without checking that the buffer it was
given can hold a preamble.

adf_gen4_vfmig_load_state() passes what is left of the state buffer after
the remote setup data. The setup data may fill the buffer and leave fewer
bytes than a preamble needs (0 to 15). With a 4096-byte setup the fields
are read from the bytes that follow the state allocation and compared
with the expected values; without KASAN the import is normally rejected
because the magic does not match.

Return -EINVAL when the buffer is smaller than the preamble. This
complements the section header check posted by Michael Bommarito [1],
which bounds the section headers but not the preamble itself.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Link: https://lore.kernel.org/r/20260614130619.2519534-2-michael.bommarito@gmail.com [1]
Fixes: f0bbfc391aa7 ("crypto: qat - implement interface for live migration")
Cc: stable@vger.kernel.org
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
Not tested on QAT hardware or through the VFIO ioctl and write() path.

 drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c b/drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c
index 32aeb795c..ca33e7166 100644
--- a/drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c
+++ b/drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c
@@ -265,6 +265,12 @@ int adf_mstate_mgr_init_from_remote(struct adf_mstate_mgr *mgr, u8 *buf, u32 siz
 	int ret;
 
 	adf_mstate_mgr_init(mgr, buf, size);
+	if (size < sizeof(*pre)) {
+		pr_debug("QAT: LM - No room for a preamble in state_mgr (size=%u)\n",
+			 size);
+		return -EINVAL;
+	}
+
 	pre = (struct adf_mstate_preh *)(mgr->buf);
 
 	pr_debug("QAT: LM - Dump state preambles\n");
-- 
2.43.0

