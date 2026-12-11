Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979888;
	b=vXX89v0zGQgBWU66APEHXRjkqNVoCEn4cnDIVzi3uzP1ixtTiGV+Kxo97GXRappqugy5
	 LQD0+bDv9zJKxmgxJNyzyBs8CJw9YB8wDvxE6Vwc7A4/vcspHAkWqXGkURkY1GV0Gi/Ri
	 AKrSgx+Hk6uwxqcqYEqFuvpl9egcYpURF3oFd7hktvi6sRrsigorgJk0t9de8u6k4wXMO
	 MJW6tBxbynVRA8gxyI7WSa0BVXf//M6BPwgukKMC47a6JRDrA4Wu/BeMIexa3b2T1W/ZY
	 3RuYzKu2Gyx594gsxX5Rcp5LbnzT+VRW9PQzwidneNmL+OcO3hJG9zutMk4rWYOvnGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5nqRD22+M9tB2QmwHQbd87Rwzm+mZygLkUi2zWiPlQw=;
	b=Xso7lQ/HmL4OUwAlEy2YappldDHml+LDwO1QdR75M3a4XE9BXHDviswyGgv8A69yTkuA
	 xjQp2NT3RE7Z0RWaidAUOOr0QGV3VlUj9vE4X3cs9cXAZ86/h4AaJygjKEnsb4PTb88dd
	 IFgbQ0J4Kd51MCnaTyHZAl0msfmQbbV4/lAFOK2gRd2lMG/169IQfVrafDuwLyD7Drsx4
	 p6NSpMaUadHF3T26IFfWyiSCn7JBjK2Bf2P/0B7uCBFl/pdZup1khijCPDgERWDh1chtk
	 +X67Py0kP+VaDHhRSC1YXv7xDs+cHxhwecE4hXVvAgCPmObyY8IxnY8L2SU3KXaBIQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FJuKYGqF;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F70B606A68A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F70B606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FJuKYGqF
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so5726385e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979887; x=1797584687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5nqRD22+M9tB2QmwHQbd87Rwzm+mZygLkUi2zWiPlQw=;
        b=FJuKYGqFONjdoGawpofWUS2Nh0+u9KY11ntTD2nkISujL6RIseDlJdlKid5a1hB82x
         47OT8KnTGfNbir4zGzWSW1MGeUHzmWOOoEylA6j5rA/hZCv6jAz/c6o4O2/Wke54g1UX
         HTlBCpwcEyFabPoRjt9VFCh3LJqh7H7mXIiA3SZi87sxXqcIMaQthvsFio82Cwr7ZJDL
         CeSSff2gfpCSc/AcHw+r48Efakj5fozWylAXblpOEA+JcRWQg0rNkjOCsJPYk5gum3cZ
         bpVZfYDULuADOjYPE4GIs5znvUj+Cb0u7rB0HNUWf2lqrHutVlDz4M2qC2krzbX9VPJR
         aYeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979887; x=1797584687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5nqRD22+M9tB2QmwHQbd87Rwzm+mZygLkUi2zWiPlQw=;
        b=T7WVD8j+DamOyOB8nTGiSSgjxpjRIcfLCt0TELVpSodNcP6pnv1y7in3oQn+H+drSo
         rd9hPOHrsET5qTOpXHhmmZvTnEa2EhuB/NqJVSZQIYLouDoq3819xaNdwT0fk7TS9XLA
         rbq+gZsLUJ3f6DSb2FeGLg2HpheW9CWduOKYnW8THFjGquLgU01WZd0vMOJ99NU0DOIf
         bSQMm/oSFKAy2DsvaK60ZOl6P6T2Q5OT4gVZUD24CZoL/d26+0/HF4BqZS636t5QfeW9
         NwZK/v+3hilIPCiK1GfMYp46AEzt588t5H9hcSbZpPdM9HX2ZOthoYU34ejS81leosmu
         j8tQ==
X-Forwarded-Encrypted: i=1; AL+hErGxVCeDA1qSABbZQtpLvPQjnHEtRHLGH8pvn9rvXaI8/MhNfylcHNO2hrpcWz/6d1oBATpvJZrjTt4cAL0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7Z2jH2UPLmji1142eq0YVeShO13267wjEVskfXdFIH2XGT8YT
	iOzKmNbNFzLmBrzSZM/r3WA796zVseWrNwuD2TmuMnj/3UgC4MuARG2+
X-Gm-Gg: AZFdTZe8UWArgRR9rxOKSXQq7z5PbyEgsqCeMhWoiHOaz2ynRyGn6nC+OIerCRUqnT/
	xRKbK3zTuK2M1QT4vJBXgV4abCukUEyZW98np4gGavBh5jhkH7U3KTO48eYpkl3/LlzZiGMwaOk
	K9O2VXnsLjxP/Wwks04emI6AXxMWNr3w+H+wXZPnG1wStFvvnXthhDlBtJEddwTL2q0QfLbZG27
	t1rQbliSWcT9JaczMB5bbDE+F0xGU47reu0whp5hYusAbdrWlKz9M6Hrx/0GvhquyU17t0ghnU/
	AawrmXkEr3uc6o5dx+a8QOrWEfr/wFr2ACgWRtmbSH3Vd6KgmQzCS82C26PBWiII+trErBjIUik
	wT6QpXfMEXG+BOOI83rBGL9rJC1zY5GiQQCdrWE6v4NUeHJWML1RRNkOxSjuaFBg4SaytyCmUFB
	pgLUOTFwDC3UVUV7vIkoudsMVetER1SyP5Xi5TbHK2ReuIV4hjV3LRLisI5Qb+mqFJl5/PI6dwM
	3NDf1lgQJDwYrpJYr8DhZAFCTcETVCVWuO8vDJNKKwGSrb3Ai3pXQkR93k6rkBAoJG+Bum/778I
	dLwrMjo+6int7qLCdRTQG5bCkJQU19sqy1s5pfrl68hTbSC1aROi8XQ9
X-Received: by 2002:a05:600d:2397:b0:4bc:2675:3733 with SMTP id 5b1f17b1804b1-4bc27a12dbbmr23853975e9.15.1796979886727;
        Fri, 11 Dec 2026 01:04:46 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:58ac:63c1:646f:5db9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79e417sm26129675e9.11.2026.12.11.01.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:04:46 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/2] vsock: Let the host load BPF programs into the guest
Date: Fri, 11 Dec 2026 10:04:39 +0100
Message-ID: <20261211090439.591118-1-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DNHN2Z755OUN.2QULFUXG20N3C@gmail.com>
References: <20261210185254.555018-1-stjepan.poljak@gmail.com> <20261210213738.GC401640@shajnocz.csb> <DNHN2Z755OUN.2QULFUXG20N3C@gmail.com>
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

On Thu, Dec 10, 2026 at 09:03 PM, Alexei Starovoitov wrote:
> Agree. We're not going to expose kern_sys_bpf() to the host.
>
> No need for map_get_pages either.
> Andrea is working on sharing arena pages between host and guest:
> https://lore.kernel.org/bpf/20261205100518.687948-1-arighi@nvidia.com/
> With that the prog can write events into pages that the VMM maps.
> The agent only loads the prog. It doesn't have to copy events.

Thank you both and thanks for the pointer to Andrea's series. I will
take a better look into it.

I should have been clearer in the cover letter: copying events is not
the main reason for preferring a kernel-side solution, it was avoiding
the userspace modification altogether. Joel, you raised the same problem
for Android guests [1]; is it still one you would like solved?

Two questions, so there are no misunderstandings:

1. Is the objection to kern_sys_bpf() being reachable from the host,
   or to the host loading BPF programs into the guest kernel at all?
   If the former, would a narrower interface acting as an intermediary
   between kern_sys_bpf() and the host be worth discussing?

2. Or would something without BPF be more acceptable: the host
   enabling tracepoints or kprobes in the guest, ftrace-style and
   reading the trace buffers over vsock, as virtio-trace did [2], but
   without a guest agent?

Stefan: the confidential guest and lockdown check makes sense whichever
way this goes, thanks.

In any case thank you again for your feedback.

[1] https://lore.kernel.org/all/6595bee6.e90a0220.57b35.76e9@mx.google.com/
[2] https://lore.kernel.org/all/20120724023657.6600.52706.stgit@ltc189.sdl.hitachi.co.jp/
