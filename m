Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418342;
	b=svwrW5bxByMyhVlrAsbKDN7rkugQE/DiTM4NNXnec2NdebzkjIMKQGqwPg7Ia8q3iXbq
	 meCMwm/tUqSu1+3tQZm03YAWEpkmBjvs01pS0zPxvc0LuJDSma7/YJ0CqLcz76+whb+vK
	 M3sNTsPIWxgGRnL9BttFkrSzu/3fmC1Kok3AlSwh6JCxKZcIu5pW9oYSR19tqZmcSqWuZ
	 Py3/CkT4xRPt5Yzt5iy5SfwThfzpzWUy0Lxlxb8P+BtMzVEwTEJuyqKRaHrzCfqIcc16p
	 ESzVPqYp2tGdlOVEpSMyNrZ70yBI8x3bs4mO69QryC/KPGV2D5y5AZVZlLtUGikmu3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p+djlP7tpLOhSZ7ZHC6QPnB/DxDBn29zo+ZeKsXv80w=;
	b=X+KDxwui1BB92NQEgEA06d18Q7ah2+9fgm3dFU51eRURpSUOsit28aUBJT1QCQAtYBVD
	 UdJLxW+Jue/yLy2jo9Opemz0WiAsIDodKnxmjBiMmN/QTnPgBx0Dzjx5zRlROvpSqxu4N
	 uezhKcReawJOSUceMHY53Ilt1hFbHmEZtmkXer22UvuwkOee3ywSFjwmZEf2FtyaqGWWF
	 TQUN9wUu57jCmbxmMENgmvwaJna7A+/jJSRI+955eE17hNBmfdOUwpezro1tZQ30+bFtA
	 +b+l5bPABv9WxsAtEyc0pfCHfhaiQRC/bVg5m66LACT2sm5mQ1lg6WPdH44fgrEy4dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="E86I/LGy";
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300EB60A261B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 300EB60A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=E86I/LGy
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so1157578a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418341; x=1798023141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p+djlP7tpLOhSZ7ZHC6QPnB/DxDBn29zo+ZeKsXv80w=;
        b=E86I/LGyK+qVb1KNdPOWajaSYXUaswccw6Trq//H0Ih5SNxZRIxEcAavt8r/nBzA3f
         BXL4Nk0RXxo7WJabzSyrY+T/Glf8EVzhXRc3UwRCM/0Lh1aAw0F2Kl8BSmlLtEr66xvh
         Gm8T8BtcFlQiRmVQN5n+N49chku/gTcEQ341S0D7VQBTypgAt6t6i3FoE/+WrvsTD31y
         b1LWPkZG16asnUj9DaA2hMGfDB7Uh+iWN6yxd6W31p7eR6b6cSbd36TaAmS2ZU2pVBeN
         MIJH1zNtbMTlsS5/zqKMzfke2hS+S3kzzftjs/kk7eSzHd9waWFtQkMx8RsWutTqWFJU
         K6Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418341; x=1798023141;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p+djlP7tpLOhSZ7ZHC6QPnB/DxDBn29zo+ZeKsXv80w=;
        b=0RCqmvCtAi8jhSBFUaXLEM1vr2403E0PRSlPZmu9kYZhaRA2RSq5fnkJaJNIF1boM0
         ndSShGcedWxDgBE9Wajx5m+IvBKgwsb/nAsEBwgS2FNjPMQjcgz4gFTlc3rxx98J+fU/
         iLRaTBjVczPDsgptKylKcAATcCXkHIAaP62o1lwMIq94powgnRITaZubPpzZmZhT/jKo
         146+dP2kYv6Y9n+VsbERGz1oJl4wTLqjV1JOn9xQyY5c3xPUAdu2roySgBZ3paGbW1QF
         i6KA+pzzZwXwJP91yvXKJNL1p3wS06MJ+DA4RjCF2LDslemwvLcfQ7F8x7TEYmaJ/kpU
         OnqA==
X-Forwarded-Encrypted: i=1; AL+hErGRS/OHt1uZPcXx4av/tkH+JDzQpD4V3xsGxnXv/dL0fQMUO+BhJF/oi5g4oPgA9HXNruGGITf9X4XRUss=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBbfN2h4TYZLbVQWfJ17tWzGt8siBFddVIKEx27cdeHSaphzOq
	afNTWwx7jh1/vkONt2V49l7EZ2THW8srCdYzxHvojhRQxpn4YCmIu5WtyRynKeTjhO0=
X-Gm-Gg: AZFdTZfuRO0APnWjnhEw6pyQ2a4Yovm4bn5A2DH6AWS6F7JCl51Jgi5k6L8fNJgmVDc
	IG7DCBPYdPrLlG23B2LSHndXpk5LgzTeMiYSiuN7XlJBCM63PbpS3A4FgpK1oHvRpDt57KGCpOc
	Ndc7IyDOF3xRz7KamRY1gY1gawp1vJtMoqx1gZ3n8S4AH4RCMKK50+4JXKsBkFSSuWwHOiZrKpf
	zG5U7f+4z9XbGdOCJ9qKI5Tbq4E7+WYiu5H3GFIhNmnO/vvFhSOoqIsOFnd1eRLRwFLxfuNklPU
	PU48XmHXRHbJ9VPzXz0mXl0Vsglp6c8KANhMrzO6VnuLNBRDNX71Spe5VoK/PZkNhlMKxWUSU1Y
	Qs6LxOc3EduExlImiXaVuZYvzu0zNVCW0FSEL9+MiSaX31AWG5SVauXaZSi2vC5XYyBXGJ/cplF
	x5KBQ/OuZpzJOQOHI6qiGYg/f9am+zCn+L2qd/E0evaUfOQGvSYg+cSvTFkkqSSq7pDETbXY7yO
	NLgIxb0c0Oe5UyfnIL6/wA9pe6DRXH0LAhazEb8rsZIg17EFtZ+yGXk2voVfiK92t8qQcYm4DlU
	RX4NzUvBUWKct1PTTM+rwWsyshjsgbRxE4CHMunczD5txm9C0OiK1z5hj2CgBDV4wjrfsXv78Wg
	cm3OrFvZzwp6XQ3s=
X-Received: by 2002:a17:90b:4c81:b0:3b5:35eb:5e9d with SMTP id 98e67ed59e1d1-3b94c7732admr1533255a91.3.1797418341559;
        Wed, 16 Dec 2026 02:52:21 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:52:21 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Jan Kara <jack@suse.cz>,
	David Howells <dhowells@redhat.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Carlos Maiolino <cem@kernel.org>,
	Dave Chinner <david@fromorbit.com>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/5] samples/vfs: show the project ID in test-statx
Date: Wed, 16 Dec 2026 03:47:37 -0700
Message-ID: <20261216105146.1375614-6-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216105146.1375614-1-adilger@dilger.ca>
References: <20261216105146.1375614-1-adilger@dilger.ca>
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

Request STATX_PROJID and print the project ID when the filesystem
returns it.  Show STATX_ATTR_PROJINHERIT as 'P' in the attributes,
the same letter that lsattr uses for this flag.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 samples/vfs/test-statx.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/samples/vfs/test-statx.c b/samples/vfs/test-statx.c
index 424a6fa157..148ce814cb 100644
--- a/samples/vfs/test-statx.c
+++ b/samples/vfs/test-statx.c
@@ -143,6 +143,8 @@ static void dump_statx(struct statx *stx)
 		printf("Uid: %5d   ", stx->stx_uid);
 	if (stx->stx_mask & STATX_GID)
 		printf("Gid: %5d\n", stx->stx_gid);
+	if (stx->stx_mask & STATX_PROJID)
+		printf("Project: %u\n", stx->stx_projid);
 
 	if (stx->stx_mask & STATX_ATIME)
 		print_time("Access: ", &stx->stx_atime);
@@ -163,7 +165,7 @@ static void dump_statx(struct statx *stx)
 			"????????"	/* 55-48 */
 			"????????"	/* 47-40 */
 			"????????"	/* 39-32 */
-			"????????"	/* 31-24	0x00000000-ff000000 */
+			"??P?????"	/* 31-24	0x00000000-ff000000 */
 			"????????"	/* 23-16	0x00000000-00ff0000 */
 			"???me???"	/* 15- 8	0x00000000-0000ff00 */
 			"?dai?c??"	/*  7- 0	0x00000000-000000ff */
@@ -224,7 +226,7 @@ int main(int argc, char **argv)
 	struct statx stx;
 	int ret, raw = 0, atflag = AT_SYMLINK_NOFOLLOW;
 
-	unsigned int mask = STATX_BASIC_STATS | STATX_BTIME;
+	unsigned int mask = STATX_BASIC_STATS | STATX_BTIME | STATX_PROJID;
 
 	for (argv++; *argv; argv++) {
 		if (strcmp(*argv, "-F") == 0) {
-- 
2.43.0

