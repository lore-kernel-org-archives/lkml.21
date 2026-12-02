Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796250974;
	b=iIBgxXLl+0bzevOa0SEkH8Z0GM8azvrhQFVqU5vY+UntKfceV0ztGi9rCO8yds1T/6FL
	 wXVjWP5HTJ+k4AqPaCh3PvfsUywGi4exY+7BNOId33wMgBtWbZTYCiiasOrMxyJQu9/Qi
	 qJp5V1NrmIZ/GhzoiwB52dJJ4jL/hJLd2MpRPegtrQdsG8lOGtO2nNs/4HQrhTEBWjzy0
	 K9F7LAwSDGoziqMXWU24KgNhFzyHGhiTkD0Hy+txu6Fa58OoEGD6WreTIc8bf3215qKya
	 p46c1ssZx4v3KPZTrF7MamTrjzKIg9JpfkKpUJnye7kU76jr4WwgKoBuI1o31jv6E2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=GMCRS+PwMdmnDD42g5hVrVzifVOJMvPguTv6VbfiXK4=;
	b=q+/Rw7LsvOdOJflOm3eBAjVzIYjobub1SGMiGmzMgboIRrYSYWsF9BLXGHmEB5aR/TW1
	 gwMiblsYVPhK+Wde+aWWdBFq0f4gDleMXr+K77F3Su0Fhc401PvUgtCaKwLZymAAO0QSb
	 I1XpIKD1OEuJU5yZIRzcESfZulwGufg5u2H8iYPiH5nlQjOLxFXMc+Z105PgUOKyr5TzA
	 6p24FXRHu3O9vCpdP9axHkW2N+U2joQLlSrUa06LxzhDZeP6Y21PQQ/tASK5Pd+mnfrZ6
	 2GCxbKx91b34fWPr8ctIrOr0+N8nubK/iSxKpzTULa+no7PSOfTl74LYKDLDlXGZc4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BcAn+s/Q";
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 022F8606A338
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 022F8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BcAn+s/Q
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b5e346b658so12964417b3.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796250973; x=1796855773; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GMCRS+PwMdmnDD42g5hVrVzifVOJMvPguTv6VbfiXK4=;
        b=BcAn+s/QR78mWDg+WMZTXG0XFN+5Nm/96mPDycSPnItQHCjDRkH/+U8bippQE/oXte
         pjnzbGEnRoUa02Tzus/UUOM99tfR6CA763+yePJuH1YzDOFG8eGLSA+rXK8lpPrYCHUQ
         Sgg0u6OpOzQHVQy+GxpVsLIDISs78iQHsv92R+mKt8rbur6Hg1WTzX8MrQ6EO5d/kR8o
         YWa/66KE9UKdeA1L8mmB1UFgDmUSWVgNTCos0qDNlP8HwGg9bCnVWTYzer/mE0uOmyWb
         fowMtzKoPuu4ErU1PtBPtHDdQafiDAhLiNsPg/oDDVKkzxl7UMCxqnewwd888ih80Zri
         CKRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796250973; x=1796855773;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GMCRS+PwMdmnDD42g5hVrVzifVOJMvPguTv6VbfiXK4=;
        b=nECOmdgn19e8p9YlFrDN+ZRJfD5KnI9DxExEmJjjhjkHkKmcOghKRwsUhi0gp4XO3U
         bry0RZ+hWyjvMKGEbBwRRCw3maTMzIlj5PwkTu0IQ4RgR2xYdjXsR4HVkWMOVgw0+mR4
         mCPzZoiBWDYtXEHzEPY1rj9do3sr5HaGzYyU2A1HkW3clsq2npRXDAZug68NoOu3swIu
         BjoOpYVk7P1Y+NO9LwTQnmBJqfwFI3h/VXJfhmy/qwNCaxiiNQhWFwT38Y38CP+Iv4k5
         NtEuX2EsRwLopySuy6w9m8Jp1UthC2Ui1w7gXCg8SFKJif+5kBcLdTGxdXQYlKmEA8Qe
         wKSg==
X-Forwarded-Encrypted: i=1; AL+hErFfGULeZ6GCRNUXMr8hdIdkjTApe5Ovk79Wk5VCJnprLUd8jkj6Mp4btci6MGZjBP3hZx3duSRgQe05Hz8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yv9aclyHurTvmW/aPBCY6IZJpUDNYjwolikmt3V1XrRgB/Ukd
	xJueMD9zDeVIFnr7/YnIZv2emINsHkvULYvjhVdtfQUNZJgoDbuG4dvw
X-Gm-Gg: AZFdTZeSnroCp7bPB2cCaFSHWc0TUOxcZWysxgGOWX17HsFx4jxPvpgalQMFTuGZ/Eb
	sPzldSgjEOXX/5hULcHBXI+JbjsNj4ETPIIbpYCx44m/NwjjLM7bPE0G8qHFVKCTwAQWMkpEWdN
	g/xJA7+ybwIh+Vopj3M2hf9FMSU4XrVYrxSzdS+7rcx/yIBtR4arOnuh1McxV6bhh0vFXB9qLHV
	Dh3+3/ykglLh5VY8eHvpkOJCe+o8AGvq7aSJu9tBITvlIcnoTtW2tlvzC7O6e0QCqEKs9R+Vsc8
	FQlSav3TkTozlIk7CLoB9KLmJ6p2pYJMN1PdUXotl5VxcKAfkvjyjkMROMpPmsvn31opCR6I9HV
	oVqhS5eepQj0MqWWuMNeAJ/1WXWu5lKQ1s5Z4ywWCIXZBhNQTWR/dlfGVookoqAZITWSFWmjc3f
	awD5FshBmBXmcNXW6+kfScmyW4JKwLgDCN3TMDoJxH2lltxBu2D7Bo7nW+LG3U6a0iaNjJNC7Ru
	HibOvYedOI2a7eF1My+OzfuMRsH6KIUW+GdvQZAW4LZzKQY2M3D2/83KR/E7yOnuigEHl8OLSO1
	3HCwU+BN4FhBWriQ67+nJMWJIkjbwZvo21QR3IZursO3QiUNF31OVSzVbxkBhqJ7/6pmBoA6neS
	21GBAjJAQ25v3wPdam8KwQnNPI4tDq4gWDlcxntyZSTPL7WJrX2GmaF8miucOymY7NGuV2JBXSo
	jFgrwzvc6Nns+XYWvKED8r6aBQyTlezNhs6Oaosso=
X-Received: by 2002:a05:690c:b1b:b0:8b4:ccfc:e38a with SMTP id 00721157ae682-8b5204981a4mr231291047b3.25.1796250972815;
        Wed, 02 Dec 2026 14:36:12 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net. [107.220.129.194])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52036d72csm162138977b3.45.2026.12.02.14.36.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:36:11 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 02 Dec 2026 17:36:07 -0500
Subject: [PATCH 01/14] drm/amdgpu: dump the IP state of each device in an
 XGMI hive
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
Message-Id: <20261202-amdgpu-devcoredump-v1-1-3dfa0e033b97@gmail.com>
References: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
In-Reply-To: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sunil Khatri <sunil.khatri@amd.com>, Trigger Huang <Trigger.Huang@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2404; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=o/1/+LtguD7qFMetssR/oZ1j8MrI1T1Eh+yWp8Z/GyY=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIF5kY8bfwVYvV5u/u7pVavvM6ITjqxtfrm+1w7aZ87L
 5pePpw5peMjC4MYF8NMMUWWuPWKLLPadiz1OS39C2YOKxPIEGmRBgYgYGHgy03MKzXSMdIz1TbU
 MwQydIziIXJ6DBqZxcWlqUW6aQVFDnn5JYklmfl5xXr5Bal5BekFemmZaSUZGflFxalAI/TyUkt
 MXR3djAwNTCwdLcycLBxNTZydnQyd3BwdnV2djCzNTQycLR1NXC3NGbg4BWCumRrK8D9a8RPfp1
 kvnd4ue7rgWoF1sIe707R9Bfu7tmr4rWSeEHaakeGRruPm2TG2LmbTrsepCzE/c2qVPjFPsPKCp
 mdTqb9jHCcA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

amdgpu_device_pre_asic_reset() runs for every device in the reset list,
but dumps the IP state of reset_context->reset_req_dev rather than the
device it was called for. This was carried over from when the dump was
done once in amdgpu_do_asic_reset() for the first device in the list.

For an XGMI hive, the requesting device is first in the list, so the
dump for every later device dumps the requesting device again after its
IP blocks have been suspended, replacing its registers with the state
after suspend. The other devices are never dumped, yet
amdgpu_device_reinit_after_reset() emits a coredump for each of them.

Dump the device being prepared.

Fixes: 13d8850a3387 ("drm/amdgpu: trigger ip dump before suspend of IP's")
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index d0ed92761ef9..85a22af69ba4 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5133,7 +5133,6 @@ int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
 {
 	struct amdgpu_job *job = NULL;
 	struct dma_fence *fence = NULL;
-	struct amdgpu_device *tmp_adev = reset_context->reset_req_dev;
 	bool need_full_reset =
 		test_bit(AMDGPU_NEED_FULL_RESET, &reset_context->flags);
 	int i, r;
@@ -5199,13 +5198,13 @@ int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
 		need_full_reset = true;
 
 		if (!test_bit(AMDGPU_SKIP_COREDUMP, &reset_context->flags)) {
-			dev_info(tmp_adev->dev, "Dumping IP State\n");
+			dev_info(adev->dev, "Dumping IP State\n");
 			/* Trigger ip dump before we reset the asic */
-			for (i = 0; i < tmp_adev->num_ip_blocks; i++)
-				if (tmp_adev->ip_blocks[i].version->funcs->dump_ip_state)
-					tmp_adev->ip_blocks[i].version->funcs
-						->dump_ip_state((void *)&tmp_adev->ip_blocks[i]);
-			dev_info(tmp_adev->dev, "Dumping IP State Completed\n");
+			for (i = 0; i < adev->num_ip_blocks; i++)
+				if (adev->ip_blocks[i].version->funcs->dump_ip_state)
+					adev->ip_blocks[i].version->funcs
+						->dump_ip_state((void *)&adev->ip_blocks[i]);
+			dev_info(adev->dev, "Dumping IP State Completed\n");
 		}
 
 		if (need_full_reset)

-- 
2.56.1

