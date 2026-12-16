Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418338;
	b=lFS0YGd3T00QqwKuTpHOfuBLj572Bi3LUKrvYFqJmPFF5taBRaCiAkL1YUCyZ/uEV6sF
	 AlX2bewyFpKKnBT5lN3FgEBl675jZVotd2i50HLrAMMn0AfggXZiDhXpXOmoA/+1rdICS
	 FXhbqYxScqJBiuBYxYi/VOTO6En08iUuVtSK25RJYSLbOInBFIItLyusyPhiWDkI1ZB9R
	 mqgDRQp35Sf+AqmRfOvRyeZjtjeR42oOdVqrdOMgB2LVxt4n01tHBsR2W34RngoOHAhDF
	 kvzTzTpy9ILN09PCq1lbAmoxKeDvX6JM6gZMaDvA3PH05gTlB0Fofar9SjDe35j+FTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/m0dW0JgZqwGKDpOP0wLG8dQW4A0mV/nToEiemmFGoo=;
	b=AEkjQuxcxKdwLvGtXsDaGIIcq8BPtXX6i0bobxZWt/sHxHXe4E37zLZy313ycUmVW1Gn
	 K7W0A5lT7aLUewyrMIGJbqSdTouQfunVM0wK3BL55ROSJfEy3lm8jyN836+L0SQX+9eWz
	 0dfmsYiLPvG08pUuzvmUfo+xBTiLYfKpBihPbpneGH74pQMjY06gvyN8Mk0wnQ5Uee0gj
	 /CWj/PiyAqeTsmwxD6I5DeUnEQISLw2kG/9WNFmfK8WvKx3T/EVMNONvyKg4pKlDfOemG
	 WEaO2t7gdvb1gmUv07a53pWPP7a+WN67aCP/diUqWBx0qq265Akn1x7br2BtLbPbXgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="iBNy6Ti/";
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC43606A683
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CC43606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iBNy6Ti/
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b413997581so1042016a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418338; x=1798023138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/m0dW0JgZqwGKDpOP0wLG8dQW4A0mV/nToEiemmFGoo=;
        b=iBNy6Ti/prp+We26ZrOm+MG2WuFpRk9eaRtlECqokXq7WQHoNcWu3hfezW7zHkXaCD
         2cyFu99uRo6Xx34gG+9in3raPFm0pakHxrxBszkt9K0kLm6/BqnAVjR7BugSyBJ/bje9
         bVFwPqWr8aTa+2fR9wm29VvfgvJjWw2/HkF1ayJ4/t7lrY42b34o8/BKft/+lcf5213i
         ShDeXp9P+6mMuFi88le3AfcELE7yXueSdYFZgqtEj/mlg6OYq0fKJxxYyHONv0NkZ7kt
         Yka+7Qf/VplTvpkmfTZpHsN0sHjMtTNyo+CA3dkVKbxjxNISipkJBZ1ejqO9kMsXsRsf
         r0lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418338; x=1798023138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/m0dW0JgZqwGKDpOP0wLG8dQW4A0mV/nToEiemmFGoo=;
        b=aD6naIwWLunsBEQgZ4fGLw2Z2j6DxuBf9gqb7zxX0QPwg2x38/hVQiuyfrFRawrnCX
         PeUgTQY9d30b+4WrSeD6ZZP++bPaeAzhWlh7bkHoOqU2mx7YZGWainaAskzJqUXRobQc
         l45XJHx/4w5d/QyNTe0d2YCeWkDPlUYOYeBgP5AcGuEWFLk1ugHavqpWR1Q2Fv0i+9Z0
         nqEsDPbpGhVvyl6rvSXD1O3ERXLPGoeazKZDRnvK2tCYHqic1TTek5tcnSx1/wEvtt23
         GXOrtkwtbW2no5Xf3QkNZUQ8FfoLhCiNtOAecWe1HPbHmdydqPqeoPPtLQdF2x/YJOFZ
         grDQ==
X-Forwarded-Encrypted: i=1; AL+hErHAMhBbBaQ1+O2EoszCdGw4p4J+N636ghNBkVPkP0QDRv10x+5UP5HA6HF+EZrJ6qs4O/8Dq62G+vF8hxc=@vger.kernel.org
X-Gm-Message-State: AB4q+uETVECNn7NgJf7svLW59qndm662PPV6iBImPZSFXyZECQ8ir1wf
	51egRN+Fn4GSUJxYaUcIBtBWfhXOL4/SFaILor3lQlPRTnu0yYDkCcOoqCnHgHWIiuA=
X-Gm-Gg: AZFdTZc5S9rT2OFPbO1OF+Djt6htXtUTjQp7kmXlcCNwHrNBqzbCu07dYzas7+oJyBE
	vml0l8Nqsep4EQGUto5rr0+M0yQ1TKaaoayZMLV2alpQH8+Sr/7GwPx4dEMfoqIbCC5pA0tSj0+
	kI6ijF33fztpC5wpAbT1OVMO1rL4d95vxFQj7EwUP0c0Hl+OxxiR0hCrta7A7fdk5Z3qBI0W3ip
	JwJaovuX6PPSGM1pReKMnRcEeqmdZ+D8M4PUkCjRUlPESlYZTfKA1xs2DXfzdXD6bui6A76B8uK
	NQ2wcCfZeeP/mHarzSx26dNcmiN8jp419gEyWSegeubeLMT4KlpTYf1LKUByOyNqSQ9YM8LjTCB
	2yt9kDoaFpyZeSSVpmMkhPlcgEXpWRuee9OWD3BKQM+wRXN/UvtCk1zjIKYrTO/yfNwPRry0a1w
	tyBJsXTBqeDA+drZX+txTj4pxMSbz6Tr1ODJrp5S9X4NuO984KfhjdNGDCZNGONLbUUaKMu2iaQ
	8RbV4uwOkxXyOYwNh9sqHhig55j7D3gS8S/S7JGtHy90g8K7/EIWFK8GlKYFmLwv//PdXMJcPvV
	XZcVnuW0klGYwTaDbclGOyUebH9CqsqOUEq22w+P8NCqxmdU7mV4f7iqsPuPkHO+AvfIDRyYF4g
	KE+eN77dYCzeFldqREpm9wLPEpFo0lyDFS99Z
X-Received: by 2002:a17:90b:2749:b0:3b5:a3:4433 with SMTP id 98e67ed59e1d1-3b946181500mr1936903a91.34.1797418337814;
        Wed, 16 Dec 2026 02:52:17 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:52:17 -0800 (PST)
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
Subject: [PATCH 2/5] ext4: report the project ID and PROJINHERIT in statx()
Date: Wed, 16 Dec 2026 03:47:34 -0700
Message-ID: <20261216105146.1375614-3-adilger@dilger.ca>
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

Return the inode project ID for STATX_PROJID when the filesystem has
the project feature, and report the PROJINHERIT inode flag as
STATX_ATTR_PROJINHERIT.

Without the project feature every inode has the default project ID 0,
which cannot be changed, so STATX_PROJID is not returned in that case.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/ext4/inode.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 10cd85d4c7..2461a901d7 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -7218,6 +7218,12 @@ int ext4_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		stat->btime.tv_nsec = ei->i_crtime.tv_nsec;
 	}
 
+	if ((request_mask & STATX_PROJID) &&
+	    ext4_has_feature_project(inode->i_sb)) {
+		stat->result_mask |= STATX_PROJID;
+		stat->projid = ei->i_projid;
+	}
+
 	/* Return the DIO alignment restrictions if requested. */
 	if ((request_mask & STATX_DIOALIGN) && S_ISREG(inode->i_mode)) {
 		u32 dio_align = ext4_dio_alignment(inode);
@@ -7258,12 +7264,15 @@ int ext4_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		stat->attributes |= STATX_ATTR_IMMUTABLE;
 	if (flags & EXT4_NODUMP_FL)
 		stat->attributes |= STATX_ATTR_NODUMP;
+	if (flags & EXT4_PROJINHERIT_FL)
+		stat->attributes |= STATX_ATTR_PROJINHERIT;
 
 	stat->attributes_mask |= (STATX_ATTR_APPEND |
 				  STATX_ATTR_COMPRESSED |
 				  STATX_ATTR_ENCRYPTED |
 				  STATX_ATTR_IMMUTABLE |
-				  STATX_ATTR_NODUMP);
+				  STATX_ATTR_NODUMP |
+				  STATX_ATTR_PROJINHERIT);
 
 	generic_fillattr(idmap, request_mask, inode, stat);
 	return 0;
-- 
2.43.0

