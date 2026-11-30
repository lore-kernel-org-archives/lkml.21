Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036918;
	b=hUHojQuxevk9pzdqhN4gNv7EePQFKjvFA/P6QdfT8ltkqilL0ZSsxMQ4f0Wgext6yA4p
	 MRKPqjCfqkD97b8XVYgsdApKIYTrOQayvR2LW04Q1g1PTfKB45HGuEmLR7Agp65ilnBbC
	 O7ECA+a58Z/IcWYvWkv0dGJiGdlQ19/R3N+XojkNvWyVOhBwzWBMsHZjav8KtPEffm0sk
	 VqAmY+zU2A7CTUd7WxV0p/zP6isKRL2dYEwTBVtVCJIO/Y2N4w+Qw2GTO5rSO/VyHU0M0
	 agLjZfmhhiQwSruMFBgeUDK8UJFZ4TV/HdKtVAsOCdKCRk+hmw5fL0UDpn1NiHtHkOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036918;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=RZxwGrRBaZm8gwVnc+My2Vkqr8e8I0gqIwUX9ohcRkw=;
	b=IbWm5o/GWKOTR73vIlbK0lsZTEbQwD2UwoP/7KoS8y4FcT4avTGMgOq8uNYIvIX9Hnbc
	 +cVbuc+FpIFy3Wq5w+m7NVq8TsKP8BvnT/IZYben2QkAXC+SwutvgO3u+WvOIO1xejZu7
	 scdDbOxOghPa3GUUtLUf9tU8S295NoPWUrru64CkBPY3yDmF1SMn3Fw5bAgcSzPpCwLy+
	 kV3B0rOB5WjGbD+KOZsum3P+xtcAkD8a4OKOiNRw5a+9OgFPqgCosnrVqfmACHYyvI2fI
	 mZrtK1so8ke5l3IuosgQk9HccyFMralG8xU/FOoh8DI9g7wkW4L/99xof5ANNpcN6zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqUk46mQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 299F5606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:08:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqUk46mQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B7381F00896;
	Mon, 30 Nov 2026 11:08:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036917;
	bh=RZxwGrRBaZm8gwVnc+My2Vkqr8e8I0gqIwUX9ohcRkw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=aqUk46mQqICGfP/mSsYaYUY0Z4fMmRtl3XCilcmBVPie/OS6FEA7eJQNqHu9XpqRU
	 IzxTwPaz07G4cxFAh8hwDR2iHTSiwLC8IbcaWjjkgt6H8hWOamEuZQNaaByj5/JTTf
	 7p4S95DOVUhiVWTef3ew2PNqQgB5Me8hMVPjyCnwYzJ0lKfuMEPnoijtg43b7XwLec
	 4+QSgTa+dlgYEwy4t7NXmmM3dWAlIahK2lqNYO/vBCG7LGvzpIlyxBEzdHpn1E7APF
	 bumG5h4DLF9uC2lAwogY2xee3FP3Ss9oEYLBwnd92ij/NrOGvYf9+e5a4B+YAvMumi
	 Zc7kYZqkda3lw==
From: David Hildenbrand <david@kernel.org>
To: David Hildenbrand <david@kernel.org>, 
 Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261129014129.57392-1-ndokutovich@gmail.com>
References: <20261129014129.57392-1-ndokutovich@gmail.com>
Subject: Re: [PATCH] mm: document the vma parameter of
 clear_young_dirty_ptes
Message-Id: <179603691481.5426.15383066049636783770.b4-ty@b4>
Date: Mon, 30 Nov 2026 12:08:34 +0100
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

On Sun, 29 Nov 2026 04:41:29 +0300, Nikolai Dokutovich wrote:
> The function takes a vma and obtains the mm from it.  The kernel-doc
> still documents an @mm parameter that the function does not have.

Applied, thanks!

tree: mm/core.git
branch: core-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] mm: document the vma parameter of clear_young_dirty_ptes
      https://git.kernel.org/mm/core/c/321287d5

-- 
Cheers,

David

