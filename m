Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167730;
	b=ypUlYLhDAkxUYqboo5YA1+RyamAZDk1IwDpcYoFha7HX5/CurxSkxkm1WLVN9Vs8K7pO
	 tBc1DaihDqh/NB9HNqeicBe5CpsOfZCJAtyxAn7VUJMbzDedFwfpQGfev24Lrxuq6tB8B
	 zF9OVlfCp3DM5Egc213uerVskU94uMYjwr4apLZgXSSSnHTe7M83scDd/V0SqlaPb4S5D
	 UH+1k6XvIjcGsikFSKoQNw4Oss/FIe3MZeUfUrE8r5gF9gTmfN5RN4yq1X28X12JmqHil
	 if47PPBZI3UcTXA3DNNILC43RAnSjy2vYezhQ5/4RdeRXtpnHHQ5xt1mUidEUZanMMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167730;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P0IvOrBUmNRsO/QS/hZenu5sqqCsInwHXTx3lTLJprs=;
	b=Sb2oVQh/hmO0EyPFSvP6byl5tVTujLYTKYZXFLdQbzZXwe6ZtxK0zFnO/ncmePieY2Cg
	 Ool/UXkI66jUHuej9iCQtCdoL4CytJdtxkCjThdys8UVUVh7D7lHIJBatHKbXGs4BFZ/i
	 AqOHsjSJOnMyR5VSayKttbsoQdqakUZAxxc4vsmkUM8MfPd3ObDjRsbIYPD98tZef0eh1
	 s3aSRpkmRQPf0YAWncdTJ0McGyHjccjL4YCaLkRF/ZPIvRwdkUh2aa4KqCg82CkVwQQ7X
	 8zN9kKtZ5tENjNcgx3sAuMC1ocIV1gYTc2DA7tAtmBYTaasZM0zCMeVpB+vQJNdteYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRHASob7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7349E606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRHASob7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31F6A1F000C1;
	Tue,  1 Dec 2026 23:28:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167730;
	bh=P0IvOrBUmNRsO/QS/hZenu5sqqCsInwHXTx3lTLJprs=;
	h=From:To:Cc:Subject:Date;
	b=HRHASob7veUiV6MAhvZxMSk0ajry8smJLQesQyUPluMVY5oTwT9ym/epESkmi/wyQ
	 mibDEo0/h/qES77m8Z3p1moNH9DkEnelVg+6y9+yPBMDyqwremeP1mIEnJPTfVH7C2
	 yPBMWC1gz5XE003ynNCnP2++LuHy8RFXyLX3tDhR8hmiyqUsVbn+IoTNRKSZHk/8BH
	 LJo43mEryJcgFO4dh7/m7ma3//NCvm1uypSOAHwTquaYL+b6ZrMJpN5d8ryeSjMFz/
	 /BvRuYmxHWQlfQyadWhcnoEc+Jaei550vNIGVDFomDtX1yawGcicW1/fxQb8YTM0rV
	 5mk2RGEXrQCvA==
From: srini@kernel.org
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 0/1] slimbus: patch for v7.5
Date: Tue,  1 Dec 2026 23:28:38 +0000
Message-ID: <20261201232839.538015-1-srini@kernel.org>
X-Mailer: git-send-email 2.53.0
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

From: Srinivas Kandagatla <srini@kernel.org>

Hi Greg,

Here is a slimbus patch for v7.5, Could you please queue this for v7.5.
The branch is based on char-misc-linus.

Patches include
	- qcom-ngd-ctrl cleanup to use dmaengine_desc_set_callback().

Thanks,
Srini

Frank Li (1):
  slimbus: use dmaengine_desc_set_callback()

 drivers/slimbus/qcom-ngd-ctrl.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)


base-commit: 89f33682b2c34b12b3a7a549ba94a808f0c7c98d
-- 
2.53.0

