Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610096;
	b=XHCPn9RShfDcv3oI0gnoPGY1AlosveFqo/W7p3qzpAuhSqXc5rPccVATTBZv0o0wk+sj
	 lq66iOn1j4aO/N+e8aoA2ITLySIF6afd1EXZedeAdCwGcKcOHG/Q4+ACtxNuSGg84lpQL
	 JhPl0zmV9u8ah4LvytdMVnTiTjC4PkIo+6Ykuz//tDjTapvyZ8esWbgGAFRorDRDuz5/4
	 HhbHbNfmfrxGMr300WifJ6xbeh2D3PY8nxxLj6G1gvBhifKib97ZJBu2THSxktonE9guo
	 9a/ouM0+xgjmnp9ROohZ8ycBAFg463yNlcNP4RJi5icKxYGYDA6jLKm5wEr5pwWhxww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=QELx/9lqTmeeVF0M5TwdP6bD9GCCeACOQSLonX1MBmM=;
	b=epTwnCdZrnxRxYwXbDaYs0WAfkEFmTWWaCwl+XiXyTFHTG1R8nDm6dx2GS5OV/OafzUX
	 w6nycG/FscsraskZ0K5oYDlfNWyjegq3vwA+NciAZC62IfdpLn/vF9SwHpXnU0J4bkViX
	 ZyhGB7dwJDZLJkrjg6R+Nh3rNzqHKnkdB1I120wIzK894Ny2jnVc+tH79Lxno+FwCa/P6
	 HFx/HU5hfUUjZGZFo8cPzhS7dJT3ql3Xbj3+tf9RZkOY1A612EdYImjlp781xmVMnzzDq
	 DGxcbFjnScErUmuVeLPlzo7zLqaYKS8tCSa2bf698ecrcr4fhJ75jpxBoEy1r2HvF0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XhFSxr2N;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C452606A68A
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C452606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XhFSxr2N
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4ea3c5afaso18320427b3.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796610095; x=1797214895; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QELx/9lqTmeeVF0M5TwdP6bD9GCCeACOQSLonX1MBmM=;
        b=XhFSxr2NNFyXaAk0udZrpObg/w4UUZuS3abprhDMuW2tNTdE+KIyphojRWSqu9Cz9Q
         PRJkjnoteUm5/w6Z9AxVc4p/8EXmMrCoqxo8hzSEYcoXcUfY+A3LbqAI3etZX1idwOGR
         +9E9lvb4IOzO8K4KENnUtKoZgrPaT3XABW8vs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610095; x=1797214895;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QELx/9lqTmeeVF0M5TwdP6bD9GCCeACOQSLonX1MBmM=;
        b=FZ2DWj5HHxtg61gBkCla2M9RX6BCYz5wnAb2y3e8akDtVpf5pNQ2cInd29FGod8wHs
         aU11ujZmAWMOsC7Ivdy8tUhvBiEIS51ue4KT2IwzfG8CkaW5yqXWObKNuAazxnb+BgEp
         +Yyz9laE629yHe/mO9SqF0hmbuDakjDXHUeV3g7i6JzIHY6F+S0YX3YMGC587KKmzdh4
         +Y4MsLZQBL4OyK8Zrpu+Sjyb1sv5ONpp1TEW5j/wbaEEoqTKUJUkur8rw7FnSTuJnZWU
         L3194C1rjKcwfZiS20WT8kaShF5KPsEqJOnCI30p49Z1TlqnNxOl487oYAnODgo0Vghs
         reWw==
X-Forwarded-Encrypted: i=1; AL+hErEUJyGjEdQMmgOHaftom1OOhjoRdRlepx4sWyviu0N7fiJ9MOdi12OxbGIrh7C57dpwQsSTXxsXubw6Eyg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4J6y/K2ernYlIXgEpkiU6MjhBSask0BQ/Os2gzLBtCOrYp7CK
	UmLAmGL59YrPwoy4votAqNbv9QCg2aIjYfyiZtVeoSMky9cZ6RpXqYi5kqMswZrwJrA=
X-Gm-Gg: AZFdTZcwesxKzgwkRPtvaUp8zClPeQkf0xSRgDLpxjq0Zd+dgtEqHby+cPYUel9GbRr
	GvlyKI2Aym2bcNY0y4wQN7cW1sW223BkpCwckT0NhLmdkQ9VF3fKLOU01Ol/wqyJiTTQLwOoo06
	JLZRmz3snRQqrMXVTH+mKBZi3daXqSojnSrBZdnriNgEqMHU9/P44zRL+Avx4O3AZYy1Ji++/zU
	KZNrnnVj9jivK6OiqQ4ss8DeG3hiqxW8IAolQqEFN9hpy1NbkzNLlx16dUZ4EvkDTENdEQ1Ap88
	UJIgFLOGggt9AqvPWoT1IK6jeq3Z0nC/XrC8EVgxaK48awYVsfCAdiaM3pYbjMzsOVpGuVg6zVy
	d/4GXWOPFGjvRbra1bZfdUFz6xm3fIAyuqUTCxOhzmh8rcPld4VaeCgUfUB9GvvhE7iALzGLiGx
	Hr2x3cNqa7fc8P4R87J52knHb3VMw8Lc4er5b/l4D3WVjpNSHAud4OUiHNI4Vqo+zyC1HMaEQCA
	N4m4S6RCoZ4CBdM6w8XNNyqgoeDJteVFekZs9OkGrVqOaMkFGp69Kl1CNwfIJxNX29vh357EONz
	Myt8x7f1FWZ2nNSgVC9QWiLJyxc7O9fDxm5oAjjCxwJRQE3tctqEocNTXpMigXk1BPC5XNIlbpw
	A+WtaLFY1zWCIx6JivFuukp2IjOXu/nqMYGi4yRWrkCUwua59BUo8DpQ3MYn7WL/TgqriStvyB3
	LMNTLO7oOiCbLpH/P0xTJ2A2WeN6xsLLAI2mtHiiSjg6tNEqP2BlYJpP9QV6/avqfeVyadAkEWN
	E2QihOwiZOxb6rNJ8oNzVE=
X-Received: by 2002:a05:690c:f94:b0:8b0:a432:5686 with SMTP id 00721157ae682-8b660d3d5a8mr31214217b3.44.1796610095371;
        Sun, 06 Dec 2026 18:21:35 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d567b0sm40460747b3.20.2026.12.06.18.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:21:34 -0800 (PST)
Date: Sun, 06 Dec 2026 18:21:32 -0800
Message-ID: <777c615e963231f6a126a2e5afd4a4677beb47b5.1796609223.git.chris@chrisdown.name>
In-Reply-To: <cover.1796609223.git.chris@chrisdown.name>
References: <cover.1796609223.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 4/4] scsi: sd: Fix truncation of WRITE SAME(10) requests
 that don't fit
To: "Martin K. Petersen" <mkp@kernel.org>,
    "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>
Cc: Christoph Hellwig <hch@lst.de>,
    linux-scsi@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org,
    Bart Van Assche <bvanassche@acm.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

The modes and limits keep most requests that don't fit in WRITE SAME(10)
away from sd_setup_write_same10_cmnd(), but not all of them:

 - bio_check_eod() only checks against the partition, so after a disk
   shrinks to 2^32 blocks or fewer, a request to a partition that still
   ends above that is sent with its LBA truncated.
 - The block layer doesn't split a discard when max_discard_sectors is
   zero or below the discard granularity, so a large one is sent with
   its count truncated. A count of zero means "to the end of the disk"
   in SBC unless the device sets WSNZ.

Fail these with BLK_STS_TARGET instead, as sd already does for a discard
or write zeroes it can't send, so that multipath doesn't treat it as a
path failure. The block layer should split or refuse such discards
itself, but that is a separate fix.

Fixes: c98a0eb0e90d ("[SCSI] sd: Logical Block Provisioning update")
Fixes: e4b878371b85 ("sd: implement unmapping Write Zeroes")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/scsi/sd.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
index 2de9757ea1fa..7f8dd1505151 100644
--- a/drivers/scsi/sd.c
+++ b/drivers/scsi/sd.c
@@ -1191,6 +1191,9 @@ static blk_status_t sd_setup_write_same10_cmnd(struct scsi_cmnd *cmd,
 	u32 data_len = sdp->sector_size;
 	blk_status_t ret;
 
+	if (lba > U32_MAX || nr_blocks > U16_MAX)
+		return BLK_STS_TARGET;
+
 	if (!sd_set_special_bvec(cmd, data_len))
 		return BLK_STS_RESOURCE;
 
-- 
2.56.1

