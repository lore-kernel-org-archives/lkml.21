Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712086;
	b=zGvbzC4uifGh/klazsULZ2kwXxB2d6N0/KYzSj4/1zl+kmMbVtfBpYwV8oGPFNgVxj5u
	 pxBaHs7AZLbCBFnqxFJluqTpjrTQEp6fKfEA9TA+lUO1pnbC3yA628mASCgn2WpUbplgv
	 KMTVEUxAqoY9FeWOUqgJNc+zql60Xt5ZCy//lebf0uP+HhYeea9YJeLKIrX5+2BFWJAqo
	 v6dinBtXkPS0sefJwL5VtjatU9k4GhApOddICR5ZKgFqFi+J+eZjEhkDSZToGx+7+GP6O
	 jnmcgZlwz1P/g+YQFd34a0Pjq5zkoXsHcdxZVlwAI+w7TBmeRBfOooBTs9dOCWhM61g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712086;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lmSjBt381Int/979ff0RAowhu9l70G3Kq3clcNSHU84=;
	b=snSrGVjv5Kqa7Q4mpSW/MqYGsIpQtffChThYsCv3+uhwITFtEr7V0EX6PItl0Y5Ov/5c
	 5qVkfvwaSAJR01OiIryvLWIDUBLCtydabMnhdL2YTu/KKt13hjba3G0oyqkc1Ui8tVFsd
	 6E2W0Xz87Mo900MPckmmbbICj54Y3Lw4U9NDB+PFHuBct+gzlc2OtCo+cbMlo7MK7Qd39
	 dqVEnifdPDGIedt5lJMDH0/HgATgsDoszigDn04zX2aCKkp1Y+sbSqqu1p4NhiEvD8oFv
	 2mKZuYhMvBaCvnRdRvcJfvUXr4ulVz3J0Q3ueL20/YytLcomb6ycoWkxClB27jBgoHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QUG3om/O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D127C606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUG3om/O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D3621F00936;
	Tue,  8 Dec 2026 06:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796712086;
	bh=lmSjBt381Int/979ff0RAowhu9l70G3Kq3clcNSHU84=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=QUG3om/OffxYrH/dqIZ0GTLao15QbSJYHXj7yoZcJbbrd3qtUe6clB5he7S+jSD90
	 N4ESkO2VCGDLIBFnzcv9zZmWXQJsmXMXid26N9STa1yVlZyIAE2jF2gth7uQRLCeAC
	 3xxaevhQxjnqWu8IbzEz2oaqOkf1RrguyvcV0olnt0QC56NYLS/QXSJcMDLcjbwuXu
	 NKs0hgfbvgRnWroc0n0tC1wfHP2m3pz8IQWL9Sy3CQLEv20aKRFzkL97q5eckv/1rT
	 dAFvXCo2TSUVjJHwxvWFeMARMlFfTH9H7RXLu0CFBHYz5RzSunygZcImOiPpx3ADn7
	 lUBunLBPcX5Ng==
Date: Mon, 07 Dec 2026 20:41:25 -1000
Message-ID: <0c4a71336c2c8d9b2385b1163591e905@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Saurabh Sengar <ssengar@linux.microsoft.com>
Cc: jiangshanlai@gmail.com, linux-kernel@vger.kernel.org, ssengar@microsoft.com, srivatsa@csail.mit.edu, jork.loeser@microsoft.com
Subject: Re: [PATCH v2] workqueue: Skip unrelated pools in workqueue_online_cpu()
In-Reply-To: <20261208053648.701672-1-ssengar@linux.microsoft.com>
References: <20261208053648.701672-1-ssengar@linux.microsoft.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Applied to wq/for-7.5.

Thanks.

--
tejun
