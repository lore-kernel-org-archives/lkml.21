Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506872;
	b=5OjCdiZ2Na5zgyM1BcKB3E3Y6em5x0Yjg05s9nbPRCKCmDmJhorHMg56IjpQeLTIUufV
	 HONyk6P07lmoa6az5JrM0J+0j38mKcGLF9kJjgWErbNwQmhDypeqF+erQVHuNf8rZxoAk
	 ykZsHFw4J+zhZEzpKez7HNgL9OObQu20VOODnbWCOMuMOtXLqXFC9wcMVFgiczD3unFaI
	 HQsSzmvZUocKhF76al4W2a63ooQGZvrROvq9cZbLRjJrQ4pFFFYEeT8BC5IDOCHtIOCsW
	 2ZkfaeWyaxCWJD8Jbd3UKcRJQbQ9IHLl1iXr5jWkDxkJCAZi9hB16GuCpD3OC4PYEeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+Vgr4iJ+y/iDZ5tm7gfSeFpoqQW/hhbOxPeJGOtLzgk=;
	b=wPvz3+nSlo1aeB6shOXB41+H1RgcJgFdTkGyBMHZywRhoc8aNNHgxbwb8k/0Owx4Ggg6
	 WWUk3QjnQRKKHGmK6rOIUk+4laUgYb3hZIT+tqOtebyqxCLTZMK0C3XphRzbiWB6ykmgT
	 XnBBKyBjsjsjAOoJ1P06ibfmirl51IjvI7MLxB9hlEiKxcpu96ciHrL/iGL9gMYLQGyt6
	 1PSNYviXE3YzswxAy27vajDH2xy6/gQITeT1gctHuMqawV1AePKweeGcPG3x3Wy0HZXJn
	 246DT2NjYMHkvu1QHZZcL0g3OVMXtF9Gaczj8eIxhQm16QlDMVtajyc3cd3qgKo0YxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VFo1RAM1;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FEB7606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:14:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FEB7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VFo1RAM1
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bc1569e8fbso3326078a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:14:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798506872; x=1799111672; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Vgr4iJ+y/iDZ5tm7gfSeFpoqQW/hhbOxPeJGOtLzgk=;
        b=VFo1RAM19u1DzTsflHaQSfDo+PmOcCV0Sp2QxQtj1eBPNE2rmlbz/CvAoexQRGuwzo
         2BxNWxpmbXxqvolIcmFFOzvuqjanJr5KpB1zTfT9HDi81F06pS+MH/Bel6bQI5rOgNsH
         ipsU+J1tBt+Im9lcp3+iStzPQkHN4VFam4Y8kTcNE0Dv7UGXH2W30zaIeb48vcYnpUsv
         KuuSSYYs1DQ/UNbN8x5zR9OXH269FvxbMwiJB9UpNlUMz9dIiDgwOwNF/gARrB3gJ1KX
         ljJAaFcfjUePXyv10rZRATEst77xge9w08kr04YsVAYCqiXh6srXqRvPWfYEGO4uAwFV
         St7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506872; x=1799111672;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Vgr4iJ+y/iDZ5tm7gfSeFpoqQW/hhbOxPeJGOtLzgk=;
        b=rgJ+giQzrriBLUs5aGJmOnZR9mIB5VWVmhS2cPe87QGt36E1g7N7gpqa3gWmxmXsCN
         fc8F2moQNzDkRYjOOdqklkFxtf0BWnkgida9Ndt4kgK7Ed+jsQLukxINW3dT61GC36tI
         /jP7Ood7vhCdQa7jHybf9NoVANbg5zEm6wDaxLGWiFMv7epX6sUUJGKEATdd+scbruTu
         dGyq7gdtSTl0IoCTDTWWLcK9a7GEmDKcrmk4VZcphKSwtDQYZVwJUKGEe4jNf9pq6GFf
         D+hlRjui3Wsfafb1rZkYlhqJbqMn4TaZkSq8PL/BnzjW8XcCTN9qt0UZ8irn1Qu/VKp7
         K0YQ==
X-Forwarded-Encrypted: i=1; AL+hErHv8QvkWIriGWRBdDYkPA9QwGK4lhRulicaZGZwfn6bj6B00rYZOZWm8m1qHe2CoQ7H+WPppN4m5s1GHzA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFYVLCxfXgGdHvcUFd0aP/if5FeMeGOQx02x9ll+kgEgNxJIRZ
	nBzzF5Y694bGHrxysGHciV5NUnf+r+XnSoHjoKe6SJ2ul2LfLuCehACQHg8P5tvZ6wg4a43hEcb
	hPuLIFptod/6VTeCV0uUS19iaAVyVIdYawQ==
X-Received: from pjbch17.prod.google.com ([2002:a17:90a:f411:b0:3bb:74fc:5527])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2ccd:b0:3bb:aacb:d5d0 with SMTP id 98e67ed59e1d1-3bbbb487c57mr14227671a91.17.1798506871639;
 Mon, 28 Dec 2026 17:14:31 -0800 (PST)
Date: Tue, 29 Dec 2026 01:14:31 +0000
In-Reply-To: <4ace4090-4cde-5651-d85e-98f374aaf93c@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217221320.2220719-1-rathodpriyank@google.com>
 <b59395c4-855c-8527-91b1-547d1e790334@linux.intel.com> <20261223195744.2722427-1-rathodpriyank@google.com>
 <4ace4090-4cde-5651-d85e-98f374aaf93c@linux.intel.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229011431.249330-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI: Keep first-pass assignments when only optional
 resources fail
From: Priyank Rathod <rathodpriyank@google.com>
To: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ilpo,

> But since it the first step already worked, all you need is sorting the
> add_list/realloc_head by alignment while adding entries there should
> help (with this series)? That might be enough to cover your case and
> hopefully it won't trigger some regression (hard to predict if changing
> order of allocations is enough to get some setup to break).

Right -- on top of your Dec 9 series, alignment-sorting realloc_head
would stop reassign_resources_sorted() from repacking the optional VF
BARs in LIFO order.

That said, keeping the pass-1 assignments via the
!pci_required_resource_failed() early-exit path (removing head's
entries from realloc_head) should also cover it without changing
allocation order when a real fallthrough happens -- though your Dec 9
series and pending assign_resources_sorted() rework handle it much more
cleanly overall.

> Definitely put them on top of my series because my approach has much
> cleaner restore. I'm not entirely sure what remains because the patch was
> a mixture of things so I had to trouble in distangling what belongs to
> which part of the change so I cannot say for sure how the other changes
> turn out.

Sounds good -- I'll rebase onto your Dec 9 series, drop the save_head
restore part, and split out only the remaining minimal piece cleanly.
Once you push your pending rework to git.kernel.org in January, I'll be
happy to test my SR-IOV + Expansion ROM repro against it too.

Thanks,
Priyank
