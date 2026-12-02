Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796250859;
	b=v/ABG6qTmDuZynyWZ/LVNHu+c0mc6HkcG0jD80r337VrMO4hbWNiAL1L5DY5whdkj9q/
	 hyIWmxXiP9buT8cQkzSD+dhSg30ZC3WDegP6hokA/ZrtQdOaQmeSg6bD1dBL/Zonxsqd1
	 q2W2eB5ClkuWc/m1kIRIMJuM2KQ+mogpHwKPqsD0cjeM9sYRA0ZZbvJAxlOCfTDCPDk9b
	 FWpV9zOd6gNhYPztsJN5UEpUUpOyVmbnQtv/mrk6nO48pghVeX+Ee+JhTULLAba68AN/8
	 U6diavbBj7XcdEVzQH67rAwCAGjcRxhdJYTiN+Hfjcqojy6ZBzGy2DbUOwJ7bZ38auA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=gYXaeTVqnw/xAO8nLCxG3M8kIjxmcqbKXxlTcOXDFrE=;
	b=vfTcn0EzlHxCzDH+m4IK5vgcDP9yAHynVpo8ix+5dGZML74sqb6ki544fTYJvWQv+I6R
	 GGkvXjefA5wlF6ZUjdKHVTN8aDNiOFsj3qN/IGBsuDiHc3BnagZ2CFPFNiawS8BFB1frJ
	 L1OvbPzZyK4sx3SXqvW5N5XiC5eHvRWz7kB4d1R/2YjQhvD0e2bgbhRwHbtyZLIZ64nn9
	 yfYH5Qz/x3PnOkkuJ4k1MnLrAV8T/ACpjca5hw/LLaeIPiuDKFudSZ3OitNDePfekS6El
	 QogOPYZA2/MLLLjv1UPQhNayQDi7KPIGQqXPZSMXDcIs5rH6QskfJLnbkq3ThOh2hMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fw9Sx+Mr;
	arc=none smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EDAD606A334
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EDAD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fw9Sx+Mr
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67da62357acso4349756d50.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796250858; x=1796855658; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gYXaeTVqnw/xAO8nLCxG3M8kIjxmcqbKXxlTcOXDFrE=;
        b=Fw9Sx+MrUHkGIR7Tt73C4a+Pr5rEzlEjl2wFJtPqYMKlIzPtOWvc1+bZIPdUmv9YDG
         6M1ptfS7QzfTmPA3d6efBYHm67UKFCtyACKC9d8fUPPDrKXPQg9j29oTpa5OI2J8ySud
         XLI50g5dk3RsYYEStrfo7jFTgsBAb5UvxmX4hKkvwyr5RKvRLn+CWuxerHeqcuLD3w+F
         AcUEqoF/Xvj1Gl4gnu3085Gii3HSqkQDnopZUxQlKC+mkSw0ItXgr33IstTtedEj19oV
         lN0eHJCnEYYWa7YYozkr2pBLXOHrUR0tfWQtetqhRA6n0xeZ8W3AbuVTM2I9l7IZ0fwR
         jIgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796250858; x=1796855658;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gYXaeTVqnw/xAO8nLCxG3M8kIjxmcqbKXxlTcOXDFrE=;
        b=lwTJSUw/QWGr5YCJGuLJxQW2gZX1Cl8wxJvat5g8zDsIo7o6tKnmZHlDY5uG2hD4QV
         kknACVvk9uE4Uu9wazdSejMhKM4hd/WKHLPZU8AHeBVXbxHmXfXGfwujglbay2BvJ7AY
         eNmeIUfeXHisud1HIMgylxmEF4aU3C7Wq2PSHzo8f96l1NQe37QqG6XbwNNNYDxAaOBB
         iWRYltuLGqO6rNCoFJRp6t3IpHq/iyC9U7pB8EljQCiei1sJBlgkmwniUPI4uOd4YL6U
         E7ElBzbkW+YzDytJacscusQpAZmaUfSx6pvPoCrogLkPQUAhpaXoMnxpT1pReXwAturx
         IPWw==
X-Forwarded-Encrypted: i=1; AL+hErH9iR9GK30talPRUEFfcL1iyGDMH+PECdStpyne/etWpTnmZbgTYN8TcINbZk+ZKjNHR4CM7B4iTMGsXfE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WPDMdMedvX8x2S3OSaIhGacZZ7TCUttS9kqzoM7NefjkVIcAf
	PtLg8H3WNjSMZyIrQQwY9fZqDVvQmVCfx+uOpwX2/jNy0NlXVasC73tZ
X-Gm-Gg: AZFdTZesmMzX2Y/Rag7q42ErroBjcaopHg3HBuePSSU308mXxQRLAuTc03uEHL350i5
	LqK/JkGCdhnl/lUCsz+BjTF0X4X8eLq2t3fFMyyHDJFDhtd01aauFdvis8m/nt48vx/Y4gYqLyT
	u+z9/E3WndYo8qpsL53F3tZgcnW9G/HfrfjqYE6oJ5B5eONjDBewaC7qXqT5PDH/p1s2kE5OD2U
	CGL+6Jen867O7cmvwdKKKMQo/wY0BuTX10HxRnaAMPFA6xM1hPpM/HjGwpAcYku5Ka6gxEJUoZ4
	t+ngvDmv+9EH2S1GHuSYTn7KkSDvzGTUm9qw27IuvxtmnqczqRJ11IKqhgYsD30WpBVldcDxp3j
	cpV61VsIkURyVc79rLQRMInbmUChbP4ZCL6y7Sbf9qWZ8vgbTfsJAe0EgnwnT5dgULIVzrTIqch
	uCnK/L089uussrZaHTj3VA+wfFCkrD8drGKMN0E9Ud86NM7RV02EMzhMoZ2w8Urumtu+G4b4K3e
	iYIk9nKhlOLs+nlS2bN07ypo+htiB7fuW2Pz13dDeKip7ULmuT+20y7Q12Wz6XPXiTLokPULim6
	eD1rHgMftJnUpafOFEs3DMrvLUalUOzmvQKpWF0neuRhezHAP+2cyTh3/yZXQMZrrQ4NjLfs7QR
	DdUo374W8JVV865ZOwB+9XQZKSaorqVLWaSReVS0BKe0FWOi3wiXnAHWWMMGQOGI9phjgokTSmb
	T9q0p829w+zh7erQJvoQ==
X-Received: by 2002:a05:690e:12cd:b0:67d:bc89:3005 with SMTP id 956f58d0204a3-67df440f168mr20487376d50.37.1796250858194;
        Wed, 02 Dec 2026 14:34:18 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net. [107.220.129.194])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3378f59sm18006055d50.14.2026.12.02.14.34.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:34:17 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 02 Dec 2026 17:34:12 -0500
Subject: [PATCH 3/3] drm/amdgpu: don't unmap legacy queues through MES
 during reset
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-amdgpu-devcoredump-fixes-v1-3-59f622a29769@gmail.com>
References: <20261202-amdgpu-devcoredump-fixes-v1-0-59f622a29769@gmail.com>
In-Reply-To: <20261202-amdgpu-devcoredump-fixes-v1-0-59f622a29769@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1971; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=IIhaWpcUX0Ged5riJYBRieKCdsY37vCuHN+vH5E4WW4=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIF5jycbf02RZHn5O4ljuv3uq19a/aswmHN4xWWk/cF6
 9+dpB/o1fGRhUGMi2GmmCJL3HpFllltO5b6nJb+BTOHlQlkiLRIAwMQsDDw5SbmlRrpGOmZahvq
 GQIZOkbxEDk9Bo3M4uLS1CLdtIIih7z8ksSSzPy8Yr38gtS8gvQCvbTMtJKMjPyi4lSgEXp5qSW
 mro5uRoYGJpaOFmZOFo6mJs7OToZObo6Ozq5ORpbmJgbOlo4mrpbmDFycAjDXFCYwMkzcJDrb/e
 +f/ZVslv7WnrGd69VFExafKBHq+xj/Y/+uj6GMDM/2ygfvPZB01FQx78jn73/WTLPXKJ5zTKLsP
 pO7hXbuWm4A
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Commit 7b1ebbe856fc ("drm/amdgpu: Avoid kcq disable during reset")
made amdgpu_gfx_disable_kcq() and amdgpu_gfx_disable_kgq() skip the
KIQ unmap once a reset is in progress, since the reset tears down and
rebuilds the queues anyway. It did not cover the MES branch that
commit f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue") had added
to the same functions earlier.

When MES is hung, each of those unmap requests waits out the MES
submission timeout of about 2.1 seconds before failing, and the
failure is ignored, so recovery stalls for that long per queue for
nothing.

Skip the MES unmap during reset as well, matching the KIQ path.

Fixes: 7b1ebbe856fc ("drm/amdgpu: Avoid kcq disable during reset")
Suggested-by: Jatin Kataria <jkataria@netflix.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index c5a2dcff5058..0e9456b57577 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
@@ -586,6 +586,10 @@ int amdgpu_gfx_disable_kcq(struct amdgpu_device *adev, int xcc_id)
 	int j;
 
 	if (adev->enable_mes) {
+		/* As below for KIQ: the reset tears down and rebuilds the queues. */
+		if (amdgpu_in_reset(adev))
+			return 0;
+
 		for (i = 0; i < adev->gfx.num_compute_rings; i++) {
 			j = i + xcc_id * adev->gfx.num_compute_rings;
 			amdgpu_mes_unmap_legacy_queue(adev,
@@ -636,6 +640,10 @@ int amdgpu_gfx_disable_kgq(struct amdgpu_device *adev, int xcc_id)
 	int j;
 
 	if (adev->enable_mes) {
+		/* As below for KIQ: the reset tears down and rebuilds the queues. */
+		if (amdgpu_in_reset(adev))
+			return 0;
+
 		if (amdgpu_gfx_is_master_xcc(adev, xcc_id)) {
 			for (i = 0; i < adev->gfx.num_gfx_rings; i++) {
 				j = i + xcc_id * adev->gfx.num_gfx_rings;

-- 
2.56.1

