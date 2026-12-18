Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616583;
	b=x/mvyHk6SlJ1jAO9x0L6pFWt/sdKunNjSwOG3ZxaRfP4VDoGyiV8Vqk+BBcx+zIl/3B1
	 ia1J+Lj27Nh/oP/eicxkfxZoXG1dh4HInKs/W/z/7fhROuvwRW6yiVR+aZQbLrhl7hpXM
	 WhD0j2R85fxdpUGy4LHi35TyY7pLN6Wczb5yF/k15GXEwAXPoAyk+S0W4ozDxUeYgScI+
	 idb21ABAPpYeJ4DLYcLZEl1j9hnvT4mH9tJGPow4qgP5FURCLj6mKpDsmNvvMmKuRXzjB
	 XMTilKA4O5rv0ZNF5/O+JnBmtPis6mav2XbGxvjq/t/zL/HzeQqbWQrSYGY/CH9zRoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qeRJgJLJAW5sf7hDp/PBP1zZe+cMrWVgHD7wrbe2HoY=;
	b=OsQYIhHVNKXH7R47wDlIUeSeLnZw7z+mshZlH+db94KWuOMbjUVCf20Kb3Xr77rDS07i
	 zXvGJwFMyf2C7cru7DwnI+8xNNi/dlVlNArKDqZblEGSO5Vtb9/6KE6ld9tUT0KkP1ogb
	 91/QEpQZ6wqgIpJswTbNxjUQc8Sbs/OBo/cCBh93Rv/o5zSjipzYTtXyQPXfd3JMeDeXr
	 v3uQBLNRs3YOGhsxqMn7slaQO9GTR56aO3HdsC6F8x7tnwEiTUJW7UDfp7SwEvOKrwGZZ
	 WQaAF7SQu5x42hlxyUgrg4tvZ+vsj1cTjgqUcAawlnKgf4KDJWSyqKfVWofIRKv1Pdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MpWtxqk9;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD841606A336
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD841606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MpWtxqk9
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so2649349a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797616582; x=1798221382; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qeRJgJLJAW5sf7hDp/PBP1zZe+cMrWVgHD7wrbe2HoY=;
        b=MpWtxqk9yUd+vOo6TOR/p1OMa7XFAO3rFHyLNQV2wanAy+x+4RFHiJ2HkcAI54GRo+
         L2NR/+8GGFFiAjbJkWhVcgGGoW8SvyOgPnNIWX06emtYIvbqFS3YITA24F0BoMyTAjiC
         NTNHnG3Ym/SwZHogKJM1fPl0nP/DYLq2R366dkLC3Oe+U+r7VvlQg4uMwp+NXsROkf1l
         WTcG/VvqhxrniG2LJ2F3wqIkj2EQaZJXrhsy/P2UEVXV8CG+SI1uOEjabaNJIsfHJZAx
         bqJRNeqH4IVp/ZZzH7xrGR5UXw+Tywz6rzazCnw64p+iGNhAefWzIhQxPcVMevwpZKfp
         0RTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616582; x=1798221382;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qeRJgJLJAW5sf7hDp/PBP1zZe+cMrWVgHD7wrbe2HoY=;
        b=ORZGGTSxfNTynWfiPdRVBe6IwI8ratRrq/qEhOcSnlfGc27kz6dI8gNjHz9+RA+E0a
         5IPN9u1jPNyLGNEnm6VgbRg2NbwM7p9HWmFTJheUcwUrsFzMsq/BAJJzbvLtB0Acqc+C
         X2VsRpZ6sAtO7LdY0WpZw7GfkGP+cvyeq/qO1cUOuRpQ2B04uPYodyFigQn8+WLN9xcc
         jfyctJPTlOgwrcTYo10ESLpeoQhIeuNQJSoZRlKw1ZAbPxFsFSyacNa6am5dNsIjhX4X
         /q/YLSbtvoeEKdviSkHxXTw4ZUzOcbYskL4BRsvYQsabXXyMWUTIXGGFMTqpa8+S/WLB
         00PQ==
X-Forwarded-Encrypted: i=1; AL+hErEs4h2wjGrC6RUoSdiarkdGPtJXTl06kqFu1JIqZgwbsAoi8rM9olke4RUaR2ztrjAQpoumekJxMaKxqzE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmABMGFS28IGvedr1WIE2N5JrPXUt6+GnlWv5lEjubQHMIhm1Q
	VCNkXrcS3Kpv48pv2kUXM/Q8l8UGvcglHwZ/1YgqqbYjGgxwom4tiucvljvjfbAbwabV8a5MhFO
	UR3qP5Di0Wj+OS4JoPHN7e6x0hMGNgLEWuA==
X-Received: from pjrm2.prod.google.com ([2002:a17:90a:b782:b0:3b4:ba3:17ee])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2e49:b0:3b0:9e2c:9b57 with SMTP id 98e67ed59e1d1-3b96fe685c8mr5500058a91.4.1797616581950;
 Fri, 18 Dec 2026 09:56:21 -0800 (PST)
Date: Fri, 18 Dec 2026 17:56:19 +0000
In-Reply-To: <20261214082233.52744-1-zhugl3@xiaopeng.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211101646.1859696-1-zhugl3@xiaopeng.com> <20261214082233.52744-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218175620.1886170-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] efi: fdtparams: reject a DT parameter with an
 unexpected length
From: Priyank Rathod <rathodpriyank@google.com>
To: Guanglei Zhu <zhugl3@xiaopeng.com>, Liu Weibin <liuwb@xiaopeng.com>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-efi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Guanglei and Weibin,

On Mon, 14 Dec 2026 16:22:33 +0800, Guanglei Zhu wrote:
> From: Liu Weibin <liuwb@xiaopeng.com>
>
> Refuse a property whose length is neither of the two, and report it once:
> the caller only says that a property is missing when it really is.

Looks good to me =E2=80=94 closes the OOB read for truncated/short DT
properties while keeping 4- and 8-byte encodings intact across /chosen
and /hypervisor/uefi, and v2 cleans up the misleading "Can't find
property" message.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
