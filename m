Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980822;
	b=3qteR9SSc0Wf4IZxce7mAGqbePvLp+kr4U//jN5CO0pFrG1AVfawUcgx5aiKqTyEIcsV
	 3KQk5lfvlyJiMbz0CPOtZ8A9KEHTjT8MoWMqOIZC7SxDrCwvQvbY7qYJXC0XqFJ7Da6JA
	 9tHgtp+fuzZXNfKkyZyS5OHZ2WQ6EQgbtQOof7KC3edswKPi1ycW96Zp2mmE/Rz3aLQHq
	 lX7s4MDiy7UoQlNKwkXpZ9SoeKku6PWuBSbbeRsT1odK1Py2iml9AWd/od0kyEqeWTlj5
	 qqkT4qGDr4EqQ5B5ZuAFZN7xqPD+vmvqb8dV6RlmTY8UesHGOZp9eWaPKRWBkixs1MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 Subject:To:Cc:MIME-Version:Content-Type:Content-Disposition:
	 User-Agent;
	bh=w4eycyPZ30q4HqzEWFGnzXIU8Gqwx6feKydkfwcJCwk=;
	b=zumi4QgN0B2l2k4Idl40Yvxt+PCKHqlDRSuHojH/PtUGqC6c5eEgJosfgDwchIp7gHNS
	 qAIp6rFVihM4hZwGrJRTxDtWUFw2Hb8jXk3mF5Ni/k1eNwBkEgHZMecQvo/RkEFFrQUgi
	 h21RclCy9Yr1fZC9zjb7cxIAOcDfgB+P2+Pwa4WnAZMUI7IEutCRO4Zlf7YONHNLLrQSF
	 bWI0F0kEbOR28qdYOyQhVSpkUBh51BVlk7j3M51Rf1kzdJUEyZWZvtrMO2JDkAAu2/EnZ
	 zmsWS6Uwuu6SfRzTh8Ry3w/uQyKtDGNLCbQ/lTpqMj3C2ob6U1majATVdQj12H7dl3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="DIvjPf/S";
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CC1E606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CC1E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=DIvjPf/S
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67990a45e02so9812748d50.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:33:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795980821; x=1796585621; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=w4eycyPZ30q4HqzEWFGnzXIU8Gqwx6feKydkfwcJCwk=;
        b=DIvjPf/SYy5gZ4hUDU80gmbmGwOz/lhqs+w6voB86OKp3vi1CgX/Sv/CWB5YhPS41T
         oFCQjVbD5fTj0RbFbKOzG7pwL0E3PLztIOZ0DuD/Hqwt2JfCsUIkiD0f2SdkjK2gfQSm
         hANAc+9IMy1JJu9Spx1cyPq5JINyhh1dM4QZ4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980821; x=1796585621;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=w4eycyPZ30q4HqzEWFGnzXIU8Gqwx6feKydkfwcJCwk=;
        b=yr7DIf0a1eGcheXDQqKr6PeqhvoG+7wU7VO12ksp9CxD8nPIFUhiIPdSsjMGFqoKxG
         uU0H3vkvij5jfGuliRPgP0BMxAPqBXtpqq4MP6ehL0fl3FhNZRgYs6iTi37oTG7v+N3c
         VMGSbNwhTG8FVPiUY7vgCbcUURWoBpO4phVKk/Z0DyNeDlkeS4KE3eFxlUyRJhEjj+jJ
         Wtg3gR0tC1IVd724RgKz2hyiHTgu9i6w3i6bthj/G1lx8v/70t5X6KWn2xmo9Tiz1MYk
         teqqkPjtdOyhcDI7ic33keo6roq5os4XGvyd7xaLIoqkxWagIjHXAaabNP98mVmR/Ww+
         6Z0A==
X-Gm-Message-State: APuU4Z/+m10nW2YInXx69Avl0iOmPNlV5KiKKm9K0LIAdt6cXtJTTpWS
	eXKsJZzrMvyfY4hUkAjUH2daAHg5nzxQ+SF2gIA5JvLlxzJVt2M06FQSygxQXra/PJiOU+tcYIH
	m5k8ImrEM8rIzmq66Ew==
X-Gm-Gg: AZFdTZfRPiiHwqEO7ircEtDqu92f4yZ7lN6Zm/yuSy+/gjWGnVcgdnJoxRglhB6AQA5
	A/DOXCCQqJ2H5VvsYFq4uXpjtpZI4aqavq43ftxdDYjSdsTDATfTVeGdy1zZiaJ/o+hNaYUkLcy
	qOC5CdiZneBVYA9gMQyggjAmFmbTDbHmOw737N0XF6ucPAZtUoBEcldzjDrSjWEH/QP/LuBS0Bv
	BWweB0qKt0GJfqSnlgbpzPFB8ch6ehaVExkgK6qqguwCYsRI2zSfzjD85A8JyCayBuJ68En2NSO
	xoOaCrQE4RhYzNH043HOpL7H3PZb+z/95lgWaIyS/pYqU9r89w+vZXr5tOiDq/SfmV9XTyp1d40
	nIYvzQ4nj6aXAsILBXVsMLQpUFvcW2hZm5wiA4X9QJMpyyjo4BdRB6VnDKTtPMaXBzzTqLvo+hV
	vS9s9hf6scS3WPk6so7ribedJmYokkP0RYP0lWAXb8kdBXnN5eU6sl33IIhkLPcQsVXVag1ax0Q
	z6Wn6f9VQfQpv8yvWWeOSV/qLMg3CgCs33Chw43DS/iFyKx9oCEx0U9FxLxxtbpWDN2NzGu/uzv
	z5Y2YKPqUunD125bVKnDuxqgC9OMEK5JlIrsTWknskYK438iJB2qezVHBctHhLC/lzIwwXRTLX+
	naJ4KLw05iiI4J58bDv0/8a8CBOLTfiPbdGgAcGKS7/Q1bZrQ5ueaahqeLtMhIuG9csgSDaKMnK
	Q0X2Yzd1gcznvcDF4qjDWAQnUS98rJlnhMFtPWThY53bKP68vXekeVl3EHeG+CoTysADiB+Gw6d
	Xo0yXnRED19jgH2EPAMsi26UlhBXYVJXUebZvqEVeTX
X-Received: by 2002:a05:690e:47a0:20b0:671:70d2:5284 with SMTP id 956f58d0204a3-67df4463f33mr10546082d50.71.1795980821261;
        Sun, 29 Nov 2026 11:33:41 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33e01e1sm14145006d50.23.2026.11.29.11.33.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:33:40 -0800 (PST)
Date: Sun, 29 Nov 2026 11:33:39 -0800
Message-ID: <cover.1795963468.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/2] comedi: honour VMA protections in comedi_mmap()
To: Ian Abbott <abbotti@mev.co.uk>,
    H Hartley Sweeten <hsweeten@visionengravers.com>
Cc: linux-kernel@vger.kernel.org,
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

comedi_mmap() maps buffers that weren't allocated for DMA with
PAGE_SHARED, so the pages are writable no matter how they were mapped.
That means anyone who can open a comedi device read-only can map its
buffer with PROT_READ and overwrite the samples in it.

Patch 1 fixes that by passing vma->vm_page_prot to remap_pfn_range(),
as the DMA path already does through dma_mmap_coherent().

Patch 2 rejects MAP_PRIVATE mappings, which comedi_mmap() can't set up
properly anyway: a mapping of more than one page already fails with
-EINVAL, and a single page one ends up with a vm_pgoff that
comedi_vm_access() can't use.

Chris Down (2):
  comedi: Prevent writes to the buffer through read-only mappings
  comedi: Reject MAP_PRIVATE mappings of the buffer

 drivers/comedi/comedi_fops.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)


base-commit: 89f33682b2c34b12b3a7a549ba94a808f0c7c98d
-- 
2.56.1

