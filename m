Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676834;
	b=HXm0ZSosv3EsPG1jn7TsaTsDATltfqiwjycrHlR1pyTRZdApBS+l29Mil/G6sdc9oU9S
	 C6kl0R9z89yJg1eD67qZGDTBnB5msnc/wGsHZHFsf9MYUusDYqkgoNvSp8cQUSzGVxnZt
	 cq8ayCtqFnUgMkE8B26B7uK3eyy//uHFzGxCBDVyppiIqFufNBt6AOCjqF5Nl2OeUuIXb
	 0oUIHjqRpk4qNtDTKlG+75qh28e6rAttCd36JatLenJcZp3PShTSfEaBhMJ9cadYXfp5i
	 hnxBlTrJAkVQlbyP+WJMBIqUZjllykWsk2teC97ccaDO3p62IoJPgifonVO/eBA1y5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676834;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hXq0vxCeIN9pL1S0v6CADzbWioBeM1NWRdO4T6/hyuo=;
	b=jN+424BSICHyi43+iN+r9oPUwVG4gdFKVWTml0g5TWDkqeLAVVpzIXcnVz+OOAhcKSYN
	 cYpNvLRFObUTuZwhUionCRrGkpptT7rL55vzCQaNvo47ipfyBRpY+snERY9AuxC/4JgB1
	 jmhd/ScP77p4W0UEzdBahbeVqodo8K9uBQTbCCL8kqTKBflOXNEBbaI3piVNLh9UzhoOw
	 5dgJY6uXlhEB6/zm7PRz/973RkUHwZ3eZYfUeUHvrlsYg9/L+sVw3Njv+S0yt2weUX5KG
	 n5ePNZVzonEq0mnRL6XB3HCv69UqGnLFeIgsKgDiEvxFaa8+bhTRSYCBd3mhnUTAhZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlbLcMOM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8FF1606A31C;
	Mon,  7 Dec 2026 20:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlbLcMOM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C3D31F0093B;
	Mon,  7 Dec 2026 20:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796676834;
	bh=hXq0vxCeIN9pL1S0v6CADzbWioBeM1NWRdO4T6/hyuo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OlbLcMOMDfIYoW6lx7hUFGewI1wTSusLXfHVW0XbtjCsUrCxnJWNfJ1vUOy0hFSZW
	 l41T+cy3/OTX6jRC3otZyAOdn2x1TrFsGldwchP8rjQEWydkoDJgFi20HHlBDwK+qS
	 xDGIFI1yuRzuClIeIefmulN2OeL7UmREaEnYBlbdhCoaaAIBLVPX+o54ZSWGxGKJfb
	 WiqnesrEI5k6tWHexnDvlzqvdiKaJXecjIawnOWDEO44fNg1Ca2Pqy+Qf9zAlHCC13
	 vgiWqjWFQWycVBO8IyUmpJB08VPUB7kylDI3gOtPnao0OgP3fBv7/0nJEXBFmYCQAA
	 vAB1NUQ9QMJ3w==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Maxime Ripard <mripard@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Clark <robdclark@gmail.com>,
	Sean Paul <seanpaul@chromium.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: Re: linux-next: build failure after merge of the drm-msm tree
Date: Mon,  7 Dec 2026 15:53:51 -0500
Message-ID: <20261207205351.925398-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axbbCNgsoaf8zFof@sirena.org.uk>
References: <axbbCNgsoaf8zFof@sirena.org.uk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 07, 2026 at 04:12:56PM +0000, Mark Brown wrote:
>  	ret = drm_mode_config_create_initial_state(ddev);
>  	if (ret)
> -		goto err_msm_uninit;
> +		goto err_destroy_event_threads;

This leaves the irq installed. We're past msm_irq_install() here, and
since cb59a53567c8 ("drm/msm: unwind msm_drm_kms_init() on failure")
msm_drm_init() no longer calls msm_drm_kms_uninit() when this fails.

I think it needs this on top (compile tested only), and the same when
drm-msm gets merged into drm:

Signed-off-by: Sasha Levin <sashal@kernel.org>

diff --git a/drivers/gpu/drm/msm/msm_kms.c b/drivers/gpu/drm/msm/msm_kms.c
index 9fa770db7a480..d2e6b97e423df 100644
--- a/drivers/gpu/drm/msm/msm_kms.c
+++ b/drivers/gpu/drm/msm/msm_kms.c
@@ -329,12 +329,16 @@ int msm_drm_kms_init(struct device *dev, const struct drm_driver *drv)
 
 	ret = drm_mode_config_create_initial_state(ddev);
 	if (ret)
-		goto err_destroy_event_threads;
+		goto err_uninstall_irq;
 
 	msm_mmu_set_fault_handler(to_msm_vm(kms->vm)->mmu, kms, msm_kms_fault_handler);
 
 	return 0;
 
+err_uninstall_irq:
+	pm_runtime_get_sync(dev);
+	msm_irq_uninstall(ddev);
+	pm_runtime_put_sync(dev);
 err_destroy_event_threads:
 	msm_drm_kms_destroy_event_threads(kms);
 	msm_disp_snapshot_destroy(ddev);

-- 
Thanks,
Sasha
