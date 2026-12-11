Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033522;
	b=uVAtfgKD3z0QI47MwisDfCoOL6HfcGpdsqImENbbEri/E8GUthOT2+dnysQdYzCc56lY
	 xhSu1nydTZK/eoYrg5tLDDMqnfuZESdtrPPv0SDSVxjYYwJhLonmBgNsJsDd+74+brd/9
	 0ta8O8fjruvgOhEnLscCzmcVFf5TCZ2nUncgts59BOJ18sXl9Lr6r3dK3b5TQ9p5CQXS/
	 j4G5D9PkJCwpvGRMPxrWrGsn0lW0U+bmjX+vaW1M9UtTO+55jekH1GOU2pLZzpk/B5+Tg
	 HZloCwVPatMLNLqzsyTuwm/cfUvnDfqZU9HYHufeaWz8CqRIg3G3pR7zDzwST8VOE2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=q9iD3RzPs6biy/oGlpzfrXmLTxPg0tA5ghzTPV7bFvE=;
	b=Mi8NcxqFIbO1EzKJ03Ntkp4+hQBf+oJtgcZ3sgZi4cuFrXk8EhB0GoHH2kc1+oAN/mIo
	 jqhWyR2piBuJm9vqMDf8trv/O3esVeZfY5NFx5ZIy+4bnRhg1tRBWt1pypQZFaeuEl2Sa
	 fuLFcz4S86ES0ctRXBzq+qL7bgyGR/8ovx+oNwIFcC5Vqh0VyGUhVfQxXO+3vkOoVf09R
	 W13C59QGdPzlMVU5Nnrmdb2ssMEaQ0jLG3dTDlYsnn/7MLj0kcpEHRdvmvDn4UrCRPJd3
	 rNFCduSibwXxuLH+pc3vtrXBQ0uNXhampGz+JekG/oiNx6yB3dk3E8G9FtZq1/XrOvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FBKBnr3a;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DEF3606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 23:58:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DEF3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FBKBnr3a
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cddf142187aso830272a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797033521; x=1797638321; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q9iD3RzPs6biy/oGlpzfrXmLTxPg0tA5ghzTPV7bFvE=;
        b=FBKBnr3aZe656MqJdKyB8cKOb6ycecDMlPiaegInEbBzLo3OEKZ2ko9dSxJsxW0m9+
         6zCvB2Ze5mzaqCxz/mFnxXzB+hvUc421gt9og3u+WIPxeiOGcOwie+MzjeStlbWSFRuv
         MrUAwVY1Yaj36GmEjsOHArsXBG8LFFgytrSu6aQgOhOeQHohnHGb8x8ME2TbfFfhxcDm
         Zhz2ajGw+EC9cZ4LL55TyUJZCLEgf7E07se7aP2u0c0xsoFlJ9meZQ9nrOHNJrYRSBrE
         uK9l0klfTf9zKk5X1x5vh4RpnofEtLNlzk+101SIBm0pTp95Klxdk4gUz4qEvlNrm69E
         VYFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797033521; x=1797638321;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q9iD3RzPs6biy/oGlpzfrXmLTxPg0tA5ghzTPV7bFvE=;
        b=npLa3lqUkOJG2YcRn4DHHiO6H3+6xPRdy8ZRtAElgJmczIbTkci99qCM7kMfwtP/94
         LCs0w985dVS5FjE+y1MNxH16aiyLxkk/tgeJq+3/E7eq6dl2YwrtBO5p8oomykL2xq0h
         w/mgOhMabq5SNuKF3kKyME/phvu9NlhheYQ6FqVhMKiYNrfZDQNPwlxQmaQ3KAHTRAjl
         GljbCvqAQJJn8ZYSxkb70JBXn/Q40StaB2iqBdZ5Rqnk+eyfc+cW91fxlzpxvcrxUXPr
         ip3HW8fn6taABTF03lgZQZmP42VvjleltxkH0Q/XGswoCZWQpph7acyiJPerMjypRSJR
         U7Ng==
X-Forwarded-Encrypted: i=1; AL+hErGU6G39DvU7bknTTsvFK41XxFEu3brvV0P0JpwQT8o11Flx4kSPTGjdE64uP8QQTHtqWjOKDbeVS/WkJ+Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/11k+heUl5QoDdw3cPBIP8WCJXGxfG6CL8PQvnam2BaC1tMJlT
	0lTV0w5FXSKjuQPaSwEDF+HgJlQa9ocwdRS3ngkOi1xcVlZarJxvkE81dfUEJCaA8cMDPdyFN8Z
	d61IY8HZbNzyVlnwbCICuXnXyJjnEQJQRvg==
X-Received: from pggo29-n1.prod.google.com ([2002:a05:6a02:829d:10b0:ce1:50cd:1de2])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:c883:b0:41c:2370:1961 with SMTP id adf61e73a8af0-41f32a93de3mr3940424637.75.1797033521383;
 Fri, 11 Dec 2026 15:58:41 -0800 (PST)
Date: Fri, 11 Dec 2026 23:58:40 +0000
In-Reply-To: <20261128095546.1364-1-luob87709@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261128095546.1364-1-luob87709@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211235840.991346-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] ACPI: APEI: GHES: drain per-CPU estatus irq_work
 before freeing ghes
From: Priyank Rathod <rathodpriyank@google.com>
To: Bin Luo <luob87709@gmail.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	Borislav Petkov <bp@alien8.de>, Hanjun Guo <guohanjun@huawei.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Shuai Xue <xueshuai@linux.alibaba.com>, 
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Bin,

On Sat, 28 Nov 2026 17:55:46 +0800, Bin Luo wrote:
> Convert the estatus llist and irq_work to a paired per-CPU
> ghes_estatus_work structure (all callers hold a raw_spinlock, keeping

Solid fix -- draining queued NMI/SEA/SDEI work before kfree(ghes)
closes a real teardown UAF, and scoping it per-CPU covers both x86 NMI
and arm64 SEA/SDEI cleanly (confirmed x86_64 W=1 C=2 build and arm64
initialization by inspection).

If you spin a v3, it'd be nice to refresh the stale `ghes_estatus_llist`
comment above ghes_estatus_work and maybe note the PREEMPT_RT cost of
syncing every possible CPU in `ghes_remove()`, though the lifetime fix
itself looks good to go.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
