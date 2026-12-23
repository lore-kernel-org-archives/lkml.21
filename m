Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042960;
	b=V5OXf6wZcKNJsSN8QFPfXw/wY3vh4M5TV9oIPLHIT66Y/2MIGjznIptzVjqOmLblOv7J
	 9sXjQP8LPJuuDFmYVpKN6Ei2RPAGLp1qmY5SDJhOhcpzhZF+CQTCczGO3Sc4v+d4u8065
	 Bx5UutuML3Qb/xEom92SXoInwGNaYTFMjZlztffga5KQnW+jF20lHhM+diBCwkupzrGiU
	 aXlmyNmDuyefR7zy+PeHJW3QmAk28TP6dM7+EmN1DZaykF2nLAUXHATw0QWMaSy4HVmP6
	 w91LnXN8wkrw54Yn3tIjCouRp/fYGox22pAldaKT+nZVmhcS9QWRnr6/RuGKwivmmAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042960;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=tb6dDSNP8+gbfgrYkQoxgiBYlcqhF9u9s62dy8t7aiQ=;
	b=b7S/9Esyr5JYGJnAvLiK023OHx4G/rVi5hXWx34bpmwUhdH9JJ6BlKGcACc/kmwu7F2G
	 Es+w/BIeVjJds6EcWAhIcCSA1/r4oBGPmSOvMjbfsOBiu9D2gPai1NiUtzVAolJLW0pYv
	 RnmFjni1VJUTLuQyWIMeFYA5MFLZMGSkUI3KvjkwTO9O/s2LVNSBLJ5EkC/ZdszNHu7R/
	 uiWxUKY5PBW63s65EOrGHzXmHNolb2H4h8BkakYESXNMX5oj+G0oocY4MlE0W0hrlLOXw
	 ywkfjXRDeLg7cBqw3bDKSdMHrimFIN/pvNkBr/nSv9CMrRA4WuIUEpG1FVhN0qr4z8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVfGWvN1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EEA8606A31A;
	Wed, 23 Dec 2026 16:22:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVfGWvN1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2B711F000D9;
	Wed, 23 Dec 2026 16:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042960;
	bh=tb6dDSNP8+gbfgrYkQoxgiBYlcqhF9u9s62dy8t7aiQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AVfGWvN132AuY2oUCbRwVn/y2XggVPsFj99hJlM9a4ExdMns3B0RXk4n6GGeUkp9C
	 2kT22dN2y6lNoGpjoNxJfaCIcv5ZbT17ORm+6FAKtLRfE8RVgVd9MD/wyuvj7Mbxhs
	 ohdes69JFDnhOxbR5nFuG92/xx2AZRrSG8nzL+NVX3hlU32ggAaiGngXiae8+R6rcS
	 s/MwgIOY2S+XGla1Nse7qQG2uPCbUi6JRIZRcxhZdTRNi6POaSD0cZb5xljd2SAPZ4
	 1TDg8lFUQ7yB1yeF6peEJpmWr9R+q/xN4Tn4yb7hyZdV4EdyPL8j04yRSLDY2krMxh
	 zCQozgFYWeZuQ==
Date: Wed, 23 Dec 2026 21:52:33 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Prashanth K <prashanth.k@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Kishon Vijay Abraham I <kishon@kernel.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] Add the PM suspend/resume callbacks for qmp phys
Message-ID: <ayv1RIFBNmuT6_9z@debian>
References: <20261202100815.3144017-1-prashanth.k@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202100815.3144017-1-prashanth.k@oss.qualcomm.com>

On Wed, Dec 02, 2026 at 03:38:13PM +0530, Prashanth K wrote:
> Currently the phy clocks are left ON during system suspend, this leading to
> power leakages. Prevent this by disabling the phy clocks during PM suspend.
> Achieve this by reusing the RT suspend/resume callbacks for PM operations.
> 

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
