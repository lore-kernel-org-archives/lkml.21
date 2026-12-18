Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589444;
	b=t54cX5Of5LW/BswgjW3mY+L6qFghU2RFCWxauXvq71oFyusPwVD81IsyWat/LpvvbIiV
	 QR69iS7C3FsRQT9j5OmSbbUQu9Ei7erZhqk2AWiyYQkoErxcT+xOKdJxZwXtyZ5XjwQea
	 NV/cVgFePyZv9cRncUlkP2sINrIHCFS2dMPBziKWGHSXQkcmBd/7vuaMUowWy9UES32GM
	 wS3SSHTGFZYPUJmF/Jbu2MdSwYXGBckpItdt8lqWEpJPd/g0co5yI1Ifp5bsvR8aqCsmx
	 SzgZ9DvsEgQJgwPN6Qw6Kj38bYbwzx+nzFJ6HoHzt1xREj1BqjppuyhbJ36xNOokipQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589444;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Scanned-By;
	bh=SCtkjPA5JFf1KE+7CXjFaTQAdTnkMIbigg0u9fV9y5k=;
	b=keyownmxKcUbk87cO3Dr+fiVbDXLJIWt1vdJcdt043BhnlBGFc0J1uEpa7MN9oegHgKr
	 VVPrYYDv0hjEacM/htx3ZKUjILKx42Ei2Vb8eUZFcaIVFf9ApJ5iG1Bo+BS9ODF8eLDc+
	 ztiwhRO51fvr4zAmKkp+Z3bKivRGZaSZ4993czwXrxdOm256o191RlFSQlEiIPN35FY71
	 9McgbO295AZ881gxMnH53R5D5gcoHu3VNGix7Ubq2GIaGmfwUtkponIiZOtsmlOIcmIgs
	 bhSj9zO34cnfXD9GfwCjK0qWdDE3Sw+VsVPmNjG5IpAcxz6+HQD+k3hhaq1+nOwPVNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TGaTnhZa;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D338D606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D338D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TGaTnhZa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797589442;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=SCtkjPA5JFf1KE+7CXjFaTQAdTnkMIbigg0u9fV9y5k=;
	b=TGaTnhZatOe1xy9CQf2bnh3Ohwxcm+DN3PIHg+ej/OezpSaWGSoshfxMwb6nFSzqAIDnIj
	T6sz6ZejRpy2Hc3dFrjmDm+d+u+OjeBzWbyEZnhR4+287pg8ZzMgw1wsfsP14/EuQtdDLV
	1f1vxREbxls7Rsg17mAJwPA45wwFPKs=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-610-0FnG6zVLMQSrK_A5tBXpIg-1; Fri,
 18 Dec 2026 10:23:59 +0000
X-MC-Unique: 0FnG6zVLMQSrK_A5tBXpIg-1
X-Mimecast-MFC-AGG-ID: 0FnG6zVLMQSrK_A5tBXpIg_1797589437
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 12B6E19560A2;
	Fri, 18 Dec 2026 10:23:57 +0000 (UTC)
Received: from ipedrosa-thinkpadx1carbongen12.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 6B9041956086;
	Fri, 18 Dec 2026 10:23:54 +0000 (UTC)
From: Iker Pedrosa <ipedrosa@redhat.com>
Date: Fri, 18 Dec 2026 11:23:50 +0100
Subject: [PATCH] drm/imagination: Add IMG BXE-2-32 as EXPERIMENTAL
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
Message-Id: <20261218-b4-powervr-rogue-experimental-v1-1-9139831c19e9@redhat.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQrCMBAF0KsMs+5AE1uRXEVcJPZbBzQJk1oLp
 XcXfAd4OzeYonGgnQ2rNi2ZA7mO+P6MeYboxIHY9/7svLtIGqSWL2w1sTJ/INgqTN/IS3zJNLo
 +nSJiGgfuiKvhodv/v96O4wfnh07KbwAAAA==
X-Change-ID: 20261218-b4-powervr-rogue-experimental-d510b3aeab54
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Iker Pedrosa <ipedrosa@redhat.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

Add support for the IMG BXE-2-32 (BVNC 36.29.52.182) found in
SpacemiT K1 SoCs as PVR_GPU_EXPERIMENTAL.

This allows the GPU to be recognized and used when users set the
exp_hw_support module parameter.

Signed-off-by: Iker Pedrosa <ipedrosa@redhat.com>
---
Add support for the IMG BXE-2-32 GPU (BVNC 36.29.52.182) found in
SpacemiT K1 SoCs as PVR_GPU_EXPERIMENTAL.

This patch adds the IMG BXE-2-32 GPU to the list of recognized GPUs in
the PowerVR driver. As EXPERIMENTAL, it requires users to set the
exp_hw_support module parameter to enable it.

Imagination will promote this to SUPPORTED once the GPU is fully
validated.
---
 drivers/gpu/drm/imagination/pvr_device.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/imagination/pvr_device.c b/drivers/gpu/drm/imagination/pvr_device.c
index 992509d95d28..9186f3df10c6 100644
--- a/drivers/gpu/drm/imagination/pvr_device.c
+++ b/drivers/gpu/drm/imagination/pvr_device.c
@@ -536,6 +536,9 @@ pvr_gpu_support_level(const struct pvr_gpu_id *gpu_id)
 	case PVR_PACKED_BVNC(36, 53, 104, 796):
 		return PVR_GPU_SUPPORTED;
 
+	case PVR_PACKED_BVNC(36, 29, 52, 182):
+		return PVR_GPU_EXPERIMENTAL;
+
 	default:
 		return PVR_GPU_UNKNOWN;
 	}

---
base-commit: 9d3951739d71e676a1be144df83b6e3fcb6ef78a
change-id: 20261218-b4-powervr-rogue-experimental-d510b3aeab54

Best regards,
-- 
Iker Pedrosa <ipedrosa@redhat.com>

