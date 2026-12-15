Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367065;
	b=3+jXIg6Bun5u2E3vNZstY/mvlKbiZNvvXw5GCeMFsgW4V3fZ7sWIFBs89TzpXZNf7b6p
	 HOe5EB87WXI5Er4TItZrTcaFLdcbFz1683B5ElbX8vbFlxR/uq5boR/VSSW3KpEB9zoEm
	 JfJ5vBOvNklFwJlWOUP9Uk+bMcV25GXzp6olzCG/FT+yYboEWl0t7QOL8cFaA7E7s5QeF
	 bWjozJ/Izzzx5Cr5gZkIT9yucNeyZYQrQ5GW4mNMujkwM/nxoocqyXtt/IhQ7LdzqUFmr
	 7WEdGDrA5lceDu0XLh+kvXpiHzP7ZpR/2LPkNS/2FGDK7RgpiHoZD8OUrSmgPI0cpjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367065;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=elXD/UROdtt28Y502XCieuFhDRAV6OJx8CQtUjEePrw=;
	b=QVF6ewsxaaFt+Khwui2BoVOrXuIxCRBG/qc7m1yQ7ih9WVU3v+0QefQXKKlkN0M440gT
	 i9NSH0jMCx9UkKzwQPipnPr9ZLjQgozEALTSiox85FFCUcD6vbpOROTNw9khAkzGGUeV7
	 rKQUD6YIl12u9L0VExktJC94u1xzgm3iIMWtkxzipMh1Oe+kA7Blg+bQdO1k20aa+B3u8
	 E5z8y4/6V143YBwbCnVLUtWs6l7B9RnbZwn3fP/7PIow3pUp+f/RX5yQ3qHNWsRnw3VfQ
	 ECdLUX38xftlRWXktbh5CIfbRs+L6Q47Oos3Z9/yQobEsKZNIP+jDScCmSnOPq2ni9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fhV/kwEi";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8F2606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:37:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhV/kwEi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E5B41F00936;
	Tue, 15 Dec 2026 20:37:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797367065;
	bh=elXD/UROdtt28Y502XCieuFhDRAV6OJx8CQtUjEePrw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=fhV/kwEi0jciskFnH+KSmNiZQJxI8Grhfxwa9JtwPiV70dyF0sev3tthbE5lKIcIL
	 67NK+tizjW7ubce72S9p/XyCM90DDDyrR/mSRJoWoD2nkGJb4LOGTzyR/CJDRUu3ll
	 k6TCT3FHw+ufl47tfovt7BdXfXQujyjVf2nstnjq5u9gDSddB7wwybO+wieW8GEG4q
	 0ePijez2CJIxps5rXWo++0M3r06wXIRhVrO6rushg3Dc/a/IQTsuXuYKfaO7LeeI6b
	 HPZHK9OgSnrHIQzGUPJEIOUvv3xEoKa+AeXxrHE7iNSvsfhW/PH256hJzmdJOPqCkS
	 q7DCxNi9dUMaA==
Date: Tue, 15 Dec 2026 10:37:44 -1000
Message-ID: <19fe1ff23411f0df92eadfeb10c4cebc@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Chuyi Zhou <zhouchuyi@bytedance.com>
Cc: longman@redhat.com, hannes@cmpxchg.org, mkoutny@suse.com, ridong.chen@linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] cgroup/cpuset: Limit v2 sibling checks to nonempty exclusive masks
In-Reply-To: <cover.1796886868.git.zhouchuyi@bytedance.com>
References: <cover.1796886868.git.zhouchuyi@bytedance.com>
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

> Chuyi Zhou (2):
>   cgroup/cpuset: Separate v1 and v2 sibling exclusivity checks
>   cgroup/cpuset: Skip v2 sibling checks with an empty exclusive CPU mask

Applied 1-2 to cgroup/for-7.5 with the following tags added:

  Reviewed-by: Waiman Long <longman@redhat.com>
  Reviewed-by: Ridong Chen <ridong.chen@linux.dev>

Thanks.

--
tejun
