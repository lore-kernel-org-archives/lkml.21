Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181382;
	b=2TSbUKwXXSmjwgmMCu0fl/iTi9X+q54D8JWncgYt76ABRCW5cWtmX0JGGKfh+WiZH3MQ
	 m4Of+3/KS++TYvaR27li0JNjxUqTNtTZA4ok4I8+taSSrBBMJ824vW6K8m9SkYj/sI2Bv
	 MgRGvGjs9kV5w8FkRCoC+LF7n3MyRreKrnu1JA3BH+t2Li5Ky00OHGTOAG0gtMdyzdCbQ
	 npJdnp0Uhc380GuJejmnpoCtJubefMHkWeNJtrjAKGV8QQsL+XbB5F8oggzQD/Bti/QUW
	 nRk26ZylyZBNgIgnzaur3GBlNI99rX5gwbGuZXHwUbvhlNYdQiJciGK9bLvuQm0SWzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uYp2fmPwBfdYYuwqUjKyLhdALUczyw7+Z4gYZJpO160=;
	b=17ud4l1IP1/8edyi44OzQWbVQ+GRMHJ3HU97RB/sDKVm5QvAjEp9g52vxqI8V1PjzSx8
	 +ldMeEBDlin8J17ga8Sb08JMYniQ6jjps1/JLXWGANRZzB+lsrnSBjNH57j3TL3cxrmqe
	 bcqq1sQLuGiPHelvdjYJl0DnPaUcIEM5M0QdPFi/R5GdnC4Jl+UCtzIbEazAF62lcFAlT
	 XatwzBPMlmBrG6yNaGoUWxFtK9Pocmp5tPigCttdASztOtAG+1De+Xvf+CDalIyraRl6/
	 6chyrHpkrv66rFYE0B17843RKwSG8CDWYzXr39WLUcNkZIgts91h5orNj6CSN+5lNeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="okLSS/cn";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39CBB606A32A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39CBB606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=okLSS/cn
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-498f5fa5103so7450696f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181381; x=1796786181; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uYp2fmPwBfdYYuwqUjKyLhdALUczyw7+Z4gYZJpO160=;
        b=okLSS/cnuB/TqqHQ/GVsB95z0s3ZHM8CDHr6IdQG815UmAMDOYo4ODrJLXh+Mzz0VL
         KrNTYZd16h6tqetfETHz1Wdl6AkOkwFSLT8II8n/ItRswSWSKDrmLQO7T9/NtZXyLjBX
         e9CCaUyEGECUfOzSE8mcrHIehlIzXxQFxoP2NNmMuTnC8jCrLhD9hzfCO5/UKb2bk+UI
         t9rc/NyVPo+1mDXTPGcTIWTNmIQMQv6aTFX1PKCFVTDzEnrmycM8BWnt6Vw3l31GcYMv
         TmZ8b8kPYBCqKlnHGO70UPsslHvH5oE4HWYZaHFw0jrnC/QxV7g8XyaplD6A4m+VF2HQ
         +Xlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181381; x=1796786181;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uYp2fmPwBfdYYuwqUjKyLhdALUczyw7+Z4gYZJpO160=;
        b=v2AybFzlsGerTmwK/9CujLfeYVuyXpKU2cIQcuMVvdLeFDLu8HDL3fvj8yfHwp56+j
         cVm81itbVnatFE1EyX6Uhr/DyNfiHk0VynJfP0rZNoZQWCwbhkbPWkSgZahYmOZPOJme
         GVa0SvvTm7jbLejlP+9Znmyhp8SC73U1lFF+s/e+WMTYMIc13grP1HlrZ1tLWqlyDKUu
         MFXo8AIYQx0hCO0Vc4i1Ic4GY/k9OcFDyV+8U2YktQDHc/Sx7c7hrty9jAkLrd67Ubz7
         F9/HDZ3cSTkfQHj3kxeRxrI6adnkMeva/AKDs9FY4UjI3sn5Tg0gS0Hzzh6FcOA8dbsg
         xqfw==
X-Gm-Message-State: APuU4Z9D5OUcQ31k9PqXJzaPdioIKjGGSxmLL47yz8RRN5Yy9CW+hUJM
	8DZ7UxFYnlWM6j2pXeN1/wLLpOxYaGm3UGkCDdbOmQiLuIrkWfKainQd/ltxQhyRzIsaIXkO
X-Gm-Gg: AZFdTZfZ2GJJXEZvCWxpVbBsIACqSLQhGFi6ZHPsjxZmuq9UfHAiqELjAgeHe6+w/qu
	FQaz8nIVchGWRm8cGWD91s1O1HOYaqVkeHCfNVGt889IQmdZy5wgakjdQ5Ahxg1H0FwVtYaRRiU
	PSzl6+i1gBCD35uI6YFVNLlBXSmJHqr/9rhoTbLx7ukwv3ATxPlaL18KyYmknLDANVTmF/LaTHt
	6VUIRM1xFNTMd7UP/HzDcgZTJ6SKLZe43q1fM1tkpsW3ofoKFw1zeTIiSiiJGqMhttOmsuaIOlK
	OcnYPaKl1RGbt4Mc5iovovjGK1ytXb1/y5O5wMfls5fB+ciPoBP+ryVtyakNUiTyQjJFQKjIGHN
	BJNUIuRHTH+zpSvN8+u+iVX8ndSlOTvr0QtXINGlVMyZNPD79FaW8+WvWYxMSGlXtwpuKKaJ4fe
	wXryn88yvZivwZobvgbKwM7qQnWtrP9wYxwZLjV8abgBCP3q2xFurjXryVJ8vA5/BzpJZfGalZY
	OxVnJMyCBS/6/C97D1hryd6aNI0g2yX1sI8slZ8/ucS6AFPfvmz1rhdVPZEIfWMxSUXlK95/XMo
	nzPGV6fiTcDkvMuqOzxFPhX6shdQyxO4+QCtFQ==
X-Received: by 2002:a5d:64ef:0:b0:4a3:d1d0:a38a with SMTP id ffacd0b85a97d-4abb367878emr81237586f8f.14.1796181380661;
        Tue, 01 Dec 2026 19:16:20 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.16.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:20 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org
Subject: [RFC PATCH v2 15/22] ceph: Use PAGE_SHIFT_MIN in the ceph_fscrypt_blocks() build check
Date: Wed,  2 Dec 2026 03:15:18 +0000
Message-ID: <20261202031533.1665444-16-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SHIFT is not a compile-
time constant, so it cannot be used in BUILD_BUG_ON().

ceph_fscrypt_blocks() asserts that a crypto block does not span more
than one page. Compare CEPH_FSCRYPT_BLOCK_SHIFT against PAGE_SHIFT_MIN
so that the assertion holds for every supported page size.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/ceph/crypto.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ceph/crypto.h b/fs/ceph/crypto.h
index d199dc8410fe..612f477e5164 100644
--- a/fs/ceph/crypto.h
+++ b/fs/ceph/crypto.h
@@ -122,7 +122,7 @@ int ceph_fscrypt_prepare_readdir(struct inode *dir);
 static inline unsigned int ceph_fscrypt_blocks(u64 off, u64 len)
 {
 	/* crypto blocks cannot span more than one page */
-	BUILD_BUG_ON(CEPH_FSCRYPT_BLOCK_SHIFT > PAGE_SHIFT);
+	BUILD_BUG_ON(CEPH_FSCRYPT_BLOCK_SHIFT > PAGE_SHIFT_MIN);
 
 	return ((off+len+CEPH_FSCRYPT_BLOCK_SIZE-1) >> CEPH_FSCRYPT_BLOCK_SHIFT) -
 		(off >> CEPH_FSCRYPT_BLOCK_SHIFT);
