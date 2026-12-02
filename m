Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233649;
	b=1XhCAQRJ6uEi7u3SzZlgkde4wZIe5atDxq3b+S6tvL2D26y9k1SEK7Kv2e0pNy9p7x7t
	 Fvs8gkyUlLiRMFqTkY/47VM8hyImcZr6ppalm2CVAr2pN3/8D4rnHmaZghrHVSxy0PT8y
	 46Bcj0DgZihEerRcw2AFXE4dAGC+Di4pvctJMAqKhQi1H8e6iTV58Zsv9yede2iUQ60Z3
	 Gg8P235dcgNpO+K1Ni6h6gf5mr/jLcRSrO2PPorAZEqtbMDlYqw9CTxsQhgEH0awG8otP
	 K/xKycHbML5+73CcTaPUGI/rzjt2y9DuJbc2GUIiO+nOrT3/GaHU/afgUiyd6KZRMOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jAXrmVHFWM5VrrOQJEYS+2t9iwwiq5l3dOqdT+gmCXQ=;
	b=yBBYEZJ2NJGs2yLjzCc3cT6pGZa4SyJOz2+A6E+CTJn2Ii0R+Hy+YCQ0/72xEH2FepR6
	 unLCJKnrvxH7HiBr3YqLaMmgGZuI+SQAFPZDUo1kW38Q6JL6idoWlWpPSL9o0Bijbn/CF
	 k+MaNtCGkmkM/YD4l+pWzIHC9yfiHhSDhfCfX0HQp2tTz91gKr3/TI3KsZdi0uLbYQaBp
	 dX0u/FWHvyqBMTk9tXvFRIAaXgcg7JIW0wbBTjkGKQe5ff07S5y/huaK7t16vjc6qS+t/
	 r0YyKCzlou2EpEiTeSIJzhGpwqBFbg4Df4mhyliMDpgIMnXQME5Th702/JucsWNIyhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADQckItH;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 983DA606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 983DA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADQckItH
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5bbedcdbeso3544926c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:47:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796233648; x=1796838448; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jAXrmVHFWM5VrrOQJEYS+2t9iwwiq5l3dOqdT+gmCXQ=;
        b=ADQckItHTQQSz7IBBTHflOmX/XOzH+znAYHXE8qcYjB//uoo5JHbVKNw6Lns0NFvBu
         lbTexEX+Xt5mn/g+pwk5i5Iwt5GRD2l4eJIAh+yoJQ3TTLVi6YzR5sfUVkxBiH4QOqqj
         UTWUXIrYgbqtad/MrmevW5VYsWWVzQSooJ/FLqTbBbHgMCHEAhJR3lXQ58zuEz+4F9WW
         f9GdvAU1gGqLJNKH3xZZLx8R94bWltI/1ma4YeDDfYyBjEPxKSTpeZ41laZ8VrZLmM+3
         PaFBNse84QblM6gEHtrYQykjOcYQsYFG2IVfoUuKoZxixF1SIRPXTFjRs0+kDNfPpJrH
         aK9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233648; x=1796838448;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jAXrmVHFWM5VrrOQJEYS+2t9iwwiq5l3dOqdT+gmCXQ=;
        b=zpa/MPVEgZ5Vg12Ae86lVzXWPk2gmaJ8y07hDofpLJwtfOXdU4115hLdXZHsVoZ5p9
         b+dgXF71F7sU34TncIlzqsl0Ry1+LCbQ0q1+x9EtU/GNXCEB4NOUATUpjqzadItyJVaB
         E4VpuYqTxKGOsHgEf8xew+NutrTmFtMxb2wOpk7CIgvqCZJAprxAbFedCT0noNxs5iYG
         c681Ol5AXOBHhfb/jDhlsbCUOu5kwqu4dOSr/Xl7WWJwb1ZJjaWuCmc3gk80/I7dR+Tq
         3VIDW2aMfPKid/hotPhcIw07hd0UjUrOE2yGjTHhbnmKJX/aWy+Pher20BPLZty80Ekn
         plcg==
X-Forwarded-Encrypted: i=1; AL+hErG3ngWlC6vcw3hIPksywGS7GGZrLAsubCCjiFb2UVOXZCWMuCaZCKCXVUWnofsae7pOOmX4qHNtzxxtfRg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7G13xm73tF9SNsvB/WjKcIf4JTyimgnHe2ohAM1APLDL4zwH/
	uIYId6ETZ2Uz7t4e3b3TMgbQDPA2kgg949kFwvxkfdzQ5b7Qt+Bkksw7
X-Gm-Gg: AZFdTZeJ+TClRxmJ6QpZKN3YUE0D/Jqski2F4HfF5QbU1VzS1BKzg+1uNEcn2I8L33n
	lckDd/ln/OLp85a/ptF0oZM1RdvJNurORORY47NcF5+PMNdakCZwqllMgLqUV3hR/i/TBHk4kiL
	jdw6tZh0HlrQFvUoOPs/bl2nGuYr/pNg85ATkfhMjzm/RJufxviw3CCaI6sWjZxnAEqOsfiUCry
	PxL1VwyxBqlvoCQNLtewGRjIx/ojJ3yfD+9P2G0oA7R8RtbYzPti3OZlLvhbbNK6lZOWVbXfiRf
	yRxKJcyCHOrQIGaS5BeMcUUuMqZiUFxm5lnG727YPI4mnMoTH29fP3MXHw9yctdH01ZIlk+CtmV
	rPHUm0a7Ot6yAPFTeIfDSCsGpLoODoWiyLcRCemR9P/+iqwGF+UELFA2eeNd/MQlzJ10EgNyiNQ
	jj9iUS5xjXXvGAD+aVWLGdXzYo+qzc7Yc1kybnF8I6DUjimD3zNrG0X3ckI4y+v0J6ruuHWvAy6
	K1+Swkc+/0U8EgjPQkq8Y+RsTvB2QE2bu+bOOshEqGV5vCd1LXOTg/ffnalLCyyQSCohmocug8N
	+8O3G7+iW8UAXFtIkl59DggspkS9/a/x9SdljWGqo7FIvWsa6cpcxW8jQ88bplsNjxZg
X-Received: by 2002:a05:7022:45a7:b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b5568c7032mr57422356c88.20.1796233647584;
        Wed, 02 Dec 2026 09:47:27 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm149126164c88.14.2026.12.02.09.47.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:47:27 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>
Cc: Guicai Ma <maguicai@kylinos.cn>,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] apparmor: return 0 from unpack_tag_headers() on success
Date: Thu,  3 Dec 2026 00:47:21 +0700
Message-Id: <20261202174721.3676225-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

unpack_tag_headers() returns int, where 0 means success and a negative
errno means failure, like unpack_strs_table() and unpack_tagsets() which
unpack_tags() calls next to it. On success it returns true, which is 1.

unpack_tags() tests the result with "if (error)", so a successfully
unpacked "hdrs" array is treated as a failure: unpack_tags() destroys the
tags, rewinds e->pos and returns 1. Its caller, unpack_pdb(), only checks
for "< 0", so it carries on with the tags section unconsumed and the
profile then fails to unpack with -EPROTO.

Return 0 on success.

Cc: stable@vger.kernel.org
Fixes: 3d28e2397af7 ("apparmor: add support loading per permission tagging")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
Reviewed-by: Guicai Ma <maguicai@kylinos.cn>
Tested-by: Guicai Ma <maguicai@kylinos.cn>
---
Changes in v2:
- Add Cc: stable and Guicai Ma Reviewed-by and Tested-by tags.
- Say that the profile fails to unpack with -EPROTO instead of continuing without tags (Guicai Ma).

 security/apparmor/policy_unpack.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/security/apparmor/policy_unpack.c b/security/apparmor/policy_unpack.c
index 24fbce2e4322..b6864757e6dd 100644
--- a/security/apparmor/policy_unpack.c
+++ b/security/apparmor/policy_unpack.c
@@ -841,7 +841,7 @@ static int unpack_tag_headers(struct aa_ext *e, struct aa_tags_struct *tags)
 	tags->hdrs.size = size;
 	tags->hdrs.table = hdrs;
 	AA_DEBUG(DEBUG_UNPACK, "headers %ld size %d", (long) hdrs, size);
-	return true;
+	return 0;
 
 fail:
 	kfree_sensitive(hdrs);
-- 
2.25.1

