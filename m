Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167581;
	b=395kqclo70N9dYYJPInOoZuJsPx8Z2kkmIDJjwC1ZMznCfjPbIpC0ZqfpWKXOfpbXzCz
	 ANh/odEvsrAyl7g4vtGOpcBOKbYF3qqI5W1m8TxVPwndnJcy8sANXp0WAuG11wJ+zvVoi
	 Uz8XHJFfCnhPsBx1r8mlyNJ2KEqUVOC1aQiywWycK3w/rlf5tBxFf4Wdtiojw+PpbkRmK
	 J2v4C2Wp7hJTDfj88RNJmycahZEcujn9Q8TlpDFLnyXK7x+z7QEuKZafnKcpExWpG2JhI
	 hzVlvp3/dU0FDoJi+o5kDwxtrcpr0TyHiJtQDhI+qk2zsLcMDoR1XJXyCrB8vNjZw3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167581;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oXQNTMMLm5ruVW4/xeASk+PJ74xwTWqmccNn+4mZ43k=;
	b=vhYPvJMikawTlbHoZ5KmB5Q5deufIKwJjWk7cf/r1xFQNlInaJENJbyBp1tEKHGiQHEH
	 QVMQeIROZjgF6QrlLS3QCA1Im9zTEGsADQn4xm8Ai8Ivw1kdo9D1wcC7Lv6tf/GqQOPLj
	 xDw77IqNAfk0OfLE14tpcVzWmjLObAmowjtc4arutOVJMKGBeR9EJCelw3hw02nBBjCBd
	 pG4GQkhnyxjKQSajKiAfQ9fWEOxlNqWOYx91AkBZ3nA9VIGzSMcCas2n40CYrIyLynnVJ
	 Xq2H2JXFgcGfgL4kFJlhByNgYnO696RZT/1wW6dMNLgOQEZYrLqUu/GCCrx3sle3BjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GrE5f/dn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 656BA606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrE5f/dn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 284BC1F00898;
	Tue,  1 Dec 2026 23:26:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167580;
	bh=oXQNTMMLm5ruVW4/xeASk+PJ74xwTWqmccNn+4mZ43k=;
	h=From:To:Cc:Subject:Date;
	b=GrE5f/dnwMRJf9uZv0JcEuPEprLZ/e2xwK06DoQKqnHjOK3kwfnSSkEWrHM1s3Dea
	 85c6qAAqQZ0SkknjkvsRgw27NswRXRj6J3eZHCC6vc+NB/E1gqUcwywFi6Z78VfbB7
	 rKgnuNOhNnMug8LzteQklCwM1B9mQ8smZt/o4xC1CRApPrJIIWiHjaerN08n8GU8/G
	 fpEVhzmhVmo+heDnkJkJJnOLP54edq9N4izcSdw4SAmUt6W/H7Q/agPOj0u+AqX79m
	 Dh6HIiU4iN35ybdmYFvR6k5IheUpPEVS45j6Qwl0Hg6EZVJLol9rUIFwaotuEYDy+Z
	 aHyIdi/wmM/sA==
From: srini@kernel.org
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 0/5] misc: fastrpc: patches for v7.5
Date: Tue,  1 Dec 2026 23:25:58 +0000
Message-ID: <20261201232603.537558-1-srini@kernel.org>
X-Mailer: git-send-email 2.53.0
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

From: Srinivas Kandagatla <srini@kernel.org>

Hi Greg,

Here are few fastrpc patches for v7.5, Could you please queue these for v7.5.
The branch is based on char-misc-linus as these patches build on top of the
fastrpc fixes series already queued there.

Patches include
	- iterate compute-bank nodes manually instead of
	  of_platform_populate and move ADSP duplicate session creation
	  into the driver.
	- map the ADSP remote heap into the remoteproc IOMMU domain.
	- dt-bindings update to allow hex digits in compute-cb node
	  names and deprecate qcom,nsessions.

Thanks,
Srini

Anandu Krishnan E (1):
  misc: fastrpc: map ADSP remote heap into remoteproc IOMMU domain

Ekansh Gupta (1):
  dt-bindings: misc: qcom,fastrpc: Allow hex digits in compute-cb node
    names

Vinayak Katoch (3):
  misc: fastrpc: iterate CB nodes manually instead of
    of_platform_populate
  misc: fastrpc: move ADSP duplicate session creation to the driver
  dt-bindings: misc: qcom,fastrpc: deprecate qcom,nsessions

 .../bindings/misc/qcom,fastrpc.yaml           |   4 +-
 drivers/misc/fastrpc.c                        | 302 +++++++++++++-----
 2 files changed, 220 insertions(+), 86 deletions(-)


base-commit: 89f33682b2c34b12b3a7a549ba94a808f0c7c98d
-- 
2.53.0

