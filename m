Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795970410;
	b=eQnXvNART5mqSnZGj2e8eKKZ/xJeHwIq3OqOpoCUoDoVcYfszykUeMj04h8QeETYBs0b
	 bGAaMNk4a6Ejt6MppwvqHiL9NJ9NzsuPETY5XxPYwbNjii1wTtYdA17tqhzOcNKRIQLsx
	 J+OpUx/DpbaVnMVWvNrjTbIyd/szb20Dmnkr9J09Y3mH+YqxLiiT5XzmX8lfRTkTzigzk
	 kow2TFze6Qv1Vawrxtik1yamCO9QUzUKjbY8VOq+UPpvCsFKrEBTrncNwM2j+79i6OKs8
	 HxnMW5MDsAcIr9N+tv3vCtPgfQyjzp+ndO9jmt2/AmIbEC5u681xJ6rLN6vXAEegKMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3K5b3RiKjmie0x7HpU4UpqB/O7CyY/0daDyWYAg+uzk=;
	b=IlUYHsPQtDEW+IecESJWh4nMq+TfpA3oD/rrX0z8X8SE94N4ICI+BmVn2UfpOy2CpkG8
	 mH1oJY918PRLH91IePSRvebFz1CPdXUNk1SJIJvAyzw5aZd7PM15MlUQx45Msjnf1phIi
	 XPngxeyujdeiLA2UhhTtcFCUEGHPk+pajANmyWhT6nvwZQzkc/VQVd9Ih5EezSBdwgFtk
	 uvwUIhsxPTN0tlOUlJoWuUCUHU4AyI5EmhL0hxDWDEINC3D+f53k+4L1dr+uSqqlD3ukP
	 ONUZoUxC7/cbLSAWkIhQcdWCOnX2P38BVfxAC2knQHUx7f76bHq/MBu+OlFutkXbRHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ca6RAqMD;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AACB606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 16:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AACB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ca6RAqMD
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38699cf08dfso12831448eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 08:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795970409; x=1796575209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3K5b3RiKjmie0x7HpU4UpqB/O7CyY/0daDyWYAg+uzk=;
        b=ca6RAqMDKKMVzbHlFZ2v59aLPQ5wvldMquwzVHpE1wTMGL9yC+nszYsigbyXi3Mz8E
         abiW+FllOMNoIPwm9ZjlirkfREzVFWupTGYHCKGWtX5sJUi3cpIriCNqJ6M5uDC6wtnH
         9mAoER8h+wqVRfLYFYMZwoHshHZ4cpeF8ZWE5m7dkbN9//dliJWwS+axtLG2WOxGJZc+
         rMYm1EBHVbXO2WlhmvWGPHVlqQqLXfG1mDw1XqAp35zLaqX6ISlc+NX/h3KkrN4oDMaF
         5S4iwuZxu28hxqruQ/dTKjYnQdZ4s4ndlh5UJ/iI3Drbcvuxww+lSzQ7cYla0T/GXYJU
         XT0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970409; x=1796575209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3K5b3RiKjmie0x7HpU4UpqB/O7CyY/0daDyWYAg+uzk=;
        b=V0IWuPCrw7hJJYBmzGV4yAedXRDphO43g6dtgrmKOCrB75e8rQgQATToEgVs60mTWT
         aNmxnnyIeS1JPelv08BGjcsMHcZfmnDql0iygef5JzDVYDHYAzol5demEIxr9qmUfV08
         UbUxiFgkhdCsEfSsUeXVe/i4EdxcHkDg5J3qstNHmClngX2aKHxuk6EcaOsQkRuWzQMM
         2nlvboOh0GrgzRaqizO3sIp2daWai4aosvBvv56vyWv4TcbKVzmcPl8wWciCr/gA3J3j
         E5RzpuGxUjH40p7wJGdzpqyeWU9boHVmjiOgML/e4eLr0YuzF8LTc8t7GRbOADFkJnxw
         3jZQ==
X-Forwarded-Encrypted: i=1; AL+hErEjKFUsjLWAQcCuBDah2l2xNaNtHcz7N6zyZ0pvvv4Xmg7SdE+RhJGDT5lBwQ/wxixiGFyCaQnAtwOzuyM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Btcd4FlUGOt+V+qYoai0pl97GnnnADAYGc8ZiKDXDjRwT/+Uz
	CoDD3qAyGazjMXP/hJ4u/52moG6cLEG1EzaJIoxpLcn3Ll/MztXsn8jt
X-Gm-Gg: AZFdTZcdP6ziHFp/REeWfWny7NSeT9HP/QSD/Ln55vPCQi6hbiiFea1yPWxAPSZErbk
	gnB0HNBJ4t9vVoS6a2v5anjTZ3r4gpKfBUVFz9hCbz0DJcxdfbCIoTAYVQ/beL+7A2BurQIF6D5
	jCXGNzWLVohHEuWHnfiAptS245XVOg6IMlzzftuKOL4KEg7Rq5WfEZAI2NPy78MwkmdneXEBqfW
	vT8iB+y7FTWYuBbcJyURrY+/JLwIQ0eqJIxgNN1FYl+B0VwrCCiNvDIiAsXtFU2eyPo+KMEykz8
	x9NTqoC7aJku5peTmqW2qe5T3XgWtX6uCeOjqe0gR67YknFLMz/4S26mWDa7CYSzg2D8QNhYM6j
	RIboveqThqfimV/JJaoJ7M/OqfFyu+mZ5iNidADgv7FLvA1XlRfTydKmIvYlbE6MjiBogwB5ShB
	9vgI6m8Zf5rgykzf7Y2QJ+E38Drsbl0AN3pYOZUXygtEyJP8NGQH3xTmOgy79DylrkPJK+Gv8do
	7c3kw6Yg6sXnZ4sfpGuYWkXaAGQ5f3fJPqkWQbHmxoPiMpmDx+LptPNV3Uxa2y3mXBGVfr238iB
	dpUIocRYOoRT1SEB7DdjnqQlmwcR8fXB1veainMHpBs8ACjHikEcB447ksbqlh2m3RigBrdWMNc
	dqDmS5iEAPQGaxou3
X-Received: by 2002:a05:7300:1909:b0:383:f646:9feb with SMTP id 5a478bee46e88-3856c4b8304mr45182748eec.2.1795970408517;
        Sun, 29 Nov 2026 08:40:08 -0800 (PST)
Received: from dev ([223.181.113.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm51901718eec.17.2026.11.29.08.39.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:40:07 -0800 (PST)
From: Tanish Desai <tanishdesai37@gmail.com>
To: dwmw2@infradead.org
Cc: joro@8bytes.org,
	pbonzini@redhat.com,
	seanjc@google.com,
	thomas.lendacky@amd.com,
	ashish.kalra@amd.com,
	michael.roth@amd.com,
	nsaenz@amazon.com,
	anelkz@amazon.de,
	James.Bottomley@HansenPartnership.com,
	huibo.wang@amd.com,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kvmarm@lists.linux.dev,
	loongarch@lists.linux.dev,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	kvm-riscv@lists.infradead.org,
	x86@kernel.org,
	coconut-svsm@lists.linux.dev,
	joerg.roedel@amd.com,
	hmushi@amazon.co.uk,
	snambakam@linux.microsoft.com,
	dwmw@amazon.co.uk
Subject: Re: [PATCH 17/16] Documentation: kvm: Renumber KVM_CREATE_PLANE and restore the kvm_run label
Date: Sun, 29 Nov 2026 22:09:55 +0530
Message-ID: <20261129163955.17613-1-tanishdesai37@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261113002948.53522-1-dwmw2@infradead.org>
References: <20261113002948.53522-1-dwmw2@infradead.org>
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

David Woodhouse wrote:
> -.. _kvm_run:
> -
>  .. _KVM_CREATE_PLANE:
>  
> -4.145 KVM_CREATE_PLANE
> +4.147 KVM_CREATE_PLANE
>  ----------------------
[...]
> +.. _kvm_run:
> +
>  5. The kvm_run structure
>  ========================

I hit the same kvm_run label problem while reviewing patch 08:
with the original placement, the :ref:`kvm_run` in the
KVM_CAP_SYNC_REGS section rendered as "4.145 KVM_CREATE_PLANE".
Moving the label back above section 5 fixes it in an htmldocs
build, and 4.147 is the next free number after
4.146 KVM_SET_MEMORY_ATTRIBUTES2 in current mainline.

Reviewed-by: Tanish Desai <tanishdesai37@gmail.com>
