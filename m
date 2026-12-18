Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584140;
	b=ILqzrXfzPdsiIwdoMeCHJgXrCo+Or+UNEhiy5xk912EKSuGQCNqfOq4yLVeB/3OGdwib
	 OyVwYc9/B16KgL4FT4Ea7nHeh21aveE/EYqh1j0A4TQ9pv8+7wwGtv4vtB+odQa36CF2K
	 ppKTshZlOU0MIvu9c2R+tZNSKQszFyZ2NfKzhJOhTCcQahf0byYwOZTArVF5fquRwC9IL
	 ejYzz5hW8bglg/xqhZFFE/5b9dqd8p6Pxs+wTPxcOpSzOPRgX6p1pq/kZIUkuR5HiqMri
	 69Ah4ClXg3aFi6qHh+26AoBcOdNOXMhjg5aBUa9iGkWl4PWNF6DeR4/1S0nhGweFHWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZxeqF8wTEhbidbuxT4Bp5hfqlGMhZh9UjIstQAaS7Rw=;
	b=gJp6SEEaWsaX8uon9ImBtOvPjSTlgGo0tWiMFYxrEuxCByCpZZa/fgS0+MoRS6JSdK+O
	 Rh392RlJPkGX77viSOjVeH2rosHE2tm53VhNNBiTlLcnDoiRrcsNpbhBMNyicPUvYaiGO
	 goLvhixDw0FQ9yGzCueHanK0uUuhdOziXCR7EHjoMnuNZYO45yBeXQiud2sfo1/DXNeIz
	 NopSgGAyt8HtztogEKERcvK7kTkglCsoIE9HWRO2Y04ulE/hLEua12bsuIjJiUAoTBDtE
	 8pxQ1D7VmZpzPkxo0MVpEGvSZOVrm+XrV5pCnj3l3oYGj4o9vc4zCfpkq/bZBVXDL+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uDngNJPE;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4BF606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD4BF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uDngNJPE
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f52b18e736so11504765ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:55:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797584139; x=1798188939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZxeqF8wTEhbidbuxT4Bp5hfqlGMhZh9UjIstQAaS7Rw=;
        b=uDngNJPEDStTSXS8kIZoK5I02ZMgJfhGh6YabOrzlBB/9kNM8CUT9czv+MbI3B3NJo
         IBIbObXZCqFJAL73RB3h/64MlUGtXXWcXzWBB+lH9x/UITdxKKRWtArd0nZTawCeEv1k
         cqhqNFlhgCYP6XB9peMxYgmkJ+Z/0z2FhHmxEgwP52N4PkcqC+vGWRHcZUlO0koDr9r6
         4eEn278DmxXSYmp0DFM/Gp64IKcyqaGfCFLwrrS1hPV3K9zHP4ln5wa5ZET882yWDpej
         4tY8PyiZIFdYVBG1vkM64UQDOMxhU3s1OJTo1aFq/zT3v+G4CRS/KauJhbhQYBl1rqTH
         M3Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584139; x=1798188939;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZxeqF8wTEhbidbuxT4Bp5hfqlGMhZh9UjIstQAaS7Rw=;
        b=XgWnG6gN85F91V8RyRKstvKQeYME3f98+v3drUx2WCI1cPN8eq0lxyeBKYvB0L7gTW
         I0eLmeOHsc1yDR1FTBh+XKDodhI0qUbtUimGT+vxGe+qCXxzzuv9uNbVWwbU+VFrpX+B
         vqdQ77AMLo3UMZMcaFB7K5+Mx4B55MYwKpHAyjeE+z3GfQfgd4qUe2xSZzFXZlyp0lkE
         BVGSy8iacdOAdB6sev1xGb1abuOKeyM/KSPI5zPhdgQ8k0DpXegQWaH5WkUWZQfbXlTw
         umYT9h3qGucDAGHs3HrvnsOG3sW/AFumv69Tbab+FKPV62gIGYoDkYWZNLTgq/ctM+Gd
         WydA==
X-Forwarded-Encrypted: i=1; AL+hErFo9tR4R+rxjOeHuo12Q23m6dzRuvo0phRb3AaSKHeOkesHrRXqlMJtORtr+H8gXoNcXbig3QjYrupu4vc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoB5PSQgzvZ1Fbqw7gMhN4+qWHLc6lwueKvbUG7zl+J4+yqcPP
	0+ZItoi1NBczHABrZK9C93TajcrAvsbIrih5fbZdwkilkDQdT1iSqHwn
X-Gm-Gg: AZFdTZeAUbjMK8i9WA+k9Y9vHK6UKlUQi0dJBvpdufQXwDM6rVN8BTe6VG++YFdI5Hd
	jO8/yKs12qUySCMwyLxkfzZD8XCmXPnPXV3CgTmT39w6cyMu8mRdg9dnF8qWm0vRs4oTH24BFQE
	YrzxCdnF5h6EMkbb43XEprhEwtqlhQhrqBmBzgrS46n96uBlSLm+vaA5D2u0LshQiMGQmTPG/9m
	11XG63FqPhyKyTDLDNLyMuNVAvrv9io4V872UfOsYpDLwWlFNNk/JXDjrdyHxAAaAfMCeaxGeBf
	/gRUGfkRN0ubTaAj1d4juZIvUJbAhnPuXjicMJIuhLNPDC+DBoiafEPGgR1bkfvB31+SOj6yBbc
	r0fBxmdUrFr7KWrcKlQSlNc9BBgNlHQuUvCuVXY3KetEd2KcGONcnTv7ikojFUonGTIaqUndOZu
	uQ5kNsXlGpeDXnPw/pVejP3+5jPI9UnmZzcOLSAwY9xhyaeA0YEUhRvDQqVVjM1/3Qqb/QSI+fx
	Yebo0UtK/3DBy+tdiAKi15w4j1i1CScx5GPhGCIgQYZgFBzVJcC9B42L1ppTShczgM3ItcnxPxR
	3OKalbJwixL1xUT8eOn+b93rx7tZ8yV1WIFau+AlN67C5VxX0PMiDX6JCg+MyRhxlSAO+rUcVJZ
	e
X-Received: by 2002:a17:902:e88e:b0:2f5:45cf:a38c with SMTP id d9443c01a7336-2f548cc7d92mr45776945ad.42.1797584139171;
        Fri, 18 Dec 2026 00:55:39 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc9effsm92443955ad.67.2026.12.18.00.55.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:55:38 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>,
	Ben Horgan <ben.horgan@arm.com>
Cc: Ping Li <leeonion.muyu@gmail.com>,
	James Morse <james.morse@arm.com>,
	Reinette Chatre <reinette.chatre@intel.com>,
	Fenghua Yu <fenghuay@nvidia.com>,
	Gavin Shan <gshan@redhat.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 2/2] arm_mpam: Save and restore the MSC state across system sleep
Date: Fri, 18 Dec 2026 16:55:34 +0800
Message-Id: <20261218085534.3024647-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261126125607.2304487-3-ruanjinjie@huawei.com>
References: 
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

Hi Jinjie, Hi Ben,

On 26/11/2026 20:56, Jinjie Ruan wrote:
> Save the state from the driver's system sleep callbacks, which run
> while the MSC is still accessible, and restore it from the matching
> resume callbacks; hibernation runs the same pair. The cpuhp
> callbacks leave a suspended MSC alone, so the saved monitor state is
> not overwritten by a second save as the secondary CPUs go offline.

This covers exactly the case I described: the MSCs accessible from the
boot CPU cannot rely on the cpuhp callbacks to save and restore their
state across system sleep. Using the PM callbacks, together with the
pm_suspended checks to avoid the second cpuhp save/restore, looks good
to me.

The handling of monitor reads and configuration writes during system
sleep also looks appropriate. From code review, I have no objections
and the series fits my use case, so there is no need for a separate
series from me.

I don't have a suitable environment for board-level suspend/resume
testing in the near term. Once I have one, I'd be happy to run
suspend/resume stress tests and check both configuration enforcement
and monitor continuity.

Thanks for the patches, and Ben for pointing me at them.

Thanks,
Ping
