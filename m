Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.207.212.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433741;
	b=YnJTb8YAWbav7JFqkfOhLsn/BUTJkVaYQ2x6Fw8XS+B1itpzPsAx158uLTgnvlDy0jO6
	 QiQqe7/rfpaObIwkZTUNQVxtTUJriwQtATkktgvHXn6PN3JJTRIUy0Fju6XPET2QrOLOC
	 K8aNj/QIhR8y45nwQN4OzA4fiYHDOxtyFjt3ijJkgYtVYKIHuBZcfMGWL8lT3XCxKKzf8
	 XcWJCrQGBp0LM8JiZ5FL6i6nrrO600Dd9MTwxfhRmW3o9Dy/18l0KeQMr9g6I0YiDzSjs
	 z3vNnPqvHVpibow+H+wkKt2g+9z43K96ZYZNWwx2OVT3L1fVkBSP0OphDY9OoRbCD5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433741;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 In-Reply-To:References:Subject:Message-ID:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:X-Originating-IP:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info;
	bh=+WO8uAY0R3B54UXFQ+o3GXe8Sj4gFBdGBoS/EDacUXI=;
	b=zKFkE+3G/QYvRjbWfPapsqtaWHv2PgPSxUvuStdIMsLnbrMj4TXQCehyAYoQX8+IimAJ
	 FdgCkyaSzF0XECLM4MjBGzOQTy4f/9eadl3wbE31/xepsL0XE7Z6XPHzzUDM8x9OksxpE
	 yfkNCAVpO91QH5G7oYZevs7BbRdKplk821JSuI8GuqUhRVczs08JXn8qLY41splHW+wDu
	 KiLTImI30TkBs+qHq7LV1MMTMQR4Owa2sWxhz9Z7pBB9ovhTuGh/x+CoF6D684bkUMDp0
	 TNCeQdnwhxHrWH/h9kxSyLb+ftJ5XtqluKCwvafhYUCCM7rtq9JMLTeZJeOQNmaYw2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=fIb2kAFg;
	arc=none smtp.remote-ip=91.207.212.86
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com [91.207.212.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB4F606A32C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCB4F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=fIb2kAFg
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BG7aGmb2770310;
	Wed, 16 Dec 2026 15:08:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=+
	WO8uAY0R3B54UXFQ+o3GXe8Sj4gFBdGBoS/EDacUXI=; b=fIb2kAFgEuDQXzDQB
	wfvz3248dEW9LbR+FHbDussKUrNjUK0vfy9tMxGHiNh1GMCIJ7YZk3MXa/aQKcYM
	WhYcyiBJ1F6CT307SHwmYgvhNRyqf3499xG3NqDMlH4UCxnazKS/XA5e05kvDy5D
	/vpQHWYGJyIA6OMiYykFzvlq4do7QMkognEi0DDE92znfYPd96hsWrFdiFcfXZSX
	EA+w+PPZ/cQK/E0AynkU1+neinLPQmI7hE+EIexZKlPsXdYVB68vBzsdDsek2FZP
	Jbnek+e6tAPObPG6RA5dgMbfdtCTT3+aXmPvqAYpUzctEh53cOJXONe2yBlZnDas
	QTtuw==
Received: from hhmail02.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jgwdwkc97-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Wed, 16 Dec 2026 15:08:19 +0000 (GMT)
Received: from NP-A-BELLE.kl.imgtec.org (172.25.10.242) by
 HHMAIL02.hh.imgtec.org (10.100.10.20) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 15:08:17 +0000
From: Alessio Belle <alessio.belle@imgtec.com>
To: Luigi Santivetti <luigi.santivetti@imgtec.com>,
        Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Paul Walmsley <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, "Alexandre
 Ghiti" <alex@ghiti.fr>,
        Guillaume La Roque <glaroque@baylibre.com>
CC: Gyeyoung Baek <gye976@gmail.com>, <imagination@lists.freedesktop.org>,
        <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
        <linux-riscv@lists.infradead.org>
In-Reply-To: <20261125-pvr-gem-drop-zeroing-v2-1-8453a6e01e81@baylibre.com>
References: <20261125-pvr-gem-drop-zeroing-v2-1-8453a6e01e81@baylibre.com>
Subject: Re: [PATCH v2] drm/imagination: drop redundant zeroing of new GEM
 objects
Message-ID: <179743369783.141607.13352096805679072977.b4-ty@b4>
Date: Wed, 16 Dec 2026 15:08:17 +0000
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
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=W6+txhWk c=1 sm=1 tr=0 ts=6b22a963 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=Ba4RP3YKyh8A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=pNoLQk9gU4ibu_U1mgEA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-ORIG-GUID: dpbtBfbnjG4rlqp0PaGpg3jN8mowgeLo
X-Proofpoint-GUID: dpbtBfbnjG4rlqp0PaGpg3jN8mowgeLo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MCBTYWx0ZWRfX+hD7H/OdZ9wi
 /v1BaNrjtuW7UPKBNI9ECjDj77UVcdJNHOPcvQQkA+Mnv8dUNmBbfioxSdzP1PEJTSIB4/ZKXz8
 hfvsefry8qZgWvRP5iD6rz2QpAKMUXwtb9pn5m5MfBSxBEtsKI1hvXf85qIem6iBJQ+iNc7e0A4
 D0eHygkH4vcJwcgcB4zCL/ltUAsG1X3yFmUlnGyjXIFhrkLDnIKP1usSz/xHGbWLjh5uQIGh+RU
 7UmttIXS0XzB4e/UuaY8gR9stsyh9502NpuvkjFGj57yoektYMTCkrN/AkfJDTtuR7tCzSU/GIQ
 elY+qv61u3SXO100WViigh+OE6VIHtgK6TvDGPnI+7Cy576TncGZl2F6kcsjbKBIj0+ssj+g3RE
 frANUVZjTA95KYWDbn3lfjucqy/MA/rt+N86iG6SUE/TOezTo15ded/xkR9k8g82tW8v0gnZ3E4
 X1oy7AeudVV/STxKRdg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MCBTYWx0ZWRfX3pIiwJ/cws86
 bJPAuor6ewQ1u+tp5wS/LATgQpKbqo1cXIT39Z3z7P4BPeCHabxj5f9CjBwvF2YwC3qm4mZvW+A
 XAzAXl1YRmGmH1USits/bviwYCIXntE=

On Wed, 25 Nov 2026 18:41:21 +0100, Guillaume La Roque wrote:
> pvr_gem_object_create() clears every new object through a CPU mapping
> so that userspace never sees data left by a previous owner of the
> pages [1]. Those pages are already zeroed by shmem.
> 
> Each object is backed by a new shmem file, for which
> __shmem_file_setup() only sets the size, and its pages are allocated
> through:
> 
> [...]

Applied to drm-misc-next, thanks!

[1/1] drm/imagination: drop redundant zeroing of new GEM objects
      commit: 3e35b724b6b352cc8c251014306ed73a968f38f4

Best regards,
-- 
Alessio Belle <alessio.belle@imgtec.com>

