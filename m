Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427429;
	b=DHIg2nrEQDimxyS8TaRWTD/W0htlXsb+bkxHc565i8HE2WmWWqGQRGJsA2lH/erDK5JV
	 xD7PbCKNVy6aqoLC7+EfEcmdzJi1mlmc6nKS5krwidqfGc/4luyuxbE9yA039V+8xHvrL
	 f9wza48MEP5ZMOi2DAiebQ8h2xdzu+XmscgNOVIXxrhsYJ1Pr33b17TxNY+WJzlkcdEXY
	 JTnPjHQFergaprbto5BxZivMXlKocOo0D6IHJyovECdFVpoEdxDBrBs0u4LhgYb4rlLuz
	 G6eHel2t8v3ALKWWpWj651QmNwT0WgA4fc6bFtbsOPSEX30a0KzSHE3Gzctyza3VvAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427429;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=psxHI+X297goWVV7B8k4HFBim9jflacXC+12mFjEu3o=;
	b=hvR/lGCZqILUjRHDV5zFfi38dZ5PuqfjU+a2IV5Tkhbxh2+5zRVOxxoHAdO2WcIJs5OD
	 sk/rJRKp6dCFVAS0wI1KqDNpk5zV3PRojqo7Xuws21Z0eUKtY+9Yp8ktSrUNVYMe4/JxG
	 5M22JEYJORUUBmd3MT5yDuViYJoXA3UftkANeQUjB9GhIbCnEP9LmU2gRrVqb+KpCZK8g
	 6sCp5tLyftaM4mDMXiL666k1ryllgB9DRkJ+o/D1j9ELIRI4ToRYKpIrwcgr8T1MgL90A
	 S0FHgUBqvA6uZKF9zFNSKgtUTXlbq2m0oIB6UFxppF0SNC6mmwzZ5juvcemuOc9m0dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajymwVoo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B90606C7A4;
	Fri,  4 Dec 2026 23:37:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajymwVoo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0BCF1F0093B;
	Fri,  4 Dec 2026 23:37:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427428;
	bh=psxHI+X297goWVV7B8k4HFBim9jflacXC+12mFjEu3o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ajymwVooUCVlqwidBhkpwF4QUqcmfQMK8u1i4M2nge+jAc4PjOrJJ19K8J5dO2QDX
	 YILV/wR9ae1wSR5amUr2Oc+Ab8L0TeXtfqZPmLMGIV6pM3YZ3zspx8IAxeS9K/NR24
	 iHFIDvKO3au6DIc7orAwYVQ8/CCkneVOgbTzhNUKNzdLLl65WJ8FBt5YmLdgJtNSEj
	 PVnJJfye/602juonjJjaoIWgia4xGmRzg+r/ARHlPKOP5GaJktMf6aJcAPirMGN4if
	 aJABJ2xyWYYioGeHBw51jy9eYNu6xSqDaottTZOOHNBvjp6CUqJCYaQ60+P5xkqBiy
	 WiRv1Hc2lkqpA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Julian Braha <julianbraha@gmail.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] firmware: qcom: Build the TrustZone memory allocator into qcom-scm
Date: Fri,  4 Dec 2026 17:36:26 -0600
Message-ID: <179642739314.1649732.12334091404457916071.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261124135913.3358988-1-sashal@kernel.org>
References: <20261124135913.3358988-1-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit


On Tue, 24 Nov 2026 08:59:13 -0500, Sasha Levin wrote:
> With QCOM_TZMEM_MODE_SHMBRIDGE=y, qcom_tzmem.ko calls
> qcom_scm_shm_bridge_enable(), qcom_scm_shm_bridge_create() and
> qcom_scm_shm_bridge_delete() in qcom-scm.ko, and qcom-scm.ko calls
> qcom_tzmem_alloc() and friends. With QCOM_SCM=m the two modules depend
> on each other, neither can be loaded first, and modules_install fails:
> 
>   depmod: ERROR: Cycle detected: qcom_scm -> qcom_tzmem -> qcom_scm
>   depmod: ERROR: Found 2 modules in dependency cycles!
> 
> [...]

Applied, thanks!

[1/1] firmware: qcom: Build the TrustZone memory allocator into qcom-scm
      commit: a9f15b53ef8543c0b7021287a05666c2f0b1cb40

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
