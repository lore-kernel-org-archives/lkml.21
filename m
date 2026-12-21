Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822513;
	b=GcomWbTrifua7CCyiZ5RnvK9Zq2qqQljA+avAN6EBMe+Ewaue+/rAT17uKQiTnChl93B
	 g3yRdnZgGyLV36AsARSCFlJWGlr8r2haKKgBc+DPjawtV9rik+Pqa0TOR5HcbhwLY9e4q
	 iogowp47pVve9bgRUlUy6Yh7SEx82Gg8G6X0vKFTJiYANtQEINlPTSd6rh8Pfsa/8i9dE
	 M+SDRkOogvBCzecYZt4i8LplBkZv8IclL5UNjb8gvVeQesBW/eFf4Df20BLNydqaiqIif
	 ij1CWoUTXZrz73dpXKCwSb8uVmU4+cVvmipR6RytvOxM5SE+OME9Gf4+AZTFZ3eKl5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DV0m+oTgzkzmdAsJoP4/TQlzC1lyjGdGRCqNWGFk8Ts=;
	b=YQF13KKVemL914PJz2vNd0v2VnVcKxIVApvbr09r8xIXY9R/TbvxXS+F0RFgs0LsNQ/0
	 tho72CRzB8bXpMdXUvx4IyiE+jZeOuiVp6taJMMdJCQ+ZEbkhsxfWsb2IslzIeMhN7ZAy
	 1KkjgX/SGMs8Ji8Meog+TDwUGJ1okNKS86wansToszqjsZrHpW59X7MkF1L3sfxp5IeJ+
	 hbGHDx4sQLe6OEIhgd+nBuHMw+iUGklwZWisT6iW9ntDsEOPTiPY6Si/SPPkoDLEhwbuS
	 ly4xLTRKLLRoj8a8HnkESFvKG6lS6Iuuyn69R15bZaodu7wZkLeYUnrQcprlWcxdaWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AK/vr1AP";
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3EE960A261A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3EE960A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AK/vr1AP
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b903d98bf6so3070387b3.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:08:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822512; x=1798427312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DV0m+oTgzkzmdAsJoP4/TQlzC1lyjGdGRCqNWGFk8Ts=;
        b=AK/vr1APyzFlHqd2TG3vRui4Pd1Ea1o+ulIxZ4kOuCdhfGDnXs0b1ICPL+bqlkSNhk
         WOz+JhKEG8BmODIV695jsfnJcG4Wyyg3vhs55o7/lyPnv1tvMqZGqIIpcR51Qcic32Tv
         BuqboNJ2/IJU0o4m6A+0Ys96SOuHuWTW88fwB799zUF4auuxXZ+HqO28BW5yCNw8cscy
         eUkrRfh+uoEiotaLe4WVBekfvyFa0EPjyL29fJJdmRoavksxDrYZV+DF4ez2w3K0hxkt
         t2C3sfRLO4o56EoKuwbmiLmVD7TFyNJsYksE3ntJ86HgN8ZUUbgQx1ehYcLTg6rKBD5+
         xQ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822512; x=1798427312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DV0m+oTgzkzmdAsJoP4/TQlzC1lyjGdGRCqNWGFk8Ts=;
        b=x00DJS4Prwye6hwKdR/Mjy5zWeOUI6KgjhlPJgkKQavmSDARpxWhWevs3J0X+cy9Xr
         Vbwm9Dfqngl43nkNtrI65BcBwr8Q8pLYHXwApASs5bI3wzL/ywP909dBcdi6uG/9WTOY
         PbIy30faDPfrFDLEUfIICCPIBY5OuvC1bVAtBHpcvkVsrqT8Tuo+tKMLlmIHEe4ZVgW2
         a+Lxtxpavra5mFqQ8iXkec+kVhGh04LLmjcMmTLsBf3SYuuaPnAwr3DuDWHMorO9zSsn
         eNgZpbJFVxUSvdUXpMlrj6R4eT9LNv9pGkOetc0E4R6H9DDbG5r2PWaSorMvMM+/r6C/
         ZwFw==
X-Forwarded-Encrypted: i=1; AL+hErFYoGehGL25CvsnwBRzR2dlBELujiCieuHaBM14+QiymuVOZVTdPWHkBrzKjIVufFA2r6D/fY+2HK5OnJI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAGUerCyW3w26nhqGtrDNdb7xjK16TBhMpahgcNwp5OFLxZe+Z
	5zvL8LTWiLqyrglbBFMUyf0Fq+Aak3COYYe5X8UqMiAEQuXJQOqUqSK+
X-Gm-Gg: AZFdTZfMyh66vdw3fKEWzU0x+1QyZwoNmIog7ygWrlG/Oe/o4Eqo+SEwYXMY4UQmNwQ
	46F8uoAiKL9AAdLCLbDn920kcJg2nh/4bv+u1Wrgrdv9dONtSFCdNLVucdvA2mWHi0+Fqqenp6a
	AYngW1MBA9CXyxJJJ5n2RtUAjh9Gl6splalC+N758Q+n+VyHzyK6AxwikChqhU2bgmaGL3n/f/O
	JlezPQhKcBJcHObtdm3Oyqh0muG5C0332LiSWwrlHaL9OZeRVgL6QXuPTqWRpgvy0wG1gYhrQ3t
	ESoksWNdfQduGD4u5s1VWr8YaX5wNmEzCO1FBRD79JlcmGZlZKzihJ4xMi1NbKVei/caPa6K8JW
	S+6aiTi0po6LROyNTWzQA2wVUCL7gwf6tVauGnU3ysnC82pvS67gzk6uZe0Cw+/y7va+oViToxN
	Wzzpsbner17G1Xv7aBln8TL4C1ax3385fivno/6Ye6yBIx/yM/wemB/GAmAAHIxqJPLo4PwGu//
	jX6v7gU7aVGQ3yQ7Xfah7loWdZgjbKFk6Jm94AGRoe3ha8M4y98v1j6D4sXXe/Hg65nqMb7oZoB
	SF2DutN3/WCqIYGT9Fzp92N6aixvfc3iqUUpvWMN5dzLq9iG3Smfvd83nzJlKiteqqzE8Bz2sDM
	Yln6s9BXKk+MqJ8BGmDqkrqxKl7Q=
X-Received: by 2002:a05:690c:e188:10b0:8b3:5314:54ff with SMTP id 00721157ae682-8b8e33f6430mr10762287b3.62.1797822511851;
        Sun, 20 Dec 2026 19:08:31 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e5c522sm28532297b3.14.2026.12.20.19.08.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:30 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Giovanni Cabiddu <giovanni.cabiddu@intel.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: qat-linux@intel.com,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Xin Zeng <xin.zeng@intel.com>
Subject: [PATCH 3/5] crypto: qat - reject a migration preamble length below the header size
Date: Mon, 21 Dec 2026 03:08:24 +0000
Message-ID: <20261221030826.2625330-4-jameswidner2@gmail.com>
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

adf_mstate_preamble_def_checker() rejects a remote preh_len that is
larger than the buffer, but accepts one that is smaller than struct
adf_mstate_preh, down to zero. The section list then starts inside the
preamble, and the magic, version and length fields are parsed a second
time as a section header.

The short length does not by itself cause an out-of-bounds access, as
the section list only moves to an earlier place in the same buffer. It
is still a malformed stream that the driver never produces:
adf_mstate_preamble_init() always sets preh_len to
sizeof(struct adf_mstate_preh). Reject it.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: f0bbfc391aa7 ("crypto: qat - implement interface for live migration")
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
Not tested on QAT hardware.

 drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c b/drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c
index ca33e7166..61c61a711 100644
--- a/drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c
+++ b/drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c
@@ -83,6 +83,7 @@ static int adf_mstate_preamble_def_checker(struct adf_mstate_preh *preamble,
 
 	if (preamble->magic != ADF_MSTATE_MAGIC ||
 	    preamble->version > ADF_MSTATE_VERSION ||
+	    preamble->preh_len < sizeof(*preamble) ||
 	    preamble->preh_len > mgr->size) {
 		pr_debug("QAT: LM - Invalid state (magic=%#x, version=%#x, hlen=%u), state_size=%u\n",
 			 preamble->magic, preamble->version, preamble->preh_len,
-- 
2.43.0

