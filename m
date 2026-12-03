Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269738;
	b=tg/u+fd4O1A/7amtSLepi/jecPWDCciEUygtI2W+pPwWV1XXEUzFR6M5IeH/Rqy9hdev
	 WgiKvYjNr0JkDH1dtvsmKxKSJS24mbaaHikr3TgA/SNwTV6e6YOliup/AHsG+t0O7Fqk6
	 gF8mh5lVqUckZl/N2U93y644zI7D6ILqZUVEUoL8Izk6zKItpfLRvxw+r2aUfGEnzVxC/
	 H56nDAZOVoZC5kFFyoZ6dfXbKod1zZiNzKHmw8LWySR9Ricxi90RtcePpXIfqEXW42ofs
	 n6HaPyFbeCBO2Ph9o4VyBcOVvMZR9xl0Gvv88IvLkO2DKfdwQhx3qZZ6y/4gAz0D4Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269738;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mgrYuh+LX1rRMl9Kqh1/1gwuQtMkVQ5+Ma93rG1mTdM=;
	b=LfsEWtePsMUVbY1VwyCPBffyMnulk7N7QQq3fkPd+0qEXbMxT/JqEAfoLsypzZgAjpO4
	 KjhmBhh5i9Zh4vx24xQBAlURXi8FLcQihiOTOunnmbLehAMlTWGfP8nexuPKlmyd652yn
	 Gg1JS3o0KzIUIDLPUq098wEiFH1Fe6qBFInRuhEyX23qRRPqT/UR3uRec6OeJXMC64AdE
	 E1eJSnmN9WAg762mqC18dmD++mYzgvPQ3+XNizSAfdeQK2Ogi6AG5LhQ/aMh0PN67FazL
	 IKfrPJJBIsbmd+x5AVITaqZn0exDEwUwd9t45e6UZD6sQufde4P0fZSpTudMHGTCoeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFBefi6q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C0E606A683;
	Thu,  3 Dec 2026 03:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFBefi6q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 974531F0089F;
	Thu,  3 Dec 2026 03:48:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269738;
	bh=mgrYuh+LX1rRMl9Kqh1/1gwuQtMkVQ5+Ma93rG1mTdM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IFBefi6qap6zLgxX+vn6eoFDLNPvtMZfh86oBjOBjr4wkVDtXYgYgKI8q6y52nonT
	 IxdPcRj7VPVrVrEDPkJZBOx2w5HbujJt165kZt3tZ2vLJk07nn3LfM3Vjeo3L3pCe5
	 nI82fBccFv4ickPF4kcyZQ0QuQqDHcyPtBXJot4Tg2G7Z7OKPSItOtrlpcq+XSywtd
	 ixepxQ3ReYeKdpRS726rshYMYTS2zLmtmloJZiIJ+fxJu9ryj0fXuM8zKCNhWF9cZL
	 Mx0vVdkssAw8c8MsZyjxZCjAP8IlhRMlBToULV65jR8//qADQV7l8T6WhhTnwGkSbM
	 2XML+aMvLowsw==
From: Bjorn Andersson <andersson@kernel.org>
To: brgl@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	quic_eberman@quicinc.com,
	Haoxiang Li <haoxiang_li2024@163.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] firmware: qcom: tzmem: Clean up SHM bridge on pool add failure
Date: Wed,  2 Dec 2026 21:48:26 -0600
Message-ID: <179626972571.564856.750963519715571294.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261118132343.2350034-1-haoxiang_li2024@163.com>
References: <20261118132343.2350034-1-haoxiang_li2024@163.com>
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


On Wed, 18 Nov 2026 21:23:43 +0800, Haoxiang Li wrote:
> If gen_pool_add_virt() fails after qcom_tzmem_init_area() succeeds,
> qcom_tzmem_pool_add_memory() frees the DMA memory and area descriptor
> but leaves the SHM bridge and its handle allocated.
> 
> Since the area has not been added to pool->areas, pool destruction
> cannot reclaim these resources. Call qcom_tzmem_cleanup_area() before
> freeing the DMA memory to delete the bridge and release its handle.
> 
> [...]

Applied, thanks!

[1/1] firmware: qcom: tzmem: Clean up SHM bridge on pool add failure
      commit: 5abc75a5f8dfbdc05928946c52e14e3c5f2fc356

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
