Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818612;
	b=3waDM8+cTbwUlqde4jKg5XT6kYgVi+b9fg5M2hz+04ZTIbOMng8uaVBcp666k8aBexKJ
	 YgNSSyvsJ8MrCiS4V98sQDPo2SbaqwsPR1KdtuH3ZWi+eVuCeTP/HyRs94YebER9K6bR2
	 g6kqo44KaAnIALpyZgYePv0SasWi207dbKQVO0p7udIHGZBjMmMWBUfWbyZfYWqoK7dw8
	 fngkeYrsk6KGzY0jZlVEEncuUrc80f0Vkv8ylF4JomKWhH07t5o+G9CtQKdinFDmjJyL5
	 1oz+/6x13uDzIwjqnb2UwD1WSjdZ2HYjPVzZG3snp4hBHxDAmaVmaO7fcfC0PleqByw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XA+UL9OtDDKShqtSiYaKmUrujps3KzkimGfINkvQR/8=;
	b=mndXzJpKygAf6qSpO57VTnqTrXk65Nd7DAoXTh7J5/i5lzmAf278uVKvdNitSPeYzoZW
	 Hdj0NA0mFyboi+oOTHnBub0pL+SRkS1O5+Dx6Y7jxKQt7dqiCajMCRKMRlJoODzptNn/S
	 Ia638Y8Uzp5GgB20nyW4F5qKRtxotIvh2vY80Zy18w6qDmwQD0ddUFLcCyXoQIJmHV8SR
	 G8f+CvMUQXueBeDdj9XNKN7dMgI3eHz2xg+woxVjNQL7UcFEmoWYdghZMC9L3sjoN3jaB
	 A7gs9ErYDDhUd1msN/AxVmnA1eINQnpw5gDOdNf4qwKEBUSJ6+Hi+izqtwvUKENkZJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=JzUX+8n6;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0423606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0423606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=JzUX+8n6
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5adf7eacdso1558735c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796818611; x=1797423411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XA+UL9OtDDKShqtSiYaKmUrujps3KzkimGfINkvQR/8=;
        b=JzUX+8n6tLnTWz20wFj3RjqWnz3xNHjpSgxpNDiOVEAtqNZaI+95/Gyfd+zEq7ND0/
         95zKyybxp7MkG862n7YE8N/tHdGnMTGVTZYYRL0ipPj7NkgT/F++w9M8T1hAGABesar/
         Zub4JOu7EMSj6pN68eB9eOsaNCHzetBPwzfGc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818611; x=1797423411;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XA+UL9OtDDKShqtSiYaKmUrujps3KzkimGfINkvQR/8=;
        b=QQ+9xAmf0LSLwtDbMmdmBdp1dFkN0m0vXokXnufQek3vT9oZPgOyquDO+CBkWZ/FI7
         6cyy7Cz7I4rsfbr4ibKuiJwsbJlMHf97sDOV2j1kMRdzjVZQs92mh5sPz+o/WApm/jT/
         3sX+D+c+fJzPsbCWMUTll2/jnNb6aExyGXCFUvb0pIKd8Sz5YAKQa0VPXcO2ZXMEQqQX
         ELjTka5B73fXi/dyWGqZmykfmZF+70/5XmzLG22Mvi8aG706SIttaqRmR2VnuLBoVTTJ
         mZIYxjkD60i8eKNbYUt9kXtfqvvVDqsWiKd2uuYjZeymV0ZU/T95nL8Y4x5Bxnqqlbam
         cNyA==
X-Forwarded-Encrypted: i=1; AL+hErHyKRn7zwLKdvWGed4edLpsGWAbP69/OYKDU6IrkXJ2NbRDUTFF8wWwDtzZ21TU1BHp+/iRJpHXLgP8U9I=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jK1DaQoD0kvF/joZaC7jDJad1B48yLUo/eBNJ0m95izpO6Fq5
	Lwz/bJ32F9i0QMKNE80bfj4Zpn2u4BbzqQDtk0Q/5ELzdvMXNT5/36garm4EZEMbXjM=
X-Gm-Gg: AZFdTZcjR5giIk83bUQrz0EOROOJSoL0zh4Zg40E8q9w27+d00Vr9MIvkSrjgbbKmbW
	H2z+HFcu35u5VYcKX8z5kmOp1EFemXQoVMEj7GE0g5yh34U8zvyVyftCPfM93ZJhXzE+iuSchWJ
	+INqRC2rScviBm9z+mAnyq8neZon8JIzhh8TlepZJMFk6Zf8so4BUCPriB0hftJxBjzktXKmNyC
	hCHjzIvPWPzw85cyV7CU8a47Pn6LcCHVBDkIQmxVEhkETytJJ4kStYVo+8Ui7RBI+pnSMZE4STQ
	l2J4ZyMhQzITZ94DpjOFvZANKXL3eomD/P2dm5r5rWNnfF/ygokBLpsXiR/vmVioW6+45Tuf+el
	jynu/PGAqvXJ2bBHCe5z0pegrj11zjOL6nDSAnWir9sRhos/92Zyb+shzD2/s5GZcXcKmaVtONb
	DXpNRpO6S5UJi8g/yP1jAjDF7R0zAqucEA4lcQ4PQ/Emi5Ij6XNWFG2gH+hFpZSzqC5YV2Y9r2R
	mBhdr8/GLPy7POm7T+1XhKi+ojnHrkKPG6g2DhyXEzOBLmbhBT+oQSyTpMLoTQvVOCd/cB221Pa
	LWAgqY0qjXY+MTVc34KRp+cfe2g84wVczomUq6eqcOBjFygDnHsA4aL8KgsWL25SwUakXKCgDOk
	kbK6Cnsw3gMAbUZhajvM6v40S+ffcg1mXig==
X-Received: by 2002:a05:701b:4343:b0:1b5:58d:fd9b with SMTP id a92af1059eb24-1b5fe86585bmr2255793c88.31.1796818610794;
        Wed, 09 Dec 2026 04:16:50 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23cdbsm7527897eec.4.2026.12.09.04.16.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:16:50 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 3/7] accel/rocket: Stop the scheduler before releasing the IOMMU group
Date: Wed,  9 Dec 2026 21:16:18 +0900
Message-ID: <20261209121618.432800-3-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206-rocket-fixes-v4-3-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com> <20261206-rocket-fixes-v4-3-75a6279bce98@gmail.com>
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

On Sun, Dec 06, 2026 at 07:17:14AM +0000, Arun Iyengar wrote:
> A job that times out in between runs
> rocket_reset(), which detaches a NULL group and drops a runtime PM
> reference of a disabled device.

Nit: iommu_detach_group() takes group->mutex, so this is a NULL pointer
dereference rather than a detach. The cover letter says so, the commit
message could too.

Reviewed-by: Sidong Yang <sidong.yang@furiosa.ai>

Thanks,
Sidong
