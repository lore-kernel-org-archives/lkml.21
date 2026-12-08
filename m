Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765423;
	b=waxQty7iGrLub4tD/rGz6X7i91T27vg7Hy3REObgh/TcAJFJ3PL+u+DEcCFGjijoDovD
	 NGqF2c0wsVEpKBz2pPJNa9hEjqHgDJtAOnzsYgJkWL0pFLNRtbZm2+8NgrZlN32p+fy+V
	 SQVvEAlm41DCPTc9nY83d3nl20ZbyDls1ci5TcH+1Mn4YFggDwvrqMQQDaOXnhz6bTscu
	 QeI9AFSReiocRF2AEP0VpxAL9j38CRTmdXcBv1+8ChMDeU5QLG90QiMY843t5X5QhFxsV
	 CogYMdXF1Ri7eMKMEiQ9oIq25vRtf0yMT2aWKsribC8jPFx1ga+S8aPMvgFxNar5L7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ScQ2l5REaSxvL+5rPadeVLIRlvXxv0Imwq89Fa/MuuI=;
	b=Hde87Bga/eJD4A2gLwgWOdVm3SQBn8r8VY6KvhwI4k4esYVMYcKJVaIoVqikuQgv9LWE
	 uUzfsZ9ljt+ZO1dsDkmOqCFhq4DyGs2ZUcvLLrdlk8vh9l1quStA50Wd25y+5B0G/EJNJ
	 XDAkrZ4zkVGckgL2A9eb5I1sJtcjOITMT9I/jVA/GLRRaPzi9AuB6z0qLXDB928XN2KRa
	 hRuscFMOWyXjNyxg5cjk6ZnaPuERdPR68hM6VKdx7ADfyGWJbFTiAqxwBWI2Fh3fAFo1j
	 feTfi7QIkuScsisd9fqG2SKEfz0XCIXfk4EyXbkqrsUCgiXHyOMniPeTrXhhSjME1SQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KzGLShQn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81E0606A33C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D81E0606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KzGLShQn
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55be673e029so14581cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:30:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796765422; cv=none;
        d=google.com; s=arc-20260327;
        b=eSE+CwhRNxrToRP3bLbD4Y4EtkvE9luqmAqaT+cBX91dlqV88mmAeYJRSm9HQz+5aZ
         S9+qk2jsVFWfLbz+TonXrVAREVqQ7GJveoXcS9jbQ/5zeWtXmoxpU2VmyNyGiHkVy7Pq
         8vxAZRoyA70iQsphIgQenGjzGM6TTbkUAkzk/2/+ajahTAZGnHpAic6UE9A85ueD53vY
         FckajKgTlREzB0Lh7bwKJY/VvV4GJSznPipwjcVKv4zjYm96Xc7fZm/YdzE6iudfKYHi
         8dnTg5ZuBy/UgzCSyfaNS+iJYP2tFF99rNm0F0IBRUo5B0VPn+IDNB877aLd90PwJ0Pa
         8kNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ScQ2l5REaSxvL+5rPadeVLIRlvXxv0Imwq89Fa/MuuI=;
        fh=RgdngKfy6N4xyeW19H8PJjTSsdEOGXO0NKSBtJm5Y9w=;
        b=iogn6A4JmMuTfFsKSssIZTkoSPLQruaf9f7ludHyAnQKGsP8dU1EbjPg7LzttgSPPR
         kdlih7D7R/YJCswQ+a/ZQ2akV1PmPIh1U00Bgehxc1PWx57nLybrL0K+43WIjRoKT/ly
         w6W2Zu1soi+PCBCWK3Tg60ZHkkmqlYsoc5gu4xyAK/4s1yfx27YCOzJ8qAm+HMEnBCyx
         WfOz5X9Rkv1jq00r+xqft8Efo6+FJqevjp7MAXfsGaRXiL9axCCoXpQ2jRe9Vis2ObSG
         yMwZ+IhdTUnXlJd8Ru4p8y7ynGVWi8keLkeQp2YNNGyT0tjKvKTxeyYsfwoZlf8oXGKC
         NUig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796765422; x=1797370222; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ScQ2l5REaSxvL+5rPadeVLIRlvXxv0Imwq89Fa/MuuI=;
        b=KzGLShQnxEz7q8z6/1NSIFKHhrqyjRNKyt+l+AGvIDgUdyy41C02HVrqYcSJ1yhxya
         LhjkwQcMX4rMjHMLZY+BFw0RTvM+vPXxAMcw607m6tY1wGxh0qs2cgNs2cdbjyWHiB3I
         mZvYaZHh9uUMDpE+Fy4ZiRFFimwGClajXj22zj/tVIXshexJCMEpUu064ubwXucFN0B2
         HGM5Ne7veTgiBVzjc4AoGXVh2kNesr6Pi14SoSunSmboG2yVk2IvFeyThsKekUpCHl9P
         PMiiEl4VQHBBnZMcB7HDd/HYxcmaioitLsB6PPbkV02lOpYPnSAzXBbcahvzfyaOmTzz
         40nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765422; x=1797370222;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ScQ2l5REaSxvL+5rPadeVLIRlvXxv0Imwq89Fa/MuuI=;
        b=XwDLN/2zJhB3UrgppyHuwO5u3K2apZPFF4HabtZbWIvIdDTLXxkNL4zoKF+5qwZFAe
         QaF8atEkxox6hePXbyuj/1N1jeBlYduS7nlndc3QC0d6N2AYtwGud6SQiEaGVc52Bk0J
         11Bh8GyEqxu8F/pY/zc+NMw29mkS5OCP37qZuFGTNPmMlJoqJPkZYfSMhNUqXUhV2veO
         MaByQAm6MhoZMEnsWX6BPz0+CQj/AtZW997/wnY4kUKgIBPNZQC4DHruDpOWUUabW4Iu
         NSN45/fvBi0N4stq3RTNKvEpALG96hCSZvo9UY/+exIkMEW+WO/c3yLJCU4OVoGV9ZF0
         rcug==
X-Forwarded-Encrypted: i=1; AL+hErHMMFJ7czzZ7LEQ49G+fof54ZA7BbMcddeT3/kQ15Jxoyuyh6sd8uD4Lc66dKA0YyQkHakJNaK3T71oz58=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pmOF3m3mWRBnjA/v0PXXMy9J82cw3aNTiuxLJmowkW6gOn9Fd
	hBBpQzYCo83Zmj8hoV4EBbJFfVcpjGPBEcby6xoIVLu7aiDSdn5fgWzDm2VkSIANkWHQhqfzDzQ
	19zwnUrE+eYNNv362wpkArG4cqo/eqI/Y1XO+kK0Q
X-Gm-Gg: AZFdTZf6bhbbUaG+tXpbQU3bG3mKit7qiOvIw33D0uzNpNgh2k+9HOh5HuUGJrVebOG
	Owst/Gnb8WFA+MOYWfhETnADQvT6BGmB5E4Y9T0a1nf0D7kuOym9FIQpvbwjECWdyFM7+TmJRE+
	bWuUK0BcwGYxIhKXdl2IL/tI9SYqY/icFF9QCr3jEEMuRc7xyLz6/K+PdvhGmr7j1/W5QO15aq/
	7XTYlCWIPUlx99xuq3ZZ/i2VeaETh8G+4m64erTY8gAlS1A5a1/egf3wVsc3RiSgrGQ9X6U82Um
	05FzymMxmmclzVpLzRZxwSDSrOBTsduVeI/dkS7i+433k/lY2gLEgdZhX53fNY9W1s9l80PG0Wn
	fbateevz/G4N7cHmSvMiCFZVctCq8kDS2XYjhU3yyMaWIkJ8WVqz2IRtq
X-Received: by 2002:a05:622a:8b02:b0:533:9731:f0f1 with SMTP id
 d75a77b69052e-55e7d40f45cmr2416261cf.10.1796765421295; Tue, 08 Dec 2026
 13:30:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208210318.1017053-1-yosry@kernel.org>
In-Reply-To: <20261208210318.1017053-1-yosry@kernel.org>
From: Andrei Vagin <avagin@google.com>
Date: Tue, 8 Dec 2026 13:30:08 -0800
X-Gm-Features: Aa3M54pwrF45o0hwo19IrVdcV8T8USc8JzlPLwOHsoodlV6P8t_4MF3nv2y8_qs
Message-ID: <CAEWA0a53npu5Y8Ga8XqHp+KEN-T6gY0o2xHkLDAO3Z4Txc=SFQ@mail.gmail.com>
Subject: Re: [PATCH] KVM: nSVM: Drop redundant clears of nmi_l1_to_l2 and soft_int_injected
To: Yosry Ahmed <yosry@kernel.org>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 1:03=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> Commit 8998e1d012f3 ("KVM: nSVM: Clear tracking of L1->L2 NMI and soft
> IRQ on nested #VMEXIT") moved clearing svm->nmi_l1_to_l2 and
> svm->soft_int_injected from nested_svm_vmrun()'s failure path into
> nested_svm_vmexit().  However, commit b709087e9e54 ("KVM: nSVM: Restrict
> mapping vmcb12 on nested VMRUN") in the same series accidentally
> re-introduced them in nested_svm_vmrun().
>
> Drop the redundant clears in nested_svm_vmrun(), as nested_svm_vmexit()
> unconditionally clears both flags before returning to L1 and nothing
> inspects them during nested_svm_vmexit().
>
> Reported-by: Andrei Vagin <avagin@google.com>

Acked-by: Andrei Vagin <avagin@google.com>

> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Thanks,
Andrei
