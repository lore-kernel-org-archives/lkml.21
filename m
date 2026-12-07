Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796617204;
	b=iuPSz0FQ5oiVUjrpFjOu1iAXs+K7xv6X6h3o/yy9x/6sQ7GVSPLM80CfYNnYhrzWTvO2
	 BWBqMg6FHH9ZF3ZQio4dN4eTPnOTAmrDWbpSNrchOQXK0ABy/FYBxNhb6f2voTPx0o8j6
	 xrch5xwh5iv9WUuFkCfnCHdXzVB0JjyiWgYvIwmAf4+jHehsAXMOg3RWddHPOIRCpHKj1
	 8T5NJSrYrv5kasFMNL8j68rQ4RYp+FfEi7/6iA1PwlA6ZVG208YxDgB1fhYx1BhsMG6ap
	 P4/v/ALgyhrYa9KwyKuUzdjRtOHIeleKWV1aRQhgwRhoSz08A8qeYTunWNU1br5Vteg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Lowq2ydAn0mNMTavXrn4DmKTMakwFLhsXcwfBqXOKgM=;
	b=CmTmUCnV6zc7Z8Vf9chei9iGnlKLiWOvoZkcVy/7svq2p2iW3fLucKWpE4ygm3KgWkeE
	 7f9o6cO2vGk4rJuZjr280xuzICIbbcroAZOLqvQ5Cwx8jhW0GiLF+Jc/8Kqzolt7ilJki
	 rCs8ovss3MKnH5C6GI+EMf+vbzR65Mp/YWLN7nnNbR2oHXgPN8gN54qn7V9WP7h7ouYAH
	 8mJm0Yk/0xniOwtSJ8eCTprgIMhHyXgmeRD3KvqtGJXOYtKindra1FZdf2JPtv0FFY7LS
	 eXLTp0zt2GsJSzcb6epjt96WUTkkz39m+v6Dm+unVGPFmpQo21qd6xeXsy0bULK0HFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=adWeyLxm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD2A0606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD2A0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=adWeyLxm
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67921b515a7so2547972d50.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:20:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796617203; cv=none;
        d=google.com; s=arc-20260327;
        b=FCFgHQrQTU/Pm9vecMlO4YodjeDKyJfm5UdQeZreKYmXQq/DolGDWPHlNhx6EdLq3w
         yWSe39mTt1nIIMKlqtA2vqQCXMck0A1OBhud60a9Kia/ETJFghXoaax/7scpaGrmKU7f
         xyM5tBX27LmN6Z1/I9kXKPhNR/N28T48hFdmOAGOJ0Ap2Wc/lwE46FfkPXY6kNG3SiEC
         ehzf4Kgm1YXsIC4R23xSeJZws7Nq0oRXi7ajXh7ik/eAenOYx75lqRCFz3opxjUKyHeB
         YobVKvbbxWNPgxvwwb1xkZdQ//YipD0sOmbgIv4xu98zpWlCPxiZCSDT69rDxiDOy7X1
         1ooQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Lowq2ydAn0mNMTavXrn4DmKTMakwFLhsXcwfBqXOKgM=;
        fh=5V7qYudQ/S3OT8js1D4WMXaqwI1w9n6+ANM5ocIixrw=;
        b=W+bhu/bn0TSEY0QDnJ/RWAhZ/7YVXs0p1vRliAGAWuiGvdnKrRVos54kUS80PIK1dp
         RYR0iucg+qXyfyAEdsjy5aDzGLob7A2R2BHxLKzngwmgDFbTCmk+hv2DxHYt4vX5RML5
         5nwvUg9VIewSxugik17Tc3QyKhQWx17j7XVneQ2yQtEuo2LS3cSE1jt79o4r2RN0yrsL
         eL4/d+4s5igPMuZZoALNa615Bj1AN7CsVkwQZ/YnqeF1w/xl8SSbCuSDVJQnuCbKdfmj
         a+mpGbSkKsceuyhbcSVxhGdMNsagXG2pWWCGUf5+kq5WpHM3j4KjFNBFArjkWOaJKDGr
         s01w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796617203; x=1797222003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lowq2ydAn0mNMTavXrn4DmKTMakwFLhsXcwfBqXOKgM=;
        b=adWeyLxmTA6nnHHCe1T9vuFJVWeB1orkQmIhr6zkc7gnjMCTguc1phJdgzTwm0oq+4
         TkdW0Ark2ZjyiQxrg3gF5WdJBCNZwW9jqZEAL6YzwFMaHwPtbsgqX3BPxGvHBvwKAvJC
         scVN4eebZkQ71Xp+qYAO5ppKnr24eZvNhBATQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617203; x=1797222003;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lowq2ydAn0mNMTavXrn4DmKTMakwFLhsXcwfBqXOKgM=;
        b=xdGEBaX318xrC/hwtEm+hMS1IneJBXPTmYQpOXUINcbto+KP8cIvJlVzMV7ZK4achW
         vn91SniBcNwF9kpLFnCU5UH4FHQM0wcYfO4iQR8Jn9BIOKjz5xf3TjzBJVTlGQ0FmsQz
         tF4paWYFzU15vQPaYD0vcI5PA6emVIF0fUcDRxYMXhAFIXAJehfzVUhfTDJS1qcIK6Rt
         4/jBUEkyFHjEBlzwZ0qNl1VgMPjMvjQavBspgAUSPpet6c1CDrDb3wgPgwO3GUW1+HoE
         uPB/QsCCtSyo0VO1STO4dF92Lk+vd8jWBHwmQFr8NCAFvJ1Wju/xe6hewJXBHXBF0YgU
         8O6Q==
X-Forwarded-Encrypted: i=1; AL+hErFQp+BLNtv9N4dwqD5U2NZjA4iJB3QA8ezwqJgXVdGqE/wuSACUc3J2hZQVaWbVbtqEfZ+vPUokuhF5ieQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgD9YXre1Yj+yEq4HFojZZ0Nf1uybAlmAv3NpJkqrPl4JAAksD
	tgwrRl3J/UYkgcWu2qk+4SkJRK0T8DJ+oBn5j0TY3HA1I9CpGiVdFFWiUSroC8TEWQLiLwx+WZr
	FmzaOsZF4Ei/PDzTMW9gkd8wOXStP8f5gqrKCP4V8
X-Gm-Gg: AZFdTZdrtEo2NHomgfNNQkig0KcR9N3dGUvSeOcmDlknfCCgr96MwbKMDHA+vaFZvxy
	Ou1nq/K78Ye6scWGT8Fc5Hw/fjx3fE9yFQGhb0G8Hkp6/jOHYrB2hwHjp+8iO3M9XLHHPOE+s7W
	pmRa+HWDPb0hZpdMLU87817xOT4MCCMUx/XCCAN8mMgDyTZM6XGvojlj4Vg5pyP47GKLnC6ku5q
	eHutGUlRSaQaJQrsGubWC5MLpjmm9+V4ylLNGP6N5sVVD7boAk0WnMt8BtdIymQhXLgEqQ0Bsz4
	jR6oqr602b0rx62uGgJhX8DXgebvc4jrE1PkaAF+HTDC1/CQdvd2FgX7/lmAFOLZ181UGG4RQNN
	2fgW0xYxUmmNffH8Ylj65wl5lFu2FI+SiUunn
X-Received: by 2002:a05:690e:438c:b0:67b:e219:e623 with SMTP id
 956f58d0204a3-67f72480847mr2824566d50.104.1796617202798; Sun, 06 Dec 2026
 20:20:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-cqe-recovery-fix-v1-0-404b8d26fdcc@chromium.org>
 <20261201-cqe-recovery-fix-v1-2-404b8d26fdcc@chromium.org> <eae1e3b9-ae05-42d0-b42a-030a6d9242d9@intel.com>
In-Reply-To: <eae1e3b9-ae05-42d0-b42a-030a6d9242d9@intel.com>
From: Athira Palliprath <palliprath@chromium.org>
Date: Mon, 7 Dec 2026 09:49:51 +0530
X-Gm-Features: Aa3M54q0VmDTsCai1HsY5GJlUYz6_NFLgTw8jLVtirCnwrLxtsDEv8aCrzDFV-g
Message-ID: <CAMdUbCMY3cLikNL02wfYaYP0VRH1OgchoF1ky_3HUXyPmqwB8A@mail.gmail.com>
Subject: Re: [PATCH 2/2] mmc: cqe: Reset card on finish halt/clear failure and
 before final retry
To: Adrian Hunter <adrian.hunter@intel.com>
Cc: Asutosh Das <quic_asutoshd@quicinc.com>, Ritesh Harjani <ritesh.list@gmail.com>, 
	Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Adrian,

Thanks for the detailed review =E2=80=94 all of your suggestions make sense=
:
- I'll split this into two separate patches (cqe_recovery_finish() error
  propagation, and resetting the card before the final CQE retry).
- Drop the unnecessary pre-clear of the reset flag before mmc_cqe_recovery(=
).
- Rename `ret` to `finish_err` and use `return err ?: finish_err;` in
  mmc_cqe_recovery().
- Rename `cqe_recovery_reset` to `cqe_reset_needed`.
- Keep local declarations in descending line-length order in
  cqhci_recovery_finish().

I'll follow up with a 3-patch v2 once we align on patch 1.

Best regards,
Athira
