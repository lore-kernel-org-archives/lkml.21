Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797449419;
	b=qSwvqyxffXvs9pOajQovjatW6cytwOwedOI6YawWkNNLVWEdDKWw0tqYX/w0kqFekS2p
	 wmQFDLzkXTPlNosfxEjKlDAX98GwJjxntzeWgoD+ci4tkFNFu1aiFJdYs8hG0FPAyQ5Ne
	 fh+jUv6ZdL/d9hDuFPKu6katoodfNpqYEUeQFpX0ZPUuAH5VYHbTpNrGfFG/GalyjbQsX
	 OOEDV/XNftnoGH2QY62kFBdcaHXZs1ZjUrocHc/4NaKob0IcZ72P9IJX3HGNMbf+42Rp5
	 SncNn8LeyqRUpyzbUG3HWccSVsNVgzFJX9NbQ9rT0/nr2ArhrL8wJWpiI2s4aCqzhLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=/9YLi6MqQ45LvDfzocWz+etLe++VfM6ketS+dTNAj9g=;
	b=EH1O5aauPw2vxCJQ1RXdvQxtsEfYsHETN9bAy2afLBdaO4f4hfhSCezNx29wnve4HJ6m
	 r9JAc+nbiDdc8ICI75P1k5m+FYlKCl3uMFtjQqslybBK8a68ufnbtnYmTGROQyxPtLzEt
	 U0WjgtW5Za9yg5yLZzXELTzPvTMjlijPXmVBZGsdB8vqdinT+BGPuRzHupjmczDdbjFSO
	 +WLZVtDPYtLciwc6cJdYw6Ep5HeDYbNkrw+RFHfxx0QoF/vCpPrja9XJS+CfzFMkmbK2k
	 e2y53eGQnUZi2E42E90bNiysvI1KW2HbaF/XuG3HBLyFK9xbkyurilvyUyVMKXSy7Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tzukui.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P21kp6td;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04FF0606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04FF0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tzukui.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P21kp6td
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f08491d837so16589605ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797449418; x=1798054218; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/9YLi6MqQ45LvDfzocWz+etLe++VfM6ketS+dTNAj9g=;
        b=P21kp6tdTDSiHFwr+8tX3Yc8NSAu301L0n9cRNuf8fzNfUMRgn7DMqVAMFCQv6fk9P
         hTyLfx39h5GNiLtKxBFCignmmXZqQUzPww43yaXdGB/7e3EexWQQEV4Vs9H/c9LogxTg
         E5UCkvzj1k82xg+jvoRBituuK1urdYxEokRnlEzMW76e67Wf4iBjRT+U00S6QMGnvSuU
         b64UGKcMxmTPri5wLUhXB+aZ2uPoXCzyQfEycBUFBOqd8pfgpzt1bjBJpplYEgvZVt6S
         KabH95DW9aD5Nl4L3fDKNbffKKfMHiETw5JcWOjGrbghG3aRSCzvDR+nFCCQzbLoUzJk
         rnWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797449418; x=1798054218;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/9YLi6MqQ45LvDfzocWz+etLe++VfM6ketS+dTNAj9g=;
        b=TqMwyhukWYmGM/Bbz3iWCXkxSiHDzOIXPT/5gwErXp893bq3R47olKkUG18vqaErua
         oeNnbwSRGuNrRx1MGm4Nmwo4LR8/hbqEUxTd0upUr6YEQ+fBdfOq6gAOJSAhHqEgGGiy
         H6duN0M/k//Fk8DQkQTIHNCzylTZjCxWWmWb9XNR5DDaLxOyyYbtU2D4KcbXDtceBZd/
         oTmghYkHlmuUTIMYcR16LD+YFj/pwSFkyRYW5Ew1/mGg97BFlw6nxg8+YZBLf20ppX7z
         yfv9E9VpZXUp/jgzWKyBe87vejy7BGivLhKOFsP0fs1dQx0uSRaejSnp4YQplk40gp8F
         WksQ==
X-Forwarded-Encrypted: i=1; AL+hErHP0tfpjuOzAlsPK8U0dxOdBiWPYjzKxjQx/lRbz7y4mPlXapNq+QbNMQmvBqS4APceJehqKL8+JBwnVII=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqNYokX9zN/5aB6VStQ4MXFdzxfNXZNoHmg16CDDKanRaRfDgL
	gho0LJc5x0HZ4Czzc34mDDnIs4HIVsuMit53hV+sRUDaLyzyi3XvTW4PfDiQS7SnlSADBI+3Aun
	vinaMRw==
X-Received: from plch19.prod.google.com ([2002:a17:902:f2d3:b0:2f5:3dc9:ca6e])
 (user=tzukui job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:350d:b0:2e2:e0f8:e57c
 with SMTP id d9443c01a7336-2f51f2f85c5mr29167025ad.70.1797449418081; Wed, 16
 Dec 2026 11:30:18 -0800 (PST)
Date: Wed, 16 Dec 2026 11:29:33 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216192933.2717002-1-tzukui@google.com>
Subject: [PATCH] iommu/of: Use of_for_each_phandle() in of_iommu_configure_dev()
From: Ryan Huang <tzukui@google.com>
To: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org, 
	"=?UTF-8?q?=C5=81ukasz=20Kosi=C5=84ski?=" <maxez@google.com>, Daniel Mentz <danielmentz@google.com>, 
	Ryan Huang <tzukui@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

From: =C5=81ukasz Kosi=C5=84ski <maxez@google.com>

of_iommu_configure_dev() currently iterates over the "iommus" property
by calling of_parse_phandle_with_args() for each index 0..N, including
the terminating call at index N that returns -ENOENT. Because
of_parse_phandle_with_args() restarts iteration from index 0 on every
call, configuring a device with N IOMMU specifiers requires
(N+1)*(N+2)/2 calls to of_phandle_iterator_next() (for example, 2,145
calls for the 64-entry GPU node in qcom-apq8064.dtsi, or 231 calls for
the 20-entry video-codec node in msm8998.dtsi).

Replace the indexed of_parse_phandle_with_args() loop with a single-pass
of_for_each_phandle() + of_phandle_iterator_args() walk, reducing the
iteration from O(N^2) to O(N) (N+1 calls to of_phandle_iterator_next(),
e.g. 65 and 21 calls respectively).

Signed-off-by: =C5=81ukasz Kosi=C5=84ski <maxez@google.com>
Signed-off-by: Daniel Mentz <danielmentz@google.com>
Signed-off-by: Ryan Huang <tzukui@google.com>
---
 drivers/iommu/of_iommu.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/of_iommu.c b/drivers/iommu/of_iommu.c
index a18bb60f6f3d..bf35a2788ca6 100644
--- a/drivers/iommu/of_iommu.c
+++ b/drivers/iommu/of_iommu.c
@@ -60,18 +60,22 @@ static int of_iommu_configure_dev_id(struct device_node=
 *master_np,
 static int of_iommu_configure_dev(struct device_node *master_np,
 				  struct device *dev)
 {
+	struct of_phandle_iterator it;
 	struct of_phandle_args iommu_spec;
-	int err =3D -ENODEV, idx =3D 0;
+	int err =3D -ENODEV, rc;
+
+	of_for_each_phandle(&it, rc, master_np, "iommus", "#iommu-cells", -1) {
+		if (!it.phandle)
+			break;
=20
-	while (!of_parse_phandle_with_args(master_np, "iommus",
-					   "#iommu-cells",
-					   idx, &iommu_spec)) {
+		iommu_spec.args_count =3D of_phandle_iterator_args(&it, iommu_spec.args,
+								 MAX_PHANDLE_ARGS);
+		iommu_spec.np =3D it.node;
 		err =3D of_iommu_xlate(dev, &iommu_spec);
-		of_node_put(iommu_spec.np);
-		idx++;
 		if (err)
 			break;
 	}
+	of_node_put(it.node);
=20
 	return err;
 }
--=20
2.98.0.rc1.278.g4ba0cf19fe-goog

