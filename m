Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232352;
	b=X8UovNKWx+IEGiNpN/8bSxAHUZo6vtbl2Ck1iMxt5DXibMGxZHlC5t1BJtEkH+4DfM1P
	 8NqBWpT6TdvBHvP/pj9yhO3nWLHXkmRr7fupEdZencFEC044IaIFHAzXR5si8xBWejR4P
	 ybnjU+74mu6fOpAOkyXUUqBqSVz5VQXXTme/wzHSDOillXwhUvFHXHqm1/KUeeBk/Pzs2
	 +0PnNR2b1jRdgh/8zNXaMCKThsJVko5lAJyIFbVhcNqKf0rI8dw5Eub/OXgtcbuHABpaE
	 RHLbeoYBOAPAVhv0zTfG9tn5pdb+fWkqTvLrOaIzDxR6L0p+5qnjxW6+dSJh6dPIBZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=QhY7E8+gQm2aD6vnhAdsC/xFU+dJeLiKWSs6pFYuct4=;
	b=xT/f3HFtyqHjGHypEhevcWR1Gb4b2FjpwhBsMnoKEZ4yNGqB+dnqSdV0Rin8pmVXeEV2
	 G0Lno3wYjHvn6ZPkJcm1B99i4lS2VdCwpQ6mo9GegbhGBg4TCHF9hyOcDg0h5ecBzxxYR
	 uW3rsotXs3NTPv02HBSn/N62SgSKJlz0nct041DNWr88OZWx9UQPypmrnxcHkUAEPCpHA
	 1doFDjItoJGKUnJY0TK6C+c4+3qyn6GKJP1dn/hcYIrKLQHWYhFZJ+spDl3gu4+D7gwC4
	 LBTt+Ovl7jAXvP7VcxDL6IGRDC+7ZsRF5tQyCtOlXeKQBXHjjJemQWBYNCJ0SETM9Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wayneyan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nCgizojv;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B881606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B881606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wayneyan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nCgizojv
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce131c6d29dso3125374a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797232351; x=1797837151; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QhY7E8+gQm2aD6vnhAdsC/xFU+dJeLiKWSs6pFYuct4=;
        b=nCgizojvo3NQ0fi5Ji4J998Od8/UQdCRHASq8V4RBYDjCuEa7mJQUWg83IFDSZndst
         f9ozANiAoABC3F0biL2jy+dD5ehLlae/CzyRJRIVnDJ/IEYtWsHvu1Z/k6ksuitJtGBh
         LlU97PFmbUrD4+D7GKCzzRctcVRsat/3KCk45FJj6MpVbpN87Jz9mjI1vChPfTqO1CSB
         nokbZKS84ExKxLO4gluO4JEeX96b8tHOiNRzdTyWmYRHKEdt5OwQgG5bF7F4s6lwtybc
         WbT6nmcineVmsaZ+kKTODiA8v1bZHBpHjHUGVisYCZgvHw1sLocaZ3AGDNfAQ2DtZ8Mi
         M+Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232351; x=1797837151;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QhY7E8+gQm2aD6vnhAdsC/xFU+dJeLiKWSs6pFYuct4=;
        b=g7CK9AUl/B51GdW095oz7KbAg1fjTTCO6Ch3QBPBL/oXc8t2ekfj90+XhlwPIZ/q63
         IOBByNSRtmpLlDv9G7pMPIzuWX5Xo3TL0jzj55f0YCf6If4rhTIHn6pcoJ7RJJDwC2ty
         ZDrFk/TPcCe9RgIqr45Rz00/n82ILIzGDEnpxN4ZcfpARIhI50qxJAQnHdvcJvRbsCl3
         dnCSlH8+Kn5bz82Bos1mQWuS8Nhgjo1pUHtRZ8ZBfJqn5GDNKproZIQCOXPKVsn+ZEvi
         fiKqIdQ2YJ1hBcqew9p3QI/Vchw4NCPiAU0+k+Pr0pQNAg/+0wTv/vqqFaKhdMjLKehv
         nWvg==
X-Forwarded-Encrypted: i=1; AL+hErGTVOLC+mz97TQ2iHylzgNFfYw4nTH0dIfRDirugSEKLv2SjzazX0RSO8/gkqHFjpnlMYcP22vGWF9Vu6s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zUNvtPp1OfAnxp85qN9mxDpM0zre4ilAYxcSQj6HQ3Hq39ssr
	dBN/GKla/4b0MgEQgm1+Ri7SuKltn56ZRhhrtS7LZtXdmf5/XCdEQnlMn6EWdgahdmQ48kzhXVO
	0KOFMO5hTeQtfYA==
X-Received: from pgby5-n2.prod.google.com ([2002:a05:6a02:6505:20b0:ce1:6563:5881])
 (user=wayneyan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:4305:b0:414:2f28:b381 with SMTP id adf61e73a8af0-422f3531eb9mr5317290637.12.1797232350816;
 Sun, 13 Dec 2026 23:12:30 -0800 (PST)
Date: Mon, 14 Dec 2026 15:12:28 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214071228.2916330-1-wayneyan@google.com>
Subject: [RFC] Interest in an MMIO extension for LKMM?
From: Wayne Yan <wayneyan@google.com>
To: Alan Stern <stern@rowland.harvard.edu>, Andrea Parri <parri.andrea@gmail.com>, 
	Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Boqun Feng <boqun.feng@gmail.com>, Nicholas Piggin <npiggin@gmail.com>, 
	David Howells <dhowells@redhat.com>, Jade Alglave <j.alglave@ucl.ac.uk>, 
	Luc Maranget <luc.maranget@inria.fr>, "Paul E . McKenney" <paulmck@kernel.org>
Cc: Akira Yokosawa <akiyks@gmail.com>, Daniel Lustig <dlustig@nvidia.com>, 
	Joel Fernandes <joelagnelf@nvidia.com>, lkmm@lists.linux.dev, linux-arch@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Mars Cheng <marscheng@google.com>, 
	Kuan-Wei Chiu <visitorckw@google.com>, Wayne Yan <wayneyan@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi all,

We have been prototyping an MMIO extension for LKMM covering the
portable CPU-side ordering guarantees for readX()/writeX(), relaxed
variants, and IO barriers documented in
Documentation/memory-barriers.txt and
Documentation/driver-api/device-io.rst.

Following Alan's suggestion from an earlier thread, the MMIO rules
live in a separate mmio.cat / mmio.bell included at the start of
linux-kernel.cat. However, we still have to modify the original model
to scope SMP barriers and RCU to RAM operations, as well as to
incorporate the additional ordering guarantees into hb and
propagation.

The main simplification currently is that all MMIO locations in a
litmus test are treated as belonging to a single peripheral.

Before preparing an RFC patch series, we wanted to check:

1. Would LKMM be interested in incorporating an extension like this?
2. If so, are there specific criteria or prerequisites you would want
   to see met?

Thanks,
Wayne
