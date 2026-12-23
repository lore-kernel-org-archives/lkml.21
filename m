Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045306;
	b=s9ji8qyQhYlHiilCTrldXgpgEWENcZqEgYiq+rqwAdwE0nR/oUkKUH0ikQnrRna/JekY
	 UE99hVVHGAZdoYf1FtUGF96bpNL8buf7z/t6DytXmFmkyWMUAMZAr/e9E9NFrpRCTnnPR
	 lu7UZ524je90LkEPQorH7jUJo2RQZnEno5X4Qt2oayPKoJCh+pgAyOu9r8V0g30DW95dn
	 cwN1KanjRU5L+Va9KY0QeyREAQLteOnMLvbA69loZZRMzP33sBKaOkx02oseWbMDymM5n
	 t6+BaqgvuQ5YJOEoF1dhRqEUx06WpHmjGsGmefpjoXOzKCVyiZPkt2xQIFSYBi9s8Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fQZSGcc047g1pXuybBRRsJmgWhZpqI+bRfWY5kCVtmU=;
	b=Sl1GCpMoFjv2HmPYjfTELxUem168+cOcVWCXcjkVIf4RB3FAm94+yKsHW75hd26Vs/p+
	 N/9DgqfaSs0hp7Etw6ithud9LCTumEgIkD44I1ZVig4XKO8lX5t+hiDVBqG12jjp3RTMQ
	 ldxHODbL0VtkX2j8kmSS8vi/fny2k+jSUu5C3GHZyfNwpkka3vKAphYNFDLgpHCkXPJu8
	 WO/3wyKnoJe8fpP9SSUAlZNxWnn53Mt/I+1SoKH0ISK5AoU+nzAsl63bJFpFVi53VdT2n
	 pkWWDE0sJIAq/M836Naj7mNg0YvDxXu987pr+ybs7+nrfy6PN/8i0BjkCTkXI9VYFjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pcyl5gQ6;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B8C606A33E
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:01:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B8C606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pcyl5gQ6
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38adbe81e8dso2552235eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:01:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045305; x=1798650105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fQZSGcc047g1pXuybBRRsJmgWhZpqI+bRfWY5kCVtmU=;
        b=pcyl5gQ6thKuNbM6MzrmRGiuqi37n932+hzjG8t7gaVwzCVUWH8tjgG4rG8kE688G7
         kFzquaCMZWohmFvQeif8rf+TWl1hQFgx+IHHZhKziMhJfqGoahL5ljX4I9eJ+3/fJJkO
         f7oRuG3vu8LCKhpB6M93gxJ+IAN/aDY0hto6bSHJKKX66rxYedxtuV+hkokR/KBn7axf
         kCZ0xJag8Rbp98E3y0Hw3mTTxZcBsk5vgXL8wA2fRULk4UpeIMx/Dia7vFfk5fV4sypd
         F9mCXQ2cHX67tpMGajkou13NjlbSsXrFUuG6rJGQk/wSoVkCrT1AHXq5NET5Ls14Qnpt
         ZbrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045305; x=1798650105;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fQZSGcc047g1pXuybBRRsJmgWhZpqI+bRfWY5kCVtmU=;
        b=13pWmv11lWh4tgIp+v/OEgoPdKqce5U2aDQI78G2fNyH1YvCIvo2PX/KdzC6fJgQz8
         3TlN4D5IThaSNyPsHgUnl7HUrUnZLNN+//q+Q6hYZ3JpAZm2Tn0XZ59LpOmAho3Ovzqf
         L8jWGHiED1iPRaTRpjP9nEVoyra50ptqbm5+e/RGErbM99luwTkuojsHG5DjX5xrf3za
         uA4xK5hGEqI0cD/zmeJ4CKwH3u0/2gSpvlXKMoJ6n/Ow7X9jPN2d2IeiyCmAechr+jLd
         7d6pmP421/k2PcZTiKOFaEjQD53IZALssI0SJJuM0K1EJFTNbnuevl1fBec+jeiqnmjB
         keKg==
X-Forwarded-Encrypted: i=1; AL+hErH82AFRfno6RMcYcdyEg6BX1Yq/scryLURaM5Pz0PcqegOqQm7mwNcY7CCo8crnmABmnVTJ9kPYkieKw0o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaNv8x15iNYYAdC9pIEZRWSxOPcS8jwd+QFzUAIAue8eG7MpWu
	bmWtQYhXguAncQlCx/JT8oRqgIztOSfRFc2fwBCoCwXV2ES6+WpID8zOT/AohdoF58QjpP2O
X-Gm-Gg: AZFdTZc0IiNlc0450QTvELes8oL5aRtsxxu39byod6hfUX7mQnNxRBf/E1D8juWFYph
	mEwHCL0VOybLHXN1qJaLo5K/O77dhL6Q7I3gAdei0JG51KHp37eVGK4ehURdVco2vdyZndfXm5p
	hYsRXiKGBZKY2tjBvhQzZFFCwMMKBo+B1pwksyGQ0MVSQAwTQPYEURMkJGm0hPWTbsolfCJpiH2
	qq1YFWberYs+z9gbNE2X4fJFe1Da7mVZdP6etfQx3TxABWthEOR28jh6U/a/IzBg+znrtDaNlz4
	S7i05CCimxwunGmtZlwWal+2LpKNhfcyTMVbns7aONFEshzZ7c/Q1M1/P4PsKy2D8gexC2u1i1C
	AaboUVMDU4xmn1mlY/dGMWiyd2Ro/8NERhIJn7yf3/xYcYKQPt6p1vR8snOkuk2NgjcuR+C8KTt
	g6D4ouVQ1ExcDiyHnW2mKH7xH3BQ4y65jgzMi8wUvaCcREGn8kdvkeqYodxDWH73IERUfp+i8ra
	PKmpaxdAMhMB3egKHZWWkfp8dhi5dT16nNwgVETGANToPDzg4gWeW/oJt6ah+I8zugK/ktpZ7rN
	ms/CeoyMsNs3S0ZxuY9WpQv96wgWp/ChyTg9J9Yq0+uy1OWdIUscRYqJPq0JoXhODq8DfLxN/YZ
	BJlKXItiosjFh4Bo=
X-Received: by 2002:a05:693c:25c6:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38b180cdfa6mr8296261eec.2.1798045305034;
        Wed, 23 Dec 2026 09:01:45 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm43603296eec.20.2026.12.23.09.01.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:01:44 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Jan Kara <jack@suse.cz>
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] udf: check partition type in udf_relocate_blocks()
Date: Thu, 24 Dec 2026 01:01:42 +0800
Message-ID: <20261223170142.74762-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

udf_relocate_blocks() treats s_type_specific as struct udf_sparing_data
for every partition whose logical block range contains old_block.  A
malformed filesystem with a metadata or virtual partition map over that
range makes it read union fields such as s_packet_len and s_spar_map as
sparing data, causing a general protection fault or wild-memory access.

Only relocate blocks for partitions with UDF_SPARABLE_MAP15; otherwise
report the block as non-relocatable.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/udf/partition.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/udf/partition.c b/fs/udf/partition.c
index ad8dced..5fed394 100644
--- a/fs/udf/partition.c
+++ b/fs/udf/partition.c
@@ -161,6 +161,10 @@ int udf_relocate_blocks(struct super_block *sb, long old_block, long *new_block)
 		struct udf_part_map *map = &sbi->s_partmaps[i];
 		if (old_block > map->s_partition_root &&
 		    old_block < map->s_partition_root + map->s_partition_len) {
+			if (map->s_partition_type != UDF_SPARABLE_MAP15) {
+				ret = 1;
+				goto out;
+			}
 			sdata = &map->s_type_specific.s_sparing;
 			packet = (old_block - map->s_partition_root) &
 						~(sdata->s_packet_len - 1);
-- 
2.50.1 (Apple Git-155)

