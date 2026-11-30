Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024916;
	b=JgRnj1qt95QkiCP1q3/aHqDoIV0PWRwdX0jpNjjeoe76iflphMMzG+cQGpvyvxFAz5dY
	 wp4bxLc33XvPN2EwnpYhO6qbam8Aq8+Xa2xsJL17IsIH6AbpHozCUBTNyiAhqe3aV3KSO
	 oriZSKQM6JRlDrYIkn8c3hBJevQQnL83bPvUE5JHS3y8e7IGTGrvXvk6rc6+8N7ESuI2W
	 fcI9l597pvRZi5kib5IqmZrGrz/NlUjXaIWg3sLPSF0t9ZFJTEASc5+ftvbCWya7859JN
	 P9R+FNkkYw5T2A67bA9oSpp3Mx79mNbEmgE1l8neYyDwH+CsKUz1Omol9PBl4vTr2Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024916;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Fji+/RnEAfrSx5HTX6uAgGS2GgRJkcaErAYJebjx4aA=;
	b=RYWGZNOZ9fYb+RbCkk1JmiD1hmXSpMvoTzKQwG5ZElJo3erzsn9NZVFD3QS5J3WRRb+Q
	 30DW3xUbbqhLLG7abZKTNExcypZiUGzLiHXcCIqX7Gki1HWkd2a0rXo0Ib2RcyY86lyjl
	 ToOysiF/llSVCrW5JMri82uG9w6kXVweCrNfdPZKgbmlqaCGCnC7fgTBcHmabozryAYsL
	 MFgUO7vfolTWIkPwqE4CHxX4xuWPNdImlkH3Sf3za2XKK4RttsuWIaw9Shi0+VsJV4Fpt
	 V1J+fF7Wq2bSnOY3M4PbBq+FYGo2iJ4VF+d3BFUKQDwRdVS9RRkSb6IPiaqt65Ta42g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c/Scf9uw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90EE3606A6B6
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/Scf9uw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 572DE1F00899;
	Mon, 30 Nov 2026 07:48:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796024916;
	bh=Fji+/RnEAfrSx5HTX6uAgGS2GgRJkcaErAYJebjx4aA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c/Scf9uwh/cZKhzruaI7s/ZMa735zPr4gkm1mwkMwjMmhCHEzycqmGi3x0jJaQE3e
	 RWBXjwdz/MvFnoo5mlcMkogQxSww0DwuNG562O6EG1wf0IOVrDYZw1aSfoK+0HEKJu
	 sPpDvjn4SehDDk9sRkZnAT2dYEieKLGMIF4ImLb1ILjyYxm3Qi2yiXpsxRdnBYRP1e
	 gVSwDk87eJQjlYEEQylAzWEBW9lEhGPxR2/wGdtb+YK0bGfdYXWs+TmSpoUFUp7UfI
	 p25SGRD0dFAVLhC83w4aAyJBaLcri1YX21JGAZZB/9SZuToKD4+I2Y/3Vm3da3fJQ7
	 K7z27ydKUdGsA==
From: Mike Rapoport <rppt@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Jingyi Sun <1045704958@qq.com>
Cc: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Shradha Gupta <shradhagupta@linux.microsoft.com>,
	Thomas Huth <thuth@redhat.com>,
	Sourabh Jain <sourabhjain@linux.ibm.com>,
	Pingfan Liu <piliu@redhat.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	Anton Blanchard <anton@samba.org>,
	Russell King <linux@armlinux.org.uk>,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] kexec: use phys_addr_t in generic crash_free_reserved_phys_range()
Date: Mon, 30 Nov 2026 09:48:28 +0200
Message-ID: <179602490001.245713.1051702050206827153.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <tencent_6C2575CF2AB88444E0E9D05E5A2C4FD9DC09@qq.com>
References: <tencent_6C2575CF2AB88444E0E9D05E5A2C4FD9DC09@qq.com>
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

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Sun, 29 Nov 2026 18:28:09 +0800, Jingyi Sun wrote:
> The generic crash_free_reserved_phys_range() in <linux/kexec.h> takes
> the range as unsigned long, but its only caller, __crash_shrink_memory(),
> passes resource_size_t values from crashk_res / crashk_low_res.
> 
> arm64, powerpc and s390 provide their own crash_free_reserved_phys_range();
> all other architectures use the generic one. On 32-bit architectures
> with a 64-bit phys_addr_t among them (e.g. ARM with LPAE), a crash kernel
> region above 4GiB is then truncated to its low 32 bits when
> /sys/kernel/kexec_crash_size is shrunk: free_reserved_page() is called
> on unrelated low-memory pages, while the pages that were actually
> released from the reservation stay reserved forever.
> 
> [...]

Applied to kexec-7.5 branch of liveupdate/linux.git tree, thanks!

[1/1] kexec: use phys_addr_t in generic crash_free_reserved_phys_range()
      commit: 1d33d7e3c7866646436cb493311b5ddfd6477121

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: kexec-7.5

--
Sincerely yours,
Mike.

