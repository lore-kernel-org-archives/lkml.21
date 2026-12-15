Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313921;
	b=bhhc6otAr+N2F3sTDEeqTEDe4kxF56zk1PvyNLPtYpaRomvezKkhPhpnB70L4UE9jIkf
	 txzcdtJXlvCudZsGMixnpk3h44ro5PFCOiZRuPWluVgXhxmZe7j35DsX6SmTgjM1Ue9fb
	 fKV7TtSHi9qhVo5+qFuuCtwN710VQqsdVtKKmsl21u8pkpuWSNPy3prUxL2rw71LklsvO
	 utVQcDhjBTrP2hx9oNWM0+977YzXRnqhCZHvozextPHo8R82nZ+0E8/bb32rT2vJjwMzT
	 6Qm50iDGdyFOXqhXSBjvpSh7aD/soXrx8dAjJNUlnGY4zI4MFAKckH8s+2KCxGQLd+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313921;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=WmqIqLzw/uxdsD5g8FeRvJbn10lbzfd3kUVSZ7CTOAo=;
	b=jzyiJbZUJ0jvWh/vL8z9xIGPa8jnNZqORZ6OWCpsUNveOFonlu4VqKB0Dx6JZyTeQy1t
	 Tl29nHGAgDMtgT06Sqqz0ISbLcpnNf6Y7eUpoCDREmMICx5pMGI2xe38CARH7KNAaLe6R
	 5+WG5BG0uWLs+p02dW65gXxJi1ZEes8bDIzH8qcxGtj6p2ByJrpx5fae3yh6ofapNzy5z
	 M2pSS4RF6vSDTSGAgxkNzZx+rn2sk180sWgWf+tdQIHo2ZG3HgeB3nmjKk7ssVb/4dMGy
	 6kmPYGs/GvK3vPqoTle7c6L1uDJJ9jXaRKvm3q+gc5Ec7D3v22LMEfHZf0nUzV11fYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="Ir4/Rf5i";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39DB3606A31D;
	Tue, 15 Dec 2026 05:51:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39DB3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Ir4/Rf5i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=WmqIqLzw/uxdsD5g8FeRv
	Jbn10lbzfd3kUVSZ7CTOAo=; b=Ir4/Rf5ic3F+p/Lvkb7FO/P67iIGbE2L97eyj
	1T+lAND3AoS8DZukOz3Ht253eQzoc++KvDFm0VrMY84swNflWMrqMnZH7cefQbaM
	joMdG3Ow7A0YmdPJXBjwJU9ue3V+no1t/eKXcSA/R+289L+AitRGFhcJP+D2bsoN
	88K3Es=
Received: from [127.0.1.1] (unknown [114.214.190.185])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgD3bzR11SBrfQllAQ--.258S2;
	Tue, 15 Dec 2026 13:51:49 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, konradybcio@kernel.org, lumag@kernel.org,
 abelvesa@kernel.org, Bjorn Andersson <andersson@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>
Subject: Re: [PATCH v7 1/3] dt-bindings: display: msm: mdss-common: describe
 additional block resets
Date: Tue, 15 Dec 2026 13:51:48 +0800
Message-ID: <179731390898.2248249.1404454949053631449@mail.ustc.edu.cn>
In-Reply-To: <20261215-married-asp-of-artistry-bc5aed@quoll>
References: <20261212045832.2974122-1-xiaqinghuan@mail.ustc.edu.cn>    
 <20261212045832.2974122-2-xiaqinghuan@mail.ustc.edu.cn>    
 <20261215-married-asp-of-artistry-bc5aed@quoll>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:3pYKCgD3bzR11SBrfQllAQ--.258S2
X-Coremail-Antispam: 1UD129KBjvdXoWrJF45GryfKFyrCr4fZF4fZrb_yoWxArbE93
	W2qr4vga93XrWvgw1rKrWavF4jk398ZFykZayFq3WIg3s8GF15Ca4vk39Y9F1UZwsrZr9r
	GF1akF4a9a4aqjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbakYjsxI4VWDJwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY
	1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_GrWl42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
	0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxU2XdbUUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARECB2sgfCUFzQA8sz

> Some platforms provide more than one reset for the MDSS hardware block.

Only SM8750 has a second MDSS core reset (DISP_CC_MDSS_CORE_INT2_BCR).

> Only some? But you change it for everyone. You need to restrict such
> properties per each variants.

The shared mdss-common schema describes one or two resets, and each
variant states its own bound: the other 28 platform schemas set
maxItems: 1 and SM8750 sets minItems: 2.  dt_binding_check passes, and
dt-validate rejects two resets on sm8650 and one or three on sm8750.
This is in the next revision; it is not posted yet.
---
Prepared with AI assistance (pi coding agent); reviewed and edited by me.

