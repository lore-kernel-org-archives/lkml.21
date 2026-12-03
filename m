Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307891;
	b=jAuiB2tuX2YudwYc4AFQfApA484+SJWRRzy08qyZpIc1j+iOU8lDm+cNjMth95XZ2cbk
	 kcVzKVa11u3sEVuYTTEh7Y6OgJTC6bs43fRv12753DRb8ef8bwAktK01Cqaq5G16+pLjI
	 8S3IF+P1svl51JIsdHhhzmKsP9iZJcprwtvhHiTYvxH1QafFseTTZmL6LrrlrZ58nzlI9
	 4b4yn0MWsNgxMwRURzHyIFORHRYmGBos0ayPf3buimhV095hla+FFJELLIKrvvt+LA/0/
	 HSuO9yZf+W8wz3fqUCqEq/He0qg3a/5gfBB6WqpFEYJBzAfL2QFGOqX8L6pjf81/Aaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=iSRWeBMLVpUNgYNvoDrMt9m3LD++dW0hKnZu3hasNx0=;
	b=ylQe/w+VB1qIWO6yeDwP632NKkrt05YoebhmeF7rtX+T84fjo1jYu8brrwYs8hdbLeG5
	 aV5auzX8a4Efa3O3jjvrbIRpP41BqazJPGI6FKuvwqdbCtlJDaIEGyhdzqwWsIPtau+fS
	 KO4Ir5iAP5Vtycxa0Z81ay1MVNeSmwTpHN/UYfTzpQpJyNgE1Sw+6oRhSaVZ9NEN7+HPz
	 KDLH5jT7IPDfSvNEYzEEsyHsAMhZgkbrMovhTKKtRKBUfFh3m/lhOB/d92g67J1zkPK08
	 yNa9BXrGEGdtP+g972fYurjQ6oC5WM/8fZE9O1C9ZN/PX+dvw+wYwsehCv6ovqfjH6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhkBynlx;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB59C606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:24:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB59C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhkBynlx
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so2464554f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:24:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796307889; x=1796912689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iSRWeBMLVpUNgYNvoDrMt9m3LD++dW0hKnZu3hasNx0=;
        b=IhkBynlxd9l+tad4hHZIQwWpSr3Z+L8/a9mBaAUwVyjRGFR+gSkfdVcBeXHlgzC1ua
         wXVaaSSABO2clqhQO0AqHlC2KYpl+jkna4dY7alNTeW3cZ4q8c1dec14HTXcFbk74sex
         M3OKXRrBFbE+2ImS6JNOI5GhpiyuuRc7jTtvdR+ApwTPimkGq/X7gjbaookFjaTGucUp
         OFJis1BFauCE9AhdlnZ1Dw6MqId4+cDl8cMwYEjzQhU8KmPnrxpbU8t/bygWwJUJAyPo
         rUQZc4kAj2CUh64zJ5l3//DCS8vpNkk/Kzfh6QV64qwrgFeQHY7FaILaNAt4HepK2RvI
         2/9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307889; x=1796912689;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iSRWeBMLVpUNgYNvoDrMt9m3LD++dW0hKnZu3hasNx0=;
        b=VtDSkkk9LjE0QzYdLcK2ebQyS++9icdpC0WjgxcUS/D5JkWH06x7kjIJmn+ZU7PFlH
         9Z62MzQInNpsse5gKQgVeY1wO3WPSfqriFS4fVSKv3mdP1PUquf7Oq7K4Z/IPiFjoupc
         g6RTy8oNPsZgb8RBox1mtxcha7oGSWGYRNcikf1xZIAWQElsEnQKPvz4AN84FYZyxNgV
         0EPsgZK+Jmg8Z9x0fsRvp/Vf0PL5GutCN+qHnJB5pqfkcaplnVfXETFtzCr5DpnNBuZ6
         El4zS+3XOcYZr9EHbG4X6aa7oP5XnQ84wzgiHnHOpzVX8Cd78P58FpldFTVwtn7S8yJ8
         1AZQ==
X-Gm-Message-State: APuU4Z+LQKDVEiuFX6m+4DQmpeNvrbd6EeRJBUEOBk/+++MFKurSsAgs
	RQ7nKahbMTdV5WSo0tYTqDlrvbuZCrFccen6gNDTvLCqEI9nyRRxRDn+k3iScoPr
X-Gm-Gg: AZFdTZcYtpes5+qThDjTjfkP4v1qD9qUGWQlxJyWtEmX2aorb8tiZyrCWzLBU18Gbx7
	dWutrqRJD/RCKULGUNvyGhu8n6gB6Unwi2bhU+SIFnfxs7cmtteeO197/GYZrc5dTcwbLhiAlsD
	Q1FKitn5BZyrCbg0QPpK0VAhUJ5TLZX2FW5yP3iasutw9IxSudoG1myaPdgby25cxzgf3P5w1nm
	ej8hoYDVATy7ZZo8VJssJjtmMxJPRwxfyhmtkYM43PuRluO2Olrdj1S9WLfnbHso2HCUwEqHOQs
	k7tl7SdI2ZEQ5kw5RDV3RhhA3aHPXyxCIkgFg7G4uPLTwcJL/sa4EnGoPTB0/20tTqBXQx8U+53
	QXAiQ0U5jnsQteqPt/uwGUpHEnxzrXZ91SALNiKcPfc4FieonpXymYOWO/fxJtfNDBx0rd68fD7
	fLylVo15SsTlMOeQAy05gHat4umbs5kvrXux1TORkZgI4F/3Wt3q/pNPraLmmWiOpENwSS8POQi
	ffpIvzi80b9Du65c6QjUEnnmp6Qe/Mb45+tg8McEeZbq5ZJobKi0Q18sNMm6Mfnjbmo9V3VWrUP
	4yRlqfcraxjRWVpdt26W3ThD9n0HB3uPI7hLpg==
X-Received: by 2002:a05:600c:1d8c:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bb8882358dmr855087885e9.31.1796307889204;
        Thu, 03 Dec 2026 06:24:49 -0800 (PST)
Received: from astra.termidesk.ru ([38.74.72.197])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm82302335e9.8.2026.12.03.06.24.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:24:48 -0800 (PST)
From: Timofei Novikov <tictacnumt@gmail.com>
To: Jan Kara <jack@suse.cz>
Cc: linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] udf: Fix endless loop in udf_readdir() on iterator error
Date: Thu,  3 Dec 2026 17:22:01 +0300
Message-ID: <20261203142201.321453-1-tictacnumt@gmail.com>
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

udf_fiiter_advance() advances iter.pos to the next entry before loading
it. If loading or verification then fails, udf_readdir() returns the
error but leaves ctx->pos at the last successfully processed entry,
because the post-loop position update only runs when ret == 0.

This would be harmless if the error reached userspace, but getdents64()
treats an already produced partial result as success: when
buf.prev_reclen is non-zero, it overwrites the error with the number of
bytes copied and stores ctx->pos as the next f_pos. Userspace therefore
calls getdents64() again from the same position, reads the same entries,
and hits the same error forever.

Update ctx->pos on error as well, but only if iteration has already
reached emit_pos. During a rescan after lseek or a directory change, an
error before the requested position must not move f_pos backwards.

Fixes: 7cd7a36ab44d ("udf: Convert udf_readdir() to new directory iteration")
Signed-off-by: Timofei Novikov <tictacnumt@gmail.com>
---
 fs/udf/dir.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/udf/dir.c b/fs/udf/dir.c
index 425e3c162935..2cbdc0f03953 100644
--- a/fs/udf/dir.c
+++ b/fs/udf/dir.c
@@ -115,7 +115,7 @@ static int udf_readdir(struct file *file, struct dir_context *ctx)
 			goto out_iter;
 	}
 
-	if (!ret) {
+	if (!ret || iter.pos >= emit_pos) {
 		ctx->pos = (iter.pos >> 2) + 1;
 		pos_valid = true;
 	}
-- 
2.43.0

