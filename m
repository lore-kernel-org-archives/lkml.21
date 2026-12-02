Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200758;
	b=k0CePhfkWyOFHKsQ+CIStO9FN43ze2ApHUfUi7MatNUI32C1YZ5YCU0mI4K94wWKeGHb
	 r/b91Atziuw9tql3ZMBbsr9t3jCc7gDmnUVb0O2A1NfJZLaO6EuMzadvo6AEz2leWpRB2
	 5LGYn6dv8yz+m/widCmR89kKZ8seHO6OTe0kttRq4PVh7sIgo5vHfSwI8pAOzx4af8gVU
	 lY0bijanYbL2pzBSdGEStXM6TM2R17lnrrtBgeTOQoNjWc/dJyW1tVFoKhpRPnmqaaGMX
	 WpBU/tUW3abIfRiMfmiLDXZhzZXyiarfDXZEhw8OTan6bLLIvkegtHumiMz1aI95TeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200758;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=cW+oURLm+e5Bv5Ra8pyMfTk6Z8b4G8T0G5lbVwpbBKM=;
	b=AuZ3HZj5szcVt4CSzefY089a/lzSkDgzXLrhIB6iOKD30/xizVMVuVTVbnt9JUSsZwuJ
	 YXckwCDZfDGBxB/zobDRDrJjkdUN5wvpBuc7XHh4EjDl75m8BoB+7w8NntfCRCDR2uiw3
	 VEgcslnph7A2TL65w6+jORvLUSQn/1aM6/nHdh2d9l3Peqk+/11vl+vM6HyziSZFmxgdH
	 7xhMPWP4byKdYXLF+T9Az/+cI36yMMNbGHlclR86kigz8DDWP+ozIOgCkKbMrMEWj2qen
	 qaUkJB+A0qe7WFe7I/iOH05tG/ZjWDWwnWm0d0QEdTH6csSECEDQZvIe5EGSqm6rtOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=KQmvOwNP;
	arc=none smtp.remote-ip=91.218.175.65
Received: from mta0.migadu.com (out-65.mta0.migadu.com [91.218.175.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F7E606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3F7E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=KQmvOwNP
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=A8niubG6kQgxEQcb5MOGxLnXABPWDQoSCCUwNaTWlDU=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796200756; v=1; x=1796805556;
 b=KQmvOwNPdLHwD86ZCOL+t9FqB8tM361MDpa309Vmxn3P3ours7N1P3Hp8CAf3UCPwrr2QcO/
 yf8r5mOjReo9ROTXQyNtNCFkCJa6KCj3YbNEYbz0q6ry77FIqYZepwUZAV7mtrQp7YaSD9WuP8z
 P+9M4bGG2uNN1675d94hcmKaMZNfQcdokcKSXobJWPKY1+53a3TOO5zx2AgVLuIPrivQVbEiknr
 HkfKgZRx286V9YmLTtQHofVIgAfO2UqK1nzvGNP64LU/A9/ICVGKpbwWppMZyAIsmBDiilIZEEK
 zJmDCb4R4B+OR71oxEey+gT8S8hhW7WSptPLGY0giNRxA==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 68a491eedd9ae06f;
	Wed, 02 Dec 2026 08:39:15 +0000
X-Mizu-Trace-ID: 68a491eedd9ae06f
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 16:39:11 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 09/25] docs/zh_TW: process: sync code-of-conduct.rst
 with the English original
Message-ID: <aw_ZL6VVmuHZqSqj@wyuan.org>
References: <20261123110217.170025-1-chenyou910331@gmail.com>
 <20261123110217.170025-10-chenyou910331@gmail.com>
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
In-Reply-To: <20261123110217.170025-10-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:02:00PM +0800, Chen-Yu Yeh wrote:
> The translation carried no "update to commit" marker.  A
> section-by-section comparison against the current English text shows
> that every section is present, including the conduct@kernel.org contact
> from commit f3f76d640141 ("Code of Conduct: Change the contact email
> address") and the Interpretation section from commit f7e585843217 ("Code
> of Conduct: Provide links between the two documents"), but the text was
> still a mechanical conversion of zh_CN:
> 
> - fix leftover mainland terms (內核, 社區, 項目, 代碼, 信息, 文檔, 通過,
>   在線/離線, 帳戶) and use 為 instead of 爲
> - retranslate items whose meaning had drifted: "commits" (承諾),
>   "ethnicity" (rendered as 種族 like "race"), "socio-economic status"
>   (split into two items), "empathy", "unwelcome sexual attention or
>   advances", "physical address", "official" project e-mail address and
>   social media account, and "online or offline event"
> - restore "appropriate to the circumstances" in the Enforcement section
> - restructure the Responsibilities sentence so that "inappropriate,
>   threatening, offensive, or harmful" qualifies the behaviors for which
>   a contributor may be banned
> 
> update to commit f3f76d640141 ("Code of Conduct: Change the contact
> email address")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>

Looks good.

Reviewed-by: Weijie Yuan <wy@wyuan.org>

Thanks.

> ---
>  .../zh_TW/process/code-of-conduct.rst         | 54 +++++++++----------
>  1 file changed, 27 insertions(+), 27 deletions(-)
