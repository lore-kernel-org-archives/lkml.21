Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656476;
	b=vuJ8IsldK6h4+YNgE1ln/v0RhxmL8TjJfp4JZMZt8Rg7YqMIEc1yoh8Vfm3i2H7NOKA7
	 q4bxD5brkYMSffqUrqvMRrtxc0yK5ZnVaVvejCyzzA8FyRqE6yQz8xPZeZZz0Xg97U4Or
	 lD286IG2OpmaL0pWDxxOe1PUAY2tpgI5eO/TMr+3CKluH2lWYro+nJtVDN4w6C1xNbNvg
	 FnkChLS9T5/6kSXkg6uBaf+06NnQGtEO7WktJh84rzCYRN0yYbupiVJ2XDqT/JkCL8ZOc
	 KpEt7kcQ3LMT++LpuXzRbcJgC9JXDyskbSvPZHW5QZpD+whSGNDZz9EzXbJNhizk0kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656476;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/qIDDvqQBVMORF5ApocTDqXhePDDNxxuHg99msFYmEY=;
	b=f67CCT4w1c83M9iJgpbVdsu+oP7JDof4zi5YLOuHZjU2fTCnFF9ch+5j9xh4I0kmhnev
	 XQrDXVBH2GAIDxvUPUrR92/5EW4B6z/4KNObDJ3JzyPY0drneuHik/Zvl2bj/WfbCdIku
	 CFUY8PM6jLnS2mEeH7v7tCze2qoXVod/rPfXP+0hyV62rQkQmPDfsNmIBN749VqiUySLm
	 9qxX6wbXl6ohdkaPd2EtxXp9dgLgds57OwuvC/i3Fz+oOEB5a86or2vML5v3UR3xxO/4l
	 YmydRKYDDVWFCNw+23UPn+codlkzVMimpn+PP8hoXdid2asb59N0w2P10Fmv5ia44Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHFAt9yY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A281606A31F;
	Wed, 30 Dec 2026 18:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHFAt9yY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5B9D1F000DA;
	Wed, 30 Dec 2026 18:47:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656475;
	bh=/qIDDvqQBVMORF5ApocTDqXhePDDNxxuHg99msFYmEY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=kHFAt9yYwqcWYGu8fYlt4HT+y02EHDSgxVma+1qqFI032ztdPA+4zGVLG7j/pIHsx
	 8vc3lb5YrjUGaI7Ezx74Q50GdEdZWa8Fqqm0qk/X9u4c8XyVZMZyBG+qJ23xj5Nw81
	 OOpXC3SSMDpJqnsXk0T58ZvvEC33U2TbZr2B1hpkGIwB3dpsxA54TuOCj54/Ufb7AI
	 d5dRCAsdc5eFHwzV+Z8zFZ5z4X3Ho3NLD9PQpNvAw5mltGQIiMTS7OZq5Ehul8WN/o
	 1dDEyOMjRme8ZhGNrUXCEP1wOiwso7wgZTHWP32rD6IiVNcS2v9JLOqkvvyZwC/tvK
	 MEnlcqSp8ij/Q==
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
Subject: Re: [PATCH v1 0/3] kho: fix FDT property access and stale handover
 data
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org, 
 baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org, 
 saravanak@kernel.org, devicetree@vger.kernel.org, graf@amazon.com, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 liveupdate@lists.linux.dev
In-Reply-To: <ay699qEcHm2aYxlm@chrisdown.name>
References: <20261224222938.811248-1-tatashin@kernel.org>
 <ay699qEcHm2aYxlm@chrisdown.name>
Date: Wed, 30 Dec 2026 13:47:53 -0500
Message-Id: <179865647351.942462.16040865126715343593.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=883; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=WKdFtllIhRICU4VYKVuxxV8p16c/xqcTNScjB5nETbM=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrNVHZVTEYZ+RAd1yK0aujLBuMBk12nUQ64A4WU
 Kxgf3Bv/siJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazVR2QAKCRC7dyhM23N6
 3o5LD/42rOsVV01r0qTOxF/jhvDe+M8GhbAIDp/0D14TtNeG8R7KLQ/J5LeYzHPgOlRA18cuR6/
 DY4HZstExwJyzF6ik/DSG2N/cwUWpMCUfPeDIJUgNSBjwNs1V0/jeFOKASFvskp4YGvRYWdhtTP
 wML8ItgugWAcY00fDyRPDJ+HsWImrn8iYBT64tvT1X5dKydq1ph8vaVAaIOejkUn/FyYYN/122o
 5neygVQdtMZapemTIbqauV+cEnEKabkdoJmvYLjpMdkdAd1GY3GLPkoIy5e+1y8httxvVl1JQmt
 +MVw2xd0sNBXun3Tr3OGm3OvoAFVSGo12ccAtOdqWN18zPkek6r0FM6f9ZkFy6R/vfvRSI51WP2
 M/wB7OhhUcpgi/ABayBCGYnBfrriq4Galu2lOCd9Gn4IOGfrosZ6unWh1ddt4OkTQZ/qKQVPZaV
 5Bq8lnsGMnFZq9GjX3mWF1vXwSpvwrt3Ao4pvs3/v5Lzlt6Lwf+6dov9DRoEuJmnGAhYya3bRPA
 wgz8ZO9kZXK0Af07BhF0utlBy+jELIS69Ql6frqMgeHkMgLTPVEdvQ4UVoLqmPbl8DuMENQeRkY
 Ho7i3e7X2zMfZIs3mvdMXZ48hxG4Em9WuNVxm+pPB0nyDJXgD7qPwKMRuGnGKQ8eAws5yqGDyhs
 D81+VkVAXviyWcg==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On 2026-12-25 19:03:18+00:00, Chris Down wrote:
> Hi Pasha,
> 
> Thanks, these look good. I reproduced each of these and have verified that
> this series fixes them.
> 
> As an aside, this isn't necessarily something for this series to fix, but
> stale properties can also get in through kexec_load() as far as I can tell
> since userspace supplies the device tree there.
> 
> On arm after kexec -s in my tests doing kexec -c from the second kernel
> ends up passing both properties on, and the third kernel then oopses in
> __kho_radix_walk_tree() during early boot.
> 
> By comparison it booted fine when I removed the two properties from the DTB
> first, so maybe that's something to think about as a followup.
> 
> For the series:
> 
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

Thank you!

-- 
Pasha

