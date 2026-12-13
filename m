Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154793;
	b=RqMYl/P1mMIsIppZgDKmE5msnanE+PsrUCtb789L71+kt08hl8DUZMtCTLhatgf3YKjX
	 WbcQKXyqoncLZmMW4/Ojd17ZXmt+SvDVs3T3D/Hz3+dn8+jjyrY5jnFujcJxDytikc3iz
	 JxwJFkJ1D1GoalWdTILW2xoDxDzjYq3FgVguUhZjAzSXXg+G9InKPcyeRJLpMjKu0bpok
	 umTd3L7ayeS1GW1HCy/ot+Dzyc084Z4akppK1N7Kd469jMUbb82Km7vipRR1lXEbBHRf4
	 K4fbn/UJE71V86b6S9/CTj5WOKHE5eiQ6Bn/vqu5rF6SwvIRZK0pFznOqOj7yjhjDvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154793;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=NPyQHBupX8210xRjK6vj4qyzYiwX2xIw0XIpUq3wT4Y=;
	b=44Ewlcm9sZA7SoIyKwhX7V2StE3rFbb1bAKCQsiZW2if2zMrLAAm+M/Jwznrsa4NsZU6
	 MIkQ+syMb8ycyB8CBD5+JEdXUzlKJZ6lvn5SdxjXuHZF3VRRowUsRAHsTljlAR8FXrc67
	 c9OBXeb2eMAjOOfItzE4TkG4N61d+HM+KIKX6ObMm7eFrKFTroi3xRoe3R4DY5aJvs8QM
	 vqn4EiG3uTa5lZo0zQEPW1BZOz3D3yYKnuAiGRKf3l7XqxVSI1E6Kqu6ZJACZwoWuFSgn
	 OLBYXa0kMC+erjnb6hVRzPTxGEtYAA8ISq4UQ8P9wP2gjHI8khPE693V2Lp2iOQpNmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFixi446;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01466606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 09:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFixi446
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC4071F01562;
	Sun, 13 Dec 2026 09:39:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154792;
	bh=NPyQHBupX8210xRjK6vj4qyzYiwX2xIw0XIpUq3wT4Y=;
	h=From:Subject:Date:To:Cc;
	b=nFixi4460+Q0+m2byue8X922SBsIh4CJTBGjb7iRVMeQOVU4SUAPqBdk/9YbvwYzP
	 S6GXAyu5vxda+9BYF2iYBWZpWJDVNlq8lCVcN3URvt98O2xNv2QOgZyQccyLBrUVED
	 5BNOf3vViWJGMRRKsb2iZeQUBBze3egl5eoMcOzm7gsrvD99R5n5KcFDKbqGdLMOXr
	 83ei5oxU3qPCfjEstzBaH99Pp3sYMFRrAhzuwG9JG+9675QT8TCgkHcaxTKZtwV65f
	 tT/zM9ouuai89z0aJMdmSPyBa+9uyqTML42buVBnyexmnej9vfnoFdCOOhle3xNz57
	 HEC9pwRAbZ36w==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Subject: [PATCH 0/2] userfaultfd: UFFDIO_MOVE fixes
Date: Sun, 13 Dec 2026 11:39:47 +0200
Message-Id: <20261213-fixes-uffd-move-v1-0-41bf8de56e45@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSw7CMAwFr1J5jQXJohVcBbHIx6FBcoLifpCq3
 p2kXc7TzNtAqEQSeHQbFFqixJwqqEsHbjTpTRh9ZdA33SutNIb4I8E5BI+cF8L+PlijzOB9sFC
 rb6FDqdHzdbLM9kNuajfNsEYIbTHJjW1izhNfmTHRCvv+B1x/4VWSAAAA
X-Change-ID: 20261212-fixes-uffd-move-697ba1a7ddfb
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
 Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.1-dev

These are fixes for two UFFDIO_MOVE bugs reported by sashiko.

The first patch stops marking moved THPs dirty, so a THP freed with
MADV_FREE stays lazyfree after the move.

The second makes UFFDIO_MOVE treat uffd-wp markers in empty PTEs as
holes, so moving a write-protected range with holes doesn't fail with
-EFAULT.

Both fall into the category of

- Doctor, it hurts when I do this
- Then don't do that

but since they fix something userspace could trigger and the fixes are
simple, I think it's worth taking them.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
Mike Rapoport (Microsoft) (2):
      userfaultfd: keep clean THPs clean in UFFDIO_MOVE
      userfaultfd: move write-protected holes like holes in UFFDIO_MOVE

 mm/huge_memory.c | 5 +++--
 mm/userfaultfd.c | 2 +-
 2 files changed, 4 insertions(+), 3 deletions(-)
---
base-commit: 1bfff9916632e78274678a161cd701e73af2957a
change-id: 20261212-fixes-uffd-move-697ba1a7ddfb

--
Sincerely yours,
Mike.

