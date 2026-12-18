Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558150;
	b=nLzSBVi4mrmQe9tlRUOJfC1es9yGPau/5BfLFLYa18cFlxKj+bOkk8qkhRZvOGjEWOHy
	 NJI+uPtVJXrEBHq/ZvwO6+dM/8lNFz/uMxJs2khqArtP2sm6vFyXidK47nEYfMoVHMHIS
	 fJ0TNYVCisI8+AParWYdROgjX1ZKybDCIPQ3YNmWXwiicjcvz3PplgBkGi5BtSKRaUwS/
	 UlcM1vL+YKu0ril2ajjEa7xoRw+Q8OLhFu2Isyr1YSGVzoNHXO/hJBkXQIIHH8NWkB4ag
	 RzN2e/vZmfEBPUlXHHTOUP3jpD2qjBbw8C4u3YpxWkVU7iFtKm94gk6jfc3fNek3Msw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558150;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=c+xbMvpYgFxhf1pM22Cw9pumIxDDUSPgZqkV2GuA7z4=;
	b=T5zmJJg7kgRS/NsJRSp2c9zv5EUnYXB97FFb8AD2ZoTImErwAclPtek/wIVOaErVlGf9
	 4Z8zpR1c2ZFoZPdjFNHmiYfHYZUcsKSs0BQCBeiK8F3YcSLGvA06V7aqYSArPa5cc9Qa6
	 r/d3BQAaqvRCEi7EpB95pB6E70uEl8OCKwvJHbuwybPQys3Yg7tv9TovIe2sTuiaHlFNn
	 EdXk2ZFv2a3E54Dk8AVXQZPjmKYlrYpwbwfDGmYGovXKiDMdVHF9J4+YFsTe27JTWz6z8
	 HKwrJ5PIts5ff3YY98Tdx7yBkJGtQ9vbF7akU1yLpedjtsYET9hHw/if3CyYJbGHV8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnDb4xXT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 045D8606A31D;
	Fri, 18 Dec 2026 01:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnDb4xXT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7715E1F000D9;
	Fri, 18 Dec 2026 01:42:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797558149;
	bh=c+xbMvpYgFxhf1pM22Cw9pumIxDDUSPgZqkV2GuA7z4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BnDb4xXTg9kFqkv5J+OjG/uccQqpJ8n7p7YRsu64HJ52Iez9w5lqvK3G1fOb2yzfl
	 jEJ4h2/7EPOcCdZUBdCVG9ExcA/zLd/v9TypwlLM/hkEBYwMAYEKTb+joRMZgJO3cl
	 +3qFAF4QQ8xASXMxnUbyD/I+Kt2VQbYDZqIeLKpnJX5dpc74ZkstZMxv/pYBebWpQK
	 Xlxg+xj3kY19un1sMB4idxCmgGbywzGv5jpHDkzozw+P4DEAwVAHKqKaXOYGz+UApq
	 g2BJo/GnWLvHRnV7wP8MJRsErrmLabragnVovUQccEvIgmdkFOoDHiI4DHyAIbxqpc
	 nRC2zOhln1PIQ==
Date: Thu, 17 Dec 2026 17:42:28 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net: dcb: correct the enum values named in the dcbnl
 kernel-doc
Message-ID: <20261217174224.7e7f96b6@kicinski-fedora-PF5CM1Y0>
In-Reply-To: <20261129014123.57368-1-ndokutovich@gmail.com>
References: <20261129014123.57368-1-ndokutovich@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 29 Nov 2026 04:41:23 +0300 Nikolai Dokutovich wrote:
> Two kernel-doc blocks name members that do not exist in the enums they
> document:
> 
> - enum dcbnl_commands is documented with DCB_CMD_GBCN and DCB_CMD_SBCN.
>   The enum has DCB_CMD_BCN_GCFG and DCB_CMD_BCN_SCFG, and the
>   descriptions were swapped as well, "get" for the one and "set" for the
>   other.
> - enum dcb_general_attr_values is documented with DCB_ATTR_UNDEFINED.
>   That name belongs to enum dcbnl_attrs; this enum's only member is
>   DCB_ATTR_VALUE_UNDEFINED.

Applied, thanks!
