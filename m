Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145959;
	b=d3zwL485l6njoUq4WwojsjM3gN9hMnjZ7qtFdavya0uC3zhxg+nC/oZlDcPRWtI+4aCc
	 zfmXfrX6zuQkt+WnNsuBRAxNqemn6sJavwTPbfMPeUjhzI+aYQKGnkZEgjvSWMGxczsyo
	 o393vdQEy3FjAEAS6gji04mkGmWh28+Tz0D/4mpDK9zBNigj6zNPzBCJAIk2QfyR+cKfJ
	 Fg7Pqux6EP/e+g0QqWz4smAHBEG0eMWZ2Mrz73NujlAUnSc8wFS2N4TW/VEvSNfo49zYt
	 eKQzmwOIKOfJKdhhM1Edy5Vrr1fJjUD9KyYCumYN32d/UTWDf6FGqLoopwPfS/vnOaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=YmnWQmIKESe8xqo7Xd3UBvhTFs/9DXqlK5wKWfp/eeQ=;
	b=1wNBicuGGlzAGvcuxDVw/FfkShEfnVoa5zNp0fBimdhiPIHHTQnU8mUwCG69DpB+50jB
	 4vxX3qy9bTozONaA0xG5NXsW8Nq9jUqcliXWfgI4EWCVG/RmU+cx+tYEYBnc8x9jKU7gT
	 L6a5FzPCczRm71M1/f38oUk3Nc8d+jBRXlFRtsGPqejtXEbpeC1DYWOn5R3B6Yjv98J0F
	 SkihZICy/EoEb0yKRUrWqlPxTsJNjahgE04KbTdrvFTZSHDBVUE6zXZWyLQZXT11eswZc
	 80GrQ4IrpgMROY/ZGkKYJfg8k8AzV8HJVZd2/7mZifQOYuNqwLnn1MGeYi9ACGPYXsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KrYJTZUm;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E814606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E814606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KrYJTZUm
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386df943355so3901004eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796145958; x=1796750758; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YmnWQmIKESe8xqo7Xd3UBvhTFs/9DXqlK5wKWfp/eeQ=;
        b=KrYJTZUmI5/C5ynZZPDs5JQwGqZzULgxd7IKNN/spglwR57F7YNBz9HvJv+h+I4OVo
         anxLjnakdwF6mD75cyNHkKBeKFs4D3CI/5HNZ5d3GaoCmmUETD+Uv2COjpmK3mzjbGOh
         LlNXExRfSmEH0QtX5niN2daZQtivzh84TL6fLgWPYm/7fnCdCuS6X3+/w7Fk+wxu1OK9
         5x59d/zGFFd18a1Ul+dKOjpA7fveTJo6kVELn/0WfD8rOjb5roKHSvH76kBnZBW9s34B
         Tz8Gon/bxeao+LKC2NudlV5VDLbpJScEIpmXhJiF1VB+bFiylhY+10RBbvpAKJf5JaB5
         qXSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145958; x=1796750758;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YmnWQmIKESe8xqo7Xd3UBvhTFs/9DXqlK5wKWfp/eeQ=;
        b=iitQE2/Ig0+Jqw2RqNK3QawFX8TZU77R08tAsc3z74BmEWmdMDl3Y+NBzg3I6OSak/
         bjODxAOYcXxc2ebW4i38zOBub2nPfn8bBTca9Eb7m+op/iNLKwtL6Nnryk5t0XYQlQH4
         NJr9+5h1pcK6yMIh3GlNmEqo8NQ8I9O/paQ7AKyZ+teCmfTVMPfWB6pYz3jIci38puxH
         TzKOLFF0fyqH5r7HSvz7DUuLrOayuJmMYlxhSUO+g7n1AY+MpG+BwWfmkW3F6u/c/frq
         YzsFjmqd8pEsabldNsHbRFMXVUqYCCI38kIlDtPEtMAn7Wwz/V/Ubkv3Nr50BQXgq2IZ
         ha7g==
X-Forwarded-Encrypted: i=1; AL+hErE6ka+1ypfwGvE3lnqDLgi5xb0gR9GCJyoRWarTS2DSBS17GUspTL1age/brLYuDoF+FjEK41hDotAAhp4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HuOF5bGP6qv/UgvBIqmkZ3jTxehU3CtK9mo8Qq63R1GFIlM3K
	kAfq04Mv1PeMDvE6a/dU+OrCITB0wz1Crj4Pj+J6Tc9bv/2/whv1W3EYQ49Y3M7ZihCCditkFkH
	IjsGHYtkL7Q==
X-Received: from dybqf1.prod.google.com ([2002:a05:7301:6481:b0:387:14f8:97d1])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:1a85:b0:36a:79cd:12df
 with SMTP id 5a478bee46e88-3856fe5ae43mr36830205eec.9.1796145957841; Tue, 01
 Dec 2026 09:25:57 -0800 (PST)
Date: Tue,  1 Dec 2026 09:25:54 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201172554.1402224-1-irogers@google.com>
Subject: [PATCH v2] vfio/cdx: Fix missing detach_ioas op
From: Ian Rogers <irogers@google.com>
To: Alex Williamson <alex@shazbot.org>, Nipun Gupta <nipun.gupta@amd.com>, 
	Nikhil Agarwal <nikhil.agarwal@amd.com>
Cc: Jason Gunthorpe <jgg@nvidia.com>, Kevin Tian <kevin.tian@intel.com>, Yi Liu <yi.l.liu@intel.com>, 
	Nathan Chancellor <nathan@kernel.org>, kvm@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

vfio_cdx_ops sets bind_iommufd, unbind_iommufd, and attach_ioas to the
vfio_iommufd_physical_* helpers, but omits detach_ioas. When
CONFIG_IOMMUFD is enabled, __vfio_register_dev() checks
!device->ops->detach_ioas and fails registration with WARN_ON() and
-EINVAL during vfio_cdx_probe() -> vfio_register_group_dev().

Commit 9048c7341c4d ("vfio-iommufd: Add detach_ioas support for physical
VFIO devices") added detach_ioas across the other physical VFIO drivers
while omitting vfio_cdx_ops.

Add the missing vfio_iommufd_physical_detach_ioas callback, found with
Clang's require_explicit_initialization attribute.

Fixes: 9048c7341c4d ("vfio-iommufd: Add detach_ioas support for physical VFIO devices")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Changes in v2:
- Fix the Fixes tag to 9048c7341c4d ("vfio-iommufd: Add detach_ioas
  support for physical VFIO devices") and update the failure description
  to reflect __vfio_register_dev() failing probe with WARN_ON() and
  -EINVAL under CONFIG_IOMMUFD=y (spotted by Sashiko).
- Link to v1: https://lore.kernel.org/r/20261130225358.97751-1-irogers@google.com

Note: Found using Clang's require_explicit_initialization attribute;
an AI coding assistant helped audit call sites, verify Fixes commits,
and draft the changelog.

 drivers/vfio/cdx/main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/vfio/cdx/main.c b/drivers/vfio/cdx/main.c
index 28dc8c825600..8aca3538293d 100644
--- a/drivers/vfio/cdx/main.c
+++ b/drivers/vfio/cdx/main.c
@@ -308,6 +308,7 @@ static const struct vfio_device_ops vfio_cdx_ops = {
 	.bind_iommufd	= vfio_iommufd_physical_bind,
 	.unbind_iommufd	= vfio_iommufd_physical_unbind,
 	.attach_ioas	= vfio_iommufd_physical_attach_ioas,
+	.detach_ioas	= vfio_iommufd_physical_detach_ioas,
 };
 
 static int vfio_cdx_probe(struct cdx_device *cdx_dev)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog

