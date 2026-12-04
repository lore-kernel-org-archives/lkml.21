Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395638;
	b=zW/RCbXWeHswlwqhUmqsRgNr3+ZMnY46/99xhVxlrfeo0sLHbomTKN8uG39sCFsj7W1I
	 KkBT2lvY2Dr3GGOHxsw0PwROVDDBZZ2sXeUWuJky8EkY50iVccLLJ7jZnueGe1a1qut5M
	 skzlHa0c5AOx65Hv99sOI040v120QNZVvuhSFa0/QfYH+NFuLdSznSDys0sXmkOZuIjFU
	 QptzNvyUPK8m95nt1/lv17h3jbnujDaekd2EJ0vSNCJCU3bj6SNbv9g02TrXOWIkq8rvt
	 LYf8+054op8utsWK+g8PtZJcSKa6tzvHsX6ioy8GPvgjWkhuq4Hui9J19y1zNct/l8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395638;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2LVXXzp1vnh+jOqcKGQdRDxTH/vEGlWzMPePuWo/s2M=;
	b=oiBOCfQuAtsk7+jWV+OEM0Oc6gpF+CjNwwzVv+6VEYF4BAhLF5gTIJcf4QSPtVRbTXme
	 /F74gBlpEbWcvgIw56ZTuRpgy0AilXzqUjmtpyUuOtRYR+RGc90DUwgzBFEdsevb7Ffw+
	 xY945itGr04zqa+fVfhZfEk1M/ZstjjU/rZvjdbnlMohPLBCNzd8tB7/q0cDumZOb35hk
	 EE9EmRpcYBI25YKATuHObmUar0WjjXWSEj3x19O+3cKt0qJiMj0PdOwb3TEtwm1L1al/v
	 xUCqPUjtqIjzcQa62yv/d87t9TnPVDvMah8cMTAGdeLTc4+Qq8H4ARjHAwkq5pPpqoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nC+c12X8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9DC606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nC+c12X8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F72C1F00897;
	Fri,  4 Dec 2026 14:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796395637;
	bh=2LVXXzp1vnh+jOqcKGQdRDxTH/vEGlWzMPePuWo/s2M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nC+c12X8Iz3FqcfLTDnj7DW/X1CQcjawhJW+1xGGea0XGdR4JwC0kVCLr6CM3bp6s
	 RJNUpp2z5UYwUQj2iNVVbMKcg5BgTNiUeljDVW7+gH/FcUj3BncxiOj+aETRefK/V6
	 Gsh8G4g3yAuUqJA7GshoEj8C1/ugExecQouAcJF06DYwDpMKUm9e19a0GzwIihhoe5
	 KfI1BQ9DsnSbNu75iS9OeEn7SCEwuAQ19y9EOM4xixwlqMi9nHqqMgwiiWB8rbTO5x
	 Koq+tQdFNykuAEWcvycQGHrQe//Jo1J2v31wZ6DAxJdd3YA5kZa1CgvoqhNdbaCOuv
	 pB7ZQkw0TSe0g==
From: "Harry Yoo (Meta)" <harry@kernel.org>
To: vbabka@kernel.org,
	hao.li@linux.dev,
	cl@gentwo.org,
	rientjes@google.com,
	akpm@linux-foundation.org,
	david@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	surenb@google.com,
	sj@kernel.org,
	Xuewen Wang <wangxuewen_ky@163.com>
Cc: kernel-team@meta.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Xuewen Wang <wangxuewen@kylinos.cn>
Subject: Re: [PATCH v1 0/2] tools/mm: slabinfo: fix inverted sorting and totals
Date: Fri,  4 Dec 2026 14:47:09 +0000
Message-ID: <179639559080.3525395.784168776302370004.b4-ty@b4>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261118060317.1802620-1-wangxuewen_ky@163.com>
References: <20261118060317.1802620-1-wangxuewen_ky@163.com>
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

On Wed, 18 Nov 2026 14:03:15 +0800, Xuewen Wang wrote:
> From: Xuewen Wang <wangxuewen@kylinos.cn>
> 
> This series fixes two independent bugs in slabinfo:
> 
>   1. Return signed comparison results for unequal numeric sort keys so
>      that -i correctly reverses size, activity, loss and partial sorting.
>   2. Keep the per-cache partial-object average instead of overwriting it
>      with a percentage before printing the PartObjs row.
> 
> [...]

Applied to mm/slab.git slab/for-next, thanks!

[1/2] tools/mm: slabinfo: fix inverted numeric sorting
      commit: 976ead817bb72861ee3f7e6c769ced846b05e05f
[2/2] tools/mm: slabinfo: preserve the average partial object count
      commit: 3909121ce0942332f021b402b9beea62f6554f4e

-- 
Cheers,
Harry / Hyeonggon

