Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.204.81.214
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860294;
	b=eBWKySIvNn/WyYwEI/P12ttGjxKkAT2HoAfJuVHpUfB3QR4DG+22siSKsrZNY/t6t26Z
	 JbxyNx/lRtQrSludfIRETcPIQXYjpUhx6SHvr6MYrXivuv7w27hOCsbae4TGwbSTjOYmC
	 /hN/2VEhjbq4FXWcNsT/fTPra2iAEMa7z0JcjB5yWITYA9//ZkRcz4zyyVh9sxKAxv78y
	 64Y9z3YPPripszaEwEzK1Vw10wnxCbd30NTW+dECtxEXCSMxb9e6OCXKhzUZ7y1kpLIvP
	 Wi5evLgFDfovdRvx3RTJIDNTszU4fXTzxzqo2ZQ8sfs+RulonNuey5MePKzaDTVXpNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860294;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:X-CMAE-Analysis:
	 Feedback-ID:X-SECURESERVER-ACCT:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=fUv+Qm1kSWS9V8tHH3RLO8BjRTgWID3AokEIqDg46EU=;
	b=Y2QxDUoPS/Ye0eBFswoeGEjKe84wd1Y4IgIM+NNB5bNB+tk23x6OodeUHJh6uigqNNqd
	 ThAOV2xncG0NdfYu5+6EkGJZRM2k5g3eko3K8wT1WFzlUyPD3aDiEAYVv9Gsiq3NegIJV
	 Y3uiHT/2qbV5PZw3cc3W+x+EE059S1UtFWyuo6gqhsd5SOdMPRpEGcy9rtdv2cH9wZ2af
	 c7BxZZG53+QGRkiZSmweh8GZOAv99M7EQ2Jk50FrMblxjKmXWwVrj93rXS4Lxt2aboP1x
	 VjaYXVdqr1Jk6yTGXtu4P0bHxfoSADhrJqGn5pOf0wXFO4VcmaMVk20uftXAq0gy26w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squashfs.org.uk;
	spf=pass smtp.mailfrom=squashfs.org.uk;
	dkim=pass header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver2 header.b="h00/NuIV";
	dkim=pass header.d=squashfs.org.uk header.i=@squashfs.org.uk header.a=rsa-sha256 header.s=secureserver1 header.b=AurZ8q6q;
	arc=none smtp.remote-ip=92.204.81.214
Received: from sxplsmtpa04-08.prod.sxb1.secureserver.net (sxplsmtpa04-08.prod.sxb1.secureserver.net [92.204.81.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 759E7606A33E
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 23:51:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 759E7606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=squashfs.org.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squashfs.org.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver2 header.b=h00/NuIV;
	dkim=pass (2048-bit key, unprotected) header.d=squashfs.org.uk header.i=@squashfs.org.uk header.a=rsa-sha256 header.s=secureserver1 header.b=AurZ8q6q
Received: from avalon.fritz.box ([82.69.79.175])
	by :SMTPAUTH: with ESMTPA
	id bRQyxPP7vdr08bRROxFYOl; Wed, 09 Dec 2026 23:51:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secureserver.net;
	s=secureserver2; t=1796860280;
	bh=fUv+Qm1kSWS9V8tHH3RLO8BjRTgWID3AokEIqDg46EU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h00/NuIVClYK25Ny8yygh0egXRe0gD28xs+ZyDHRP4IIpey2r9QqSBLjZ1G5ee45W
	 /fkRH2opZPYYmQvmhwTL7WWYW9CF/PBH9i+Z1g5K/UpdatfDMWGARKsqWSw1xQIQlI
	 ENXwP0X6ra7N2bpOAUovahZt1N6tgxBFYPu6Kz9tN3Ui9hSM42Pu71CiptWQ/eknfC
	 /uW/hSoC0uRmsUpvv7b+UhXX5Xuzi+I1LNAm856i5hRt2H0cHwy2ZWLkqtHhjdtuE0
	 alOmgzt0k4qpRCYgEhz0hqCSNe1kWg7SmsPOXp2NPNeNbZ3Y75VeDWNtrEMsLdwHLt
	 qCp+ercHyB9sw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squashfs.org.uk;
	s=secureserver1; t=1796860280;
	bh=fUv+Qm1kSWS9V8tHH3RLO8BjRTgWID3AokEIqDg46EU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AurZ8q6qQyZDKjMQV1DedF7E2oQHpqh+QpIVmf63h3GkqPflqPBkq1TF5dyDjIggj
	 cxrUSxvbqxtchO+JVlWBG3yTAo/BakT8mhbc/f4UHpj79NV1RdEqABchNfDkOpQHTA
	 uxbhqaEpPWDARYNtHZCkpVE+01LLuRHWA9jZSGGKIWvdXJuZPkhB978zwkkME+uVFR
	 /KYpRfNxBkGnbggqNaR03uYg/Hq0t44inLkmyugo7r86OLG5VIcgmm14WZKM7ok1kN
	 GcVPxMs5Uv2sr/kP6IuE48TQYwLCuoKesFKg16uk1ARX+aCXJHdwRHIwiDtmLT8suQ
	 KfpwDfXIU2pmg==
X-CMAE-Analysis: v=2.4 cv=OJiyTiaB c=1 sm=1 tr=0 ts=6b19e978
 a=84ok6UeoqCVsigPHarzEiQ==:117 a=84ok6UeoqCVsigPHarzEiQ==:17 a=FXvPX3liAAAA:8
 a=x5WS-StmgMfWCMWfo8gA:9 a=UObqyxdv-6Yh2QiB9mM_:22
Feedback-ID: ecc652ae9b92eea3c4491117fff64296:squashfs.org.uk:ssnet
X-SECURESERVER-ACCT: phillip@squashfs.org.uk
From: Phillip Lougher <phillip@squashfs.org.uk>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org
Cc: Phillip Lougher <phillip@squashfs.org.uk>
Subject: [PATCH v5 08/23] Squashfs: fix offset in squashfs_read_inode() TRACE statements
Date: Wed,  9 Dec 2026 23:50:34 +0000
Message-ID: <20261209235049.821595-9-phillip@squashfs.org.uk>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209235049.821595-1-phillip@squashfs.org.uk>
References: <20261209235049.821595-1-phillip@squashfs.org.uk>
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
X-CMAE-Envelope: MS4xfA0vuWV5Px2Fc11Ri6eMEv3sBzeh7EB8fXRwNWV7aqz7sjySFPfDX/VLr5bdURimb0Bk1z4uWB8eUSYiTbk9XOaSbvyPk6KxhFNsPVxfAzQC0CEfWjw3
 eG+4s7zCPbSvHZNcOTgOR8yl71UhRWMaCJhOR0QvlphoVDhN88Inm/DpB3Tu4F8ssxwT8LnGhUErrOpR4NM7KxsymI+c66fW7v5D8wazUV/afWAwebudvvOC
 D+lhtpv9dJJzeWlBkV7xSCspzSzkJKVeVf03omPfvgWFuoFZIBs+Zh0yP0sEjc5U

The offset used in the TRACE statements has been advanced past the start
of the inode header by the squashfs_read_metadata() call.  This means
the offset printed is incorrect.

Fix this by using the original offset, which is obtained by calling
squashfs_inode_offset(ino).

Signed-off-by: Phillip Lougher <phillip@squashfs.org.uk>
---
 fs/squashfs/inode.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/fs/squashfs/inode.c b/fs/squashfs/inode.c
index bc7c81d442f2..66858fabed1a 100644
--- a/fs/squashfs/inode.c
+++ b/fs/squashfs/inode.c
@@ -184,7 +184,8 @@ int squashfs_read_inode(struct inode *inode, long long ino)
 
 		TRACE("File inode %x:%x, start_block %llx, block_list_start "
 			"%llx, offset %x\n", squashfs_inode_blk(ino),
-			offset, squashfs_i(inode)->start, block, offset);
+			squashfs_inode_offset(ino),
+			squashfs_i(inode)->start, block, offset);
 		break;
 	}
 	case SQUASHFS_LREG_TYPE: {
@@ -244,7 +245,8 @@ int squashfs_read_inode(struct inode *inode, long long ino)
 
 		TRACE("File inode %x:%x, start_block %llx, block_list_start "
 			"%llx, offset %x\n", squashfs_inode_blk(ino),
-			offset, squashfs_i(inode)->start, block, offset);
+			squashfs_inode_offset(ino), squashfs_i(inode)->start,
+			block, offset);
 		break;
 	}
 	case SQUASHFS_DIR_TYPE: {
@@ -266,7 +268,8 @@ int squashfs_read_inode(struct inode *inode, long long ino)
 		squashfs_i(inode)->parent = le32_to_cpu(sqsh_ino->parent_inode);
 
 		TRACE("Directory inode %x:%x, start_block %llx, offset %x\n",
-				squashfs_inode_blk(ino), offset,
+				squashfs_inode_blk(ino),
+				squashfs_inode_offset(ino),
 				squashfs_i(inode)->start,
 				le16_to_cpu(sqsh_ino->offset));
 		break;
@@ -293,7 +296,8 @@ int squashfs_read_inode(struct inode *inode, long long ino)
 		squashfs_i(inode)->parent = le32_to_cpu(sqsh_ino->parent_inode);
 
 		TRACE("Long directory inode %x:%x, start_block %llx, offset "
-				"%x\n", squashfs_inode_blk(ino), offset,
+				"%x\n", squashfs_inode_blk(ino),
+				squashfs_inode_offset(ino),
 				squashfs_i(inode)->start,
 				le16_to_cpu(sqsh_ino->offset));
 		break;
@@ -337,8 +341,8 @@ int squashfs_read_inode(struct inode *inode, long long ino)
 		}
 
 		TRACE("Symbolic link inode %x:%x, start_block %llx, offset "
-				"%x\n", squashfs_inode_blk(ino), offset,
-				block, offset);
+				"%x\n", squashfs_inode_blk(ino),
+				squashfs_inode_offset(ino), block, offset);
 		break;
 	}
 	case SQUASHFS_BLKDEV_TYPE:
@@ -361,7 +365,8 @@ int squashfs_read_inode(struct inode *inode, long long ino)
 		squashfs_i(inode)->parent = 0;
 
 		TRACE("Device inode %x:%x, rdev %x\n",
-				squashfs_inode_blk(ino), offset, rdev);
+				squashfs_inode_blk(ino),
+				squashfs_inode_offset(ino), rdev);
 		break;
 	}
 	case SQUASHFS_LBLKDEV_TYPE:
@@ -386,7 +391,8 @@ int squashfs_read_inode(struct inode *inode, long long ino)
 		squashfs_i(inode)->parent = 0;
 
 		TRACE("Device inode %x:%x, rdev %x\n",
-				squashfs_inode_blk(ino), offset, rdev);
+				squashfs_inode_blk(ino),
+				squashfs_inode_offset(ino), rdev);
 		break;
 	}
 	case SQUASHFS_FIFO_TYPE:
-- 
2.47.3

