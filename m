Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797557445;
	b=NBaVuKwSDbl4qhPcM62T5rkKupQvO5OzC3INJbUs7e4eS9sVTkaRBpjErJ8L6emwbcu1
	 5xkWXYdAyEtO9/pCLs8JfeEg0PPEZEI94RyeFRJOq8cRyXOVGUqFSHoBHKn9cRl62ZYwg
	 577l5+Ko9u8lDQAqMA6+wACUrBqCTVrYFKbTU7qpnX4/0FolyeqjH88oZvWoXp5nSPY/R
	 HbCIoSo4aU8g3xnVpb5N706pej5vOdYb+CX94Q+tvsdkqG5ZDSgiWMazyFf1XOVBTCCbz
	 e6oLYvn660lPTUKGLZgePFA7409n1SEzF0Gn5zCPqgFbLikE5yPfDjNG7sAFeOWitrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797557445;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AxSSg+23OICoB+fCaMo7sbgMbMwgCwFzQtbKZjpQNfM=;
	b=37ucU9JuDBGNXLYpG7UpGPSESISdNn7ZGSDQgfN/mznuFgAFd/uUWNLYZrQEHitizPtb
	 Nbs2kV8+54+hDMFJirdQNN8CrKSs34NECIxhgU4ot6Y63a9qOEynNnbhq88XveZF5XEk+
	 AgKQ6jIvz1hFspZ0f5aLn7hWuUFlVCnok87Xa7gJTYX9Bw4m6rzAqoLLrY4kIoDChDHJJ
	 5kY+RTQcI+dx0NZ4PmpN6hwoLPoJ5NzxZkWVLVGFfRBOCPksuIYYYpXsSezl4QdEwbbRn
	 5ucWxDfD1muJlBLYWEtRmMqKHxlkyVP2r9nlWZKmpQxw0aOJTLMm8yoM8KrTUlmVc4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O/oAKKuN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 329FF606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/oAKKuN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC7A71F000DC;
	Fri, 18 Dec 2026 01:30:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797557445;
	bh=AxSSg+23OICoB+fCaMo7sbgMbMwgCwFzQtbKZjpQNfM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O/oAKKuNWVevWjv4yZ872w86Zo4BJ7jRNemHML65WIHrl5aN0oH9EnpVCRcDYzJeh
	 ZZzVdUwYbIE6/W4o1DIkhiD9hm2B3ZIJSaWquf93sB8UDIKzJ/AcFqQi71buj6De+J
	 ReivVu+exqtWMgFJLCJ+WVtRqlCEexVTLtPp/ZpNnbetrMZ2vOwxSdtk33jJZVYEfH
	 X/LmXJ+23lg6z6Ex7micePbn4IfNJcMlnDCxqy3uoN4cgdMhX+1OxrFbP/qL0dtMzl
	 uIcrG5rhlMPA2dPba35pig1gcR0Wx3erT4E8uVngeqsR1zQh+ul3maN4vL0V8HKjxu
	 uMMIx/Cxvkr8g==
From: SJ Park <sj@kernel.org>
To: Michal Hocko <mhocko@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>,
	Michal Hocko <mhocko@suse.com>
Subject: Re: [PATCH] oom: oom patches will be routed through a git tree
Date: Thu, 17 Dec 2026 17:30:31 -0800
Message-ID: <20261218013032.181411-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217153404.454039-1-mhocko@kernel.org>
References: 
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

On Thu, 17 Dec 2026 16:34:04 +0100 Michal Hocko <mhocko@kernel.org> wrote:

> From: Michal Hocko <mhocko@suse.com>
> 
> related changes (those that are covered by "MEMORY MANAGEMENT - OOM KILLER"
> entries) are maintained through a dedicated git branch in the memch git

s/memch/memcg/ ?

> tree (git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git oom/for-next)
> PRs will then be routed through David's mm tree.
> 
> There are not that many changes to warrant a dedicated tree so this will
> piggy back on the memcg tree I have access to already.
> 
> This is effective since 7.4 release cycle concludes.
> 
> Signed-off-by: Michal Hocko <mhocko@suse.com>

Acked-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]
