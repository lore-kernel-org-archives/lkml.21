Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796250857;
	b=n/qiwLJKmxayFobmAyBxvh2wCuKkHJdoPyR3aXb5VU9Fa2k+uO4gufDENRPmiLSuYw7a
	 tK/PFOAa7D2j/FC9GtUxRbRmu+Y5nnc7ESiawigVYz2JiecMJ4v6JtPbt+SqQRN/JI2pM
	 94Tv7Fq17GS1zzoGmpOssjq135KZt6491KbU66bV1AukEzY3l9Bt+XmtrjlANI5nk5kPh
	 MfSpftt0XZ5ybFrv0CCsPOB9Etro9t1VMq1wOdQSy/C0BctzgMtzm8YNhdCvi6od6deAU
	 N/ROVP2U25e83bmHFmsbp8w68zP8PUA+a20eVONTfcgXPHqzksq1SZe19QVceq4t2Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0fFN6dOE1CCJdAvDxWIqWdM7VPOA5fszbcS5jd8Yu6Q=;
	b=xBVojl5DZ78rcQM0wqRcddeYspXuF1N7PLz5n48i1oIuXOYC1UPgJ4TgxsKBDIVn7rPx
	 jwhToZ5H55622FWlVsq4P7uBIIw0NojfCDVOqWESbsx1P/0uLgJBb85voySJWsnYf/mu+
	 rUTOByBfmvc5PsVaZ47eqxb6mqlNnsJQgMbaKPv1jOlTNqC3qwLSkHgJTGvS/hLX4EJSr
	 Po0zqNiu4sc8iwVp0Pb7SQt8+ljrejWnCop3QvDlWcA1+zIxsuDZn9wDnoM07g9ijKvRK
	 cBz/jkXvWkOaY05KM8HNs8zsam/b+X/67iWreNKfkzlFbZvnOnnok6qs3syVkgyK/zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wQDTGzWK;
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9F6606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D9F6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wQDTGzWK
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67db1f6f50eso14599672d50.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:34:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796250856; x=1796855656; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0fFN6dOE1CCJdAvDxWIqWdM7VPOA5fszbcS5jd8Yu6Q=;
        b=wQDTGzWK1qYQsRTYxw2jgjz7GOL3K+K7LVNuLaIQCxQdCfPs2QN0bRSYP2z/A4IF63
         U8/+VcMs3PqfvL2lDq1neVR0sSToDPZxNm9GcGJ+xF7ftzOh7tb4KBZ72C0rGfSjHTui
         CzYTB++qa8F2j3/EVnDB1Lq26L01VEigzzhtG1Arg0mobVpX55UZKuvUnop3D3OiXM5y
         iGoCNwGUKiu5NrK2tCi9FvSRp7vDakZFU569uiRdV3rJgJgAnE+AiON0aO7y6etEx7Qy
         vs1uEoGFFP2wSb3iiybzkh0KwIG7JpHNSSmu8yXa5P8f9fgoIxje4eQCPIcxt62qFqU1
         bQiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796250856; x=1796855656;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0fFN6dOE1CCJdAvDxWIqWdM7VPOA5fszbcS5jd8Yu6Q=;
        b=1od8zJX4gTDsj+njUSwjw/3QlMaNm8uZ9f9qwIASeSyaCWhl+oq8MsB/HpN/d77lGj
         tNuB3LzvSbUbsQARZs6ZMWgKU6bBjibssrSCfdfQCYFB0O2qqAJJiUnIIV24+ya3rqng
         NGe7YBlbagq8ARJLtWq3/FOzzcsOMaBp812yBMEQHzzcyZvsUzM4wUCO86Juq6UZWs/v
         gRvGQX5mcuYZNmMZDAY2CmrkZ9TML8PQSXBAScDqRCadluuMiRqL7soKKyXIXkxMz3Mb
         DLAR7UoN7WaqUm1QOPPRa4BN1K3ciD4Q8Oa4XJ7rHaf9b+l+Coi5D+9jYB+nfxAiViSz
         g4Ug==
X-Forwarded-Encrypted: i=1; AL+hErEkILYk9TPtUlHximRmh977l/ESgI4W9ubG/sb+KlxJAxM4AfUgCagGhtW34DadAxffnjvilnBtxLR4Tis=@vger.kernel.org
X-Gm-Message-State: APuU4Z/v7ikruseZaazu1NVOQzruQxBitVU8z7GWV4xRCrmlVKFX/haT
	7IQJK9vMDWSNUQ0A1lJWyJYJKj+H6CBZWp5x4dwk2+JdGA7KxmGb0jLR
X-Gm-Gg: AZFdTZeDtoxJl7zGikx2eWvUDkZ2hGuGXVKJCmxP5yGt17EB+Vmkzjdl9CwVo5aAqbl
	Nmm1op27U1SLr5IqmSZCgsZqYx5BsAKs6oLwaNFe6r3pH+es9wMLJJWTw71wkpfUmg7p7fws91T
	bfrkSA+RjxVOMLIfmqHAqQzCEkkl9hcV+joIKd2hVwAldk/MWKL8dO5Z/bD3NbmSxI/glPsS5zI
	m3ZbkGkdmS4CFc4CH/2EmM1FpcbmPUJNA0hQkIcrjgKKiFDgmwKLPdwCxAHgT7QDVj0/Q6cjbFl
	/6u8JJ08Xzxr2EQeiX9R2m0IBVAmgm8uhBkzJy7eJaqQl81/eyWhZRQwS8tqNYpEt+NxpAaAbF+
	PtGpW/4gfxu5+Cp7sxS0YsvpZ1CnOoVa9LOJZPib3+CbzoveB1K0aHTpRzu6nfJDgCmkPx0vze4
	i3Yfx2RIQVFeqGPFfpPZMbSY0PtL11MUdIC99JfPoa5TSvJ8zm+jxfhuQEGyyJvZaORHli3ColF
	8LjMZ+PbCjYzkaAfa+4VcDdBwsV0SRs5xlM3duNIsJQR0zWVLNZ+QDTkjcQRMymMwc/TEdAv0Vv
	Vllc1AchKTPzWMUpaJLjnnGtgJPucCwwvsstAyy9UHlB+1tm/Gm2vyhSHVP3l1+sXbKllTNeyMV
	Y1w6T2i7H/bdaSuA2f1Pp9hROjwjhXDHl8P191PMssvARRgJBsy9JlGWfw4beAaAybzwx3nPxeM
	tkjbLQh0lOEy/+ytKLWg==
X-Received: by 2002:a05:690e:4090:b0:67d:c61c:f42b with SMTP id 956f58d0204a3-67df4415fe4mr20895898d50.51.1796250856289;
        Wed, 02 Dec 2026 14:34:16 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net. [107.220.129.194])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df330d552sm18668333d50.5.2026.12.02.14.34.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:34:14 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 02 Dec 2026 17:34:11 -0500
Subject: [PATCH 2/3] drm/amdgpu: clear stale JPEG and VCN1 IP dump pointers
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
Message-Id: <20261202-amdgpu-devcoredump-fixes-v1-2-59f622a29769@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1492; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=cP4G1mk9AHRCEq5LVyhZPkrcilxYp3NgOYsMdoia/ko=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIF5jxcubBFO/fHC+vsvF7+sKc5+sXxzR9/M8g6B52P3
 aAv/EOr4yMLgxgXw0wxRZa49Yoss9p2LPU5Lf0LZg4rE8gQaZEGBiBgYeDLTcwrNdIx0jPVNtQz
 BDJ0jOIhcnoMGpnFxaWpRbppBUUOefkliSWZ+XnFevkFqXkF6QV6aZlpJRkZ+UXFqUAj9PJSS0x
 dHd2MDA1MLB0tzJwsHE1NnJ2dDJ3cHB2dXZ2MLM1NDJwtHU1cLc0ZuDgFYK7pbmBkmNAnpT3ptY
 H/6/UptlEaBs8Oe1mJn53BfFpgooZ0x4TKHob/1T0+mpLF92f/k3j6J3FywsmwyXc+hmmZMnya9
 e33wQc3mQE=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

amdgpu_jpeg_reg_dump_fini() and vcn_v1_0_sw_fini() free the IP dump
buffer but leave adev->jpeg.ip_dump and adev->vcn.ip_dump set. Clear
them, as amdgpu_vcn_reg_dump_fini() already does for the other VCN
versions, so that anything looking at them after teardown sees NULL
rather than a freed buffer.

Suggested-by: Jatin Kataria <jkataria@netflix.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c | 1 +
 drivers/gpu/drm/amd/amdgpu/vcn_v1_0.c    | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c
index ec3833c79a01..9f31cb445aa5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c
@@ -501,6 +501,7 @@ int amdgpu_jpeg_reg_dump_init(struct amdgpu_device *adev,
 static void amdgpu_jpeg_reg_dump_fini(struct amdgpu_device *adev)
 {
 	kfree(adev->jpeg.ip_dump);
+	adev->jpeg.ip_dump = NULL;
 	adev->jpeg.reg_list = NULL;
 	adev->jpeg.reg_count = 0;
 }
diff --git a/drivers/gpu/drm/amd/amdgpu/vcn_v1_0.c b/drivers/gpu/drm/amd/amdgpu/vcn_v1_0.c
index 897310d04f83..ee30cf1503ed 100644
--- a/drivers/gpu/drm/amd/amdgpu/vcn_v1_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/vcn_v1_0.c
@@ -233,6 +233,7 @@ static int vcn_v1_0_sw_fini(struct amdgpu_ip_block *ip_block)
 	amdgpu_vcn_sw_fini(adev, 0);
 
 	kfree(adev->vcn.ip_dump);
+	adev->vcn.ip_dump = NULL;
 
 	return 0;
 }

-- 
2.56.1

