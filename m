Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796277494;
	b=Ri2hwcyUyZFlxjJrxWyWGvLiThxoIGqwn8o7woZ0j7Zc3ijxGO0UvNEzma7FtDPIUrYi
	 j4eG2eCSq5p/BnsRAKLGsZzNrVK4NiUfXfSesyqhQG7p3RgcIMokRdWXWrGxDTwTql4ME
	 PjvL5sW9RBlfDpBideUtEo+7UoMKCCyTN7eqU0gVUUdaxeYWa2fHajjBapIBmZw4Nsjd+
	 PPstSqG5YXogHJsmCPZjFtLkwBmmmSoG+3G/kN99ApvmNVa1PaeBzdVUl7v0D5vzFYqH0
	 v8Gxm4yID/5fjCEAgI2pmKYlm22/6BGF5EvPva459UB4BtSEN2G8byREDg1xksAHAtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796277494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pkJiJ7A1L0ln0kwZMbxTIQ7rjaOi9gry0MVHXS8EWf8=;
	b=oNDFk09xX6ffdzyyKfK9poHuIstZJ0iF51m7mA1KsPtq8h97Ptllwt9HFbMElMQj9T7d
	 FLg7+bS4MEV4KUO69lptFO6QB4adKkaeiYdteC+7kZ+HPBA5Rd819XSiPdVvU7T39iNef
	 rWK4TaB8FLjw3UKrlsIjlbTfI6rCNCJ8MhLyecjgKOmbY4qMuftEVMrHH3YVXXx2AmDSw
	 mqwQeXcy5aHmv5BHg8nlwZKNIq5plQVcbnQfKpTamyJ2QULLG8KFb8NNAQsDULgGBnvOG
	 9oMJyqkotpaOioVkm7nn9wVncSqpBv7fp8Yyy25WHcLR0T+fdj0bWBiYET1BeABmngA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=WmDmeBTZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E6D606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 05:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4E6D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=WmDmeBTZ
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so144709805e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 21:58:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796277492; cv=none;
        d=google.com; s=arc-20260327;
        b=a2LqhHY94MQQtUq/TryfRjvvOG8RcVeyL4Uod4a+MeO5z8nOND/O7aaKq0H/uPVXzr
         xWfLCDKjzGPh/R/ohH4zb5nG7fyexFcXzDG9+Lg+9vOGjA7FKC7doCSz7s5D6dq0xKa3
         LHYV1O3fOarmPSaJNYnCU9eTmuhwEwgAH/WJRSR9yXaz4WaLABUe3K5/WkmmJO9n0/e1
         mcpFsqdEG+XW2ovoyLO3iJ6K/FbKeasJMCUXp7Z5/TixsuLKVlbXshCxyffzs5IAjc1l
         aqHvYrWWjrzQra5Jfwr04Bctq1RFZJj/dEaBaEg5nmLqGsq7+9QXqBFitEnvgKsTgJxt
         +G6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pkJiJ7A1L0ln0kwZMbxTIQ7rjaOi9gry0MVHXS8EWf8=;
        fh=7M03RayBp7YQqrluWFTgvHF+ck8nY8UjyVRVCbtr5hM=;
        b=SXfS8xbWK6DpYduuxW94Xs+js6vK8ySzyT1E3OcF5hHVc8VP0Mkq3qsR27NfSmLtDB
         sKAk2+fDaPNRe60lURBnM3bHKZDUMU0J3UqP9x+ZMUyM8o/FBdnBZSHaZ0vQ2YUYk0kf
         R4E/JYQUu1TDiB1TV8stPdajsJf1e47ivexS8zReWRuK9EhRWIIawehcqe9J6G6ytrtc
         CTtA80QfE7vzPN33n7yVvU5kXYKlS9K1mhijZssvOltFmA2Dx0Xi3W+gAAPxCqgHnzHU
         c/w9TrUuJKCmu89Tt0zS3FoSnZCPqrskcSjXOo0ixEWiyCh5IKpvJPoGwO36O9WqnLQq
         nxrg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796277492; x=1796882292; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pkJiJ7A1L0ln0kwZMbxTIQ7rjaOi9gry0MVHXS8EWf8=;
        b=WmDmeBTZmfJq2PY6GYjiNGY/MTPcJcBzq8K9cTMMG50ksvJpSfVQvNBknVd1HOi6FY
         q4eELblYfQNx//zBDvHJv0gpswkhXLjS91yaJ9E6TYSzTpBPYqSLCe3pDk7M8/cozSjA
         ciGTRu0q8rk11D7S0TbOlhCKcyVwy8enEJcoMd0lQmQP7WIep9JTTq1qhyfRxWDWkn+X
         Opb4S1W5+3dcnsFhMX0gHN+TPDv3HHEQei76vmnbpQW4YOuJfx4tPRkhLDnPn9SHCgLp
         0d1EaZb/XoEBJgjySkendghnFCPzCiVmHxMPF8Dz3w2ny9FQIooJxiHRxPfl1lFRcPbq
         ndgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796277492; x=1796882292;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pkJiJ7A1L0ln0kwZMbxTIQ7rjaOi9gry0MVHXS8EWf8=;
        b=eC4erBuioKdAvSVnCoyXoVxl+qw+8dDQNfbGarOgX7i9EzUUhhmf1sDSV4zaHcMwDV
         mnDORyJT+/hxNpBWypvIHR4K4jmy4yPmbnRYiKI2AgDa8t2NEMtjW0k5mjzwwusikvo9
         f/hDUZRU2AJj8frrPs5ffopoAy28gM40jKUQe2AsesBfmK6CA9cWbIWwj/noJvlldEzG
         G7fskVJaGBJDaKfoR5g6BkN6ScglvbJR80Jv7YmyoH3d3qJzHfumfaBceM8kasF7L+4O
         Zvq3sUZRyN0fJVgjUSfNCaCyUeJMp+7SiuFVqy0cVnCo4qgonfrnOMzY52ksTzPESewL
         yhhg==
X-Forwarded-Encrypted: i=1; AL+hErHi1IQolSxbfrppK+TiYRL0TMDJSaVKX9FJ7nFURRynkc8lyDXbq1aShUpqiHV3NdB29J66RdG75e/s/Yk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DH3U7cN/8Bwxd6XvZB5N9pp6zrjN/ZGEHLod1lEgnDkploi2V
	Pfaq/klmtYz3B4UUyXzz0+yWLzazYi9jOIDtKRXvlHOmgkSWVrzWv/jMkryZv41RoQBYUPYsq3B
	EzE2t1yMyVz0nsrqsLk/nx9AESIlHfFpgHsL41y5j6g==
X-Gm-Gg: AZFdTZffc9cVQy1AVPoR3lSmxmzrTvlF2Tmv0J9qonc45vu0lXp6cqsyhjdrZPddXVD
	DdPbMiQkjTdT2WvXIOG2sr5CCHYtBFc8NAohKT502y/UkkxNAgzfSfaGiGsXs8k4FwTcyhKmijF
	Hniqaum0FAcc3ruZe1CEYr0YnK7X002hcC6GF310BrnbXOw8J4CES+66yUd+dnIpcr8kApSh43/
	lYo7m1Y1aCl8eaPsh0HHewXPZ4SYWCiPLbCaJFjOLXBIccg1BYOimzmVFJ7Hh3r9ZFN5oRnCVsD
	7ncxU2MG0nGYUIud5N8Vyl+H93K+clA0LrnyKpBk7k15wUDiG8/AJ8yUWPGZT+r0VxYQ1KISiJf
	rticT9AAHu1TvRQ8aoAJ3uqx03vqtoRf+849MRk644c4YNX5ffoIz/zROXLxCjQAzFBNL3PNk2q
	wBL3jhgVQ5XlFHcjpxnap8bA2+1XeJEOnuFNluhpAAlq5cFvz3xZfqafs=
X-Received: by 2002:a05:600c:638e:b0:4bb:6c5e:b006 with SMTP id
 5b1f17b1804b1-4bb887e265fmr794460805e9.3.1796277492076; Wed, 02 Dec 2026
 21:58:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202114905.1357-2-zhangzhanpeng.jasper@bytedance.com>
In-Reply-To: <20261202114905.1357-2-zhangzhanpeng.jasper@bytedance.com>
From: Anup Patel <anup@brainfault.org>
Date: Thu, 3 Dec 2026 11:28:00 +0530
X-Gm-Features: Aa3M54pJRqWJrjVTbxoCeczmFxPYPZcKiXYnWTJOG45xCGpZmtpcWZ0EfNcg2O8
Message-ID: <CAAhSdy3TNzj83ENiMFzx59yvrucXQE4uAAc=QKbMbLq0DxeDQQ@mail.gmail.com>
Subject: Re: [PATCH] irqchip/riscv-imsic: Fix vector lifetime during IRQ migration
To: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 5:19=E2=80=AFPM Zhanpeng Zhang
<zhangzhanpeng.jasper@bytedance.com> wrote:
>
> When fio runs in a guest with oversubscribed vCPUs and a VFIO
> passthrough device, the host can panic on a NULL pointer dereference in
> irq_can_move_in_process_context() due to a race between IRQ-domain
> teardown and IMSIC vector move completion.
>
> Teardown can free the IRQ descriptor and release the destination vector
> while the old CPU still has a move to complete. The old CPU can then
> look up an IRQ number with no descriptor or forward a pending MSI to a
> vector that another IRQ has already taken over.
>
> Save the temporary MSI ID when setting affinity so move completion can
> use it without looking up irq_data. During teardown, validate and
> cancel the move under the old CPU's lock. Clear the retiring vectors'
> enable and pending bits before returning their IDs to the matrix.
> Clear the temporary pending bit if no other IRQ or move uses that ID.
>
> Wait for the online vector owners before returning from the IRQ-domain
> free callback. This also lets any chained handler that has read the old
> IRQ number finish dispatching it before the IRQ core can reuse the
> number. Offline CPUs finish cleanup when they come online.
>
> During CPU offlining, complete the move on the outgoing CPU before
> clearing the reverse link so pending MSIs can reach the active vector.

Clearly based on the above commit description, multiple changes
are being done in a single patch without clear explanation about
exactly why each change is required.

The commit description also does not explain the failure scenario
in detail.

Break down this patch into small incremental patches without
breaking git bisectability where commit description of each
patch clearly explaining why the is change required. The
cover-letter should clearly explain the failure scenario that
you are trying to address.

Regards,
Anup
