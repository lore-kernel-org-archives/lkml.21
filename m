Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464550;
	b=AGQhnZTfzCVkUb0TKXIcvuuABLJH5/X+hEh7HDjiu3PY0hwhZwsxlDO1gBhoOWUW4NRZ
	 3mrfGZSfiSrLafKTXlue0K3pi38f+lEib776js7NXlXLsmv2cDSHvrwze/Ie1yOmXi631
	 HW81Blq3ZbuB/tC6Op07pvsRlP13lawCck0bFpHof9AWev9NlF18NIHrpQJY9n9u9z+YH
	 8E+L6URRV4nt10pCSV/JcO/aq8WlJpsUy6mIwkix3c2sMaButjMJE4Cduv+2TvIAEA/YA
	 yVhafkB5U3JQgBnSWE+a6pzUFvoYEgHYc4JQAr9td9DvSkAavCGka1T/MalbuP9+Hgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464550;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XI/0YnGhGWqy4rdxcBcwXu0A5O1lzaNjLeEP4ypFc6o=;
	b=LQBuw7rwYB0E6NVmo5+3uh7YQFzdIuW3JEg73v9cTi2GERLWVWd5TNn7VnUsaD+fyggs
	 3XJp/UqL0QMdO3IvXWu8h7VcDEKOadiV8TBkszNqNI9QdC3iJ94u52kx/Hc4/kpTAvUWi
	 sgP+fTXKmMf2nngpzGxxASBhs+aKrM7x/AOiFQtDNUZrsE3IMTBc2fsLOpwBaxcXIrmRz
	 Yp3LvgTrp1S6BhaFjHh1PqInvvgMiPnIvymCpyDCpschA5iTgZ9wE0xFasPZPguZk314G
	 DapP70mxL4tTrUugE+Nr5yzh4HM4JhG4TQ9k/X1P8AmoGpdxrQsmPwI7gz8ZV4qGjfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DrxcUtRh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49643606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:42:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DrxcUtRh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFEA01F00936;
	Wed, 16 Dec 2026 23:42:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797464549;
	bh=XI/0YnGhGWqy4rdxcBcwXu0A5O1lzaNjLeEP4ypFc6o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DrxcUtRhsH/IDF6Lrt7jPD7/5uHdm26Y/oWz/bdNyawJLIABjRbMQtmJOGlprsIH6
	 420Eyf3/kWdCvTjCJ1qMLyFg/VwgDoUcvVp+36IFUqFQGmlj/DnZ1zVvIdX7CWkCgw
	 iJcZ1D87aNf2qgiChwHLDXed5KyVdsDKlTOrjBF7hkNsSre2JalULuuZ3iTXd54R8V
	 z7vsIlgwIizycljkOqB38ahN9GMwCgvmwqImpqKbe+lutbiL1gVCJ6A2kDSQZY1Gf8
	 HF0w0rHb8i0DIDMd+WzZEfLirUxLqTDINau//sac+3TRlJ2tAaOOupDWnii13acpRO
	 vF4a96TI/+7cw==
From: Danilo Krummrich <dakr@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Andy Whitcroft <apw@canonical.com>,
	Joe Perches <joe@perches.com>,
	Kees Cook <kees@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] checkpatch: Recognize __must_init as a type attribute
Date: Thu, 17 Dec 2026 00:42:25 +0100
Message-ID: <20261216234225.3868999-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206172104.3907535-1-irogers@google.com>
References: <20261206172104.3907535-1-irogers@google.com>
X-Patch-Reply: applied
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun,  6 Dec 2026 09:21:04 -0800, Ian Rogers wrote:
> [PATCH] checkpatch: Recognize __must_init as a type attribute

Applied, thanks!

  Branch: driver-core-testing
  Tree:   git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git

[1/1] checkpatch: Recognize __must_init as a type attribute
      commit: 4a5312eee1d5

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is in the driver-core-testing branch and will be promoted to
driver-core-next after validation.
